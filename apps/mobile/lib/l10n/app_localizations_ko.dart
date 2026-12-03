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
  String get tagline => '여행에게 편지를 쓰면, 여행이 답장을 보내요.';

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
}
