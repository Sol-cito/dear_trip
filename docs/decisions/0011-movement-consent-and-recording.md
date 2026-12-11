# 0011 — 편지 작성 시 위치 동의와 봉인 기간 이동 기록

## 확정된 제품 방향

사용자 지시에 따라 위치 동의를 새 편지 작성의 필수 조건으로 둔다. 앱 첫 실행에서는 위치 권한이나 위치 동의창을 띄우지 않는다. 편지 작성 경로에 들어오면 수집 목적·백그라운드 이용·수집 기간·저장·철회 방법을 설명하고 사용자가 동의 버튼을 눌렀을 때 OS 권한을 요청한다. 위치 서비스와 foreground/background 권한이 충족되어야 편집기로 진입한다. 거절하면 작성은 막되 보관함·기존 편지 열람·삭제·설정은 유지한다. OS가 재요청을 차단하거나 Always 승격을 보류하면 사용자가 설정을 열 수 있다. 알림 권한과 AI 전송 동의는 별개이다.

권한을 얻었다는 이유로 앱 시작부터 기록하지 않는다. 편지별 안내 버전과 동의 시각을 SQLite에 저장하고 봉인 트랜잭션에서 봉인 시각을 기록한다. 수집 구간은 `[sealedAtUtc, unlockAtUtc)`이며 새로 동의·봉인한 편지에만 적용한다. 기존 봉인 편지에 동의를 생성하거나 과거 동선을 추정하지 않는다. 5분 테스트 모드도 동일한 저장 구간을 사용한다.

## 구현

- `MovementGate`: 편지 작성 경로의 동의/권한 안내. 앞 단계의 여행 입력과 앱 시작에는 요청 없음. When-in-use 요청 후 Always/background를 단계적으로 요청한다. 대략적인 위치도 허용한다. 편집 중 설정에 다녀오면 재확인하며 봉인 직전에도 확인한다.
- `MovementRepository`: schema v4의 동의/위치 테이블. 봉인·동의와 일치하는 시각의 유효 관측만 저장한다. 원문 편지와 알림 ID는 마이그레이션에서 보존한다. 관측은 UTC 밀리초, 위경도, 정확도, 시뮬레이션 여부를 저장하며 동일 편지/시각 중복을 막는다. 잘못된 좌표·음수/5km 초과 정확도·지나치게 미래인 관측은 제외한다. release에서는 모의 위치를 제외한다.
- `MovementCoordinator`: 주입한 시계·어댑터와 직렬 작업 큐. 여러 편지에 하나의 위치 스트림을 공유하고 각 편지 구간에만 저장한다. 전경에서 서비스를 시작하고 이미 시작된 스트림은 백그라운드에서도 수신한다. 시작·복귀·서비스 상태 변경·30초 주기·가장 가까운 개봉 시각에 상태를 맞춘다. 기간 종료와 권한 철회 시 취소한다. 지연된 타이머가 있더라도 종료 시각 이후 관측은 저장하지 않는다.
- Android: `geolocator`의 location foreground service와 지속 알림, coarse/fine/background 및 foreground service 권한. 이동 필터 100m, 중간 정확도, 요청 간격 30초. 서비스 재시작은 앱 전경에서 수행한다. `permission_handler`가 foreground 요청과 background 요청을 분리한다.
- iOS: Core Location의 background location 모드, Always/When-in-use 사용 설명, 백그라운드 표시 및 자동 일시정지. 시스템 권한 문구도 8개 지원 언어의 `InfoPlist.strings`로 제공한다. 관련 permission_handler 매크로만 활성화한다.
- 기기 내 SQLite에만 저장하며 네트워크/AI 전송은 추가하지 않는다. Android의 백업/기기 전송에서 앱 데이터를 제외하고 iOS Documents를 백업에서 제외하도록 설정한다. 실기기 백업/복원 검증은 별도로 필요하다.
- 설정과 봉인 화면에서 기록 수·수집 상태를 보고 확인 후 중지 및 삭제할 수 있다. 중지는 지속되며 자동으로 다시 켜지지 않는다. 편지 삭제는 해당 좌표와 동의도 같은 트랜잭션으로 삭제한다. 다른 편지의 유효한 세션은 유지한다.

## 한계와 출시 조건

이 구현은 앱의 Flutter 엔진과 플랫폼 위치 스트림이 실행되는 동안 백그라운드 관측을 저장한다. **강제 종료·OS 프로세스 종료·재부팅 이후 자동 재실행을 보장하는 영구 추적 서비스는 아니다.** 다음 앱 전경 복귀 시 남은 동의 구간을 재개한다. 누락 구간을 복원하거나 완전한 경로라고 표현하지 않는다. iOS 자동 일시정지나 OS 중단 중에는 종료 타이머도 지연될 수 있으며 다음 실행/이벤트에서 네이티브 스트림을 취소한다. 저장 구간은 항상 개봉 시각으로 제한한다. 권한/기록이 있어도 첫 위치 고정까지 기다려야 하거나 관측이 없을 수 있다.

지도 표시·지오코딩·방문 장소 추론·이동 요약·AI 답장은 이 변경에 포함하지 않는다. 위치 요약을 AI로 보내려면 별도 설명과 명시적 전송 동의를 구현해야 한다. live AI와 결제는 계속 비활성화한다.

GPS를 필수화하는 현재 UX는 사용자의 제품 결정이며 스토어 승인 판정이 아니다. Apple 5.1.2(i), 5.1.1(iv)와 Google의 백그라운드 위치 기준에 따른 심사 위험은 해결되지 않았다. 스토어 설명/권한 선언/시연 영상/개인정보처리방침/Data safety/App Privacy는 실제 기능과 데이터 흐름에 맞춰 출시 전에 준비해야 한다.

## 검증

권한 없음/거절/영구 거절/설정 복귀/철회, 최초 앱 실행 시 무요청, 편지별 동의, 봉인 전 무수집, 여러 세션 공유, 경계 시각/오래된 관측/잘못된 좌표/중복/모의 위치, 중지·삭제·v1/v2/v3 업그레이드에 대한 자동 테스트를 수행한다. Android APK 및 iOS simulator 빌드와 번들 내 현지화 리소스를 검사한다. 실제 이동·배터리·화면 꺼짐·프로세스 종료·OS 권한창·스토어 심사는 실기기 검증 대상이다.

공식 자료: [geolocator 14.0.2](https://pub.dev/packages/geolocator/versions/14.0.2), [permission_handler 12.0.1](https://pub.dev/packages/permission_handler/versions/12.0.1), [Android location services](https://developer.android.com/develop/background-work/services/fgs/service-types#location), [Apple background location](https://developer.apple.com/documentation/corelocation/handling-location-updates-in-the-background).

검증 결과: `flutter analyze` 경고 없음, `flutter test` 전체 50개 통과, Android debug APK와 iOS simulator debug 빌드 성공. iOS 앱 번들 내 한국어 InfoPlist.strings와 background location 설정 확인. Dart 포맷과 `git diff --check` 통과. 실제 기기 위치 수신·권한창·배터리·종료/재부팅·백업/복원은 미검증이다.

위치 안내 UX 개선: 수집 목적을 짧게 요약하고 보관/철회 설명은 아이콘이 있는 안내 카드로 분리했다. 본문만 스크롤하며 동의 및 돌아가기 버튼은 화면 하단에 고정한다. 권한이 차단되거나 background 재요청이 불가능하면 주 버튼을 설정 이동으로 바꿔 중복 설정 버튼을 없앤다. 필수 수집 기간·백그라운드 이용·삭제·AI 별도 동의 설명은 유지한다.
