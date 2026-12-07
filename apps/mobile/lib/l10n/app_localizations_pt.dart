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
  String get tagline => 'Escreva para sua viagem.\nSua viagem responde.';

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

  @override
  String get writeFirstLetter => 'Escrever a primeira carta';

  @override
  String get newJourney => 'Nova viagem';

  @override
  String get addressYourLetter => 'ENDERECE SUA CARTA';

  @override
  String get whereGoing => 'Para onde vamos?';

  @override
  String get destination => 'Destino';

  @override
  String get departure => 'Partida';

  @override
  String get returnDate => 'Retorno';

  @override
  String get replyOpens => 'A resposta abre em';

  @override
  String get tripTimezone => 'Fuso horário da viagem';

  @override
  String get sealUntilTime => 'Sua carta ficará lacrada até esse momento.';

  @override
  String get continueToLetter => 'Continuar para a carta';

  @override
  String get tripDetailsError => 'Informe um destino e datas válidas.';

  @override
  String get invalidUnlockTime => 'Escolha um horário local válido.';

  @override
  String get futureTripError => 'Escolha uma viagem e abertura futuras.';

  @override
  String get writeLetter => 'Escrever uma carta';

  @override
  String get stepTwo => 'ETAPA 2 / 2';

  @override
  String get beforeWeMeet => 'Antes de nos conhecermos.';

  @override
  String dearDestination(String destination) {
    return 'Querido $destination,';
  }

  @override
  String get letterPlaceholder => 'Escreva algumas palavras para sua viagem…';

  @override
  String characterCount(int count, int limit) {
    return '$count / $limit caracteres';
  }

  @override
  String get sealWarning => 'Depois de lacrada, a carta não poderá ser lida nem editada até a abertura.';

  @override
  String letterError(int limit) {
    return 'Escreva uma carta de 1 a $limit caracteres.';
  }

  @override
  String get sealMyLetter => 'Lacrar minha carta';

  @override
  String get sealConfirmTitle => 'Colocar a carta no envelope?';

  @override
  String get sealConfirmBody => 'Você não poderá ler nem editar até a abertura.';

  @override
  String get tripUnavailable => 'Esta carta não está disponível.';

  @override
  String daysUntil(int days) {
    return 'D-$days';
  }

  @override
  String get openingDay => 'Dia da abertura';

  @override
  String hoursUntil(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String sealedTo(String destination) {
    return 'PARA $destination · LACRADA';
  }

  @override
  String get untilReplyOpens => 'Até sua resposta abrir';

  @override
  String get letterTuckedAway => 'Sua carta está guardada até a hora chegar.';

  @override
  String get sealedLetter => 'Carta lacrada';

  @override
  String get draftLetter => 'Rascunho';

  @override
  String get storageError => 'Não foi possível carregar suas viagens.';

  @override
  String openingPreview(String moment) {
    return 'Abertura: $moment';
  }

  @override
  String get automaticOpeningNote => 'Sua carta ficará lacrada até depois da viagem.';

  @override
  String tripStep(int step) {
    return 'Etapa $step de 3';
  }

  @override
  String get nextStep => 'Avançar';

  @override
  String get whenDeparting => 'Quando você vai partir?';

  @override
  String get whenReturning => 'Quando você vai voltar?';

  @override
  String get destinationRequired => 'Informe um destino.';

  @override
  String get departureDateExpired => 'Escolha hoje ou uma data de partida posterior.';

  @override
  String get returnDateUnavailable => 'Escolha uma data de retorno posterior.';

  @override
  String get letterBodyLabel => 'Texto da carta';

  @override
  String tripLimitReached(int limit) {
    return 'Você pode guardar até $limit cartas de viagem, incluindo rascunhos. Continue uma carta nas suas viagens.';
  }

  @override
  String tripSlotsUsed(int count, int limit) {
    return '$count de $limit cartas de viagem';
  }

  @override
  String get countryLabel => 'País';

  @override
  String get countrySearchHint => 'Buscar países';

  @override
  String get cityOptionalLabel => 'Cidade (opcional)';

  @override
  String get citySearchHint => 'Buscar cidades';

  @override
  String get cityOptionalHint => 'Escolha uma cidade na lista ou deixe o campo vazio.';

  @override
  String get clearCity => 'Limpar cidade';

  @override
  String get destinationSelectionRequired => 'Escolha um país na lista. Escolha uma cidade na lista ou deixe o campo vazio.';

  @override
  String get destinationLoadError => 'Não foi possível carregar os destinos.';

  @override
  String get retryDestinationSearch => 'Tentar novamente';

  @override
  String letterActions(String destination) {
    return 'Opções para $destination';
  }

  @override
  String get deleteLetter => 'Excluir carta';

  @override
  String get deleteLetterTitle => 'Excluir esta carta?';

  @override
  String deleteLetterConfirmation(String destination) {
    return 'A carta para $destination será excluída permanentemente.';
  }

  @override
  String get deleteLetterError => 'Não foi possível excluir a carta. Tente novamente.';

  @override
  String get resumeDraft => 'Continuar escrevendo';

  @override
  String get viewEnvelope => 'Ver envelope';

  @override
  String get openingNotificationTitle => 'É hora de abrir sua carta';

  @override
  String openingNotificationBody(String destination) {
    return 'Abra sua carta para $destination.';
  }

  @override
  String get openingNotificationPrivateBody => 'Abra sua carta selada.';

  @override
  String get openingNotificationChannel => 'Abertura de cartas';

  @override
  String get openingNotificationDescription => 'Lembretes quando suas cartas estiverem prontas';

  @override
  String get openingReminder => 'Lembretes de abertura';

  @override
  String get openingReminderHint => 'Avisaremos quando sua carta estiver pronta.';

  @override
  String get notificationOfferTitle => 'Quer receber um lembrete?';

  @override
  String get notificationOfferBody => 'Permita notificações para saber quando abrir sua carta. Se a permissão estiver bloqueada, ative-a nas configurações do sistema.';

  @override
  String get allowNotifications => 'Permitir notificações';

  @override
  String get notificationLater => 'Mais tarde';

  @override
  String get notificationAccessOff => 'As notificações estão desativadas nas configurações do sistema.';

  @override
  String get notificationSettings => 'Configurações de notificações';

  @override
  String get notificationRetry => 'Tentar novamente';

  @override
  String get notificationError => 'Não foi possível atualizar os lembretes. Tente novamente.';

  @override
  String get hideDestination => 'Ocultar destino nas notificações';

  @override
  String get openedLetter => 'Sua carta está aberta';

  @override
  String get openedLetterNext => 'Releia sua saudação. Adicionar memórias e receber respostas estará disponível em uma atualização futura.';

  @override
  String get fiveMinuteOpeningTest => 'Teste de desenvolvimento · Abrir 5 minutos após selar';

  @override
  String get fiveMinuteOpeningTestHint => 'Para cartas seladas a partir de agora · O sistema pode atrasar as notificações.';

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
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr(): super('pt_BR');

  @override
  String get appName => 'Dear Trip';

  @override
  String get tagline => 'Escreva para sua viagem.\nSua viagem responde.';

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

  @override
  String get writeFirstLetter => 'Escrever a primeira carta';

  @override
  String get newJourney => 'Nova viagem';

  @override
  String get addressYourLetter => 'ENDERECE SUA CARTA';

  @override
  String get whereGoing => 'Para onde vamos?';

  @override
  String get destination => 'Destino';

  @override
  String get departure => 'Partida';

  @override
  String get returnDate => 'Retorno';

  @override
  String get replyOpens => 'A resposta abre em';

  @override
  String get tripTimezone => 'Fuso horário da viagem';

  @override
  String get sealUntilTime => 'Sua carta ficará lacrada até esse momento.';

  @override
  String get continueToLetter => 'Continuar para a carta';

  @override
  String get tripDetailsError => 'Informe um destino e datas válidas.';

  @override
  String get invalidUnlockTime => 'Escolha um horário local válido.';

  @override
  String get futureTripError => 'Escolha uma viagem e abertura futuras.';

  @override
  String get writeLetter => 'Escrever uma carta';

  @override
  String get stepTwo => 'ETAPA 2 / 2';

  @override
  String get beforeWeMeet => 'Antes de nos conhecermos.';

  @override
  String dearDestination(String destination) {
    return 'Querido $destination,';
  }

  @override
  String get letterPlaceholder => 'Escreva algumas palavras para sua viagem…';

  @override
  String characterCount(int count, int limit) {
    return '$count / $limit caracteres';
  }

  @override
  String get sealWarning => 'Depois de lacrada, a carta não poderá ser lida nem editada até a abertura.';

  @override
  String letterError(int limit) {
    return 'Escreva uma carta de 1 a $limit caracteres.';
  }

  @override
  String get sealMyLetter => 'Lacrar minha carta';

  @override
  String get sealConfirmTitle => 'Colocar a carta no envelope?';

  @override
  String get sealConfirmBody => 'Você não poderá ler nem editar até a abertura.';

  @override
  String get tripUnavailable => 'Esta carta não está disponível.';

  @override
  String daysUntil(int days) {
    return 'D-$days';
  }

  @override
  String get openingDay => 'Dia da abertura';

  @override
  String hoursUntil(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String sealedTo(String destination) {
    return 'PARA $destination · LACRADA';
  }

  @override
  String get untilReplyOpens => 'Até sua resposta abrir';

  @override
  String get letterTuckedAway => 'Sua carta está guardada até a hora chegar.';

  @override
  String get sealedLetter => 'Carta lacrada';

  @override
  String get draftLetter => 'Rascunho';

  @override
  String get storageError => 'Não foi possível carregar suas viagens.';

  @override
  String openingPreview(String moment) {
    return 'Abertura: $moment';
  }

  @override
  String get automaticOpeningNote => 'Sua carta ficará lacrada até depois da viagem.';

  @override
  String tripStep(int step) {
    return 'Etapa $step de 3';
  }

  @override
  String get nextStep => 'Avançar';

  @override
  String get whenDeparting => 'Quando você vai partir?';

  @override
  String get whenReturning => 'Quando você vai voltar?';

  @override
  String get destinationRequired => 'Informe um destino.';

  @override
  String get departureDateExpired => 'Escolha hoje ou uma data de partida posterior.';

  @override
  String get returnDateUnavailable => 'Escolha uma data de retorno posterior.';

  @override
  String get letterBodyLabel => 'Texto da carta';

  @override
  String tripLimitReached(int limit) {
    return 'Você pode guardar até $limit cartas de viagem, incluindo rascunhos. Continue uma carta nas suas viagens.';
  }

  @override
  String tripSlotsUsed(int count, int limit) {
    return '$count de $limit cartas de viagem';
  }

  @override
  String get countryLabel => 'País';

  @override
  String get countrySearchHint => 'Buscar países';

  @override
  String get cityOptionalLabel => 'Cidade (opcional)';

  @override
  String get citySearchHint => 'Buscar cidades';

  @override
  String get cityOptionalHint => 'Escolha uma cidade na lista ou deixe o campo vazio.';

  @override
  String get clearCity => 'Limpar cidade';

  @override
  String get destinationSelectionRequired => 'Escolha um país na lista. Escolha uma cidade na lista ou deixe o campo vazio.';

  @override
  String get destinationLoadError => 'Não foi possível carregar os destinos.';

  @override
  String get retryDestinationSearch => 'Tentar novamente';

  @override
  String letterActions(String destination) {
    return 'Opções para $destination';
  }

  @override
  String get deleteLetter => 'Excluir carta';

  @override
  String get deleteLetterTitle => 'Excluir esta carta?';

  @override
  String deleteLetterConfirmation(String destination) {
    return 'A carta para $destination será excluída permanentemente.';
  }

  @override
  String get deleteLetterError => 'Não foi possível excluir a carta. Tente novamente.';

  @override
  String get resumeDraft => 'Continuar escrevendo';

  @override
  String get viewEnvelope => 'Ver envelope';

  @override
  String get openingNotificationTitle => 'É hora de abrir sua carta';

  @override
  String openingNotificationBody(String destination) {
    return 'Abra sua carta para $destination.';
  }

  @override
  String get openingNotificationPrivateBody => 'Abra sua carta selada.';

  @override
  String get openingNotificationChannel => 'Abertura de cartas';

  @override
  String get openingNotificationDescription => 'Lembretes quando suas cartas estiverem prontas';

  @override
  String get openingReminder => 'Lembretes de abertura';

  @override
  String get openingReminderHint => 'Avisaremos quando sua carta estiver pronta.';

  @override
  String get notificationOfferTitle => 'Quer receber um lembrete?';

  @override
  String get notificationOfferBody => 'Permita notificações para saber quando abrir sua carta. Se a permissão estiver bloqueada, ative-a nas configurações do sistema.';

  @override
  String get allowNotifications => 'Permitir notificações';

  @override
  String get notificationLater => 'Mais tarde';

  @override
  String get notificationAccessOff => 'As notificações estão desativadas nas configurações do sistema.';

  @override
  String get notificationSettings => 'Configurações de notificações';

  @override
  String get notificationRetry => 'Tentar novamente';

  @override
  String get notificationError => 'Não foi possível atualizar os lembretes. Tente novamente.';

  @override
  String get hideDestination => 'Ocultar destino nas notificações';

  @override
  String get openedLetter => 'Sua carta está aberta';

  @override
  String get openedLetterNext => 'Releia sua saudação. Adicionar memórias e receber respostas estará disponível em uma atualização futura.';

  @override
  String get fiveMinuteOpeningTest => 'Teste de desenvolvimento · Abrir 5 minutos após selar';

  @override
  String get fiveMinuteOpeningTestHint => 'Para cartas seladas a partir de agora · O sistema pode atrasar as notificações.';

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
}
