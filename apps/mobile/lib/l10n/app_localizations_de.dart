// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Dear Trip';

  @override
  String get tagline => 'Schreib deiner Reise.\nDeine Reise schreibt zurück.';

  @override
  String get exploreApp => 'App erkunden';

  @override
  String get myJourneys => 'Meine Reisen';

  @override
  String get emptyCollection => 'Deine Briefe erscheinen hier.';

  @override
  String get setupOnly => 'Das Projekt ist vorbereitet. Reisen kannst du im nächsten Schritt erstellen.';

  @override
  String get settings => 'Einstellungen';

  @override
  String get back => 'Zurück';

  @override
  String get localFirstNotice => 'Deine Reisen werden auf diesem Gerät gespeichert. KI und Käufe sind während der Einrichtung deaktiviert.';

  @override
  String get writeFirstLetter => 'Meinen ersten Brief schreiben';

  @override
  String get newJourney => 'Neue Reise';

  @override
  String get addressYourLetter => 'ADRESSIERE DEINEN BRIEF';

  @override
  String get whereGoing => 'Wohin geht die Reise?';

  @override
  String get destination => 'Reiseziel';

  @override
  String get departure => 'Abreise';

  @override
  String get returnDate => 'Rückkehr';

  @override
  String get replyOpens => 'Antwort öffnet sich';

  @override
  String get tripTimezone => 'Zeitzone der Reise';

  @override
  String get sealUntilTime => 'Dein Brief bleibt bis zu diesem Moment verschlossen.';

  @override
  String get continueToLetter => 'Weiter zum Brief';

  @override
  String get tripDetailsError => 'Gib ein Reiseziel und gültige Reisedaten ein.';

  @override
  String get invalidUnlockTime => 'Wähle eine gültige Ortszeit.';

  @override
  String get futureTripError => 'Wähle eine zukünftige Reise und Öffnungszeit.';

  @override
  String get writeLetter => 'Brief schreiben';

  @override
  String get stepTwo => 'SCHRITT 2 / 2';

  @override
  String get beforeWeMeet => 'Bevor wir uns begegnen.';

  @override
  String dearDestination(String destination) {
    return 'Liebes $destination,';
  }

  @override
  String get letterPlaceholder => 'Schreib ein paar Worte an deine Reise…';

  @override
  String characterCount(int count, int limit) {
    return '$count / $limit Zeichen';
  }

  @override
  String get sealWarning => 'Nach dem Versiegeln kannst du den Brief bis zur Öffnung weder lesen noch bearbeiten.';

  @override
  String letterError(int limit) {
    return 'Schreibe einen Brief mit 1 bis $limit Zeichen.';
  }

  @override
  String get sealMyLetter => 'Brief versiegeln';

  @override
  String get sealConfirmTitle => 'Den Brief in den Umschlag legen?';

  @override
  String get sealConfirmBody => 'Du kannst ihn bis zur Öffnung weder lesen noch bearbeiten.';

  @override
  String get tripUnavailable => 'Dieser Brief ist nicht verfügbar.';

  @override
  String daysUntil(int days) {
    return 'D-$days';
  }

  @override
  String get openingDay => 'Tag der Öffnung';

  @override
  String hoursUntil(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String sealedTo(String destination) {
    return 'AN $destination · VERSIEGELT';
  }

  @override
  String get untilReplyOpens => 'Bis sich deine Antwort öffnet';

  @override
  String get letterTuckedAway => 'Dein Brief wartet bis dahin im Umschlag.';

  @override
  String get sealedLetter => 'Versiegelter Brief';

  @override
  String get draftLetter => 'Entwurf';

  @override
  String get storageError => 'Deine Reisen konnten nicht geladen werden.';

  @override
  String openingPreview(String moment) {
    return 'Öffnung: $moment';
  }

  @override
  String get automaticOpeningNote => 'Dein Brief bleibt bis nach der Reise verschlossen.';

  @override
  String tripStep(int step) {
    return 'Schritt $step von 3';
  }

  @override
  String get nextStep => 'Weiter';

  @override
  String get whenDeparting => 'Wann fährst du los?';

  @override
  String get whenReturning => 'Wann kommst du zurück?';

  @override
  String get destinationRequired => 'Gib ein Reiseziel ein.';

  @override
  String get departureDateExpired => 'Wähle heute oder ein späteres Abreisedatum.';

  @override
  String get returnDateUnavailable => 'Wähle ein späteres Rückkehrdatum.';

  @override
  String get letterBodyLabel => 'Brieftext';

  @override
  String tripLimitReached(int limit) {
    return 'Du kannst bis zu $limit Reisebriefe einschließlich Entwürfen aufbewahren. Schreibe unter „Meine Reisen“ an einem Brief weiter.';
  }

  @override
  String tripSlotsUsed(int count, int limit) {
    return '$count von $limit Reisebriefen';
  }

  @override
  String get countryLabel => 'Land';

  @override
  String get countrySearchHint => 'Länder suchen';

  @override
  String get cityOptionalLabel => 'Stadt (optional)';

  @override
  String get citySearchHint => 'Städte suchen';

  @override
  String get cityOptionalHint => 'Wähle eine Stadt aus der Liste oder lasse das Feld leer.';

  @override
  String get clearCity => 'Stadt löschen';

  @override
  String get destinationSelectionRequired => 'Wähle ein Land aus der Liste. Wähle eine Stadt aus der Liste oder lasse das Stadtfeld leer.';

  @override
  String get destinationLoadError => 'Reiseziele konnten nicht geladen werden.';

  @override
  String get retryDestinationSearch => 'Erneut versuchen';

  @override
  String letterActions(String destination) {
    return 'Optionen für $destination';
  }

  @override
  String get deleteLetter => 'Brief löschen';

  @override
  String get deleteLetterTitle => 'Diesen Brief löschen?';

  @override
  String deleteLetterConfirmation(String destination) {
    return 'Der Brief an $destination wird dauerhaft gelöscht.';
  }

  @override
  String get deleteLetterError => 'Der Brief konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get resumeDraft => 'Weiterschreiben';

  @override
  String get viewEnvelope => 'Umschlag ansehen';

  @override
  String get openingNotificationTitle => 'Zeit, deinen Brief zu öffnen';

  @override
  String openingNotificationBody(String destination) {
    return 'Öffne deinen Brief an $destination.';
  }

  @override
  String get openingNotificationPrivateBody => 'Öffne deinen versiegelten Brief.';

  @override
  String get openingNotificationChannel => 'Briefe öffnen';

  @override
  String get openingNotificationDescription => 'Erinnerungen, wenn deine Briefe bereit sind';

  @override
  String get openingReminder => 'Erinnerungen zum Öffnen';

  @override
  String get openingReminderHint => 'Wir erinnern dich, wenn dein Brief bereit ist.';

  @override
  String get notificationOfferTitle => 'Sollen wir dich erinnern?';

  @override
  String get notificationOfferBody => 'Erlaube Mitteilungen für das Öffnen deines Briefs. Bei blockierter Berechtigung kannst du sie in den Systemeinstellungen aktivieren.';

  @override
  String get allowNotifications => 'Mitteilungen erlauben';

  @override
  String get notificationLater => 'Später';

  @override
  String get notificationAccessOff => 'Mitteilungen sind in den Systemeinstellungen deaktiviert.';

  @override
  String get notificationSettings => 'Mitteilungseinstellungen';

  @override
  String get notificationRetry => 'Erneut versuchen';

  @override
  String get notificationError => 'Erinnerungen konnten nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get hideDestination => 'Reiseziel in Mitteilungen ausblenden';

  @override
  String get openedLetter => 'Dein Brief ist offen';

  @override
  String get openedLetterNext => 'Lies deinen Gruß noch einmal. Erinnerungen und Antworten folgen in einem späteren Update.';

  @override
  String get fiveMinuteOpeningTest => 'Entwicklertest · 5 Minuten nach dem Versiegeln öffnen';

  @override
  String get fiveMinuteOpeningTestHint => 'Gilt für neu versiegelte Briefe · Das Betriebssystem kann Mitteilungen verzögern.';

  @override
  String countdownHours(String value) {
    return '$value Std.';
  }

  @override
  String countdownMinutes(String value) {
    return '$value Min.';
  }

  @override
  String countdownSeconds(String value) {
    return '$value Sek.';
  }
}
