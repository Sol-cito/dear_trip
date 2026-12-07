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
  String get setupOnly => 'Project setup is complete. Journey creation arrives in the next milestone.';

  @override
  String get settings => 'Settings';

  @override
  String get back => 'Back';

  @override
  String get localFirstNotice => 'Your journeys will be stored on this device. AI and purchases are disabled during setup.';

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
  String get sealWarning => 'Once sealed, you cannot read or edit this letter until the opening time.';

  @override
  String letterError(int limit) {
    return 'Write a letter between 1 and $limit characters.';
  }

  @override
  String get sealMyLetter => 'Seal my letter';

  @override
  String get sealConfirmTitle => 'Put this letter in its envelope?';

  @override
  String get sealConfirmBody => 'You cannot read or edit it until the chosen opening time.';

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
  String get untilReplyOpens => 'Until your reply opens';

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
  String get automaticOpeningNote => 'Your letter will stay sealed until after your trip.';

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
  String get cityOptionalHint => 'Choose a city from the list, or leave it blank to travel to the country.';

  @override
  String get clearCity => 'Clear city';

  @override
  String get destinationSelectionRequired => 'Choose a country from the list. Choose a city from the list or leave the city blank.';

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
  String get openingNotificationTitle => 'Time to open your letter';

  @override
  String openingNotificationBody(String destination) {
    return 'Open your letter to $destination.';
  }

  @override
  String get openingNotificationPrivateBody => 'Open your sealed letter.';

  @override
  String get openingNotificationChannel => 'Letter openings';

  @override
  String get openingNotificationDescription => 'Reminders when your letters are ready to open';

  @override
  String get openingReminder => 'Opening reminders';

  @override
  String get openingReminderHint => 'We’ll remind you when your letter is ready.';

  @override
  String get notificationOfferTitle => 'Shall we remind you?';

  @override
  String get notificationOfferBody => 'Allow notifications to hear when your letter opens. If permission is blocked, you can enable it in system settings.';

  @override
  String get allowNotifications => 'Allow notifications';

  @override
  String get notificationLater => 'Later';

  @override
  String get notificationAccessOff => 'Notifications are off in system settings.';

  @override
  String get notificationSettings => 'Notification settings';

  @override
  String get notificationRetry => 'Retry';

  @override
  String get notificationError => 'Couldn’t update reminders. Please try again.';

  @override
  String get hideDestination => 'Hide destination in notifications';

  @override
  String get openedLetter => 'Your letter is open';

  @override
  String get openedLetterNext => 'Keep this greeting close. Adding memories and receiving a reply will be available in a later update.';

  @override
  String get fiveMinuteOpeningTest => 'Developer test · Open 5 minutes after sealing';

  @override
  String get fiveMinuteOpeningTestHint => 'Applies to newly sealed letters · The OS may delay notifications.';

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
}
