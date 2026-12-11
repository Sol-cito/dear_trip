import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('zh'),
    Locale('zh', 'CN'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Dear Trip'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'You write to your trip.\nYour trip writes back.'**
  String get tagline;

  /// No description provided for @exploreApp.
  ///
  /// In en, this message translates to:
  /// **'Explore the app'**
  String get exploreApp;

  /// No description provided for @myJourneys.
  ///
  /// In en, this message translates to:
  /// **'My journeys'**
  String get myJourneys;

  /// No description provided for @emptyCollection.
  ///
  /// In en, this message translates to:
  /// **'Your correspondence will appear here.'**
  String get emptyCollection;

  /// No description provided for @setupOnly.
  ///
  /// In en, this message translates to:
  /// **'Project setup is complete. Journey creation arrives in the next milestone.'**
  String get setupOnly;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @localFirstNotice.
  ///
  /// In en, this message translates to:
  /// **'Your journeys will be stored on this device. AI and purchases are disabled during setup.'**
  String get localFirstNotice;

  /// No description provided for @writeFirstLetter.
  ///
  /// In en, this message translates to:
  /// **'Write my first letter'**
  String get writeFirstLetter;

  /// No description provided for @newJourney.
  ///
  /// In en, this message translates to:
  /// **'New journey'**
  String get newJourney;

  /// No description provided for @addressYourLetter.
  ///
  /// In en, this message translates to:
  /// **'ADDRESS YOUR LETTER'**
  String get addressYourLetter;

  /// No description provided for @whereGoing.
  ///
  /// In en, this message translates to:
  /// **'Where are we going?'**
  String get whereGoing;

  /// No description provided for @destination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get destination;

  /// No description provided for @departure.
  ///
  /// In en, this message translates to:
  /// **'Departure'**
  String get departure;

  /// No description provided for @returnDate.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get returnDate;

  /// No description provided for @replyOpens.
  ///
  /// In en, this message translates to:
  /// **'Reply opens'**
  String get replyOpens;

  /// No description provided for @tripTimezone.
  ///
  /// In en, this message translates to:
  /// **'Trip timezone'**
  String get tripTimezone;

  /// No description provided for @sealUntilTime.
  ///
  /// In en, this message translates to:
  /// **'Your letter stays sealed until this moment.'**
  String get sealUntilTime;

  /// No description provided for @continueToLetter.
  ///
  /// In en, this message translates to:
  /// **'Continue to letter'**
  String get continueToLetter;

  /// No description provided for @tripDetailsError.
  ///
  /// In en, this message translates to:
  /// **'Enter a destination and valid travel dates.'**
  String get tripDetailsError;

  /// No description provided for @invalidUnlockTime.
  ///
  /// In en, this message translates to:
  /// **'Choose a valid local opening time.'**
  String get invalidUnlockTime;

  /// No description provided for @futureTripError.
  ///
  /// In en, this message translates to:
  /// **'Choose a future trip and opening time.'**
  String get futureTripError;

  /// No description provided for @writeLetter.
  ///
  /// In en, this message translates to:
  /// **'Write a letter'**
  String get writeLetter;

  /// No description provided for @stepTwo.
  ///
  /// In en, this message translates to:
  /// **'STEP 2 / 2'**
  String get stepTwo;

  /// No description provided for @beforeWeMeet.
  ///
  /// In en, this message translates to:
  /// **'Before we meet.'**
  String get beforeWeMeet;

  /// No description provided for @dearDestination.
  ///
  /// In en, this message translates to:
  /// **'Dear {destination},'**
  String dearDestination(String destination);

  /// No description provided for @letterPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Write a few words to your trip…'**
  String get letterPlaceholder;

  /// No description provided for @characterCount.
  ///
  /// In en, this message translates to:
  /// **'{count} / {limit} characters'**
  String characterCount(int count, int limit);

  /// No description provided for @sealWarning.
  ///
  /// In en, this message translates to:
  /// **'Once sealed, you cannot read or edit this letter until the opening time.'**
  String get sealWarning;

  /// No description provided for @letterError.
  ///
  /// In en, this message translates to:
  /// **'Write a letter between 1 and {limit} characters.'**
  String letterError(int limit);

  /// No description provided for @sealMyLetter.
  ///
  /// In en, this message translates to:
  /// **'Seal my letter'**
  String get sealMyLetter;

  /// No description provided for @sealConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Put this letter in its envelope?'**
  String get sealConfirmTitle;

  /// No description provided for @sealConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'You cannot read or edit it until the chosen opening time.'**
  String get sealConfirmBody;

  /// No description provided for @tripUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This letter is unavailable.'**
  String get tripUnavailable;

  /// No description provided for @daysUntil.
  ///
  /// In en, this message translates to:
  /// **'D-{days}'**
  String daysUntil(int days);

  /// No description provided for @openingDay.
  ///
  /// In en, this message translates to:
  /// **'Opening day'**
  String get openingDay;

  /// No description provided for @hoursUntil.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String hoursUntil(int hours, int minutes);

  /// No description provided for @sealedTo.
  ///
  /// In en, this message translates to:
  /// **'TO {destination} · SEALED'**
  String sealedTo(String destination);

  /// No description provided for @untilReplyOpens.
  ///
  /// In en, this message translates to:
  /// **'Until you can prepare your reply'**
  String get untilReplyOpens;

  /// No description provided for @letterTuckedAway.
  ///
  /// In en, this message translates to:
  /// **'Your letter is tucked away until it is time.'**
  String get letterTuckedAway;

  /// No description provided for @sealedLetter.
  ///
  /// In en, this message translates to:
  /// **'Sealed letter'**
  String get sealedLetter;

  /// No description provided for @draftLetter.
  ///
  /// In en, this message translates to:
  /// **'Draft letter'**
  String get draftLetter;

  /// No description provided for @storageError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your journeys.'**
  String get storageError;

  /// No description provided for @openingPreview.
  ///
  /// In en, this message translates to:
  /// **'Opens: {moment}'**
  String openingPreview(String moment);

  /// No description provided for @automaticOpeningNote.
  ///
  /// In en, this message translates to:
  /// **'Your letter will stay sealed until after your trip.'**
  String get automaticOpeningNote;

  /// No description provided for @tripStep.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of 3'**
  String tripStep(int step);

  /// No description provided for @nextStep.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextStep;

  /// No description provided for @whenDeparting.
  ///
  /// In en, this message translates to:
  /// **'When do you leave?'**
  String get whenDeparting;

  /// No description provided for @whenReturning.
  ///
  /// In en, this message translates to:
  /// **'When do you get back?'**
  String get whenReturning;

  /// No description provided for @destinationRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a destination.'**
  String get destinationRequired;

  /// No description provided for @departureDateExpired.
  ///
  /// In en, this message translates to:
  /// **'Choose today or a later departure date.'**
  String get departureDateExpired;

  /// No description provided for @returnDateUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Choose a later return date.'**
  String get returnDateUnavailable;

  /// No description provided for @letterBodyLabel.
  ///
  /// In en, this message translates to:
  /// **'Letter text'**
  String get letterBodyLabel;

  /// No description provided for @tripLimitReached.
  ///
  /// In en, this message translates to:
  /// **'You can keep up to {limit} travel letters, including drafts. Continue a letter in your journeys.'**
  String tripLimitReached(int limit);

  /// No description provided for @tripSlotsUsed.
  ///
  /// In en, this message translates to:
  /// **'{count} of {limit} travel letters'**
  String tripSlotsUsed(int count, int limit);

  /// No description provided for @countryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryLabel;

  /// No description provided for @countrySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search countries'**
  String get countrySearchHint;

  /// No description provided for @cityOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'City (optional)'**
  String get cityOptionalLabel;

  /// No description provided for @citySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search cities'**
  String get citySearchHint;

  /// No description provided for @cityOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a city from the list, or leave it blank to travel to the country.'**
  String get cityOptionalHint;

  /// No description provided for @clearCity.
  ///
  /// In en, this message translates to:
  /// **'Clear city'**
  String get clearCity;

  /// No description provided for @destinationSelectionRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a country from the list. Choose a city from the list or leave the city blank.'**
  String get destinationSelectionRequired;

  /// No description provided for @destinationLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load destinations.'**
  String get destinationLoadError;

  /// No description provided for @retryDestinationSearch.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryDestinationSearch;

  /// No description provided for @letterActions.
  ///
  /// In en, this message translates to:
  /// **'Options for {destination}'**
  String letterActions(String destination);

  /// No description provided for @deleteLetter.
  ///
  /// In en, this message translates to:
  /// **'Delete letter'**
  String get deleteLetter;

  /// No description provided for @deleteLetterTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this letter?'**
  String get deleteLetterTitle;

  /// No description provided for @deleteLetterConfirmation.
  ///
  /// In en, this message translates to:
  /// **'The letter to {destination} will be permanently deleted.'**
  String deleteLetterConfirmation(String destination);

  /// No description provided for @deleteLetterError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the letter. Try again.'**
  String get deleteLetterError;

  /// No description provided for @resumeDraft.
  ///
  /// In en, this message translates to:
  /// **'Continue writing'**
  String get resumeDraft;

  /// No description provided for @viewEnvelope.
  ///
  /// In en, this message translates to:
  /// **'View envelope'**
  String get viewEnvelope;

  /// No description provided for @openingNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to choose your travel records'**
  String get openingNotificationTitle;

  /// No description provided for @openingNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the records for your reply from {destination}.'**
  String openingNotificationBody(String destination);

  /// No description provided for @openingNotificationPrivateBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the travel records for your reply.'**
  String get openingNotificationPrivateBody;

  /// No description provided for @openingNotificationChannel.
  ///
  /// In en, this message translates to:
  /// **'Letter openings'**
  String get openingNotificationChannel;

  /// No description provided for @openingNotificationDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders when your letters are ready to open'**
  String get openingNotificationDescription;

  /// No description provided for @openingReminder.
  ///
  /// In en, this message translates to:
  /// **'Opening reminders'**
  String get openingReminder;

  /// No description provided for @openingReminderHint.
  ///
  /// In en, this message translates to:
  /// **'We’ll remind you when your letter is ready.'**
  String get openingReminderHint;

  /// No description provided for @notificationOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Shall we remind you?'**
  String get notificationOfferTitle;

  /// No description provided for @notificationOfferBody.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications to hear when your letter opens. If permission is blocked, you can enable it in system settings.'**
  String get notificationOfferBody;

  /// No description provided for @allowNotifications.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get allowNotifications;

  /// No description provided for @notificationLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get notificationLater;

  /// No description provided for @notificationAccessOff.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off in system settings.'**
  String get notificationAccessOff;

  /// No description provided for @notificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get notificationSettings;

  /// No description provided for @notificationRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get notificationRetry;

  /// No description provided for @notificationError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t update reminders. Please try again.'**
  String get notificationError;

  /// No description provided for @hideDestination.
  ///
  /// In en, this message translates to:
  /// **'Hide destination in notifications'**
  String get hideDestination;

  /// No description provided for @openedLetter.
  ///
  /// In en, this message translates to:
  /// **'Choose travel records'**
  String get openedLetter;

  /// No description provided for @openedLetterNext.
  ///
  /// In en, this message translates to:
  /// **'Keep this greeting close. Adding memories and receiving a reply will be available in a later update.'**
  String get openedLetterNext;

  /// No description provided for @fiveMinuteOpeningTest.
  ///
  /// In en, this message translates to:
  /// **'Developer test · Open 5 minutes after sealing'**
  String get fiveMinuteOpeningTest;

  /// No description provided for @fiveMinuteOpeningTestHint.
  ///
  /// In en, this message translates to:
  /// **'Applies to newly sealed letters · The OS may delay notifications.'**
  String get fiveMinuteOpeningTestHint;

  /// No description provided for @countdownHours.
  ///
  /// In en, this message translates to:
  /// **'{value}h'**
  String countdownHours(String value);

  /// No description provided for @countdownMinutes.
  ///
  /// In en, this message translates to:
  /// **'{value}m'**
  String countdownMinutes(String value);

  /// No description provided for @countdownSeconds.
  ///
  /// In en, this message translates to:
  /// **'{value}s'**
  String countdownSeconds(String value);

  /// No description provided for @movementConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Bring your journey into the reply'**
  String get movementConsentTitle;

  /// No description provided for @movementConsentPurpose.
  ///
  /// In en, this message translates to:
  /// **'From sealing until opening, we record location even when the app is closed or not in use. This helps include the places you travel through without keeping the app open.'**
  String get movementConsentPurpose;

  /// No description provided for @movementConsentStorage.
  ///
  /// In en, this message translates to:
  /// **'Locations stay on this device until you delete the records or letter. Sending a movement summary to AI needs separate consent.'**
  String get movementConsentStorage;

  /// No description provided for @movementConsentLimits.
  ///
  /// In en, this message translates to:
  /// **'Stop and delete records anytime in Settings. Approximate location works too. Battery saving or a stopped app can cause gaps.'**
  String get movementConsentLimits;

  /// No description provided for @movementServicesOff.
  ///
  /// In en, this message translates to:
  /// **'Turn on location services to continue.'**
  String get movementServicesOff;

  /// No description provided for @movementBackgroundNeeded.
  ///
  /// In en, this message translates to:
  /// **'Background recording needs “Allow all the time” / “Always” access. Enable it in system settings if the prompt is unavailable.'**
  String get movementBackgroundNeeded;

  /// No description provided for @movementError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t access or save location. Check permissions and try again.'**
  String get movementError;

  /// No description provided for @movementChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get movementChecking;

  /// No description provided for @movementAgree.
  ///
  /// In en, this message translates to:
  /// **'Agree and allow location'**
  String get movementAgree;

  /// No description provided for @movementOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open location permissions'**
  String get movementOpenSettings;

  /// No description provided for @movementNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Recording your journey'**
  String get movementNotificationTitle;

  /// No description provided for @movementNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Location is recorded until your sealed letters open. Stop and delete records in the app.'**
  String get movementNotificationBody;

  /// No description provided for @movementRecords.
  ///
  /// In en, this message translates to:
  /// **'Journey records'**
  String get movementRecords;

  /// No description provided for @movementSampleCount.
  ///
  /// In en, this message translates to:
  /// **'{count} location records saved'**
  String movementSampleCount(int count);

  /// No description provided for @movementRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording while your sealed letter waits.'**
  String get movementRecording;

  /// No description provided for @movementNotRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording is stopped or waiting for an eligible letter and location permission.'**
  String get movementNotRecording;

  /// No description provided for @movementRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh status'**
  String get movementRefresh;

  /// No description provided for @movementStopTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop and delete movement records?'**
  String get movementStopTitle;

  /// No description provided for @movementStopBody.
  ///
  /// In en, this message translates to:
  /// **'Recording for the selected letter(s) will stop and their saved locations will be deleted. Your letters stay saved.'**
  String get movementStopBody;

  /// No description provided for @movementStopAndDelete.
  ///
  /// In en, this message translates to:
  /// **'Stop and delete records'**
  String get movementStopAndDelete;

  /// No description provided for @memoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose records for your reply'**
  String get memoriesTitle;

  /// No description provided for @memoriesPurpose.
  ///
  /// In en, this message translates to:
  /// **'Your chosen photos, video stills and movement records will shape the letter and its contents.'**
  String get memoriesPurpose;

  /// No description provided for @memoriesPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Only the library access you allow is used. Small copies stay on this device until you remove them or delete the letter. Originals stay unchanged. AI transfer needs separate consent.'**
  String get memoriesPrivacy;

  /// No description provided for @memoriesLimited.
  ///
  /// In en, this message translates to:
  /// **'Limited access: we can choose only from the items you allow.'**
  String get memoriesLimited;

  /// No description provided for @memoriesDenied.
  ///
  /// In en, this message translates to:
  /// **'Photo access is off. You can still prepare from your letter and permitted movement records.'**
  String get memoriesDenied;

  /// No description provided for @memoriesAutoSelect.
  ///
  /// In en, this message translates to:
  /// **'Auto-select travel memories'**
  String get memoriesAutoSelect;

  /// No description provided for @memoriesRescan.
  ///
  /// In en, this message translates to:
  /// **'Choose again'**
  String get memoriesRescan;

  /// No description provided for @memoriesPermissions.
  ///
  /// In en, this message translates to:
  /// **'Manage photo access'**
  String get memoriesPermissions;

  /// No description provided for @memoriesCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel selection'**
  String get memoriesCancel;

  /// No description provided for @memoriesSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} moments kept'**
  String memoriesSelected(int count);

  /// No description provided for @memoriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No suitable local media found in these dates. You can continue without photos.'**
  String get memoriesEmpty;

  /// No description provided for @memoriesPartial.
  ///
  /// In en, this message translates to:
  /// **'Some items were sampled or unavailable. Cloud-only items are skipped. These are suggestions, not a complete travel record.'**
  String get memoriesPartial;

  /// No description provided for @memoriesVideoNote.
  ///
  /// In en, this message translates to:
  /// **'Videos use one still image; video and audio are not analyzed.'**
  String get memoriesVideoNote;

  /// No description provided for @memoriesPrepare.
  ///
  /// In en, this message translates to:
  /// **'Continue with these records'**
  String get memoriesPrepare;

  /// No description provided for @memoriesPrepared.
  ///
  /// In en, this message translates to:
  /// **'Your reply materials are saved.'**
  String get memoriesPrepared;

  /// No description provided for @memoriesTextOnly.
  ///
  /// In en, this message translates to:
  /// **'Continue without photos'**
  String get memoriesTextOnly;

  /// No description provided for @memoriesClearBody.
  ///
  /// In en, this message translates to:
  /// **'Delete these saved copies and prepare without photos? Your originals stay unchanged.'**
  String get memoriesClearBody;

  /// No description provided for @memoriesAiPending.
  ///
  /// In en, this message translates to:
  /// **'AI replies are not connected yet. This saves materials locally and sends nothing to AI.'**
  String get memoriesAiPending;

  /// No description provided for @memoriesError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t prepare memories. Check access or try again.'**
  String get memoriesError;

  /// No description provided for @memoriesProgress.
  ///
  /// In en, this message translates to:
  /// **'Reviewing {done} / {total}'**
  String memoriesProgress(int done, int total);

  /// No description provided for @memoriesVideo.
  ///
  /// In en, this message translates to:
  /// **'Video still'**
  String get memoriesVideo;

  /// No description provided for @memoriesPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get memoriesPhoto;

  /// No description provided for @memoriesRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove moment {index}'**
  String memoriesRemove(int index);

  /// No description provided for @memoriesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Image unavailable'**
  String get memoriesUnavailable;

  /// No description provided for @replyRecordsStep.
  ///
  /// In en, this message translates to:
  /// **'1 · Choose records'**
  String get replyRecordsStep;

  /// No description provided for @replyPreparationStep.
  ///
  /// In en, this message translates to:
  /// **'2 · Prepare your reply'**
  String get replyPreparationStep;

  /// No description provided for @replyPreparationTitle.
  ///
  /// In en, this message translates to:
  /// **'Your reply materials are selected'**
  String get replyPreparationTitle;

  /// No description provided for @replyPreparationBody.
  ///
  /// In en, this message translates to:
  /// **'These are the records to use when AI creates your reply. You can change your selection before continuing to generation.'**
  String get replyPreparationBody;

  /// No description provided for @replyChangeRecords.
  ///
  /// In en, this message translates to:
  /// **'Change records'**
  String get replyChangeRecords;

  /// No description provided for @replyFlowOrder.
  ///
  /// In en, this message translates to:
  /// **'Choose records → AI reply → Read letter'**
  String get replyFlowOrder;

  /// No description provided for @replyUseMovement.
  ///
  /// In en, this message translates to:
  /// **'Include movement records'**
  String get replyUseMovement;

  /// No description provided for @replyMovementPurpose.
  ///
  /// In en, this message translates to:
  /// **'Use the movement records saved for this letter. Sending them to AI requires separate consent.'**
  String get replyMovementPurpose;

  /// No description provided for @replyNoMovement.
  ///
  /// In en, this message translates to:
  /// **'No movement records saved.'**
  String get replyNoMovement;

  /// No description provided for @replyMovementExcluded.
  ///
  /// In en, this message translates to:
  /// **'Movement records excluded'**
  String get replyMovementExcluded;

  /// No description provided for @recordsUsage.
  ///
  /// In en, this message translates to:
  /// **'About these records'**
  String get recordsUsage;

  /// No description provided for @recordsGpsTitle.
  ///
  /// In en, this message translates to:
  /// **'Bring your journey along?'**
  String get recordsGpsTitle;

  /// No description provided for @recordsGpsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use the movement saved during your trip.'**
  String get recordsGpsSubtitle;

  /// No description provided for @recordsGpsSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved movement records'**
  String get recordsGpsSaved;

  /// No description provided for @recordsPhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a few moments?'**
  String get recordsPhotosTitle;

  /// No description provided for @recordsPhotosSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We’ll find moments from your trip.'**
  String get recordsPhotosSubtitle;

  /// No description provided for @recordsPhotosEmpty.
  ///
  /// In en, this message translates to:
  /// **'No photos found for these dates.'**
  String get recordsPhotosEmpty;

  /// No description provided for @recordsPhotosDenied.
  ///
  /// In en, this message translates to:
  /// **'Photo access is off. You can continue without photos.'**
  String get recordsPhotosDenied;

  /// No description provided for @recordsWithoutPhotosNext.
  ///
  /// In en, this message translates to:
  /// **'Next without photos'**
  String get recordsWithoutPhotosNext;

  /// No description provided for @recordsPickPhotos.
  ///
  /// In en, this message translates to:
  /// **'Choose photos'**
  String get recordsPickPhotos;

  /// No description provided for @recordsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm selection'**
  String get recordsConfirm;

  /// No description provided for @recordsConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep these moments?'**
  String get recordsConfirmTitle;

  /// No description provided for @recordsConfirmSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We’ll use them with the letter you wrote.'**
  String get recordsConfirmSubtitle;

  /// No description provided for @recordsTransferNote.
  ///
  /// In en, this message translates to:
  /// **'Sending to AI requires separate consent.'**
  String get recordsTransferNote;

  /// No description provided for @recordsEditGps.
  ///
  /// In en, this message translates to:
  /// **'Change movement selection'**
  String get recordsEditGps;

  /// No description provided for @recordsEditPhotos.
  ///
  /// In en, this message translates to:
  /// **'Change photo selection'**
  String get recordsEditPhotos;

  /// No description provided for @recordsPhotoNotice.
  ///
  /// In en, this message translates to:
  /// **'Choose from your travel dates'**
  String get recordsPhotoNotice;

  /// No description provided for @recordsAllowPhotos.
  ///
  /// In en, this message translates to:
  /// **'Agree and choose photos'**
  String get recordsAllowPhotos;

  /// No description provided for @recordsLimitedShort.
  ///
  /// In en, this message translates to:
  /// **'Selected photos only'**
  String get recordsLimitedShort;

  /// No description provided for @recordsPartialShort.
  ///
  /// In en, this message translates to:
  /// **'Not every item was reviewed'**
  String get recordsPartialShort;

  /// No description provided for @recordsNoPhotos.
  ///
  /// In en, this message translates to:
  /// **'No photos'**
  String get recordsNoPhotos;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'ja',
    'ko',
    'pt',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'CN':
            return AppLocalizationsZhCn();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
