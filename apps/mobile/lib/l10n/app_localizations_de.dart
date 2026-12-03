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
  String get tagline => 'Schreib deiner Reise. Deine Reise schreibt zurück.';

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
}
