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
  String get setupOnly => 'El proyecto está preparado. Podrás crear viajes en la próxima etapa.';

  @override
  String get settings => 'Ajustes';

  @override
  String get back => 'Atrás';

  @override
  String get localFirstNotice => 'Tus viajes se guardarán en este dispositivo. La IA y las compras están desactivadas durante la preparación.';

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
  String get sealWarning => 'Una vez sellada, no podrás leer ni editar la carta hasta la apertura.';

  @override
  String letterError(int limit) {
    return 'Escribe una carta de entre 1 y $limit caracteres.';
  }

  @override
  String get sealMyLetter => 'Sellar mi carta';

  @override
  String get sealConfirmTitle => '¿Guardar la carta en el sobre?';

  @override
  String get sealConfirmBody => 'No podrás leerla ni editarla hasta la apertura.';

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
  String get untilReplyOpens => 'Hasta que se abra tu respuesta';

  @override
  String get letterTuckedAway => 'Tu carta está guardada hasta que llegue el momento.';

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
  String get automaticOpeningNote => 'Tu carta permanecerá sellada hasta después del viaje.';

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
  String get departureDateExpired => 'Elige hoy o una fecha de salida posterior.';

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
  String get cityOptionalHint => 'Elige una ciudad de la lista o deja el campo vacío.';

  @override
  String get clearCity => 'Borrar ciudad';

  @override
  String get destinationSelectionRequired => 'Elige un país de la lista. Elige una ciudad de la lista o deja el campo vacío.';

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
  String get deleteLetterError => 'No se pudo eliminar la carta. Inténtalo de nuevo.';

  @override
  String get resumeDraft => 'Seguir escribiendo';

  @override
  String get viewEnvelope => 'Ver sobre';

  @override
  String get openingNotificationTitle => 'Es hora de abrir tu carta';

  @override
  String openingNotificationBody(String destination) {
    return 'Abre tu carta a $destination.';
  }

  @override
  String get openingNotificationPrivateBody => 'Abre tu carta sellada.';

  @override
  String get openingNotificationChannel => 'Apertura de cartas';

  @override
  String get openingNotificationDescription => 'Avisos cuando puedas abrir tus cartas';

  @override
  String get openingReminder => 'Avisos de apertura';

  @override
  String get openingReminderHint => 'Te avisaremos cuando puedas abrir tu carta.';

  @override
  String get notificationOfferTitle => '¿Te avisamos?';

  @override
  String get notificationOfferBody => 'Permite las notificaciones para recibir el aviso de apertura. Si el permiso está bloqueado, puedes activarlo en los ajustes del sistema.';

  @override
  String get allowNotifications => 'Permitir notificaciones';

  @override
  String get notificationLater => 'Más tarde';

  @override
  String get notificationAccessOff => 'Las notificaciones están desactivadas en los ajustes del sistema.';

  @override
  String get notificationSettings => 'Ajustes de notificaciones';

  @override
  String get notificationRetry => 'Reintentar';

  @override
  String get notificationError => 'No se pudieron actualizar los avisos. Inténtalo de nuevo.';

  @override
  String get hideDestination => 'Ocultar destino en las notificaciones';

  @override
  String get openedLetter => 'Tu carta está abierta';

  @override
  String get openedLetterNext => 'Vuelve a leer tu saludo. Añadir recuerdos y recibir respuestas estará disponible en una próxima actualización.';

  @override
  String get fiveMinuteOpeningTest => 'Prueba de desarrollo · Abrir 5 minutos después de sellar';

  @override
  String get fiveMinuteOpeningTestHint => 'Para cartas que selles a partir de ahora · El sistema puede retrasar los avisos.';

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
