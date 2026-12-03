// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'Dear Trip';

  @override
  String get tagline => '旅に手紙を書くと、旅から返事が届きます。';

  @override
  String get exploreApp => 'アプリを見る';

  @override
  String get myJourneys => '私の旅';

  @override
  String get emptyCollection => '旅との手紙はここに表示されます。';

  @override
  String get setupOnly => 'プロジェクトの準備が完了しました。旅の作成は次の段階で追加します。';

  @override
  String get settings => '設定';

  @override
  String get back => '戻る';

  @override
  String get localFirstNotice => '旅の記録はこの端末に保存されます。準備段階ではAIと購入機能は無効です。';
}
