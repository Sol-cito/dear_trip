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
  String get tagline => 'Escríbele a tu viaje.\nTu viaje te responderá.';

  @override
  String get exploreApp => 'Explorar la aplicación';

  @override
  String get myJourneys => 'Mis viajes';

  @override
  String get emptyCollection => 'Tu correspondencia aparecerá aquí.';

  @override
  String get setupOnly =>
      'El proyecto está preparado. Podrás crear viajes en la próxima etapa.';

  @override
  String get settings => 'Ajustes';

  @override
  String get back => 'Atrás';

  @override
  String get localFirstNotice =>
      'Tus viajes se guardarán en este dispositivo. La IA y las compras están desactivadas durante la preparación.';

  @override
  String get writeFirstLetter => 'Escribir mi primera carta';

  @override
  String get newJourney => 'Nuevo viaje';

  @override
  String get addressYourLetter => 'DIRIGE TU CARTA';

  @override
  String get whereGoing => '¿Adónde vamos?';

  @override
  String get destination => 'Destino';

  @override
  String get departure => 'Salida';

  @override
  String get returnDate => 'Regreso';

  @override
  String get replyOpens => 'Se abre la respuesta';

  @override
  String get tripTimezone => 'Zona horaria del viaje';

  @override
  String get sealUntilTime => 'Tu carta permanecerá sellada hasta entonces.';

  @override
  String get continueToLetter => 'Continuar a la carta';

  @override
  String get tripDetailsError => 'Introduce un destino y fechas válidas.';

  @override
  String get invalidUnlockTime => 'Elige una hora local válida.';

  @override
  String get futureTripError => 'Elige un viaje y una apertura futuros.';

  @override
  String get writeLetter => 'Escribir una carta';

  @override
  String get stepTwo => 'PASO 2 / 2';

  @override
  String get beforeWeMeet => 'Antes de conocernos.';

  @override
  String dearDestination(String destination) {
    return 'Querido $destination:';
  }

  @override
  String get letterPlaceholder => 'Escribe unas palabras a tu viaje…';

  @override
  String characterCount(int count, int limit) {
    return '$count / $limit caracteres';
  }

  @override
  String get sealWarning =>
      'Una vez sellada, no podrás leer ni editar la carta hasta la apertura.';

  @override
  String letterError(int limit) {
    return 'Escribe una carta de entre 1 y $limit caracteres.';
  }

  @override
  String get sealMyLetter => 'Sellar mi carta';

  @override
  String get sealConfirmTitle => '¿Guardar la carta en el sobre?';

  @override
  String get sealConfirmBody =>
      'No podrás leerla ni editarla hasta la apertura.';

  @override
  String get tripUnavailable => 'Esta carta no está disponible.';

  @override
  String daysUntil(int days) {
    return 'D-$days';
  }

  @override
  String get openingDay => 'Día de apertura';

  @override
  String hoursUntil(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String sealedTo(String destination) {
    return 'PARA $destination · SELLADA';
  }

  @override
  String get untilReplyOpens => 'Hasta preparar tu respuesta';

  @override
  String get letterTuckedAway =>
      'Tu carta está guardada hasta que llegue el momento.';

  @override
  String get sealedLetter => 'Carta sellada';

  @override
  String get draftLetter => 'Borrador';

  @override
  String get storageError => 'No se pudieron cargar tus viajes.';

  @override
  String openingPreview(String moment) {
    return 'Apertura: $moment';
  }

  @override
  String get automaticOpeningNote =>
      'Tu carta permanecerá sellada hasta después del viaje.';

  @override
  String tripStep(int step) {
    return 'Paso $step de 3';
  }

  @override
  String get nextStep => 'Siguiente';

  @override
  String get whenDeparting => '¿Cuándo sales?';

  @override
  String get whenReturning => '¿Cuándo vuelves?';

  @override
  String get destinationRequired => 'Introduce un destino.';

  @override
  String get departureDateExpired =>
      'Elige hoy o una fecha de salida posterior.';

  @override
  String get returnDateUnavailable => 'Elige una fecha de regreso posterior.';

  @override
  String get letterBodyLabel => 'Texto de la carta';

  @override
  String tripLimitReached(int limit) {
    return 'Puedes guardar hasta $limit cartas de viaje, incluidos los borradores. Continúa una carta en tus viajes.';
  }

  @override
  String tripSlotsUsed(int count, int limit) {
    return '$count de $limit cartas de viaje';
  }

  @override
  String get countryLabel => 'País';

  @override
  String get countrySearchHint => 'Buscar países';

  @override
  String get cityOptionalLabel => 'Ciudad (opcional)';

  @override
  String get citySearchHint => 'Buscar ciudades';

  @override
  String get cityOptionalHint =>
      'Elige una ciudad de la lista o deja el campo vacío.';

  @override
  String get clearCity => 'Borrar ciudad';

  @override
  String get destinationSelectionRequired =>
      'Elige un país de la lista. Elige una ciudad de la lista o deja el campo vacío.';

  @override
  String get destinationLoadError => 'No se pudieron cargar los destinos.';

  @override
  String get retryDestinationSearch => 'Reintentar';

  @override
  String letterActions(String destination) {
    return 'Opciones para $destination';
  }

  @override
  String get deleteLetter => 'Eliminar carta';

  @override
  String get deleteLetterTitle => '¿Eliminar esta carta?';

  @override
  String deleteLetterConfirmation(String destination) {
    return 'La carta a $destination se eliminará de forma permanente.';
  }

  @override
  String get deleteLetterError =>
      'No se pudo eliminar la carta. Inténtalo de nuevo.';

  @override
  String get resumeDraft => 'Seguir escribiendo';

  @override
  String get viewEnvelope => 'Ver sobre';

  @override
  String get openingNotificationTitle => 'Elige los registros de tu viaje';

  @override
  String openingNotificationBody(String destination) {
    return 'Elige los registros para tu respuesta de $destination.';
  }

  @override
  String get openingNotificationPrivateBody =>
      'Elige los registros del viaje para tu respuesta.';

  @override
  String get openingNotificationChannel => 'Apertura de cartas';

  @override
  String get openingNotificationDescription =>
      'Avisos cuando puedas abrir tus cartas';

  @override
  String get openingReminder => 'Avisos de apertura';

  @override
  String get openingReminderHint =>
      'Te avisaremos cuando puedas abrir tu carta.';

  @override
  String get notificationOfferTitle => '¿Te avisamos?';

  @override
  String get notificationOfferBody =>
      'Permite las notificaciones para recibir el aviso de apertura. Si el permiso está bloqueado, puedes activarlo en los ajustes del sistema.';

  @override
  String get allowNotifications => 'Permitir notificaciones';

  @override
  String get notificationLater => 'Más tarde';

  @override
  String get notificationAccessOff =>
      'Las notificaciones están desactivadas en los ajustes del sistema.';

  @override
  String get notificationSettings => 'Ajustes de notificaciones';

  @override
  String get notificationRetry => 'Reintentar';

  @override
  String get notificationError =>
      'No se pudieron actualizar los avisos. Inténtalo de nuevo.';

  @override
  String get hideDestination => 'Ocultar destino en las notificaciones';

  @override
  String get openedLetter => 'Elegir registros del viaje';

  @override
  String get openedLetterNext =>
      'Vuelve a leer tu saludo. Añadir recuerdos y recibir respuestas estará disponible en una próxima actualización.';

  @override
  String get fiveMinuteOpeningTest =>
      'Prueba de desarrollo · Abrir 5 minutos después de sellar';

  @override
  String get fiveMinuteOpeningTestHint =>
      'Para cartas que selles a partir de ahora · El sistema puede retrasar los avisos.';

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
  String get movementConsentTitle => 'Tu viaje en la respuesta';

  @override
  String get movementConsentPurpose =>
      'Desde el sellado hasta la apertura, registramos la ubicación incluso con la app cerrada o sin uso, para incorporar las zonas recorridas a la respuesta sin mantener la app abierta.';

  @override
  String get movementConsentStorage =>
      'Las ubicaciones permanecen en este dispositivo hasta que borres los registros o la carta. Enviar un resumen a la IA requiere otro consentimiento.';

  @override
  String get movementConsentLimits =>
      'Puedes detener y borrar los registros en Ajustes. La ubicación aproximada sirve. El ahorro de batería o detener la app pueden causar lagunas.';

  @override
  String get movementServicesOff => 'Activa los servicios de ubicación.';

  @override
  String get movementBackgroundNeeded =>
      'El registro en segundo plano requiere acceso «Permitir siempre». Si no aparece la solicitud, cámbialo en los ajustes del sistema.';

  @override
  String get movementError =>
      'No se pudo acceder a la ubicación o guardarla. Comprueba los permisos y reintenta.';

  @override
  String get movementChecking => 'Comprobando…';

  @override
  String get movementAgree => 'Aceptar y permitir ubicación';

  @override
  String get movementOpenSettings => 'Abrir permisos de ubicación';

  @override
  String get movementNotificationTitle => 'Registrando tu viaje';

  @override
  String get movementNotificationBody =>
      'Se registra la ubicación hasta abrir las cartas. Puedes detener y borrar los registros en la app.';

  @override
  String get movementRecords => 'Registros del viaje';

  @override
  String movementSampleCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ubicaciones guardadas';
  }

  @override
  String get movementRecording => 'Registrando mientras tu carta está sellada.';

  @override
  String get movementNotRecording =>
      'Registro detenido o esperando una carta sellada y permiso de ubicación.';

  @override
  String get movementRefresh => 'Actualizar estado';

  @override
  String get movementStopTitle => '¿Detener y borrar los registros?';

  @override
  String get movementStopBody =>
      'Se detendrá el registro de las cartas seleccionadas y se borrarán sus ubicaciones. Las cartas se conservarán.';

  @override
  String get movementStopAndDelete => 'Detener y borrar registros';

  @override
  String get memoriesTitle => 'Elige los registros para tu respuesta';

  @override
  String get memoriesPurpose =>
      'Las fotos, imágenes de vídeos y registros de movimiento elegidos darán forma a la carta.';

  @override
  String get memoriesPrivacy =>
      'Solo revisamos los elementos permitidos. Guardamos copias pequeñas en este dispositivo hasta que las borres o elimines la carta. No cambiamos los originales. Enviar a la IA requiere otro consentimiento.';

  @override
  String get memoriesLimited =>
      'Acceso limitado: solo elegimos entre los elementos permitidos.';

  @override
  String get memoriesDenied =>
      'Sin acceso a fotos, puedes preparar con tu carta y los registros de movimiento autorizados.';

  @override
  String get memoriesAutoSelect => 'Elegir fotos automáticamente';

  @override
  String get memoriesRescan => 'Volver a elegir';

  @override
  String get memoriesPermissions => 'Gestionar acceso a fotos';

  @override
  String get memoriesCancel => 'Cancelar selección';

  @override
  String memoriesSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString momentos guardados';
  }

  @override
  String get memoriesEmpty =>
      'No hay medios locales adecuados en estas fechas. Puedes continuar sin fotos.';

  @override
  String get memoriesPartial =>
      'Algunos elementos se revisaron por muestreo o no estaban disponibles. Se omiten los que están solo en la nube. No es un registro completo del viaje.';

  @override
  String get memoriesVideoNote =>
      'Los vídeos usan una sola imagen fija. No se analizan el vídeo ni el audio.';

  @override
  String get memoriesPrepare => 'Continuar con estos registros';

  @override
  String get memoriesPrepared => 'El material de tu respuesta está guardado.';

  @override
  String get memoriesTextOnly => 'Continuar sin fotos';

  @override
  String get memoriesClearBody =>
      '¿Borrar estas copias y continuar sin fotos? Los originales no cambian.';

  @override
  String get memoriesAiPending =>
      'Las respuestas con IA aún no están conectadas. Solo se guarda material localmente, sin enviarlo a la IA.';

  @override
  String get memoriesError =>
      'No se pudo preparar. Revisa el acceso o vuelve a intentarlo.';

  @override
  String memoriesProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Revisando $doneString / $totalString';
  }

  @override
  String get memoriesVideo => 'Imagen de vídeo';

  @override
  String get memoriesPhoto => 'Foto';

  @override
  String memoriesRemove(int index) {
    final intl.NumberFormat indexNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Quitar momento $indexString';
  }

  @override
  String get memoriesUnavailable => 'Imagen no disponible';

  @override
  String get replyRecordsStep => '1 · Elegir registros';

  @override
  String get replyPreparationStep => '2 · Preparar respuesta';

  @override
  String get replyPreparationTitle =>
      'El material de tu respuesta está elegido';

  @override
  String get replyPreparationBody =>
      'La IA usará estos registros para crear tu respuesta. Puedes cambiar la selección antes de generarla.';

  @override
  String get replyChangeRecords => 'Cambiar registros';

  @override
  String get replyFlowOrder => 'Elegir → Respuesta con IA → Leer carta';

  @override
  String get replyUseMovement => 'Incluir registros de movimiento';

  @override
  String get replyMovementPurpose =>
      'Usa los movimientos guardados para esta carta. Enviarlos a la IA requiere otro consentimiento.';

  @override
  String get replyNoMovement => 'No hay movimientos guardados.';

  @override
  String get replyMovementExcluded => 'Registros de movimiento excluidos';

  @override
  String get recordsUsage => 'Acerca de estos registros';

  @override
  String get recordsGpsTitle => '¿Incluimos tu recorrido?';

  @override
  String get recordsGpsSubtitle =>
      'Usa los movimientos guardados durante el viaje.';

  @override
  String get recordsGpsSaved => 'Movimientos guardados';

  @override
  String get recordsPhotosTitle => '¿Añadimos unas fotos?';

  @override
  String get recordsPhotosSubtitle =>
      'Elegiremos momentos del viaje automáticamente.';

  @override
  String get recordsPhotosEmpty => 'No hay fotos en estas fechas.';

  @override
  String get recordsPhotosDenied =>
      'El acceso a fotos está desactivado. Puedes seguir sin fotos.';

  @override
  String get recordsWithoutPhotosNext => 'Siguiente sin fotos';

  @override
  String get recordsPickPhotos => 'Elegir fotos';

  @override
  String get recordsConfirm => 'Confirmar selección';

  @override
  String get recordsConfirmTitle => '¿Guardamos estos momentos?';

  @override
  String get recordsConfirmSubtitle => 'Los usaremos junto con tu carta.';

  @override
  String get recordsTransferNote =>
      'Enviar a la IA requiere otro consentimiento.';

  @override
  String get recordsEditGps => 'Cambiar movimientos';

  @override
  String get recordsEditPhotos => 'Cambiar fotos';

  @override
  String get recordsPhotoNotice => 'Elegir fotos de las fechas del viaje';

  @override
  String get recordsAllowPhotos => 'Aceptar y elegir fotos';

  @override
  String get recordsLimitedShort => 'Solo fotos permitidas';

  @override
  String get recordsPartialShort => 'Solo se revisó parte del contenido';

  @override
  String get recordsNoPhotos => 'Sin fotos';
}
