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
  String get tagline => '旅に手紙を書くと、\n旅から返事が届きます。';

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

  @override
  String get writeFirstLetter => '最初の手紙を書く';

  @override
  String get newJourney => '新しい旅';

  @override
  String get addressYourLetter => '手紙の宛先';

  @override
  String get whereGoing => 'どこへ行きますか？';

  @override
  String get destination => '行き先';

  @override
  String get departure => '出発日';

  @override
  String get returnDate => '帰着日';

  @override
  String get replyOpens => '返事を開く日時';

  @override
  String get tripTimezone => '旅のタイムゾーン';

  @override
  String get sealUntilTime => 'この時まで手紙は封をしたままです。';

  @override
  String get continueToLetter => '手紙を書く';

  @override
  String get tripDetailsError => '行き先と有効な旅行日を入力してください。';

  @override
  String get invalidUnlockTime => '有効な現地時刻を選んでください。';

  @override
  String get futureTripError => '未来の旅と開封時刻を選んでください。';

  @override
  String get writeLetter => '手紙を書く';

  @override
  String get stepTwo => 'ステップ 2 / 2';

  @override
  String get beforeWeMeet => '出会う前に。';

  @override
  String dearDestination(String destination) {
    return '$destinationへ、';
  }

  @override
  String get letterPlaceholder => '旅への短いメッセージを書いてみましょう…';

  @override
  String characterCount(int count, int limit) {
    return '$count / $limit文字';
  }

  @override
  String get sealWarning => '封をすると、開封時刻まで読んだり編集したりできません。';

  @override
  String letterError(int limit) {
    return '手紙を1～$limit文字で書いてください。';
  }

  @override
  String get sealMyLetter => '手紙を封に入れる';

  @override
  String get sealConfirmTitle => '手紙を封筒に入れますか？';

  @override
  String get sealConfirmBody => '開封時刻まで読んだり編集したりできません。';

  @override
  String get tripUnavailable => 'この手紙は利用できません。';

  @override
  String daysUntil(int days) {
    return 'D-$days';
  }

  @override
  String get openingDay => '開封の日';

  @override
  String hoursUntil(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String sealedTo(String destination) {
    return '$destinationへ · 封印済み';
  }

  @override
  String get untilReplyOpens => '返信を準備できるまで';

  @override
  String get letterTuckedAway => '手紙はその時まで大切にしまわれています。';

  @override
  String get sealedLetter => '封印した手紙';

  @override
  String get draftLetter => '下書き';

  @override
  String get storageError => '旅を読み込めませんでした。';

  @override
  String openingPreview(String moment) {
    return '開封: $moment';
  }

  @override
  String get automaticOpeningNote => '手紙は旅の後まで封をしたままです。';

  @override
  String tripStep(int step) {
    return '3ステップ中$step番目';
  }

  @override
  String get nextStep => '次へ';

  @override
  String get whenDeparting => 'いつ出発しますか？';

  @override
  String get whenReturning => 'いつ帰りますか？';

  @override
  String get destinationRequired => '行き先を入力してください。';

  @override
  String get departureDateExpired => '今日以降の出発日を選んでください。';

  @override
  String get returnDateUnavailable => 'もっと後の帰着日を選んでください。';

  @override
  String get letterBodyLabel => '手紙の本文';

  @override
  String tripLimitReached(int limit) {
    return '下書きを含め、旅の手紙は$limit通まで保存できます。旅の一覧から手紙を続けて書けます。';
  }

  @override
  String tripSlotsUsed(int count, int limit) {
    return '旅の手紙 $count / $limit通';
  }

  @override
  String get countryLabel => '国・地域';

  @override
  String get countrySearchHint => '国・地域を検索';

  @override
  String get cityOptionalLabel => '都市（任意）';

  @override
  String get citySearchHint => '都市を検索';

  @override
  String get cityOptionalHint => '都市は一覧から選択するか、空欄のまま進めます。';

  @override
  String get clearCity => '都市をクリア';

  @override
  String get destinationSelectionRequired =>
      '一覧から国・地域を選択してください。都市は一覧から選ぶか、空欄にしてください。';

  @override
  String get destinationLoadError => '旅行先を読み込めませんでした。';

  @override
  String get retryDestinationSearch => '再試行';

  @override
  String letterActions(String destination) {
    return '$destinationへの手紙のオプション';
  }

  @override
  String get deleteLetter => '手紙を削除';

  @override
  String get deleteLetterTitle => 'この手紙を削除しますか？';

  @override
  String deleteLetterConfirmation(String destination) {
    return '$destinationへの手紙は完全に削除されます。';
  }

  @override
  String get deleteLetterError => '手紙を削除できませんでした。もう一度お試しください。';

  @override
  String get resumeDraft => '続きを書く';

  @override
  String get viewEnvelope => '封筒を見る';

  @override
  String get openingNotificationTitle => '旅の記録を選ぶ時間です';

  @override
  String openingNotificationBody(String destination) {
    return '$destinationからの返信に使う記録を選びましょう。';
  }

  @override
  String get openingNotificationPrivateBody => '返信に使う旅の記録を選びましょう。';

  @override
  String get openingNotificationChannel => '手紙の開封';

  @override
  String get openingNotificationDescription => '手紙を開ける時間をお知らせします';

  @override
  String get openingReminder => '開封のお知らせ';

  @override
  String get openingReminderHint => '手紙を開ける時間にお知らせします。';

  @override
  String get notificationOfferTitle => '開封時にお知らせしますか？';

  @override
  String get notificationOfferBody =>
      '通知を許可すると開封時間をお知らせします。許可がブロックされている場合は端末の設定で変更できます。';

  @override
  String get allowNotifications => '通知を許可';

  @override
  String get notificationLater => 'あとで';

  @override
  String get notificationAccessOff => '端末の設定で通知がオフになっています。';

  @override
  String get notificationSettings => '通知設定';

  @override
  String get notificationRetry => '再試行';

  @override
  String get notificationError => '通知を更新できませんでした。もう一度お試しください。';

  @override
  String get hideDestination => '通知で旅先を非表示';

  @override
  String get openedLetter => '旅の記録を選ぶ';

  @override
  String get openedLetterNext => '旅の前の挨拶を読み返しましょう。思い出の追加と返信は今後のアップデートで利用できます。';

  @override
  String get fiveMinuteOpeningTest => '開発用 · 封をして5分後に開封';

  @override
  String get fiveMinuteOpeningTestHint => '新しく封をする手紙に適用 · OSにより通知が遅れる場合があります。';

  @override
  String countdownHours(String value) {
    return '$value時間';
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
  String get movementConsentTitle => '旅の足跡を返信に';

  @override
  String get movementConsentPurpose =>
      '封をしてから開封まで、アプリを閉じている間や使用していない間も位置情報を記録します。アプリを開き続けずに、移動した地域を返信に役立てるためです。';

  @override
  String get movementConsentStorage =>
      '位置情報は記録や手紙を削除するまで端末内に保存します。移動の要約をAIに送る際は別途同意を求めます。';

  @override
  String get movementConsentLimits =>
      '設定からいつでも停止・削除できます。おおよその位置も利用できます。省電力設定やアプリの停止で記録が抜ける場合があります。';

  @override
  String get movementServicesOff => '端末の位置情報サービスを有効にしてください。';

  @override
  String get movementBackgroundNeeded =>
      'バックグラウンド記録には位置情報の「常に許可」が必要です。許可画面が出ない場合は端末の設定で変更してください。';

  @override
  String get movementError => '位置情報を確認・保存できませんでした。権限を確認して再試行してください。';

  @override
  String get movementChecking => '確認中…';

  @override
  String get movementAgree => '同意して位置情報を許可';

  @override
  String get movementOpenSettings => '位置情報の設定を開く';

  @override
  String get movementNotificationTitle => '旅の足跡を記録中';

  @override
  String get movementNotificationBody => '手紙の開封時刻まで位置情報を記録します。アプリから停止・削除できます。';

  @override
  String get movementRecords => '旅の移動記録';

  @override
  String movementSampleCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '位置記録 $countString件を保存';
  }

  @override
  String get movementRecording => '封をした手紙を待ちながら記録中です。';

  @override
  String get movementNotRecording => '記録は停止中、または封をした手紙と位置情報の許可を待っています。';

  @override
  String get movementRefresh => '状態を更新';

  @override
  String get movementStopTitle => '移動記録を停止して削除しますか？';

  @override
  String get movementStopBody => '対象の手紙の記録を停止し、保存済みの位置情報を削除します。手紙は残ります。';

  @override
  String get movementStopAndDelete => '記録を停止・削除';

  @override
  String get memoriesTitle => '返信に使う記録を選びましょう';

  @override
  String get memoriesPurpose => '選んだ写真、動画の静止画、移動記録をもとに手紙の内容と構成を作ります。';

  @override
  String get memoriesPrivacy =>
      '許可された写真だけを確認し、小さなコピーをこの端末に保存します。コピーや手紙を削除すると消えます。元の写真は変更しません。AIへの送信には別の同意が必要です。';

  @override
  String get memoriesLimited => 'アクセスは一部のみです。許可された項目から選びます。';

  @override
  String get memoriesDenied => '写真を許可しなくても、手紙と同意済みの移動記録で準備できます。';

  @override
  String get memoriesAutoSelect => '旅の写真を自動で選ぶ';

  @override
  String get memoriesRescan => '選び直す';

  @override
  String get memoriesPermissions => '写真へのアクセスを管理';

  @override
  String get memoriesCancel => '選択をキャンセル';

  @override
  String memoriesSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString件の思い出';
  }

  @override
  String get memoriesEmpty => 'この期間に利用できる端末内の写真がありません。写真なしでも進めます。';

  @override
  String get memoriesPartial =>
      '一部のみ確認したか、取得できない項目がありました。クラウドのみの項目は除外され、旅の全記録ではありません。';

  @override
  String get memoriesVideoNote => '動画は静止画1枚のみ使用します。映像と音声は分析しません。';

  @override
  String get memoriesPrepare => 'この記録で続ける';

  @override
  String get memoriesPrepared => '返信の素材を保存しました。';

  @override
  String get memoriesTextOnly => '写真なしで続ける';

  @override
  String get memoriesClearBody => '保存したコピーを削除して写真なしで準備しますか？元の写真は変わりません。';

  @override
  String get memoriesAiPending => 'AI返信はまだ未接続です。素材を端末に保存するだけで、AIには送信しません。';

  @override
  String get memoriesError => '準備できませんでした。権限を確認するか、もう一度お試しください。';

  @override
  String memoriesProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$doneString / $totalString件を確認中';
  }

  @override
  String get memoriesVideo => '動画の静止画';

  @override
  String get memoriesPhoto => '写真';

  @override
  String memoriesRemove(int index) {
    final intl.NumberFormat indexNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return '$indexString番目の思い出を外す';
  }

  @override
  String get memoriesUnavailable => '画像を表示できません';

  @override
  String get replyRecordsStep => '1 · 記録を選ぶ';

  @override
  String get replyPreparationStep => '2 · 返信の準備';

  @override
  String get replyPreparationTitle => '返信に使う記録が揃いました';

  @override
  String get replyPreparationBody => 'AIが返信を作る際に参考にする記録です。生成を始める前に選択を変更できます。';

  @override
  String get replyChangeRecords => '記録を選び直す';

  @override
  String get replyFlowOrder => '記録の選択 → AI返信の生成 → 手紙を読む';

  @override
  String get replyUseMovement => '移動記録を含める';

  @override
  String get replyMovementPurpose => 'この手紙のために保存した移動記録を使います。AIへの送信には別の同意が必要です。';

  @override
  String get replyNoMovement => '移動記録はありません。';

  @override
  String get replyMovementExcluded => '移動記録は含めません';

  @override
  String get recordsUsage => '記録の利用について';

  @override
  String get recordsGpsTitle => '旅の足跡も添えますか？';

  @override
  String get recordsGpsSubtitle => '旅行中に保存した移動記録を参考にします。';

  @override
  String get recordsGpsSaved => '保存された移動記録';

  @override
  String get recordsPhotosTitle => '写真も添えますか？';

  @override
  String get recordsPhotosSubtitle => '旅の瞬間を自動で選びます。';

  @override
  String get recordsPhotosEmpty => 'この期間の写真はありません。';

  @override
  String get recordsPhotosDenied => '写真へのアクセスはオフです。写真なしでも続けられます。';

  @override
  String get recordsWithoutPhotosNext => '写真なしで次へ';

  @override
  String get recordsPickPhotos => '写真を選ぶ';

  @override
  String get recordsConfirm => '選択を確定';

  @override
  String get recordsConfirmTitle => 'この瞬間を添えますか？';

  @override
  String get recordsConfirmSubtitle => 'あなたが書いた手紙と一緒に使います。';

  @override
  String get recordsTransferNote => 'AIへの送信前に別の同意を求めます。';

  @override
  String get recordsEditGps => '移動記録を選び直す';

  @override
  String get recordsEditPhotos => '写真を選び直す';

  @override
  String get recordsPhotoNotice => '旅行期間の写真を確認します';

  @override
  String get recordsAllowPhotos => '同意して写真を選ぶ';

  @override
  String get recordsLimitedShort => '許可された写真のみ';

  @override
  String get recordsPartialShort => '一部の記録のみ確認しました';

  @override
  String get recordsNoPhotos => '写真なし';
}
