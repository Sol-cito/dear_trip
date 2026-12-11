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
  String get untilReplyOpens => '距离准备回信还有';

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
  String get openingNotificationTitle => '该选择旅行记录了';

  @override
  String openingNotificationBody(String destination) {
    return '选择用于$destination回信的旅行记录。';
  }

  @override
  String get openingNotificationPrivateBody => '选择用于回信的旅行记录。';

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
  String get openedLetter => '选择旅行记录';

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

  @override
  String get movementConsentTitle => '让旅途足迹融入回信';

  @override
  String get movementConsentPurpose =>
      '从封存到开启，即使应用关闭或未使用，我们也会记录位置，让你无需一直打开应用，也能将途经地区融入回信。';

  @override
  String get movementConsentStorage => '位置保存在此设备，直至你删除记录或信件。向AI发送移动摘要前会另行征求同意。';

  @override
  String get movementConsentLimits =>
      '可随时在设置中停止并删除记录。大致位置也可使用。省电或应用停止可能造成记录缺失。';

  @override
  String get movementServicesOff => '请开启设备的位置服务。';

  @override
  String get movementBackgroundNeeded => '后台记录需要“始终允许”位置访问。如未出现权限窗口，请在系统设置中更改。';

  @override
  String get movementError => '无法读取或保存位置，请检查权限后重试。';

  @override
  String get movementChecking => '正在检查…';

  @override
  String get movementAgree => '同意并允许位置访问';

  @override
  String get movementOpenSettings => '打开位置权限设置';

  @override
  String get movementNotificationTitle => '正在记录旅途足迹';

  @override
  String get movementNotificationBody => '记录位置直至信件开启。可在应用中停止并删除。';

  @override
  String get movementRecords => '旅途移动记录';

  @override
  String movementSampleCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '已保存$countString条位置记录';
  }

  @override
  String get movementRecording => '等待封存的信件开启时记录位置。';

  @override
  String get movementNotRecording => '记录已停止，或正在等待封存的信件和位置权限。';

  @override
  String get movementRefresh => '刷新状态';

  @override
  String get movementStopTitle => '停止并删除移动记录？';

  @override
  String get movementStopBody => '将停止所选信件的位置记录并删除已保存的位置。信件会保留。';

  @override
  String get movementStopAndDelete => '停止并删除记录';

  @override
  String get memoriesTitle => '选择回信要用的记录';

  @override
  String get memoriesPurpose => '所选照片、视频静态图和移动记录将用于构成信件内容。';

  @override
  String get memoriesPrivacy =>
      '只查看你授权的内容，并在此设备保存小型副本。删除副本或信件时会一并移除，不改动原件。发送给AI需另行同意。';

  @override
  String get memoriesLimited => '当前为部分访问权限，只会从已授权内容中挑选。';

  @override
  String get memoriesDenied => '不允许照片访问也可以用信件和已同意的移动记录准备素材。';

  @override
  String get memoriesAutoSelect => '自动挑选旅行照片';

  @override
  String get memoriesRescan => '重新挑选';

  @override
  String get memoriesPermissions => '管理照片权限';

  @override
  String get memoriesCancel => '取消挑选';

  @override
  String memoriesSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '已保留$countString个瞬间';
  }

  @override
  String get memoriesEmpty => '此日期范围内没有合适的本地照片，可以不加照片继续。';

  @override
  String get memoriesPartial => '仅抽样查看了部分内容，或部分内容无法加载。仅在云端的内容会跳过，这不是完整的旅行记录。';

  @override
  String get memoriesVideoNote => '视频只使用一张静态图，不分析视频或声音。';

  @override
  String get memoriesPrepare => '使用这些记录继续';

  @override
  String get memoriesPrepared => '回信素材已保存。';

  @override
  String get memoriesTextOnly => '不加照片继续';

  @override
  String get memoriesClearBody => '删除这些副本并不加照片继续吗？原件保持不变。';

  @override
  String get memoriesAiPending => 'AI回信尚未接入。目前只在设备保存素材，不会发送给AI。';

  @override
  String get memoriesError => '无法准备素材，请检查权限或重试。';

  @override
  String memoriesProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '正在查看 $doneString / $totalString';
  }

  @override
  String get memoriesVideo => '视频静态图';

  @override
  String get memoriesPhoto => '照片';

  @override
  String memoriesRemove(int index) {
    final intl.NumberFormat indexNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return '移除第$indexString个瞬间';
  }

  @override
  String get memoriesUnavailable => '无法显示图片';

  @override
  String get replyRecordsStep => '1 · 选择记录';

  @override
  String get replyPreparationStep => '2 · 准备回信';

  @override
  String get replyPreparationTitle => '回信素材已选好';

  @override
  String get replyPreparationBody => '这些是AI生成回信时参考的记录。开始生成前，你可以更改选择。';

  @override
  String get replyChangeRecords => '重新选择记录';

  @override
  String get replyFlowOrder => '选择记录 → AI生成回信 → 阅读信件';

  @override
  String get replyUseMovement => '包含移动记录';

  @override
  String get replyMovementPurpose => '使用为这封信保存的移动记录。发送给AI需要另行同意。';

  @override
  String get replyNoMovement => '没有已保存的移动记录。';

  @override
  String get replyMovementExcluded => '不包含移动记录';

  @override
  String get recordsUsage => '记录使用说明';

  @override
  String get recordsGpsTitle => '加上旅行足迹吗？';

  @override
  String get recordsGpsSubtitle => '参考旅行期间保存的移动记录。';

  @override
  String get recordsGpsSaved => '已保存的移动记录';

  @override
  String get recordsPhotosTitle => '也加上照片吗？';

  @override
  String get recordsPhotosSubtitle => '我们会自动挑选旅行瞬间。';

  @override
  String get recordsPhotosEmpty => '这些日期没有找到照片。';

  @override
  String get recordsPhotosDenied => '照片访问已关闭，不加照片也可以继续。';

  @override
  String get recordsWithoutPhotosNext => '不加照片，下一步';

  @override
  String get recordsPickPhotos => '选择照片';

  @override
  String get recordsConfirm => '确认选择';

  @override
  String get recordsConfirmTitle => '保留这些瞬间吗？';

  @override
  String get recordsConfirmSubtitle => '与之前写下的信一起用于回信。';

  @override
  String get recordsTransferNote => '发送给AI之前会另行征求同意。';

  @override
  String get recordsEditGps => '重新选择移动记录';

  @override
  String get recordsEditPhotos => '重新选择照片';

  @override
  String get recordsPhotoNotice => '仅查看旅行日期内的照片';

  @override
  String get recordsAllowPhotos => '同意并选择照片';

  @override
  String get recordsLimitedShort => '仅使用已授权的照片';

  @override
  String get recordsPartialShort => '仅查看了部分记录';

  @override
  String get recordsNoPhotos => '不加照片';
}

/// The translations for Chinese, as used in China (`zh_CN`).
class AppLocalizationsZhCn extends AppLocalizationsZh {
  AppLocalizationsZhCn() : super('zh_CN');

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
  String get untilReplyOpens => '距离准备回信还有';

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
  String get openingNotificationTitle => '该选择旅行记录了';

  @override
  String openingNotificationBody(String destination) {
    return '选择用于$destination回信的旅行记录。';
  }

  @override
  String get openingNotificationPrivateBody => '选择用于回信的旅行记录。';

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
  String get openedLetter => '选择旅行记录';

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

  @override
  String get movementConsentTitle => '让旅途足迹融入回信';

  @override
  String get movementConsentPurpose =>
      '从封存到开启，即使应用关闭或未使用，我们也会记录位置，让你无需一直打开应用，也能将途经地区融入回信。';

  @override
  String get movementConsentStorage => '位置保存在此设备，直至你删除记录或信件。向AI发送移动摘要前会另行征求同意。';

  @override
  String get movementConsentLimits =>
      '可随时在设置中停止并删除记录。大致位置也可使用。省电或应用停止可能造成记录缺失。';

  @override
  String get movementServicesOff => '请开启设备的位置服务。';

  @override
  String get movementBackgroundNeeded => '后台记录需要“始终允许”位置访问。如未出现权限窗口，请在系统设置中更改。';

  @override
  String get movementError => '无法读取或保存位置，请检查权限后重试。';

  @override
  String get movementChecking => '正在检查…';

  @override
  String get movementAgree => '同意并允许位置访问';

  @override
  String get movementOpenSettings => '打开位置权限设置';

  @override
  String get movementNotificationTitle => '正在记录旅途足迹';

  @override
  String get movementNotificationBody => '记录位置直至信件开启。可在应用中停止并删除。';

  @override
  String get movementRecords => '旅途移动记录';

  @override
  String movementSampleCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '已保存$countString条位置记录';
  }

  @override
  String get movementRecording => '等待封存的信件开启时记录位置。';

  @override
  String get movementNotRecording => '记录已停止，或正在等待封存的信件和位置权限。';

  @override
  String get movementRefresh => '刷新状态';

  @override
  String get movementStopTitle => '停止并删除移动记录？';

  @override
  String get movementStopBody => '将停止所选信件的位置记录并删除已保存的位置。信件会保留。';

  @override
  String get movementStopAndDelete => '停止并删除记录';

  @override
  String get memoriesTitle => '选择回信要用的记录';

  @override
  String get memoriesPurpose => '所选照片、视频静态图和移动记录将用于构成信件内容。';

  @override
  String get memoriesPrivacy =>
      '只查看你授权的内容，并在此设备保存小型副本。删除副本或信件时会一并移除，不改动原件。发送给AI需另行同意。';

  @override
  String get memoriesLimited => '当前为部分访问权限，只会从已授权内容中挑选。';

  @override
  String get memoriesDenied => '不允许照片访问也可以用信件和已同意的移动记录准备素材。';

  @override
  String get memoriesAutoSelect => '自动挑选旅行照片';

  @override
  String get memoriesRescan => '重新挑选';

  @override
  String get memoriesPermissions => '管理照片权限';

  @override
  String get memoriesCancel => '取消挑选';

  @override
  String memoriesSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '已保留$countString个瞬间';
  }

  @override
  String get memoriesEmpty => '此日期范围内没有合适的本地照片，可以不加照片继续。';

  @override
  String get memoriesPartial => '仅抽样查看了部分内容，或部分内容无法加载。仅在云端的内容会跳过，这不是完整的旅行记录。';

  @override
  String get memoriesVideoNote => '视频只使用一张静态图，不分析视频或声音。';

  @override
  String get memoriesPrepare => '使用这些记录继续';

  @override
  String get memoriesPrepared => '回信素材已保存。';

  @override
  String get memoriesTextOnly => '不加照片继续';

  @override
  String get memoriesClearBody => '删除这些副本并不加照片继续吗？原件保持不变。';

  @override
  String get memoriesAiPending => 'AI回信尚未接入。目前只在设备保存素材，不会发送给AI。';

  @override
  String get memoriesError => '无法准备素材，请检查权限或重试。';

  @override
  String memoriesProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '正在查看 $doneString / $totalString';
  }

  @override
  String get memoriesVideo => '视频静态图';

  @override
  String get memoriesPhoto => '照片';

  @override
  String memoriesRemove(int index) {
    final intl.NumberFormat indexNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return '移除第$indexString个瞬间';
  }

  @override
  String get memoriesUnavailable => '无法显示图片';

  @override
  String get replyRecordsStep => '1 · 选择记录';

  @override
  String get replyPreparationStep => '2 · 准备回信';

  @override
  String get replyPreparationTitle => '回信素材已选好';

  @override
  String get replyPreparationBody => '这些是AI生成回信时参考的记录。开始生成前，你可以更改选择。';

  @override
  String get replyChangeRecords => '重新选择记录';

  @override
  String get replyFlowOrder => '选择记录 → AI生成回信 → 阅读信件';

  @override
  String get replyUseMovement => '包含移动记录';

  @override
  String get replyMovementPurpose => '使用为这封信保存的移动记录。发送给AI需要另行同意。';

  @override
  String get replyNoMovement => '没有已保存的移动记录。';

  @override
  String get replyMovementExcluded => '不包含移动记录';

  @override
  String get recordsUsage => '记录使用说明';

  @override
  String get recordsGpsTitle => '加上旅行足迹吗？';

  @override
  String get recordsGpsSubtitle => '参考旅行期间保存的移动记录。';

  @override
  String get recordsGpsSaved => '已保存的移动记录';

  @override
  String get recordsPhotosTitle => '也加上照片吗？';

  @override
  String get recordsPhotosSubtitle => '我们会自动挑选旅行瞬间。';

  @override
  String get recordsPhotosEmpty => '这些日期没有找到照片。';

  @override
  String get recordsPhotosDenied => '照片访问已关闭，不加照片也可以继续。';

  @override
  String get recordsWithoutPhotosNext => '不加照片，下一步';

  @override
  String get recordsPickPhotos => '选择照片';

  @override
  String get recordsConfirm => '确认选择';

  @override
  String get recordsConfirmTitle => '保留这些瞬间吗？';

  @override
  String get recordsConfirmSubtitle => '与之前写下的信一起用于回信。';

  @override
  String get recordsTransferNote => '发送给AI之前会另行征求同意。';

  @override
  String get recordsEditGps => '重新选择移动记录';

  @override
  String get recordsEditPhotos => '重新选择照片';

  @override
  String get recordsPhotoNotice => '仅查看旅行日期内的照片';

  @override
  String get recordsAllowPhotos => '同意并选择照片';

  @override
  String get recordsLimitedShort => '仅使用已授权的照片';

  @override
  String get recordsPartialShort => '仅查看了部分记录';

  @override
  String get recordsNoPhotos => '不加照片';
}
