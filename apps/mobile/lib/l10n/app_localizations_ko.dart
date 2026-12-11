// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'Dear Trip';

  @override
  String get tagline => '여행에게 편지를 쓰면,\n여행이 답장을 보내요.';

  @override
  String get exploreApp => '앱 둘러보기';

  @override
  String get myJourneys => '나의 여행';

  @override
  String get emptyCollection => '여기에 여행의 편지가 모일 거예요.';

  @override
  String get setupOnly => '프로젝트 준비가 끝났습니다. 여행 만들기는 다음 단계에서 제공됩니다.';

  @override
  String get settings => '설정';

  @override
  String get back => '뒤로';

  @override
  String get localFirstNotice =>
      '여행 기록은 이 기기에 저장됩니다. 준비 단계에서는 AI와 결제가 꺼져 있습니다.';

  @override
  String get writeFirstLetter => '여행에게 첫 편지 쓰기';

  @override
  String get newJourney => '새 여행';

  @override
  String get addressYourLetter => '편지의 받는 곳';

  @override
  String get whereGoing => '어디로 떠나나요?';

  @override
  String get destination => '여행지';

  @override
  String get departure => '출발일';

  @override
  String get returnDate => '돌아오는 날';

  @override
  String get replyOpens => '답장 열리는 때';

  @override
  String get tripTimezone => '여행 시간대';

  @override
  String get sealUntilTime => '이 순간까지 편지가 봉인돼요.';

  @override
  String get continueToLetter => '편지 쓰러 가기';

  @override
  String get tripDetailsError => '여행지와 올바른 여행 날짜를 입력해 주세요.';

  @override
  String get invalidUnlockTime => '유효한 현지 개봉 시간을 선택해 주세요.';

  @override
  String get futureTripError => '미래의 여행과 개봉 시간을 선택해 주세요.';

  @override
  String get writeLetter => '편지 쓰기';

  @override
  String get stepTwo => '2 / 2단계';

  @override
  String get beforeWeMeet => '우리가 만나기 전에.';

  @override
  String dearDestination(String destination) {
    return '$destination에게,';
  }

  @override
  String get letterPlaceholder => '여행에게 짧은 인사를 남겨 보세요…';

  @override
  String characterCount(int count, int limit) {
    return '$count / $limit자';
  }

  @override
  String get sealWarning => '봉인하면 개봉 시간까지 편지를 읽거나 고칠 수 없어요.';

  @override
  String letterError(int limit) {
    return '편지를 1~$limit자로 작성해 주세요.';
  }

  @override
  String get sealMyLetter => '편지 봉인하기';

  @override
  String get sealConfirmTitle => '편지를 봉투에 넣을까요?';

  @override
  String get sealConfirmBody => '선택한 개봉 시간까지 읽거나 고칠 수 없어요.';

  @override
  String get tripUnavailable => '편지를 찾을 수 없어요.';

  @override
  String daysUntil(int days) {
    return 'D-$days';
  }

  @override
  String get openingDay => '개봉하는 날';

  @override
  String hoursUntil(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String sealedTo(String destination) {
    return '$destination에게 · 봉인됨';
  }

  @override
  String get untilReplyOpens => '답장을 준비하기까지';

  @override
  String get letterTuckedAway => '편지는 때가 올 때까지 봉투에 보관돼요.';

  @override
  String get sealedLetter => '봉인된 편지';

  @override
  String get draftLetter => '작성 중인 편지';

  @override
  String get storageError => '여행을 불러올 수 없어요.';

  @override
  String openingPreview(String moment) {
    return '개봉: $moment';
  }

  @override
  String get automaticOpeningNote => '편지는 여행을 마칠 때까지 봉인돼요.';

  @override
  String tripStep(int step) {
    return '3단계 중 $step단계';
  }

  @override
  String get nextStep => '다음';

  @override
  String get whenDeparting => '언제 출발하나요?';

  @override
  String get whenReturning => '언제 돌아오나요?';

  @override
  String get destinationRequired => '여행지를 입력해 주세요.';

  @override
  String get departureDateExpired => '오늘 또는 이후의 출발일을 선택해 주세요.';

  @override
  String get returnDateUnavailable => '더 늦은 돌아오는 날을 선택해 주세요.';

  @override
  String get letterBodyLabel => '편지 본문';

  @override
  String tripLimitReached(int limit) {
    return '작성 중인 편지를 포함해 여행 편지는 최대 $limit개까지 보관할 수 있어요. 나의 여행에서 편지를 이어 써 보세요.';
  }

  @override
  String tripSlotsUsed(int count, int limit) {
    return '여행 편지 $count / $limit개';
  }

  @override
  String get countryLabel => '나라';

  @override
  String get countrySearchHint => '나라를 검색해 주세요';

  @override
  String get cityOptionalLabel => '도시 (선택)';

  @override
  String get citySearchHint => '도시를 검색해 주세요';

  @override
  String get cityOptionalHint => '도시는 목록에서 선택하거나 비워 두어도 괜찮아요.';

  @override
  String get clearCity => '도시 선택 지우기';

  @override
  String get destinationSelectionRequired =>
      '나라를 목록에서 선택해 주세요. 도시는 목록에서 선택하거나 비워 두세요.';

  @override
  String get destinationLoadError => '여행지 목록을 불러오지 못했어요.';

  @override
  String get retryDestinationSearch => '다시 시도';

  @override
  String letterActions(String destination) {
    return '$destination 편지 옵션';
  }

  @override
  String get deleteLetter => '편지 삭제';

  @override
  String get deleteLetterTitle => '편지를 삭제할까요?';

  @override
  String deleteLetterConfirmation(String destination) {
    return '$destination 여행의 편지를 삭제하면 복구할 수 없어요.';
  }

  @override
  String get deleteLetterError => '편지를 삭제하지 못했어요. 다시 시도해 주세요.';

  @override
  String get resumeDraft => '이어서 쓰기';

  @override
  String get viewEnvelope => '봉투 보기';

  @override
  String get openingNotificationTitle => '여행 기록을 모을 시간이에요';

  @override
  String openingNotificationBody(String destination) {
    return '$destination에게 받을 답장에 담을 기록을 골라보세요.';
  }

  @override
  String get openingNotificationPrivateBody => '답장에 담을 여행 기록을 골라보세요.';

  @override
  String get openingNotificationChannel => '편지 개봉';

  @override
  String get openingNotificationDescription => '편지를 열 수 있을 때 알려드려요';

  @override
  String get openingReminder => '개봉 알림';

  @override
  String get openingReminderHint => '개봉 시간이 되면 알려드려요.';

  @override
  String get notificationOfferTitle => '개봉할 때 알려드릴까요?';

  @override
  String get notificationOfferBody =>
      '알림을 허용하면 편지를 열 때 알려드려요. 권한이 차단되어 있다면 기기 설정에서 켤 수 있어요.';

  @override
  String get allowNotifications => '알림 허용하기';

  @override
  String get notificationLater => '나중에';

  @override
  String get notificationAccessOff => '기기 설정에서 알림이 꺼져 있어요.';

  @override
  String get notificationSettings => '알림 설정';

  @override
  String get notificationRetry => '다시 시도';

  @override
  String get notificationError => '알림을 설정하지 못했어요. 다시 시도해 주세요.';

  @override
  String get hideDestination => '알림에서 여행지 숨기기';

  @override
  String get openedLetter => '여행 기록 고르기';

  @override
  String get openedLetterNext =>
      '여행 전 남긴 인사를 다시 읽어보세요. 추억 추가와 답장 받기는 다음 업데이트에서 만날 수 있어요.';

  @override
  String get fiveMinuteOpeningTest => '개발용 · 봉인 5분 뒤 개봉';

  @override
  String get fiveMinuteOpeningTestHint =>
      '새로 봉인하는 편지에 적용 · 알림은 OS에 따라 지연될 수 있어요.';

  @override
  String countdownHours(String value) {
    return '$value시간';
  }

  @override
  String countdownMinutes(String value) {
    return '$value분';
  }

  @override
  String countdownSeconds(String value) {
    return '$value초';
  }

  @override
  String get movementConsentTitle => '여행의 흔적을 답장에 담아요';

  @override
  String get movementConsentPurpose =>
      '봉인 후 개봉 시각까지, 앱을 사용하지 않을 때도 위치를 기록해요. 앱을 계속 열어두지 않아도 이동한 지역을 답장에 담기 위해서예요.';

  @override
  String get movementConsentStorage =>
      '위치는 이 기기에 보관하며, 기록이나 편지를 삭제하면 지워져요. AI에 이동 요약을 보낼 때는 따로 동의를 받아요.';

  @override
  String get movementConsentLimits =>
      '설정에서 언제든 기록을 중지·삭제할 수 있어요. 대략적인 위치도 가능하며, 절전·앱 중지로 기록이 누락될 수 있어요.';

  @override
  String get movementServicesOff => '계속하려면 기기의 위치 서비스를 켜주세요.';

  @override
  String get movementBackgroundNeeded =>
      '백그라운드 기록에는 위치의 ‘항상 허용’이 필요해요. 요청창이 나오지 않으면 기기 설정에서 변경해주세요.';

  @override
  String get movementError => '위치를 확인하거나 저장하지 못했어요. 권한을 확인하고 다시 시도해주세요.';

  @override
  String get movementChecking => '확인 중…';

  @override
  String get movementAgree => '동의하고 위치 허용';

  @override
  String get movementOpenSettings => '위치 권한 설정 열기';

  @override
  String get movementNotificationTitle => '여행의 흔적을 기록하고 있어요';

  @override
  String get movementNotificationBody =>
      '봉인한 편지의 개봉 시각까지 위치를 기록해요. 앱에서 기록을 중지·삭제할 수 있어요.';

  @override
  String get movementRecords => '여행 이동 기록';

  @override
  String movementSampleCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '위치 기록 $countString개 저장됨';
  }

  @override
  String get movementRecording => '봉인한 편지를 기다리며 기록하고 있어요.';

  @override
  String get movementNotRecording => '기록이 중지됐거나, 봉인된 편지와 위치 권한을 기다리고 있어요.';

  @override
  String get movementRefresh => '상태 새로고침';

  @override
  String get movementStopTitle => '이동 기록을 중지하고 삭제할까요?';

  @override
  String get movementStopBody =>
      '해당 편지의 위치 수집을 중지하고 저장된 이동 기록을 삭제해요. 편지는 그대로 보관해요.';

  @override
  String get movementStopAndDelete => '기록 중지 및 삭제';

  @override
  String get memoriesTitle => '답장에 담을 기록을 골라주세요';

  @override
  String get memoriesPurpose =>
      '고른 사진·동영상 대표 이미지와 GPS 기록을 바탕으로 편지 내용과 구성을 만들게 돼요.';

  @override
  String get memoriesPrivacy =>
      '허용한 사진만 살펴보고, 작은 사본을 이 기기에 보관해요. 사본이나 편지를 삭제하면 함께 지워져요. 원본은 그대로예요. AI 전송은 별도 동의가 필요해요.';

  @override
  String get memoriesLimited => '제한된 접근이에요. 허용한 사진 안에서만 골라드려요.';

  @override
  String get memoriesDenied => '사진을 허용하지 않아도, 편지와 동의한 이동 기록으로 준비할 수 있어요.';

  @override
  String get memoriesAutoSelect => '여행 사진 자동으로 고르기';

  @override
  String get memoriesRescan => '다시 고르기';

  @override
  String get memoriesPermissions => '사진 접근 관리';

  @override
  String get memoriesCancel => '선별 취소';

  @override
  String memoriesSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString개의 순간을 골랐어요';
  }

  @override
  String get memoriesEmpty => '이 기간에 고를 수 있는 기기 내 사진이 없어요. 사진 없이도 준비할 수 있어요.';

  @override
  String get memoriesPartial =>
      '일부 자료만 검토했거나 불러오지 못했어요. 클라우드에만 있는 자료는 제외하며, 여행 전체의 기록을 뜻하지 않아요.';

  @override
  String get memoriesVideoNote => '동영상은 대표 이미지 한 장만 사용해요. 영상과 소리는 분석하지 않아요.';

  @override
  String get memoriesPrepare => '이 기록으로 계속';

  @override
  String get memoriesPrepared => '답장 재료를 저장했어요.';

  @override
  String get memoriesTextOnly => '사진 없이 계속';

  @override
  String get memoriesClearBody => '보관한 사본을 지우고 사진 없이 준비할까요? 원본은 그대로예요.';

  @override
  String get memoriesAiPending =>
      'AI 답장은 아직 연결 전이에요. 지금은 재료만 기기에 저장하며 AI에 전송하지 않아요.';

  @override
  String get memoriesError => '사진을 준비하지 못했어요. 접근 권한을 확인하거나 다시 시도해 주세요.';

  @override
  String memoriesProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$doneString / $totalString개 살펴보는 중';
  }

  @override
  String get memoriesVideo => '동영상 대표 이미지';

  @override
  String get memoriesPhoto => '사진';

  @override
  String memoriesRemove(int index) {
    final intl.NumberFormat indexNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return '$indexString번째 순간 빼기';
  }

  @override
  String get memoriesUnavailable => '사진을 불러올 수 없어요';

  @override
  String get replyRecordsStep => '1 · 여행 기록 선택';

  @override
  String get replyPreparationStep => '2 · 답장 준비';

  @override
  String get replyPreparationTitle => '답장에 담을 기록을 모았어요';

  @override
  String get replyPreparationBody =>
      'AI가 답장을 만들 때 참고할 기록이에요. 생성을 시작하기 전에 선택을 바꿀 수 있어요.';

  @override
  String get replyChangeRecords => '기록 다시 고르기';

  @override
  String get replyFlowOrder => '기록 선택 → AI 답장 생성 → 편지 읽기';

  @override
  String get replyUseMovement => '이동 기록 포함하기';

  @override
  String get replyMovementPurpose =>
      '이 편지를 위해 저장한 이동 흔적을 참고해요. AI 전송에는 별도 동의가 필요해요.';

  @override
  String get replyNoMovement => '저장된 이동 기록이 없어요.';

  @override
  String get replyMovementExcluded => '이동 기록은 포함하지 않아요';

  @override
  String get recordsUsage => '기록 이용 안내';

  @override
  String get recordsGpsTitle => '여행의 발자국을\n담을까요?';

  @override
  String get recordsGpsSubtitle => '여행 중 저장한 이동 기록을 참고해요.';

  @override
  String get recordsGpsSaved => '저장된 이동 기록';

  @override
  String get recordsPhotosTitle => '사진도 함께 담아볼까요?';

  @override
  String get recordsPhotosSubtitle => '여행의 순간을 자동으로 골라드려요.';

  @override
  String get recordsPhotosEmpty => '이 기간에 고를 사진이 없어요.';

  @override
  String get recordsPhotosDenied => '사진 접근이 꺼져 있어요. 사진 없이도 괜찮아요.';

  @override
  String get recordsWithoutPhotosNext => '사진 없이 다음';

  @override
  String get recordsPickPhotos => '사진 고르기';

  @override
  String get recordsConfirm => '선택 완료';

  @override
  String get recordsConfirmTitle => '이 순간들을 담을까요?';

  @override
  String get recordsConfirmSubtitle => '보내둔 편지와 함께 답장에 담아요.';

  @override
  String get recordsTransferNote => 'AI에 전송하기 전 별도로 동의를 받아요.';

  @override
  String get recordsEditGps => '이동 기록 다시 선택';

  @override
  String get recordsEditPhotos => '사진 다시 선택';

  @override
  String get recordsPhotoNotice => '여행 기간의 사진만 살펴봐요';

  @override
  String get recordsAllowPhotos => '동의하고 사진 고르기';

  @override
  String get recordsLimitedShort => '허용한 사진만 사용 중';

  @override
  String get recordsPartialShort => '일부 기록만 확인했어요';

  @override
  String get recordsNoPhotos => '사진 없이';
}
