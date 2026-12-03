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
  String get tagline => 'You write to your trip. Your trip writes back.';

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
}
