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
  String get tagline => '写信给旅程，\n旅程也会回信。';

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

  @override
  String get writeFirstLetter => '写下第一封信';

  @override
  String get newJourney => '新的旅程';

  @override
  String get addressYourLetter => '填写收信地址';

  @override
  String get whereGoing => '我们要去哪里？';

  @override
  String get destination => '目的地';

  @override
  String get departure => '出发日期';

  @override
  String get returnDate => '返回日期';

  @override
  String get replyOpens => '回信开启时间';

  @override
  String get tripTimezone => '旅行时区';

  @override
  String get sealUntilTime => '在此之前，信件将保持封存。';

  @override
  String get continueToLetter => '继续写信';

  @override
  String get tripDetailsError => '请输入目的地和有效的旅行日期。';

  @override
  String get invalidUnlockTime => '请选择有效的当地时间。';

  @override
  String get futureTripError => '请选择未来的旅行和开启时间。';

  @override
  String get writeLetter => '写信';

  @override
  String get stepTwo => '第 2 步，共 2 步';

  @override
  String get beforeWeMeet => '在我们相遇之前。';

  @override
  String dearDestination(String destination) {
    return '亲爱的$destination：';
  }

  @override
  String get letterPlaceholder => '给这段旅程写几句话吧…';

  @override
  String characterCount(int count, int limit) {
    return '$count / $limit 字';
  }

  @override
  String get sealWarning => '封存后，在开启时间之前不能阅读或修改。';

  @override
  String letterError(int limit) {
    return '请写一封 1 到 $limit 字的信。';
  }

  @override
  String get sealMyLetter => '封存信件';

  @override
  String get sealConfirmTitle => '把信放进信封吗？';

  @override
  String get sealConfirmBody => '开启时间之前不能阅读或修改。';

  @override
  String get tripUnavailable => '无法查看这封信。';

  @override
  String daysUntil(int days) {
    return 'D-$days';
  }

  @override
  String get openingDay => '开启之日';

  @override
  String hoursUntil(int hours, int minutes) {
    return '$hours小时$minutes分钟';
  }

  @override
  String sealedTo(String destination) {
    return '致$destination · 已封存';
  }

  @override
  String get untilReplyOpens => '距离回信开启';

  @override
  String get letterTuckedAway => '你的信将在信封中等待开启。';

  @override
  String get sealedLetter => '已封存的信';

  @override
  String get draftLetter => '草稿';

  @override
  String get storageError => '无法加载你的旅程。';

  @override
  String openingPreview(String moment) {
    return '开启：$moment';
  }

  @override
  String get automaticOpeningNote => '你的信将在旅程结束后开启。';

  @override
  String tripStep(int step) {
    return '第 $step 步，共 3 步';
  }

  @override
  String get nextStep => '下一步';

  @override
  String get whenDeparting => '你什么时候出发？';

  @override
  String get whenReturning => '你什么时候回来？';

  @override
  String get destinationRequired => '请输入目的地。';

  @override
  String get departureDateExpired => '请选择今天或之后的出发日期。';

  @override
  String get returnDateUnavailable => '请选择更晚的返回日期。';

  @override
  String get letterBodyLabel => '信件正文';

  @override
  String tripLimitReached(int limit) {
    return '最多可保存$limit封旅行信件，包含草稿。请前往我的旅程继续写信。';
  }

  @override
  String tripSlotsUsed(int count, int limit) {
    return '旅行信件 $count / $limit封';
  }

  @override
  String get countryLabel => '国家或地区';

  @override
  String get countrySearchHint => '搜索国家或地区';

  @override
  String get cityOptionalLabel => '城市（选填）';

  @override
  String get citySearchHint => '搜索城市';

  @override
  String get cityOptionalHint => '从列表选择城市，也可以留空。';

  @override
  String get clearCity => '清除城市';

  @override
  String get destinationSelectionRequired => '请从列表选择国家或地区。城市请从列表选择或留空。';

  @override
  String get destinationLoadError => '无法加载目的地。';

  @override
  String get retryDestinationSearch => '重试';

  @override
  String letterActions(String destination) {
    return '$destination的信件选项';
  }

  @override
  String get deleteLetter => '删除信件';

  @override
  String get deleteLetterTitle => '要删除这封信吗？';

  @override
  String deleteLetterConfirmation(String destination) {
    return '写给$destination的信将被永久删除。';
  }

  @override
  String get deleteLetterError => '无法删除信件，请重试。';

  @override
  String get resumeDraft => '继续写信';

  @override
  String get viewEnvelope => '查看信封';

  @override
  String get openingNotificationTitle => '该打开信了';

  @override
  String openingNotificationBody(String destination) {
    return '打开写给$destination的信。';
  }

  @override
  String get openingNotificationPrivateBody => '打开封存的信。';

  @override
  String get openingNotificationChannel => '信件开启';

  @override
  String get openingNotificationDescription => '信件可以打开时提醒你';

  @override
  String get openingReminder => '开信提醒';

  @override
  String get openingReminderHint => '信件可以打开时通知你。';

  @override
  String get notificationOfferTitle => '开启时提醒你吗？';

  @override
  String get notificationOfferBody => '允许通知以接收开信提醒。如果权限被阻止，可以在系统设置中开启。';

  @override
  String get allowNotifications => '允许通知';

  @override
  String get notificationLater => '稍后';

  @override
  String get notificationAccessOff => '系统设置中的通知已关闭。';

  @override
  String get notificationSettings => '通知设置';

  @override
  String get notificationRetry => '重试';

  @override
  String get notificationError => '无法更新提醒，请重试。';

  @override
  String get hideDestination => '在通知中隐藏目的地';

  @override
  String get openedLetter => '信已开启';

  @override
  String get openedLetterNext => '重读出发前的问候。添加回忆和接收回信将在后续更新中推出。';

  @override
  String get fiveMinuteOpeningTest => '开发测试 · 封存5分钟后开启';

  @override
  String get fiveMinuteOpeningTestHint => '仅适用于新封存的信件 · 系统可能延迟通知。';

  @override
  String countdownHours(String value) {
    return '$value小时';
  }

  @override
  String countdownMinutes(String value) {
    return '$value分';
  }

  @override
  String countdownSeconds(String value) {
    return '$value秒';
  }
}

/// The translations for Chinese, as used in China (`zh_CN`).
class AppLocalizationsZhCn extends AppLocalizationsZh {
  AppLocalizationsZhCn(): super('zh_CN');

  @override
  String get appName => 'Dear Trip';

  @override
  String get tagline => '写信给旅程，\n旅程也会回信。';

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

  @override
  String get writeFirstLetter => '写下第一封信';

  @override
  String get newJourney => '新的旅程';

  @override
  String get addressYourLetter => '填写收信地址';

  @override
  String get whereGoing => '我们要去哪里？';

  @override
  String get destination => '目的地';

  @override
  String get departure => '出发日期';

  @override
  String get returnDate => '返回日期';

  @override
  String get replyOpens => '回信开启时间';

  @override
  String get tripTimezone => '旅行时区';

  @override
  String get sealUntilTime => '在此之前，信件将保持封存。';

  @override
  String get continueToLetter => '继续写信';

  @override
  String get tripDetailsError => '请输入目的地和有效的旅行日期。';

  @override
  String get invalidUnlockTime => '请选择有效的当地时间。';

  @override
  String get futureTripError => '请选择未来的旅行和开启时间。';

  @override
  String get writeLetter => '写信';

  @override
  String get stepTwo => '第 2 步，共 2 步';

  @override
  String get beforeWeMeet => '在我们相遇之前。';

  @override
  String dearDestination(String destination) {
    return '亲爱的$destination：';
  }

  @override
  String get letterPlaceholder => '给这段旅程写几句话吧…';

  @override
  String characterCount(int count, int limit) {
    return '$count / $limit 字';
  }

  @override
  String get sealWarning => '封存后，在开启时间之前不能阅读或修改。';

  @override
  String letterError(int limit) {
    return '请写一封 1 到 $limit 字的信。';
  }

  @override
  String get sealMyLetter => '封存信件';

  @override
  String get sealConfirmTitle => '把信放进信封吗？';

  @override
  String get sealConfirmBody => '开启时间之前不能阅读或修改。';

  @override
  String get tripUnavailable => '无法查看这封信。';

  @override
  String daysUntil(int days) {
    return 'D-$days';
  }

  @override
  String get openingDay => '开启之日';

  @override
  String hoursUntil(int hours, int minutes) {
    return '$hours小时$minutes分钟';
  }

  @override
  String sealedTo(String destination) {
    return '致$destination · 已封存';
  }

  @override
  String get untilReplyOpens => '距离回信开启';

  @override
  String get letterTuckedAway => '你的信将在信封中等待开启。';

  @override
  String get sealedLetter => '已封存的信';

  @override
  String get draftLetter => '草稿';

  @override
  String get storageError => '无法加载你的旅程。';

  @override
  String openingPreview(String moment) {
    return '开启：$moment';
  }

  @override
  String get automaticOpeningNote => '你的信将在旅程结束后开启。';

  @override
  String tripStep(int step) {
    return '第 $step 步，共 3 步';
  }

  @override
  String get nextStep => '下一步';

  @override
  String get whenDeparting => '你什么时候出发？';

  @override
  String get whenReturning => '你什么时候回来？';

  @override
  String get destinationRequired => '请输入目的地。';

  @override
  String get departureDateExpired => '请选择今天或之后的出发日期。';

  @override
  String get returnDateUnavailable => '请选择更晚的返回日期。';

  @override
  String get letterBodyLabel => '信件正文';

  @override
  String tripLimitReached(int limit) {
    return '最多可保存$limit封旅行信件，包含草稿。请前往我的旅程继续写信。';
  }

  @override
  String tripSlotsUsed(int count, int limit) {
    return '旅行信件 $count / $limit封';
  }

  @override
  String get countryLabel => '国家或地区';

  @override
  String get countrySearchHint => '搜索国家或地区';

  @override
  String get cityOptionalLabel => '城市（选填）';

  @override
  String get citySearchHint => '搜索城市';

  @override
  String get cityOptionalHint => '从列表选择城市，也可以留空。';

  @override
  String get clearCity => '清除城市';

  @override
  String get destinationSelectionRequired => '请从列表选择国家或地区。城市请从列表选择或留空。';

  @override
  String get destinationLoadError => '无法加载目的地。';

  @override
  String get retryDestinationSearch => '重试';

  @override
  String letterActions(String destination) {
    return '$destination的信件选项';
  }

  @override
  String get deleteLetter => '删除信件';

  @override
  String get deleteLetterTitle => '要删除这封信吗？';

  @override
  String deleteLetterConfirmation(String destination) {
    return '写给$destination的信将被永久删除。';
  }

  @override
  String get deleteLetterError => '无法删除信件，请重试。';

  @override
  String get resumeDraft => '继续写信';

  @override
  String get viewEnvelope => '查看信封';

  @override
  String get openingNotificationTitle => '该打开信了';

  @override
  String openingNotificationBody(String destination) {
    return '打开写给$destination的信。';
  }

  @override
  String get openingNotificationPrivateBody => '打开封存的信。';

  @override
  String get openingNotificationChannel => '信件开启';

  @override
  String get openingNotificationDescription => '信件可以打开时提醒你';

  @override
  String get openingReminder => '开信提醒';

  @override
  String get openingReminderHint => '信件可以打开时通知你。';

  @override
  String get notificationOfferTitle => '开启时提醒你吗？';

  @override
  String get notificationOfferBody => '允许通知以接收开信提醒。如果权限被阻止，可以在系统设置中开启。';

  @override
  String get allowNotifications => '允许通知';

  @override
  String get notificationLater => '稍后';

  @override
  String get notificationAccessOff => '系统设置中的通知已关闭。';

  @override
  String get notificationSettings => '通知设置';

  @override
  String get notificationRetry => '重试';

  @override
  String get notificationError => '无法更新提醒，请重试。';

  @override
  String get hideDestination => '在通知中隐藏目的地';

  @override
  String get openedLetter => '信已开启';

  @override
  String get openedLetterNext => '重读出发前的问候。添加回忆和接收回信将在后续更新中推出。';

  @override
  String get fiveMinuteOpeningTest => '开发测试 · 封存5分钟后开启';

  @override
  String get fiveMinuteOpeningTestHint => '仅适用于新封存的信件 · 系统可能延迟通知。';

  @override
  String countdownHours(String value) {
    return '$value小时';
  }

  @override
  String countdownMinutes(String value) {
    return '$value分';
  }

  @override
  String countdownSeconds(String value) {
    return '$value秒';
  }
}
