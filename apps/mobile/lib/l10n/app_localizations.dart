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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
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
    Locale('zh', 'CN')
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
  /// **'Until your reply opens'**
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
  /// **'Time to open your letter'**
  String get openingNotificationTitle;

  /// No description provided for @openingNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Open your letter to {destination}.'**
  String openingNotificationBody(String destination);

  /// No description provided for @openingNotificationPrivateBody.
  ///
  /// In en, this message translates to:
  /// **'Open your sealed letter.'**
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
  /// **'Your letter is open'**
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
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en', 'es', 'fr', 'ja', 'ko', 'pt', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt': {
  switch (locale.countryCode) {
    case 'BR': return AppLocalizationsPtBr();
   }
  break;
   }
    case 'zh': {
  switch (locale.countryCode) {
    case 'CN': return AppLocalizationsZhCn();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return AppLocalizationsDe();
    case 'en': return AppLocalizationsEn();
    case 'es': return AppLocalizationsEs();
    case 'fr': return AppLocalizationsFr();
    case 'ja': return AppLocalizationsJa();
    case 'ko': return AppLocalizationsKo();
    case 'pt': return AppLocalizationsPt();
    case 'zh': return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
