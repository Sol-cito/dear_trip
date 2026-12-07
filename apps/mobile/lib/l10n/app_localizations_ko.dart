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
  String get localFirstNotice => '여행 기록은 이 기기에 저장됩니다. 준비 단계에서는 AI와 결제가 꺼져 있습니다.';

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
  String get untilReplyOpens => '답장이 열리기까지';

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
  String get destinationSelectionRequired => '나라를 목록에서 선택해 주세요. 도시는 목록에서 선택하거나 비워 두세요.';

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
  String get openingNotificationTitle => '편지를 열 시간이에요';

  @override
  String openingNotificationBody(String destination) {
    return '$destination에게 쓴 편지를 열어보세요.';
  }

  @override
  String get openingNotificationPrivateBody => '봉인한 편지를 열어보세요.';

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
  String get notificationOfferBody => '알림을 허용하면 편지를 열 때 알려드려요. 권한이 차단되어 있다면 기기 설정에서 켤 수 있어요.';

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
  String get openedLetter => '편지가 열렸어요';

  @override
  String get openedLetterNext => '여행 전 남긴 인사를 다시 읽어보세요. 추억 추가와 답장 받기는 다음 업데이트에서 만날 수 있어요.';

  @override
  String get fiveMinuteOpeningTest => '개발용 · 봉인 5분 뒤 개봉';

  @override
  String get fiveMinuteOpeningTestHint => '새로 봉인하는 편지에 적용 · 알림은 OS에 따라 지연될 수 있어요.';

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
}
