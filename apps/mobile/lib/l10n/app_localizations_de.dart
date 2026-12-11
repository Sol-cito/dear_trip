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
  String get setupOnly =>
      'Das Projekt ist vorbereitet. Reisen kannst du im nächsten Schritt erstellen.';

  @override
  String get settings => 'Einstellungen';

  @override
  String get back => 'Zurück';

  @override
  String get localFirstNotice =>
      'Deine Reisen werden auf diesem Gerät gespeichert. KI und Käufe sind während der Einrichtung deaktiviert.';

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
  String get sealUntilTime =>
      'Dein Brief bleibt bis zu diesem Moment verschlossen.';

  @override
  String get continueToLetter => 'Weiter zum Brief';

  @override
  String get tripDetailsError =>
      'Gib ein Reiseziel und gültige Reisedaten ein.';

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
  String get sealWarning =>
      'Nach dem Versiegeln kannst du den Brief bis zur Öffnung weder lesen noch bearbeiten.';

  @override
  String letterError(int limit) {
    return 'Schreibe einen Brief mit 1 bis $limit Zeichen.';
  }

  @override
  String get sealMyLetter => 'Brief versiegeln';

  @override
  String get sealConfirmTitle => 'Den Brief in den Umschlag legen?';

  @override
  String get sealConfirmBody =>
      'Du kannst ihn bis zur Öffnung weder lesen noch bearbeiten.';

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
  String get untilReplyOpens => 'Bis zur Vorbereitung deiner Antwort';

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
  String get automaticOpeningNote =>
      'Dein Brief bleibt bis nach der Reise verschlossen.';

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
  String get departureDateExpired =>
      'Wähle heute oder ein späteres Abreisedatum.';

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
  String get cityOptionalHint =>
      'Wähle eine Stadt aus der Liste oder lasse das Feld leer.';

  @override
  String get clearCity => 'Stadt löschen';

  @override
  String get destinationSelectionRequired =>
      'Wähle ein Land aus der Liste. Wähle eine Stadt aus der Liste oder lasse das Stadtfeld leer.';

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
  String get deleteLetterError =>
      'Der Brief konnte nicht gelöscht werden. Versuche es erneut.';

  @override
  String get resumeDraft => 'Weiterschreiben';

  @override
  String get viewEnvelope => 'Umschlag ansehen';

  @override
  String get openingNotificationTitle => 'Wähle deine Reiseaufzeichnungen';

  @override
  String openingNotificationBody(String destination) {
    return 'Wähle die Aufzeichnungen für deine Antwort aus $destination.';
  }

  @override
  String get openingNotificationPrivateBody =>
      'Wähle die Reiseaufzeichnungen für deine Antwort.';

  @override
  String get openingNotificationChannel => 'Briefe öffnen';

  @override
  String get openingNotificationDescription =>
      'Erinnerungen, wenn deine Briefe bereit sind';

  @override
  String get openingReminder => 'Erinnerungen zum Öffnen';

  @override
  String get openingReminderHint =>
      'Wir erinnern dich, wenn dein Brief bereit ist.';

  @override
  String get notificationOfferTitle => 'Sollen wir dich erinnern?';

  @override
  String get notificationOfferBody =>
      'Erlaube Mitteilungen für das Öffnen deines Briefs. Bei blockierter Berechtigung kannst du sie in den Systemeinstellungen aktivieren.';

  @override
  String get allowNotifications => 'Mitteilungen erlauben';

  @override
  String get notificationLater => 'Später';

  @override
  String get notificationAccessOff =>
      'Mitteilungen sind in den Systemeinstellungen deaktiviert.';

  @override
  String get notificationSettings => 'Mitteilungseinstellungen';

  @override
  String get notificationRetry => 'Erneut versuchen';

  @override
  String get notificationError =>
      'Erinnerungen konnten nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get hideDestination => 'Reiseziel in Mitteilungen ausblenden';

  @override
  String get openedLetter => 'Reiseaufzeichnungen wählen';

  @override
  String get openedLetterNext =>
      'Lies deinen Gruß noch einmal. Erinnerungen und Antworten folgen in einem späteren Update.';

  @override
  String get fiveMinuteOpeningTest =>
      'Entwicklertest · 5 Minuten nach dem Versiegeln öffnen';

  @override
  String get fiveMinuteOpeningTestHint =>
      'Gilt für neu versiegelte Briefe · Das Betriebssystem kann Mitteilungen verzögern.';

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

  @override
  String get movementConsentTitle => 'Deine Reise in deiner Antwort';

  @override
  String get movementConsentPurpose =>
      'Vom Versiegeln bis zur Öffnung erfassen wir den Standort auch bei geschlossener oder ungenutzter App. So können bereiste Regionen in die Antwort einfließen, ohne die App offen zu halten.';

  @override
  String get movementConsentStorage =>
      'Standorte bleiben bis zum Löschen der Aufzeichnungen oder des Briefs auf diesem Gerät. Für eine Zusammenfassung an KI ist eine separate Zustimmung nötig.';

  @override
  String get movementConsentLimits =>
      'In den Einstellungen jederzeit stoppen und löschen. Ein ungefährer Standort genügt. Energiesparen oder eine gestoppte App können Lücken verursachen.';

  @override
  String get movementServicesOff => 'Aktiviere die Standortdienste.';

  @override
  String get movementBackgroundNeeded =>
      'Für Hintergrundaufzeichnungen ist „Immer zulassen“ erforderlich. Ändere dies bei Bedarf in den Systemeinstellungen.';

  @override
  String get movementError =>
      'Standort konnte nicht abgerufen oder gespeichert werden. Prüfe die Berechtigungen und versuche es erneut.';

  @override
  String get movementChecking => 'Wird geprüft…';

  @override
  String get movementAgree => 'Zustimmen und Standort erlauben';

  @override
  String get movementOpenSettings => 'Standortberechtigungen öffnen';

  @override
  String get movementNotificationTitle => 'Deine Reise wird aufgezeichnet';

  @override
  String get movementNotificationBody =>
      'Standortaufzeichnung bis zur Brieföffnung. In der App stoppen und löschen.';

  @override
  String get movementRecords => 'Reiseaufzeichnungen';

  @override
  String movementSampleCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString Standortaufzeichnungen gespeichert';
  }

  @override
  String get movementRecording =>
      'Aufzeichnung, während dein Brief versiegelt ist.';

  @override
  String get movementNotRecording =>
      'Aufzeichnung gestoppt oder Warten auf einen versiegelten Brief und Standortberechtigung.';

  @override
  String get movementRefresh => 'Status aktualisieren';

  @override
  String get movementStopTitle =>
      'Bewegungsaufzeichnungen stoppen und löschen?';

  @override
  String get movementStopBody =>
      'Die Aufzeichnung für die ausgewählten Briefe wird gestoppt und gespeicherte Standorte werden gelöscht. Deine Briefe bleiben erhalten.';

  @override
  String get movementStopAndDelete => 'Aufzeichnung stoppen und löschen';

  @override
  String get memoriesTitle => 'Wähle Aufzeichnungen für deine Antwort';

  @override
  String get memoriesPurpose =>
      'Deine Fotos, Video-Standbilder und Bewegungsdaten prägen Inhalt und Gestaltung des Briefs.';

  @override
  String get memoriesPrivacy =>
      'Nur erlaubte Medien werden geprüft. Kleine Kopien bleiben auf diesem Gerät, bis du sie oder den Brief löschst. Originale bleiben unverändert. KI-Übertragung erfordert eine separate Einwilligung.';

  @override
  String get memoriesLimited =>
      'Eingeschränkter Zugriff: Nur freigegebene Medien werden berücksichtigt.';

  @override
  String get memoriesDenied =>
      'Ohne Fotozugriff kannst du mit deinem Brief und erlaubten Bewegungsdaten fortfahren.';

  @override
  String get memoriesAutoSelect => 'Reisefotos automatisch wählen';

  @override
  String get memoriesRescan => 'Erneut auswählen';

  @override
  String get memoriesPermissions => 'Fotozugriff verwalten';

  @override
  String get memoriesCancel => 'Auswahl abbrechen';

  @override
  String memoriesSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString Momente gespeichert';
  }

  @override
  String get memoriesEmpty =>
      'Keine geeigneten lokalen Medien in diesem Zeitraum. Du kannst ohne Fotos fortfahren.';

  @override
  String get memoriesPartial =>
      'Einige Medien wurden nur stichprobenartig geprüft oder waren nicht verfügbar. Reine Cloud-Dateien werden übersprungen. Dies ist kein vollständiges Reiseprotokoll.';

  @override
  String get memoriesVideoNote =>
      'Videos werden nur als Standbild verwendet. Bildablauf und Ton werden nicht analysiert.';

  @override
  String get memoriesPrepare => 'Mit diesen Aufzeichnungen weiter';

  @override
  String get memoriesPrepared => 'Dein Antwortmaterial ist gespeichert.';

  @override
  String get memoriesTextOnly => 'Ohne Fotos fortfahren';

  @override
  String get memoriesClearBody =>
      'Gespeicherte Kopien löschen und ohne Fotos fortfahren? Originale bleiben unverändert.';

  @override
  String get memoriesAiPending =>
      'KI-Antworten sind noch nicht angebunden. Material wird nur lokal gespeichert und nicht an KI gesendet.';

  @override
  String get memoriesError =>
      'Vorbereitung fehlgeschlagen. Prüfe den Zugriff oder versuche es erneut.';

  @override
  String memoriesProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Prüfe $doneString / $totalString';
  }

  @override
  String get memoriesVideo => 'Video-Standbild';

  @override
  String get memoriesPhoto => 'Foto';

  @override
  String memoriesRemove(int index) {
    final intl.NumberFormat indexNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Moment $indexString entfernen';
  }

  @override
  String get memoriesUnavailable => 'Bild nicht verfügbar';

  @override
  String get replyRecordsStep => '1 · Aufzeichnungen wählen';

  @override
  String get replyPreparationStep => '2 · Antwort vorbereiten';

  @override
  String get replyPreparationTitle => 'Dein Antwortmaterial ist ausgewählt';

  @override
  String get replyPreparationBody =>
      'Diese Aufzeichnungen dienen der KI als Grundlage für deine Antwort. Vor der Generierung kannst du die Auswahl ändern.';

  @override
  String get replyChangeRecords => 'Auswahl ändern';

  @override
  String get replyFlowOrder => 'Auswählen → KI-Antwort → Brief lesen';

  @override
  String get replyUseMovement => 'Bewegungsdaten einbeziehen';

  @override
  String get replyMovementPurpose =>
      'Nutze die für diesen Brief gespeicherten Bewegungsdaten. Die Übertragung an KI erfordert separate Einwilligung.';

  @override
  String get replyNoMovement => 'Keine Bewegungen gespeichert.';

  @override
  String get replyMovementExcluded => 'Bewegungsdaten ausgeschlossen';

  @override
  String get recordsUsage => 'Über diese Aufzeichnungen';

  @override
  String get recordsGpsTitle => 'Deine Reise einbeziehen?';

  @override
  String get recordsGpsSubtitle =>
      'Nutze die auf der Reise gespeicherten Bewegungen.';

  @override
  String get recordsGpsSaved => 'Gespeicherte Bewegungen';

  @override
  String get recordsPhotosTitle => 'Ein paar Momente dazu?';

  @override
  String get recordsPhotosSubtitle =>
      'Wir wählen Reisemomente automatisch aus.';

  @override
  String get recordsPhotosEmpty => 'Keine Fotos in diesem Zeitraum gefunden.';

  @override
  String get recordsPhotosDenied =>
      'Fotozugriff ist aus. Du kannst ohne Fotos weiter.';

  @override
  String get recordsWithoutPhotosNext => 'Weiter ohne Fotos';

  @override
  String get recordsPickPhotos => 'Fotos wählen';

  @override
  String get recordsConfirm => 'Auswahl bestätigen';

  @override
  String get recordsConfirmTitle => 'Diese Momente behalten?';

  @override
  String get recordsConfirmSubtitle =>
      'Wir nutzen sie zusammen mit deinem Brief.';

  @override
  String get recordsTransferNote =>
      'Die Übertragung an KI erfordert separate Einwilligung.';

  @override
  String get recordsEditGps => 'Bewegungsauswahl ändern';

  @override
  String get recordsEditPhotos => 'Fotoauswahl ändern';

  @override
  String get recordsPhotoNotice => 'Fotos deiner Reisedaten auswählen';

  @override
  String get recordsAllowPhotos => 'Zustimmen und Fotos wählen';

  @override
  String get recordsLimitedShort => 'Nur freigegebene Fotos';

  @override
  String get recordsPartialShort => 'Nicht alle Medien geprüft';

  @override
  String get recordsNoPhotos => 'Ohne Fotos';
}
