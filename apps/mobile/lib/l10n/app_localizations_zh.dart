// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'Dear Trip';

  @override
  String get tagline => '写信给旅程，旅程也会回信。';

  @override
  String get exploreApp => '浏览应用';

  @override
  String get myJourneys => '我的旅程';

  @override
  String get emptyCollection => '你的旅行书信会显示在这里。';

  @override
  String get setupOnly => '项目已准备就绪。创建旅程将在下一阶段提供。';

  @override
  String get settings => '设置';

  @override
  String get back => '返回';

  @override
  String get localFirstNotice => '旅程记录将保存在此设备上。准备阶段暂不启用 AI 和购买功能。';
}

/// The translations for Chinese, as used in China (`zh_CN`).
class AppLocalizationsZhCn extends AppLocalizationsZh {
  AppLocalizationsZhCn(): super('zh_CN');

  @override
  String get appName => 'Dear Trip';

  @override
  String get tagline => '写信给旅程，旅程也会回信。';

  @override
  String get exploreApp => '浏览应用';

  @override
  String get myJourneys => '我的旅程';

  @override
  String get emptyCollection => '你的旅行书信会显示在这里。';

  @override
  String get setupOnly => '项目已准备就绪。创建旅程将在下一阶段提供。';

  @override
  String get settings => '设置';

  @override
  String get back => '返回';

  @override
  String get localFirstNotice => '旅程记录将保存在此设备上。准备阶段暂不启用 AI 和购买功能。';
}
