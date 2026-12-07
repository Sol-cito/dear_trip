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
  String get untilReplyOpens => '返事を開くまで';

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
  String get destinationSelectionRequired => '一覧から国・地域を選択してください。都市は一覧から選ぶか、空欄にしてください。';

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
  String get openingNotificationTitle => '手紙を開く時間です';

  @override
  String openingNotificationBody(String destination) {
    return '$destinationへの手紙を開きましょう。';
  }

  @override
  String get openingNotificationPrivateBody => '封をした手紙を開きましょう。';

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
  String get notificationOfferBody => '通知を許可すると開封時間をお知らせします。許可がブロックされている場合は端末の設定で変更できます。';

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
  String get openedLetter => '手紙が開きました';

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
}
