// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Dear Trip';

  @override
  String get tagline => 'Escreva para sua viagem. Sua viagem responde.';

  @override
  String get exploreApp => 'Explorar o aplicativo';

  @override
  String get myJourneys => 'Minhas viagens';

  @override
  String get emptyCollection => 'Suas cartas aparecerão aqui.';

  @override
  String get setupOnly => 'O projeto está preparado. A criação de viagens virá na próxima etapa.';

  @override
  String get settings => 'Configurações';

  @override
  String get back => 'Voltar';

  @override
  String get localFirstNotice => 'Suas viagens serão armazenadas neste dispositivo. IA e compras estão desativadas durante a preparação.';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr(): super('pt_BR');

  @override
  String get appName => 'Dear Trip';

  @override
  String get tagline => 'Escreva para sua viagem. Sua viagem responde.';

  @override
  String get exploreApp => 'Explorar o aplicativo';

  @override
  String get myJourneys => 'Minhas viagens';

  @override
  String get emptyCollection => 'Suas cartas aparecerão aqui.';

  @override
  String get setupOnly => 'O projeto está preparado. A criação de viagens virá na próxima etapa.';

  @override
  String get settings => 'Configurações';

  @override
  String get back => 'Voltar';

  @override
  String get localFirstNotice => 'Suas viagens serão armazenadas neste dispositivo. IA e compras estão desativadas durante a preparação.';
}
