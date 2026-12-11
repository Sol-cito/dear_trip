// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Dear Trip';

  @override
  String get tagline => 'You write to your trip.\nYour trip writes back.';

  @override
  String get exploreApp => 'Explore the app';

  @override
  String get myJourneys => 'My journeys';

  @override
  String get emptyCollection => 'Your correspondence will appear here.';

  @override
  String get setupOnly =>
      'Project setup is complete. Journey creation arrives in the next milestone.';

  @override
  String get settings => 'Settings';

  @override
  String get back => 'Back';

  @override
  String get localFirstNotice =>
      'Your journeys will be stored on this device. AI and purchases are disabled during setup.';

  @override
  String get writeFirstLetter => 'Write my first letter';

  @override
  String get newJourney => 'New journey';

  @override
  String get addressYourLetter => 'ADDRESS YOUR LETTER';

  @override
  String get whereGoing => 'Where are we going?';

  @override
  String get destination => 'Destination';

  @override
  String get departure => 'Departure';

  @override
  String get returnDate => 'Return';

  @override
  String get replyOpens => 'Reply opens';

  @override
  String get tripTimezone => 'Trip timezone';

  @override
  String get sealUntilTime => 'Your letter stays sealed until this moment.';

  @override
  String get continueToLetter => 'Continue to letter';

  @override
  String get tripDetailsError => 'Enter a destination and valid travel dates.';

  @override
  String get invalidUnlockTime => 'Choose a valid local opening time.';

  @override
  String get futureTripError => 'Choose a future trip and opening time.';

  @override
  String get writeLetter => 'Write a letter';

  @override
  String get stepTwo => 'STEP 2 / 2';

  @override
  String get beforeWeMeet => 'Before we meet.';

  @override
  String dearDestination(String destination) {
    return 'Dear $destination,';
  }

  @override
  String get letterPlaceholder => 'Write a few words to your trip…';

  @override
  String characterCount(int count, int limit) {
    return '$count / $limit characters';
  }

  @override
  String get sealWarning =>
      'Once sealed, you cannot read or edit this letter until the opening time.';

  @override
  String letterError(int limit) {
    return 'Write a letter between 1 and $limit characters.';
  }

  @override
  String get sealMyLetter => 'Seal my letter';

  @override
  String get sealConfirmTitle => 'Put this letter in its envelope?';

  @override
  String get sealConfirmBody =>
      'You cannot read or edit it until the chosen opening time.';

  @override
  String get tripUnavailable => 'This letter is unavailable.';

  @override
  String daysUntil(int days) {
    return 'D-$days';
  }

  @override
  String get openingDay => 'Opening day';

  @override
  String hoursUntil(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String sealedTo(String destination) {
    return 'TO $destination · SEALED';
  }

  @override
  String get untilReplyOpens => 'Until you can prepare your reply';

  @override
  String get letterTuckedAway => 'Your letter is tucked away until it is time.';

  @override
  String get sealedLetter => 'Sealed letter';

  @override
  String get draftLetter => 'Draft letter';

  @override
  String get storageError => 'Could not load your journeys.';

  @override
  String openingPreview(String moment) {
    return 'Opens: $moment';
  }

  @override
  String get automaticOpeningNote =>
      'Your letter will stay sealed until after your trip.';

  @override
  String tripStep(int step) {
    return 'Step $step of 3';
  }

  @override
  String get nextStep => 'Next';

  @override
  String get whenDeparting => 'When do you leave?';

  @override
  String get whenReturning => 'When do you get back?';

  @override
  String get destinationRequired => 'Enter a destination.';

  @override
  String get departureDateExpired => 'Choose today or a later departure date.';

  @override
  String get returnDateUnavailable => 'Choose a later return date.';

  @override
  String get letterBodyLabel => 'Letter text';

  @override
  String tripLimitReached(int limit) {
    return 'You can keep up to $limit travel letters, including drafts. Continue a letter in your journeys.';
  }

  @override
  String tripSlotsUsed(int count, int limit) {
    return '$count of $limit travel letters';
  }

  @override
  String get countryLabel => 'Country';

  @override
  String get countrySearchHint => 'Search countries';

  @override
  String get cityOptionalLabel => 'City (optional)';

  @override
  String get citySearchHint => 'Search cities';

  @override
  String get cityOptionalHint =>
      'Choose a city from the list, or leave it blank to travel to the country.';

  @override
  String get clearCity => 'Clear city';

  @override
  String get destinationSelectionRequired =>
      'Choose a country from the list. Choose a city from the list or leave the city blank.';

  @override
  String get destinationLoadError => 'Could not load destinations.';

  @override
  String get retryDestinationSearch => 'Retry';

  @override
  String letterActions(String destination) {
    return 'Options for $destination';
  }

  @override
  String get deleteLetter => 'Delete letter';

  @override
  String get deleteLetterTitle => 'Delete this letter?';

  @override
  String deleteLetterConfirmation(String destination) {
    return 'The letter to $destination will be permanently deleted.';
  }

  @override
  String get deleteLetterError => 'Could not delete the letter. Try again.';

  @override
  String get resumeDraft => 'Continue writing';

  @override
  String get viewEnvelope => 'View envelope';

  @override
  String get openingNotificationTitle => 'Time to choose your travel records';

  @override
  String openingNotificationBody(String destination) {
    return 'Choose the records for your reply from $destination.';
  }

  @override
  String get openingNotificationPrivateBody =>
      'Choose the travel records for your reply.';

  @override
  String get openingNotificationChannel => 'Letter openings';

  @override
  String get openingNotificationDescription =>
      'Reminders when your letters are ready to open';

  @override
  String get openingReminder => 'Opening reminders';

  @override
  String get openingReminderHint =>
      'We’ll remind you when your letter is ready.';

  @override
  String get notificationOfferTitle => 'Shall we remind you?';

  @override
  String get notificationOfferBody =>
      'Allow notifications to hear when your letter opens. If permission is blocked, you can enable it in system settings.';

  @override
  String get allowNotifications => 'Allow notifications';

  @override
  String get notificationLater => 'Later';

  @override
  String get notificationAccessOff =>
      'Notifications are off in system settings.';

  @override
  String get notificationSettings => 'Notification settings';

  @override
  String get notificationRetry => 'Retry';

  @override
  String get notificationError =>
      'Couldn’t update reminders. Please try again.';

  @override
  String get hideDestination => 'Hide destination in notifications';

  @override
  String get openedLetter => 'Choose travel records';

  @override
  String get openedLetterNext =>
      'Keep this greeting close. Adding memories and receiving a reply will be available in a later update.';

  @override
  String get fiveMinuteOpeningTest =>
      'Developer test · Open 5 minutes after sealing';

  @override
  String get fiveMinuteOpeningTestHint =>
      'Applies to newly sealed letters · The OS may delay notifications.';

  @override
  String countdownHours(String value) {
    return '${value}h';
  }

  @override
  String countdownMinutes(String value) {
    return '${value}m';
  }

  @override
  String countdownSeconds(String value) {
    return '${value}s';
  }

  @override
  String get movementConsentTitle => 'Bring your journey into the reply';

  @override
  String get movementConsentPurpose =>
      'From sealing until opening, we record location even when the app is closed or not in use. This helps include the places you travel through without keeping the app open.';

  @override
  String get movementConsentStorage =>
      'Locations stay on this device until you delete the records or letter. Sending a movement summary to AI needs separate consent.';

  @override
  String get movementConsentLimits =>
      'Stop and delete records anytime in Settings. Approximate location works too. Battery saving or a stopped app can cause gaps.';

  @override
  String get movementServicesOff => 'Turn on location services to continue.';

  @override
  String get movementBackgroundNeeded =>
      'Background recording needs “Allow all the time” / “Always” access. Enable it in system settings if the prompt is unavailable.';

  @override
  String get movementError =>
      'Couldn’t access or save location. Check permissions and try again.';

  @override
  String get movementChecking => 'Checking…';

  @override
  String get movementAgree => 'Agree and allow location';

  @override
  String get movementOpenSettings => 'Open location permissions';

  @override
  String get movementNotificationTitle => 'Recording your journey';

  @override
  String get movementNotificationBody =>
      'Location is recorded until your sealed letters open. Stop and delete records in the app.';

  @override
  String get movementRecords => 'Journey records';

  @override
  String movementSampleCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString location records saved';
  }

  @override
  String get movementRecording => 'Recording while your sealed letter waits.';

  @override
  String get movementNotRecording =>
      'Recording is stopped or waiting for an eligible letter and location permission.';

  @override
  String get movementRefresh => 'Refresh status';

  @override
  String get movementStopTitle => 'Stop and delete movement records?';

  @override
  String get movementStopBody =>
      'Recording for the selected letter(s) will stop and their saved locations will be deleted. Your letters stay saved.';

  @override
  String get movementStopAndDelete => 'Stop and delete records';

  @override
  String get memoriesTitle => 'Choose records for your reply';

  @override
  String get memoriesPurpose =>
      'Your chosen photos, video stills and movement records will shape the letter and its contents.';

  @override
  String get memoriesPrivacy =>
      'Only the library access you allow is used. Small copies stay on this device until you remove them or delete the letter. Originals stay unchanged. AI transfer needs separate consent.';

  @override
  String get memoriesLimited =>
      'Limited access: we can choose only from the items you allow.';

  @override
  String get memoriesDenied =>
      'Photo access is off. You can still prepare from your letter and permitted movement records.';

  @override
  String get memoriesAutoSelect => 'Auto-select travel memories';

  @override
  String get memoriesRescan => 'Choose again';

  @override
  String get memoriesPermissions => 'Manage photo access';

  @override
  String get memoriesCancel => 'Cancel selection';

  @override
  String memoriesSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString moments kept';
  }

  @override
  String get memoriesEmpty =>
      'No suitable local media found in these dates. You can continue without photos.';

  @override
  String get memoriesPartial =>
      'Some items were sampled or unavailable. Cloud-only items are skipped. These are suggestions, not a complete travel record.';

  @override
  String get memoriesVideoNote =>
      'Videos use one still image; video and audio are not analyzed.';

  @override
  String get memoriesPrepare => 'Continue with these records';

  @override
  String get memoriesPrepared => 'Your reply materials are saved.';

  @override
  String get memoriesTextOnly => 'Continue without photos';

  @override
  String get memoriesClearBody =>
      'Delete these saved copies and prepare without photos? Your originals stay unchanged.';

  @override
  String get memoriesAiPending =>
      'AI replies are not connected yet. This saves materials locally and sends nothing to AI.';

  @override
  String get memoriesError =>
      'Couldn’t prepare memories. Check access or try again.';

  @override
  String memoriesProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Reviewing $doneString / $totalString';
  }

  @override
  String get memoriesVideo => 'Video still';

  @override
  String get memoriesPhoto => 'Photo';

  @override
  String memoriesRemove(int index) {
    final intl.NumberFormat indexNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Remove moment $indexString';
  }

  @override
  String get memoriesUnavailable => 'Image unavailable';

  @override
  String get replyRecordsStep => '1 · Choose records';

  @override
  String get replyPreparationStep => '2 · Prepare your reply';

  @override
  String get replyPreparationTitle => 'Your reply materials are selected';

  @override
  String get replyPreparationBody =>
      'These are the records to use when AI creates your reply. You can change your selection before continuing to generation.';

  @override
  String get replyChangeRecords => 'Change records';

  @override
  String get replyFlowOrder => 'Choose records → AI reply → Read letter';

  @override
  String get replyUseMovement => 'Include movement records';

  @override
  String get replyMovementPurpose =>
      'Use the movement records saved for this letter. Sending them to AI requires separate consent.';

  @override
  String get replyNoMovement => 'No movement records saved.';

  @override
  String get replyMovementExcluded => 'Movement records excluded';

  @override
  String get recordsUsage => 'About these records';

  @override
  String get recordsGpsTitle => 'Bring your journey along?';

  @override
  String get recordsGpsSubtitle => 'Use the movement saved during your trip.';

  @override
  String get recordsGpsSaved => 'Saved movement records';

  @override
  String get recordsPhotosTitle => 'Add a few moments?';

  @override
  String get recordsPhotosSubtitle => 'We’ll find moments from your trip.';

  @override
  String get recordsPhotosEmpty => 'No photos found for these dates.';

  @override
  String get recordsPhotosDenied =>
      'Photo access is off. You can continue without photos.';

  @override
  String get recordsWithoutPhotosNext => 'Next without photos';

  @override
  String get recordsPickPhotos => 'Choose photos';

  @override
  String get recordsConfirm => 'Confirm selection';

  @override
  String get recordsConfirmTitle => 'Keep these moments?';

  @override
  String get recordsConfirmSubtitle =>
      'We’ll use them with the letter you wrote.';

  @override
  String get recordsTransferNote => 'Sending to AI requires separate consent.';

  @override
  String get recordsEditGps => 'Change movement selection';

  @override
  String get recordsEditPhotos => 'Change photo selection';

  @override
  String get recordsPhotoNotice => 'Choose from your travel dates';

  @override
  String get recordsAllowPhotos => 'Agree and choose photos';

  @override
  String get recordsLimitedShort => 'Selected photos only';

  @override
  String get recordsPartialShort => 'Not every item was reviewed';

  @override
  String get recordsNoPhotos => 'No photos';
}
