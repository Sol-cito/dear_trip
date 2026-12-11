// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Dear Trip';

  @override
  String get tagline => 'Écrivez à votre voyage.\nIl vous répondra.';

  @override
  String get exploreApp => 'Découvrir l’application';

  @override
  String get myJourneys => 'Mes voyages';

  @override
  String get emptyCollection => 'Votre correspondance apparaîtra ici.';

  @override
  String get setupOnly =>
      'Le projet est prêt. La création de voyages arrivera à la prochaine étape.';

  @override
  String get settings => 'Paramètres';

  @override
  String get back => 'Retour';

  @override
  String get localFirstNotice =>
      'Vos voyages seront conservés sur cet appareil. L’IA et les achats sont désactivés pendant la préparation.';

  @override
  String get writeFirstLetter => 'Écrire ma première lettre';

  @override
  String get newJourney => 'Nouveau voyage';

  @override
  String get addressYourLetter => 'ADRESSEZ VOTRE LETTRE';

  @override
  String get whereGoing => 'Où partons-nous ?';

  @override
  String get destination => 'Destination';

  @override
  String get departure => 'Départ';

  @override
  String get returnDate => 'Retour';

  @override
  String get replyOpens => 'Ouverture de la réponse';

  @override
  String get tripTimezone => 'Fuseau horaire du voyage';

  @override
  String get sealUntilTime =>
      'Votre lettre restera scellée jusqu’à cet instant.';

  @override
  String get continueToLetter => 'Continuer vers la lettre';

  @override
  String get tripDetailsError =>
      'Saisissez une destination et des dates valides.';

  @override
  String get invalidUnlockTime => 'Choisissez une heure locale valide.';

  @override
  String get futureTripError =>
      'Choisissez un voyage et une ouverture à venir.';

  @override
  String get writeLetter => 'Écrire une lettre';

  @override
  String get stepTwo => 'ÉTAPE 2 / 2';

  @override
  String get beforeWeMeet => 'Avant notre rencontre.';

  @override
  String dearDestination(String destination) {
    return 'Cher $destination,';
  }

  @override
  String get letterPlaceholder => 'Écrivez quelques mots à votre voyage…';

  @override
  String characterCount(int count, int limit) {
    return '$count / $limit caractères';
  }

  @override
  String get sealWarning =>
      'Une fois scellée, la lettre sera illisible et non modifiable jusqu’à son ouverture.';

  @override
  String letterError(int limit) {
    return 'Écrivez une lettre de 1 à $limit caractères.';
  }

  @override
  String get sealMyLetter => 'Sceller ma lettre';

  @override
  String get sealConfirmTitle => 'Mettre cette lettre dans son enveloppe ?';

  @override
  String get sealConfirmBody =>
      'Vous ne pourrez ni la lire ni la modifier avant son ouverture.';

  @override
  String get tripUnavailable => 'Cette lettre est indisponible.';

  @override
  String daysUntil(int days) {
    return 'J-$days';
  }

  @override
  String get openingDay => 'Jour d’ouverture';

  @override
  String hoursUntil(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String sealedTo(String destination) {
    return 'À $destination · SCELLÉE';
  }

  @override
  String get untilReplyOpens => 'Avant de préparer votre réponse';

  @override
  String get letterTuckedAway =>
      'Votre lettre attend son heure dans son enveloppe.';

  @override
  String get sealedLetter => 'Lettre scellée';

  @override
  String get draftLetter => 'Brouillon';

  @override
  String get storageError => 'Impossible de charger vos voyages.';

  @override
  String openingPreview(String moment) {
    return 'Ouverture : $moment';
  }

  @override
  String get automaticOpeningNote =>
      'Votre lettre restera scellée jusqu’après le voyage.';

  @override
  String tripStep(int step) {
    return 'Étape $step sur 3';
  }

  @override
  String get nextStep => 'Suivant';

  @override
  String get whenDeparting => 'Quand partez-vous ?';

  @override
  String get whenReturning => 'Quand rentrez-vous ?';

  @override
  String get destinationRequired => 'Indiquez une destination.';

  @override
  String get departureDateExpired =>
      'Choisissez une date de départ à partir d’aujourd’hui.';

  @override
  String get returnDateUnavailable =>
      'Choisissez une date de retour plus tardive.';

  @override
  String get letterBodyLabel => 'Texte de la lettre';

  @override
  String tripLimitReached(int limit) {
    return 'Vous pouvez conserver jusqu’à $limit lettres de voyage, brouillons compris. Retrouvez vos lettres dans vos voyages pour continuer à écrire.';
  }

  @override
  String tripSlotsUsed(int count, int limit) {
    return '$count lettres de voyage sur $limit';
  }

  @override
  String get countryLabel => 'Pays';

  @override
  String get countrySearchHint => 'Rechercher un pays';

  @override
  String get cityOptionalLabel => 'Ville (facultatif)';

  @override
  String get citySearchHint => 'Rechercher une ville';

  @override
  String get cityOptionalHint =>
      'Choisissez une ville dans la liste ou laissez ce champ vide.';

  @override
  String get clearCity => 'Effacer la ville';

  @override
  String get destinationSelectionRequired =>
      'Choisissez un pays dans la liste. Choisissez une ville dans la liste ou laissez ce champ vide.';

  @override
  String get destinationLoadError => 'Impossible de charger les destinations.';

  @override
  String get retryDestinationSearch => 'Réessayer';

  @override
  String letterActions(String destination) {
    return 'Options pour $destination';
  }

  @override
  String get deleteLetter => 'Supprimer la lettre';

  @override
  String get deleteLetterTitle => 'Supprimer cette lettre ?';

  @override
  String deleteLetterConfirmation(String destination) {
    return 'La lettre à $destination sera définitivement supprimée.';
  }

  @override
  String get deleteLetterError =>
      'Impossible de supprimer la lettre. Réessayez.';

  @override
  String get resumeDraft => 'Continuer à écrire';

  @override
  String get viewEnvelope => 'Voir l’enveloppe';

  @override
  String get openingNotificationTitle => 'Choisissez vos souvenirs de voyage';

  @override
  String openingNotificationBody(String destination) {
    return 'Choisissez les souvenirs pour votre réponse de $destination.';
  }

  @override
  String get openingNotificationPrivateBody =>
      'Choisissez les souvenirs pour votre réponse.';

  @override
  String get openingNotificationChannel => 'Ouverture des lettres';

  @override
  String get openingNotificationDescription =>
      'Rappels lorsque vos lettres sont prêtes';

  @override
  String get openingReminder => 'Rappels d’ouverture';

  @override
  String get openingReminderHint => 'Nous vous préviendrons à l’ouverture.';

  @override
  String get notificationOfferTitle => 'Souhaitez-vous un rappel ?';

  @override
  String get notificationOfferBody =>
      'Autorisez les notifications pour connaître l’heure d’ouverture. Si l’autorisation est bloquée, activez-la dans les réglages système.';

  @override
  String get allowNotifications => 'Autoriser les notifications';

  @override
  String get notificationLater => 'Plus tard';

  @override
  String get notificationAccessOff =>
      'Les notifications sont désactivées dans les réglages système.';

  @override
  String get notificationSettings => 'Réglages des notifications';

  @override
  String get notificationRetry => 'Réessayer';

  @override
  String get notificationError =>
      'Impossible de mettre à jour les rappels. Réessayez.';

  @override
  String get hideDestination => 'Masquer la destination dans les notifications';

  @override
  String get openedLetter => 'Choisir les souvenirs';

  @override
  String get openedLetterNext =>
      'Relisez votre mot avant le départ. L’ajout de souvenirs et les réponses arriveront dans une prochaine mise à jour.';

  @override
  String get fiveMinuteOpeningTest =>
      'Test développeur · Ouvrir 5 minutes après scellement';

  @override
  String get fiveMinuteOpeningTestHint =>
      'Pour les nouvelles lettres scellées · Le système peut retarder les notifications.';

  @override
  String countdownHours(String value) {
    return '$value h';
  }

  @override
  String countdownMinutes(String value) {
    return '$value min';
  }

  @override
  String countdownSeconds(String value) {
    return '$value s';
  }

  @override
  String get movementConsentTitle => 'Votre voyage dans votre réponse';

  @override
  String get movementConsentPurpose =>
      'Du scellement à l’ouverture, nous enregistrons la position même si l’application est fermée ou inutilisée, pour intégrer les régions parcourues à la réponse sans garder l’application ouverte.';

  @override
  String get movementConsentStorage =>
      'Les positions restent sur cet appareil jusqu’à la suppression des traces ou de la lettre. Envoyer un résumé à l’IA nécessite un autre consentement.';

  @override
  String get movementConsentLimits =>
      'Arrêtez et supprimez les traces à tout moment dans les réglages. La position approximative suffit. L’économie d’énergie ou l’arrêt de l’app peuvent créer des interruptions.';

  @override
  String get movementServicesOff => 'Activez les services de localisation.';

  @override
  String get movementBackgroundNeeded =>
      'L’enregistrement en arrière-plan nécessite l’accès « Toujours ». Modifiez-le dans les réglages système si nécessaire.';

  @override
  String get movementError =>
      'Impossible de lire ou sauvegarder la position. Vérifiez les permissions et réessayez.';

  @override
  String get movementChecking => 'Vérification…';

  @override
  String get movementAgree => 'Accepter et autoriser la localisation';

  @override
  String get movementOpenSettings => 'Ouvrir les permissions de localisation';

  @override
  String get movementNotificationTitle => 'Enregistrement du voyage';

  @override
  String get movementNotificationBody =>
      'Positions enregistrées jusqu’à l’ouverture des lettres. Arrêt et suppression dans l’application.';

  @override
  String get movementRecords => 'Traces du voyage';

  @override
  String movementSampleCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString positions enregistrées';
  }

  @override
  String get movementRecording =>
      'Enregistrement pendant que votre lettre est scellée.';

  @override
  String get movementNotRecording =>
      'Enregistrement arrêté ou en attente d’une lettre scellée et des permissions.';

  @override
  String get movementRefresh => 'Actualiser l’état';

  @override
  String get movementStopTitle => 'Arrêter et supprimer les traces ?';

  @override
  String get movementStopBody =>
      'L’enregistrement des lettres sélectionnées sera arrêté et leurs positions supprimées. Les lettres seront conservées.';

  @override
  String get movementStopAndDelete => 'Arrêter et supprimer les traces';

  @override
  String get memoriesTitle => 'Choisissez les souvenirs de votre réponse';

  @override
  String get memoriesPurpose =>
      'Vos photos, images de vidéos et déplacements choisis serviront à créer le contenu de la lettre.';

  @override
  String get memoriesPrivacy =>
      'Seuls les éléments autorisés sont examinés. De petites copies restent sur cet appareil jusqu’à leur suppression ou celle de la lettre. Les originaux sont inchangés. L’envoi à l’IA nécessite un accord distinct.';

  @override
  String get memoriesLimited =>
      'Accès limité : seuls les éléments autorisés peuvent être choisis.';

  @override
  String get memoriesDenied =>
      'Sans accès aux photos, préparez avec votre lettre et vos déplacements autorisés.';

  @override
  String get memoriesAutoSelect => 'Choisir automatiquement';

  @override
  String get memoriesRescan => 'Choisir à nouveau';

  @override
  String get memoriesPermissions => 'Gérer l’accès aux photos';

  @override
  String get memoriesCancel => 'Annuler la sélection';

  @override
  String memoriesSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString moments conservés';
  }

  @override
  String get memoriesEmpty =>
      'Aucun média local adapté à ces dates. Vous pouvez continuer sans photos.';

  @override
  String get memoriesPartial =>
      'Certains éléments ont été échantillonnés ou sont indisponibles. Ceux uniquement dans le cloud sont ignorés. Ceci ne représente pas tout le voyage.';

  @override
  String get memoriesVideoNote =>
      'Les vidéos utilisent une seule image fixe. Vidéo et audio ne sont pas analysés.';

  @override
  String get memoriesPrepare => 'Continuer avec ces souvenirs';

  @override
  String get memoriesPrepared =>
      'Les éléments de votre réponse sont enregistrés.';

  @override
  String get memoriesTextOnly => 'Continuer sans photos';

  @override
  String get memoriesClearBody =>
      'Supprimer ces copies et continuer sans photos ? Les originaux restent inchangés.';

  @override
  String get memoriesAiPending =>
      'Les réponses IA ne sont pas encore connectées. Les éléments restent sur l’appareil sans envoi à l’IA.';

  @override
  String get memoriesError =>
      'Préparation impossible. Vérifiez l’accès ou réessayez.';

  @override
  String memoriesProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Examen de $doneString / $totalString';
  }

  @override
  String get memoriesVideo => 'Image de vidéo';

  @override
  String get memoriesPhoto => 'Photo';

  @override
  String memoriesRemove(int index) {
    final intl.NumberFormat indexNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Retirer le moment $indexString';
  }

  @override
  String get memoriesUnavailable => 'Image indisponible';

  @override
  String get replyRecordsStep => '1 · Choisir les souvenirs';

  @override
  String get replyPreparationStep => '2 · Préparer la réponse';

  @override
  String get replyPreparationTitle =>
      'Les éléments de votre réponse sont choisis';

  @override
  String get replyPreparationBody =>
      'Ces souvenirs serviront à l’IA pour créer votre réponse. Vous pouvez les modifier avant la génération.';

  @override
  String get replyChangeRecords => 'Modifier les souvenirs';

  @override
  String get replyFlowOrder => 'Choisir → Réponse IA → Lire la lettre';

  @override
  String get replyUseMovement => 'Inclure les déplacements';

  @override
  String get replyMovementPurpose =>
      'Utilisez les déplacements enregistrés pour cette lettre. Leur envoi à l’IA nécessite un accord distinct.';

  @override
  String get replyNoMovement => 'Aucun déplacement enregistré.';

  @override
  String get replyMovementExcluded => 'Déplacements exclus';

  @override
  String get recordsUsage => 'À propos des souvenirs';

  @override
  String get recordsGpsTitle => 'Ajouter vos déplacements ?';

  @override
  String get recordsGpsSubtitle =>
      'Utilisez les déplacements enregistrés en voyage.';

  @override
  String get recordsGpsSaved => 'Déplacements enregistrés';

  @override
  String get recordsPhotosTitle => 'Ajouter quelques photos ?';

  @override
  String get recordsPhotosSubtitle =>
      'Nous choisirons vos moments automatiquement.';

  @override
  String get recordsPhotosEmpty => 'Aucune photo pour ces dates.';

  @override
  String get recordsPhotosDenied =>
      'L’accès aux photos est désactivé. Continuez sans photos si vous préférez.';

  @override
  String get recordsWithoutPhotosNext => 'Suivant sans photos';

  @override
  String get recordsPickPhotos => 'Choisir des photos';

  @override
  String get recordsConfirm => 'Confirmer le choix';

  @override
  String get recordsConfirmTitle => 'Garder ces moments ?';

  @override
  String get recordsConfirmSubtitle =>
      'Nous les utiliserons avec votre lettre.';

  @override
  String get recordsTransferNote =>
      'L’envoi à l’IA nécessite un accord distinct.';

  @override
  String get recordsEditGps => 'Modifier les déplacements';

  @override
  String get recordsEditPhotos => 'Modifier les photos';

  @override
  String get recordsPhotoNotice => 'Choisir parmi les dates du voyage';

  @override
  String get recordsAllowPhotos => 'Accepter et choisir des photos';

  @override
  String get recordsLimitedShort => 'Photos autorisées uniquement';

  @override
  String get recordsPartialShort => 'Tous les éléments n’ont pas été examinés';

  @override
  String get recordsNoPhotos => 'Sans photos';
}
