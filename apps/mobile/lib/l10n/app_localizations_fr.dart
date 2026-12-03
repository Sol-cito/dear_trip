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
  String get tagline => 'Écrivez à votre voyage. Il vous répondra.';

  @override
  String get exploreApp => 'Découvrir l’application';

  @override
  String get myJourneys => 'Mes voyages';

  @override
  String get emptyCollection => 'Votre correspondance apparaîtra ici.';

  @override
  String get setupOnly => 'Le projet est prêt. La création de voyages arrivera à la prochaine étape.';

  @override
  String get settings => 'Paramètres';

  @override
  String get back => 'Retour';

  @override
  String get localFirstNotice => 'Vos voyages seront conservés sur cet appareil. L’IA et les achats sont désactivés pendant la préparation.';
}
