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
  String get setupOnly =>
      'O projeto está preparado. A criação de viagens virá na próxima etapa.';

  @override
  String get settings => 'Configurações';

  @override
  String get back => 'Voltar';

  @override
  String get localFirstNotice =>
      'Suas viagens serão armazenadas neste dispositivo. IA e compras estão desativadas durante a preparação.';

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
  String get sealWarning =>
      'Depois de lacrada, a carta não poderá ser lida nem editada até a abertura.';

  @override
  String letterError(int limit) {
    return 'Escreva uma carta de 1 a $limit caracteres.';
  }

  @override
  String get sealMyLetter => 'Lacrar minha carta';

  @override
  String get sealConfirmTitle => 'Colocar a carta no envelope?';

  @override
  String get sealConfirmBody =>
      'Você não poderá ler nem editar até a abertura.';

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
  String get untilReplyOpens => 'Até preparar sua resposta';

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
  String get automaticOpeningNote =>
      'Sua carta ficará lacrada até depois da viagem.';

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
  String get departureDateExpired =>
      'Escolha hoje ou uma data de partida posterior.';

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
  String get cityOptionalHint =>
      'Escolha uma cidade na lista ou deixe o campo vazio.';

  @override
  String get clearCity => 'Limpar cidade';

  @override
  String get destinationSelectionRequired =>
      'Escolha um país na lista. Escolha uma cidade na lista ou deixe o campo vazio.';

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
  String get deleteLetterError =>
      'Não foi possível excluir a carta. Tente novamente.';

  @override
  String get resumeDraft => 'Continuar escrevendo';

  @override
  String get viewEnvelope => 'Ver envelope';

  @override
  String get openingNotificationTitle => 'Escolha os registros da viagem';

  @override
  String openingNotificationBody(String destination) {
    return 'Escolha os registros para sua resposta de $destination.';
  }

  @override
  String get openingNotificationPrivateBody =>
      'Escolha os registros da viagem para sua resposta.';

  @override
  String get openingNotificationChannel => 'Abertura de cartas';

  @override
  String get openingNotificationDescription =>
      'Lembretes quando suas cartas estiverem prontas';

  @override
  String get openingReminder => 'Lembretes de abertura';

  @override
  String get openingReminderHint =>
      'Avisaremos quando sua carta estiver pronta.';

  @override
  String get notificationOfferTitle => 'Quer receber um lembrete?';

  @override
  String get notificationOfferBody =>
      'Permita notificações para saber quando abrir sua carta. Se a permissão estiver bloqueada, ative-a nas configurações do sistema.';

  @override
  String get allowNotifications => 'Permitir notificações';

  @override
  String get notificationLater => 'Mais tarde';

  @override
  String get notificationAccessOff =>
      'As notificações estão desativadas nas configurações do sistema.';

  @override
  String get notificationSettings => 'Configurações de notificações';

  @override
  String get notificationRetry => 'Tentar novamente';

  @override
  String get notificationError =>
      'Não foi possível atualizar os lembretes. Tente novamente.';

  @override
  String get hideDestination => 'Ocultar destino nas notificações';

  @override
  String get openedLetter => 'Escolher registros da viagem';

  @override
  String get openedLetterNext =>
      'Releia sua saudação. Adicionar memórias e receber respostas estará disponível em uma atualização futura.';

  @override
  String get fiveMinuteOpeningTest =>
      'Teste de desenvolvimento · Abrir 5 minutos após selar';

  @override
  String get fiveMinuteOpeningTestHint =>
      'Para cartas seladas a partir de agora · O sistema pode atrasar as notificações.';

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

  @override
  String get movementConsentTitle => 'Sua viagem na resposta';

  @override
  String get movementConsentPurpose =>
      'Do selo à abertura, registramos a localização mesmo com o app fechado ou sem uso, para incluir as regiões percorridas na resposta sem manter o app aberto.';

  @override
  String get movementConsentStorage =>
      'As localizações ficam neste dispositivo até você apagar os registros ou a carta. Enviar um resumo à IA exige outro consentimento.';

  @override
  String get movementConsentLimits =>
      'Pare e apague os registros a qualquer momento nas configurações. A localização aproximada serve. Economia de bateria ou o app parado podem causar lacunas.';

  @override
  String get movementServicesOff => 'Ative os serviços de localização.';

  @override
  String get movementBackgroundNeeded =>
      'O registro em segundo plano exige acesso «Permitir sempre». Se a solicitação não aparecer, altere nas configurações do sistema.';

  @override
  String get movementError =>
      'Não foi possível acessar ou salvar a localização. Confira as permissões e tente novamente.';

  @override
  String get movementChecking => 'Verificando…';

  @override
  String get movementAgree => 'Concordar e permitir localização';

  @override
  String get movementOpenSettings => 'Abrir permissões de localização';

  @override
  String get movementNotificationTitle => 'Registrando sua viagem';

  @override
  String get movementNotificationBody =>
      'Localização registrada até a abertura das cartas. Pare e apague os registros no app.';

  @override
  String get movementRecords => 'Registros da viagem';

  @override
  String movementSampleCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString localizações salvas';
  }

  @override
  String get movementRecording => 'Registrando enquanto sua carta está selada.';

  @override
  String get movementNotRecording =>
      'Registro parado ou aguardando uma carta selada e permissão de localização.';

  @override
  String get movementRefresh => 'Atualizar estado';

  @override
  String get movementStopTitle => 'Parar e apagar os registros?';

  @override
  String get movementStopBody =>
      'O registro das cartas selecionadas será interrompido e suas localizações apagadas. Suas cartas serão mantidas.';

  @override
  String get movementStopAndDelete => 'Parar e apagar registros';

  @override
  String get memoriesTitle => 'Escolha os registros da sua resposta';

  @override
  String get memoriesPurpose =>
      'As fotos, imagens de vídeos e registros de movimento escolhidos darão forma à carta.';

  @override
  String get memoriesPrivacy =>
      'Apenas os itens permitidos são analisados. Pequenas cópias ficam neste dispositivo até você excluí-las ou apagar a carta. Os originais não mudam. O envio à IA exige outro consentimento.';

  @override
  String get memoriesLimited =>
      'Acesso limitado: escolhemos apenas entre os itens permitidos.';

  @override
  String get memoriesDenied =>
      'Sem acesso às fotos, prepare com sua carta e os registros de movimento autorizados.';

  @override
  String get memoriesAutoSelect => 'Escolher fotos automaticamente';

  @override
  String get memoriesRescan => 'Escolher novamente';

  @override
  String get memoriesPermissions => 'Gerenciar acesso às fotos';

  @override
  String get memoriesCancel => 'Cancelar seleção';

  @override
  String memoriesSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString momentos salvos';
  }

  @override
  String get memoriesEmpty =>
      'Não há mídia local adequada nessas datas. Você pode continuar sem fotos.';

  @override
  String get memoriesPartial =>
      'Alguns itens foram amostrados ou estavam indisponíveis. Itens apenas na nuvem são ignorados. Isto não é um registro completo da viagem.';

  @override
  String get memoriesVideoNote =>
      'Vídeos usam apenas uma imagem estática. Vídeo e áudio não são analisados.';

  @override
  String get memoriesPrepare => 'Continuar com estes registros';

  @override
  String get memoriesPrepared => 'Os materiais da resposta foram salvos.';

  @override
  String get memoriesTextOnly => 'Continuar sem fotos';

  @override
  String get memoriesClearBody =>
      'Excluir estas cópias e continuar sem fotos? Os originais não mudam.';

  @override
  String get memoriesAiPending =>
      'As respostas por IA ainda não estão conectadas. Os materiais ficam no dispositivo, sem envio à IA.';

  @override
  String get memoriesError =>
      'Não foi possível preparar. Verifique o acesso ou tente novamente.';

  @override
  String memoriesProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Verificando $doneString / $totalString';
  }

  @override
  String get memoriesVideo => 'Imagem de vídeo';

  @override
  String get memoriesPhoto => 'Foto';

  @override
  String memoriesRemove(int index) {
    final intl.NumberFormat indexNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Remover momento $indexString';
  }

  @override
  String get memoriesUnavailable => 'Imagem indisponível';

  @override
  String get replyRecordsStep => '1 · Escolher registros';

  @override
  String get replyPreparationStep => '2 · Preparar resposta';

  @override
  String get replyPreparationTitle =>
      'Os materiais da resposta foram escolhidos';

  @override
  String get replyPreparationBody =>
      'A IA usará estes registros para criar sua resposta. Você pode mudar a seleção antes da geração.';

  @override
  String get replyChangeRecords => 'Alterar registros';

  @override
  String get replyFlowOrder => 'Escolher → Resposta por IA → Ler carta';

  @override
  String get replyUseMovement => 'Incluir registros de movimento';

  @override
  String get replyMovementPurpose =>
      'Use os movimentos salvos para esta carta. Enviá-los à IA exige outro consentimento.';

  @override
  String get replyNoMovement => 'Não há movimentos salvos.';

  @override
  String get replyMovementExcluded => 'Registros de movimento excluídos';

  @override
  String get recordsUsage => 'Sobre estes registros';

  @override
  String get recordsGpsTitle => 'Incluir seu percurso?';

  @override
  String get recordsGpsSubtitle => 'Use os movimentos salvos durante a viagem.';

  @override
  String get recordsGpsSaved => 'Movimentos salvos';

  @override
  String get recordsPhotosTitle => 'Adicionar algumas fotos?';

  @override
  String get recordsPhotosSubtitle =>
      'Escolheremos momentos da viagem automaticamente.';

  @override
  String get recordsPhotosEmpty => 'Não há fotos nestas datas.';

  @override
  String get recordsPhotosDenied =>
      'O acesso às fotos está desativado. Você pode seguir sem fotos.';

  @override
  String get recordsWithoutPhotosNext => 'Avançar sem fotos';

  @override
  String get recordsPickPhotos => 'Escolher fotos';

  @override
  String get recordsConfirm => 'Confirmar seleção';

  @override
  String get recordsConfirmTitle => 'Guardar estes momentos?';

  @override
  String get recordsConfirmSubtitle =>
      'Usaremos estes registros junto com sua carta.';

  @override
  String get recordsTransferNote => 'O envio à IA exige outro consentimento.';

  @override
  String get recordsEditGps => 'Alterar movimentos';

  @override
  String get recordsEditPhotos => 'Alterar fotos';

  @override
  String get recordsPhotoNotice => 'Escolher fotos das datas da viagem';

  @override
  String get recordsAllowPhotos => 'Aceitar e escolher fotos';

  @override
  String get recordsLimitedShort => 'Somente fotos permitidas';

  @override
  String get recordsPartialShort => 'Nem todos os itens foram verificados';

  @override
  String get recordsNoPhotos => 'Sem fotos';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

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
  String get setupOnly =>
      'O projeto está preparado. A criação de viagens virá na próxima etapa.';

  @override
  String get settings => 'Configurações';

  @override
  String get back => 'Voltar';

  @override
  String get localFirstNotice =>
      'Suas viagens serão armazenadas neste dispositivo. IA e compras estão desativadas durante a preparação.';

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
  String get sealWarning =>
      'Depois de lacrada, a carta não poderá ser lida nem editada até a abertura.';

  @override
  String letterError(int limit) {
    return 'Escreva uma carta de 1 a $limit caracteres.';
  }

  @override
  String get sealMyLetter => 'Lacrar minha carta';

  @override
  String get sealConfirmTitle => 'Colocar a carta no envelope?';

  @override
  String get sealConfirmBody =>
      'Você não poderá ler nem editar até a abertura.';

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
  String get untilReplyOpens => 'Até preparar sua resposta';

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
  String get automaticOpeningNote =>
      'Sua carta ficará lacrada até depois da viagem.';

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
  String get departureDateExpired =>
      'Escolha hoje ou uma data de partida posterior.';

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
  String get cityOptionalHint =>
      'Escolha uma cidade na lista ou deixe o campo vazio.';

  @override
  String get clearCity => 'Limpar cidade';

  @override
  String get destinationSelectionRequired =>
      'Escolha um país na lista. Escolha uma cidade na lista ou deixe o campo vazio.';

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
  String get deleteLetterError =>
      'Não foi possível excluir a carta. Tente novamente.';

  @override
  String get resumeDraft => 'Continuar escrevendo';

  @override
  String get viewEnvelope => 'Ver envelope';

  @override
  String get openingNotificationTitle => 'Escolha os registros da viagem';

  @override
  String openingNotificationBody(String destination) {
    return 'Escolha os registros para sua resposta de $destination.';
  }

  @override
  String get openingNotificationPrivateBody =>
      'Escolha os registros da viagem para sua resposta.';

  @override
  String get openingNotificationChannel => 'Abertura de cartas';

  @override
  String get openingNotificationDescription =>
      'Lembretes quando suas cartas estiverem prontas';

  @override
  String get openingReminder => 'Lembretes de abertura';

  @override
  String get openingReminderHint =>
      'Avisaremos quando sua carta estiver pronta.';

  @override
  String get notificationOfferTitle => 'Quer receber um lembrete?';

  @override
  String get notificationOfferBody =>
      'Permita notificações para saber quando abrir sua carta. Se a permissão estiver bloqueada, ative-a nas configurações do sistema.';

  @override
  String get allowNotifications => 'Permitir notificações';

  @override
  String get notificationLater => 'Mais tarde';

  @override
  String get notificationAccessOff =>
      'As notificações estão desativadas nas configurações do sistema.';

  @override
  String get notificationSettings => 'Configurações de notificações';

  @override
  String get notificationRetry => 'Tentar novamente';

  @override
  String get notificationError =>
      'Não foi possível atualizar os lembretes. Tente novamente.';

  @override
  String get hideDestination => 'Ocultar destino nas notificações';

  @override
  String get openedLetter => 'Escolher registros da viagem';

  @override
  String get openedLetterNext =>
      'Releia sua saudação. Adicionar memórias e receber respostas estará disponível em uma atualização futura.';

  @override
  String get fiveMinuteOpeningTest =>
      'Teste de desenvolvimento · Abrir 5 minutos após selar';

  @override
  String get fiveMinuteOpeningTestHint =>
      'Para cartas seladas a partir de agora · O sistema pode atrasar as notificações.';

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

  @override
  String get movementConsentTitle => 'Sua viagem na resposta';

  @override
  String get movementConsentPurpose =>
      'Do selo à abertura, registramos a localização mesmo com o app fechado ou sem uso, para incluir as regiões percorridas na resposta sem manter o app aberto.';

  @override
  String get movementConsentStorage =>
      'As localizações ficam neste dispositivo até você apagar os registros ou a carta. Enviar um resumo à IA exige outro consentimento.';

  @override
  String get movementConsentLimits =>
      'Pare e apague os registros a qualquer momento nas configurações. A localização aproximada serve. Economia de bateria ou o app parado podem causar lacunas.';

  @override
  String get movementServicesOff => 'Ative os serviços de localização.';

  @override
  String get movementBackgroundNeeded =>
      'O registro em segundo plano exige acesso «Permitir sempre». Se a solicitação não aparecer, altere nas configurações do sistema.';

  @override
  String get movementError =>
      'Não foi possível acessar ou salvar a localização. Confira as permissões e tente novamente.';

  @override
  String get movementChecking => 'Verificando…';

  @override
  String get movementAgree => 'Concordar e permitir localização';

  @override
  String get movementOpenSettings => 'Abrir permissões de localização';

  @override
  String get movementNotificationTitle => 'Registrando sua viagem';

  @override
  String get movementNotificationBody =>
      'Localização registrada até a abertura das cartas. Pare e apague os registros no app.';

  @override
  String get movementRecords => 'Registros da viagem';

  @override
  String movementSampleCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString localizações salvas';
  }

  @override
  String get movementRecording => 'Registrando enquanto sua carta está selada.';

  @override
  String get movementNotRecording =>
      'Registro parado ou aguardando uma carta selada e permissão de localização.';

  @override
  String get movementRefresh => 'Atualizar estado';

  @override
  String get movementStopTitle => 'Parar e apagar os registros?';

  @override
  String get movementStopBody =>
      'O registro das cartas selecionadas será interrompido e suas localizações apagadas. Suas cartas serão mantidas.';

  @override
  String get movementStopAndDelete => 'Parar e apagar registros';

  @override
  String get memoriesTitle => 'Escolha os registros da sua resposta';

  @override
  String get memoriesPurpose =>
      'As fotos, imagens de vídeos e registros de movimento escolhidos darão forma à carta.';

  @override
  String get memoriesPrivacy =>
      'Apenas os itens permitidos são analisados. Pequenas cópias ficam neste dispositivo até você excluí-las ou apagar a carta. Os originais não mudam. O envio à IA exige outro consentimento.';

  @override
  String get memoriesLimited =>
      'Acesso limitado: escolhemos apenas entre os itens permitidos.';

  @override
  String get memoriesDenied =>
      'Sem acesso às fotos, prepare com sua carta e os registros de movimento autorizados.';

  @override
  String get memoriesAutoSelect => 'Escolher fotos automaticamente';

  @override
  String get memoriesRescan => 'Escolher novamente';

  @override
  String get memoriesPermissions => 'Gerenciar acesso às fotos';

  @override
  String get memoriesCancel => 'Cancelar seleção';

  @override
  String memoriesSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString momentos salvos';
  }

  @override
  String get memoriesEmpty =>
      'Não há mídia local adequada nessas datas. Você pode continuar sem fotos.';

  @override
  String get memoriesPartial =>
      'Alguns itens foram amostrados ou estavam indisponíveis. Itens apenas na nuvem são ignorados. Isto não é um registro completo da viagem.';

  @override
  String get memoriesVideoNote =>
      'Vídeos usam apenas uma imagem estática. Vídeo e áudio não são analisados.';

  @override
  String get memoriesPrepare => 'Continuar com estes registros';

  @override
  String get memoriesPrepared => 'Os materiais da resposta foram salvos.';

  @override
  String get memoriesTextOnly => 'Continuar sem fotos';

  @override
  String get memoriesClearBody =>
      'Excluir estas cópias e continuar sem fotos? Os originais não mudam.';

  @override
  String get memoriesAiPending =>
      'As respostas por IA ainda não estão conectadas. Os materiais ficam no dispositivo, sem envio à IA.';

  @override
  String get memoriesError =>
      'Não foi possível preparar. Verifique o acesso ou tente novamente.';

  @override
  String memoriesProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Verificando $doneString / $totalString';
  }

  @override
  String get memoriesVideo => 'Imagem de vídeo';

  @override
  String get memoriesPhoto => 'Foto';

  @override
  String memoriesRemove(int index) {
    final intl.NumberFormat indexNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Remover momento $indexString';
  }

  @override
  String get memoriesUnavailable => 'Imagem indisponível';

  @override
  String get replyRecordsStep => '1 · Escolher registros';

  @override
  String get replyPreparationStep => '2 · Preparar resposta';

  @override
  String get replyPreparationTitle =>
      'Os materiais da resposta foram escolhidos';

  @override
  String get replyPreparationBody =>
      'A IA usará estes registros para criar sua resposta. Você pode mudar a seleção antes da geração.';

  @override
  String get replyChangeRecords => 'Alterar registros';

  @override
  String get replyFlowOrder => 'Escolher → Resposta por IA → Ler carta';

  @override
  String get replyUseMovement => 'Incluir registros de movimento';

  @override
  String get replyMovementPurpose =>
      'Use os movimentos salvos para esta carta. Enviá-los à IA exige outro consentimento.';

  @override
  String get replyNoMovement => 'Não há movimentos salvos.';

  @override
  String get replyMovementExcluded => 'Registros de movimento excluídos';

  @override
  String get recordsUsage => 'Sobre estes registros';

  @override
  String get recordsGpsTitle => 'Incluir seu percurso?';

  @override
  String get recordsGpsSubtitle => 'Use os movimentos salvos durante a viagem.';

  @override
  String get recordsGpsSaved => 'Movimentos salvos';

  @override
  String get recordsPhotosTitle => 'Adicionar algumas fotos?';

  @override
  String get recordsPhotosSubtitle =>
      'Escolheremos momentos da viagem automaticamente.';

  @override
  String get recordsPhotosEmpty => 'Não há fotos nestas datas.';

  @override
  String get recordsPhotosDenied =>
      'O acesso às fotos está desativado. Você pode seguir sem fotos.';

  @override
  String get recordsWithoutPhotosNext => 'Avançar sem fotos';

  @override
  String get recordsPickPhotos => 'Escolher fotos';

  @override
  String get recordsConfirm => 'Confirmar seleção';

  @override
  String get recordsConfirmTitle => 'Guardar estes momentos?';

  @override
  String get recordsConfirmSubtitle =>
      'Usaremos estes registros junto com sua carta.';

  @override
  String get recordsTransferNote => 'O envio à IA exige outro consentimento.';

  @override
  String get recordsEditGps => 'Alterar movimentos';

  @override
  String get recordsEditPhotos => 'Alterar fotos';

  @override
  String get recordsPhotoNotice => 'Escolher fotos das datas da viagem';

  @override
  String get recordsAllowPhotos => 'Aceitar e escolher fotos';

  @override
  String get recordsLimitedShort => 'Somente fotos permitidas';

  @override
  String get recordsPartialShort => 'Nem todos os itens foram verificados';

  @override
  String get recordsNoPhotos => 'Sem fotos';
}
