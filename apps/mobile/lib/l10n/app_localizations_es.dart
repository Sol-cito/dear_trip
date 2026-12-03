// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Dear Trip';

  @override
  String get tagline => 'Escríbele a tu viaje. Tu viaje te responderá.';

  @override
  String get exploreApp => 'Explorar la aplicación';

  @override
  String get myJourneys => 'Mis viajes';

  @override
  String get emptyCollection => 'Tu correspondencia aparecerá aquí.';

  @override
  String get setupOnly => 'El proyecto está preparado. Podrás crear viajes en la próxima etapa.';

  @override
  String get settings => 'Ajustes';

  @override
  String get back => 'Atrás';

  @override
  String get localFirstNotice => 'Tus viajes se guardarán en este dispositivo. La IA y las compras están desactivadas durante la preparación.';
}
