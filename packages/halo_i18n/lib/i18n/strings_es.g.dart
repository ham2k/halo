///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsEs extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.es,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <es>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsEs _root = this; // ignore: unused_field

	@override 
	TranslationsEs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEs(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$es common = _Translations$common$es._(_root);
	@override late final _Translations$onboarding$es onboarding = _Translations$onboarding$es._(_root);
	@override late final _Translations$startScreen$es startScreen = _Translations$startScreen$es._(_root);
	@override late final _Translations$testerOverlay$es testerOverlay = _Translations$testerOverlay$es._(_root);
	@override late final _Translations$extensionsPanel$es extensionsPanel = _Translations$extensionsPanel$es._(_root);
	@override late final _Translations$home$es home = _Translations$home$es._(_root);
	@override late final _Translations$chase$es chase = _Translations$chase$es._(_root);
	@override late final _Translations$dialogs$es dialogs = _Translations$dialogs$es._(_root);
	@override late final _Translations$operation$es operation = _Translations$operation$es._(_root);
	@override late final _Translations$map$es map = _Translations$map$es._(_root);
	@override late final _Translations$mapsView$es mapsView = _Translations$mapsView$es._(_root);
	@override late final _Translations$activitiesView$es activitiesView = _Translations$activitiesView$es._(_root);
	@override late final _Translations$loggingControls$es loggingControls = _Translations$loggingControls$es._(_root);
	@override late final _Translations$formChrome$es formChrome = _Translations$formChrome$es._(_root);
	@override late final _Translations$qsoEditForm$es qsoEditForm = _Translations$qsoEditForm$es._(_root);
	@override late final _Translations$qsoList$es qsoList = _Translations$qsoList$es._(_root);
	@override late final _Translations$loggingPanel$es loggingPanel = _Translations$loggingPanel$es._(_root);
	@override late final _Translations$fyi$es fyi = _Translations$fyi$es._(_root);
	@override late final _Translations$callInfo$es callInfo = _Translations$callInfo$es._(_root);
	@override late final _Translations$settings$es settings = _Translations$settings$es._(_root);
	@override late final _Translations$commands$es commands = _Translations$commands$es._(_root);
	@override late final _Translations$commandDialog$es commandDialog = _Translations$commandDialog$es._(_root);
	@override late final _Translations$sets$es sets = _Translations$sets$es._(_root);
	@override late final _Translations$themes$es themes = _Translations$themes$es._(_root);
	@override late final _Translations$keyboardShortcuts$es keyboardShortcuts = _Translations$keyboardShortcuts$es._(_root);
	@override late final _Translations$expiredBuild$es expiredBuild = _Translations$expiredBuild$es._(_root);
	@override late final _Translations$staleness$es staleness = _Translations$staleness$es._(_root);
	@override late final _Translations$spotting$es spotting = _Translations$spotting$es._(_root);
	@override late final _Translations$dataFiles$es dataFiles = _Translations$dataFiles$es._(_root);
	@override late final _Translations$updates$es updates = _Translations$updates$es._(_root);
	@override late final _Translations$extensionService$es extensionService = _Translations$extensionService$es._(_root);
	@override late final _Translations$gpsFollower$es gpsFollower = _Translations$gpsFollower$es._(_root);
	@override late final _Translations$operationLocationScreen$es operationLocationScreen = _Translations$operationLocationScreen$es._(_root);
	@override late final _Translations$versionLabel$es versionLabel = _Translations$versionLabel$es._(_root);
	@override late final _Translations$notices$es notices = _Translations$notices$es._(_root);
	@override late final _Translations$syncAccount$es syncAccount = _Translations$syncAccount$es._(_root);
	@override late final _Translations$deepLink$es deepLink = _Translations$deepLink$es._(_root);
	@override late final _Translations$confirmDevice$es confirmDevice = _Translations$confirmDevice$es._(_root);
	@override late final _Translations$switchAccounts$es switchAccounts = _Translations$switchAccounts$es._(_root);
	@override late final _Translations$qsonImport$es qsonImport = _Translations$qsonImport$es._(_root);
	@override late final _Translations$adifImport$es adifImport = _Translations$adifImport$es._(_root);
	@override late final _Translations$offline$es offline = _Translations$offline$es._(_root);
	@override late final _Translations$exportSettings$es exportSettings = _Translations$exportSettings$es._(_root);
	@override late final _Translations$templateEditor$es templateEditor = _Translations$templateEditor$es._(_root);
	@override late final _Translations$fileOpen$es fileOpen = _Translations$fileOpen$es._(_root);
	@override late final _Translations$sharedOperations$es sharedOperations = _Translations$sharedOperations$es._(_root);
	@override late final _Translations$diagInfo$es diagInfo = _Translations$diagInfo$es._(_root);
	@override late final _Translations$wrapped$es wrapped = _Translations$wrapped$es._(_root);
}

// Path: common
class _Translations$common$es extends Translations$common$en {
	_Translations$common$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get save => 'Guardar';
	@override String get ok => 'OK';
	@override String get cancel => 'Cancelar';
	@override String get delete => 'Eliminar';
	@override String get create => 'Crear';
	@override String get error => 'Error';
	@override String get close => 'Cerrar';
	@override String get done => 'Listo';
	@override String get revert => 'Revertir';
	@override String get callsign => 'Indicativo';
	@override String get clear => 'Borrar';
	@override String get dismiss => 'Descartar';
	@override String get copyDetails => 'Copiar detalles';
	@override String get expand => 'Expandir';
	@override String get collapse => 'Contraer';
	@override late final _Translations$common$list$es list = _Translations$common$list$es._(_root);
}

// Path: onboarding
class _Translations$onboarding$es extends Translations$onboarding$en {
	_Translations$onboarding$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => '¡Bienvenido a Ham2K Power Logger!';
	@override String get welcomeBody => 'Tenemos algunas preguntas para adaptarnos mejor a tus necesidades.';
	@override String get skip => 'Omitir';
	@override String get kContinue => 'Continuar';
	@override String get back => 'Atrás';
	@override String get next => 'Siguiente';
	@override String get done => 'Listo';
	@override String get callsignTitle => '¿Cuál es tu indicativo?';
	@override String get callsignBody => 'Necesitas una licencia de radioaficionado para que esta aplicación te resulte útil';
	@override String get callsignLabel => 'Indicativo del Operador';
	@override String get alreadyHaveAccount => '¿Ya tienes una cuenta?';
	@override String get foundSiblingTitle => '¿Vincular una cuenta existente?';
	@override String foundSiblingBody({required Object app}) => 'Encontramos ${app} en este dispositivo. Vincula esta aplicación a la misma cuenta y aquí tendrás también tu indicativo y tus logs.';
	@override String get foundPoloBody => 'Encontramos una versión anterior de Ham2K Portable Logger en este dispositivo. Vincula esta aplicación a la misma cuenta y aquí tendrás también tu indicativo y tus logs.';
	@override String get foundSiblingsBody => 'Encontramos otras aplicaciones de Ham2K en este dispositivo. Vincula esta aplicación a una de sus cuentas y aquí tendrás también tu indicativo y tus logs.';
	@override String linkWithApp({required Object app}) => 'Vincular con ${app}';
	@override String get linkWithPolo => 'Vincular con la cuenta de la versión anterior';
	@override String get setUpFresh => 'Empezar de cero';
	@override String get activitiesTitle => 'Actividades Favoritas';
	@override String get activitiesBody => '¿Te interesa alguno de estos populares programas de activación?';
	@override String get activitiesFooter => '(Puedes encontrar más opciones en la Configuración)';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'Sincronización en la Nube';
	@override String get syncBody => 'Ham2K Log Filer guarda un respaldo de tus logs en la nube y los sincroniza entre todos los dispositivos donde usas aplicaciones de Ham2K.';
	@override String get syncPricing => '¡Es gratuito! Pero con una suscripción de pago será más rápido.';
	@override String get syncLabel => 'Habilitar Sincronización en la Nube';
	@override String get syncOffWarning => 'ADVERTENCIA: esto aumenta el riesgo de perder los datos de tus operaciones, por ejemplo si tu dispositivo falla o se pierde.';
	@override String get notNow => 'Ahora no';
	@override String get consentTitle => 'Datos y Privacidad';
	@override String get consentUsageBody => 'Para ayudarnos a mejorar la aplicación, nos gustaría recopilar datos de rendimiento, fallos y uso.';
	@override String get consentUsageLabel => 'Compartir datos de uso de la aplicación';
	@override String get consentOperationBody => 'Algunas funcionalidades pueden implicar compartir los datos de tus operaciones con otros usuarios. Puedes desactivarlo en cualquier momento.';
	@override String get consentOperationLabel => 'Compartir Datos de Operación';
	@override String get finishingSetupTitle => 'Terminando la configuración…';
	@override String get finishingSetup => 'Descargando datos de referencia…';
}

// Path: startScreen
class _Translations$startScreen$es extends Translations$startScreen$en {
	_Translations$startScreen$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get credits => 'por KI2D y sus amigos';
}

// Path: testerOverlay
class _Translations$testerOverlay$es extends Translations$testerOverlay$en {
	_Translations$testerOverlay$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get tape => 'PRECAUCIÓN: EN OBRAS';
	@override String get warningTitle => 'Esta aplicación todavía está en obras';
	@override String get warningBody => 'La mayoría de las funcionalidades tienen superficies irregulares y hay riesgo de tropiezos por todas partes. Por favor, busca actualizaciones con regularidad.';
	@override String whatsNew({required Object build}) => 'Novedades del build ${build}';
	@override String get thanks => '¡Gracias por poner tu log en riesgo para ayudarnos a mejorar esta aplicación!';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$es extends Translations$extensionsPanel$en {
	_Translations$extensionsPanel$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'Actividades';
	@override String get categoryAward => 'Diplomas';
	@override String get categoryContest => 'Concursos';
	@override String get categoryLookup => 'Búsquedas de Indicativo';
	@override String get categorySpots => 'Fuentes de Spots';
	@override String get categoryDashboard => 'Paneles del Tablero';
	@override String get categoryIntegration => 'Integraciones';
	@override String get categoryOther => 'Otras Extensiones';
	@override String get searchHint => 'Buscar extensiones';
	@override String get applying => 'Activando los cambios de extensiones, esto puede tomar un momento…';
	@override String get noMatches => 'Ninguna extensión coincide con tu búsqueda';
	@override String get installFromFile => 'Instalar desde archivo…';
	@override String installVersion({required Object version}) => 'Versión ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => 'Captura ${n} de ${count}';
	@override String get aboutSection => 'Acerca de esta extensión';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => 'Captura anterior';
	@override String get nextScreenshot => 'Captura siguiente';
	@override String get screenshotUnavailable => 'Captura no disponible';
	@override String get canReach => 'Esta extensión puede acceder a';
	@override String canHoldConnection({required Object host}) => '${host}, mediante una conexión permanente';
	@override String get canHoldLocalConnection => 'Dispositivos de tu red local, mediante una conexión permanente';
	@override String canHearProgram({required Object program}) => '${program} en tu red local, para escuchar lo que envía';
	@override String canSendProgram({required Object program}) => '${program} en tu red local, para enviarle mensajes';
	@override String canHearAndSendProgram({required Object program}) => '${program} en tu red local, para escuchar lo que envía y enviarle mensajes';
	@override String get canUseLocation => 'Tu ubicación';
	@override String get canReadRadio => 'Tu radio, swiches de antenas y rotores, para leer su configuración';
	@override String get canControlRadio => 'Tu radio, swiches de antenas y rotores, para controlarlos y transmitir: sintonía, potencia, CW, memorias de voz, PTT, antenas y rumbos';
	@override String get canCommandRadioRaw => 'Tu radio, para enviarle cualquier comando en su propio protocolo, incluidos los que transmiten o cambian su configuración';
	@override String get canReadCluster => 'El clúster DX, conectado como tú, para leer lo que envía';
	@override String get canSpotCluster => 'El clúster DX, conectado como tú, para publicar spots en tu nombre';
	@override String get canCommandCluster => 'El clúster DX, conectado como tú, para enviarle cualquier comando en tu nombre';
	@override String get canSetUserAgent => 'Identificarse ante los servidores con su propio nombre';
	@override String get canChangeSettings => 'Tu configuración, para cambiar cualquier ajuste, mediante sus comandos o por su cuenta; mediante sus comandos, también el modo desarrollador y los experimentos';
	@override String get canControlLayouts => 'Tus diseños, para cambiar entre ellos, traer un panel al frente y agregar diseños propios';
	@override String get canControlTheme => 'Los colores de la aplicación, para cambiarlos por encima de los tuyos en una vista, un diseño o un panel, mientras esté en ejecución';
	@override String get canDownloadAnyUrl => 'Archivos de datos de cualquier dirección web, por ejemplo una que tú le indiques';
	@override String get canChangeDraft => 'El contacto que estás registrando, para cambiar cualquiera de sus campos, incluido el indicativo, mientras escribes';
	@override String get canCapture => 'Tus QSOs capturados, para agregar contactos que registran otros programas, que se suman a la operación que los recibe, y cambiarlos o eliminarlos como lo hagan esos programas';
	@override String get noCapabilities => 'No pide nada fuera de la aplicación.';
	@override String get sandboxNote => 'Las extensiones se ejecutan aisladas: sin acceso a tus archivos y sin más red que la indicada aquí.';
	@override String get installAction => 'Instalar';
	@override String get updateAction => 'Actualizar';
	@override String get installFailed => 'No se pudo instalar esa extensión';
	@override String get uninstallAction => 'Eliminar';
	@override String uninstallTitle({required Object name}) => '¿Eliminar ${name}?';
	@override String get uninstallBody => 'Se eliminarán esta extensión y su configuración. Tus logs quedarán intactos.';
	@override String installedMessage({required Object name}) => 'Se instaló ${name}';
	@override String get installDownloading => 'Descargando…';
	@override String get installWaiting => 'Esperando para instalar…';
	@override String get installInstalling => 'Instalando…';
	@override String get installAwaitingApproval => 'Esperando tu aprobación…';
	@override String installAlreadyRunning({required Object name}) => 'Ya se está instalando ${name}.';
	@override String updatedTo({required Object version}) => 'Actualizada a ${version}';
	@override String installIncomplete({required Object name}) => 'La instalación de ${name} no se completó. Puede que haya que instalarla de nuevo.';
	@override String uninstallFailed({required Object name}) => 'No se pudo eliminar ${name}';
	@override String installedFrom({required Object source}) => 'Descargada desde ${source}';
	@override String secretsTitle({required Object name}) => 'Credenciales guardadas de ${name}';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => 'Estás instalando ${name} desde ${source}, pero la versión que tienes se instaló desde ${installedSource}. ¿Quieres darle acceso a los usuarios y contraseñas que guardaste para esa versión?';
	@override String get secretsAllow => 'Permitir';
	@override String get secretsRemove => 'Eliminarlas';
	@override String get sourceHam2k => 'el catálogo de Ham2K';
	@override String get sourceFile => 'un archivo';
	@override String secretsNotRemoved({required Object name}) => 'No se pudieron eliminar todas las credenciales guardadas de ${name}, así que no se instaló. La versión que tienes no ha cambiado.';
	@override String secretsNotCarried({required Object name}) => 'No se pudieron copiar todas las credenciales guardadas a ${name}, así que no se instaló. La extensión a la que reemplaza no ha cambiado.';
	@override String installSourceUnknown({required Object name}) => 'No se pudo determinar de dónde vino la versión instalada de ${name}, así que no se actualizó.';
	@override String downloadFailed({required Object source, required Object status}) => '${source} respondió ${status} para esa extensión.';
	@override String get downloadTooLarge => 'Esa descarga es demasiado grande para ser una extensión.';
	@override String get downloadNotSecure => 'Esa descarga redirigió a un sitio no seguro.';
	@override String get catalogLoading => 'Cargando el catálogo…';
	@override String get catalogUnreachable => 'Catálogo inaccesible';
	@override String get builtIn => 'Incorporada';
	@override String get updateAvailableBadge => 'Actualización disponible';
	@override String get updatesAvailableTitle => 'Actualizaciones de extensiones';
	@override String updateAvailableFor({required Object name}) => 'Hay una actualización disponible para ${name}.';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} y ${count} más necesitan actualizarse.';
	@override String updatesAvailableFor({required Object names}) => '${names} necesitan actualizarse.';
	@override String get pendingUpdatesSection => 'Actualizaciones Pendientes';
	@override String get updateAllAction => 'Actualizar todas';
	@override String get updatesUnderWay => 'Esas actualizaciones ya están en curso.';
	@override String get updatesNothingLeft => 'Tus extensiones están al día.';
	@override String get updatesNoticeAction => 'Más información';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '¿Actualizar ${count} extensión?',
		other: '¿Actualizar ${count} extensiones?',
	);
	@override String get upgradeDoneTitle => 'Tus extensiones están listas';
	@override String get upgradeDoneBody => 'Ahora vienen del catálogo de extensiones de Ham2K, así que pueden actualizarse sin esperar a una nueva versión de la aplicación.';
	@override String upgradeDoneUnserved({required Object names}) => 'No se actualizaron: ${names}.';
	@override String upgradeDoneRefused({required Object names}) => 'No pudieron ejecutarse: ${names}.';
	@override String get upgradeDoneRefusedHint => 'Siguen instaladas y marcadas en Configuración › Extensiones: si las actualizas allí, volverán a funcionar.';
	@override String get upgradeDoneUnservedHint => 'El catálogo no tiene un reemplazo directo para estas, así que busca allí extensiones que cubran lo que usabas.';
	@override String get retiredQp => 'QSO Parties';
	@override String get retiredStateparks => 'Eventos de Parques Estatales';
	@override String upgradeDoneMissing({required Object count}) => '${count} de tus extensiones aún no han llegado. Se descargarán la próxima vez que se pueda acceder al catálogo de extensiones.';
	@override String get runtimeDeadBody => 'Tus extensiones no se iniciaron. Reiniciar la aplicación debería recuperarlas.';
	@override String get refusedTitle => 'Algunas extensiones no pudieron ejecutarse';
	@override String get upgradeBusyTitle => 'Todavía en preparación';
	@override String get upgradeRuntimeDeadTitle => 'Tus extensiones no están en ejecución';
	@override String get restoreTitle => 'Faltan algunas de tus extensiones';
	@override String get restoreBody => 'Estas extensiones que instalaste no están en este dispositivo. Podemos descargarlas de nuevo del catálogo de extensiones de Ham2K:';
	@override String get restoreFromFile => 'Instaladas desde un archivo. Instálalas de nuevo desde sus archivos, u olvídalas:';
	@override String get restoreOtherCatalog => 'Instaladas desde otro catálogo de extensiones, así que no están disponibles aquí:';
	@override String get restoreForget => 'Olvidar';
	@override String get restoreInstall => 'Instalar';
	@override String get restoreLater => 'Más tarde';
	@override String get restoreInstalling => 'Instalando tus extensiones…';
	@override String get restoreDoneTitle => 'Tus extensiones están de vuelta';
	@override String restoreDoneBody({required Object names}) => 'Instaladas de nuevo: ${names}.';
	@override String get restorePartialTitle => 'No se pudieron instalar algunas extensiones';
	@override String restoreFailed({required Object names}) => 'No se pudieron instalar: ${names}. Te las ofreceremos de nuevo la próxima vez que abras la aplicación.';
	@override String get restoreBusyBody => 'La aplicación todavía está preparando tus extensiones. Te ofreceremos estas de nuevo la próxima vez que abras la aplicación.';
	@override String get restoreRuntimeDeadBody => 'Las instalamos de nuevo, pero tus extensiones no se iniciaron. Reiniciar la aplicación debería recuperarlas.';
	@override String revokedTitle({required Object name}) => 'Se retiró ${name}';
	@override String get revokedBody => 'El catálogo retiró esta versión, así que se deshabilitó.';
	@override String forceDisabledTitle({required Object name}) => 'Se deshabilitó ${name}';
	@override String get forceDisabledBody => 'Ham2K ha deshabilitado esta extensión por ahora.';
	@override String replacedTitle({required Object name}) => 'Se reemplazó ${name}';
	@override String replacedBody({required Object replacement}) => '${replacement} ocupa su lugar. Puedes hacer el cambio en Extensiones.';
	@override String replacedBy({required Object name}) => 'Reemplazada por ${name}';
	@override String replacedByInstalled({required Object name}) => 'Reemplazada por ${name}, que ya tienes';
	@override String get replaceAction => 'Reemplazar';
	@override String replaceInstalledBody({required Object replacement}) => 'Su configuración pasa a ${replacement}, que ya tienes. Tus logs quedarán intactos.';
	@override String get downloadHashMismatch => 'Esa descarga no es la extensión que describía el catálogo.';
	@override String catalogVersionUnknown({required Object version, required Object key}) => 'El catálogo no tiene la versión ${version} de ${key}.';
	@override String get catalogLinkUnknown => 'Ese enlace del catálogo no indica una versión de extensión.';
	@override String catalogNoRelease({required Object key}) => 'El catálogo no tiene ninguna versión de ${key} en ese track.';
	@override String get installFromLink => 'Instalar desde enlace';
	@override String get unstableReleaseWarning => 'Esta es una versión inestable, que quien la publica aún no da por terminada. Puede funcionar mal, y seguirá recibiendo actualizaciones inestables.';
	@override String get assistantWarning => 'Esto es un asistente: observa todo lo que haces mientras operas y actúa en consecuencia sin que se lo pidas. Los asistentes tienen acceso directo a la configuración de la aplicación, pueden controlar tus diseños y pueden interrumpirte durante una operación. Instala uno solo si viene de una fuente en la que confíes de verdad.';
	@override String get bleedingReleaseWarning => 'Esta es una versión "Bleeding Edge": trabajo en curso que puede fallar o perder su configuración. Seguirá recibiendo actualizaciones "Bleeding Edge".';
	@override String get channelUnstable => 'Inestable';
	@override String get channelBleeding => 'Bleeding';
	@override String get followsUnstable => 'Recibe versiones inestables y estables';
	@override String get followsBleeding => 'Recibe versiones "Bleeding Edge", inestables y estables';
	@override String get followStableAction => 'Seguir solo versiones estables';
	@override String get revokedBadge => 'Retirada';
	@override String get forceDisabledBadge => 'Deshabilitada por Ham2K';
	@override String get refusedBadge => 'No se cargó';
	@override String get downloadNotHttps => 'Esa descarga no usa una conexión segura.';
	@override String downloadUnreachable({required Object source}) => 'No se pudo contactar con ${source} para esa extensión.';
	@override String get detailsAction => 'Detalles';
	@override String get installedFromFile => 'Instalada desde un archivo';
	@override String get detailsWhatItDoes => 'Ofrece soporte para';
	@override String get installedPreloaded => 'Preinstalada';
	@override String get hookAccount => 'Inicio de sesión en cuentas';
	@override String get hookCallNotes => 'Notas de indicativo';
	@override String get hookDataFile => 'Datos offline';
	@override String get hookExport => 'Exportación';
	@override String get hookLookup => 'Búsquedas de indicativo';
	@override String get hookScoring => 'Puntuación';
	@override String get hookSpots => 'Spots';
	@override String hookHunting({required Object program}) => 'Caza de ${program}';
	@override String hookActivating({required Object program}) => 'Activación de ${program}';
	@override String get suggestedSection => 'Sugeridas';
	@override String moreAvailableSection({required Object count}) => 'Más disponibles (${count})';
}

// Path: home
class _Translations$home$es extends Translations$home$en {
	_Translations$home$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get newOperation => 'Nueva operación';
	@override String get stationCallsign => 'Indicativo de estación';
	@override String get titleOptional => 'Título (opcional)';
	@override String get emptyList => 'No hay ninguna operación. Crea una para empezar a registrar QSOs.';
	@override String get quickLookup => 'Búsqueda Rápida';
	@override late final _Translations$home$nav$es nav = _Translations$home$nav$es._(_root);
	@override late final _Translations$home$panels$es panels = _Translations$home$panels$es._(_root);
	@override String get toggleNav => 'Mostrar u ocultar las etiquetas de navegación';
	@override late final _Translations$home$logs$es logs = _Translations$home$logs$es._(_root);
}

// Path: chase
class _Translations$chase$es extends Translations$chase$en {
	_Translations$chase$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'cazando';
	@override String goalsTwo({required Object first, required Object second}) => '${first} y ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}, ${second} y más';
	@override late final _Translations$chase$station$es station = _Translations$chase$station$es._(_root);
	@override late final _Translations$chase$periodInline$es periodInline = _Translations$chase$periodInline$es._(_root);
	@override late final _Translations$chase$periodStats$es periodStats = _Translations$chase$periodStats$es._(_root);
	@override late final _Translations$chase$period$es period = _Translations$chase$period$es._(_root);
	@override late final _Translations$chase$goals$es goals = _Translations$chase$goals$es._(_root);
	@override late final _Translations$chase$panels$es panels = _Translations$chase$panels$es._(_root);
	@override late final _Translations$chase$claims$es claims = _Translations$chase$claims$es._(_root);
	@override late final _Translations$chase$notice$es notice = _Translations$chase$notice$es._(_root);
	@override late final _Translations$chase$alerts$es alerts = _Translations$chase$alerts$es._(_root);
	@override String get checklists => 'Progreso de Caza';
	@override late final _Translations$chase$imports$es imports = _Translations$chase$imports$es._(_root);
}

// Path: dialogs
class _Translations$dialogs$es extends Translations$dialogs$en {
	_Translations$dialogs$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'Detalles de la operación';
	@override String get activities => 'Actividades';
	@override String get stationCallsign => 'Indicativo de Estación';
	@override String get advanced => 'Avanzado';
	@override String get operatingPosition => 'Posición de Operación (multiestación)';
	@override String get stationOwnerCall => 'Indicativo del Propietario de la Estación';
	@override String get assistance => 'Asistencia';
	@override String get assistanceDescription => 'Usar servicios de spotting y otras fuentes de información';
	@override String get selfSpotting => 'Self-spotting';
	@override String get selfSpottingDescription => 'Permitir funcionalidades que reportan los datos de tu propia frecuencia';
	@override String disabledByRules({required Object rules}) => 'Deshabilitado para cumplir las reglas de ${rules}';
	@override late final _Translations$dialogs$lookupDespiteAssistance$es lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$es._(_root);
	@override String get notes => 'Notas';
	@override String get deleteOperationTitle => 'Eliminar Operación';
	@override String get purgeTestsTitle => 'Purgar Operaciones de Prueba';
	@override String get purgeTestsBody => 'Esto elimina permanentemente estas operaciones de prueba y sus QSOs. No se puede deshacer.';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Además, ${count} contacto de prueba que no pertenece a ninguna operación.',
		other: 'Además, ${count} contactos de prueba que no pertenecen a ninguna operación.',
	);
	@override String get purgeTestsAction => 'Purgar';
	@override String get syncAllTitle => '¿Reemplazar el log de este dispositivo?';
	@override String syncAllBody({required Object qsos}) => 'SYNCALL respalda y borra ${qsos} de este dispositivo, y luego vuelve a descargar el log de la cuenta desde el servidor. El respaldo se conserva en la base de datos de este dispositivo.';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} QSO aún no se ha sincronizado: el servidor nunca lo recibió y NO volverá.',
		other: '${n} QSOs aún no se han sincronizado: el servidor nunca los recibió y NO volverán.',
	);
	@override String get syncAllAction => 'Borrar y Resincronizar';
	@override String get receivedPurgesTitle => 'Operaciones de Prueba Eliminadas en Otro Dispositivo';
	@override String get receivedPurgesBody => 'Estas se eliminaron como operaciones de prueba en otro dispositivo. ¿Eliminarlas aquí también? Esto las elimina permanentemente junto con sus QSOs y no se puede deshacer.';
	@override String get receivedPurgesAction => 'Eliminar';
	@override late final _Translations$dialogs$callChange$es callChange = _Translations$dialogs$callChange$es._(_root);
}

// Path: operation
class _Translations$operation$es extends Translations$operation$en {
	_Translations$operation$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'Esta operación está eliminada. Restáurala para registrar contactos o hacer cambios.';
	@override late final _Translations$operation$tabs$es tabs = _Translations$operation$tabs$es._(_root);
	@override late final _Translations$operation$positions$es positions = _Translations$operation$positions$es._(_root);
	@override String get deleteOperation => 'Eliminar operación';
	@override String get loggingControlsStale => 'Los campos de actividad pueden estar desactualizados: vuelve a abrir la operación para actualizarlos';
	@override String get scoringQsos => 'Puntuando QSOs';
	@override String get vfoKeysNoFrequency => 'No hay frecuencia desde la que sintonizar: escribe una, o conecta una radio';
	@override String get spotKeysNoneUp => 'No hay más spots hacia arriba en la banda';
	@override String get spotKeysNoneDown => 'No hay más spots hacia abajo en la banda';
	@override String get spotKeysNoMultUp => 'No hay más multiplicadores nuevos hacia arriba en la banda';
	@override String get spotKeysNoMultDown => 'No hay más multiplicadores nuevos hacia abajo en la banda';
	@override String get spotKeysWrappedUp => 'Se saltó al extremo inferior de la banda';
	@override String get spotKeysWrappedDown => 'Se saltó al extremo superior de la banda';
	@override String get generalOperation => 'Operación General';
	@override late final _Translations$operation$lifecycle$es lifecycle = _Translations$operation$lifecycle$es._(_root);
	@override String titleFor({required Object value}) => 'para ${value}';
	@override String titleAt({required Object value}) => 'en ${value}';
	@override String segmentNow({required Object description}) => 'Ahora ${description}';
	@override String get testOperationSuffix => 'Prueba';
	@override late final _Translations$operation$menu$es menu = _Translations$operation$menu$es._(_root);
	@override late final _Translations$operation$layout$es layout = _Translations$operation$layout$es._(_root);
	@override late final _Translations$operation$export$es export = _Translations$operation$export$es._(_root);
	@override late final _Translations$operation$spots$es spots = _Translations$operation$spots$es._(_root);
	@override late final _Translations$operation$import$es import = _Translations$operation$import$es._(_root);
}

// Path: map
class _Translations$map$es extends Translations$map$en {
	_Translations$map$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$es outlineIssue = _Translations$map$outlineIssue$es._(_root);
	@override String get outlinesDisclaimer => 'Los contornos son solo orientativos. ¡Investiga por tu cuenta!';
	@override String outlinesCredit({required Object sources}) => 'Contornos: ${sources}';
	@override String boundariesCredit({required Object sources}) => 'Límites: ${sources}';
	@override String facilitiesCredit({required Object sources}) => 'Instalaciones: ${sources}';
	@override String get fullCredits => 'Créditos completos de los datos';
	@override String get fewerCredits => 'Menos créditos';
	@override String get emptyState => 'No hay ninguna ubicación de QSO.\nLos QSOs con cuadrícula, estado o país aparecerán aquí.';
	@override String get unavailable => 'El mapa no está disponible en este momento.';
	@override String qthPopupTitle({required Object grid}) => 'QTH: ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => 'Plano';
	@override String get globe => 'Globo';
	@override String get zoomIn => 'Acercar';
	@override String get zoomOut => 'Alejar';
	@override String get resetNorth => 'Orientar al norte';
	@override late final _Translations$map$postcard$es postcard = _Translations$map$postcard$es._(_root);
}

// Path: mapsView
class _Translations$mapsView$es extends Translations$mapsView$en {
	_Translations$mapsView$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapas';
	@override String get searchHint => 'Busca parques, cumbres y más';
	@override String get activities => 'Actividades';
	@override String get layers => 'Capas';
	@override String get baseMap => 'Mapa base';
	@override String get satellite => 'Satélite (Esri)';
	@override String get facilities => 'Instalaciones de parques';
	@override String get boundaries => 'Límites';
	@override String get currentLocation => 'Ubicación actual';
	@override String noMatches({required Object text}) => 'Nada coincide con “${text}”';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} referencia en ${where}',
		other: '${count} referencias en ${where}',
	);
	@override String get startOperation => 'Iniciar una operación con estas referencias';
}

// Path: activitiesView
class _Translations$activitiesView$es extends Translations$activitiesView$en {
	_Translations$activitiesView$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Actividades';
	@override String get activitiesCountZero => 'Sin Actividades Seleccionadas';
	@override String get activitiesCountOne => '1 actividad';
	@override String activitiesCountOther({required Object count}) => '${count} actividades';
	@override String get empty => 'No hay ninguna actividad: usa Sugerencias y Búsqueda abajo para agregar una';
	@override String get removeActivity => 'Eliminar';
	@override String openReferenceLink({required Object name}) => 'Abrir ${name}';
	@override String get editActivity => 'Editar actividad';
	@override String get chooseLocation => 'Elige en cuál de sus ubicaciones estás';
	@override String changeLocation({required Object location}) => 'En ${location}. Cambiar ubicación';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${location} (de ${count} ubicación)',
		other: '${location} (de ${count} ubicaciones)',
	);
	@override String get manageExtensions => 'Gestionar Extensiones';
	@override String get manage => 'Gestionar';
	@override String activitiesTitle1({required Object first}) => 'Tipos de Actividad: ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'Tipos de Actividad: ${first} y ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'Tipos de Actividad: ${first}, ${second} y ${more} más';
	@override String get reference => 'Referencia';
	@override String get invalidReference => 'No válida';
	@override String get duplicateReference => 'Ya agregada';
	@override late final _Translations$activitiesView$gpsOrReference$es gpsOrReference = _Translations$activitiesView$gpsOrReference$es._(_root);
	@override String get searchHint => 'Busca por nombre, referencia o cualquier otra cosa…';
	@override String get noSuggestions => 'Sin coincidencias';
	@override String get noSuggestionsHint => 'Busca arriba por nombre o número de referencia';
	@override String get noSuggestionsExample => '(por ejemplo \'trail\' o \'4556\')';
	@override String get allOptions => 'Tipos de Actividad';
	@override String get determiningLocation => 'Determinando la ubicación actual…\nEsperando la señal GPS para encontrar referencias cercanas';
	@override String get locationUnavailableTitle => 'Datos de ubicación no disponibles';
	@override String get locationDeniedTitle => 'Permiso de ubicación denegado';
	@override String get locationBlockedTitle => 'Permiso de ubicación bloqueado';
	@override String get noNearbyReason => 'No se pueden determinar las referencias cercanas';
	@override String locationManualHint({required Object icon}) => 'Toca ${icon} para ingresar tu ubicación manualmente,\no simplemente busca referencias por nombre';
	@override String get locationGrantAction => 'Permitir acceso a la ubicación';
	@override String get locationSettingsAction => 'Abrir Configuración';
	@override String get locationSettingsUnavailable => 'Permite el acceso a la ubicación en la configuración del sistema';
	@override String get locationGrantRefused => 'Aún sin ubicación: el sistema volvió a decir que no';
	@override String get searchUnavailableTitle => 'Búsqueda de actividades no disponible';
	@override String get searchUnavailableReason => 'Una extensión de actividades no pudo responder a la búsqueda. Inténtalo de nuevo en un momento.';
	@override String get emptySheet => 'Usa las sugerencias y la búsqueda de abajo para agregar una';
	@override String get exports => 'Exportaciones';
	@override String get exportLogs => 'Exportar Logs';
	@override String get tools => 'Herramientas';
	@override String get toolsTitle => 'Herramientas de la Operación';
	@override String get operationDetails => 'Detalles de la Operación';
	@override String get share => 'Compartir';
	@override String get shareOperation => 'Compartir Operación…';
	@override String get sharingOperation => 'Compartiendo…';
	@override String get sharedOperation => 'Operación Compartida';
	@override String get operatorTitle => 'Operador';
	@override String get joinCode => 'Código de Invitación';
	@override String get joinCodeHint => 'Otros pueden unirse a esta operación con este código';
	@override String get joinCodeNotSynced => 'Aún no sincronizado';
	@override String get joinCodeWaiting => 'El código llegará cuando este dispositivo se sincronice.';
	@override String get newJoinCode => 'Nuevo Código';
	@override String get copyJoinCode => 'Copiar código';
	@override String get copiedJoinCode => 'Código de invitación copiado';
	@override String get sharingAutoAdmit => 'Aceptar todas las solicitudes nuevas como “lector”';
	@override String get sharingAutoAdmitOn => 'Cualquiera con el código de invitación se agrega como “lector”, sin preguntar';
	@override String get sharingAutoAdmitOff => 'Cada miembro debe aprobarse manualmente';
	@override String get shareFailed => 'No se pudo compartir esta operación';
	@override String get sharingRequests => 'Solicitudes';
	@override String get sharingMembers => 'Miembros';
	@override String get sharingRemoved => 'Eliminados';
	@override String sharingDevice({required Object id}) => 'Dispositivo #${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'Dispositivo #${id} - ${name}';
	@override String get sharingViewer => 'Lector';
	@override String get sharingLogger => 'Registrador';
	@override String get sharingEditor => 'Editor';
	@override String get sharingManager => 'Administrador';
	@override String get sharingDecline => 'Rechazar';
	@override String get sharingRemove => 'Eliminar';
	@override String get sharingLetBackIn => 'Readmitir';
	@override String get sharingRefusedTitle => 'Miembro no cambiado';
	@override String get sharingRefusedText => 'Otra decisión sobre este miembro llegó primero.';
	@override String get archive => 'Archivar';
	@override String get deleteOperation => 'Eliminar Operación';
	@override String get undeleteOperation => 'Deshacer Eliminación de Operación';
	@override String get alreadySelected => 'Ya seleccionada';
	@override String get selected => 'Seleccionada';
	@override String pickPosition({required Object index, required Object count}) => '${index} de ${count}';
	@override String get previousPick => 'Coincidencia anterior';
	@override String get nextPick => 'Coincidencia siguiente';
	@override String get retiredReference => 'Retirada';
	@override String enableExtension({required Object name}) => 'Habilitar ${name}';
	@override String get enableExtensionHint => 'Esta extensión coincide con tu búsqueda, pero no está habilitada actualmente';
	@override String get enableExtensionForRefHint => 'Esta extensión gestiona una de las referencias de esta operación, pero no está habilitada actualmente';
	@override String extensionNotRunning({required Object name}) => '${name} no está en ejecución';
	@override String get extensionNotRunningHint => 'Esta extensión ha sido deshabilitada; abre la Configuración de Extensiones para más información';
	@override String installExtension({required Object name}) => 'Instalar ${name}';
	@override String get installExtensionHint => 'Esta extensión coincide con tu búsqueda, pero no está instalada';
	@override String get onlyCatalogMatches => 'Sin coincidencias\nAlgunas extensiones del catálogo podrían tener resultados.\nInstálalas en Tipos de Actividad, más abajo.';
	@override String get setupUnavailable => 'No se pudo cargar la configuración de esta actividad: inténtalo de nuevo desde Gestionar';
	@override String get controlsUnavailableTitle => 'Controles de actividad no disponibles';
	@override String get controlsUnavailableReason => 'Tus referencias están a salvo, pero ahora mismo no se pueden editar.';
	@override String get controlsUnavailableRetry => 'Reintentar';
	@override String get onlyDisabledMatches => 'Sin coincidencias\nAlgunas extensiones disponibles podrían tener resultados.\nHabilítalas en Tipos de Actividad, más abajo.';
	@override String get onlyNotRunningMatches => 'Sin coincidencias\nAlgunas extensiones que podrían tener resultados no están en ejecución.\nConsulta Tipos de Actividad, más abajo.';
	@override String get mapToggle => 'Mapa';
	@override String get searchToggle => 'Buscar';
	@override String get addToOperation => 'Agregar a la Operación';
	@override String get addToOperationShort => 'Agregar a Op.';
	@override String get mapEmptyState => 'No hay resultados para mostrar en el mapa';
	@override String get mapEmptyStateHint => 'Vuelve a la lista o busca otra cosa';
	@override String get integrations => 'Integraciones';
}

// Path: loggingControls
class _Translations$loggingControls$es extends Translations$loggingControls$en {
	_Translations$loggingControls$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => 'Hora (UTC)';
	@override String get timeInvalid => 'No es una hora: escríbela como 0802 o 08:02';
	@override String get dateInvalid => 'No es una fecha: escríbela como 2026-12-12 o 20261212';
	@override String get date => 'Fecha';
	@override String get now => 'Ahora';
	@override String get manualTimeSettings => 'Hora Manual';
	@override String get manualTimeIncrement => 'Incremento por QSO';
	@override String get manualTimeIncrementNone => 'Ninguno';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} minuto',
		other: '${count} minutos',
	);
	@override String get frequency => 'Frecuencia';
	@override String get mode => 'Modo';
	@override String get theirCall => 'Indicativo';
	@override String get noteField => 'Nota';
	@override String get todoField => 'Tarea';
	@override String get sent => 'Env.';
	@override String get rcvd => 'Recib.';
	@override String get more => 'Más';
	@override String get revert => 'Revertir';
	@override String get undoDelete => 'Deshacer eliminación';
	@override String get restore => 'Restaurar';
	@override String get wipe => 'Borrar';
	@override String get undo => 'Deshacer';
	@override String get pendingDeleteTapWarning => 'Toca la papelera una vez más para eliminar este QSO';
	@override String get pendingDeleteClickWarning => 'Haz clic en la papelera una vez más para eliminar este QSO';
	@override String get deletedQsoWarning => 'QSO eliminado';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'Toca la papelera una vez más para eliminar este evento ${kind}';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'Haz clic en la papelera una vez más para eliminar este evento ${kind}';
	@override String deletedEventWarning({required Object kind}) => 'Evento ${kind} eliminado';
	@override String get timeControl => 'Hora';
	@override String get radioControl => 'Radio';
	@override String get powerControl => 'Potencia';
	@override String get notesControl => 'Notas';
	@override String get operatorControl => 'Operador';
	@override String get operatorField => 'Operador';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} indicativo',
		other: '${count} indicativos',
	);
	@override String get editStationCalls => 'Editar lista';
	@override String get stationCallsTitle => 'Indicativos de Estación';
	@override String get stationCallsHint => 'Los indicativos agregados aquí cuentan a partir del próximo contacto. Un indicativo eliminado aquí conserva los contactos ya registrados con él.';
	@override String get stationCallsAdd => 'Agregar un indicativo';
	@override String get stationCallsAddButton => 'Agregar';
	@override String stationCallsRemove({required Object call}) => 'Eliminar ${call}';
	@override String stationSaveFailed({required Object error}) => 'No se pudo cambiar el operador ni los indicativos de estación: ${error}';
	@override String get power => 'Potencia';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'Controles de Logging';
	@override String get spottingControl => 'Spotting';
	@override String get spottingSelfControl => 'Self-spotting';
	@override String spotSelfAt({required Object freq}) => 'Self-spot en ${freq}';
	@override String spotOtherAt({required Object call, required Object freq}) => 'Spot ${call} en ${freq}';
	@override String spotTooLate({required Object call}) => 'Demasiado tarde para hacer spot de ${call}';
	@override String get spotNoFreq => 'Primero establece una frecuencia para spotting';
	@override String get selfSpotDisabled => 'Self-spot deshabilitado';
	@override String get spotComment => 'Comentario';
	@override String get spottingAutoControl => 'Auto re-spot';
	@override String spotAutoEvery({required Object minutes}) => 'Re-spot cada ${minutes} min';
	@override String spotAutoNext({required Object time}) => 'Auto en ${time}. ¿Detener?';
	@override String spotAutoInMinutes({required Object minutes}) => 'Auto en ${minutes}m';
	@override String spotAutoInSeconds({required Object seconds}) => 'Auto en ${seconds}s';
	@override String spotAutoInCount({required Object seconds}) => 'Auto en ${seconds}';
	@override String get spotAutoNotStarted => 'Auto re-spot no iniciado: el spot no se envió';
	@override String get spotAutoMoved => 'Auto re-spot no iniciado: la frecuencia cambió mientras se enviaba el spot';
	@override String get spotAutoStopped => 'Auto re-spot detenido';
	@override String get spotAutoLeftFreq => 'Auto re-spot detenido: la frecuencia cambió';
	@override String get spotAutoNoFreq => 'Auto re-spot detenido: la radio no indica ninguna frecuencia';
	@override String get spotBusy => 'Todavía se está enviando otro spot';
	@override String get bandOrFreqRequired => 'Establece una frecuencia o una banda antes de registrar';
	@override String get modeRequired => 'Elige un modo antes de registrar';
	@override String get localSpotNeedsFrequency => 'Un spot local necesita una frecuencia';
	@override String get localSpotNeedsLiveTime => 'Los spots locales solo se hacen en tiempo real';
	@override String get localSpotsOff => 'Los spots locales están desactivados en Configuración › Spotting';
	@override String incompleteExchange({required Object fields}) => 'Completa ${fields}, o pon un ? donde no copiaste';
	@override String incompleteExchangeShift({required Object fields}) => 'Completa ${fields}, o pon un ? donde no copiaste. Shift+Enter lo registra tal cual';
	@override String get missingBand => 'Sin Banda';
	@override String get missingMode => 'Sin Modo';
	@override String saveFailed({required Object error}) => 'No se pudo guardar: ${error}';
	@override String deleteFailed({required Object error}) => 'No se pudo eliminar: ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call} no registrado. ${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call} no registrado';
	@override String get slideNoCall => 'Spot no registrado: no tiene indicativo';
	@override String get slideEditOpen => 'Hay un contacto abierto para edición';
	@override String get slideEntryInProgress => 'El panel de logging tiene una entrada en curso';
	@override late final _Translations$loggingControls$info$es info = _Translations$loggingControls$info$es._(_root);
}

// Path: formChrome
class _Translations$formChrome$es extends Translations$formChrome$en {
	_Translations$formChrome$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get untitled => '(sin título)';
	@override String get showMore => 'Mostrar más';
	@override String get showAll => 'Mostrar todo';
	@override String get showFewer => 'Mostrar menos';
	@override String get defaults => 'Por Defecto';
	@override String get search => 'Buscar';
	@override String get clear => 'Borrar';
	@override String get openPage => 'Abrir página';
	@override String get connected => 'Conectado';
	@override String get notConnected => 'Sin Conectar';
	@override String get manage => 'Gestionar';
	@override String get connect => 'Conectar';
	@override String get formTitle => 'Formulario';
	@override String addItem({required Object label}) => 'Agregar ${label}';
	@override String editItem({required Object label}) => 'Editar ${label}';
	@override String multiselectStatus({required Object shown, required Object total, required Object selected}) => 'Mostrando ${shown} de ${total} (${selected} seleccionados)';
	@override String validationError({required Object error}) => 'Error de validación: ${error}';
	@override String transformationError({required Object error}) => 'Error de transformación: ${error}';
	@override String get notANumber => 'No es un número';
	@override String actionError({required Object error}) => 'Error: ${error}';
	@override String get removeItem => 'Eliminar';
	@override String deleteItemTitle({required Object name}) => '¿Eliminar ${name}?';
	@override String get storageUnavailable => 'Credenciales no disponibles';
	@override String get notSaved => 'No guardado: no se pudo almacenar este cambio';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$es extends Translations$qsoEditForm$en {
	_Translations$qsoEditForm$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Editar QSO';
	@override String get operatorCall => 'Operador';
	@override String get position => 'Posición';
	@override String get ourGrid => 'Nuestra cuadrícula';
	@override String get theirName => 'Nombre';
	@override String get theirGrid => 'Cuadrícula';
	@override String get theirState => 'Estado';
	@override String get band => 'Banda';
	@override String get notes => 'Notas';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => 'Su información';
	@override String get sectionOur => 'Nuestra información';
	@override String get sectionNotes => 'Notas';
	@override String get theirCity => 'Ciudad';
	@override String get theirCounty => 'Condado';
	@override String get theirEntity => 'Entidad';
	@override String get theirCqZone => 'Zona CQ';
	@override String get theirItuZone => 'Zona ITU';
	@override String get theirArrlSection => 'Sección ARRL';
	@override String get theirLat => 'Latitud';
	@override String get theirLon => 'Longitud';
	@override String get theirPower => 'Su potencia';
}

// Path: qsoList
class _Translations$qsoList$es extends Translations$qsoList$en {
	_Translations$qsoList$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get empty => 'No hay ningún QSO, ¡haz un contacto!';
	@override String get bandOrModeWarning => 'Por favor, asegúrate de que tu banda y modo sean correctos';
	@override String get today => 'Hoy';
	@override String get yesterday => 'Ayer';
	@override String get tomorrow => 'mañana';
	@override late final _Translations$qsoList$find$es find = _Translations$qsoList$find$es._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$es extends Translations$loggingPanel$en {
	_Translations$loggingPanel$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get stats => 'Estadísticas de la Operación';
	@override String get scoring => 'Puntuación';
	@override String get duplicates => 'Duplicados';
}

// Path: fyi
class _Translations$fyi$es extends Translations$fyi$en {
	_Translations$fyi$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'SWR alto ${swr}';
	@override String swrWarning({required Object swr}) => 'SWR ${swr}';
	@override String respotIn({required Object seconds}) => 'Re-spot en ${seconds} s';
	@override String spottedBy({required Object spotter}) => '${spotter} te hizo spot';
	@override String spottedByOn({required Object spotter, required Object freq}) => '${spotter} te hizo spot en ${freq}';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$es extends Translations$callInfo$en {
	_Translations$callInfo$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => 'Mostrar Imagen';
	@override String loadPhotoFrom({required Object host}) => 'Cargar foto desde ${host}';
	@override String get imageUnavailable => 'Foto no disponible';
	@override String get photo => 'Foto';
	@override String get notes => 'Notas';
	@override String distanceTo({required Object distance}) => '${distance} a';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) a';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) a';
	@override String distanceAway({required Object distance}) => 'a ${distance}';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => 'a ${distance} (${bearing}°)';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => 'a ${distance} (${bearing}° / ${reverse}°)';
	@override String get awayPortable => 'Portable';
	@override String get awayMobile => 'Móvil';
	@override String get awayMaritimeMobile => 'Móvil Marítimo';
	@override String get awayAeronauticalMobile => 'Móvil Aeronáutico';
	@override String get awayParachuteMobile => 'Móvil en Paracaídas';
	@override String withAway({required Object place, required Object away}) => '${place} (${away})';
	@override String get thisOpCountOne => '1 QSO en esta operación';
	@override String thisOpCountOther({required Object count}) => '${count} QSOs en esta operación';
	@override String get otherOpsCountOne => '1 QSO en otras operaciones';
	@override String otherOpsCountOther({required Object count}) => '${count} QSOs en otras operaciones';
	@override String andMore({required Object count}) => '… y ${count} más';
	@override String withCall({required Object call}) => 'con ${call}';
	@override String fromOperation({required Object where}) => 'desde ${where}';
	@override late final _Translations$callInfo$history$es history = _Translations$callInfo$history$es._(_root);
}

// Path: settings
class _Translations$settings$es extends Translations$settings$en {
	_Translations$settings$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configuración';
	@override String get language => 'Idioma';
	@override String languageSystem({required Object language}) => 'Seguir la configuración del sistema (${language})';
	@override late final _Translations$settings$theme$es theme = _Translations$settings$theme$es._(_root);
	@override late final _Translations$settings$themeDescription$es themeDescription = _Translations$settings$themeDescription$es._(_root);
	@override String get fontScale => 'Tamaño de Textos';
	@override late final _Translations$settings$fontScaleOpts$es fontScaleOpts = _Translations$settings$fontScaleOpts$es._(_root);
	@override late final _Translations$settings$keepDeviceAwake$es keepDeviceAwake = _Translations$settings$keepDeviceAwake$es._(_root);
	@override String get layoutDensity => 'Densidad del Diseño';
	@override late final _Translations$settings$layoutDensityOpts$es layoutDensityOpts = _Translations$settings$layoutDensityOpts$es._(_root);
	@override String layoutDensityClamped({required Object effective}) => 'la ventana es demasiado baja, usando ${effective}';
	@override String get layoutDensityAtLimit => 'al límite';
	@override String get distanceUnits => 'Unidades de Distancia';
	@override late final _Translations$settings$distanceUnitsOpts$es distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$es._(_root);
	@override String get userInterface => 'Interfaz de Usuario';
	@override late final _Translations$settings$logging$es logging = _Translations$settings$logging$es._(_root);
	@override late final _Translations$settings$catServer$es catServer = _Translations$settings$catServer$es._(_root);
	@override late final _Translations$settings$cluster$es cluster = _Translations$settings$cluster$es._(_root);
	@override late final _Translations$settings$spotting$es spotting = _Translations$settings$spotting$es._(_root);
	@override late final _Translations$settings$radio$es radio = _Translations$settings$radio$es._(_root);
	@override late final _Translations$settings$help$es help = _Translations$settings$help$es._(_root);
	@override late final _Translations$settings$exports$es exports = _Translations$settings$exports$es._(_root);
	@override late final _Translations$settings$assistants$es assistants = _Translations$settings$assistants$es._(_root);
	@override late final _Translations$settings$agentLink$es agentLink = _Translations$settings$agentLink$es._(_root);
	@override late final _Translations$settings$extensionSections$es extensionSections = _Translations$settings$extensionSections$es._(_root);
	@override late final _Translations$settings$map$es map = _Translations$settings$map$es._(_root);
	@override late final _Translations$settings$integrations$es integrations = _Translations$settings$integrations$es._(_root);
	@override late final _Translations$settings$linkSenders$es linkSenders = _Translations$settings$linkSenders$es._(_root);
	@override late final _Translations$settings$privacy$es privacy = _Translations$settings$privacy$es._(_root);
	@override String get operatorCall => 'Indicativo del Operador';
	@override late final _Translations$settings$sync$es sync = _Translations$settings$sync$es._(_root);
	@override late final _Translations$settings$peers$es peers = _Translations$settings$peers$es._(_root);
	@override String get developerMode => 'Modo Desarrollador';
	@override late final _Translations$settings$supporter$es supporter = _Translations$settings$supporter$es._(_root);
	@override late final _Translations$settings$syncPanel$es syncPanel = _Translations$settings$syncPanel$es._(_root);
	@override late final _Translations$settings$accounts$es accounts = _Translations$settings$accounts$es._(_root);
	@override late final _Translations$settings$station$es station = _Translations$settings$station$es._(_root);
	@override late final _Translations$settings$offlineData$es offlineData = _Translations$settings$offlineData$es._(_root);
	@override late final _Translations$settings$profiles$es profiles = _Translations$settings$profiles$es._(_root);
	@override late final _Translations$settings$search$es search = _Translations$settings$search$es._(_root);
	@override late final _Translations$settings$developer$es developer = _Translations$settings$developer$es._(_root);
	@override late final _Translations$settings$about$es about = _Translations$settings$about$es._(_root);
	@override late final _Translations$settings$credits$es credits = _Translations$settings$credits$es._(_root);
	@override late final _Translations$settings$panels$es panels = _Translations$settings$panels$es._(_root);
	@override String get showMoreSettings => 'Mostrar más ajustes';
	@override String get gridPrecision => 'Precisión de la Cuadrícula';
	@override late final _Translations$settings$gridPrecisionOpts$es gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$es._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$es gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$es._(_root);
	@override late final _Translations$settings$systemLists$es systemLists = _Translations$settings$systemLists$es._(_root);
}

// Path: commands
class _Translations$commands$es extends Translations$commands$en {
	_Translations$commands$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => 'Primero habilita la sincronización en Configuración.';
	@override String get fullResyncStarted => 'Resincronización completa iniciada: antes se respaldaron los datos locales.';
	@override String noDataFilesMatched({required Object target}) => 'Ningún archivo de datos coincide con "${target}".';
	@override String reloadFailed({required Object error}) => 'Error al recargar: ${error}';
	@override String get reloadingAll => 'Recargando todos los archivos de datos…';
	@override String reloadingTarget({required Object target}) => 'Recargando archivos de datos de ${target}…';
	@override String get updatingAllDataFiles => 'Buscando actualizaciones de todos los archivos de datos…';
	@override String updatingDataFiles({required Object names}) => 'Buscando actualizaciones de ${names}…';
	@override String updateDataFilesFailed({required Object error}) => 'Error al actualizar: ${error}';
	@override String get appUpdatesNotChecked => 'Este build no busca actualizaciones';
	@override String get appUpToDate => 'La aplicación está actualizada';
	@override String get appUpdateCheckFailed => 'No se pudieron buscar actualizaciones de la aplicación';
	@override String get appUpdateNotOpened => 'Hay una actualización disponible, pero no se abrió su página en la tienda';
	@override String get noCatalogExtensions => 'No hay extensiones instaladas desde el catálogo';
	@override String get extensionCheckFailed => 'No se pudo acceder al catálogo de extensiones';
	@override String get extensionCheckUnderWay => 'Ya se está consultando el catálogo de extensiones: inténtalo de nuevo en un momento';
	@override String get extensionsUpToDate => 'Las extensiones están actualizadas';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Se reemplazó una extensión instalada: consulta su aviso',
		other: 'Se reemplazaron ${count} extensiones instaladas: consulta sus avisos',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} actualización de extensión encontrada',
		other: '${count} actualizaciones de extensiones encontradas',
	);
	@override String unknownExperiment({required Object token}) => 'Experimento desconocido "${token}"';
	@override String experimentEnabled({required Object name}) => '${name} habilitado';
	@override String experimentDisabled({required Object name}) => '${name} deshabilitado';
	@override String get sentryTestSent => 'Informe de error de prueba enviado a Sentry';
	@override String get idleMetricsEnabled => 'Métricas de inactividad habilitadas en la barra de estado';
	@override String get idleMetricsDisabled => 'Métricas de inactividad deshabilitadas';
	@override String get sentryTestLocalOnly => 'Sentry está deshabilitado en este build: el error de prueba solo se registró localmente';
	@override String get noOperationOpen => 'Ese comando necesita una operación abierta';
	@override String get notInChasing => 'Caza registra fuera de cualquier operación, así que ese comando no tiene nada que cambiar';
	@override String get operatorNotInChasing => 'Caza registra fuera de cualquier operación: configura su operador en Estación Cazadora';
	@override String unknownSegmentKind({required Object kind}) => 'No sé cómo marcar un \'${kind}\'';
	@override String goUnavailable({required Object place}) => '${place} no está activado en esta aplicación';
	@override String goUnknown({required Object to}) => 'No sé cómo ir a \'${to}\'';
	@override String get goBlocked => 'Cierra primero el diálogo abierto';
	@override String get operationAlreadyStarted => 'Esta operación ya tiene una marca de inicio';
	@override String get couldNotOpenLocation => 'Se agregó la pausa, pero no se pudo abrir la pantalla de ubicación';
	@override String get noTestOperations => 'No hay operaciones de prueba que purgar';
	@override String get purgeTestsUnavailable => 'PURGETESTS necesita mostrar un diálogo de confirmación, que no está disponible aquí';
	@override String get syncAllUnavailable => 'SYNCALL necesita mostrar un diálogo de confirmación, que no está disponible aquí';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Se purgó ${count} operación de prueba',
		other: 'Se purgaron ${count} operaciones de prueba',
	);
	@override String purgeTestsSomeFailed({required Object purged, required Object total}) => 'Se purgaron ${purged} de ${total} operaciones de prueba, el resto falló; inténtalo de nuevo con PURGETESTS';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Se purgó ${count} contacto de prueba sin operación',
		other: 'Se purgaron ${count} contactos de prueba sin operación',
	);
	@override String get purgeTestsContactsFailed => 'Se purgaron las operaciones de prueba, pero fallaron los contactos de prueba sin operación; inténtalo de nuevo con PURGETESTS';
	@override String get purgeTestsNothingToDo => 'No se purgó nada';
	@override String receivedPurgesSomeFailed({required Object removed, required Object total}) => 'Se eliminaron ${removed} de ${total} operaciones de prueba, el resto falló; inténtalo de nuevo con Revisar';
	@override String get receivedPurgesFailed => 'No se pudieron eliminar esas operaciones de prueba: inténtalo de nuevo con Revisar';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} operación de prueba se eliminó en otro dispositivo',
		other: '${count} operaciones de prueba se eliminaron en otro dispositivo',
	);
	@override String get receivedPurgesReview => 'Revisar';
	@override String get settingOn => 'Activado';
	@override String get settingOff => 'Desactivado';
	@override String get settingEmpty => '(vacío)';
	@override String get settingSecretSet => '(establecido)';
	@override String get settingSecretUnset => '(sin establecer)';
	@override String settingSelectedCount({required Object count}) => '${count} seleccionados';
	@override String get settingExpectsOnOff => 'activado o desactivado';
	@override String settingExpectsOneOf({required Object choices}) => 'uno de: ${choices}';
	@override String get settingExpectsNumber => 'un número';
	@override String settingVanished({required Object label}) => '“${label}” ya no está disponible';
	@override String get noCwKeyer => 'Ninguna radio conectada puede manipular CW';
	@override String get noKeyer => 'Ninguna radio conectada puede manipular CW ni reproducir memorias de voz';
	@override String get keyerNeedsOperation => 'Abre una operación para usar el keyer de CW';
	@override String get esmExperimentOff => 'Enter Envía Mensajes está desactivado: actívalo con EXP ESM';
	@override String cwSending({required Object text}) => 'Enviando CW: ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'Mensaje de CW F${n}: ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'El mensaje de CW F${n} no se envió: las extensiones no están listas';
	@override String voiceMessageError({required Object n, required Object error}) => 'Mensaje de Fonía M${n}: ${error}';
	@override String get voiceMessageNotRendered => 'las extensiones no están listas';
	@override String so2rRadioCannotKey({required Object radio}) => 'No se envió nada: la Radio ${radio} no puede transmitir eso';
	@override String opStyleUnknown({required Object opStyle}) => 'No es un estilo de operación: ${opStyle}';
	@override String get opStyleTrackingOff => 'El seguimiento de Run/S&P está desactivado: actívalo en Configuración › Logging';
	@override String get opStyleNeedsOperation => 'Abre una operación para establecer Run o S&P';
	@override String get so2rNoRadioB => 'No se envió nada: elige una Radio B en Configuración de Estación para transmitir desde este conjunto';
	@override String get swapExperimentOff => 'SO2R está desactivado: actívalo con EXP SO2R';
	@override String get swapNeedsOperation => 'Abre una operación para intercambiar las radios';
	@override String get swapNoRadioB => 'No se intercambió nada: elige una Radio B en Configuración de Estación';
	@override String get swapEditing => 'No se intercambió nada: primero termina de editar el contacto';
	@override String swapOnAir({required Object radio}) => 'No se intercambió nada: la Radio ${radio} está al aire';
	@override String swapKeyerBusy({required Object radio}) => 'No se intercambió nada: la Radio ${radio} tiene mensajes en curso o en espera';
	@override String get swapLocked => 'No se intercambió nada: esta operación no admite cambios en este momento';
	@override String get swapDone => 'Radios A y B intercambiadas';
	@override String swapNotConnected({required Object radio}) => 'Intercambiadas, pero la Radio ${radio} no está conectada y no se movió';
	@override String get swapNoneConnected => 'Intercambiadas, pero ninguna de las radios está conectada, así que ninguna se movió';
	@override String get swapSplitDone => 'A y B intercambiados';
	@override String get swapSplitOnAir => 'No se intercambió nada: la radio está al aire';
	@override String get swapNothing => 'Nada que intercambiar: el split está desactivado';
	@override String settingNotStored({required Object label}) => '“${label}” no aceptó ese valor';
}

// Path: commandDialog
class _Translations$commandDialog$es extends Translations$commandDialog$en {
	_Translations$commandDialog$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Busca indicativos o escribe un comando';
	@override String noResults({required Object text}) => 'Nada coincide con “${text}”';
	@override String get sectionCommands => 'Comandos';
	@override String get sectionGoTo => 'Ir a';
	@override String get sectionOperations => 'Operaciones';
	@override String get goHome => 'Inicio';
	@override String get goSettings => 'Configuración';
	@override String get goNewOperation => 'Nueva operación';
	@override String get sectionSuggestions => 'Prueba';
	@override String get lookingUp => 'Buscando indicativo…';
	@override String get blockedByPane => 'No se pueden usar comandos mientras haya un panel o un diálogo abierto';
}

// Path: sets
class _Translations$sets$es extends Translations$sets$en {
	_Translations$sets$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Nueva Carpeta';
	@override String get deleteFolder => 'Eliminar Carpeta';
	@override String deleteFolderConfirm({required Object name}) => '¿Eliminar la carpeta ${name}? Su contenido sube un nivel.';
	@override String get rename => 'Renombrar';
	@override String get duplicate => 'Duplicar';
	@override String duplicateName({required Object name}) => 'Copia de ${name}';
	@override String duplicateFailed({required Object name, required Object error}) => 'No se pudo duplicar ${name}: ${error}';
	@override String get moveTo => 'Mover a…';
	@override String moveTitle({required Object name}) => 'Mover ${name} a';
	@override String get topLevel => 'Nivel superior';
	@override String get export => 'Exportar…';
	@override String get import => 'Importar…';
	@override String get delete => 'Eliminar…';
	@override String get deleteSet => 'Eliminar Conjunto';
	@override String deleteConfirm({required Object name}) => '¿Eliminar ${name}? Esto no se puede deshacer.';
	@override String deleteFailed({required Object name, required Object error}) => 'No se pudo eliminar ${name}: ${error}';
	@override String get inUse => 'En uso';
	@override String actions({required Object name}) => 'Acciones para ${name}';
	@override String get empty => 'Carpeta vacía';
	@override String exported({required Object location}) => 'Guardado en ${location}';
	@override String exportedNamed({required Object names}) => 'Guardado: ${names}';
	@override String exportFailed({required Object error}) => 'No se pudo exportar: ${error}';
	@override String importPickerFailed({required Object error}) => 'No se pudo abrir el archivo: ${error}';
	@override String importFailed({required Object filename, required Object error}) => 'No se pudo importar ${filename}: ${error}';
	@override String imported({required Object name}) => 'Se importó ${name}';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} no es un conjunto que esta aplicación pueda leer: ${problem}';
	@override String get problemUnreadable => 'no es un archivo de conjunto';
	@override String get problemWrongKind => 'contiene otro tipo de conjunto';
	@override String get problemNewerVersion => 'fue creado por una versión más reciente de la aplicación';
	@override String get problemMalformed => 'algunas de sus partes están dañadas';
	@override String get extensionsFolder => 'Extensiones';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name} proviene de la extensión ${extension}.\nPara hacer cambios, duplícalo en ${manage} y usa la copia.';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Se importó ${name}, con ${n} problema',
		other: 'Se importó ${name}, con ${n} problemas',
	);
	@override String get problems => 'Problemas…';
	@override String problemsTitle({required Object name}) => 'Problemas en ${name}';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} problema',
		other: '${n} problemas',
	);
}

// Path: themes
class _Translations$themes$es extends Translations$themes$en {
	_Translations$themes$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => 'Tema de Color';
	@override String get title => 'Temas';
	@override String get manage => 'Gestionar Temas…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'Mi Tema';
	@override String get fileLabel => 'Tema de Ham2K';
	@override String get fileStem => 'Tema';
	@override String get missing => 'Este tema no está en este dispositivo';
	@override late final _Translations$themes$modeFixed$es modeFixed = _Translations$themes$modeFixed$es._(_root);
	@override String get replaceTitle => 'Reemplazar Tema';
	@override String replaceText({required Object name}) => 'Ya tienes ${name}. ¿Reemplazarlo con este archivo o conservar ambos?';
	@override String get replace => 'Reemplazar';
	@override String get keepBoth => 'Conservar Ambos';
	@override String get allLayouts => 'Tema de Color para Todos los Diseños';
	@override String get overrideOption => 'Personalizar…';
	@override String get overrideEdit => 'Editar Personalización…';
	@override String overrideTitle({required Object name}) => 'Personalización del Tema de ${name}';
	@override String get overrideColors => 'Colores';
	@override String get overrideColorsHelp => 'Establece colores y ajústalos como lo hace un archivo de tema, sobre el tema y el modo elegidos arriba.';
	@override String get overrideUnreadable => 'De este texto no se puede leer una personalización.';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$es extends Translations$keyboardShortcuts$en {
	_Translations$keyboardShortcuts$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Atajos de Teclado';
	@override String get description => 'Personaliza las asignaciones de teclas';
	@override String get search => 'Buscar comandos y teclas';
	@override late final _Translations$keyboardShortcuts$sets$es sets = _Translations$keyboardShortcuts$sets$es._(_root);
	@override String get resetAll => 'Restablecer Todo';
	@override String get resetAllTitle => '¿Restablecer todos los atajos?';
	@override String get resetAllBody => 'Cada comando vuelve a sus teclas por defecto, y se eliminan las teclas asignadas a comandos escritos.';
	@override String get resetAllKeepsMidi => 'Los comandos conservan los controles MIDI que tienen asignados.';
	@override String get reset => 'Restablecer';
	@override String get noKey => 'Sin tecla';
	@override String get changed => 'Modificado';
	@override String conflict({required Object keys, required Object commands}) => '${keys} también está asignado a ${commands}';
	@override String get groupApp => 'Aplicación';
	@override String get groupKeying => 'Manipulación';
	@override String get groupStation => 'Estación';
	@override String get groupLogging => 'Logging';
	@override String get groupCommands => 'Comandos';
	@override String get groupFixed => 'Teclas Fijas';
	@override String get contextApp => 'En cualquier lugar';
	@override String get contextLogView => 'Vistas de Operación, Caza y Logs';
	@override String get contextOperation => 'Vista de Operación, manipulando una radio CAT';
	@override String get contextLogging => 'En el panel de logging';
	@override String get contextStation => 'Vistas de Operación y Caza';
	@override String get addCommand => 'Agregar un Comando…';
	@override String unknownCommand({required Object command}) => 'Comando desconocido: ${command}';
	@override late final _Translations$keyboardShortcuts$command$es command = _Translations$keyboardShortcuts$command$es._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$es fixed = _Translations$keyboardShortcuts$fixed$es._(_root);
	@override late final _Translations$keyboardShortcuts$editor$es editor = _Translations$keyboardShortcuts$editor$es._(_root);
	@override late final _Translations$keyboardShortcuts$file$es file = _Translations$keyboardShortcuts$file$es._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$es modifier = _Translations$keyboardShortcuts$modifier$es._(_root);
	@override late final _Translations$keyboardShortcuts$platform$es platform = _Translations$keyboardShortcuts$platform$es._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$es extends Translations$expiredBuild$en {
	_Translations$expiredBuild$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Este build ha caducado';
	@override String get body => 'Por favor, visita ham2k.com y consigue una versión más reciente.';
	@override String get visit => 'Visitar ham2k.com';
	@override String get dismiss => 'Continuar de todos modos';
}

// Path: staleness
class _Translations$staleness$es extends Translations$staleness$en {
	_Translations$staleness$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => 'Hay una actualización importante pendiente';
	@override String get codePushFloorBody => 'Esta versión tiene una corrección que aún no tienes.';
	@override String get restartToApply => 'Reinicia la aplicación para aplicarla.';
	@override String get quitAndReopen => 'Sal de la aplicación y vuelve a abrirla para aplicarla.';
	@override String get reopenToApply => 'Cierra la aplicación y vuelve a abrirla para aplicarla.';
	@override String get ignoreForNow => 'Ignorar por ahora';
}

// Path: spotting
class _Translations$spotting$es extends Translations$spotting$en {
	_Translations$spotting$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'Aún no hay ningún QSO registrado para hacer spot.';
	@override String get setFrequencyFirst => 'Primero establece una frecuencia.';
	@override String get nothingToSpot => 'Nada para hacer spot: ninguna extensión ofrece spotting aquí.';
	@override String noSuchSource({required Object source, required Object sources}) => 'Ninguna fuente de spots coincide con "${source}". Instaladas: ${sources}.';
	@override String sourceNotOffered({required Object source, required Object sources}) => '"${source}" no ofrece spotting aquí. Disponibles: ${sources}.';
	@override String selfSpotTo({required Object sources}) => '¿Hacer self-spot en ${sources}?';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => '¿Hacer self-spot en ${sources} con "${comment}"?';
	@override String selfSpottingTo({required Object sources}) => 'Haciendo self-spot en ${sources}…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => 'Haciendo self-spot en ${sources}: ${comment}';
	@override String spotLastTo({required Object sources}) => '¿Hacer spot en ${sources} del último QSO registrado?';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => '¿Hacer spot en ${sources} del último QSO registrado, con "${comment}"?';
	@override String spottingLastTo({required Object sources}) => 'Haciendo spot del último QSO en ${sources}…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => 'Haciendo spot del último QSO en ${sources}: ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => '¿Hacer spot de ${call} en ${sources}?';
	@override String spotCallToWithComment({required Object call, required Object sources, required Object comment}) => '¿Hacer spot de ${call} en ${sources} con "${comment}"?';
	@override String spottingCallTo({required Object call, required Object sources}) => 'Haciendo spot de ${call} en ${sources}…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => 'Haciendo spot de ${call} en ${sources}: ${comment}';
	@override String get incompleteCall => 'No se puede hacer spot de un indicativo incompleto: termina primero el indicativo.';
	@override String notACall({required Object call}) => 'No se puede hacer spot de ${call}: no es un indicativo.';
	@override String get needsLiveTime => 'Los spots solo se hacen en tiempo real.';
	@override String spotFailed({required Object source, required Object message}) => '${source} falló: ${message}';
	@override String get unknownError => 'error desconocido';
	@override String get notSent => 'Spot no enviado.';
	@override String get allSkipped => 'Spot no enviado: todas las fuentes de spots lo omitieron.';
	@override String get notRefreshedOffline => 'Sin conexión: los spots no se actualizaron';
	@override String get noDestination => 'Spot no enviado: ningún destino lo acepta. Consulta Destinos en la configuración de Spotting.';
	@override String get noAutoDestination => 'Ningún destino acepta los re-spots automáticos. Consulta Destinos en la configuración de Spotting.';
}

// Path: dataFiles
class _Translations$dataFiles$es extends Translations$dataFiles$en {
	_Translations$dataFiles$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'Descargando…';
	@override String get upToDate => 'Ya está al día';
	@override String downloadFailedTitle({required Object name}) => 'No se pudo descargar ${name}';
	@override String get downloadFailedWebHint => 'Podría ser un problema de red, o puede que el servidor de este enlace no permita descargas directas desde un navegador web. Prueba con la aplicación de escritorio o móvil, o con otro lugar de alojamiento.';
	@override String get downloadTimedOut => 'El servidor tardó demasiado en responder. Inténtalo de nuevo más tarde.';
	@override String downloadServerError({required Object host, required Object status}) => '${host} respondió con un error (HTTP ${status}). Inténtalo de nuevo más tarde.';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host} no pudo proporcionar este archivo (HTTP ${status}). Comprueba que su dirección siga siendo correcta.';
	@override String downloadRefused({required Object host}) => '${host} no es una dirección desde la que esta extensión pueda descargar.';
	@override String downloadNotADatabase({required Object host}) => '${host} respondió con algo que no es el archivo, a menudo la página de inicio de sesión de una red Wi-Fi. Inténtalo de nuevo cuando tengas conexión.';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'N1MM no tiene un archivo de historial de indicativos para ${stem}.';
	@override String n1mmHistoryUnavailable({required Object stem}) => 'La descarga del historial de indicativos de N1MM para ${stem} no funcionó. Inténtalo de nuevo más tarde.';
	@override String processingFailedTitle({required Object name}) => 'No se pudo procesar ${name}';
	@override String importTooSmall({required Object imported, required Object existing}) => 'La descarga traía solo ${imported} de los ${existing} registros de este dispositivo, así que se conservaron los que faltaban. Si la actualizas en Configuración › Datos Offline, se acepta de todos modos.';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Se importó ${count} registro de ${label}.',
		other: 'Se importaron ${count} registros de ${label}.',
	);
	@override String importedData({required Object label}) => 'Se importaron datos de ${label}.';
	@override String get cleanedUpTitle => 'Se limpiaron datos de extensiones';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Se eliminaron los datos de ${count} archivo de datos de extensiones que ya no están instaladas.',
		other: 'Se eliminaron los datos de ${count} archivos de datos de extensiones que ya no están instaladas.',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} registros';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} registro',
		other: '${count} registros',
	);
	@override String get definitionUnavailable => 'La fuente del archivo no proporcionó una definición: puede que su extensión se esté reiniciando o esté mal configurada. Inténtalo de nuevo en un momento.';
}

// Path: updates
class _Translations$updates$es extends Translations$updates$en {
	_Translations$updates$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Actualización disponible';
	@override String newVersionAvailable({required Object version}) => 'Hay una nueva versión (${version}) disponible.';
	@override String get getIt => 'Obtener';
	@override String get ok => 'OK';
	@override String get updateReady => 'Actualización lista';
	@override String get restartToApply => 'Se descargó una actualización. Reinicia para aplicarla.';
	@override String get appliesNextLaunch => 'Se descargó una actualización. Se aplicará la próxima vez que abras la aplicación.';
	@override String get restartNow => 'Reiniciar ahora';
	@override String get reloadToUpdate => 'Hay una versión más reciente de esta página disponible. Recarga para obtenerla.';
	@override String get reloadNow => 'Recargar ahora';
	@override String get checkForUpdates => 'Buscar Actualizaciones';
	@override String get checkingForUpdates => 'Buscando actualizaciones…';
	@override String get upToDate => 'Al día';
	@override String get checkFailed => 'No se pudo buscar actualizaciones';
	@override String get automaticChecks => 'Buscar automáticamente';
	@override String get automaticChecksDescription => 'Buscar nuevas versiones en segundo plano, a partir de la próxima vez que inicies la aplicación';
}

// Path: extensionService
class _Translations$extensionService$es extends Translations$extensionService$en {
	_Translations$extensionService$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => 'El motor de extensiones no está listo.';
	@override String testFailed({required Object error}) => 'Prueba fallida: ${error}';
	@override String connectedAs({required Object identity}) => 'Conectado como ${identity}';
	@override String get invalidFieldConfiguration => 'Configuración de campo inválida';
	@override String get invalidValue => 'Valor inválido';
	@override String validationError({required Object error}) => 'Error de validación: ${error}';
	@override String actionFailed({required Object error}) => 'Acción fallida: ${error}';
	@override String get commandFailed => 'El comando no se pudo ejecutar';
	@override String commandMayNotChangeSettings({required Object name}) => '${name} no puede cambiar la configuración: no lo pidió al instalarse';
	@override String commandMayNotControlRadio({required Object name}) => '${name} no puede controlar la radio: no lo pidió al instalarse';
	@override String commandDeveloperOnly({required Object name}) => '${name} no puede ejecutar eso: es uno de los comandos de desarrollador propios de la aplicación';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name} cambió ${setting} a ${value}';
	@override String switchedLayout({required Object name, required Object layout}) => '${name} cambió al diseño ${layout}';
	@override String addedLayout({required Object name, required Object layout}) => '${name} agregó el diseño ${layout}';
	@override String changedLayout({required Object name, required Object layout}) => '${name} modificó el diseño ${layout}';
	@override String removedLayout({required Object name, required Object layout}) => '${name} eliminó el diseño ${layout}';
	@override String changedTheme({required Object name}) => '${name} cambió los colores';
	@override String restoredTheme({required Object name}) => '${name} restauró tus colores';
	@override String settingChangeFailed({required Object name}) => '${name} no pudo cambiar un ajuste';
	@override String layoutChangeFailed({required Object name}) => '${name} no pudo cambiar los diseños';
	@override String themeChangeFailed({required Object name}) => '${name} no pudo cambiar los colores';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => 'Ahora mismo no se pueden enviar informes';
	@override String get stashUnavailable => 'No se puede acceder al Almacén de Ficheros Ham2K en este momento';
	@override String activitySearchSourcesFailed({required Object names}) => 'Sin respuesta de ${names} a la búsqueda de actividades, así que pueden faltar algunos resultados.';
	@override String get activitySearchSomeSourcesFailed => 'Algunas extensiones de actividades no respondieron a la búsqueda, así que pueden faltar algunos resultados.';
	@override String timersSuspendedBudget({required Object name}) => '${name} pasó demasiado tiempo en sus temporizadores. Quedan detenidos hasta que se reinicien las extensiones.';
	@override String timersSuspendedFailures({required Object name}) => 'Los temporizadores de ${name} seguían fallando. Quedan detenidos hasta que se reinicien las extensiones.';
	@override String timersSuspendedInterrupted({required Object name}) => '${name} se atascó en un temporizador. Sus temporizadores quedan detenidos hasta que se reinicien las extensiones.';
}

// Path: gpsFollower
class _Translations$gpsFollower$es extends Translations$gpsFollower$en {
	_Translations$gpsFollower$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'La ubicación GPS en tiempo real está en pausa';
	@override String get noPermission => 'No se puede determinar la ubicación de este dispositivo. Permite el acceso a la ubicación para mantener la ubicación de la operación en tiempo real.';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$es extends Translations$operationLocationScreen$en {
	_Translations$operationLocationScreen$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ubicación de la Operación';
	@override String get selectedLocation => 'Ubicación Seleccionada';
	@override String get gridSquare => 'Cuadrícula de Maidenhead';
	@override String get gridInvalid => 'Necesita 4, 6, 8 o 10 caracteres, como FN31pr';
	@override String get suggestedLocations => 'Ubicaciones Sugeridas';
	@override String get deviceGps => 'GPS del Dispositivo';
	@override String peerGps({required Object device}) => 'GPS de ${device}';
	@override String receiverGps({required Object receiver}) => 'GPS de ${receiver}';
	@override String get liveGps => 'Ubicación GPS en tiempo real';
	@override String liveGpsNow({required Object grid}) => '${grid} ahora, se actualiza cada 5 minutos';
	@override String get locating => 'Localizando…';
	@override String get gpsUnavailable => 'Ubicación no disponible';
	@override String get permissionDenied => 'Permiso de ubicación denegado';
	@override String get permissionBlocked => 'Permiso de ubicación bloqueado';
	@override String get moreDetails => 'Más Detalles';
	@override String get stateOrProvince => 'Estado o Provincia (opcional)';
	@override String get controlsUnavailableTitle => 'Controles de actividad no disponibles';
	@override String get controlsUnavailableReason => 'Estas referencias se pueden seguir usando; simplemente no se pudo acceder a sus actividades.';
	@override String get controlsUnavailableRetry => 'Reintentar';
	@override String get county => 'Condado (opcional)';
}

// Path: versionLabel
class _Translations$versionLabel$es extends Translations$versionLabel$en {
	_Translations$versionLabel$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'Versión ${version}';
	@override String patch({required Object patch}) => 'Parche ${patch}';
	@override String build({required Object build}) => 'build ${build}';
}

// Path: notices
class _Translations$notices$es extends Translations$notices$en {
	_Translations$notices$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'No hay ningún aviso';
	@override String get webStorageInMemory => 'Este navegador no pudo ofrecer almacenamiento persistente: el log existe solo en memoria y se PERDERÁ al cerrar esta pestaña. Usa una versión actual de Chrome, Firefox, Safari o Edge.';
	@override String get webStorageUnreliable => 'Este navegador está usando un almacenamiento alternativo que no es seguro con varias pestañas: mantén una sola pestaña abierta y la sincronización activada.';
	@override String get logFromNewerBuildTitle => 'Este log necesita una versión más reciente';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'Tu log fue escrito por una versión más reciente de esta aplicación (versión de almacenamiento ${storage}; esta entiende la ${understood}), así que no se puede abrir y los contactos nuevos no se guardarán. Instala de nuevo la versión más reciente o, si querías usar esta versión, indícale otra carpeta de datos. El log está en ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'Tu log fue escrito por una versión más reciente de esta aplicación (versión de almacenamiento ${storage}; esta entiende la ${understood}), así que no se puede abrir y los contactos nuevos no se guardarán. Abre este log con esa versión más reciente.';
	@override String get uncleanQuit => 'La última vez, esta aplicación se cerró antes de terminar de guardar, así que pueden faltar tus cambios más recientes.';
	@override String get unfinishedImportTitle => 'Una importación no terminó';
	@override String unfinishedImport({required Object filename, required Object total}) => 'Esta aplicación se cerró antes de terminar de importar ${filename}, así que pueden faltar algunos de sus ${total} contactos. Importa el archivo de nuevo para agregar el resto: los contactos que ya están en el log se reconocen y no se agregan dos veces.';
	@override String get quitDuringImportTitle => 'Una importación sigue en curso';
	@override String quitDuringImport({required Object filename, required Object written, required Object total}) => '${filename} aún se está importando (${written} de ${total} contactos). Si sales ahora, la importación se detiene ahí.';
	@override String get quitDuringImportKeep => 'Seguir importando';
	@override String get quitDuringImportQuit => 'Salir de todos modos';
	@override String get preferencesRestoredTitle => 'Configuración restaurada desde un respaldo';
	@override String get preferencesRestored => 'No se pudo leer el archivo de configuración, así que la aplicación restauró su última copia válida. Puede que tengas que volver a configurar lo que cambiaste en tu sesión anterior. El archivo ilegible se conserva junto a ella, con el nombre shared_preferences.corrupt-….json.';
	@override String get preferencesResetTitle => 'Configuración restablecida';
	@override String get preferencesReset => 'No se pudo leer el archivo de configuración y no había ningún respaldo al que recurrir, así que la aplicación se inició con sus valores por defecto. El archivo ilegible se conserva en la carpeta de datos de la aplicación, con el nombre shared_preferences.corrupt-….json.';
	@override String autoConnectHeldTitle({required Object name}) => '${name} no se conectó automáticamente';
	@override String autoConnectHeld({required Object name}) => 'Esta aplicación dejó de responder la última vez que empezó a conectarse a ${name}, así que esta vez no lo intentó para no arriesgarse a que se repita. Comprueba que la radio esté encendida y su cable conectado, y luego pulsa Conectar para esa radio en Configuración.';
	@override String get keychainMoveTitle => 'No se pudieron mover algunas contraseñas';
	@override String get keychainMove => 'Ham2K Power Logger ahora guarda sus contraseñas e inicios de sesión en el llavero bajo su propio nombre, pero algunos de los tuyos aún no se pudieron mover allí. Hasta que elijas, seguirá usándolos donde están. Elige Reintentar para probar de nuevo (macOS puede pedirte la contraseña de tu llavero de inicio de sesión), o continúa sin ellos e ingrésalos de nuevo donde hagan falta.';
	@override String get keychainMoveRetry => 'Reintentar';
	@override String get keychainMoveContinue => 'Continuar sin ellos';
	@override String get syncAccountReplacedTitle => 'Este Mac se está sincronizando con una cuenta nueva';
	@override String so2rSplit({required Object radio}) => 'La radio ${radio} está trabajando en split bajo SO2R.';
	@override String get so2rSplitEnd => 'Terminar split';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'La aplicación no pudo conservar la identidad de sincronización de este Mac al mover sus contraseñas en el llavero, así que el servidor de sincronización lo puso en una cuenta nueva (#${account}) y tu log se está sincronizando allí ahora. Para sincronizar con tu cuenta anterior (#${previous}), vuelve a vincular este Mac a ella en la configuración de sincronización.';
}

// Path: syncAccount
class _Translations$syncAccount$es extends Translations$syncAccount$en {
	_Translations$syncAccount$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => 'Cuenta Anónima (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email} (pendiente de confirmación)';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email} (pendiente de confirmación - #${id})';
}

// Path: deepLink
class _Translations$deepLink$es extends Translations$deepLink$en {
	_Translations$deepLink$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => 'Inicia una operación primero y luego vuelve a enviar ese contacto';
	@override String get waitingInOperation => 'Ese contacto está esperando en la operación que está detrás de esta pantalla';
	@override String get waitingInChasing => 'Ese contacto está esperando en Caza, detrás de esta pantalla';
	@override String unknownActivities({required Object refs}) => 'Este dispositivo no tiene ninguna actividad para ${refs}, así que esas referencias se omitieron';
	@override String activitiesUnavailable({required Object refs}) => 'No se pudo acceder a tus actividades, así que se omitió ${refs}: prueba ese enlace de nuevo';
	@override String askTitle({required Object sender}) => 'Enlace de ${sender}';
	@override String get askTitleUnknown => 'Enlace de otra aplicación';
	@override String askTune({required Object where}) => '¿Sintonizar la radio en ${where}?';
	@override String askQso({required Object calls}) => '¿Rellenar un contacto con ${calls}?';
	@override String askQsoTuned({required Object calls, required Object where}) => '¿Rellenar un contacto con ${calls} y sintonizar la radio en ${where}?';
	@override String askOperation({required Object refs}) => '¿Abrir la operación de ${refs}, iniciando una si hace falta?';
	@override String get askJoin => '¿Pedir unirte a la operación compartida a la que lleva este enlace?';
	@override String askRemember({required Object sender}) => 'No volver a preguntar por enlaces de ${sender}';
	@override String get askRememberUnknown => 'No volver a preguntar por enlaces de ninguna otra aplicación';
	@override String get allow => 'Permitir';
	@override String get deny => 'Denegar';
}

// Path: confirmDevice
class _Translations$confirmDevice$es extends Translations$confirmDevice$en {
	_Translations$confirmDevice$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Confirmar un Dispositivo';
	@override String get codePrompt => 'Ingresa el código que muestra el dispositivo que quiere unirse a esta cuenta.';
	@override String get code => 'Código';
	@override String get lookUp => 'Buscar';
	@override String get codeNotFound => 'Ninguna solicitud coincide con ese código. Los códigos caducan a los 10 minutos: pide uno nuevo en el otro dispositivo.';
	@override String get linkExpired => 'Ese enlace ha caducado. Pide al otro dispositivo que muestre un código QR nuevo.';
	@override String areYouSure({required Object device}) => '¿Vincular ${device} a esta cuenta?';
	@override String get unnamedDevice => 'un dispositivo sin nombre';
	@override String get grantWarning => 'Podrá leer y cambiar todas las operaciones y QSOs de esta cuenta.';
	@override String get needsSyncTitle => 'Este dispositivo aún no sincroniza';
	@override String get needsSyncText => 'Activa la sincronización de Ham2K Log Filer y vincula este dispositivo a una cuenta antes de que pueda admitir a otro.';
	@override String get malformedRequest => 'El servidor de sincronización envió una solicitud que esta aplicación no pudo leer. Pide al otro dispositivo que lo intente de nuevo.';
	@override String get linkIt => 'Vincular Dispositivo';
}

// Path: switchAccounts
class _Translations$switchAccounts$es extends Translations$switchAccounts$en {
	_Translations$switchAccounts$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'Aún no hay detalles de la cuenta';
	@override String get currentAccount => 'Cuenta actual';
	@override String get otherAccounts => 'Otras cuentas';
	@override String get linkToAnother => 'Vincular a otra cuenta';
	@override String get linkWithSibling => 'Vincular con otra aplicación Ham2K';
	@override String get linkWithPolo => 'Vincular con la cuenta de la versión anterior';
	@override String get linkWithSiblingDescription => 'Tienes otra aplicación Ham2K instalada. Vincula con la cuenta que se usa allí.';
	@override String siblingPrompt({required Object app}) => 'Aprueba la solicitud en ${app} y luego vuelve aquí.';
	@override String openSiblingAgain({required Object app}) => 'Abrir ${app} de nuevo';
	@override String get siblingNoGrant => '¿No funcionó? Ábrela de nuevo, o vuelve atrás y vincula de otra manera.';
	@override String siblingOpenFailed({required Object app}) => 'No se pudo abrir ${app}.';
	@override String siblingLinkRenewed({required Object app}) => 'El enlace caducó y hay uno nuevo listo: abre ${app} de nuevo.';
	@override String get tryAgain => 'Reintentar';
	@override String get linkWithQr => 'Vincular con un código QR';
	@override String get linkWithQrDescription => 'Escanéalo desde un dispositivo que ya use la cuenta';
	@override String get linkWithEmail => 'Vincular con una dirección de correo electrónico';
	@override String get linkWithEmailDescription => 'Confirma con un código o un enlace por correo electrónico';
	@override String get enterEmailPrompt => 'Ingresa la dirección de correo electrónico de la cuenta que quieres usar en este dispositivo.';
	@override String get emailAddress => 'Dirección de correo electrónico';
	@override String get linkAccount => 'Vincular cuenta';
	@override String get copiedCode => 'Código copiado al portapapeles';
	@override String get copyCode => 'Copiar código';
	@override String codePrompt({required Object email}) => 'Abre la aplicación Ham2K en un dispositivo ya vinculado con ${email} e ingresa este código para aprobar la solicitud:';
	@override String get waitingForConfirmation => 'Esperando confirmación…';
	@override String get sendEmailInstead => 'Enviar un correo de confirmación en su lugar';
	@override String emailSent({required Object email}) => 'Se envió un correo electrónico a ${email}. Ábrelo y confirma la solicitud para vincular este dispositivo.';
	@override String get resendEmail => 'Reenviar correo';
	@override String get qrPrompt => 'Escanea este código QR desde un dispositivo ya vinculado a la cuenta que quieres, por ejemplo con una aplicación Ham2K en tu teléfono.';
	@override String get serverUnreachable => 'No se pudo acceder al servidor de sincronización. Inténtalo de nuevo más tarde.';
	@override String get emailRequired => 'Ingresa una dirección de correo electrónico para vincular.';
	@override String noAccountForEmail({required Object email}) => 'No se encontró ninguna cuenta para ${email}.';
	@override String serverRejected({required Object error}) => 'El servidor de sincronización rechazó la solicitud: ${error}';
	@override String get noLinkCode => 'El servidor de sincronización no devolvió un código de vinculación. Inténtalo de nuevo más tarde.';
	@override String get noConfirmationCode => 'El servidor de sincronización no envió un código de confirmación. Inténtalo de nuevo más tarde.';
	@override String get switchNotAccepted => 'Esa cuenta no aceptó el cambio. Intenta vincularla con una dirección de correo electrónico en su lugar.';
	@override String get requestFailed => 'Algo salió mal al comunicarse con el servidor de sincronización. Inténtalo de nuevo más tarde.';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} QSO',
		other: '${count} QSOs',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} operación',
		other: '${count} operaciones',
	);
}

// Path: qsonImport
class _Translations$qsonImport$es extends Translations$qsonImport$en {
	_Translations$qsonImport$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importar Operación QSON';
	@override String get description => 'Crea una nueva operación a partir de un archivo QSON, como los que exporta el Modo Desarrollador aquí o en PoLo.';
	@override String importing({required Object filename}) => 'Importando ${filename}…';
	@override String failed({required Object filename, required Object error}) => 'No se pudo importar ${filename}: ${error}';
	@override String pickerFailed({required Object error}) => 'No se pudo abrir un archivo para importar: ${error}';
	@override String notUtf8({required Object filename}) => '${filename} no es texto UTF-8, así que no es un archivo QSON';
	@override String notJson({required Object filename}) => '${filename} no es un archivo JSON, así que no es un archivo QSON';
	@override String notOperation({required Object filename}) => '${filename} no contiene una operación QSON';
	@override String get busy => 'Ya hay una importación en curso. Espera a que termine antes de empezar otra.';
}

// Path: adifImport
class _Translations$adifImport$es extends Translations$adifImport$en {
	_Translations$adifImport$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importar QSOs desde ADIF';
	@override String reading({required Object filename}) => 'Leyendo ${filename}…';
	@override String comparing({required Object filename}) => 'Comparando ${filename} con importaciones anteriores…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} registro',
		other: '${formatted} registros',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${total} registros, ${unique} QSO único',
		other: '${total} registros, ${unique} QSOs únicos',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} ya está en tu log',
		other: '${formatted} ya están en tu log',
	);
	@override String importedBefore({required Object date}) => 'Este archivo ya se importó el ${date}';
	@override String get downloadCopy => 'Descargarlo';
	@override String copyUnavailable({required Object filename}) => 'No se pudo descargar la copia de ${filename}.';
	@override String noCopyKept({required Object filename}) => 'No se conserva ninguna copia de ${filename}.';
	@override String copySaved({required Object location}) => 'Guardado en ${location}';
	@override String copySavedNamed({required Object names}) => 'Guardado: ${names}';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} eliminado de tu log, así que no se importa de nuevo',
		other: '${formatted} eliminados de tu log, así que no se importan de nuevo',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} QSO no indica con qué indicativo se hizo',
		other: '${formatted} QSOs no indican con qué indicativo se hicieron',
	);
	@override String get stationCallLabel => 'Importarlos como';
	@override String get stationCallConfirm => 'Continuar';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} se importará',
		other: '${formatted} se importarán',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} contacto nuevo',
		other: '${formatted} contactos nuevos',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} se combinará con un contacto existente',
		other: '${formatted} se combinarán con contactos existentes',
	);
	@override String get showChanges => 'Mostrar cambios';
	@override String get hideChanges => 'Ocultar cambios';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}';
	@override String get emptyValue => '(vacío)';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} campo vacío rellenado',
		other: '${formatted} campos vacíos rellenados',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'y ${count} contacto más',
		other: 'y ${formatted} contactos más',
	);
	@override String get noReplacements => 'No se reemplaza nada en tu log';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} no se puede importar (sin indicativo)',
		other: '${formatted} no se pueden importar (sin indicativo)',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} requiere revisión',
		other: '${formatted} requieren revisión',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'No se pudieron leer las referencias ni las confirmaciones de ${count} contacto',
		other: 'No se pudieron leer las referencias ni las confirmaciones de ${formatted} contactos',
	);
	@override String partialRefs({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Las referencias o confirmaciones de ${programs} pueden estar incompletas en ${count} contacto',
		other: 'Las referencias o confirmaciones de ${programs} pueden estar incompletas en ${formatted} contactos',
	);
	@override String get stackingTypesUnknown => 'Los contactos combinados podrían perder una referencia: las actividades no pudieron indicar qué tipos se acumulan. Cancela y reintenta para evitarlo.';
	@override String get nothingToImport => 'No hay nada en este archivo que se pueda importar';
	@override String get confirm => 'Importar';
	@override String importing({required Object filename}) => 'Importando ${filename}…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} contacto importado desde ${filename}',
		other: '${formatted} contactos importados desde ${filename}',
	);
	@override String failed({required Object filename, required Object error}) => 'No se pudo importar ${filename}: ${error}';
	@override String notAdif({required Object filename}) => '${filename} no parece un archivo ADIF';
	@override String get needsManage => 'Solo el propietario o un administrador de esta operación compartida puede importar archivos en ella';
	@override String get needsAccountManage => 'Solo el propietario o un administrador de esta cuenta puede importar archivos en ella';
	@override String stationWarning({required Object calls, required Object station}) => 'Advertencia: este ADIF tiene QSOs de ${calls}, pero se importarán como ${station} si continúas.';
	@override String get stationCallJoin => ' y ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} no tiene fecha y no se puede importar',
		other: '${formatted} no tienen fecha y no se pueden importar',
	);
	@override String activationFound({required Object refs}) => 'Este archivo registra una activación de ${refs}.';
	@override String get addActivation => 'Agregarla a esta operación';
	@override String recordFailed({required Object filename}) => 'No se pudo guardar el registro de la importación de ${filename}, así que al importarlo de nuevo no se indicará que ya se había importado.';
	@override String shortfall({required Object written, required Object planned}) => 'Solo se pudieron aplicar ${written} de ${planned}: el log cambió mientras decidías.';
	@override String get busy => 'Ya hay una importación en curso. Espera a que termine antes de empezar otra.';
	@override String tooMany({required Object filename, required Object limit}) => '${filename} tiene más de ${limit} QSOs, el máximo que una operación puede importar a la vez.';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename} tiene más de ${limit} QSOs. Importar un ADIF en una operación está pensado para agregar unos pocos QSOs, no para traer un log grande: para eso usa la vista de Logs. El modo desarrollador te permite importarlo de todos modos, si estás seguro.';
	@override String get importAnyway => 'Importar de todos modos';
}

// Path: offline
class _Translations$offline$es extends Translations$offline$en {
	_Translations$offline$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'Internet: OFFLINE';
	@override String get statusOnline => 'Internet: conectado';
	@override String get noRoute => 'No hay ninguna conexión de red.';
	@override String get unreachable => 'La red funciona, pero ningún servidor responde: suele ser una página de inicio de sesión esperando en un navegador.';
	@override String get reachable => 'Todos los servicios responden con normalidad.';
	@override String get whatStops => 'Las búsquedas, los spots y los archivos de datos están en pausa. El logging y la sincronización con dispositivos cercanos, no.';
	@override String get servicesTitle => 'Servicios';
	@override String get noServices => 'Aún no ha respondido ningún servicio.';
	@override String lastSuccess({required Object when}) => 'Respondió por última vez hace ${when}';
	@override String get neverSucceeded => 'Aún no ha respondido';
	@override String nextAttempt({required Object when}) => 'Próximo intento en ${when}';
	@override String get nextAttemptNow => 'Próximo intento pendiente';
	@override String get retry => 'Reintentar ahora';
	@override String get retrying => 'Intentando…';
	@override String get retryReached => 'Conexión restablecida.';
	@override String get retryUnreachable => 'Sigue sin responder.';
	@override String get retryNotAttempted => 'No hay nada que enviar ahora mismo.';
	@override String get retryThrottled => 'Acabas de intentarlo: espera un momento.';
	@override String get retryDisabled => 'La sincronización está desactivada, así que no hay con qué probar la conexión.';
	@override String get syncService => 'Sincronización Ham2K LoFi';
	@override String get retryInFlight => 'Ya se está intentando: espera un momento.';
}

// Path: exportSettings
class _Translations$exportSettings$es extends Translations$exportSettings$en {
	_Translations$exportSettings$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'Configuración base para todas las exportaciones, con plantillas de nombre de archivo y de título separadas para actividades de referencia y otras actividades. Cada tipo de exportación puede aportar sus propios valores por defecto o su configuración personalizada.';
	@override String get referenceActivities => 'Actividades de Referencia';
	@override String get otherActivities => 'Otras Actividades';
	@override String get adifFields => 'Campos ADIF';
	@override String get loadFailed => 'No se pudo cargar la configuración de exportación.';
	@override String get retry => 'Reintentar';
	@override String get compactFileNamesDescriptionOn => 'Nombres de archivo compactos, como N0CALL@US-1234-20260715.adi.';
	@override String get compactFileNamesDescriptionOff => 'Nombres de archivo descriptivos, como 2026-07-15 N0CALL at US-1234.adi.';
	@override String get includePrivateDataDescriptionOn => 'Incluyendo nombres, direcciones, correos electrónicos, notas y ubicaciones precisas en los archivos ADIF.';
	@override String get includePrivateDataDescriptionOff => 'Omitiendo nombres, direcciones, correos electrónicos y notas; limitando las ubicaciones a cuadrículas de seis caracteres.';
	@override String get includeLookupDataDescriptionOn => 'Incluyendo la información de los servicios de búsqueda de indicativos.';
	@override String get includeLookupDataDescriptionOff => 'Omitiendo la información de los servicios de búsqueda de indicativos; conservando los valores ingresados manualmente.';
	@override String get customTemplatesDescriptionOn => 'Tus plantillas personalizadas están activas y se pueden editar a continuación.';
	@override String get customTemplatesDescriptionOff => 'Las plantillas por defecto están activas. Tus plantillas personalizadas se conservan para más adelante.';
	@override String get type => 'Tipo de exportación';
	@override String get defaults => 'Por Defecto';
	@override String get includeLookupData => 'Incluir datos de búsqueda';
	@override String get customTemplates => 'Plantillas Personalizadas';
	@override String get filenameTemplate => 'Plantilla de Nombre de Archivo';
	@override String get compactFilenameTemplate => 'Plantilla de Nombre de Archivo Compacto';
	@override String get titleTemplate => 'Plantilla de Título';
	@override String get adifNotesTemplate => 'Notas de QSO en ADIF';
	@override String get adifCommentTemplate => 'Comentarios de QSO en ADIF';
	@override String get adifQslMessageTemplate => 'Mensaje de QSL en ADIF';
	@override String get shared => 'La configuración se aplica a todas las extensiones que usan este tipo de exportación.';
}

// Path: templateEditor
class _Translations$templateEditor$es extends Translations$templateEditor$en {
	_Translations$templateEditor$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'Vista previa:';
	@override String get reset => 'Restablecer';
	@override String get docs => 'Documentación de Plantillas';
	@override String get preview => 'Vista previa de ejemplo';
	@override String get reference => 'Referencia de plantillas';
	@override String get attributes => 'Atributos Disponibles';
	@override String get filters => 'Filtros';
	@override String get flowControl => 'Control de Flujo';
	@override String get unavailable => 'La vista previa no está disponible hasta que las extensiones estén listas.';
	@override String get empty => '(resultado vacío)';
}

// Path: fileOpen
class _Translations$fileOpen$es extends Translations$fileOpen$en {
	_Translations$fileOpen$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'Suelta tu archivo aquí';
	@override String chooseTitle({required Object filename}) => 'Abrir ${filename}';
	@override String cannotOpen({required Object filename}) => 'No se puede abrir ${filename}';
	@override String get cannotOpenDetail => 'No reconocemos el contenido de este archivo';
	@override String get installExtension => 'Instalar la extensión';
	@override String get importKeyboardShortcuts => 'Importar como conjunto de atajos de teclado';
	@override String get importCwMessages => 'Importar como conjunto de mensajes de CW';
	@override String get importVoiceMessages => 'Importar como conjunto de mensajes de voz';
	@override String get importTheme => 'Importar como tema';
	@override String get importIntoLogs => 'Importar en Logs';
	@override String importInto({required Object name}) => 'Importar en ${name}';
	@override String get importAsOperation => 'Importar como nueva operación';
	@override String importLayoutInto({required Object view}) => 'Importar como diseño de ${view}';
	@override String get importChaseClaims => 'Importar en Caza';
}

// Path: sharedOperations
class _Translations$sharedOperations$es extends Translations$sharedOperations$en {
	_Translations$sharedOperations$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Te uniste a una operación compartida';
	@override String joinedFor({required Object owner}) => 'Te uniste a una operación compartida de ${owner}';
	@override String get asked => 'Pediste unirte. El propietario o un administrador decidirá';
	@override String askedTo({required Object title, required Object owner}) => 'Pediste unirte a ${title}. ${owner} o un administrador decidirá';
	@override String get unknownCode => 'Ninguna operación compartida tiene ese código de invitación';
	@override String get removed => 'Este dispositivo fue eliminado de esa operación';
	@override String get rateLimited => 'Demasiados intentos. Inténtalo de nuevo más tarde';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Demasiados intentos. Inténtalo de nuevo en ${count} minuto',
		other: 'Demasiados intentos. Inténtalo de nuevo en ${count} minutos',
	);
	@override String get ownOperation => 'Esa es una de tus operaciones';
	@override String get unexpected => 'No te pudiste unir: no se entendió la respuesta';
	@override String get noAccount => 'Activa la sincronización en Configuración para unirte a una operación compartida';
	@override String failed({required Object error}) => 'No te pudiste unir: ${error}';
	@override String get unavailable => 'No se pudo conectar con el servidor de sincronización para unirte';
	@override String get noNearby => 'Ningún dispositivo cercano tiene ese código de invitación, y no se puede conectar con el servidor de sincronización';
	@override String request({required Object call}) => '${call} pide unirse';
	@override String requestTo({required Object call, required Object title}) => '${call} pide unirse a ${title}';
	@override String get requestOpen => 'Abrir';
	@override String joinedTo({required Object title}) => 'Te uniste a ${title}';
	@override String declinedFor({required Object owner}) => 'Tu solicitud para unirte a la operación compartida de ${owner} fue rechazada';
	@override String get declined => 'Tu solicitud para unirte a una operación compartida fue rechazada';
	@override String recoverFrom({required Object title, required Object device}) => '¿Recuperar ${title} desde ${device}?';
	@override String recoverAnyFrom({required Object device}) => '¿Recuperar tu operación compartida desde ${device}?';
	@override String get recover => 'Recuperar';
	@override String get recoverLater => 'Ahora no';
	@override late final _Translations$sharedOperations$proposed$es proposed = _Translations$sharedOperations$proposed$es._(_root);
	@override late final _Translations$sharedOperations$ended$es ended = _Translations$sharedOperations$ended$es._(_root);
	@override String get noAnswer => 'El dispositivo cercano con ese código de invitación no respondió. Inténtalo de nuevo';
	@override late final _Translations$sharedOperations$refused$es refused = _Translations$sharedOperations$refused$es._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$es extends Translations$diagInfo$en {
	_Translations$diagInfo$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Información de Diagnóstico';
	@override String get gathering => 'Recopilando información de diagnóstico…';
	@override String get copy => 'Copiar';
	@override String get copied => 'Información de diagnóstico copiada al portapapeles';
	@override String get send => 'Enviar al servidor';
	@override String get sent => 'Enviado. ¡Gracias!';
	@override String get notSent => 'Este build no puede enviar informes. Mejor copia el texto y envíanoslo';
	@override String get sendFailed => 'No se pudo enviar. Mejor copia el texto y envíanoslo';
	@override String get offline => 'Estás offline. Mejor copia el texto y envíanoslo';
	@override String get copyFailed => 'No se pudo copiar. Mejor selecciona el texto y cópialo';
}

// Path: wrapped
class _Translations$wrapped$es extends Translations$wrapped$en {
	_Translations$wrapped$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get close => 'Cerrar Wrapped';
	@override String get previous => 'Diapositiva anterior';
	@override String get next => 'Diapositiva siguiente';
	@override String shareMessage({required Object year}) => 'Mi ${year} al aire, con Ham2K Power Logger #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'No se pudo compartir la diapositiva. Inténtalo de nuevo.';
	@override String saveFailed({required Object error}) => 'No se pudo guardar la diapositiva: ${error}';
	@override String get copyFailed => 'El portapapeles no aceptó la imagen. Inténtalo de nuevo.';
	@override late final _Translations$wrapped$footer$es footer = _Translations$wrapped$footer$es._(_root);
	@override late final _Translations$wrapped$intro$es intro = _Translations$wrapped$intro$es._(_root);
	@override late final _Translations$wrapped$totals$es totals = _Translations$wrapped$totals$es._(_root);
	@override late final _Translations$wrapped$bandsModes$es bandsModes = _Translations$wrapped$bandsModes$es._(_root);
	@override late final _Translations$wrapped$activations$es activations = _Translations$wrapped$activations$es._(_root);
	@override late final _Translations$wrapped$hunting$es hunting = _Translations$wrapped$hunting$es._(_root);
	@override String programRefs({required Object unit, required Object program}) => '${unit} ${program}';
	@override late final _Translations$wrapped$programs$es programs = _Translations$wrapped$programs$es._(_root);
	@override late final _Translations$wrapped$people$es people = _Translations$wrapped$people$es._(_root);
	@override late final _Translations$wrapped$dxcc$es dxcc = _Translations$wrapped$dxcc$es._(_root);
	@override late final _Translations$wrapped$map$es map = _Translations$wrapped$map$es._(_root);
	@override late final _Translations$wrapped$distance$es distance = _Translations$wrapped$distance$es._(_root);
	@override late final _Translations$wrapped$time$es time = _Translations$wrapped$time$es._(_root);
	@override late final _Translations$wrapped$endings$es endings = _Translations$wrapped$endings$es._(_root);
	@override late final _Translations$wrapped$support$es support = _Translations$wrapped$support$es._(_root);
	@override late final _Translations$wrapped$notice$es notice = _Translations$wrapped$notice$es._(_root);
	@override late final _Translations$wrapped$settingsRow$es settingsRow = _Translations$wrapped$settingsRow$es._(_root);
}

// Path: common.list
class _Translations$common$list$es extends Translations$common$list$en {
	_Translations$common$list$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} y ${second}';
	@override String more({required Object first, required Object rest}) => '${first}, ${rest}';
}

// Path: home.nav
class _Translations$home$nav$es extends Translations$home$nav$en {
	_Translations$home$nav$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Operaciones';
	@override String get chase => 'Caza';
	@override String get logs => 'Logs';
	@override String get maps => 'Mapas';
	@override String get settings => 'Configuración';
}

// Path: home.panels
class _Translations$home$panels$es extends Translations$home$panels$en {
	_Translations$home$panels$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Lista de Operaciones';
	@override String get operationsDescription => 'Tus operaciones, las más recientes primero.';
	@override String get version => 'Versión Actual';
	@override String get versionDescription => 'La marca Ham2K, el nombre de esta aplicación y el build que estás usando.';
}

// Path: home.logs
class _Translations$home$logs$es extends Translations$home$logs$en {
	_Translations$home$logs$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logs';
	@override String get titleFor => 'Logs de';
	@override String get emptyCallsigns => 'No hay ningún QSO registrado';
	@override String emptyQsos({required Object call}) => 'No hay QSOs de ${call}';
	@override String get mapNoSelection => 'Selecciona un QSO para verlo en el mapa';
	@override String get searchHint => 'Buscar indicativo o nombre';
	@override String get noSearchMatches => 'Ningún QSO coincide con tu búsqueda';
	@override String get readFailed => 'No se pudo leer este log';
	@override String get refreshFailed => 'No se pudo actualizar este log, así que se muestra como se leyó la última vez';
	@override String get exportStale => 'No se pudo actualizar este log, y una exportación no incluiría lo que cambió desde entonces';
	@override late final _Translations$home$logs$unreadable$es unreadable = _Translations$home$logs$unreadable$es._(_root);
	@override String get titleAll => 'Todos los Logs';
	@override String get allCallsigns => 'Todos los indicativos';
	@override String get noOperation => 'No forma parte de ninguna operación';
	@override String get unsavedTitle => 'Cambios sin guardar';
	@override String get unsavedBody => 'Este QSO tiene cambios que no has guardado.';
	@override String get pendingDeleteBody => 'Este QSO está marcado para eliminarse.';
	@override String get editGone => 'No se guardó: ese QSO ya no está en este log.';
	@override String get discard => 'Descartar';
	@override late final _Translations$home$logs$sheet$es sheet = _Translations$home$logs$sheet$es._(_root);
	@override late final _Translations$home$logs$groupBy$es groupBy = _Translations$home$logs$groupBy$es._(_root);
	@override late final _Translations$home$logs$period$es period = _Translations$home$logs$period$es._(_root);
	@override late final _Translations$home$logs$periodTitle$es periodTitle = _Translations$home$logs$periodTitle$es._(_root);
	@override late final _Translations$home$logs$columns$es columns = _Translations$home$logs$columns$es._(_root);
	@override late final _Translations$home$logs$imports$es imports = _Translations$home$logs$imports$es._(_root);
	@override late final _Translations$home$logs$qsl$es qsl = _Translations$home$logs$qsl$es._(_root);
	@override late final _Translations$home$logs$panels$es panels = _Translations$home$logs$panels$es._(_root);
	@override late final _Translations$home$logs$import$es import = _Translations$home$logs$import$es._(_root);
	@override late final _Translations$home$logs$review$es review = _Translations$home$logs$review$es._(_root);
}

// Path: chase.station
class _Translations$chase$station$es extends Translations$chase$station$en {
	_Translations$chase$station$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Estación Cazadora';
	@override String get stationLabel => 'Estación: ';
	@override String get operatorLabel => 'Op: ';
	@override String get noLocation => 'Sin ubicación';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$es extends Translations$chase$periodInline$en {
	_Translations$chase$periodInline$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get today => 'hoy';
	@override String get thisWeek => 'esta semana';
	@override String get last14Days => 'en los últimos 14 días';
	@override String get thisMonth => 'este mes';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$es extends Translations$chase$periodStats$en {
	_Translations$chase$periodStats$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get today => 'Estadísticas de hoy';
	@override String get thisWeek => 'Estadísticas de esta semana';
	@override String get last14Days => 'Estadísticas de los últimos 14 días';
	@override String get thisMonth => 'Estadísticas de este mes';
}

// Path: chase.period
class _Translations$chase$period$es extends Translations$chase$period$en {
	_Translations$chase$period$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get today => 'Hoy';
	@override String get thisWeek => 'Esta Semana';
	@override String get last14Days => 'Últimos 14 Días';
	@override String get thisMonth => 'Este Mes';
}

// Path: chase.goals
class _Translations$chase$goals$es extends Translations$chase$goals$en {
	_Translations$chase$goals$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Objetivos de Caza';
	@override String remove({required Object name}) => 'Dejar de cazar ${name}';
	@override String get extensionsTitle => 'Más programas de caza';
	@override String setSetting({required Object label}) => 'Establecer ${label}';
	@override String settingTitle({required Object program, required Object label}) => '${program} ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} no es una cuadrícula';
}

// Path: chase.panels
class _Translations$chase$panels$es extends Translations$chase$panels$en {
	_Translations$chase$panels$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSOs';
	@override String get loggingDescription => 'Controles de logging encima de los QSOs cazados en el período.';
	@override String get info => 'Info';
	@override String get infoDescription => 'El indicativo que se está registrando, o las estadísticas del período.';
	@override String get spots => 'Spots';
	@override String get spotsDescription => 'Estaciones con spots al aire, listas para cazar.';
	@override String get map => 'Mapa';
	@override String get mapDescription => 'Los QSOs del período y la estación que se está registrando.';
}

// Path: chase.claims
class _Translations$chase$claims$es extends Translations$chase$claims$en {
	_Translations$chase$claims$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get checking => 'Revisando QSOs para la caza';
	@override String rebuilding({required Object program}) => 'Revisando el log para ${program}';
	@override String progress({required Object done, required Object total}) => '${done} de ${total} QSOs';
}

// Path: chase.notice
class _Translations$chase$notice$es extends Translations$chase$notice$en {
	_Translations$chase$notice$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => 'Nuevo ${program}';
	@override String newRefGuess({required Object program}) => 'Probablemente nuevo ${program}';
	@override String newBand({required Object program}) => 'Nueva banda ${program}';
	@override String newBandGuess({required Object program}) => 'Probablemente nueva banda ${program}';
	@override String newMode({required Object program}) => 'Nuevo modo ${program}';
	@override String newModeGuess({required Object program}) => 'Probablemente nuevo modo ${program}';
	@override String unconfirmed({required Object program}) => '${program} sin confirmar';
	@override String programGuess({required Object notice}) => 'Probablemente ${notice}';
}

// Path: chase.alerts
class _Translations$chase$alerts$es extends Translations$chase$alerts$en {
	_Translations$chase$alerts$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alertas';
	@override String get newRef => 'Nueva referencia';
	@override String get newBand => 'Nueva banda';
	@override String get newMode => 'Nuevo modo';
	@override String get unconfirmed => 'Sin confirmar';
}

// Path: chase.imports
class _Translations$chase$imports$es extends Translations$chase$imports$en {
	_Translations$chase$imports$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => 'Importar ${label}';
	@override String pickTitle({required Object file}) => 'Importar ${file} como';
	@override String done({required Object count, required Object program, required Object file}) => 'Se importaron ${count} entradas de ${program} desde ${file}';
	@override String doneSkipped({required Object count, required Object program, required Object file, required Object skipped}) => 'Se importaron ${count} entradas de ${program} desde ${file}, se omitieron ${skipped} que no se pudieron leer';
	@override String nothing({required Object file, required Object program}) => '${file} no tiene nada que ${program} pueda importar';
	@override String failed({required Object program, required Object file}) => '${program} no pudo leer ${file}';
	@override String unreadable({required Object program, required Object skipped, required Object file}) => '${program} no pudo leer ninguno de los ${skipped} registros de ${file}';
	@override String noProgram({required Object file}) => 'Ningún programa de caza importa ${file}';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$es extends Translations$dialogs$lookupDespiteAssistance$en {
	_Translations$dialogs$lookupDespiteAssistance$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¿Buscar en línea?';
	@override String get body => 'La asistencia está deshabilitada para esta operación. Buscar todos los QSOs usará servicios en línea como QRZ solo por esta vez.';
	@override String bodyRules({required Object rules}) => 'La asistencia está deshabilitada para esta operación para cumplir las reglas de ${rules}. Buscar todos los QSOs usará servicios en línea como QRZ solo por esta vez.';
	@override String get action => 'Buscar en Línea';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$es extends Translations$dialogs$callChange$en {
	_Translations$dialogs$callChange$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => 'Indicativo inválido: ${call}';
	@override String invalidCallsigns({required Object calls}) => 'Indicativos inválidos: ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => '${previous} ha operado hasta ahora. ${typed} se registrará en los nuevos contactos.';
	@override String operatorNoneSoFar({required Object typed}) => 'No se ha registrado ningún operador hasta ahora. ${typed} se registrará en los nuevos contactos.';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'Esta operación ya tiene contactos de ${calls}. ${typed} solo se registrará en los nuevos.';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Registrar también a ${typed} como operador del contacto ya registrado',
		other: 'Registrar también a ${typed} como operador de los ${count} contactos ya registrados',
	);
	@override String get operatorSeveralStations => 'Al usar varias estaciones al aire, no se admiten operadores separados';
	@override String get contactsUnreadable => 'No se pudieron leer los contactos de esta operación, así que cambiar un indicativo aquí no ofrecerá actualizarlos';
	@override String restampFailed({required Object error}) => 'No se pudieron actualizar los contactos ya registrados, así que no se cambió nada: ${error}';
	@override String restampShortfall({required Object written, required Object planned}) => 'Se actualizaron ${written} de ${planned} contactos: el resto ya no está en esta operación';
}

// Path: operation.tabs
class _Translations$operation$tabs$es extends Translations$operation$tabs$en {
	_Translations$operation$tabs$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSOs';
	@override String get info => 'INFO';
	@override String get spots => 'SPOTS';
	@override String get map => 'MAPA';
	@override String get qsosPlain => 'QSOs';
	@override String get clock => 'Reloj';
	@override String get weather => 'Clima';
	@override String get website => 'Sitio Web';
	@override String get remoteScreen => 'Pantalla Remota';
	@override String get solar => 'Solar';
	@override String get radio => 'Radio';
	@override String get summaries => 'Resúmenes de la Operación';
}

// Path: operation.positions
class _Translations$operation$positions$es extends Translations$operation$positions$en {
	_Translations$operation$positions$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'Aún no hay otras posiciones de operación compartiendo esta operación.';
	@override String positionLabel({required Object number}) => 'Pos: ${number}';
	@override String operatorLabel({required Object call}) => 'Op: ${call}';
	@override String get unnamedPosition => 'Otra posición';
	@override String get thisDevice => 'Nuestra posición de operación';
	@override String get nameIn => ' en ';
	@override String get panelTitle => 'Posiciones';
	@override String get panelDescription => 'Lo que está registrando ahora mismo cada posición de operación que comparte esta operación.';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$es extends Translations$operation$lifecycle$en {
	_Translations$operation$lifecycle$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get paused => 'En pausa';
	@override String pausedFor({required Object time}) => 'En pausa desde hace ${time}';
	@override String get completed => 'Operación Completada';
	@override String get start => 'Marcar el inicio';
	@override String get pause => 'Pausar';
	@override String get continueOperation => 'Continuar';
	@override String get restart => 'Reiniciar';
	@override String get exports => 'Exportaciones';
	@override String get end => 'Finalizar operación';
	@override String get moveFailed => 'No se pudo cambiar el estado de la operación';
	@override String get started => 'Iniciada';
	@override String get restarted => 'Reiniciada';
	@override String restartedAfter({required Object name, required Object time}) => '${name} tras ${time}';
	@override String get finished => 'Finalizada';
	@override String finishedWith({required Object name, required Object qsos, required Object time}) => '${name}, con ${qsos} en ${time}';
	@override String lastExportAgo({required Object time}) => 'Última exportación\n${time}';
	@override String lastExportOn({required Object date}) => 'Última exportación el\n${date}';
	@override String get justNow => 'ahora mismo';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'hace ${count} minuto',
		other: 'hace ${count} minutos',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'hace ${count} hora',
		other: 'hace ${count} horas',
	);
}

// Path: operation.menu
class _Translations$operation$menu$es extends Translations$operation$menu$en {
	_Translations$operation$menu$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'Mostrar campos RST';
	@override String get showStateField => 'Mostrar campo de Estado';
	@override String get showGridField => 'Mostrar campo de Cuadrícula';
	@override String get showOptionalFields => 'Mostrar campos de logging opcionales';
	@override String get includeOurExchange => 'Incluir nuestro intercambio en los campos de logging';
	@override String get showDeletedQsos => 'Mostrar QSOs eliminados';
	@override String get showDeletedOps => 'Mostrar operaciones eliminadas';
	@override String get showQsoNumbers => 'Mostrar Números de QSO';
	@override String get lookupAllQsos => 'Buscar todos los QSOs';
	@override String get loggingSettingsTitle => 'Configuración de Logging';
	@override String get actionsSection => 'Acciones';
}

// Path: operation.layout
class _Translations$operation$layout$es extends Translations$operation$layout$en {
	_Translations$operation$layout$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Agregar un Panel';
	@override String get availableSection => 'Paneles disponibles';
	@override String panelSettings({required Object panel}) => 'Configuración de ${panel}';
	@override String get panelSettingsAction => 'Configuración del Panel';
	@override String get panelImportFile => 'Importar desde Archivo…';
	@override String get panelExportFile => 'Exportar a Archivo…';
	@override String panelFileSaved({required Object location}) => 'Guardado en ${location}';
	@override String panelFileFailed({required Object error}) => 'No se pudo guardar el archivo: ${error}';
	@override String panelFileUnreadable({required Object error}) => 'No se pudo leer ese archivo: ${error}';
	@override String panelImportFailed({required Object panel}) => '${panel} no pudo aceptar ese archivo';
	@override String panelMenuFailed({required Object panel, required Object entry}) => '${panel} no pudo ejecutar ${entry}';
	@override String panelSettingsFailed({required Object panel}) => '${panel} no pudo guardar su configuración';
	@override String get viewName => 'Vista de Operación';
	@override String get viewOptions => 'Opciones de diseño de la vista';
	@override String get viewTitleBuiltIn => 'Esta vista viene integrada en la aplicación, y su nombre también';
	@override String get resetOptions => 'Restaurar Valores por Defecto';
	@override String get removePane => 'Eliminar';
	@override String resetPaneConfirm({required Object panel}) => '¿Restaurar ${panel} a sus valores por defecto?';
	@override String get resetPaneConfirmBody => 'Su título, encabezado y tamaño vuelven a los valores por defecto. El resto del diseño queda como está.';
	@override String get resetViewConfirm => '¿Restaurar esta vista a su diseño por defecto?';
	@override String get resetViewConfirmBody => 'Los paneles vuelven a su disposición por defecto, y las opciones de la vista y las de cada panel vuelven a los valores por defecto.';
	@override String paneOptionsTitle({required Object panel}) => 'Configuración de Diseño de ${panel}';
	@override String get paneTitle => 'Título';
	@override String get paneShowHeader => 'Mostrar encabezado';
	@override String get paneShowHeaderTabset => 'Siempre visible mientras este panel comparta un grupo: el encabezado es la forma de llegar a los demás';
	@override String get paneInherit => 'Igual que la aplicación';
	@override String get searchHint => 'Buscar paneles';
	@override String get noPanelsMatch => 'Ningún panel coincide con tu búsqueda.';
	@override String get nothingToAdd => 'Esta vista ya tiene todos los paneles posibles';
	@override String addPanel({required Object panel}) => 'Agregar ${panel}';
	@override String showPreview({required Object panel}) => 'Vista previa de ${panel}';
	@override String missingExtension({required Object name}) => 'Falta la extensión "${name}"';
	@override String get missingExtensionEnable => 'Habilitar';
	@override String get missingExtensionInstall => 'Instalar…';
	@override String get missingExtensionWontRun => 'Esta versión no se ejecutará. Actualízala en Configuración › Extensiones.';
	@override String get missingExtensionUnavailable => 'No disponible en esta aplicación';
	@override String get missingExtensionNotInCatalog => 'No está en el catálogo';
	@override String get missingExtensionCatalogUnreachable => 'No se pudo acceder al catálogo. Inténtalo de nuevo';
	@override String get missingExtensionFailed => 'Eso no funcionó. Inténtalo de nuevo';
	@override String get previewUnavailable => 'No se pudo mostrar la imagen de vista previa de este panel.';
	@override String get nestedPaneTitle => 'Más';
	@override late final _Translations$operation$layout$layouts$es layouts = _Translations$operation$layout$layouts$es._(_root);
	@override String get editLayout => 'Editar Diseño';
	@override String get editingLayout => 'Editando Diseño';
	@override String get editingLayoutShort => 'Editando';
	@override String get revertLayout => 'Descartar los cambios del diseño';
	@override String get done => 'Listo';
	@override String get layoutUnreadableTitle => 'No se pudo leer el diseño';
	@override String get layoutUnreadableBody => 'No se pudo leer tu diseño guardado, así que en su lugar se muestra la disposición por defecto. No se guardará sobre tu original hasta que elijas conservarla.';
	@override String get layoutUnreadableAction => 'Usar este diseño';
	@override String panelRenderFailed({required Object panel}) => 'No se pudo mostrar ${panel}';
	@override String panelOverCharacters({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: envió más de ${max} caracteres';
	@override String panelOverElements({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: su gráfico tiene más de ${max} elementos';
	@override String panelOverDepth({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: su gráfico tiene más de ${max} niveles de anidación';
	@override String panelNotArtwork({required Object panel}) => 'No se pudo mostrar ${panel}: su gráfico no es autocontenido';
	@override String panelOverLayers({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: su escena tiene más de ${max} capas';
	@override String panelOverControls({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: su escena tiene más de ${max} controles';
	@override String panelOverItems({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: parte de su escena tiene más de ${max} entradas';
	@override String panelOverStringLength({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: una cadena de la escena supera los ${max} caracteres';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: su diseño tiene más de ${max} niveles de anidación';
	@override String get panelRenderRetry => 'Reintentar';
	@override String get panelActionFailed => 'Esa acción del panel falló. Inténtalo de nuevo.';
	@override late final _Translations$operation$layout$panels$es panels = _Translations$operation$layout$panels$es._(_root);
	@override String get htmlPanelUnsupported => 'Este panel necesita una vista web, que esta plataforma no ofrece';
	@override String get htmlPanelUnsupportedOnWeb => 'Este panel necesita un entorno aislado que la versión web no puede ofrecer';
}

// Path: operation.export
class _Translations$operation$export$es extends Translations$operation$export$en {
	_Translations$operation$export$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exportaciones de la Operación';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Exportaciones de la Operación: ${n} QSO',
		other: 'Exportaciones de la Operación: ${n} QSOs',
	);
	@override String get logTitle => 'Exportaciones del Log';
	@override String get chaseTitle => 'Exportaciones de Caza';
	@override String get filesTitle => 'Exportaciones de Archivos';
	@override String get cloudSync => 'Sincronización en la Nube Ham2K';
	@override String get syncNow => 'Sincronizar Ahora';
	@override String get syncOff => 'La sincronización está desactivada';
	@override String syncFailed({required Object error}) => 'Error al sincronizar: ${error}';
	@override String get syncNotRun => 'La sincronización no se ejecutó. Revisa Sincronización en la Nube Ham2K en Configuración.';
	@override String get syncedOperation => 'La operación está sincronizada';
	@override String get unsyncedOperation => 'La operación tiene cambios sin sincronizar';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} QSO en esta operación',
		other: '${n} QSOs en esta operación',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} QSO por exportar',
		other: '${n} QSOs por exportar',
	);
	@override String get progressTitle => 'Exportando';
	@override String progressCount({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${done} de ${n} QSO',
		other: '${done} de ${n} QSOs',
	);
	@override String qsosSynced({required Object total}) => 'Los ${total} QSOs están sincronizados';
	@override String qsosPending({required Object pending, required Object total}) => '${pending} de ${total} QSOs pendientes de sincronizar';
	@override String eventsSynced({required Object total}) => '${total} marcadores de evento sincronizados';
	@override String eventsPending({required Object pending, required Object total}) => '${pending} de ${total} marcadores de evento pendientes';
	@override String get loading => 'Cargando opciones de exportación…';
	@override String get noOptions => 'No hay formatos de exportación disponibles (¿el motor de extensiones aún se está iniciando?)';
	@override String get nothingLogged => 'Aún no hay nada que exportar: esta operación no tiene QSOs.';
	@override String get share => 'Compartir';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Guardar ${n} archivo',
		other: 'Guardar ${n} archivos',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Compartir ${n} archivo',
		other: 'Compartir ${n} archivos',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Exportar ${n} archivo',
		other: 'Exportar ${n} archivos',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Descargar ${n} archivo',
		other: 'Descargar ${n} archivos',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Guardar ${n} archivo combinado',
		other: 'Guardar ${n} archivos combinados',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Guardar ${n} archivo',
		other: 'Guardar los ${n} archivos',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Compartir ${n} archivo combinado',
		other: 'Compartir ${n} archivos combinados',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Compartir ${n} archivo',
		other: 'Compartir los ${n} archivos',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Exportar ${n} archivo combinado',
		other: 'Exportar ${n} archivos combinados',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Exportar ${n} archivo',
		other: 'Exportar los ${n} archivos',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Descargar ${n} archivo combinado',
		other: 'Descargar ${n} archivos combinados',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Descargar ${n} archivo',
		other: 'Descargar los ${n} archivos',
	);
	@override String saveOne({required Object name}) => 'Guardar ${name}';
	@override String shareOne({required Object name}) => 'Compartir ${name}';
	@override String exportOne({required Object name}) => 'Exportar ${name}';
	@override String downloadOne({required Object name}) => 'Descargar ${name}';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Almacenar ${n} archivo',
		other: 'Almacenar ${n} archivos',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Almacenar ${n} archivo combinado',
		other: 'Almacenar ${n} archivos combinados',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Almacenar ${n} archivo',
		other: 'Almacenar los ${n} archivos',
	);
	@override String get settingsButton => 'Configuración de exportación';
	@override String get settingsTitle => 'Configuración de Exportación';
	@override late final _Translations$operation$export$compactFileNames$es compactFileNames = _Translations$operation$export$compactFileNames$es._(_root);
	@override late final _Translations$operation$export$includePrivateData$es includePrivateData = _Translations$operation$export$includePrivateData$es._(_root);
	@override String get resultTitle => 'Exportación completada';
	@override String get resultFailedTitle => 'Exportación fallida';
	@override String get resultPartialTitle => 'Exportación incompleta';
	@override String get replaceTitle => '¿Reemplazar los archivos existentes?';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${names} ya está en esta carpeta. ¿Reemplazarlo?',
		other: '${count} de estos archivos ya están en esta carpeta: ${names}. ¿Reemplazarlos?',
	);
	@override String get replaceConfirm => 'Reemplazar';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'No se pudo crear este archivo:',
		other: 'No se pudieron crear estos archivos:',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} archivo exportado a ${path}',
		other: '${n} archivos exportados a ${path}',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} archivo exportado: ${path}',
		other: '${n} archivos exportados: ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} archivo compartido',
		other: '${n} archivos compartidos',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} archivo descargado',
		other: '${n} archivos descargados',
	);
	@override String exportFailed({required Object error}) => 'Error al exportar: ${error}';
	@override late final _Translations$operation$export$stash$es stash = _Translations$operation$export$stash$es._(_root);
	@override late final _Translations$operation$export$push$es push = _Translations$operation$export$push$es._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$es extends Translations$operation$spots$en {
	_Translations$operation$spots$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Ningún spot coincide con tus filtros';
	@override String get disabledNoLocal => 'Spots deshabilitados para esta operación, sin entradas manuales';
	@override String get disabledLocalOff => 'Spots deshabilitados para esta operación, habilita Spots Locales en Configuración › Spotting';
	@override String error({required Object error}) => 'Error al cargar los spots: ${error}';
	@override String get unknownBand => 'Otra';
	@override String get auto => 'Automático';
	@override String autoValue({required Object value}) => 'Automático (Actualmente ${value})';
	@override String valueAuto({required Object value}) => '${value} (Auto)';
	@override String get any => 'Cualquiera';
	@override String get allBands => 'Todas las Bandas';
	@override String get allModes => 'Todos los Modos';
	@override String get phoneAndCw => 'Fonía y Telegrafía';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} spot',
		other: '${count} spots',
	);
	@override String spotsCountFiltered({required Object count, required Object total}) => 'Mostrando ${count} de ${total} spots';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Actualiza para ver ${count} novedad',
		other: 'Actualiza para ver ${count} novedades',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} minutos';
	@override String get callsOfNote => 'Indicativos con Notas';
	@override String get yourSpots => 'Tus Spots';
	@override String get picks => 'Selección de Asistentes';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} spot oculto por ${names}',
		other: '${count} spots ocultos por ${names}',
	);
	@override String get showHidden => 'Mostrar';
	@override String get hideHidden => 'Ocultar';
	@override String get allSpots => 'Todos los Spots';
	@override late final _Translations$operation$spots$continents$es continents = _Translations$operation$spots$continents$es._(_root);
	@override late final _Translations$operation$spots$filters$es filters = _Translations$operation$spots$filters$es._(_root);
	@override String get unavailableTitle => 'Spots no disponibles';
	@override String unavailableText({required Object sources}) => 'Sin respuesta de ${sources}.';
	@override String get failedTitle => 'Error en la fuente de spots';
	@override String failedText({required Object sources}) => 'Se recibió un error de ${sources}.';
	@override String get slideLogIt => 'Registrar';
	@override String get slideIgnore => 'Ignorar';
	@override String get slideRestore => 'Restaurar';
	@override late final _Translations$operation$spots$logConflict$es logConflict = _Translations$operation$spots$logConflict$es._(_root);
}

// Path: operation.import
class _Translations$operation$import$es extends Translations$operation$import$en {
	_Translations$operation$import$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => 'Integraciones';
	@override String integrationSettingsButton({required Object title}) => 'Configuración de ${title}';
	@override String get manageIntegrationExtensions => 'Gestionar tus extensiones de integración…';
	@override String get importAdifAction => 'Importar QSOs desde ADIF';
	@override String get protocolStatusReceiving => 'Recibiendo datos';
	@override String get protocolStatusNoData => 'No se han recibido datos recientemente';
	@override String protocolBindError({required Object error}) => 'No se pudo empezar a escuchar: ${error}';
	@override String get protocolPortShared => 'Puerto en uso por otra aplicación';
	@override String captureFailed({required Object error}) => 'No se pudieron guardar los QSOs entrantes y se está reintentando: ${error}';
	@override String listenFor({required Object program}) => 'Escuchar a ${program}';
	@override String listenerOffer({required Object program}) => 'Instala su extensión para capturar los QSOs que registra ${program}';
	@override String get heardSectionTitle => 'A la escucha de QSOs';
	@override String get senderThisComputer => 'Esta computadora';
	@override String get senderNetwork => 'La red';
	@override String get senderNothingHeard => 'Nada todavía';
	@override String senderComputer({required Object name, required Object address}) => '${name} (${address})';
	@override String get thisDeviceNoAddress => '(esta computadora no está en ninguna red)';
	@override String senderApps({required Object apps, required Object address}) => '${apps} en ${address}';
	@override String senderAppsThisComputer({required Object apps}) => '${apps} en esta computadora';
	@override String senderAppsNetwork({required Object apps}) => '${apps} en la red';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} QSO agregado',
		other: '${count} QSOs agregados',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} QSO en espera',
		other: '${count} QSOs en espera',
	);
	@override String get senderAddToOperation => 'Agregar a la operación';
	@override String get senderAddToChasing => 'Agregar a Caza';
	@override String get senderStopAdding => 'Dejar de agregar';
	@override String stationMismatch({required Object call}) => 'Registrado como ${call}, que no es la estación de esta operación';
	@override String stationMismatchChasing({required Object call}) => 'Registrado como ${call}, que no es la estación de caza';
	@override String get discardAction => 'Descartar';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} QSO nuevo de ${programs}',
		other: '${count} QSOs nuevos de ${programs}',
	);
	@override String get gapDialogTitle => '¿Incluir capturas anteriores?';
	@override String gapDialogBody({required Object count}) => 'Antes se capturaron ${count} QSOs más, previos a una interrupción en los datos. ¿Incluirlos también?';
	@override String get gapDialogRecentOnly => 'Solo los recientes';
	@override String gapDialogIncludeAll({required Object count}) => 'Incluir los ${count}';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$es extends Translations$map$outlineIssue$en {
	_Translations$map$outlineIssue$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get link => '¿Problemas?';
	@override String get title => 'Informar un problema con un contorno';
	@override String get reference => 'Qué contorno';
	@override String get severity => '¿Qué tan grave es?';
	@override String get minor => 'Detalle menor';
	@override String get major => 'Algo serio';
	@override String get explanation => '¿Qué está mal?';
	@override String get explanationHint => 'En qué falla el contorno, y dónde';
	@override String get send => 'Enviar';
	@override String get sending => 'Enviando tu informe, gracias';
	@override String get copy => 'Copiar informe';
	@override String get notSent => 'No se pudo enviar el informe';
	@override String get copied => 'Informe copiado';
	@override String get notCopied => 'No se pudo copiar el informe';
}

// Path: map.postcard
class _Translations$map$postcard$es extends Translations$map$postcard$en {
	_Translations$map$postcard$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get button => 'Postal de la Operación';
	@override String title({required Object title}) => 'Postal de ${title}';
	@override String get portrait => 'Vertical';
	@override String get landscape => 'Horizontal';
	@override String get square => 'Cuadrada';
	@override String get save => 'Guardar…';
	@override String get download => 'Descargar';
	@override String get share => 'Compartir';
	@override String get copy => 'Copiar';
	@override String get copied => 'Copiada al portapapeles';
	@override String saved({required Object path}) => 'Guardada en ${path}';
	@override String downloaded({required Object name}) => 'Se descargó ${name}';
	@override String savedMany({required Object count, required Object path}) => 'Se guardaron ${count} imágenes en ${path}';
	@override String savedFiles({required Object names}) => 'Guardado: ${names}';
	@override String savePartial({required Object error, required Object names}) => '${error}, aunque ya se habían guardado ${names}';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${error}, aunque ya se había guardado la primera página',
		other: '${error}, aunque ya se habían guardado las primeras ${count} páginas',
	);
	@override String get saveToPhotos => 'Guardar en Fotos';
	@override String get saveToGallery => 'Guardar en la Galería';
	@override String get saveToFiles => 'Guardar en Archivos…';
	@override String get savedToPhotos => 'Guardada en Fotos';
	@override String savedManyToPhotos({required Object count}) => 'Se guardaron ${count} imágenes en Fotos';
	@override String get savedToGallery => 'Guardada en la galería';
	@override String savedManyToGallery({required Object count}) => 'Se guardaron ${count} imágenes en la galería';
	@override String get photosDenied => 'El acceso a Fotos está desactivado para esta aplicación: permite Agregar solo fotos en Configuración';
	@override String get photosRestricted => 'Agregar a Fotos está restringido en este dispositivo, por Tiempo en pantalla o por un perfil del dispositivo';
	@override String downloadedMany({required Object count}) => 'Descargando ${count} imágenes: permítelas si el navegador pregunta';
	@override String get mapLeftOut => 'El mapa no cargó, así que se omitió';
	@override String withMapLeftOut({required Object outcome}) => '${outcome}: el mapa no cargó, así que se omitió';
	@override String continued({required Object title}) => '${title} (continuación)';
	@override String get previousPage => 'Página anterior';
	@override String get nextPage => 'Página siguiente';
	@override String pageOf({required Object page, required Object count}) => 'Página ${page} de ${count}';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} Q',
		other: '${count} Qs',
	);
	@override String get options => 'Opciones de la Postal';
	@override String get bandLegend => 'Mostrar leyenda de bandas';
	@override String get grayline => 'Mostrar línea gris';
	@override String get sectionsAndOrder => 'Secciones del Resumen y Orden';
	@override String get sectionDays => 'Cada día';
	@override String get reset => 'Restablecer';
	@override String failed({required Object error}) => 'No se pudo crear la postal: ${error}';
	@override String get mapNotReady => 'El mapa no terminó de cargar. Revisa la conexión e inténtalo de nuevo.';
	@override String saveFailed({required Object error}) => 'No se pudo guardar la postal: ${error}';
	@override String get copyFailed => 'El portapapeles no aceptó la imagen. Inténtalo de nuevo.';
	@override String get shareFailed => 'No se pudo compartir la postal. Inténtalo de nuevo.';
	@override String get fileName => 'postal';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$es extends Translations$activitiesView$gpsOrReference$en {
	_Translations$activitiesView$gpsOrReference$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¿Qué ubicación debemos usar?';
	@override String body({required Object distance, required Object ref}) => 'Tu ubicación GPS está a ${distance} de ${ref}';
	@override String refBody({required Object ref, required Object distance, required Object other}) => '${ref} está a ${distance} de ${other}';
	@override String get gps => 'Ubicación GPS';
	@override String get currentGps => 'Ubicación GPS actual';
	@override String get liveGps => 'Ubicación GPS en tiempo real';
	@override String liveGpsNow({required Object grid}) => '${grid} ahora, se actualiza cada 5 minutos';
	@override String get liveGpsFailed => 'No se pudo cambiar la ubicación GPS en tiempo real';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$es extends Translations$loggingControls$info$en {
	_Translations$loggingControls$info$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'No hay ningún QSO… ¡Vamos al aire!';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSOs';
	@override String qsosInTime({required Object count, required Object time}) => '${count} en ${time}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/h';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} en pausa, ${active} en actividad)';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/día';
	@override String sinceLast({required Object time}) => '${time} desde el último';
	@override String ratePer10({required Object rate}) => '${rate} Q/h en los últimos 10';
	@override String ratePer100({required Object rate}) => '${rate} Q/h en los últimos 100';
	@override String distanceTo({required Object distance}) => '${distance} a';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) a';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) a';
	@override String distanceAway({required Object distance}) => 'a ${distance}';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => 'a ${distance} (${bearing}°)';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => 'a ${distance} (${bearing}° / ${reverse}°)';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer}: ${notice}';
	@override String get noticeDupe => '¡Duplicado!';
	@override String get noticeNewBand => 'Nueva Banda';
	@override String get noticeNewMode => 'Nuevo Modo';
	@override String get noticeNewDXCC => 'Nuevo DXCC';
	@override String get noticeNewState => 'Nuevo Estado';
	@override String get noticeNewProvince => 'Nueva Provincia';
	@override String get noticeNewDay => 'Nuevo Día';
	@override String get noticeNewRef => 'Nueva Ref';
	@override String get noticeNewMult => 'Nuevo Mult';
	@override String get noticeNewZone => 'Nueva Zona';
	@override String get noticeInvalidMode => 'Modo Incorrecto';
	@override String get noticeInvalidBand => 'Banda Incorrecta';
	@override String get noticeInvalidCategory => 'No Trabajable';
	@override String get noticeOverTime => 'Fuera de Tiempo';
	@override String get noticeWorkedBefore => 'Ya Trabajado';
	@override String get noticeNewPark => 'Nuevo Parque';
	@override String get noticeNewSection => 'Nueva Sección';
	@override String get noticeBonusStation => '¡Estación Bonus!';
	@override String get noticeMissingExchange => 'Sin Intercambio';
	@override String get noticeInvalidExchange => 'Intercambio Inválido';
	@override String get noticeUnknownEvent => 'Evento Desconocido';
	@override String get noticeIncompleteCall => 'Indicativo Incompleto: No Puntúa';
	@override String get noticeOurGrid => 'Establece Nuestra Cuadrícula';
	@override String get noticeRareCounty => '¡Condado Raro!';
	@override String get noticeOurLocation => 'Establece Nuestro Condado';
	@override String get noticeShortGrid => 'Cuadrícula Demasiado Corta';
}

// Path: qsoList.find
class _Translations$qsoList$find$es extends Translations$qsoList$find$en {
	_Translations$qsoList$find$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'Buscar en el Log (${shortcut})';
	@override String get menuItemNoShortcut => 'Buscar en el Log';
	@override String get hint => 'Número de QSO o indicativo';
	@override String get noMatches => 'Sin coincidencias';
	@override String get noOperationQsos => 'No hay QSOs en esta operación';
	@override String get noPeriodQsos => 'No hay QSOs en este período';
	@override String get outsideQsosOne => '1 QSO fuera de esta operación';
	@override String outsideQsosOther({required Object count}) => '${count} QSOs fuera de esta operación';
	@override String get pastQsosOne => '1 QSO anterior';
	@override String pastQsosOther({required Object count}) => '${count} QSOs anteriores';
}

// Path: callInfo.history
class _Translations$callInfo$history$es extends Translations$callInfo$history$en {
	_Translations$callInfo$history$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '${n} en 7 días';
	@override String today({required Object n}) => '${n} hoy';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} QSO',
		other: '${n} QSOs',
	);
}

// Path: settings.theme
class _Translations$settings$theme$es extends Translations$settings$theme$en {
	_Translations$settings$theme$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modo de Tema';
	@override String get system => 'Seguir la configuración del sistema';
	@override String get light => 'Claro';
	@override String get dark => 'Oscuro';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$es extends Translations$settings$themeDescription$en {
	_Translations$settings$themeDescription$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get system => 'Siguiendo la configuración del sistema';
	@override String get light => 'Siempre en Modo Claro';
	@override String get dark => 'Siempre en Modo Oscuro';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$es extends Translations$settings$fontScaleOpts$en {
	_Translations$settings$fontScaleOpts$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => 'Más pequeño--';
	@override String get smallestMinus => 'Más pequeño-';
	@override String get smallest => 'Más pequeño';
	@override String get smaller => 'Pequeño';
	@override String get normal => 'Normal';
	@override String get larger => 'Grande';
	@override String get largest => 'Más grande';
	@override String get largestPlus => 'Más grande+';
	@override String get largestPlusPlus => 'Más grande++';
}

// Path: settings.keepDeviceAwake
class _Translations$settings$keepDeviceAwake$es extends Translations$settings$keepDeviceAwake$en {
	_Translations$settings$keepDeviceAwake$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mantener Dispositivo Encendido';
	@override String get descriptionOn => 'Manteniendo el dispositivo encendido mientras estás en la vista de logging o hay una sincronización en curso';
	@override String get descriptionOff => 'Dejando que se suspenda como siempre';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$es extends Translations$settings$layoutDensityOpts$en {
	_Translations$settings$layoutDensityOpts$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Automática';
	@override String get densest => 'Muy compacta';
	@override String get dense => 'Compacta';
	@override String get normal => 'Normal';
	@override String get sparse => 'Amplia';
	@override String get sparsest => 'Muy amplia';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$es extends Translations$settings$distanceUnitsOpts$en {
	_Translations$settings$distanceUnitsOpts$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'Kilómetros';
	@override String get miles => 'Millas';
}

// Path: settings.logging
class _Translations$settings$logging$es extends Translations$settings$logging$en {
	_Translations$settings$logging$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logging';
	@override late final _Translations$settings$logging$leftieMode$es leftieMode = _Translations$settings$logging$leftieMode$es._(_root);
	@override late final _Translations$settings$logging$countryFlags$es countryFlags = _Translations$settings$logging$countryFlags$es._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$es countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$es._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$es suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$es._(_root);
	@override late final _Translations$settings$logging$showBearing$es showBearing = _Translations$settings$logging$showBearing$es._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$es showReverseBearing = _Translations$settings$logging$showReverseBearing$es._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$es swapLoggingFields = _Translations$settings$logging$swapLoggingFields$es._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$es swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$es._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$es trackOpStyle = _Translations$settings$logging$trackOpStyle$es._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$es trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$es._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$es alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$es._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$es autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$es._(_root);
	@override late final _Translations$settings$logging$defaultReport$es defaultReport = _Translations$settings$logging$defaultReport$es._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$es defaultReportCW = _Translations$settings$logging$defaultReportCW$es._(_root);
	@override String invalidReport({required Object example}) => 'No es un reporte completo: ingrésalo en cifras, como ${example}';
	@override late final _Translations$settings$logging$defaultReportFT8$es defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$es._(_root);
	@override late final _Translations$settings$logging$numbersRow$es numbersRow = _Translations$settings$logging$numbersRow$es._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$es numbersRowExtra = _Translations$settings$logging$numbersRowExtra$es._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$es numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$es._(_root);
	@override String get bands => 'Bandas Preferidas';
	@override String get modes => 'Modos Preferidos';
}

// Path: settings.catServer
class _Translations$settings$catServer$es extends Translations$settings$catServer$en {
	_Translations$settings$catServer$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Servidor CAT';
	@override String get description => 'Permitir que otras aplicaciones (WSJT-X, programas de registro, etc.) controlen la radio a través de Ham2K Power Logger.';
	@override String get protocol => 'Protocolo';
	@override late final _Translations$settings$catServer$protocolOpts$es protocolOpts = _Translations$settings$catServer$protocolOpts$es._(_root);
	@override String get port => 'Puerto';
	@override String get openAccess => 'Acceso abierto';
	@override String get openAccessOn => 'Cualquier computadora de la red local puede conectarse.';
	@override String get openAccessOff => 'Solo las aplicaciones de esta computadora pueden conectarse.';
	@override String get allowTransmit => 'Permitir que las aplicaciones transmitan';
	@override String allowTransmitOn({required Object minutes}) => 'Las aplicaciones pueden activar el PTT de la radio, hasta ${minutes} minutos seguidos.';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'Las aplicaciones de cualquier computadora de la red local pueden activar el PTT de la radio, hasta ${minutes} minutos seguidos.';
	@override String get allowTransmitOff => 'Las aplicaciones no pueden activar el PTT de la radio. Usa VOX o su propia configuración de PTT.';
	@override String get allowTransmitUnsupported => 'El PTT de la radio del VFO Principal no se puede activar desde Ham2K Power Logger, así que las aplicaciones no pueden transmitir a través de ella.';
	@override String get off => 'Desactivado.';
	@override String starting({required Object protocol}) => '${protocol}, iniciando…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol} en el puerto ${port}. Clientes conectados: ${clients}.';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol} en el puerto ${port}, pero no hay ninguna radio del VFO Principal conectada.';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol} no puede escuchar en el puerto ${port}: ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol} no puede escuchar en el puerto ${port}: otro programa lo está usando, a menudo el propio ${protocol}. Cierra ese programa o elige otro puerto.';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol} no puede escuchar en el puerto ${port}: esta computadora no lo permite. Elige un puerto superior a 1024.';
	@override String stopped({required Object protocol, required Object port}) => '${protocol} dejó de escuchar en el puerto ${port}. Intentando de nuevo…';
}

// Path: settings.cluster
class _Translations$settings$cluster$es extends Translations$settings$cluster$en {
	_Translations$settings$cluster$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Clúster DX';
	@override String get description => 'El servidor en el que las extensiones publican y leen spots, con la sesión iniciada como el operador.';
	@override String get connect => 'Conectar al clúster';
	@override String get connectOn => 'Las extensiones se conectan al clúster cuando lo necesitan';
	@override String get connectOff => 'Nada se conecta al clúster';
	@override String get nodeFilters => 'Establecer filtros en el clúster';
	@override String get nodeFiltersOn => 'Las extensiones limitan lo que te envía el clúster, también para tus otros programas de clúster';
	@override String get nodeFiltersOff => 'El clúster envía todo lo que dejan pasar sus filtros para tu indicativo';
	@override String get console => 'Mostrar Consola';
	@override String get consoleDescription => 'Lo que envía el clúster, y un lugar para escribir comandos';
	@override String get consoleTitle => 'Consola del Clúster';
	@override String get consoleConnect => 'Conectar';
	@override String get consoleDisconnect => 'Desconectar';
	@override String get consoleCommand => 'Comando';
	@override String get consoleEmpty => 'Nada todavía. Conéctate, o espera a que una extensión use el clúster.';
	@override String consoleRetry({required Object command}) => 'Enviando de nuevo: ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => 'No enviado: ${command} (${reason})';
	@override String get server => 'Servidor del Clúster';
	@override String get selectServer => 'Seleccionar Servidor';
	@override String get serverOther => 'Otro';
	@override String serverOtherIncomplete({required Object node}) => 'Aún no se ingresó ningún servidor, así que los spots van a ${node}';
	@override String get customHost => 'Servidor';
	@override String get customPort => 'Puerto';
	@override String get password => 'Contraseña';
	@override String get passwordDescription => 'Solo si es necesaria';
	@override String passwordStored({required Object node}) => 'Contraseña guardada para ${node}';
	@override String get scrollback => 'Líneas conservadas';
	@override String scrollbackOpt({required Object count}) => '${count} líneas';
	@override String get connection => 'Conexión';
	@override String get statusIdle => 'No conectado. Se conecta cuando una extensión lo necesita. Toca para probar.';
	@override String statusConnecting({required Object node}) => 'Conectando a ${node}…';
	@override String statusConnected({required Object node, required Object call}) => 'Conectado a ${node} como ${call}.';
	@override String statusFailed({required Object node, required Object reason}) => 'No se pudo conectar a ${node}: ${reason}';
	@override String get statusUnsupported => 'No disponible en la versión web.';
	@override String get statusOff => 'Desactivado. Activa Conectar al clúster para usarlo.';
	@override late final _Translations$settings$cluster$errors$es errors = _Translations$settings$cluster$errors$es._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$es extends Translations$settings$spotting$en {
	_Translations$settings$spotting$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotting';
	@override String get respotInterval => 'Auto re-spot cada';
	@override String minutes({required Object minutes}) => '${minutes} min';
	@override String get autoRespotByDefault => 'Auto re-spot por defecto';
	@override String get autoRespotByDefaultOn => 'Habilitar el auto re-spot después de publicar cualquier spot';
	@override String get autoRespotByDefaultOff => 'Requerir una acción del usuario para habilitar el auto re-spot';
	@override String get pulseBeforeRespot => 'Parpadeo antes de cada auto re-spot';
	@override String pulseBeforeRespotOn({required Object seconds}) => 'El chip de Spotting parpadea en azul durante los ${seconds} segundos previos a cada re-spot';
	@override String get pulseBeforeRespotOff => 'Sin parpadeo antes de un auto re-spot';
	@override String get localSpots => 'Habilitar spots locales';
	@override String get localSpotsDescription => 'Guardar en la lista de spots los indicativos que escuchas';
	@override String get destinations => 'Destinos';
	@override String get destinationAll => 'Todos los spots';
	@override String get destinationQrvQrt => 'Solo QRV y QRT';
	@override String get destinationExceptAuto => 'Todos excepto los auto re-spots';
	@override String get destinationNone => 'No enviar spots';
}

// Path: settings.radio
class _Translations$settings$radio$es extends Translations$settings$radio$en {
	_Translations$settings$radio$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Control CAT';
	@override String get loggingAndCat => 'Logging y CAT';
	@override String get tuningSection => 'Sintonía';
	@override String get keyerSection => 'Keyer';
	@override String get servicesSection => 'Servicios';
	@override String get stationConfigurationSection => 'Configuración de Estación';
	@override String get moreSettings => 'Más ajustes de configuración de la estación';
	@override late final _Translations$settings$radio$units$es units = _Translations$settings$radio$units$es._(_root);
	@override late final _Translations$settings$radio$pttKey$es pttKey = _Translations$settings$radio$pttKey$es._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$es smartVfoSnap = _Translations$settings$radio$smartVfoSnap$es._(_root);
	@override late final _Translations$settings$radio$snapDebounce$es snapDebounce = _Translations$settings$radio$snapDebounce$es._(_root);
	@override late final _Translations$settings$radio$snapLongMove$es snapLongMove = _Translations$settings$radio$snapLongMove$es._(_root);
	@override late final _Translations$settings$radio$snapMinMove$es snapMinMove = _Translations$settings$radio$snapMinMove$es._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$es snapMinSpeed = _Translations$settings$radio$snapMinSpeed$es._(_root);
	@override late final _Translations$settings$radio$enterSends$es enterSends = _Translations$settings$radio$enterSends$es._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$es keyerSpeed = _Translations$settings$radio$keyerSpeed$es._(_root);
	@override late final _Translations$settings$radio$cwMessages$es cwMessages = _Translations$settings$radio$cwMessages$es._(_root);
	@override late final _Translations$settings$radio$keyerControl$es keyerControl = _Translations$settings$radio$keyerControl$es._(_root);
	@override late final _Translations$settings$radio$voiceMessages$es voiceMessages = _Translations$settings$radio$voiceMessages$es._(_root);
	@override late final _Translations$settings$radio$voiceWords$es voiceWords = _Translations$settings$radio$voiceWords$es._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$es avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$es._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$es zeroBeatRange = _Translations$settings$radio$zeroBeatRange$es._(_root);
}

// Path: settings.help
class _Translations$settings$help$es extends Translations$settings$help$en {
	_Translations$settings$help$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ayuda y Recursos';
	@override String get description => 'Comunidad y soporte';
	@override String get forums => 'Foros de Ham2K';
	@override String get forumsDescription => 'Encuentra ayuda, da feedback, discute ideas…';
	@override String get chat => 'Chat de Ham2K';
	@override String get chatDescription => 'El servidor de Discord para nuestra comunidad en línea';
	@override String get youtube => 'Ham2K YouTube';
	@override String get youtubeDescription => 'Videos y streams en vivo';
	@override String get instagram => 'Ham2K Instagram';
	@override String get instagramDescription => 'Porque nunca tienes demasiadas fotos…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => 'Síguenos para noticias y actualizaciones';
	@override String get contact => 'Contáctanos';
	@override String get contactDescription => 'help@ham2k.com, ¡pero intenta los Foros o el Chat primero!';
}

// Path: settings.exports
class _Translations$settings$exports$es extends Translations$settings$exports$en {
	_Translations$settings$exports$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exportaciones e Importaciones';
	@override String get fileOptions => 'Opciones de Exportación de Archivos';
	@override String get services => 'Servicios';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}: ${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$es extends Translations$settings$assistants$en {
	_Translations$settings$assistants$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Asistentes';
	@override String get on => 'Observando mientras hay una operación abierta';
	@override String get off => 'Desactivado';
	@override String get connectedApps => 'Aplicaciones Conectadas';
	@override String get connectedAppsHint => 'Las aplicaciones de agentes en esta computadora, como Claude o Gemini, pueden conectarse a Ham2K Power Logger mediante el comando halo-mcp, con tu aprobación.';
	@override String get setupCommand => 'El comando halo-mcp';
	@override String get setupClaudeCode => 'Agregar a Claude Code';
	@override String get setupOtherApps => 'Agregar a otra aplicación de agentes';
	@override String get setupOtherAppsDescription => 'Copia la entrada mcpServers que leen Claude Desktop, Cursor, Gemini CLI y otros';
	@override String get setupCopied => 'Copiado al portapapeles';
	@override String get setupNoCommand => 'Este build de Ham2K Power Logger no incluye el comando halo-mcp.';
	@override String get setupMoveApp => 'Ham2K Power Logger se está ejecutando desde una ubicación temporal. Muévelo a tu carpeta Aplicaciones y ábrelo desde allí para configurar una aplicación de agentes.';
	@override String connectedAppsPortInUse({required Object port}) => 'Otro programa ocupa el puerto ${port}, o el sistema lo reserva, así que las aplicaciones de agentes no pueden conectarse.';
	@override String connectedAppsCannotListen({required Object port}) => 'Ham2K Power Logger no pudo escuchar en el puerto ${port}, así que las aplicaciones de agentes no pueden conectarse. Sigue intentándolo.';
	@override String get appWatch => 'Solo observar';
	@override String get appChange => 'Observar y hacer cambios';
	@override String get appRemove => 'Eliminar';
	@override String appConnected({required Object access}) => '${access} · conectada ahora';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}, iniciada por ${launcher}';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$es extends Translations$settings$agentLink$en {
	_Translations$settings$agentLink$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => '¿Permitir a ${name}?';
	@override String body({required Object name}) => '${name} solicita usar Ham2K Power Logger.';
	@override String bodyLauncher({required Object name, required Object launcher}) => '${name}, iniciada por ${launcher}, solicita usar Ham2K Power Logger.';
	@override String get watch => 'Observar';
	@override String get watchDetail => 'Leer tus operaciones y sus QSOs, los spots, la radio y tu equipo, observar lo que haces mientras registras y mostrar mensajes.';
	@override String get change => 'Hacer cambios';
	@override String get changeDetail => 'Completar el QSO, marcar spots, controlar la radio y el equipo, y cambiar la configuración y los diseños.';
	@override String stoppedWaiting({required Object name}) => '${name} dejó de esperar. Si lo permites, entrará la próxima vez que se conecte.';
	@override String get warning => 'Permite solo una aplicación que hayas iniciado tú mismo. El nombre es el que la propia aplicación declara, y puedes cambiar o eliminar lo que puede hacer en Configuración, en Aplicaciones Conectadas.';
	@override String get deny => 'No Permitir';
	@override String get allow => 'Permitir';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$es extends Translations$settings$extensionSections$en {
	_Translations$settings$extensionSections$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get activities => 'Actividades';
	@override String get hunting => 'Caza';
	@override String get contests => 'Concursos';
	@override String get lookups => 'Búsquedas';
	@override String get dashboard => 'Tablero';
}

// Path: settings.map
class _Translations$settings$map$es extends Translations$settings$map$en {
	_Translations$settings$map$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapas';
	@override late final _Translations$settings$map$style$es style = _Translations$settings$map$style$es._(_root);
	@override late final _Translations$settings$map$showCallsigns$es showCallsigns = _Translations$settings$map$showCallsigns$es._(_root);
	@override late final _Translations$settings$map$showGrayline$es showGrayline = _Translations$settings$map$showGrayline$es._(_root);
	@override late final _Translations$settings$map$movement$es movement = _Translations$settings$map$movement$es._(_root);
	@override late final _Translations$settings$map$framing$es framing = _Translations$settings$map$framing$es._(_root);
	@override late final _Translations$settings$map$styleOpts$es styleOpts = _Translations$settings$map$styleOpts$es._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$es extends Translations$settings$integrations$en {
	_Translations$settings$integrations$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Integraciones';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$es extends Translations$settings$linkSenders$en {
	_Translations$settings$linkSenders$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enlaces de Otras Aplicaciones';
	@override String get unknownSender => 'Cualquier otra aplicación';
	@override String get allowed => 'Permitido';
	@override String get denied => 'Denegado';
	@override String get remove => 'Eliminar';
}

// Path: settings.privacy
class _Translations$settings$privacy$es extends Translations$settings$privacy$en {
	_Translations$settings$privacy$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Privacidad';
	@override late final _Translations$settings$privacy$shareAppData$es shareAppData = _Translations$settings$privacy$shareAppData$es._(_root);
	@override late final _Translations$settings$privacy$shareOpData$es shareOpData = _Translations$settings$privacy$shareOpData$es._(_root);
	@override String get privacyPolicy => 'Política de Privacidad';
	@override String get termsOfService => 'Términos de Servicio';
}

// Path: settings.sync
class _Translations$settings$sync$es extends Translations$settings$sync$en {
	_Translations$settings$sync$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sincronización en la Nube';
	@override String get moreSettings => 'Más ajustes de sincronización';
	@override String get enable => 'Habilitar Sincronización';
	@override String get deviceKey => 'Clave del Dispositivo';
}

// Path: settings.peers
class _Translations$settings$peers$es extends Translations$settings$peers$en {
	_Translations$settings$peers$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Otros Dispositivos';
	@override String get enable => 'Conectar con otros dispositivos';
	@override String get enableDescription => 'Permitir compartir operaciones, logging, CAT y GPS con otros dispositivos a través de la red local';
	@override String get bleEnable => 'Conectar por Bluetooth';
	@override String get bleDescription => 'Usar Bluetooth LE para conectar aunque no haya red local';
	@override String get thisDevice => 'Este Dispositivo';
	@override String get deviceName => 'Nombre';
	@override String get deviceNameHint => 'Cómo ven este dispositivo los demás dispositivos';
	@override String get pairedDevices => 'Dispositivos Vinculados';
	@override String get noPairedDevices => 'Aún no hay dispositivos vinculados. Activa esto en otro dispositivo de esta red para vincularlos.';
	@override String deviceListProblem({required Object error}) => 'No se pueden leer tus dispositivos vinculados: ${error}';
	@override String get nearby => 'Cercano';
	@override String get connected => 'Conectado';
	@override String get viaBluetooth => 'vía Bluetooth';
	@override String get connecting => 'Conectando…';
	@override String get syncing => 'Sincronizando…';
	@override String get waitingForThem => 'Esperando al otro dispositivo';
	@override String get notConnected => 'No conectado';
	@override String get wantsToPair => 'quiere compartir esta operación';
	@override String get allow => 'Permitir';
	@override String get link => 'Vincular';
	@override String get reject => 'Rechazar';
	@override String get forget => 'Olvidar';
	@override String forgetTitle({required Object name}) => '¿Olvidar ${name}?';
	@override String get forgetBody => 'Dejará de sincronizarse con este dispositivo. Puedes permitirlo de nuevo más tarde, y los contactos ya registrados se conservan.';
	@override String pairTitle({required Object name}) => 'Vincular con ${name}';
	@override String get pairBody => 'Este dispositivo está en tu red local y quiere conectarse.';
	@override String get pairBodyBle => 'Este dispositivo está cerca y quiere conectarse por Bluetooth LE.';
	@override String get pairIdLabel => 'ID del Dispositivo';
	@override String get pairWarning => 'Vincula solo dispositivos que reconozcas. Cualquier dispositivo de esta red puede enviar una solicitud.';
	@override String get pairWarningBle => 'Vincula solo dispositivos que reconozcas. Cualquier dispositivo cercano puede enviar una solicitud.';
	@override String problem({required Object error}) => 'No se puede acceder a la red local: ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth: ${error}';
	@override String statusConnected({required Object device}) => 'Conectado a ${device}';
	@override String statusLost({required Object device}) => 'Se perdió la conexión con ${device}';
	@override String statusLeft({required Object device}) => '${device} salió';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '1 contacto de ${device} no se pudo guardar aquí. Se omitió para que el resto del log pudiera sincronizarse.',
		other: '${formatted} contactos de ${device} no se pudieron guardar aquí. Se omitieron para que el resto del log pudiera sincronizarse.',
	);
	@override String statusPerma({required Object connected, required Object linked}) => 'Otros Dispositivos: ${connected} de ${linked} conectados';
	@override String get screenEnable => 'Compartir pantallas y ventanas';
	@override String get screenDescription => 'Permitir que otros dispositivos muestren pantallas o ventanas de esta computadora';
	@override String get screenSources => 'Pantallas y Ventanas';
	@override String get screenRefresh => 'Actualizar la lista';
	@override String get screenUnsupportedPlatform => 'Este dispositivo no puede compartir su pantalla. macOS sí puede; cualquier dispositivo puede mostrar una pantalla compartida por otro.';
	@override String get screenUnsupportedVersion => 'Compartir una pantalla requiere macOS 12.3 o posterior. Este dispositivo aún puede mostrar una pantalla compartida por otro.';
	@override String get screenNeedsPermission => 'macOS necesita tu permiso para grabar la pantalla antes de que esta aplicación pueda compartir una.';
	@override String get screenGrantPermission => 'Pedir permiso';
	@override String get screenRelaunchAfterGranting => 'Permítelo en Configuración del Sistema, en Privacidad y seguridad → Grabación de pantalla, y luego cierra y vuelve a abrir esta aplicación: macOS solo informa a una aplicación del cambio en su siguiente inicio.';
	@override String screenProblem({required Object error}) => 'Compartir pantalla: ${error}';
	@override String get screenChooseTitle => 'Elegir Qué Compartir';
	@override String get screenChooseButton => 'Elegir qué compartir…';
	@override String get screenTabScreens => 'Pantallas';
	@override String get screenTabApps => 'Aplicaciones';
	@override String get screenTabWindows => 'Ventanas';
	@override String get screenTabEmpty => 'No se encontró nada de este tipo.';
	@override String get screenSharedSummaryNone => 'Aún no has elegido nada.';
	@override String get screenThisDevice => 'Este dispositivo';
	@override String screenSharedTo({required Object devices}) => 'Se muestra en ${devices}';
	@override String get screenSharedToNobody => 'No se está mostrando';
	@override String screenStopSharing({required Object name}) => 'Dejar de compartir ${name}';
}

// Path: settings.supporter
class _Translations$settings$supporter$es extends Translations$settings$supporter$en {
	_Translations$settings$supporter$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} apoya a Ham2K';
	@override String couldBeSupporter({required Object call}) => '${call} podría apoyar a Ham2K';
	@override String get contribute => 'Contribuir';
	@override String badge({required Object year}) => 'Insignia de apoyo ${year}';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$es extends Translations$settings$syncPanel$en {
	_Translations$settings$syncPanel$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'Suscripción';
	@override String get subscribe => 'Suscribirse';
	@override String get subscribeDescription => 'El plan gratuito sincroniza tus últimos 7 días entre dos dispositivos a velocidad reducida. Una suscripción sincroniza todas tus operaciones entre todos tus dispositivos a velocidad máxima.';
	@override String get subscribed => 'Suscrito';
	@override String get subscribedDescription => '¡Gracias por suscribirte! Todo se sincroniza a velocidad máxima entre todos tus dispositivos. Toca para gestionar.';
	@override String get purchasePending => 'Termina la compra en tu navegador. Aparecerá aquí cuando se complete.';
	@override String subscriptionRefused({required Object error}) => 'El servidor de sincronización no aceptó la suscripción: ${error}';
	@override String get purchaseUnavailable => 'Las compras se asocian a tu cuenta de sincronización, y no se pudo acceder a ella. Inténtalo de nuevo cuando tengas conexión.';
	@override String get manageUnavailable => 'La página de gestión de tu suscripción no se puede abrir en este momento. Una suscripción comprada en un teléfono se gestiona en la tienda de aplicaciones de ese teléfono.';
	@override String get configuration => 'Configuración de Sincronización';
	@override String get enableTitle => 'Sincronizar con Ham2K Log Filer';
	@override String get enabledDescription => 'Respaldando y sincronizando tu log entre dispositivos';
	@override String get disabledDescription => 'Desactivado: el log se queda solo en este dispositivo';
	@override String get syncing => 'Sincronizando';
	@override String get account => 'Cuenta';
	@override String get refresh => 'Actualizar';
	@override String get switchAccounts => 'Cambiar de Cuenta';
	@override String get switchAccountsDescription => 'Vincular este dispositivo a otra cuenta con un código QR o por correo electrónico';
	@override String get connectionRequests => 'Solicitudes de Conexión';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Un dispositivo está esperando para unirse a esta cuenta',
		other: '${n} dispositivos están esperando para unirse a esta cuenta',
	);
	@override String get accountEmailTitle => 'Correo electrónico de la cuenta';
	@override String accountEmailSent({required Object email}) => 'Confirmación enviada a ${email}. Abre el enlace allí para completar el cambio.';
	@override String get resendConfirmation => 'Reenviar Correo de Confirmación';
	@override String resendConfirmationDescription({required Object email}) => 'Esperando confirmación de ${email}';
	@override String accountEmailResent({required Object email}) => 'Enviado de nuevo a ${email}.';
	@override String get deviceLinked => 'Ese dispositivo ya está vinculado a esta cuenta.';
	@override String get checking => 'Comprobando…';
	@override String get notLinked => 'Aún no vinculado';
	@override String linkedAccount({required Object account, required Object id}) => '${account} (#${id})';
	@override String get replaceDialogTitle => '¿Reemplazar datos locales?';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} operación',
		other: '${n} operaciones',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} QSO',
		other: '${n} QSOs',
	);
	@override String get counts => 'Datos Sincronizados';
	@override String countsLocal({required Object qsos, required Object operations}) => 'Este dispositivo: ${qsos} · ${operations}';
	@override String countsPending({required Object items}) => 'Pendiente de subir: ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'Servidor: ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'Este dispositivo: comprobando…';
	@override String get countsServerChecking => 'Servidor: comprobando…';
	@override String get countsServerUnavailable => 'Servidor: no disponible';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'Esto respalda y borra ${operations} y ${qsos} de este dispositivo, y luego descarga los datos de la cuenta en su lugar. El respaldo se conserva en la base de datos de este dispositivo.';
	@override String get replace => 'Reemplazar';
	@override String get pendingBannerTitle => 'Nueva cuenta de Ham2K Log Filer detectada';
	@override String get pendingBannerBody => 'Conserva las operaciones y QSOs existentes en este dispositivo y combínalos con la cuenta, o reemplázalos con los datos de la cuenta (en ambos casos queda un respaldo en este dispositivo).';
	@override String get combine => 'Combinar';
	@override String get authIssueTitle => 'La sincronización no puede conectarse';
	@override String get authIssueText => 'Ham2K Log Filer sigue rechazando este dispositivo. Revisa tu indicativo en la configuración de sincronización.';
	@override String stuckTitle({required Object time}) => 'Log sin respaldar desde ${time}';
	@override String get stuckText => 'La sincronización sigue fallando. Lo que registres se queda en este dispositivo hasta que logre completarse.';
	@override String get openSettings => 'Abrir configuración de sincronización';
}

// Path: settings.accounts
class _Translations$settings$accounts$es extends Translations$settings$accounts$en {
	_Translations$settings$accounts$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cuentas, Servicios y Fuentes de Datos';
	@override String get none => 'No hay extensiones activas con cuentas';
	@override String get notConfigured => 'Sin configurar';
	@override String get connected => 'Conectado';
	@override String get cancelLogin => 'Cancelar el inicio de sesión';
	@override String get openInBrowser => 'Abrir en el Navegador';
	@override String loggedInAs({required Object identity}) => 'Sesión iniciada como ${identity}';
	@override String get pressSaveToKeep => 'Pulsa Guardar para mantener esta cuenta conectada.';
	@override String connectedTo({required Object label}) => 'Conectado a ${label}';
	@override String get connect => 'Conectar';
	@override String signsInAt({required Object host, required Object extension}) => 'Inicia sesión en ${host}, para ${extension}';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'Este inicio de sesión está registrado a nombre de ${owner}, así que ${extension} no puede usarlo';
	@override String oauthAnsweredByAnother({required Object extension}) => 'Otro servicio respondió al inicio de sesión de ${extension}, así que se detuvo';
	@override String get disconnect => 'Desconectar';
	@override String get connectedAs => 'Conectado como';
	@override String get test => 'Probar';
	@override String get chooseFile => 'Elegir Archivo…';
	@override String get removeFile => 'Eliminar';
	@override String get noFileChosen => 'Sin archivo elegido';
	@override String get fileChosen => 'Archivo elegido';
	@override String fileTooLarge({required Object name, required Object size}) => '${name} es demasiado grande: esta cuenta admite un archivo de hasta ${size} KB';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name} es demasiado grande: esta cuenta admite un archivo de hasta ${size} bytes';
	@override String fileUnreadable({required Object error}) => 'No se pudo leer ese archivo: ${error}';
	@override String fileEmpty({required Object name}) => '${name} está vacío';
	@override String get certificatePassword => 'Contraseña de este archivo de certificado';
	@override String certificateWrongPassword({required Object name}) => 'La contraseña no abre ${name}';
	@override String certificateNoKey({required Object name}) => '${name} no contiene una clave privada, así que no puede firmar. Guarda el certificado de nuevo, con su clave';
	@override String certificateNotPkcs12({required Object name}) => '${name} no es un archivo de certificado (.p12)';
	@override String certificateUnsupported({required Object name}) => '${name} contiene un certificado con el que esta aplicación no puede firmar';
	@override String certificateNotOnDevice({required Object name}) => 'Este dispositivo no tiene la clave de ${name}. Elige el archivo de nuevo para firmar desde aquí';
	@override String saveFailed({required Object error}) => 'Error al guardar: ${error}';
	@override String loginFailed({required Object error}) => 'Error al iniciar sesión: ${error}';
	@override String get lookupFailed => 'Las cuentas no están disponibles ahora mismo: inténtalo de nuevo en un momento';
	@override String get browserLoginTitle => 'Termina de iniciar sesión con tu navegador';
	@override String get relayLoginWaiting => 'Esperando a que termines de iniciar sesión: esto continuará automáticamente en cuanto lo hagas.';
	@override String get loginNoResponse => 'Este dispositivo aún no ha recibido respuesta del inicio de sesión. Si ya terminaste en tu navegador, cancela e intenta conectarte de nuevo.';
	@override String get relayLoginNotOpened => 'Ham2K Power Logger no pudo abrir tu navegador automáticamente. Usa el botón de abajo para abrir tú mismo la página de inicio de sesión.';
	@override String get relayLoginUnavailable => 'No se pudo conectar con el servidor de sincronización necesario para completar este inicio de sesión. Revisa tu conexión e inténtalo de nuevo.';
	@override String get loginIncompleteResponse => 'Ese intento de inicio de sesión no se completó correctamente. Por favor, intenta conectarte de nuevo.';
	@override String tokenExchangeFailed({required Object status}) => 'el servicio de inicio de sesión no aceptó canjear el código (HTTP ${status})';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'el servicio de inicio de sesión no aceptó canjear el código (HTTP ${status}: ${code})';
	@override String get tokenReplyUnreadable => 'el servicio de inicio de sesión respondió sin los tokens';
	@override String get noKeyringTitle => 'No se pueden guardar las credenciales de las cuentas';
	@override String get noKeyringText => 'Ham2K Power Logger no puede acceder a un servicio de llavero en esta computadora, así que no puede guardar ni leer las credenciales de las cuentas: conectar una cuenta fallará hasta que esto se resuelva. Instala e inicia **gnome-keyring**, **KWallet** o **KeePassXC**, o desbloquea el llavero que ya tienes, y luego reinicia. El logging, las exportaciones y los archivos de datos no se ven afectados; la sincronización del log permanece desactivada mientras tanto.';
	@override String get noKeyringInline => 'No se pueden guardar las credenciales: no se puede acceder al llavero de esta computadora. Instala e inicia gnome-keyring, KWallet o KeePassXC, o desbloquea el que ya tienes.';
	@override String get noSecureStorageInline => 'No se pueden guardar las credenciales: no se puede acceder al almacenamiento seguro de esta computadora.';
}

// Path: settings.station
class _Translations$settings$station$es extends Translations$settings$station$en {
	_Translations$settings$station$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configuración de Estación y Control CAT';
	@override String get none => 'No hay equipos configurados';
	@override String get add => 'Agregar';
	@override String get addTitle => 'Agregar equipo';
	@override String get searchHint => 'Buscar equipos';
	@override String get noMatches => 'Ningún equipo coincide';
	@override String get detectedEquipment => 'Equipos Detectados';
	@override String discoveryUnavailable({required Object error}) => 'No se puede escuchar en busca de radios: ${error}';
	@override String get edit => 'Editar equipo';
	@override String get name => 'Nombre';
	@override String get nameDescription => 'Cómo lo llamas: "Radio Izquierda". Opcional.';
	@override String get transport => 'Conexión';
	@override String get transportOther => 'Otra…';
	@override String get speExpertNotes => '- **Cierra primero el programa Term de SPE.** El puerto del amplificador admite un solo programa a la vez, y sus puertos USB y RS-232 no se pueden usar al mismo tiempo.\n- **Encender mantiene encendido el amplificador.** Pone en alto la línea DTR del puerto y la mantiene así, como hace el propio programa de SPE, y este amplificador lo recuerda, así que cada conexión vuelve a ponerla en alto. Mientras esté en alto, el interruptor de encendido del propio amplificador no puede apagarlo. Apagar la baja y apaga el amplificador. Salir de la aplicación o desconectar el cable también puede apagarlo.\n- **El amplificador elige su propia banda** a partir del CAT o de los datos de banda de la radio, igual que sin la aplicación. Bajar Banda y Subir Banda solo la cambian paso a paso, a mano.';
	@override String get serialTcpNotes => 'Un puente serie de red (ser2net, un servidor de dispositivos serie, socat) entrega el puerto serie del equipo a un socket TCP, y la aplicación habla con el equipo a través del puente como a través de un cable. Ingresa la dirección y el puerto del puente, no los del equipo.\n\n- **Solo modo raw.** Un puente en modo telnet o RFC 2217 agrega sus propios bytes al flujo, y el equipo los lee como basura. En ser2net, haz que el accepter de la conexión sea `tcp` a secas, sin `telnet`.\n- **El puente establece la velocidad**, y debe coincidir con la del propio equipo, igual que con un cable. Pon Velocidad, en Configuración Avanzada, al mismo valor, para que la aplicación ajuste su ritmo a esa línea. Una línea que el equipo necesite mantenida, como RTS en un Kenwood o DTR en un amplificador SPE, también le corresponde al puente mantenerla: la aplicación no puede moverla.\n- **Un cliente a la vez.** La mayoría de los puentes admiten una conexión por puerto y cortan de inmediato cualquier otra. La conexión falla entonces con el motivo que da el puente o, cuando no da ninguno, indica que algo más puede estar usando el puerto, como un programa de registro, WSJT-X o rigctld en la estación.\n- **La aplicación espera medio segundo después de conectar** antes de enviar nada, mientras el puente abre el puerto serie: un puente descarta lo que llega antes.';
	@override String get serialTcpBaudRateDescription => 'La velocidad a la que el puente opera el puerto serie de la radio: la velocidad CAT de la radio. La establece el ajuste del propio puente; esto le indica a la aplicación qué tan rápida es esa línea.';
	@override String get moreBand => 'Más';
	@override String get host => 'Dirección';
	@override String get hostDescription => 'El nombre de host o la dirección IP de la radio en tu red.';
	@override String get port => 'Puerto';
	@override String get hostRequired => 'Se requiere una dirección';
	@override String get portInvalid => 'El puerto debe estar entre 1 y 65535';
	@override String get listenPort => 'Escuchar en el Puerto';
	@override String get listenPortDescription => 'El puerto al que está configurada para enviar la aplicación que comparte el GPS.';
	@override String listeningOn({required Object port}) => 'Escuchando en el puerto ${port}';
	@override String get connect => 'Conectar';
	@override String get disconnect => 'Desconectar';
	@override String get stopConnecting => 'Dejar de conectar';
	@override String get remove => 'Eliminar';
	@override String removeTitle({required Object name}) => '¿Eliminar ${name}?';
	@override String get removeMessage => 'Esto solo lo elimina de la aplicación. La configuración del equipo queda como está.';
	@override String unknownType({required Object typeKey}) => 'Tipo de equipo no reconocido "${typeKey}"';
	@override String get report => 'Informar';
	@override String get reportTitle => 'Informar sobre esta radio';
	@override String get reportIntro => 'Cuéntanos qué radio es realmente y cómo te fue. Tu informe se convierte en una tarjeta que lee el equipo de Ham2K, y lo que escribas sobre cómo lograste hacerla funcionar puede terminar ayudando al próximo operador con la misma radio.';
	@override String get reportManufacturer => 'Fabricante';
	@override String get reportManufacturerDescription => 'Quién la fabrica: Icom, Yaesu, Kenwood, Elecraft…';
	@override String get reportManufacturerRequired => 'Se requiere un fabricante';
	@override String get reportModel => 'Modelo';
	@override String get reportModelDescription => 'El modelo, tal como lo llama la propia radio: "IC-7300", "FT-991A".';
	@override String get reportModelRequired => 'Se requiere un modelo';
	@override String get reportOutcome => '¿Cómo te fue?';
	@override String get reportOutcomeWorks => 'Funcionó bien';
	@override String get reportOutcomeIssues => 'Funcionó, con problemas';
	@override String get reportOutcomeFails => 'No funcionó en absoluto';
	@override String get reportOutcomeRequired => 'Por favor, cuéntanos cómo te fue';
	@override String get reportComments => 'Comentarios';
	@override String get reportCommentsPlaceholder => 'Qué funcionó, qué no, cualquier cosa que te haya sorprendido.';
	@override String get reportHints => 'Consejos de resolución de problemas';
	@override String get reportHintsPlaceholder => '¿Quieres sugerir algunos consejos de resolución de problemas para otros usuarios?';
	@override String get reportSend => 'Enviar informe';
	@override String get reportSending => 'Enviando tu informe…';
	@override String reportSent({required Object ref}) => 'Gracias, tu informe quedó registrado como ${ref}.';
	@override String get reportSentNoRef => 'Gracias, tu informe fue enviado.';
	@override String reportFailed({required Object error}) => 'El informe no se envió: ${error}';
	@override String get troubleshootingNotes => 'Notas de Resolución de Problemas';
	@override String get mainVfo => 'VFO Principal';
	@override String get serialPort => 'Puerto serie';
	@override String get serialPortDescription => 'El puerto donde aparece la interfaz CAT de la radio.';
	@override String get serialPortRequired => 'Elige un puerto serie';
	@override String serialPortOrdinal({required Object n, required Object total}) => 'puerto ${n} de ${total}';
	@override String get serialPortSuggested => 'sugerido';
	@override String get serialPortJustNow => 'Conectado recientemente';
	@override String get serialPortNoDriver => 'sin controlador';
	@override String get serialDeviceRequest => 'Agregar un dispositivo USB…';
	@override String get bleDevice => 'Dispositivo Bluetooth LE';
	@override String get bleDeviceDescription => 'El puente serie a través del cual se conecta tu radio, como un LiNK500MP en Modo 4 o un adaptador serie BLE.';
	@override String get bleScan => 'Buscar dispositivos Bluetooth LE…';
	@override String get bleScanNoneFound => 'No se encontraron dispositivos Bluetooth LE. Comprueba que el puente esté encendido, cerca y en su modo Bluetooth LE (Modo 4 en un LiNK500MP).';
	@override String bleScanFailed({required Object reason}) => 'No se pudo ejecutar la búsqueda de Bluetooth LE: ${reason}';
	@override String get bleOff => 'El Bluetooth está desactivado.';
	@override String get bleDenied => 'No se concedió el permiso de Bluetooth. Permítelo en la configuración del sistema e inténtalo de nuevo.';
	@override String get bleUnsupported => 'Este dispositivo no tiene Bluetooth LE.';
	@override String get bleStarting => 'El Bluetooth todavía se está iniciando. Inténtalo de nuevo en un momento.';
	@override String get bleConnectFailed => 'No se puede conectar con el dispositivo Bluetooth LE. Comprueba que esté encendido, cerca y que no esté conectado a otra aplicación.';
	@override String bleNoSerialService({required Object services}) => 'Este dispositivo Bluetooth LE no tiene ningún servicio serie que la aplicación reconozca. Por favor, informa de ello indicando sus servicios: ${services}';
	@override String get baudRate => 'Velocidad (baudios)';
	@override String get baudRateDescription => 'Debe coincidir con el menú CAT de la radio. Si no coinciden, la radio devuelve basura y ningún error.';
	@override String get serialRtsHigh => 'Mantener RTS en alto';
	@override String get serialRtsHighDescription => 'Solo para una radio que espera RTS antes de responder, como un Yaesu con CAT RTS activado. En un Digirig, un SignaLink y la mayoría de los cables caseros, RTS es el PTT, y mantenerlo en alto transmite.';
	@override String get serialDtrHigh => 'Mantener DTR en alto';
	@override String get serialDtrHighDescription => 'Solo para una interfaz CAT que se alimenta de DTR, como algunos cables RS-232 para el FT-817. En muchos cables, DTR manipula el CW o activa el PTT, y mantenerlo en alto transmite.';
	@override String get serialUsbDriver => 'Controlador del chip USB';
	@override String get serialUsbDriverDescription => 'Automático reconoce la mayoría de los adaptadores. Elige el chip solo para uno que la lista de puertos muestre sin controlador: su empaque o una lista de dispositivos USB indican cuál es.';
	@override String get serialUsbDriverAuto => 'Automático';
	@override String get civAddress => 'Dirección CI-V de la radio';
	@override String get civAddressDescription => 'Hexadecimal, como aparece en el menú CI-V de la radio. El IC-705 viene de fábrica con A4.';
	@override String get civAddressInvalid => 'Una dirección CI-V son dos dígitos hexadecimales, de 01 a FF';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'Slice ${letter} en esta aplicación';
	@override String flexSliceOnApp({required Object letter, required Object app}) => 'Slice ${letter} en ${app}';
	@override String flexSliceOnAppAt({required Object letter, required Object app, required Object station}) => 'Slice ${letter} en ${app}, en ${station}';
	@override String flexSliceAt({required Object letter, required Object station}) => 'Slice ${letter} en ${station}';
	@override String get flexNewSlice => 'Nuevo Slice';
	@override String get flexNewSliceRefused => 'La radio no abrió un nuevo slice';
	@override String get flexCloseSliceRefused => 'La radio no cerró el slice';
	@override String get flexStationRefused => 'La radio rechazó esta aplicación como estación';
	@override String flexSliceOtherStation({required Object station}) => 'No se activó el PTT: aún se intenta contactar con ${station}, que controla el slice';
	@override String audioProblemOutput({required Object name}) => 'No se puede escuchar aquí: la salida ${name} no está conectada';
	@override String get audioProblemOutputOpen => 'No se puede escuchar aquí: no se pudo abrir la salida de audio';
	@override String get audioProblemRoute => 'No se puede escuchar aquí: esta aplicación no pudo enrutar su audio';
	@override String audioProblemReceiveCard({required Object name}) => 'No se puede escuchar aquí: la tarjeta de sonido ${name} no está conectada';
	@override String get audioProblemReceiveCardOpen => 'No se puede escuchar aquí: no se pudo abrir su tarjeta de sonido';
	@override String get audioProblemDaxChannels => 'No se puede escuchar aquí: todos los canales DAX de la radio están ocupados';
	@override String get audioProblemStream => 'No se puede escuchar aquí: la radio rechazó su flujo de audio';
	@override String get audioProblemStreamUnanswered => 'No se puede escuchar aquí: la radio no respondió cuando se le pidió su audio';
	@override String audioProblemMicrophone({required Object name}) => 'No se puede hablar aquí: el micrófono ${name} no está conectado';
	@override String get audioProblemMicrophoneOpen => 'No se puede hablar aquí: no se pudo abrir el micrófono';
	@override String get audioProblemTalkStream => 'No se puede hablar aquí: la radio rechazó el flujo del micrófono';
	@override String audioProblemTalkCard({required Object name}) => 'No se puede hablar aquí: la tarjeta de sonido ${name} no está conectada';
	@override String get audioProblemTalkCardOpen => 'No se puede hablar aquí: no se pudo abrir su tarjeta de sonido';
	@override String get audioProblemTalkCardRefused => 'No se puede transmitir: la radio no aceptó el audio de la computadora';
	@override String get audioProblemTalkNotReady => 'Aún no se puede hablar aquí: la radio no ha tomado el flujo del micrófono';
	@override String get audioProblemIpv4 => 'El audio no puede pasar por esta computadora: conéctate a la radio por una dirección IPv4';
	@override String get audioProblemEngine => 'El audio no puede pasar por esta computadora: no se pudo iniciar el motor de audio de esta aplicación';
	@override String get flexStationNameComputer => 'Nombre en SmartSDR de esta computadora';
	@override String get flexStationNameDevice => 'Nombre en SmartSDR de este dispositivo';
	@override String get flexStationNameDescription => 'El nombre bajo el que SmartSDR y las demás estaciones de la radio muestran los slices de esta aplicación. Si se deja vacío, es el nombre de este sistema.';
	@override String get flexCloseSlice => 'Cerrar Slice';
	@override String get flexSliceInvalid => 'Elige uno de los slices de la radio, de la A a la H';
	@override String flexSliceMissing({required Object letter}) => 'El slice ${letter} no está en uso en esta radio: elige otro slice o créalo en SmartSDR';
	@override String get listenToAudio => 'Escuchar Audio';
	@override String get fullDuplex => 'Full Duplex';
	@override String get fullDuplexOn => 'Los demás slices de la radio siguen recibiendo mientras transmite';
	@override String get fullDuplexOff => 'Los demás slices de la radio se silencian mientras transmite';
	@override String get fullDuplexRefused => 'La radio no permitió cambiar Full Duplex';
	@override String get audioMixing => 'Mezcla de Audio';
	@override String get audioVolume => 'Volumen';
	@override String get audioOutput => 'Salida';
	@override String get audioOutputDefault => 'La salida por defecto del sistema';
	@override String audioDevicesUnlisted({required Object name}) => '${name} (no se pudieron listar los dispositivos)';
	@override String get audioOnThisComputer => 'En Esta Computadora';
	@override String get audioOnThisDevice => 'En Este Dispositivo';
	@override String get audioOnTheRadio => 'En la Radio';
	@override String audioThroughCard({required Object name}) => 'A través de ${name}';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}: ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'I';
	@override String get audioBalanceRightShort => 'D';
	@override String audioBalanceOf({required Object name}) => 'Balance de ${name}';
	@override String get audioBalanceCentered => 'Centrado';
	@override String audioBalanceLeft({required Object percent}) => '${percent}% a la izquierda';
	@override String audioBalanceRight({required Object percent}) => '${percent}% a la derecha';
	@override String audioMute({required Object name}) => 'Silenciar ${name}';
	@override String audioUnmute({required Object name}) => 'Activar el sonido de ${name}';
	@override String get audioMixAllMuted => 'En silencio';
	@override String audioMixMuted({required Object names}) => 'En silencio: ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name} (sin conectar)';
	@override String get receiveAudioDelay => 'Búfer máximo del audio de recepción';
	@override String get receiveAudioDelayDescription => 'Cuánto puede retrasarse el audio respecto a la radio para aguantar una red congestionada. Más corto es más inmediato, pero se corta más a menudo, sobre todo por Wi-Fi.';
	@override String get receiveAudioDelay40 => 'Corto, hasta 40 ms (red cableada)';
	@override String get receiveAudioDelay100 => 'Medio, hasta 100 ms';
	@override String get receiveAudioDelay250 => 'Largo, hasta 250 ms (Wi-Fi)';
	@override String get receiveAudioDelay500 => 'El más largo, hasta 500 ms';
	@override String get microphone => 'Micrófono';
	@override String get microphoneDefault => 'La entrada por defecto del sistema';
	@override String get channelNotInUse => 'sin usar';
	@override String get channelHeldByUnknown => 'en uso por otro programa';
	@override String get flexNoSlices => 'Esta radio no ha informado de ningún slice: comprueba que SmartSDR esté en ejecución y que este cliente pueda suscribirse';
	@override String get spectrumUnsupported => 'Esta radio no envía espectro por CAT';
	@override String get spectrumRequiresBaud => 'Requiere CAT a 115200 bps';
	@override String get spectrumNoRadio => 'No hay ninguna radio conectada';
	@override String get spectrumWaiting => 'Esperando el espectro de la radio…';
	@override String get spectrumUnavailable => 'La visualización del espectro no está disponible';
	@override String get spectrumScopeUnavailable => 'Este SDR no está disponible';
	@override String spectrumScopeFollows({required Object radio}) => 'Este SDR sigue a ${radio}';
	@override String get spectrumFlexNoSlice => 'El Flex no tiene ningún slice libre para mostrar la banda de esta radio';
	@override String get spectrumFlexNotConnected => 'El Flex no está conectado';
	@override String get spectrumFlexRefused => 'El Flex no permitió abrir un slice para mostrar la banda de esta radio';
	@override String get spectrumFlexSliceDisconnected => 'Uno de los slices del Flex está desconectado';
	@override String get spectrumFlexOwnSlice => 'Esta radio es uno de los slices del propio Flex y tiene su propio visor de espectro';
	@override String get spectrumNoDaxChannel => 'Todos los canales DAX IQ de esta radio están en uso';
	@override String get spectrumNoPanadapter => 'Este slice no tiene panadaptador en la radio';
	@override String spectrumStreamRefused({required Object code}) => 'La radio rechazó un flujo DAX IQ (error ${code})';
	@override String get spectrumNoUdp => 'Los datos de espectro de la radio no pueden llegar a este dispositivo';
	@override String get spectrumTciNoIq => 'No llega IQ desde el servidor TCI. Thetis lo envía a partir de la versión 2.10.3.13.';
	@override String get spectrumK4Unavailable => 'No se puede recibir el espectro LAN del K4. Reintentando…';
	@override String get spectrumK4RemoteUnavailable => 'No se puede recibir el espectro remoto del K4';
	@override String get spectrumScopeRefused => 'La radio rechazó los comandos de su visor de espectro';
	@override String get spectrumOutOfRange => 'El visor de espectro de la radio está ajustado fuera del rango que puede mostrar';
	@override String get spectrumBandUnsupported => 'El visor de espectro de la radio no se puede mostrar en esta banda';
	@override String spectrumCropped({required Object why}) => 'Recortado de un barrido más ancho. ${why}';
	@override String spectrumCroppedCap({required Object max}) => 'Ya hay ${max} barridos más estrechos de esta radio en ejecución';
	@override String get spectrumNoSweepToSpare => 'La radio no tiene ningún otro barrido libre';
	@override String get spectrumSweepFailed => 'Este barrido más estrecho dejó de funcionar';
	@override String get civScopeAdjust => 'Ajustar automáticamente el visor de espectro';
	@override String get civScopeAdjustApp => 'Dejar que esta aplicación ajuste el visor de espectro';
	@override String get civScopeAdjustRadio => 'Usar la configuración del visor de espectro de la radio tal como está';
	@override String get spectrumSdrNoRadio => 'Esperando la frecuencia de la radio vinculada…';
	@override String get spectrumSdrNotConnected => 'El SDR no está conectado';
	@override String get spectrumSdrNoIf => 'Establece la frecuencia de FI de la radio en la configuración de este SDR';
	@override String get spectrumSdrUnreachable => 'El SDR no puede sintonizar donde está la radio, o bien otro programa lo tiene sintonizado en otra parte';
	@override String get spectrumSdrServerClosed => 'La conexión con el servidor SDR terminó. Puede que esté ocupado, que no tenga ningún receptor conectado o que esté fuera de alcance';
	@override String get sdrTuning => 'Entrada de antena';
	@override String get sdrTuningDescription => 'De dónde viene la señal del receptor. Con su propia antena se sintoniza solo para seguir a la radio; en la salida de FI de la radio se queda en la FI.';
	@override String get sdrTuningIndependent => 'Su propia antena';
	@override String get sdrTuningIfTap => 'La salida de FI de la radio';
	@override String get sdrIfHz => 'Frecuencia de FI (Hz)';
	@override String get sdrIfHzDescription => 'Solo para una salida de FI: la frecuencia a la que queda el dial de la radio en su FI, como 68330000 en un FT-817.';
	@override String get sdrIfInverted => 'La FI está invertida';
	@override String get sdrGainDb => 'Ganancia (dB)';
	@override String get sdrGainDbDescription => 'Déjalo vacío para usar la ganancia automática del receptor.';
	@override String get sdrOffsetHz => 'Desplazamiento de frecuencia (Hz)';
	@override String get sdrOffsetHzDescription => 'Se suma a cada frecuencia enviada al receptor, para un upconverter: 125000000 para un Ham It Up.';
	@override String get sdrPpm => 'Corrección de frecuencia (ppm)';
	@override String get rtlDirectSampling => 'Muestreo directo';
	@override String get rtlDirectSamplingDescription => 'Para HF en un RTL-SDR V3 sin upconverter. Un RTL-SDR V4 llega a HF sin él.';
	@override String get rtlDirectSamplingOff => 'Desactivado';
	@override String get rtlDirectSamplingI => 'Rama I';
	@override String get rtlDirectSamplingQ => 'Rama Q';
	@override String get rtlTcpNotAServer => 'Esto no es un servidor rtl_tcp';
	@override String get rtlTcpNotes => 'Esto se conecta a un **servidor rtl_tcp que ejecutas tú mismo** en la computadora donde está enchufado el dongle.\n\n- **Inícialo** con `rtl_tcp -a 0.0.0.0` para que otras máquinas puedan acceder a él; en la misma máquina basta con `rtl_tcp`.\n- **El puerto** es 1234 salvo que lo hayas iniciado con `-p`.\n- **Un programa a la vez:** rtl_tcp atiende a un solo cliente. La aplicación se conecta solo mientras se muestra el espectro, y lo suelta unos segundos después de que se cierra.\n- **En Android**, la aplicación *SDR driver* ejecuta el mismo servidor en el teléfono.';
	@override String get rspTcpNotes => 'Esto se conecta a un **servidor rsp_tcp que ejecutas tú mismo** en la computadora donde está enchufado el RSP, con la API de SDRplay instalada allí.\n\n- **Inícialo** con `rsp_tcp -a 0.0.0.0`.\n- **El puerto** es 1234 salvo que lo hayas iniciado con `-p`.\n- **Un programa a la vez:** el servidor acepta un solo cliente. La aplicación se conecta solo mientras se muestra el espectro.';
	@override String get spyServerNoDevice => 'El SpyServer no tiene ningún receptor conectado';
	@override String get spyServerNotAServer => 'Esto no es un SpyServer, o no es una versión con la que esta aplicación pueda comunicarse';
	@override String get spyServerGarbled => 'No se pudo leer el flujo de datos del SpyServer';
	@override String get spyServerNoSpectrum => 'El SpyServer no está enviando un espectro';
	@override String get spyServerGain => 'Paso de ganancia';
	@override String get spyServerGainDescription => 'De 0 al paso más alto del receptor. Déjalo vacío para conservar la ganancia propia del servidor. Solo el primer programa conectado al servidor puede cambiarla.';
	@override String get sdrUsbSerial => 'Número de serie';
	@override String get sdrUsbSerialDescription => 'Qué receptor usar cuando hay más de uno enchufado. Déjalo vacío para usar el primero que se encuentre.';
	@override String get sdrUsbGain => 'Paso de ganancia';
	@override String get sdrUsbGainDescription => 'De 0 a 21. Déjalo vacío para usar la ganancia automática del receptor.';
	@override String sdrUsbOpenFailed({required Object why}) => 'No se pudo abrir el receptor: ${why}';
	@override String get sdrUsbUnavailable => 'Este build de la aplicación no puede usar receptores por USB';
	@override String get sdrUsbSdrplayMissing => 'La API de SDRplay no está instalada. Instala el software de SDRplay para esta computadora e inténtalo de nuevo';
	@override String get sdrUsbSdrplayOnMac => 'En un Mac, un receptor SDRplay se conecta mediante rsp_tcp: agrégalo como SDRplay en la red';
	@override String get sdrUsbLost => 'El receptor se detuvo. ¿Sigue enchufado?';
	@override String get sdrUsbNotes => 'Esto abre el receptor en el USB de esta computadora, sin ningún otro software en ejecución.\n\n- **Solo un programa puede usarlo a la vez.** Cierra primero SDR#, SDR++ o SpyServer.\n- **En Windows**, si no se encuentra, el receptor necesita el controlador WinUSB: instálalo con Zadig, o con el instalador de controladores que viene con SDR#.\n- **En Linux**, el receptor necesita una regla udev para poder abrirse sin root, por ejemplo en `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` para un Airspy R2 o Mini, y `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` para un Airspy HF+. Luego desenchúfalo y vuelve a enchufarlo.';
	@override String get sdrUsbSdrplayNotes => 'Esto abre un receptor SDRplay mediante la **API de SDRplay**, que viene con el software propio de SDRplay para Windows y Linux: instálalo primero.\n\n- **Solo un programa puede usarlo a la vez.** Cierra primero SDRuno, SDRconnect o SDR++.\n- **En un Mac**, conecta el receptor mediante `rsp_tcp` y agrégalo como SDRplay en la red.\n- Un RSPduo se usa como un solo receptor, con su primer sintonizador.';
	@override String get spyServerNotes => 'Esto se conecta al **SpyServer de Airspy**, en ejecución en la computadora donde está enchufado el receptor, o a uno público.\n\n- **El puerto** es 5555 salvo que el `spyserver.config` del servidor indique otra cosa.\n- **El servidor calcula el espectro** y envía unas pocas decenas de kilobytes por segundo, así que también funciona por internet.\n- **Solo el primer programa conectado puede resintonizar el receptor.** Mientras haya otro conectado, el espectro muestra solo lo que el receptor ya tiene sintonizado.\n- **Si se conecta y se corta enseguida,** el servidor está lleno o no tiene ningún receptor conectado.';
	@override String get n3fjpNoRig => 'N3FJP no tiene configurada una interfaz de radio, así que esto sigue lo que se escribe en N3FJP, no una radio';
	@override String get winkeyerKeyPort => 'Salida de manipulación';
	@override String get winkeyerKeyPortDescription => 'En cuál de los dos conectores de salida del keyer está enchufada tu radio.';
	@override String winkeyerKeyPortLabel({required Object n}) => 'Puerto ${n}';
	@override String get winkeyerPtt => 'Usar el PTT del keyer';
	@override String get winkeyerPttDescription => 'Activa la línea PTT del mismo conector, para un amplificador o una radio que lo necesite. Déjalo desactivado para una radio que se manipula por su conector de manipulador.';
	@override String get winkeyerNoAnswer => 'Ningún WinKeyer respondió en este puerto';
	@override String get winkeyerStoppedAnswering => 'El WinKeyer dejó de responder mientras enviaba; el mensaje se descartó';
	@override String get icomControlPort => 'Puerto de control (UDP)';
	@override String get icomControlPortDescription => 'El Control Port (UDP) de la radio: 50001 salvo que se haya cambiado en su configuración de red, o redirigido a otro.';
	@override String get icomSerialPort => 'Puerto serie (UDP)';
	@override String get icomSerialPortDescription => 'El Serial Port (UDP) de la radio: 50002 salvo que se haya cambiado en su configuración de red, o redirigido a otro.';
	@override String get icomPortsDiffer => 'Los puertos de control y serie deben ser distintos';
	@override String get radioUser => 'Usuario de la radio';
	@override String get radioPass => 'Contraseña de la radio';
	@override String get radioLoginDescription => 'El inicio de sesión remoto de la radio (Network → Remote), no la contraseña de tu WiFi.';
	@override String get radioUserRequired => 'Se requiere el usuario de control remoto de la radio';
	@override String get connectFailedBridgeClosed => 'El puente cortó la conexión de inmediato. Puede que otro programa de la estación tenga el puerto de la radio: un programa de registro, WSJT-X o rigctld.';
	@override String connectFailedBridgeSaid({required Object said}) => 'El puente cortó la conexión de inmediato, diciendo “${said}”.';
	@override String get connectFailedBusy => 'Dispositivo en uso';
	@override String get connectFailedDenied => 'Acceso denegado';
	@override String get connectFailedDevice => 'Dispositivo no encontrado';
	@override String get connectFailedUnsupported => 'Ningún controlador reconoce el chip de este adaptador USB. Si sabes cuál es, elígelo en Controlador del chip USB, en Configuración Avanzada.';
	@override String get connectFailedLines => 'No se pudieron mantener RTS/DTR como están configurados, así que se cerró el puerto. Puede que otro programa haya dejado activado el control de flujo por hardware: desenchufa el cable y vuelve a enchufarlo.';
	@override String get connectFailedNetwork => 'No se puede encontrar la radio en la red. Comprueba su dirección y que esté encendida y accesible.';
	@override String connectFailedListenPort({required Object port}) => 'El puerto ${port} de este dispositivo ya está en uso. Cierra lo que esté escuchando en él, o cambia el puerto.';
	@override String connectFailedListen({required Object port}) => 'No se pudo escuchar en el puerto ${port}. Elige un puerto entre 1024 y 65535.';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => 'No se pudo escuchar en el puerto ${port}: ${detail}';
	@override String get gpsdNoDevice => 'gpsd no tiene ningún receptor GPS';
	@override String gpsdSaid({required Object message}) => 'gpsd lo rechazó: ${message}';
	@override String get gpsWaiting => 'Esperando datos NMEA';
	@override String connectFailedReplyPort({required Object port}) => 'El puerto ${port} de este dispositivo ya está en uso, y las respuestas llegan ahí. Cierra lo que esté escuchando en él, incluido otro nodo de PstRotator, o cambia el puerto.';
	@override String get connectFailedTimeout => 'La radio no respondió a tiempo. Comprueba que esté encendida y accesible.';
	@override late final _Translations$settings$station$models$es models = _Translations$settings$station$models$es._(_root);
	@override late final _Translations$settings$station$transports$es transports = _Translations$settings$station$transports$es._(_root);
	@override String get troubleshootingTitle => 'Si la radio se conecta pero no muestra ninguna frecuencia';
	@override String get ft891Troubleshooting => 'La radio está recibiendo comandos pero no responde. Casi siempre es por una de estas causas:\n\n- **CAT RTS desactivado en la radio, o Mantener RTS en alto activado.** Con **CAT RTS** activado (menú **05-08** del FT-891), la radio se queda en silencio mientras RTS está en bajo: puede responder una vez al abrirse el puerto, y luego nada. Al elegir el puerto USB de la propia radio se activa **Mantener RTS en alto** en Configuración Avanzada. En un Digirig, un SignaLink o la mayoría de los cables caseros, RTS es el PTT, y mantenerlo en alto pone tu transmisor al aire: en ese caso, desactiva CAT RTS en la radio.\n- **La velocidad debe coincidir** con el CAT RATE de la radio (menú **05-06**). Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.';
	@override String get yaesuBinaryTroubleshootingTitle => 'Si la radio se conecta pero no muestra ninguna frecuencia';
	@override String get yaesuBinaryTroubleshooting => 'Esta radio habla el CAT antiguo de Yaesu, de cinco bytes, y no responde en absoluto cuando algo no está bien. Casi siempre es por una de estas causas:\n\n- **El cable debe convertir niveles.** El conector CAT de la parte trasera no es RS-232 ni USB; necesita un CT-62 o un adaptador equivalente. Un cable común de audio o de datos no sirve para CAT.\n- **La velocidad debe coincidir** con el menú CAT RATE de la radio (**#14** en un FT-817, **#19** en un FT-857 o FT-897). Si no coinciden, la radio no devuelve nada, y nunca un error.\n- **Nunca dejes que nada ponga en alto RTS o DTR en este puerto.** En la mayoría de los cables para estas radios esas líneas son el PTT y la manipulación. La excepción es una interfaz antigua alimentada desde DTR: para esa, activa **Mantener DTR en alto** en Configuración Avanzada.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n\nEste controlador se escribió a partir de la tabla CAT publicada por Yaesu y no se ha probado con una de estas radios. Si funciona a medias, vale la pena informarlo.';
	@override String get tenTecTroubleshootingTitle => 'Si la radio se conecta pero no muestra ninguna frecuencia';
	@override String get tenTecEagleTroubleshooting => '- **El puerto USB-B de la parte trasera es el enlace CAT.** La radio aparece como un puerto serie USB; en Windows necesita el controlador USB to UART de Ten-Tec, que aparece en el Administrador de dispositivos como "USB to UART (COMx)".\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto, y también el actualizador de firmware de Ten-Tec.\n- **Ajustar el ancho del filtro desde la aplicación se lo quita a la perilla BW** hasta que la radio se apague y se vuelva a encender. Así funciona la radio.\n\nEste controlador se escribió a partir de la guía de referencia para programadores de Ten-Tec. Si funciona a medias, vale la pena informarlo, con la versión de firmware que aparece en el menú de la radio.';
	@override String get tenTecOrionTroubleshooting => '- **Usa un cable serie DB-9 directo** al puerto SERIAL DATA, no uno null-modem.\n- **Esta entrada mantiene RTS en alto**, porque el Orion usa RTS y CTS como handshake. En una interfaz que activa el PTT desde RTS, como un Digirig, desactiva Mantener RTS en alto en Configuración Avanzada, o la radio transmitirá en cuanto la aplicación se conecte.\n- **El CW desde la aplicación necesita que el keyer interno de la radio esté activado.** Con él desactivado, la radio ignora lo que envía la aplicación.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n\nEste controlador se escribió a partir de la guía de referencia para programadores de Ten-Tec y no se ha probado con un Orion. Si funciona a medias, vale la pena informarlo, con la versión de firmware que aparece en el menú de la radio.';
	@override String get tenTecNoCw => 'El firmware de esta radio no acepta CW desde la aplicación. Ten-Tec lo agregó en el firmware 1.366 del Orion.';
	@override String get tenTecKeyerOff => 'El keyer interno de la radio está desactivado, así que ignora el CW enviado desde la aplicación. Activa el keyer en el menú de la radio.';
	@override String get guohetecTroubleshootingTitle => 'Si la radio se conecta pero no muestra ninguna frecuencia';
	@override String get guohetecTroubleshooting => 'El Q900 tiene dos protocolos CAT, y esta entrada usa el nativo en lugar de la imitación del FT-817. Elige **Guohetec Q900** aquí, no un FT-817: la imitación admite menos comandos, y la radio no indica cuál de los dos está usando.\n\n- **El cable USB-C es el enlace CAT**, y también conecta la tarjeta de sonido. La velocidad no importa en él; el puerto ignora la que se le configure.\n- **Nunca dejes que nada ponga en alto RTS o DTR en este puerto.** En un cable serie esas líneas son el PTT y la manipulación.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n- **Una radio de segunda generación se comporta de forma distinta** a una de primera. Mantén pulsado Menu y luego entra en About: HW 2.0 es la segunda generación.\n\nEste controlador se escribió a partir del protocolo publicado por el fabricante y no se ha probado con una de estas radios. Si funciona a medias, vale la pena informarlo.';
	@override String get thetisTroubleshootingTitle => 'Si la radio no se conecta, o se conecta pero no sigue los cambios';
	@override String get thetisTroubleshooting => 'Esto se conecta a **Thetis**, el programa que maneja la radio, no a la radio en sí: un ANAN no tiene CAT propio.\n\n- **El servidor CAT de Thetis debe estar en ejecución.** En Thetis, en Setup → Serial/Network/Midi CAT → Network, marca **Server Running**. No es el servidor TCI, que es otra cosa.\n- **El puerto** es 13013 salvo que lo hayas cambiado allí.\n- **Desde otra computadora**, el servidor de Thetis debe escuchar en su dirección de red en lugar de 127.0.0.1, y su firewall debe dejar pasar el puerto.\n- **La potencia nominal** es la que entrega a plena excitación: 100 W en la mayoría de los ANAN, 200 W en el 8000DLE, 10 W en el 10E. La aplicación establece la potencia como una fracción de ella.\n- **Los mensajes de CW salen por el keyer CWX de Thetis.** Si alguno no sale, abre la ventana CWX en Thetis e inténtalo de nuevo.\n\nEsta entrada se escribió a partir de la referencia CAT publicada de Thetis y no se ha probado con una radio. Si funciona a medias, vale la pena informarlo.';
	@override String get tciTroubleshootingTitle => 'Si la radio no se conecta, o se conecta pero no sigue los cambios';
	@override String get thetisTciTroubleshooting => 'Esto se conecta a **Thetis**, el programa que maneja la radio, mediante **TCI**, no a la radio en sí: un ANAN no tiene CAT propio. El **servidor TCI** de Thetis debe estar en ejecución; se configura en el Setup de Thetis, aparte de su servidor CAT por TCP/IP. El visor de espectro necesita Thetis 2.10.3.13 o posterior.';
	@override String get expertSdrTciTroubleshooting => 'Esto se conecta a **ExpertSDR3**, el programa que maneja la radio, mediante **TCI**. El **servidor TCI** de ExpertSDR3 debe estar activado en su configuración.';
	@override String get tciTroubleshooting => '- **El puerto** es 50001, a menos que lo hayas cambiado allí. ExpertSDR2 usaba 40001.\n- **Desde otra computadora**, el servidor debe escuchar en su dirección de red en lugar de 127.0.0.1, y su firewall debe dejar pasar el puerto.\n- **La potencia nominal** es la que sale a plena excitación. La aplicación establece la potencia como una fracción de ella.\n\nEsta entrada se escribió a partir de la especificación TCI y no se ha probado con una radio. Si funciona a medias, vale la pena informarlo.';
	@override String get yaesuTroubleshootingTitle => 'Si la radio se conecta pero no muestra ninguna frecuencia';
	@override String get yaesuTroubleshooting => 'La radio está recibiendo comandos pero no responde. Casi siempre es por una de estas causas:\n\n- **CAT RTS debe estar en OFF en la radio.** Con CAT RTS activado, la radio espera una línea de handshake que la aplicación mantiene en bajo. En un Digirig, un SignaLink o la mayoría de los cables caseros esa misma línea es el PTT, así que ponerla en alto pondría tu transmisor al aire. En el puerto USB de la propia radio, la alternativa es **Mantener RTS en alto**, en Configuración Avanzada. Dónde está ese ajuste depende del modelo (menú **05-08** en un FT-891).\n- **La velocidad debe coincidir** con el menú CAT RATE de la radio. Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n- **Los modos siguen la tabla del FT-891.** La mayor parte de la línea Yaesu coincide con ella, pero una radio que numere sus modos de otra manera mostrará y establecerá el modo equivocado en esos casos. La frecuencia no se ve afectada.';
	@override String get ftdx3000Troubleshooting => '**El menú 037 CAT SELECT debe estar en USB** para usar CAT por el puerto USB de la radio; si está en RS232C, el CAT está en el conector trasero.\n\nEsta entrada se escribió a partir de la documentación CAT publicada y no se ha probado con un FTDX3000. Si funciona a medias, vale la pena informarlo.';
	@override String get yaesuRs232Troubleshooting => 'La radio está recibiendo comandos pero no responde. Casi siempre es por una de estas causas:\n\n- **El conector CAT es RS-232.** Necesita un adaptador de USB a serie y un cable DB-9 directo: un cable null-modem cruza las líneas y la radio nunca recibe nada.\n- **CAT RTS debe estar en OFF en la radio.** Con CAT RTS activado, la radio espera una línea de handshake que la aplicación mantiene en bajo, a menos que **Mantener RTS en alto** esté activado en Configuración Avanzada.\n- **La velocidad debe coincidir** con el menú CAT RATE de la radio. Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n\nEsta entrada se escribió a partir de la documentación CAT publicada y no se ha probado con ninguna de estas radios. Si funciona a medias, vale la pena informarlo.';
	@override String get yaesuUsbTroubleshooting => 'La radio está recibiendo comandos pero no responde. Casi siempre es por una de estas causas:\n\n- **Usa el primero de los dos puertos USB de la radio.** El CAT normalmente está en el primero (el puerto COM **Enhanced** en Windows); el segundo (**Standard**) es para el PTT y la manipulación. El selector apunta al primero siempre que puede distinguirlos.\n- **CAT RTS desactivado en la radio, o Mantener RTS en alto activado.** Con el menú **CAT RTS** de la radio activado, esta se queda en silencio mientras RTS está en bajo: puede que responda una vez al abrirse el puerto, y luego nada. Al elegir el puerto USB de la propia radio se activa **Mantener RTS en alto** en Configuración Avanzada. En un Digirig, un SignaLink o la mayoría de los cables caseros, RTS es el PTT, y mantenerlo en alto pone tu transmisor al aire: en ese caso, desactiva CAT RTS en la radio.\n- **La velocidad debe coincidir** con el menú CAT RATE de la radio. Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.';
	@override String get k4SerialNotes => 'Conecta la toma USB-B (PC) trasera del K4. Tanto USB-PC1 como USB-PC2 sirven para CAT; elige un puerto que no esté en uso y haz coincidir su ajuste Serial USB-PCn: Baud Rate en la radio. Esta aplicación rellena 38400 de antemano; cámbialo si hace falta. Cualquier otra aplicación debe usar el otro puerto o Ethernet.\n\nEsta conexión controla la radio y sus keyers; no envía audio a esta aplicación.';
	@override String get k4TcpNotes => 'Conecta la toma Ethernet del K4 a tu red local. Ingresa su nombre de host o dirección IP y el puerto CAT 9200. Esta aplicación usa el mismo host en el puerto fijo 9201 cuando hay un panadaptador o una cascada visible; cambiar el puerto CAT no cambia el puerto del espectro.\n\nEl espectro muestra el receptor principal. Sus controles de zoom, ajuste de referencia y velocidad solo afectan a lo que muestra esta aplicación. No se admite el streaming de audio.';
	@override String get k4PowerTimeout => 'No se cambió la potencia del K4 porque la radio no confirmó su rango de salida. Inténtalo de nuevo.';
	@override String get k4RemoteNotes => 'Habilita el acceso remoto en tu K4 e ingresa su contraseña de red. Main y Sub comparten una sola conexión cifrada para el control de la radio y el espectro. El puerto por defecto es 9204; ingresa tu puerto redirigido cuando te conectes de forma remota.\n\nNo se admiten la reproducción de audio ni el streaming del micrófono.';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'El receptor Sub del K4 está apagado';
	@override String get k4RemotePasswordRequired => 'Ingresa la contraseña de red del K4 para conectarte de forma segura.';
	@override String get k4RemoteHandshakeFailed => 'El K4 no pudo establecer una conexión segura. Revisa su contraseña de red y la configuración de acceso remoto.';
	@override String get k4RemoteUnreachable => 'No se pudo acceder a la conexión segura del K4. Revisa su dirección, su puerto y la configuración de acceso remoto.';
	@override String get k4PowerRange => 'La potencia del K4 debe ser de 0,1–110 W, o de 0,0001–0,01 W cuando está activa la salida en milivatios del transversor.';
	@override String get k3CwVoxOff => 'El VOX está desactivado para CW, así que la radio solo emite el tono lateral. Toca VOX en la radio para salir al aire.';
	@override String get elecraftTroubleshootingTitle => 'Si la radio se conecta pero no muestra ninguna frecuencia';
	@override String get elecraftTroubleshooting => 'Los equipos Elecraft hablan CAT de Kenwood, y tanto un KX2 como un KX3 se han probado así: VFO en ambos sentidos, cambio de modo y batido cero en CW, todo funcionando.\n\nSi la radio no responde, casi siempre es por una de estas causas:\n\n- **La velocidad debe coincidir** con la establecida en **RS232** en el menú de la radio. 38400 es la que traen de fábrica. Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n\n**Si la frecuencia es correcta pero el modo no**, avísanos. Las entradas del KX2 y del KX3 leen el modo de una posición en la respuesta de estado de la radio que hemos fijado a partir de los equipos que hemos visto, y de un firmware que lo ponga en otro lugar solo nos enteramos por un informe.\n\nDel K3 nadie ha informado ni en un sentido ni en otro, así que, por favor, cuéntanos qué pasa si usas uno. El K4 tiene su propia entrada.';
	@override String get lab599TroubleshootingTitle => 'Si la radio se conecta pero no muestra ninguna frecuencia';
	@override String get lab599Troubleshooting => 'La línea TX-500 habla CAT de Kenwood. La frecuencia y el modo se han probado a través de un LiNK500MP; la potencia y los medidores están escritos a partir de la referencia CAT de Lab599, así que, por favor, infórmanos de lo que ocurra, funcione o no.\n\n- **La velocidad debe coincidir** con el ajuste CAT de la radio, 9600 a menos que lo hayas cambiado. Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Elige el protocolo CAT en la radio.** TS-2000 cubre frecuencia, modo y potencia. LAB599 además permite que la aplicación cambie la radio a DIG, vea cuándo transmite en DIG y lea su voltaje de alimentación.\n- **A través de un LiNK500MP**, mantén pulsado el dial del VFO unos tres segundos para pasar el control CAT a la interfaz.\n- **Establece el modo del LiNK500MP según la conexión**: Modo 3 para Bluetooth, Modo 4 para Bluetooth LE. En cualquier otro modo, una búsqueda de Bluetooth LE no lo encuentra.\n- **Por Bluetooth**, el LiNK500MP se empareja como dos puertos serie y solo uno lleva el CAT. Si la radio se queda en silencio, elige el otro.';
	@override String get lab599TroubleshootingIos => 'La línea TX-500 habla CAT de Kenwood. La frecuencia y el modo se han probado a través de un LiNK500MP; la potencia y los medidores están escritos a partir de la referencia CAT de Lab599, así que, por favor, infórmanos de lo que ocurra, funcione o no.\n\n- **Pon el LiNK500MP en Modo 4**, su modo Bluetooth LE, antes de buscarlo. En cualquier otro modo, un iPhone o iPad no puede encontrarlo.\n- **Pasa el control CAT al LiNK500MP**: mantén pulsado el dial del VFO de la radio unos tres segundos.\n- **Elige el protocolo CAT en la radio.** TS-2000 cubre frecuencia, modo y potencia. LAB599 además permite que la aplicación cambie la radio a DIG, vea cuándo transmite en DIG y lea su voltaje de alimentación.';
	@override String get rgoTroubleshootingTitle => 'Si la radio se conecta pero no muestra ninguna frecuencia';
	@override String get rgoTroubleshooting => 'El RGO ONE habla CAT de Kenwood por su puerto USB, con firmware 1.11 o posterior (el menú 37 muestra el tuyo). La frecuencia, el modo, la transmisión, la potencia, el S-meter y la manipulación de CW se han probado en la radio.\n\n- **Usa el puerto USB.** Aparece como un puerto serie y responde a cualquier velocidad: el menú 22 solo establece la velocidad del puerto CAT TTL trasero.\n- **Deja desactivados Mantener RTS en alto y Mantener DTR en alto** (en Configuración Avanzada). Con los menús 32 y 33 activados, la radio manipula CW desde DTR y transmite con RTS.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.';
	@override String get kenwoodTroubleshootingTitle => 'Si la radio se conecta pero no muestra ninguna frecuencia';
	@override String get kenwoodTroubleshooting => 'Este controlador está probado con los TS-590SG y TS-480 de Kenwood, los QMX y QCX-mini de QRP Labs, y los KX2 y KX3 de Elecraft. El resto de la línea está escrito a partir de referencias CAT publicadas, así que, por favor, infórmanos de lo que ocurra, funcione o no.\n\nSi la radio no responde, casi siempre es por una de estas causas:\n\n- **La velocidad debe coincidir** con el menú CAT de la radio. Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n- **Algunos equipos necesitan tener el CAT habilitado** en el menú antes de responder siquiera.\n- **Las radios Kenwood esperan RTS**: su puerto CAT lo usa como handshake, así que Mantener RTS en alto (en Configuración Avanzada) debe estar activado. Una conexión configurada antes de que viniera activado por defecto puede tenerlo desactivado. En un Digirig u otro cable que active el PTT desde RTS, desactívalo, o la radio transmitirá.\n\n**Varios front-ends SDR hablan este mismo protocolo**, así que también vale la pena probar esta entrada con ellos; los equipos Elecraft aparecen por separado, en Elecraft. Si la frecuencia es correcta pero el modo es incorrecto o falta, esa es la única parte que varía a lo largo de la línea: la aplicación lo deduce de la radio y, si no puede, lo pregunta directamente, así que puede que el modo simplemente se retrase.';
	@override String get statusConnected => 'Conectado';
	@override String get statusLost => 'Desconectado';
	@override String get notConfigured => 'Sin configurar';
	@override String get currentConfiguration => 'Configuración Actual';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => 'Poner los mensajes en cola en lugar de interrumpir';
	@override String get so2rQueueMessagesDescription => 'Con dos radios, un mensaje para una espera mientras la otra está enviando, en lugar de detenerla.';
	@override String get so2rSwitch => 'Swiche SO2R';
	@override String so2rSwitchBuiltIn({required Object radio}) => 'Integrado en ${radio}';
	@override String get so2rSwitchComputer => 'Esta Computadora';
	@override String get so2rSwitchSettings => 'Configuración del swiche SO2R';
	@override String get so2rStereo => 'Estéreo: Radio A a la izquierda, Radio B a la derecha';
	@override String get so2rListenWhileTransmitting => 'Escuchar la otra radio mientras se transmite';
	@override String get noRadioBSelected => 'Sin Radio B seleccionada';
	@override String get radioMode => 'Modo de la Radio';
	@override String get keyerNotSupported => 'No compatible con la radio actual';
	@override String get catControlPreferences => 'Preferencias de Control CAT';
	@override String get chooseTransceiver => 'Elegir radio';
	@override String get configurationSection => 'Más detalles';
	@override String get noTransceiverSelected => 'Sin radio seleccionada';
	@override String makeMainVfo({required Object name}) => 'Usar ${name} para el VFO Principal';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		zero: 'No hay radios',
		one: '${count} radio',
		other: '${count} radios',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} antena',
		other: '${count} antenas',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} otro dispositivo',
		other: '${count} otros dispositivos',
	);
	@override String get equipmentInventory => 'Inventario de Equipos';
	@override String get equipmentInUse => 'Controles de Radio';
	@override String get noTransceiver => 'Ninguno';
	@override String get peerRadioNotAvailable => 'No disponible';
	@override String peerRadioOnDevice({required Object device}) => 'En ${device}';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} está en otro dispositivo';
	@override String peerRadioElsewhereMessage({required Object device}) => 'Esta radio está conectada a ${device}. Su conexión y sus ajustes se configuran en ese dispositivo.';
	@override String get antennaInUse => 'Antena en Uso';
	@override String get loggedKey => 'Manipulador en Uso';
	@override String get chooseLocationSource => 'Elegir de dónde viene la ubicación';
	@override String locationFromThis({required Object name}) => 'Tomar la ubicación de ${name}';
	@override late final _Translations$settings$station$systemLocation$es systemLocation = _Translations$settings$station$systemLocation$es._(_root);
	@override String get scopeInUse => 'Fuente del Espectro';
	@override String get scopeRadiosOwn => 'El visor de espectro de la propia radio';
	@override String get split => 'Split';
	@override String get splitSwap => 'Intercambiar A/B';
	@override String get splitCopy => 'Copiar A en B';
	@override String get splitMode => 'Modo';
	@override String get splitNormal => 'Normal';
	@override String get splitNormalDetail => 'Normal (RX en A, TX y sintonía en B)';
	@override String get splitRunning => 'Running';
	@override String get splitRunningDetail => 'Running (RX y sintonía en A, TX en B)';
	@override String get secondReceiver => 'Segundo Receptor';
	@override String get secondReceiverFollows => 'El Segundo Receptor Sigue';
	@override String get secondReceiverFollowsNothing => 'Nada, se sintoniza por separado';
	@override String get secondReceiverFollowsReceive => 'La frecuencia de recepción';
	@override String get secondReceiverFollowsTransmit => 'La frecuencia de transmisión';
	@override String get keyInUse => 'Manipulación de CW';
	@override String get phoneKeying => 'Manipulación de Fonía';
	@override String get phoneKeyingNone => 'Ninguna';
	@override String phoneKeyingRadio({required Object radio}) => 'Memorias en ${radio}';
	@override String get phoneKeyingComputer => 'Audio en esta computadora';
	@override String get phoneKeyingComputerWords => 'Audio y palabras en esta computadora';
	@override String get phoneKeyingOff => 'La manipulación de Fonía está desactivada';
	@override String get computerVoiceSettings => 'Audio de la Computadora';
	@override String get cwKeyingOptions => 'Opciones de Manipulación de CW';
	@override String get noneSelected => 'Ninguno';
	@override String get moreSettings => 'Más Ajustes';
	@override String get icomCivTroubleshootingTitle => 'Si aparecen dos puertos serie para la misma radio';
	@override String get icomCivTroubleshooting => 'Varias radios Icom, entre ellas el IC-705, presentan **dos** puertos serie USB a la vez (Icom los llama Puerto A y Puerto B), ambos configurados en CI-V por defecto. Ni esta aplicación ni tu sistema operativo pueden distinguirlos más allá de eso: el mismo ID de fabricante/producto USB simplemente aparece dos veces, a veces marcado aquí con un sufijo `#2`. **El Puerto A suele ser el correcto**: normalmente es el primero que lista tu sistema operativo o navegador, y donde esta aplicación puede distinguir los dos puertos, lo marca como sugerido. Si los comandos salen y la radio nunca responde, prueba después con el otro puerto.';
	@override String get civAddressTroubleshootingTitle => 'Si la radio nunca responde';
	@override String get civAddressTroubleshooting => '- **La dirección CI-V debe coincidir** con la del menú de la radio. Esta entrada rellena de antemano la dirección con la que el modelo viene de fábrica, pero un equipo que comparte un bus CI-V es justo donde se suele cambiar. Una trama enviada a la dirección equivocada se ignora en silencio, lo que se ve exactamente igual que un cable defectuoso.\n- **La velocidad debe coincidir** con el CI-V BAUD RATE de la radio (por USB, CI-V USB Baud Rate). Pon en la radio el mismo número que se muestra aquí, **no Auto**. En Auto algunas radios, entre ellas el IC-7300, se conectan y luego dejan de responder al cabo de un minuto más o menos.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **La dirección CI-V debe coincidir** con la del menú de la radio. Esta entrada rellena de antemano la dirección con la que el modelo viene de fábrica, pero un equipo que comparte un bus CI-V es justo donde se suele cambiar. Una trama enviada a la dirección equivocada se ignora en silencio, lo que se ve exactamente igual que un cable defectuoso.\n${speed}\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.';
	@override String get icomUsbSpeedFollows => '- **No hay ninguna velocidad que establecer.** Por USB esta radio habla a la velocidad que use la computadora, y esta entrada siempre usa 115200, la velocidad que necesita el visor de espectro.';
	@override String get ic7610UsbSpeed => '- **Pon CI-V USB Baud Rate en 115200**, la velocidad que esta entrada usa siempre, ya que el visor de espectro la necesita, y **no en Auto**. Una radio puesta en cualquier otra velocidad responde con silencio.';
	@override String get civTransceiveTitle => 'Si la aplicación tarda en seguir a la radio';
	@override String get civTransceive => 'Si la aplicación tarda varios segundos en mostrar un cambio de frecuencia o de modo hecho en la radio, activa el ajuste **CI-V Transceive** de la radio (en la mayoría de los modelos actuales, en SET > Connectors > CI-V). Con él activado, la radio notifica cada cambio en el momento en que ocurre. Con él desactivado, la aplicación solo ve un cambio la próxima vez que pregunta, cada pocos segundos.';
	@override String get ic7300Mk2Note => '\n- El **IC-7300 MK2** viene de fábrica con la dirección `B6`, no con la `94` que se rellena aquí: elige en su lugar la entrada IC-7300 MK2.';
	@override String get ic705PortNote => '\n- El **IC-705** presenta dos puertos serie USB, ambos con el nombre de la radio. CI-V está en el **primero** de ellos, al que el selector apunta siempre que puede distinguirlos.';
	@override String get ic7760PortNote => '\n- El **IC-7760** habla CI-V por el **Puerto A** de los dos puertos serie USB que presenta.';
	@override String get x6100PortNote => '\n- El **X6100** habla CI-V por su puerto **DEV**: el segundo de los dos puertos serie que presenta, y al que apunta el selector.';
	@override String get rigctldTroubleshootingTitle => 'Si la aplicación no puede conectarse';
	@override String get rigctldTroubleshooting => 'Esto se conecta a un **daemon rigctld que ejecutas tú mismo**, no directamente a la radio: el backend de Hamlib habla con la radio y es compatible con cientos de modelos.\n\n- **El daemon ya debe estar en ejecución**, por ej., `rigctld -m 1035 -r /dev/ttyUSB0`. Busca el número de modelo de tu radio con `rigctl -l`.\n- **Desde otra máquina**, inícialo con `-T 0.0.0.0`: por defecto, rigctld solo acepta conexiones desde la máquina en la que se ejecuta.\n- **El puerto** es 4532, a menos que hayas iniciado el daemon con `-t`.\n- Una vez conectado, si falta la frecuencia suele ser porque el propio daemon no logra comunicarse con la radio. Pruébalo con `rigctl -m 2 f` en la máquina del daemon.';
	@override String get flrigTroubleshootingTitle => 'Si la aplicación no puede conectarse';
	@override String get flrigTroubleshooting => 'Esto se conecta a un **programa flrig que ejecutas tú mismo**, no directamente a la radio: flrig habla con la radio y es compatible con la mayoría de las marcas y modelos.\n\n- **flrig ya debe estar en ejecución**, con su radio configurada y conectada.\n- **El puerto** es 12345, a menos que lo hayas cambiado en la configuración de flrig (Config → Setup → Server).\n- **Desde otra máquina**, asegúrate de que se pueda acceder al servidor de flrig. Escucha en todas las interfaces, pero puede que tu firewall no esté de acuerdo.\n- Una vez conectado, si falta la frecuencia suele ser porque el propio flrig no logra comunicarse con la radio. Comprueba que la pantalla de flrig siga al dial.';
	@override String get hrdTroubleshootingTitle => 'Si la aplicación no puede conectarse';
	@override String get hrdTroubleshooting => 'Esto se conecta al **Rig Control de Ham Radio Deluxe, en ejecución en tu computadora**, no directamente a la radio: HRD habla con la radio.\n\n- **Rig Control ya debe estar en ejecución** y conectado a la radio.\n- **Su servidor IP debe estar habilitado.** Rig Control solo se comunica con otros programas a través de él.\n- **El puerto** es 7809, a menos que lo hayas cambiado en la configuración del servidor IP.\n- **Desde otra máquina**, asegúrate de que tu firewall deje pasar la conexión.\n\nEsta entrada se escribió a partir de descripciones publicadas del protocolo de HRD y no se ha probado con HRD. Si funciona a medias, vale la pena informarlo.';
	@override String get n3fjpTroubleshootingTitle => 'Si la aplicación no puede conectarse';
	@override String get n3fjpTroubleshooting => 'Esto se conecta a **un programa de registro de N3FJP en ejecución en tu computadora**, no directamente a la radio: N3FJP habla con la radio.\n\n- **La API del programa debe estar activada**: en Settings → Application Program Interface, marca **TCP API Enabled**.\n- **El puerto** es 1100, a menos que lo hayas cambiado allí.\n- **N3FJP debe tener configurada una interfaz de radio** para seguir o sintonizar la radio. Sin ella, solo indica lo que se escribe en su ventana de entrada.\n- N3FJP solo indica banda, modo y frecuencia: ni potencia ni estado de transmisión.\n\nEsta entrada se escribió a partir de la API publicada de N3FJP y no se ha probado con N3FJP. Si funciona a medias, vale la pena informarlo.';
	@override String get commanderTroubleshootingTitle => 'Si la aplicación no puede conectarse';
	@override String get commanderTroubleshooting => 'Esto se conecta a **DXLab Commander, en ejecución en tu computadora**, no directamente a la radio: Commander habla con la radio.\n\n- **Commander ya debe estar en ejecución** y conectado a la radio.\n- **Su servicio de red debe estar activado**: el botón **Net Serv** del panel Radio, en la ventana Configuration de Commander.\n- **El puerto** es 52002, el tercer puerto del bloque que empieza en el **Base Port** de Net Serv (52000, a menos que lo hayas cambiado).\n- **Desde otra máquina**, asegúrate de que tu firewall deje pasar la conexión.\n\nEsta entrada se escribió a partir de los mensajes TCP publicados de Commander y no se ha probado con Commander. Si funciona a medias, vale la pena informarlo.';
	@override String get ic705TroubleshootingTitle => 'Si la radio nunca responde';
	@override String get ic705Troubleshooting => 'La radio tiene una **única** sesión de control remoto. Cuando se ignora el inicio de sesión, casi siempre es porque otra cosa la está usando.\n\n- **Cierra cualquier otro cliente.** Si wfview o RS-BA1 está conectado a la misma radio, ocupa esa única sesión, y mientras tanto el inicio de sesión de aquí simplemente se ignora.\n- **Revisa la configuración de red de la radio.** La WLAN debe estar activada, la radio debe estar en la misma red y su función de control remoto (Network) debe estar habilitada.\n- **Los puertos deben coincidir** con el Control Port y el Serial Port (UDP) de la radio, o con los puertos redirigidos hacia ellos. Un puerto equivocado solo recibe silencio, igual que una radio apagada.\n- **Desactiva y vuelve a activar la WLAN de la radio** si sigue bloqueada. Eso libera de forma fiable una sesión que quedó bloqueada en la radio.\n\nUna **contraseña incorrecta se rechaza de forma explícita**, no con silencio. Si llegaste aquí en lugar de ver un mensaje de "rechazado", el problema no es la contraseña.';
	@override String get icomLanTroubleshooting => 'La radio tiene una **única** sesión de control remoto. Cuando se ignora el inicio de sesión, casi siempre es porque otra cosa la está usando.\n\n- **Cierra cualquier otro cliente.** Si wfview, RS-BA1 o el Remote Utility de Icom está conectado a la misma radio, ocupa esa única sesión, y mientras tanto el inicio de sesión de aquí simplemente se ignora.\n- **Revisa la configuración de red de la radio.** Su puerto LAN debe estar conectado a la misma red que este dispositivo, su **Network Control** debe estar activado, y el nombre de usuario y la contraseña deben estar configurados como usuario de red en la radio.\n- **Los puertos deben coincidir** con el Control Port y el Serial Port (UDP) de la radio, o con los puertos redirigidos hacia ellos. Un puerto equivocado solo recibe silencio, igual que una radio apagada.\n- **Si se conecta pero nunca responde**, la dirección CI-V de aquí debe coincidir con el menú CI-V ADDRESS de la radio. Esta entrada trae ya puesta la dirección con la que el modelo sale de fábrica.\n- **Apaga y enciende la radio** si sigue bloqueada.';
	@override String get statusStale => 'Sin respuesta';
	@override String get statusDisconnected => 'Sin conectar';
	@override String get statusConnecting => 'Conectando…';
	@override String get statusDisconnecting => 'Desconectando…';
	@override String get statusError => 'Error de conexión';
	@override String get currentRadioSettings => 'Configuración actual de la radio';
	@override String get antennaBands => 'Bandas';
	@override String get antennaType => 'Tipo de antena';
	@override String get antennaTypeRequired => 'Elige un tipo de antena';
	@override late final _Translations$settings$station$antennaTypes$es antennaTypes = _Translations$settings$station$antennaTypes$es._(_root);
	@override String get keyType => 'Tipo de manipulador';
	@override String get keyTypeRequired => 'Elige un tipo de manipulador';
	@override late final _Translations$settings$station$keyTypes$es keyTypes = _Translations$settings$station$keyTypes$es._(_root);
	@override String get softwareIntermediaries => 'Intermediarios de Software';
	@override String get otherBrands => 'Otras Marcas';
	@override String get otherEquipment => 'Otros Equipos (Antenas, Manipuladores, etc.)';
	@override String get developmentTools => 'Herramientas de Desarrollo';
	@override String get newAntenna => 'Nueva Antena';
	@override String get newKey => 'Nuevo Manipulador';
	@override String get newKeyer => 'WinKeyer (K1EL o compatible)';
	@override String get newMidiController => 'Controlador MIDI';
	@override String get newGpsReceiver => 'Receptor GPS (USB, Serie o Red)';
	@override String get newGpsd => 'gpsd (Daemon de GPS)';
	@override late final _Translations$settings$station$midi$es midi = _Translations$settings$station$midi$es._(_root);
	@override String keyViaRadio({required Object radio}) => 'Keyer CAT en ${radio}';
	@override String keyOnDevice({required Object device}) => 'Manipulador en ${device}';
	@override String get trackStationInfo => 'Registrar Información de la Estación en cada QSO';
	@override String get includeStationInfoInAdif => 'Incluir en las exportaciones ADIF';
	@override String get whatToTrack => '¿Qué registrar?';
	@override String get trackFieldRig => 'Radio';
	@override String get trackFieldPower => 'Potencia';
	@override String get watts => 'Vatios';
	@override String get trackFieldAntenna => 'Antena';
	@override String get trackFieldKey => 'Manipulador';
	@override String get placeholderConnectDelay => 'Retardo de conexión (ms)';
	@override String get placeholderConnectDelayDescription => 'Cuánto tarda el handshake simulado. Vacío o 0 conecta al instante.';
	@override String get placeholderDropAfter => 'Desconectar tras (segundos)';
	@override String get placeholderDropAfterDescription => 'Cerrar la conexión por su cuenta, para probar la reconexión. Vacío o 0 nunca desconecta.';
	@override String get placeholderFailConnect => 'Fallar siempre al conectar';
	@override String get placeholderConnectFailure => 'A este equipo se le indicó que rechazara la conexión';
	@override String get placeholderFreq => 'Frecuencia (kHz)';
	@override String get placeholderFreqDescription => 'Dónde empieza esta radio. Después indica la frecuencia a la que la aplicación la sintonice.';
	@override String get placeholderMode => 'Modo';
	@override String get placeholderModeDescription => 'El modo en el que empieza esta radio, por ej., USB, CW, FT8.';
	@override String get placeholderPower => 'Potencia (vatios)';
	@override String get placeholderPurpose => 'Usa esta radio para dejar registrado en el log qué equipo estás usando';
	@override String get placeholderReplyDelay => 'Retardo de respuesta (ms)';
	@override String get placeholderReplyDelayDescription => 'Cuánto tarda esta radio en indicar un cambio. Vacío o 0 responde de inmediato.';
	@override String get cwKeyerField => 'Keyer de CW por CAT';
	@override String get cwKeyerFieldDescription => 'Si esta radio manipula CW a partir de texto por CAT. Desactivado para un equipo que la aplicación no conoce.';
	@override String get voiceMemories => 'Memorias de voz';
	@override String get voiceMemoriesDescription => 'Cuántas memorias de voz reproduce la radio por CAT. 0 si no tiene ninguna.';
	@override String get voiceMemoriesInvalid => 'Un número entero, 0 o más';
	@override String get provides => 'Proporciona';
	@override String get providesScope => 'Visor de Espectro';
	@override String get providesKeyer => 'Keyer de CW';
	@override String get providesVoice => 'Keyer de Voz';
	@override String get providesSwitch => 'Swiche de Antenas';
	@override String get providesRotator => 'Rotor';
	@override String get providesAudioMixer => 'Mezclador de Audio';
	@override String get providesSo2rController => 'Controlador SO2R';
	@override String get providesAntenna => 'Antena';
	@override String get providesKey => 'Manipulador';
	@override String get yaesuMeterCapture => 'Capturar lecturas de medidores';
	@override String get yaesuBinaryMeterCaptureDescription => 'Lee el medidor de potencia de salida y el indicador de SWR alto de la radio mientras transmite y escribe los valores en bruto en el log. Sirve para construir la escala que Yaesu no publica: los valores no se muestran como medidores.';
	@override String get kenwoodMeterCaptureDescription => 'Lee el S-meter de la radio mientras recibe y sus medidores de potencia, SWR, COMP y ALC mientras transmite, y escribe los valores en bruto en el log. Sirve para construir las escalas que Kenwood no publica.';
	@override String get yaesuMeterCaptureDescription => 'Lee los medidores PO, SWR y ALC de la radio mientras transmite y escribe los valores en bruto en el log. Sirve para construir la escala que Yaesu no publica: los valores no se muestran como medidores.';
	@override String get telemetryInterval => 'Intervalo de lectura de medidores (ms)';
	@override String get telemetryIntervalDescription => 'Cada cuánto leer los medidores de la radio mientras transmite. Déjalo vacío para leer lo más rápido que admita esta conexión, hasta 200 ms.';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => 'Un número entero de milisegundos, de ${min} a ${max}';
	@override String get pollInterval => 'Intervalo de consulta en reposo (ms)';
	@override String pollIntervalDescription({required Object fallback}) => 'Cada cuánto pedir a la radio su frecuencia y modo mientras ninguno de los dos cambia. Déjalo vacío para usar ${fallback} ms.';
	@override String pollIntervalInvalid({required Object min, required Object max}) => 'Un número entero de milisegundos, de ${min} a ${max}';
	@override String get ratedPower => 'Potencia nominal (W)';
	@override String get ratedPowerDescription => 'Lo que entrega esta radio a plena excitación. Su programa SDR ajusta la potencia como una fracción de ese valor. Déjalo vacío para usar 100 W.';
	@override String ratedPowerInvalid({required Object max}) => 'Un número entero de vatios, de 1 a ${max}';
	@override String get advancedSettings => 'Configuración Avanzada';
	@override String get placeholderSwr => 'Lectura de SWR';
	@override String get placeholderSwrDescription => 'Lo que indica esta radio en su medidor de SWR mientras transmite. Por encima de 1,8 el panel avisa.';
	@override String get placeholderSwrInvalid => 'Un número, 1 o más';
	@override String get keyerNone => 'Ninguno';
	@override String get cwDialect => 'Dialecto de manipulación de CW';
	@override String get cwDialectDescription => 'Qué forma del comando KY acepta esta radio. Ninguno significa que no hay manipulación de CW por CAT.';
	@override String get cwDialectKenwood => 'Kenwood (KY, rellenado hasta 24)';
	@override String get cwDialectElecraft => 'Elecraft (KY texto)';
	@override String get voiceDialect => 'Dialecto del keyer de voz';
	@override String get voiceDialectDescription => 'Cómo reproduce esta radio sus memorias de voz por CAT. Ninguno significa que no hay memorias de voz por CAT. Con un dialecto y sin cantidad, se aplica la cantidad por defecto del dialecto.';
	@override String get voiceDialectPb => 'Kenwood (PB, estilo TS-590)';
	@override String get voiceDialectK4 => 'Elecraft K4 (PB y DA)';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3 (pulsaciones de teclas)';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S con KDVR3 (pulsaciones de teclas)';
	@override String get placeholderDiagnostic => 'Simulada';
	@override String get placeholderWholeNumberInvalid => 'Debe ser un número entero, 0 o más';
	@override String get placeholderFreqInvalid => 'Debe ser una frecuencia en kHz, mayor que cero';
	@override String get placeholderModeInvalid => 'Debe ser un nombre de modo, por ej., USB, CW, FT8';
	@override String get simulatedSwitchAntennas => 'Antenas';
	@override String get simulatedSwitchRadios => 'Puertos de radio';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => 'Un número entero, de ${min} a ${max}';
	@override String get switchLayout => 'Disposición';
	@override String get switchLayoutDescription => 'En qué lado del swiche están conectadas tus radios.';
	@override String get switchLayoutRequired => 'Elige cómo está cableado el swiche';
	@override String switchCommandRefused({required Object command, required Object code}) => 'El swiche rechazó "${command}" (error ${code})';
	@override String get switchBusyTransmitting => 'Ese puerto está transmitiendo: no se cambió la antena';
	@override String get switchNoAntenna => 'Ninguna';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => '${antennas} antenas, ${radios} radios';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => '${antennas} antenas, 1 radio';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 antena, ${radios} radios';
	@override String get switchCommonPort => 'Común';
	@override String get dcnAddress => 'Dirección del dispositivo';
	@override String get dcnAddressDescription => 'La dirección establecida en los interruptores DIP del módulo. Un módulo de relés coaxiales sale de fábrica con la 2.';
	@override String get dcnAddressRequired => 'Debe ser una dirección de dispositivo del 1 al 99';
	@override String switchPortLabel({required Object port}) => 'Puerto ${port}';
	@override String get switchPortAutoHint => 'sigue los datos de banda';
	@override String get switchPortTransmittingHint => 'transmitiendo: no se puede cambiar ahora';
	@override String get switchCurrentStateHeader => 'Estado Actual';
	@override String get switchCurrentStateDescription => 'En qué antena está ahora mismo cada puerto de radio. Los cambios se aplican de inmediato.';
	@override String get switchWiringHeader => 'Cableado';
	@override String get switchWiringDescription => 'Ponle a cada puerto de antena el nombre con el que lo conoces y elige cuál de tus antenas está conectada a él.';
	@override String get switchPortNamePlaceholder => 'El nombre que le das';
	@override String get switchPortAntenna => 'Antena';
	@override String get switchPortInhibitedHint => 'transmisión inhibida';
	@override String get rotatorAxes => 'Ejes';
	@override String get rotatorAxesDescription => 'Si el rotor gira solo en azimut, o también en elevación (un G-5500 o similar).';
	@override String get rotatorAxesAzimuth => 'Solo azimut';
	@override String get rotatorAxesAzimuthElevation => 'Azimut y elevación';
	@override String get rotatorAzimuthOffset => 'Desplazamiento de azimut';
	@override String get rotatorAzimuthOffsetDescription => 'Grados que se suman a lo que lee el controlador, cuando su cero no es el norte verdadero. Los giros se corrigen en consecuencia.';
	@override String get rotatorElevationOffset => 'Desplazamiento de elevación';
	@override String get rotatorAzimuthMin => 'Azimut mínimo';
	@override String get rotatorAzimuthMax => 'Azimut máximo';
	@override String get rotatorAzimuthMaxDescription => 'En los grados propios del controlador. Más de 360 para un rotor con solapamiento, que entonces toma el giro más corto.';
	@override String get rotatorElevationMin => 'Elevación mínima';
	@override String get rotatorElevationMax => 'Elevación máxima';
	@override String get rotatorElevationMaxDescription => 'En los grados propios del controlador. Más de 90 para un rotor que se da la vuelta.';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => 'Grados enteros, de ${min} a ${max}';
	@override String get rotatorLimitsInvalid => 'El límite inferior tiene que ser menor que el superior';
	@override String get rotatorPollInterval => 'Intervalo de consulta (ms)';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'Cada cuánto preguntar al rotor hacia dónde apunta. Déjalo vacío para usar ${fallback} ms.';
	@override String get rotatorAxesRequired => 'Elige en qué ejes gira el rotor';
	@override String get rotatorRefused => 'El controlador rechazó un comando. Comprueba que esté en modo GS-232.';
	@override String get buddihexStuck => 'El mástil dejó de girar antes de llegar a la última posición que se le indicó. Revisa si hay algo en su camino y luego gíralo más de 5° desde donde está para borrar este aviso.';
	@override String get buddihexCompassMissing => 'El controlador del rotor no encuentra su brújula. Revisa el cableado de la brújula a la placa del controlador.';
	@override String get buddihexCompassNotReady => 'La brújula del rotor aún no está lista. Apaga y enciende el controlador si esto no se resuelve.';
	@override String get buddihexCompassCalibration => 'La brújula del rotor no superó la comprobación de calibración al iniciar el controlador. Apaga y enciende el controlador para comprobarla de nuevo.';
	@override String get buddihexFault => 'El controlador del rotor indica un fallo en su brújula.';
	@override String get buddihexTroubleshooting => 'El controlador del rotor BuddiHex responde por WiFi, en el puerto UDP 4210:\n\n- **En su propia red WiFi**, la que crea hasta que se configura (llamada ESP- y seis letras y dígitos), su dirección es 192.168.4.1. Únete primero a esa red en este dispositivo.\n- **En tu WiFi**, una vez que la hayas ingresado en la página web del controlador, usa la dirección que le dio tu router: en su lista de dispositivos, el controlador aparece como ESP- y las mismas seis letras y dígitos.\n- **Calibra su rumbo después de cada encendido**: apunta la antena al norte verdadero y luego pulsa Calibrate North en la página web del controlador. Olvida la calibración cuando se apaga, y hasta entonces indica el rumbo magnético de la brújula.\n- **En un Mac, iPhone o iPad**, Ham2K Power Logger necesita acceso a la red local (Configuración → Privacidad y seguridad → Red local).';
	@override String rotctldRefused({required Object code}) => 'rotctld rechazó el comando (error de Hamlib ${code}).';
	@override String rotctldReadFailed({required Object code}) => 'rotctld no pudo leer hacia dónde apunta el rotor (error de Hamlib ${code}).';
	@override String rotctldPastLimits({required Object code}) => 'rotctld rechazó ese rumbo por estar fuera de los límites del rotor (error de Hamlib ${code}). Revisa los límites con los que se inició rotctld.';
	@override String rotctldTimedOut({required Object code}) => 'rotctld no recibió respuesta del rotor (error de Hamlib ${code}). Revisa la conexión del rotor con la computadora que ejecuta rotctld.';
	@override String get rotctldUnreadable => 'Algo responde en este puerto, pero no como lo hace rotctld. Revisa el host y el puerto.';
	@override String get rotctldTroubleshooting => 'Esto se conecta a un **daemon rotctld que ejecutas tú mismo**, no directamente al rotor: el backend de Hamlib habla con el controlador y es compatible con la mayoría de ellos.\n\n- **El daemon ya debe estar en ejecución**, por ej., `rotctld -m 601 -r /dev/ttyUSB0` para un GS-232A. Busca el número de modelo de tu controlador con `rotctl -l`.\n- **Desde otra máquina**, permite el puerto 4533 en el firewall de esa máquina. rotctld escucha en todas las direcciones, a menos que se inicie con `-T`.\n- **El puerto** es 4533, a menos que hayas iniciado el daemon con `-t`.\n- **PstRotator** también responde, con **Gpredict** seleccionado como su tracker y Tracking activado.\n- Los giros solo llegan hasta los límites que impone rotctld, que él mismo indica: establécelos con `-C min_az=…,max_az=…` al iniciarlo. Los desplazamientos de aquí son para un controlador cuyo cero no es el norte verdadero.';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} dispositivo',
		other: '${count} dispositivos',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => 'Buscando satélites';
	@override String gpsSearchingWith({required Object satellites}) => 'Buscando · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} satélite',
		other: '${count} satélites',
	);
	@override String get everywareUser => 'Usuario';
	@override String get everywareUserDescription => 'Solo cuando el servidor pide iniciar sesión. Si no, déjalo vacío.';
	@override String get everywarePassword => 'Contraseña';
	@override String get everywareNeedsLogin => 'Este servidor pide usuario y contraseña.';
	@override String get everywareLoginRefused => 'El servidor rechazó este usuario y contraseña.';
	@override String get everywareServerOffline => 'Conecta primero su servidor Everyware.';
	@override String get everywareRotorUnreachable => 'El servidor no puede comunicarse con el controlador de este rotor.';
	@override String get everywareDeviceGone => 'El servidor ya no tiene este dispositivo.';
	@override String get everywareNoDirectionOpen => 'Otro swiche bloquea todas las direcciones.';
	@override String everywarePositionLocked({required Object position}) => 'Otro swiche bloquea ${position}.';
	@override String get everywareDevicesHeader => 'Dispositivos';
	@override String get everywareDevicesDescription => 'Cada uno que actives pasa a ser un equipo propio, en esta lista y en todos los paneles. Al desactivarlo, se elimina.';
	@override String get everywareDevicesDisconnected => 'Conéctate para ver los rotores y swiches de este servidor.';
	@override String get everywareDevicesLastSeen => 'No conectado: estos son los que tenía el servidor la última vez que se conectó.';
	@override String get everywareKindRotor => 'Rotor';
	@override String get everywareKindSwitch => 'Swiche';
	@override String get everywareKindMap => 'Swiche direccional';
	@override String get everywareKindBand => 'Swiche de bandas';
	@override String get everywareKindBank => 'Banco de interruptores de encendido/apagado, aún no compatible';
	@override String get everywareKindStack => 'Stack, aún no compatible';
	@override String get everywareFollowHeader => 'Conmutación Automática';
	@override String get everywareFollowRadio => 'Sigue a';
	@override String get everywareFollowRadioA => 'Radio A';
	@override String get everywareFollowRadioB => 'Radio B (SO2R)';
	@override String get everywareFollowBand => 'Seguir la banda de la radio';
	@override String get everywareFollowBandDescription => 'Elige la posición que cubre la frecuencia de la radio principal cada vez que cambia. Los demás que comparten la estación también ven el cambio.';
	@override String get everywareFollowBearing => 'Apuntar hacia la estación que se está trabajando';
	@override String get everywareFollowBearingDescription => 'Elige la dirección más cercana a la estación del campo de indicativo cada vez que cambia. Los demás que comparten la estación también ven el cambio.';
	@override String get everywareTroubleshooting => 'Esto se conecta a un **servidor GH Everyware**, el programa que comparte por la red los rotores y swiches Green Heron de una estación.\n\n- **El puerto** es el 17220, salvo que el servidor se haya configurado en otro. Desde fuera de la red de la estación, el router debe redirigir ese puerto a la computadora del servidor.\n- **Usuario y contraseña** solo cuando el servidor tiene activada la autenticación de usuarios. Si no, deja ambos vacíos.\n- **El servidor admite un número limitado de clientes**, cuatro salvo que se configure otra cosa. Cuando esté lleno, cierra otro cliente y vuelve a conectarte.\n- Una vez conectado, marca los rotores y swiches que quieras en **Dispositivos**. Cada uno pasa a ser un equipo propio, en esta lista y en todos los paneles.\n- **Otros operadores pueden compartir la estación.** Girar un rotor o conmutar una antena aquí lo mueve para todos.';
	@override String get pstRotatorTroubleshooting => 'PstRotator solo responde una vez que está configurado para ello; si no, no dice absolutamente nada:\n\n- **Activa UDP Control** en el menú Setup de PstRotator.\n- **Usa el mismo puerto**: Communication → UDP Control Port, 12000 salvo que se haya cambiado. PstRotator responde en el puerto siguiente (12001), que tiene que estar libre en este dispositivo.\n- **Conecta PstRotator a su controlador.** Hasta que lo esté, no responde nada por UDP.\n- **Permítelo en el firewall** del PC que ejecuta PstRotator, y en este dispositivo, que escucha las respuestas.\n- **En un Mac, iPhone o iPad**, Ham2K Power Logger necesita acceso a la red local (Configuración → Privacidad y seguridad → Red local).';
	@override String rotatorCurrentStateHeader({required Object position}) => 'Estado Actual: ${position}';
	@override String get rotatorDisconnected => 'desconectado';
	@override String rotatorAzimuthReading({required Object degrees}) => '${degrees}° de azimut';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '${degrees}° az';
	@override String rotatorElevationReading({required Object degrees}) => '${degrees}° de elevación';
	@override String rotatorElevationReadingShort({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNoReading => 'Esperando a que el controlador indique su posición…';
	@override String get rotatorNotResponding => 'no responde';
	@override String rotatorHeldAtLimit({required Object heading}) => 'Girando hacia ${heading}, hasta donde lo permiten los límites de este rotor';
	@override String get rotatorTargetAzimuth => 'Girar a azimut';
	@override String get rotatorTargetAzimuthShort => 'Girar a az';
	@override String get rotatorTargetElevation => 'Girar a elevación';
	@override String get rotatorTargetElevationShort => 'Girar a el';
	@override String get rotatorAzimuthInvalid => 'Debe ser de 0 a 360';
	@override String get rotatorElevationInvalid => 'Debe ser de 0 a 180';
	@override String get rotatorTurn => 'Girar';
	@override String get rotatorStop => 'Detener';
	@override String get amplifierDisconnected => 'Desconectado';
	@override String get amplifierOperate => 'Operar';
	@override String get amplifierStandby => 'En espera';
	@override String amplifierAntenna({required Object port}) => 'Ant ${port}';
	@override String get amplifierLevelLow => 'Baja';
	@override String get amplifierLevelMid => 'Media';
	@override String get amplifierLevelHigh => 'Alta';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W, SWR ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => 'sin banda';
	@override String amplifierAlarmLine({required Object alarm}) => 'Alarma: ${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model}: ${reading}';
	@override String get amplifierOff => 'Apagado, o no responde';
	@override String get amplifierWaiting => 'Esperando a que el amplificador informe su estado…';
	@override String get amplifierHeldOn => 'Esta computadora lo mantiene encendido. Mientras dure, su propio interruptor no puede apagarlo: usa Apagar.';
	@override String get amplifierKeyOperate => 'Operar';
	@override String get amplifierKeyStandby => 'En espera';
	@override String get amplifierKeyTune => 'Sintonizar';
	@override String get amplifierKeyAntenna => 'Antena';
	@override String get amplifierKeyInput => 'Entrada';
	@override String get amplifierKeyLevel => 'Nivel de Potencia';
	@override String get amplifierKeyBandDown => 'Bajar Banda';
	@override String get amplifierKeyBandUp => 'Subir Banda';
	@override String get amplifierPowerOn => 'Encender';
	@override String get amplifierPowerOff => 'Apagar';
	@override String get amplifierPowerUnsupported => 'Esta conexión no puede encender el amplificador. Hace falta la línea DTR del puerto propio del amplificador, en una computadora.';
	@override String get amplifierPowerFailed => 'El puerto no permitió cambiar su línea DTR.';
	@override String get amplifierPowerDisconnected => 'No conectado, así que no se envió nada al amplificador.';
	@override late final _Translations$settings$station$amplifierWarnings$es amplifierWarnings = _Translations$settings$station$amplifierWarnings$es._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$es amplifierAlarms = _Translations$settings$station$amplifierAlarms$es._(_root);
	@override String get configUnreadable => 'No se pudo leer la configuración guardada de esta radio. Abre su configuración y vuelve a ingresarla, o elimínala y agrégala de nuevo.';
	@override String get serialUnavailableHere => 'Los puertos serie no están disponibles en iPhone o iPad. Conecta esta radio por Bluetooth o por la red.';
	@override String get transportUnavailableHere => 'La conexión de esta radio no está disponible en este dispositivo.';
	@override String get autoConnectHeld => 'Esta aplicación dejó de responder la última vez que se conectó a esta radio, así que esta vez no se conectó por su cuenta. Pulsa Conectar para intentarlo de nuevo.';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$es extends Translations$settings$offlineData$en {
	_Translations$settings$offlineData$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Datos Offline';
	@override String get noFiles => 'No hay archivos de datos';
	@override String get noFilesDescription => 'Habilita extensiones de actividades o de búsqueda para descargar aquí sus datos offline.';
	@override String get refresh => 'Actualizar';
	@override String get refreshing => 'Actualizando…';
	@override String get updateAll => 'Actualizar Todo';
	@override String get updatingAll => 'Actualizando todos los archivos de datos…';
	@override String get neverDownloaded => 'Nunca descargado';
	@override String get updatedJustNow => 'Actualizado hace un momento';
	@override String updatedDaysAgo({required Object days}) => 'Actualizado hace ${days}d';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => 'Actualizado hace ${days}d ${hours}h';
	@override String updatedHoursAgo({required Object hours}) => 'Actualizado hace ${hours}h';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => 'Actualizado hace ${hours}h ${minutes}m';
	@override String updatedMinutesAgo({required Object minutes}) => 'Actualizado hace ${minutes}m';
	@override String lastDownloadRefused({required Object imported, required Object existing}) => 'La última descarga traía solo ${imported} de ${existing} registros y no se usó. Actualiza para aceptarla.';
	@override String get extensionsSection => 'Extensiones';
}

// Path: settings.profiles
class _Translations$settings$profiles$es extends Translations$settings$profiles$en {
	_Translations$settings$profiles$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get notSet => 'Sin establecer';
	@override String get personalInfo => 'Información Personal';
	@override String get personalInfoNote => 'Esto puede incluirse en los logs generados cuando sea relevante para los envíos';
	@override String get name => 'Nombre';
	@override String get email => 'Correo Electrónico';
	@override String get club => 'Club';
	@override String get arrlSection => 'Sección ARRL';
	@override String get racSection => 'Sección RAC';
	@override String get section => 'Sección';
}

// Path: settings.search
class _Translations$settings$search$es extends Translations$settings$search$en {
	_Translations$settings$search$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get clear => 'Borrar';
	@override String get hint => 'Buscar preferencias';
}

// Path: settings.developer
class _Translations$settings$developer$es extends Translations$settings$developer$en {
	_Translations$settings$developer$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => 'Habilitar advertencias de desarrollador, logs de depuración y herramientas.';
	@override String get experiments => 'Experimentos';
	@override String get showIdleMetrics => 'Mostrar métricas de inactividad';
	@override String get showIdleMetricsDescription => 'Mostrar en la barra de estado cuánto tiempo estuvo inactivo el motor de extensiones durante el último segundo. Tócalo para ver los promedios de 10 y 60 segundos.';
	@override String idleMetricsReadout({required Object percent}) => '${percent}% inactivo';
	@override String get idleMetricsAverages => 'Inactividad prom.:';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}s ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} habilitado',
		other: '${count} habilitados',
	);
	@override String get patchTrack => 'Track de Code Push';
	@override String get patchTrackDescription => 'Qué track de code push OTA sigue este dispositivo. Los tracks más arriesgados reciben las correcciones antes, pero menos probadas. Los code push se aplican en el próximo reinicio.';
	@override String get trackStable => 'Estable';
	@override String get trackUnstable => 'Inestable';
	@override String get trackBleeding => 'Bleeding';
	@override String checkingTrack({required Object track}) => 'Buscando un code push en "${track}"…';
	@override String get patchDownloaded => 'Code push descargado: reinicia la aplicación para aplicarlo.';
	@override String noNewPatch({required Object track}) => 'No hay ningún code push nuevo en "${track}".';
	@override String get noPatchInstalled => 'No hay ningún code push instalado: se está ejecutando el binario de la versión publicada.';
	@override String runningPatch({required Object patch}) => 'Ejecutando el code push #${patch}.';
	@override String get deepLinks => 'Enlaces profundos';
	@override String get registerUrlSchemes => 'Registrar esquemas de URL';
	@override String get registerUrlSchemesDescription => 'Permitir que los enlaces com.ham2k:// abran esta copia de la aplicación';
	@override String get registerUrlSchemesDone => 'Esta copia ahora abre los enlaces com.ham2k://';
	@override String registerUrlSchemesFailed({required Object error}) => 'No se pudo registrar: ${error}';
	@override String get diagnostics => 'Diagnóstico';
	@override String get importExport => 'Importar / Exportar';
	@override String get systemInformation => 'Información del Sistema';
	@override String get appVersion => 'Versión de la Aplicación';
	@override String get dataFolder => 'Carpeta de Datos';
	@override String get worktree => 'Worktree';
	@override String get launchedAt => 'Iniciada';
	@override String get loading => '(cargando…)';
	@override String get panelLoadFailed => 'No se pudo cargar este panel de configuración.';
	@override String get extDevServer => 'Servidor de Desarrollo de Extensiones';
	@override String get extensionSettings => 'Configuración de Extensiones';
	@override String get extDevServerDescription => 'Cargar extensiones desde un servidor de desarrollo en tu red, y recargarlas cada vez que guardas.';
	@override String get extDevServerAddress => 'Dirección del servidor';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => 'Conectar';
	@override String get extDevServerDisconnect => 'Desconectar';
	@override String get extDevServerConnecting => 'Conectando…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Sirviendo ${count} extensión: ${keys}',
		other: 'Sirviendo ${count} extensiones: ${keys}',
	);
	@override String get extDevServerDisconnected => 'No conectado';
	@override String extDevServerLastReload({required Object key, required Object time}) => 'Última recarga: ${key} a las ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} extensión con errores de compilación',
		other: '${count} extensiones con errores de compilación',
	);
	@override String extDevServerRefused({required Object reasons}) => 'Sin cargar desde el servidor: ${reasons}';
	@override String get extDevLink => 'Herramientas de desarrollo en esta computadora';
	@override String extDevLinkListening({required Object port}) => 'h2kext-dev, ejecutado en la carpeta de una extensión, pide aquí que se cargue (puerto ${port}).';
	@override String get extDevLinkStarting => 'Preparándose para escuchar a las herramientas de desarrollo…';
	@override String extDevLinkUnavailable({required Object ports}) => 'Las herramientas de desarrollo no pueden comunicarse con esta aplicación: los puertos ${ports} están todos ocupados.';
	@override String extDevLinkPortTaken({required Object port}) => 'Las herramientas de desarrollo no pueden comunicarse con esta aplicación: el puerto ${port} está ocupado.';
	@override String extDevLinkFailed({required Object error}) => 'Las herramientas de desarrollo no pueden comunicarse con esta aplicación: ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => '¿Ejecutar una extensión desde ${tool}?';
	@override String extDevLinkBody({required Object tool, required Object keys, required Object dir}) => '${tool} pide cargar ${keys} desde ${dir}, y recargarla cada vez que guardas.';
	@override String get extDevLinkWarning => 'Se ejecuta hasta que la aplicación se cierre, con todo lo que puede hacer una extensión instalada. Permítelo solo si lo iniciaste tú mismo.';
	@override String get extDevLinkAllow => 'Permitir';
	@override String get extDevLinkDeny => 'No Permitir';
	@override String get catalog => 'Catálogo de Extensiones';
	@override String get catalogSearchTracks => 'Tracks de Búsqueda del Catálogo';
	@override String get catalogSearchStable => 'Solo Estables';
	@override String get catalogSearchUnstable => 'Inestables o mejores';
	@override String get catalogSearchBleeding => 'Bleeding o mejores';
}

// Path: settings.about
class _Translations$settings$about$es extends Translations$settings$about$en {
	_Translations$settings$about$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get notices => 'Avisos y Mensajes';
	@override String get noticesDescription => 'Anuncios y mensajes de estado';
	@override String get releaseNotes => 'Notas de la Versión';
	@override String get copiedVersion => 'Detalles de la versión copiados al portapapeles';
	@override String get credits => 'Créditos';
	@override String get creditsDescription => 'Las personas que hacen esta aplicación';
}

// Path: settings.credits
class _Translations$settings$credits$es extends Translations$settings$credits$en {
	_Translations$settings$credits$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Créditos';
	@override String createdBy({required Object callsign}) => 'Creado por ${callsign}';
	@override String openSource({required Object app}) => '${app} es Open Source';
	@override String get checkOutCode => '¡Echa un vistazo al código y contribuye en GitHub!';
	@override String get teamPoLo => 'Equipo PoLo';
	@override String get creator => 'Creador, Desarrollador Principal y Novio de la madrina';
	@override String get developer => 'Desarrollador';
	@override String get leadSupport => 'Soporte Principal y Documentación';
	@override String get moreContributors => 'Otros contribuidores';
	@override String codeContributor({required Object contributions}) => 'Código: ${contributions}';
	@override String get documentation => 'Documentación';
}

// Path: settings.panels
class _Translations$settings$panels$es extends Translations$settings$panels$en {
	_Translations$settings$panels$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Preferencias de la Aplicación';
	@override String get settingsDescription => 'Haz que la aplicación funcione como tú quieras';
	@override String get commonSettings => 'Preferencias Comunes';
	@override String get syncDescription => 'Respalda y sincroniza tus logs entre dispositivos';
	@override String get accountsDescription => 'Credenciales de servicios, datos offline y más';
	@override String get extensions => 'Extensiones y Funcionalidades';
	@override String get extensionsDescription => 'Actividades, Concursos, Paneles del Tablero y más funcionalidades';
	@override String get profilesDescription => 'Indicativo del operador y perfil de la estación';
	@override String get stationProfiles => 'Perfiles de Estación';
	@override String get developerSettings => 'Configuración de Desarrollador';
	@override String get developerSettingsDescription => 'Herramientas de depuración y desarrollo';
	@override String get about => 'Acerca de';
	@override String get aboutDescription => 'Versión, créditos e información legal';
	@override String get unavailableTitle => 'Parte de la configuración no está disponible';
	@override String get unavailableText => 'El motor de extensiones no pudo iniciarse, así que falta la configuración que aportan las extensiones.';
	@override String get station => 'Configuración de Estación';
	@override String get stationDescription => 'Control CAT y más opciones';
	@override String get peers => 'Otros Dispositivos';
	@override String get peersDescription => 'Conéctate con otros dispositivos cercanos';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$es extends Translations$settings$gridPrecisionOpts$en {
	_Translations$settings$gridPrecisionOpts$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get six => '6 dígitos (FN31pr)';
	@override String get eight => '8 dígitos (FN31pr55)';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$es extends Translations$settings$gridPrecisionDescription$en {
	_Translations$settings$gridPrecisionDescription$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get six => '6 dígitos';
	@override String get eight => '8 dígitos';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$es extends Translations$settings$systemLists$en {
	_Translations$settings$systemLists$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => 'Radio Actual';
	@override String radioForPosition({required Object position}) => 'Radio para la Posición ${position}';
	@override String get currentRadioPhrase => 'la radio principal configurada';
	@override String radioForPositionPhrase({required Object position}) => 'la radio seleccionada para la posición ${position}';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$es extends Translations$themes$modeFixed$en {
	_Translations$themes$modeFixed$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get light => 'Este tema está siempre en Modo Claro';
	@override String get dark => 'Este tema está siempre en Modo Oscuro';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$es extends Translations$keyboardShortcuts$sets$en {
	_Translations$keyboardShortcuts$sets$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => 'Conjunto de Atajos';
	@override String get title => 'Conjuntos de Atajos de Teclado';
	@override String get manage => 'Gestionar Conjuntos de Atajos…';
	@override String get appDefaults => 'Atajos por Defecto';
	@override String get carriedName => 'Mis Atajos';
	@override String get appDefaultsLocked => 'Atajos por Defecto son las teclas propias de la aplicación. Para cambiarlas, duplica Atajos por Defecto en Gestionar Conjuntos de Atajos… y usa la copia.';
	@override String get fileLabel => 'Atajos de teclado de Ham2K';
	@override String get fileStem => 'Atajos de Teclado';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$es extends Translations$keyboardShortcuts$command$en {
	_Translations$keyboardShortcuts$command$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'Abrir el diálogo de comandos';
	@override String get toggleTheme => 'Cambiar entre claro y oscuro';
	@override String get toggleLanguage => 'Cambiar entre inglés y español';
	@override String get fontScaleUp => 'Texto más grande';
	@override String get fontScaleDown => 'Texto más pequeño';
	@override String get fontScaleReset => 'Tamaño de texto normal';
	@override String get densityLooser => 'Diseño más amplio';
	@override String get densityDenser => 'Diseño más compacto';
	@override String get densityAuto => 'Densidad de diseño automática';
	@override String get find => 'Buscar en el log';
	@override String keyerMessage({required Object n}) => 'Enviar mensaje ${n}';
	@override String get keyboardMode => 'Activar o desactivar el modo teclado';
	@override String get stopKeying => 'Detener el envío';
	@override String get toggleStyle => 'Cambiar entre Run y S&P';
	@override String get ptt => 'Pulsar para hablar (PTT)';
	@override String get so2rStereo => 'SO2R: escuchar ambas radios, o solo la que tiene el foco';
	@override String get wipe => 'Borrar el contacto que se está registrando';
	@override String get nextSuggestion => 'Siguiente indicativo sugerido';
	@override String get previousSuggestion => 'Indicativo sugerido anterior';
	@override String get vfoFineUp => 'Subir el VFO un paso fino';
	@override String get vfoFineDown => 'Bajar el VFO un paso fino';
	@override String get vfoCoarseUp => 'Subir el VFO un paso grueso';
	@override String get vfoCoarseDown => 'Bajar el VFO un paso grueso';
	@override String get spotsNext => 'Siguiente spot hacia arriba en la banda';
	@override String get spotsPrevious => 'Siguiente spot hacia abajo en la banda';
	@override String get spotsNextMult => 'Siguiente multiplicador nuevo hacia arriba en la banda';
	@override String get spotsPreviousMult => 'Siguiente multiplicador nuevo hacia abajo en la banda';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$es extends Translations$keyboardShortcuts$fixed$en {
	_Translations$keyboardShortcuts$fixed$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'Escribir indicativos';
	@override String get escape => 'Detener el envío, retroceder un paso o cerrar';
	@override String get enter => 'Registrar el contacto';
	@override String get space => 'Siguiente campo';
	@override String get tab => 'Campo siguiente o anterior';
	@override String get arrows => 'Moverse entre campos, controles y el log';
	@override String get walk => 'Recorrer el log por páginas, o ir a sus extremos';
	@override String get undo => 'Deshacer un borrado o una eliminación';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$es extends Translations$keyboardShortcuts$editor$en {
	_Translations$keyboardShortcuts$editor$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'Agregar Atajo';
	@override String get listening => 'Pulsa las teclas del atajo…';
	@override String get listeningHint => 'Esc deja de escuchar';
	@override String get addMidi => 'Agregar Control MIDI';
	@override String get listeningMidi => 'Pulsa un botón de tu controlador MIDI…';
	@override String get midiNoController => 'No hay ningún controlador MIDI conectado. Agrega uno en Configuración de Estación.';
	@override String midiMappedInController({required Object controller}) => 'Ese control está asignado en la configuración propia de ${controller}, que tiene prioridad sobre un atajo.';
	@override String get midiAlready => 'Ese control ya está aquí.';
	@override String midiMoves({required Object command}) => 'Activaba ${command}; al guardar se mueve aquí.';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => 'Agregar';
	@override String refusedFixed({required Object keys}) => '${keys} pertenece a los campos de logging o a un diálogo, y no se puede cambiar.';
	@override String refusedCallsign({required Object keys}) => 'Con ${keys} se escriben los indicativos. Mantén pulsado Cmd, Ctrl o Alt junto con ella.';
	@override String reserved({required Object keys}) => 'El sistema puede capturar ${keys} antes de que la aplicación la reciba.';
	@override String callField({required Object keys}) => '${keys} también se escribe en el campo de indicativo, para los comandos de hora y las etiquetas de banda. Si la asignas, el atajo tiene prioridad allí.';
	@override String already({required Object keys}) => '${keys} ya es una de las teclas de este comando.';
	@override String takeIt({required Object keys, required Object command}) => 'Quitarle ${keys} a “${command}”';
	@override String get resetDefault => 'Restablecer por Defecto';
	@override String get remove => 'Eliminar';
	@override String get commandLabel => 'Comando';
	@override String get commandHint => 'Ingresa cualquier comando válido, o varios comandos separados por ";"';
	@override String get removeCommand => 'Eliminar Comando';
	@override String commandUnknown({required Object text}) => 'Ningún comando coincide con “${text}”';
	@override String get noShortcuts => 'Aún sin tecla';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$es extends Translations$keyboardShortcuts$file$en {
	_Translations$keyboardShortcuts$file$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'Importar Atajos';
	@override String writtenOn({required Object platform}) => 'Escrito en ${platform}.';
	@override String get writtenOnUnknown => 'El archivo no indica en qué teclado se escribió.';
	@override String get translate => '¿A qué debe corresponder cada una de estas teclas en este teclado?';
	@override String get leaveOut => 'Omitir esos atajos';
	@override String unknown({required Object commands}) => 'Desconocidos en esta versión, así que se omiten: ${commands}';
	@override String unreadableChords({required Object chords}) => 'No son atajos, así que se omiten: ${chords}';
	@override String refusedChords({required Object chords}) => 'Teclas que la aplicación se reserva, así que se omiten: ${chords}';
	@override String conflicts({required Object keys}) => 'Asignadas a más de un comando tras la importación: ${keys}';
	@override String get importAction => 'Importar';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$es extends Translations$keyboardShortcuts$modifier$en {
	_Translations$keyboardShortcuts$modifier$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Comando';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$es extends Translations$keyboardShortcuts$platform$en {
	_Translations$keyboardShortcuts$platform$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$es extends Translations$sharedOperations$proposed$en {
	_Translations$sharedOperations$proposed$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => 'Los miembros conservaron ${title} mientras tus dispositivos estaban ausentes';
	@override String get keptAny => 'Los miembros conservaron una de tus operaciones compartidas mientras tus dispositivos estaban ausentes';
	@override String get review => 'Revisar';
	@override String get title => 'Lo que conservaron los miembros';
	@override String get body => 'Mientras tus dispositivos estaban ausentes, los dispositivos de los miembros conservaron esta operación compartida. Acepta para agregarla a tus logs con todo lo que conservaron.';
	@override String station({required Object call}) => 'Estación: ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${count} contacto',
		other: '${count} contactos',
	);
	@override String members({required Object calls}) => 'Conservada por ${calls}';
	@override String get accept => 'Aceptar';
	@override String get unreadable => 'No se pudo leer lo que conservaron los miembros. Inténtalo de nuevo más tarde';
	@override String get gone => 'Ya no hay nada pendiente para esta operación';
	@override String get notTaken => 'No se pudo agregar esta operación a tus logs';
	@override String get noRecord => 'Los miembros conservaron contactos, pero no la operación en sí. Inténtalo de nuevo cuando hayan sincronizado';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$es extends Translations$sharedOperations$ended$en {
	_Translations$sharedOperations$ended$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => '${title} terminó. ¿Conservar una copia en tus logs?';
	@override String get offerAny => 'Una operación compartida terminó. ¿Conservar una copia en tus logs?';
	@override String get keep => 'Conservar una copia';
	@override String get noThanks => 'No, gracias';
	@override String notKept({required Object title}) => 'No se pudo conservar una copia de ${title}. ¿Intentarlo de nuevo?';
	@override String get untitled => 'una operación compartida';
	@override String purgedEnded({required Object title}) => 'Se eliminó ${title} de este dispositivo: dejó de compartirse';
	@override String purgedRemoved({required Object title}) => 'Se eliminó ${title} de este dispositivo: te eliminaron de ella';
	@override String purgedLeft({required Object title}) => 'Se eliminó ${title} de este dispositivo: saliste de ella';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$es extends Translations$sharedOperations$refused$en {
	_Translations$sharedOperations$refused$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cambio no guardado';
	@override String get sharingEnded => 'Esta operación compartida terminó. Puedes seguir consultándola, pero no cambiarla';
	@override String get notAdmitted => 'Este dispositivo no participa en esta operación compartida en este momento, así que no puede cambiarla';
	@override String get noMaker => 'La sincronización debe estar activada y conectada a tu cuenta para registrar contactos en esta operación compartida';
	@override String get viewOnly => 'Puedes ver esta operación compartida, pero no registrar contactos en ella';
	@override String get notOwnContact => 'En esta operación compartida, solo puedes cambiar los contactos que registró este dispositivo';
	@override String get needsManage => 'Solo el propietario o un administrador de esta operación compartida puede cambiar eso';
	@override String get needsOwner => 'Solo el propietario de esta operación compartida puede cambiar eso';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$es extends Translations$wrapped$footer$en {
	_Translations$wrapped$footer$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call} en';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$es extends Translations$wrapped$intro$en {
	_Translations$wrapped$intro$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Tu';
	@override String get onTheAir => 'al aire';
	@override String counting({required Object percent}) => 'Sintonizando… ${percent}%';
	@override String get error => 'No se pudo leer tu log';
	@override String notEnough({required Object count, required Object year}) => 'Wrapped necesita ${count} QSOs en ${year}';
	@override String get swipe => '¡Desliza hacia arriba para desenvolver tu año!';
	@override String get swipeDesktop => '¡Desplázate hacia abajo para desenvolver tu año!';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$es extends Translations$wrapped$totals$en {
	_Translations$wrapped$totals$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Este año registraste';
	@override String get qsos => 'QSOs';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'en ${fmtCount} operación',
		other: 'en ${fmtCount} operaciones',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'en ${fmtCount} día',
		other: 'en ${fmtCount} días distintos',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'a lo largo de una hora al aire',
		other: 'a lo largo de ${fmtCount} horas al aire',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'a lo largo de un minuto al aire',
		other: 'a lo largo de ${fmtCount} minutos al aire',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${fmtCount} minuto',
		other: '${fmtCount} minutos',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${fmtCount} hora',
		other: '${fmtCount} horas',
	);
	@override String every({required Object every}) => 'Eso es un QSO cada ${every},';
	@override String get allYear => 'durante todo el año.';
}

// Path: wrapped.bandsModes
class _Translations$wrapped$bandsModes$es extends Translations$wrapped$bandsModes$en {
	_Translations$wrapped$bandsModes$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Tu hogar en el dial fue';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${freq} · ${fmtCount} QSO',
		other: '${freq} · ${fmtCount} QSOs',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${fmtCount} QSO en CW te convierte en',
		other: '${fmtCount} QSOs en CW te convierten en',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${fmtCount} QSO en fonía te convierte en',
		other: '${fmtCount} QSOs en fonía te convierten en',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${fmtCount} QSO digital te convierte en',
		other: '${fmtCount} QSOs digitales te convierten en',
	);
	@override String get cwPersona => 'un conocedor de CW';
	@override String get phonePersona => 'una voz de las ondas';
	@override String get dataPersona => 'un susurrador digital';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$es extends Translations$wrapped$activations$en {
	_Translations$wrapped$activations$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Saliste y activaste';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'en ${fmtCount} activación ${program} completa',
		other: 'en ${fmtCount} activaciones ${program} completas',
	);
	@override String get favorite => 'Tu lugar favorito';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${fmtCount} activación',
		other: '${fmtCount} activaciones',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$es extends Translations$wrapped$hunting$en {
	_Translations$wrapped$hunting$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Desde el otro lado, cazaste';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'en ${fmtCount} QSO ${program}',
		other: 'en ${fmtCount} QSOs ${program}',
	);
	@override String get favorite => 'Adonde volviste una y otra vez';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSOs',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$es extends Translations$wrapped$programs$en {
	_Translations$wrapped$programs$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'parque',
		other: 'parques',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'cumbre',
		other: 'cumbres',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'reserva natural',
		other: 'reservas naturales',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'cumbre',
		other: 'cumbres',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'búnker',
		other: 'búnkeres',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'faro',
		other: 'faros',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'faro',
		other: 'faros',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'castillo',
		other: 'castillos',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'castillo',
		other: 'castillos',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'castillo',
		other: 'castillos',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'lago',
		other: 'lagos',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'silo',
		other: 'silos',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'torre',
		other: 'torres',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'molino',
		other: 'molinos',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'lugar',
		other: 'lugares',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'gmina',
		other: 'gminas',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'referencia',
		other: 'referencias',
	);
}

// Path: wrapped.people
class _Translations$wrapped$people$es extends Translations$wrapped$people$en {
	_Translations$wrapped$people$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Trabajaste';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'estación distinta',
		other: 'estaciones distintas',
	);
	@override String once({required Object fmtCount}) => '${fmtCount} de ellas solo una vez';
	@override String get bestie => 'Tu mejor amigo al aire';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${fmtCount} QSO juntos',
		other: '${fmtCount} QSOs juntos',
	);
	@override String get regulars => 'También en tu marcación rápida';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSOs',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$es extends Translations$wrapped$dxcc$en {
	_Translations$wrapped$dxcc$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Tus señales llegaron a';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'entidad DXCC',
		other: 'entidades DXCC',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'en ${fmtCount} continente',
		other: 'en ${fmtCount} continentes',
	);
	@override String newToLog({required Object fmtCount}) => '${fmtCount} nuevas en tu log';
	@override String andMore({required Object fmtCount}) => 'y ${fmtCount} más';
	@override String get mostWorked => 'Las más trabajadas';
}

// Path: wrapped.map
class _Translations$wrapped$map$es extends Translations$wrapped$map$en {
	_Translations$wrapped$map$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Adonde llegaron tus QSOs';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'cuadrícula',
		other: 'cuadrículas',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'en ${fmtCount} campo Maidenhead',
		other: 'en ${fmtCount} campos Maidenhead',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'y operaste desde ${fmtCount} cuadrícula',
		other: 'y operaste desde ${fmtCount} cuadrículas',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$es extends Translations$wrapped$distance$en {
	_Translations$wrapped$distance$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Tus señales recorrieron';
	@override String get km => 'kilómetros';
	@override String get miles => 'millas';
	@override String moon({required Object fmtCount}) => 'Eso equivale a ${fmtCount} viajes a la Luna';
	@override String laps({required Object fmtCount}) => 'Eso equivale a ${fmtCount} vueltas a la Tierra';
	@override String partLap({required Object percent}) => 'Eso equivale al ${percent}% de una vuelta a la Tierra';
	@override String get longest => 'Tu QSO más lejano llegó a';
}

// Path: wrapped.time
class _Translations$wrapped$time$es extends Translations$wrapped$time$en {
	_Translations$wrapped$time$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Tus horas de operación dicen';
	@override String get nightOwl => 'Búho Nocturno';
	@override String get nightOwlLine => 'Las bandas mejoran al caer la noche';
	@override String get earlyBird => 'Patrulla del Amanecer';
	@override String get earlyBirdLine => 'Al aire antes del desayuno';
	@override String get lunchBreak => 'Operador de la Hora del Almuerzo';
	@override String get lunchBreakLine => 'Sándwich en una mano, micrófono en la otra';
	@override String get weekendWarrior => 'Guerrero de Fin de Semana';
	@override String get weekendWarriorLine => 'Los sábados y domingos son de la radio';
	@override String get anytime => 'Operador a Cualquier Hora';
	@override String get anytimeLine => 'Cualquier hora es buena para la radio';
	@override String bestHour({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Mejor hora: ${fmtCount} QSO, ${date} a las ${time}',
		other: 'Mejor hora: ${fmtCount} QSOs, ${date} a las ${time}',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Día más activo: ${date}, ${fmtCount} QSO',
		other: 'Día más activo: ${date}, ${fmtCount} QSOs',
	);
}

// Path: wrapped.endings
class _Translations$wrapped$endings$es extends Translations$wrapped$endings$en {
	_Translations$wrapped$endings$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Trabajaste indicativos terminados en';
	@override String get kickerAll => 'Indicativos terminados en todas las letras,';
	@override String get aToZ => 'de la A a la Z';
	@override String ofLetters({required Object total}) => 'de ${total} letras';
	@override String get all => 'Todas y cada una.';
	@override String missing({required Object letters}) => 'Aún faltan: ${letters}';
	@override String missingCount({required Object fmtCount}) => '${fmtCount} letras aún por encontrar';
	@override String get nextYear => 'Algo que cazar el próximo año';
}

// Path: wrapped.support
class _Translations$wrapped$support$es extends Translations$wrapped$support$en {
	_Translations$wrapped$support$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => 'Queremos darte las';
	@override String get thankYou => 'Gracias';
	@override String get trusting => '¡por confiarle a Ham2K todos esos QSOs!';
	@override String isSupporter({required Object year}) => '¡y gracias por apoyar a Ham2K en ${year}!';
	@override String get moreHelp => 'Pero siempre nos viene bien más ayuda para mantener este proyecto en marcha.';
	@override String get isSubscriber => '¡y gracias por tu suscripción!';
	@override String badgeToo({required Object year}) => '¿Quieres también la insignia de ${year}?';
	@override String lastChance({required Object year}) => 'Esta es tu última oportunidad de conseguir la insignia de ${year}';
	@override String get openSource => 'Esta aplicación es gratuita y Open Source.';
	@override String get relyOnYou => '¡Dependemos del apoyo de usuarios como tú para mantener este proyecto en marcha!';
	@override String get sharingHelps => '¿Hoy no? Compartir tu Wrapped también ayuda.';
	@override String become({required Object year}) => 'Apoyar a Ham2K en ${year}';
	@override String get contributeMore => 'Contribuir más';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$es extends Translations$wrapped$notice$en {
	_Translations$wrapped$notice$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Es hora de reflexionar';
	@override String text({required Object year}) => 'sobre tu ${year}';
	@override String get go => '¡Vamos!';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$es extends Translations$wrapped$settingsRow$en {
	_Translations$wrapped$settingsRow$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get description => '¡Tu año en la radioafición!';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$es extends Translations$home$logs$unreadable$en {
	_Translations$home$logs$unreadable$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'No se pudo leer ${n} QSO de este log',
		other: 'No se pudieron leer ${n} QSOs de este log',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'No se pudo leer ${n} QSO de este log, y una exportación lo dejaría fuera',
		other: 'No se pudieron leer ${n} QSOs de este log, y una exportación los dejaría fuera',
	);
	@override String get details => 'Detalles…';
	@override String get title => 'QSOs que no se pudieron leer';
	@override String get intro => 'Estos QSOs están almacenados en este dispositivo, pero sus datos están dañados, así que el log los deja fuera. Copia los detalles para enviarlos con una solicitud de soporte.';
	@override String notJson({required Object detail}) => 'JSON inválido: ${detail}';
	@override String notAnObject({required Object detail}) => 'No es un registro de QSO: los datos son JSON ${detail}';
	@override String operation({required Object title}) => 'Operación: ${title}';
	@override String get unknownOperation => 'Operación no encontrada en este dispositivo';
	@override String get operationLookupFailed => 'No se pudo buscar la operación';
	@override String storedData({required Object count}) => 'Datos almacenados (${count} caracteres)';
	@override String get copied => 'Detalles copiados al portapapeles';
	@override String get notCopied => 'No se pudieron copiar los detalles';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$es extends Translations$home$logs$sheet$en {
	_Translations$home$logs$sheet$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'Indicativos de Estación';
	@override String get groupBy => 'Agrupar por';
	@override String get period => 'Período';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$es extends Translations$home$logs$groupBy$en {
	_Translations$home$logs$groupBy$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get none => 'Sin agrupar';
	@override String get date => 'Fecha';
	@override String get dx => 'DX';
	@override String get unknownContinent => 'Continente desconocido';
	@override String get unknownEntity => 'Entidad desconocida';
	@override String get unknownDate => 'Sin fecha';
}

// Path: home.logs.period
class _Translations$home$logs$period$es extends Translations$home$logs$period$en {
	_Translations$home$logs$period$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => 'Este mes';
	@override String get last3Months => 'Últimos 3 meses';
	@override String get thisYear => 'Este año';
	@override String get lastYear => 'Año pasado';
	@override String get allTime => 'Desde siempre';
	@override String get custom => 'Rango personalizado';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$es extends Translations$home$logs$periodTitle$en {
	_Translations$home$logs$periodTitle$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => 'en ${span}';
	@override String get custom => 'Rango Personalizado';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$es extends Translations$home$logs$columns$en {
	_Translations$home$logs$columns$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get date => 'Fecha';
	@override String get time => 'Hora';
	@override String get freq => 'Frecuencia';
	@override String get mode => 'Modo';
	@override String get call => 'Indicativo';
	@override String get name => 'Nombre';
	@override String get station => 'Estación';
	@override String get band => 'Banda';
	@override String get sent => 'Env.';
	@override String get rcvd => 'Recib.';
	@override String get grid => 'Cuadrícula';
	@override String get state => 'Estado';
	@override String get country => 'País';
	@override String get refs => 'Refs';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class _Translations$home$logs$imports$es extends Translations$home$logs$imports$en {
	_Translations$home$logs$imports$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importaciones';
	@override String get adif => 'Importar ADIF…';
	@override String get adifDescription => 'Agregar a tus logs los contactos de un archivo ADIF';
	@override String get pullSection => 'Descargar desde Servicios';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => 'Última descarga: ${date}';
	@override String get neverPulled => 'Nunca descargado: la primera descarga trae todo';
	@override String get pullEverything => 'Descargar todo';
	@override String pulling({required Object service}) => 'Descargando desde ${service}…';
	@override String pullFailed({required Object service, required Object error}) => 'No se pudo descargar desde ${service}: ${error}';
	@override String get pullsUnavailable => 'Los servicios no están disponibles en este momento';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$es extends Translations$home$logs$qsl$en {
	_Translations$home$logs$qsl$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'Tarjeta QSL';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$es extends Translations$home$logs$panels$en {
	_Translations$home$logs$panels$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'Log de QSOs';
	@override String get qsosDescription => 'Los QSOs del indicativo seleccionado, en todas las operaciones.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Total de QSOs, o la búsqueda de indicativo del QSO seleccionado.';
	@override String get map => 'Mapa';
	@override String get mapDescription => 'La ubicación del QSO seleccionado.';
}

// Path: home.logs.import
class _Translations$home$logs$import$es extends Translations$home$logs$import$en {
	_Translations$home$logs$import$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Indicativo: ${calls}',
		other: 'Indicativos: ${calls}',
	);
	@override String get noStationCall => 'Sin Indicativo de Estación';
	@override String date({required Object date}) => 'Fecha: ${date}';
	@override String dateRange({required Object range}) => 'Rango de fechas: ${range}';
	@override String get skippedOne => 'No se pudo leer 1 registro';
	@override String skippedOther({required Object count}) => 'No se pudieron leer ${count} registros';
	@override String get readingTitle => 'Leyendo archivo ADIF…';
	@override String get parsingTitle => 'Analizando registros…';
	@override String get comparingTitle => 'Comparando con importaciones anteriores…';
	@override String get checkingTitle => 'Buscando duplicados…';
	@override String get importingTitle => 'Importando QSOs…';
	@override String readingDetail({required Object kb}) => '${kb} Kb';
	@override String checkingDetail({required Object done, required Object total}) => '${done} de ${total} verificados';
	@override String parsingDetail({required Object done, required Object total}) => '${done} de ${total} Kb';
	@override String comparingDetail({required Object done, required Object total}) => '${done} de ${total} comparados';
	@override String importingDetail({required Object imported, required Object total}) => '${imported} importados, de ${total}';
}

// Path: home.logs.review
class _Translations$home$logs$review$es extends Translations$home$logs$review$en {
	_Translations$home$logs$review$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'Conjuntos de Revisión';
	@override String get title => 'Revisión';
	@override String get column => 'Problema';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} QSO por revisar',
		other: '${n} QSOs por revisar',
	);
	@override String get pin => 'Conservar para después';
	@override String get unpin => 'Dejar de conservar';
	@override String get dismissAll => 'Descartar todos';
	@override String get close => 'Volver al log';
	@override String get dismiss => 'Descartar';
	@override String get restore => 'Restaurar';
	@override String get edited => 'Editado después';
	@override String get empty => 'No queda nada por revisar aquí';
	@override String get gone => 'Ese conjunto de revisión ya no existe';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$es extends Translations$operation$layout$layouts$en {
	_Translations$operation$layout$layouts$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Por defecto';
	@override String untitledName({required Object number}) => 'Diseño ${number}';
	@override String switcherLabel({required Object name}) => 'Diseño: ${name}';
	@override String get menuNew => 'Nuevo…';
	@override String get menuExport => 'Exportar…';
	@override String get menuImport => 'Importar…';
	@override String get menuTitle => 'Diseños';
	@override String get newTitle => 'Nuevo Diseño';
	@override String get editTitle => 'Editar Diseño';
	@override String get edit => 'Editar';
	@override String get duplicateCurrent => 'Duplicar el diseño actual';
	@override String get startFromDefault => 'Empezar desde el diseño por defecto';
	@override String get nameLabel => 'Nombre';
	@override String get descriptionLabel => 'Descripción';
	@override String get create => 'Crear';
	@override String leaveEditTitle({required Object name}) => '¿Guardar los cambios en "${name}"?';
	@override String get leaveEditBody => 'Este diseño tiene cambios que no has guardado.';
	@override String get discard => 'Descartar';
	@override String get deleteTitle => '¿Eliminar este diseño?';
	@override String deleteBody({required Object name}) => '¿Estás seguro de querer eliminar el diseño "${name}"?';
	@override String get exportTitle => 'Exportar Diseño';
	@override String get exportPick => 'Paneles a exportar';
	@override String get tabSet => 'Grupo de Tabs';
	@override String get exportAction => 'Exportar';
	@override String exported({required Object location}) => 'Diseño guardado en ${location}';
	@override String exportFailed({required Object error}) => 'No se pudo exportar el diseño: ${error}';
	@override String get importTitle => 'Importar Diseño';
	@override String importFromOtherView({required Object view}) => 'Hecho para la vista ${view}: se omiten los paneles que solo tiene esa vista.';
	@override String get viewHome => 'Inicio';
	@override String get viewOperation => 'Operación';
	@override String get viewLogs => 'Logs';
	@override String get viewChase => 'Caza';
	@override String get importAsNew => 'Como un diseño nuevo';
	@override String get importReplace => 'En lugar de este diseño';
	@override String get importAdd => 'Agregado a este diseño';
	@override String get importAddHint => 'Los paneles se colocan en una nueva columna a la derecha.';
	@override String get importPick => 'Paneles a importar';
	@override String get importReplaceSettings => 'Reemplazar la configuración de los paneles ya configurados aquí';
	@override String get importAction => 'Importar';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} no es un diseño que esta aplicación pueda leer: ${problem}';
	@override String problemNotYaml({required Object line}) => 'el texto no es YAML válido (línea ${line})';
	@override String get problemNotLayoutFile => 'no es un archivo de diseño de Ham2K';
	@override String get problemNewerVersion => 'fue creado por una versión más reciente de la aplicación';
	@override String get problemNoArrangement => 'no contiene ninguna disposición de paneles';
	@override String get problemMalformed => 'parte de él no sigue el formato de diseño';
	@override String get problemTooLarge => 'es demasiado grande';
	@override String importPickerFailed({required Object error}) => 'No se pudo abrir el archivo: ${error}';
	@override String importFailed({required Object error}) => 'No se pudo importar el diseño: ${error}';
	@override String duplicateFailed({required Object error}) => 'No se pudo copiar el diseño: ${error}';
	@override String get importNothing => 'No se eligió ningún panel, así que no se importó nada.';
	@override String importSkipped({required Object panels}) => 'Omitidos: ${panels}';
	@override String importKeptPinned({required Object panels}) => 'Se conservó ${panels}: la disposición para pantallas pequeñas no puede prescindir de él.';
	@override String get notOffered => 'No disponible en esta vista';
	@override String get alreadyPlaced => 'Ya está en este diseño';
	@override String needsExtension({required Object name}) => 'Necesita ${name}';
	@override String get listRecoveredTitle => 'No se pudieron leer los nombres de los diseños';
	@override String get listRecoveredBody => 'No se pudo leer la lista de diseños de esta vista. Todos los diseños siguen aquí, con un número en lugar de su nombre.';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$es extends Translations$operation$layout$panels$en {
	_Translations$operation$layout$panels$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'El log y los campos de entrada';
	@override String get infoDescription => 'Lo que sabemos de la estación que se está trabajando';
	@override String get infoTheme => 'Tema';
	@override String get infoThemeApp => 'Automático';
	@override String get infoThemeGray => 'Gris';
	@override String get infoThemeMuted => 'Atenuado';
	@override String get infoThemeContrast => 'Contraste';
	@override String get infoThemeTeal => 'Verde azulado';
	@override String get infoChecklistStyle => 'Estilo de Lista de Verificación';
	@override String get infoHighlightPending => 'Resaltar pendientes';
	@override String get infoHighlightWorked => 'Resaltar trabajados';
	@override String get spotsDescription => 'Spots de los clústeres y los programas de actividad';
	@override String get mapDescription => 'Dónde están los contactos';
	@override String get summariesDescription => 'Las estadísticas y puntuaciones de la operación, en las secciones y el orden que elijas';
	@override String get summariesSections => 'Secciones y Orden';
	@override String get summariesDays => 'Cada día';
	@override String get summariesReset => 'Restablecer lista';
	@override String get summariesAllHidden => 'Todas las secciones están ocultas. Elige cuáles mostrar en la configuración de este panel.';
	@override String get clockDescription => 'Una esfera de reloj, en cualquier zona horaria';
	@override String get clockFace => 'Esfera';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'Analógica';
	@override String get clockZone => 'Zona Horaria';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'Este dispositivo';
	@override String get clockShowSeconds => 'Mostrar segundos';
	@override String get weatherDescription => 'Las condiciones actuales y de las próximas ocho horas, donde estás operando';
	@override String get weatherUseOperationLocation => 'Usar la ubicación de la operación';
	@override String get weatherLocation => 'Ubicación';
	@override String get weatherLocationDescription => 'Una cuadrícula (FN31pr) o lat,lon. Se ignora mientras esté marcado \'Usar la ubicación de la operación\'.';
	@override String get weatherNoLocation => 'Sin ubicación establecida. Dale una ubicación a este panel en su configuración, o colócalo dentro de una operación que tenga una.';
	@override String weatherBadLocation({required Object location}) => 'No se pudo leer la ubicación ${location}. Usa una cuadrícula como FN31pr, o 42.36,-71.06.';
	@override String get weatherUnreachable => 'No se pudo acceder a Open-Meteo. ¿Sin red? Se intentará de nuevo en breve.';
	@override String get weatherUnreadable => 'Open-Meteo respondió, pero con algo ilegible. Se intentará de nuevo en breve.';
	@override String weatherGusts({required Object speed}) => 'ráfagas de ${speed}';
	@override String get panelAgeNow => 'ahora mismo';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'hace ${count} min',
		other: 'hace ${count} min',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'hace ${count} h',
		other: 'hace ${count} h',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$es weatherConditions = _Translations$operation$layout$panels$weatherConditions$es._(_root);
	@override String get websiteDescription => 'Una página web de tu elección, en un panel';
	@override String get websiteUrl => 'Dirección';
	@override String get websiteRefresh => 'Actualizar';
	@override String get websiteRefreshNever => 'Nunca';
	@override String get websiteRefresh1 => 'Cada minuto';
	@override String get websiteRefresh5 => 'Cada 5 minutos';
	@override String get websiteRefresh15 => 'Cada 15 minutos';
	@override String get websiteTitle => 'Nombre del Panel';
	@override String get websiteRefreshNow => 'Actualizar ahora';
	@override String get websiteNoUrl => 'Aún no hay dirección. Abre la configuración de este panel para elegir una página.';
	@override String get websiteBadUrl => 'Eso no parece una dirección web. Debe empezar con https://';
	@override String get websiteNotHttps => 'Aquí solo se pueden mostrar direcciones https://.';
	@override String get websiteUnsupported => 'En este sistema no se pueden mostrar páginas web en un panel.';
	@override String get websiteOpenExternally => 'Abrir en el Navegador';
	@override String websiteLoadFailed({required Object reason}) => 'No se pudo cargar la página: ${reason}';
	@override String websiteBack({required Object site}) => 'Volver a ${site}';
	@override String get remoteScreenDescription => 'Una pantalla, aplicación o ventana compartida por otro de tus dispositivos.';
	@override String get remoteScreenTarget => 'Pantalla';
	@override String get remoteScreenChoose => 'Elegir una pantalla…';
	@override String get remoteScreenPickerTitle => 'Pantallas Compartidas';
	@override String get remoteScreenPickerEmpty => 'Ninguno de tus dispositivos está compartiendo una pantalla. Activa Compartir pantallas y ventanas en Configuración → Otros Dispositivos, en el dispositivo que quieras ver.';
	@override String get remoteScreenUnset => 'Ninguna pantalla elegida. Abre la configuración de este panel para elegir una de las que comparten tus otros dispositivos.';
	@override String get remoteScreenConnecting => 'Conectando…';
	@override String get remoteScreenPeerAway => 'Ese dispositivo no está conectado ahora mismo.';
	@override String get remoteScreenNotOffered => 'Ese dispositivo dejó de compartir esta pantalla.';
	@override String get remoteScreenNoListener => 'Ese dispositivo no puede aceptar conexiones: revisa su firewall.';
	@override String get remoteScreenNoLan => 'Las pantallas solo se comparten por la red local, no por Bluetooth.';
	@override String get remoteScreenRefused => 'Ese dispositivo no quiso compartir esta pantalla.';
	@override String get remoteScreenAdjust => 'Ajustar Vista';
	@override String get remoteScreenDetail => 'Detalle';
	@override String get remoteScreenDetailStandard => 'Estándar';
	@override String get remoteScreenDetailHigh => 'Alto';
	@override String get remoteScreenDetailMaximum => 'Máximo';
	@override String get remoteScreenAdjustDone => 'OK';
	@override String get remoteScreenZoomIn => 'Acercar';
	@override String get remoteScreenZoomOut => 'Alejar';
	@override String get remoteScreenStopped => 'Esa pantalla o ventana ya no se está mostrando.';
	@override String get remoteScreenCaptureFailed => 'Ese dispositivo no pudo capturar esa pantalla: puede que necesite el permiso de Grabación de Pantalla.';
	@override String get remoteScreenNoAnswer => 'Ese dispositivo no respondió. Puede que no tenga activado el uso compartido de pantallas.';
	@override String get remoteScreenNoMedia => 'No se pudo abrir una conexión para la imagen. Revisa el firewall de este dispositivo.';
	@override String get remoteScreenWrongAddress => 'Ese dispositivo rechazó la conexión para la imagen porque venía de otra dirección de red. Si este dispositivo está en más de una red, usa solo una.';
	@override String get solarDescription => 'Condiciones solares y geomagnéticas, con propagación banda por banda';
	@override String get solarUnreachable => 'No se pudo acceder a hamqsl.com. ¿Sin red? Se intentará de nuevo en breve.';
	@override String get solarUnreadable => 'hamqsl.com respondió, pero no con datos que podamos usar. Se intentará de nuevo en breve.';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => 'Día';
	@override String get solarBandNight => 'Noche';
	@override String get solarBandGood => 'Buena';
	@override String get solarBandFair => 'Regular';
	@override String get solarBandPoor => 'Mala';
	@override String solarSources({required Object primary, required Object secondary}) => 'Fuentes: ${primary}, ${secondary}';
	@override String get remoteScreenDegraded => 'La conexión tiene dificultades: se están omitiendo cuadros.';
	@override String get remoteScreenStalled => 'Dejaron de llegar cuadros: puede que esta conexión sea demasiado lenta.';
	@override String get radioDescription => 'El panel frontal de una radio: frecuencia, modo y potencia, bajo control CAT';
	@override String get radioStyle => 'Estilo';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'Moderno';
	@override String get radioRadio => 'Radio';
	@override String radioAutoNamed({required Object name}) => 'VFO A: ${name}';
	@override String get radioAutoNone => 'VFO A: ninguna radio designada';
	@override String get radioNoRadio => 'No hay ninguna radio para mostrar. Elige una en la configuración de este panel, o agrega una en Configuración de Estación.';
	@override String get radioNotConfigured => 'Esta radio aún no está configurada. Elige su puerto o dirección en Configuración de Estación.';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => 'Radio no conectada';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'Conectar esta radio';
	@override String get radioDisconnect => 'Desconectar esta radio';
	@override String get radioStopConnecting => 'Dejar de conectar esta radio';
	@override String get radioStale => 'SIN DATOS';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'SWR';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'SWR alto';
	@override String get rotatorNoRotator => 'No hay ningún rotor para mostrar. Elige uno en la configuración de este panel, o agrega uno en Configuración de Estación.';
	@override String get rotatorNoLocation => 'No hay ubicación en la que centrar el mapa. Establece una en la configuración de este panel.';
	@override String get rotatorDisconnected => 'desconectado';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => 'no responde';
	@override String get rotatorResetView => 'Volver a mostrar todo el mapa';
	@override String get mapResetView => 'Volver a la vista propia del panel';
	@override String rotatorElevation({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNorth => 'N';
	@override String get rotatorEast => 'E';
	@override String get rotatorSouth => 'S';
	@override String get rotatorWest => 'O';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$es extends Translations$operation$export$compactFileNames$en {
	_Translations$operation$export$compactFileNames$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Usar nombres de archivos compactos';
	@override String get descriptionOn => 'Nombres cortos, pensados para subir logs, como N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => 'Nombres legibles, como 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$es extends Translations$operation$export$includePrivateData$en {
	_Translations$operation$export$includePrivateData$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Incluir información privada';
	@override String get descriptionOn => 'Se incluyen nombres, direcciones, correos electrónicos, cuadrículas y notas';
	@override String get descriptionOff => 'Se omiten nombres, direcciones, correos electrónicos, cuadrículas y notas';
	@override String get note => 'La Exportación ADIF Completa siempre incluye todo';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$es extends Translations$operation$export$stash$en {
	_Translations$operation$export$stash$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => 'Agrega primero una dirección de correo electrónico';
	@override String get needsEmailBody => 'El Almacén de Ficheros Ham2K envía tus archivos a la dirección de correo electrónico de tu cuenta LoFi, y con ella inicias sesión en stash.ham2k.net. Tu cuenta aún no tiene una confirmada: agrégala en Configuración › Sincronización en la Nube.';
	@override String get openSyncSettings => 'Abrir Sincronización en la Nube';
	@override String get replaceTitle => 'El envío reciente será reemplazado';
	@override String replaceBody({required Object name}) => 'Enviaste “${name}” hace menos de 6 horas y aún no se ha descargado. Las cuentas gratuitas solo conservan un envío a la vez, así que enviar ahora lo reemplaza.';
	@override String get replaceConfirm => 'Enviar de todas formas';
	@override String get failedTitle => 'No se pudo enviar al Almacén de Ficheros Ham2K';
	@override String get sentTitle => 'Enviado al Almacén de Ficheros Ham2K';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Puedes recuperar este archivo visitando **[stash.ham2k.net](https://stash.ham2k.net)** desde cualquier navegador.',
		other: 'Puedes recuperar estos archivos visitando **[stash.ham2k.net](https://stash.ham2k.net)** desde cualquier navegador.',
	);
	@override String get mayHaveArrived => 'El Almacén de Ficheros no respondió: puede que el archivo haya llegado de todos modos. Revisa stash.ham2k.net antes de volver a enviarlo';
	@override String get notSent => 'no enviado';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Este archivo no llegó:',
		other: 'Estos ${n} archivos no llegaron:',
	);
	@override String get emailOffer => 'O, para tu comodidad, podemos enviarte un correo electrónico con un enlace directo.';
	@override String get emailMe => 'Enlace por email';
	@override String get emailSent => 'Te enviamos un enlace de descarga por correo electrónico.';
	@override String emailFailed({required Object error}) => 'No se pudo enviar el correo electrónico: ${error}';
	@override String get freeTier => 'Las cuentas gratuitas solo pueden archivar un fichero de cada vez. Los suscriptores pueden archivar tantos como quieran.';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} archivo enviado al Almacén de Ficheros Ham2K (stash.ham2k.net)',
		other: '${n} archivos enviados al Almacén de Ficheros Ham2K (stash.ham2k.net)',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$es extends Translations$operation$export$push$en {
	_Translations$operation$export$push$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sincronizar y Enviar a Servicios';
	@override String get pushOnlyTitle => 'Enviar a Servicios';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} QSO por enviar',
		other: '${n} QSOs por enviar',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} por eliminar',
		other: '${n} por eliminar',
	);
	@override String toSendTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} QSO por enviar a ${destination}',
		other: '${n} QSOs por enviar a ${destination}',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Se envió ${n} QSO',
		other: 'Se enviaron los ${n} QSOs',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Se envió ${n} QSO a ${destination}',
		other: 'Se enviaron los ${n} QSOs a ${destination}',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: '${n} QSO enviado',
		other: '${n} QSOs enviados',
	);
	@override String get nothingToSend => 'Nada para enviar';
	@override String get done => 'Listo';
	@override String pending({required Object count}) => '${count} pendientes';
	@override String completed({required Object count}) => '${count} completados';
	@override String get button => 'Enviar';
	@override String buttonFor({required Object name}) => 'Enviar: ${name}';
	@override String progress({required Object done, required Object total}) => 'Enviando ${done} de ${total}…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count,
		one: 'Falló ${n}: ${error}',
		other: 'Fallaron ${n}, el primero: ${error}',
	);
	@override String pushFailed({required Object error}) => 'Error al enviar: ${error}';
	@override String get timedOut => 'El servicio tardó demasiado en responder, así que el envío se detuvo. Vuelve a enviar para terminar.';
	@override String loadFailed({required Object error}) => 'No se pudieron comprobar los servicios: ${error}';
	@override String get checkFailed => 'No se pudo comprobar';
	@override String get review => 'Revisar';
	@override String reviewFor({required Object name}) => 'Revisar los QSOs que ${name} no aceptó';
	@override String get reviewNotKept => 'Por razones inesperadas, no se pudo preparar la lista de errores y otros problemas para revisar. Vuelve a enviar para intentarlo de nuevo.';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$es extends Translations$operation$spots$continents$en {
	_Translations$operation$spots$continents$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get af => 'África';
	@override String get as => 'Asia';
	@override String get eu => 'Europa';
	@override String get na => 'Norteamérica';
	@override String get oc => 'Oceanía';
	@override String get sa => 'Sudamérica';
	@override String get an => 'Antártida';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$es extends Translations$operation$spots$filters$en {
	_Translations$operation$spots$filters$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtrar Spots';
	@override String get band => 'Banda';
	@override String get mode => 'Modo';
	@override String get age => 'Antigüedad';
	@override String get sources => 'Fuentes';
	@override String get continent => 'Continente';
	@override String get sorting => 'Ordenar por';
	@override String get sortByTime => 'Tiempo';
	@override String get sortByFrequency => 'Frecuencia';
	@override String get sortByWanted => 'Más Buscados';
	@override String get groupByBand => 'Agrupar por Banda';
	@override String get groupCallsWithNotes => 'Agrupar Indicativos con Notas';
	@override String get alertingOnly => 'Solo Spots con Alertas';
	@override String get sourceNoReply => 'Sin respuesta';
	@override String get sourceError => 'Error';
	@override String get sourceLocal => 'Ingresados aquí';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$es extends Translations$operation$spots$logConflict$en {
	_Translations$operation$spots$logConflict$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'El panel de logging está ocupado';
	@override String get editingBody => 'Estás editando un contacto registrado. ¿Registrar este spot en su lugar, o volver y terminar la edición?';
	@override String get composingBody => 'Empezaste a ingresar un contacto. ¿Registrar este spot en su lugar, o volver y terminar lo que estabas escribiendo?';
	@override String get goBack => 'Volver';
	@override String get clearAndLog => 'Borrar y registrar spot';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$es extends Translations$settings$logging$leftieMode$en {
	_Translations$settings$logging$leftieMode$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modo para Zurdos';
	@override String get descriptionOn => 'Usando el diseño para zurdos';
	@override String get descriptionOff => 'Usando el diseño para diestros';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$es extends Translations$settings$logging$countryFlags$en {
	_Translations$settings$logging$countryFlags$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Banderas de País';
	@override String get dx => 'Mostrar solo para contactos DX';
	@override String get all => 'Mostrar banderas para todos los contactos';
	@override String get none => 'No mostrar banderas';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$es extends Translations$settings$logging$countryFlagsDescription$en {
	_Translations$settings$logging$countryFlagsDescription$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get dx => 'Mostrando banderas solo para contactos DX';
	@override String get all => 'Mostrando banderas para todos los contactos';
	@override String get none => 'Sin mostrar banderas';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$es extends Translations$settings$logging$suggestDefaultOperator$en {
	_Translations$settings$logging$suggestDefaultOperator$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sugerir Operador';
	@override String get descriptionOn => 'Ofreciendo tu indicativo como operador cuando una operación usa un indicativo de estación distinto';
	@override String get descriptionOff => 'Dejando el operador vacío a menos que lo completes';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$es extends Translations$settings$logging$showBearing$en {
	_Translations$settings$logging$showBearing$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar Rumbo';
	@override String get descriptionOn => 'Mostrando el rumbo estimado hacia la estación';
	@override String get descriptionOff => 'Sin mostrar información de rumbo';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$es extends Translations$settings$logging$showReverseBearing$en {
	_Translations$settings$logging$showReverseBearing$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar también el rumbo inverso';
	@override String get descriptionOn => 'Mostrando también el rumbo desde la estación, como "45° / 225°"';
	@override String get descriptionOff => 'Mostrando solo el rumbo hacia la estación';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$es extends Translations$settings$logging$swapLoggingFields$en {
	_Translations$settings$logging$swapLoggingFields$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Invertir campos de logging';
	@override String get oursFirst => 'Los nuestros primero';
	@override String get theirsFirst => 'Los suyos primero';
	@override String get byStyle => 'Según Run / S&P';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$es extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	_Translations$settings$logging$swapLoggingFieldsDescription$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => 'Mostrando siempre primero nuestros campos';
	@override String get theirsFirst => 'Mostrando siempre primero sus campos';
	@override String get byStyle => 'Sus campos primero al buscar y contestar';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$es extends Translations$settings$logging$trackOpStyle$en {
	_Translations$settings$logging$trackOpStyle$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Seguir los estilos de operación run / S&P';
	@override String get never => 'Nunca';
	@override String get keyer => 'Al usar un keyer';
	@override String get always => 'Siempre';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$es extends Translations$settings$logging$trackOpStyleDescription$en {
	_Translations$settings$logging$trackOpStyleDescription$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get never => 'Sin seguir si haces run o buscas y contestas';
	@override String get keyer => 'Siguiendo desde que envías un mensaje con el keyer, o eliges Run o S&P tú mismo, en una operación';
	@override String get always => 'Siguiendo si haces run o buscas y contestas, y registrándolo en cada contacto';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$es extends Translations$settings$logging$alwaysShowStyle$en {
	_Translations$settings$logging$alwaysShowStyle$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar siempre el indicador Run/S&P';
	@override String get descriptionOn => 'Mostrar en run o en S&P';
	@override String get descriptionOff => 'Mostrar solo en run';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$es extends Translations$settings$logging$autoAdvanceFields$en {
	_Translations$settings$logging$autoAdvanceFields$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Avance Automático de Campos';
	@override String get description => 'Avanzar automáticamente al ingresar el valor completo, solo en algunos campos (marcados con *)';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$es extends Translations$settings$logging$defaultReport$en {
	_Translations$settings$logging$defaultReport$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reporte por defecto: Fonía';
	@override String get description => 'Se usa cuando Env. o Recib. quedan vacíos en SSB, FM o AM';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$es extends Translations$settings$logging$defaultReportCW$en {
	_Translations$settings$logging$defaultReportCW$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reporte por defecto: CW y digitales';
	@override String get description => 'Se usa cuando Env. o Recib. quedan vacíos en CW, RTTY y otros modos digitales';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$es extends Translations$settings$logging$defaultReportFT8$en {
	_Translations$settings$logging$defaultReportFT8$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reporte por defecto: FT8 y modos de señal débil';
	@override String get description => 'Se usa cuando Env. o Recib. quedan vacíos en FT8, FT4, JS8, Q65 y los modos JT';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$es extends Translations$settings$logging$numbersRow$en {
	_Translations$settings$logging$numbersRow$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Teclas de Números';
	@override String get description => 'Mostrar una fila de teclas de números sobre el teclado mientras registras';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$es extends Translations$settings$logging$numbersRowExtra$en {
	_Translations$settings$logging$numbersRowExtra$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tecla de barra y punto';
	@override String get description => 'Agrega una tecla contextual: “/” para indicativos, “.” para números';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$es extends Translations$settings$logging$numbersRowVibrate$en {
	_Translations$settings$logging$numbersRowVibrate$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vibrar al pulsar una tecla';
	@override String get description => 'Respuesta háptica al tocar una tecla de número';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$es extends Translations$settings$catServer$protocolOpts$en {
	_Translations$settings$catServer$protocolOpts$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get off => 'Deshabilitado';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$es extends Translations$settings$cluster$errors$en {
	_Translations$settings$cluster$errors$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'no hay indicativo de operador con el que iniciar sesión';
	@override String get connectFailed => 'no se pudo acceder al nodo';
	@override String get needsPassword => 'el nodo pide una contraseña y no hay ninguna guardada';
	@override String get loginFailed => 'el nodo no aceptó el inicio de sesión';
	@override String get disconnected => 'el nodo cerró la conexión';
	@override String get timeout => 'el nodo no respondió';
	@override String get off => 'Conectar al clúster está desactivado';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$es extends Translations$settings$radio$units$en {
	_Translations$settings$radio$units$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$es extends Translations$settings$radio$pttKey$en {
	_Translations$settings$radio$pttKey$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Controlar el PTT con el Teclado';
	@override late final _Translations$settings$radio$pttKey$modes$es modes = _Translations$settings$radio$pttKey$modes$es._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$es descriptions = _Translations$settings$radio$pttKey$descriptions$es._(_root);
	@override String get key => 'Tecla PTT';
	@override String get pill => 'TX';
	@override String get transmitting => 'Transmitiendo';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$es extends Translations$settings$radio$smartVfoSnap$en {
	_Translations$settings$radio$smartVfoSnap$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajuste Inteligente del VFO';
	@override String get descriptionOn => 'Al dejar de girar el dial, redondear la frecuencia a un paso razonable. Solo en modos de voz.';
	@override String get descriptionOff => 'Manteniendo la frecuencia exactamente donde la sintonizaste.';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$es extends Translations$settings$radio$snapDebounce$en {
	_Translations$settings$radio$snapDebounce$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajuste Inteligente: Tiempo de reposo';
	@override String get description => 'Cuánto tiempo debe estar detenido el dial antes de redondear la frecuencia. Más corto se siente inmediato; más largo deja margen para un giro lento.';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$es extends Translations$settings$radio$snapLongMove$en {
	_Translations$settings$radio$snapLongMove$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajuste Inteligente: Giro largo';
	@override String get description => 'Si te mueves al menos esta distancia, la frecuencia se redondea a un kHz entero, por más lento que hayas terminado.';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$es extends Translations$settings$radio$snapMinMove$en {
	_Translations$settings$radio$snapMinMove$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajuste Inteligente: Giro mínimo';
	@override String get description => 'Si te mueves menos que esto, la frecuencia no se redondea, así que la sintonía fina se respeta.';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$es extends Translations$settings$radio$snapMinSpeed$en {
	_Translations$settings$radio$snapMinSpeed$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajuste Inteligente: Giro más lento';
	@override String get description => 'Si giras el dial más despacio que esto, la frecuencia no se redondea, salvo que haya sido un giro largo.';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$es extends Translations$settings$radio$enterSends$en {
	_Translations$settings$radio$enterSends$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESM Desactivado';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Enter envía mensajes';
	@override String get off => 'Desactivado';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Enter Envía Mensajes: ${state}. Toca para cambiar.';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$es extends Translations$settings$radio$keyerSpeed$en {
	_Translations$settings$radio$keyerSpeed$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Velocidad del keyer';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$es extends Translations$settings$radio$cwMessages$en {
	_Translations$settings$radio$cwMessages$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mensajes del Keyer de CW';
	@override String get notSupported => 'La radio actual no admite manipulación de CW';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'Mensaje ${n}';
	@override String get labelField => 'Etiqueta';
	@override String labelKey({required Object n}) => 'Etiqueta de F${n}';
	@override String get details => 'Detalles';
	@override String get empty => '(vacío)';
	@override String get sets => 'Conjunto de Mensajes';
	@override String get setDefault => 'Por defecto';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'Mensajes ESM';
	@override String get setSaved => 'Mis Mensajes';
	@override String get setsTitle => 'Conjuntos de Mensajes de CW';
	@override String get manageSets => 'Gestionar Conjuntos de CW…';
	@override String get fileLabel => 'Conjunto de mensajes de CW de Ham2K';
	@override String get fileStem => 'Mensajes de CW';
	@override String get repeat => 'Repetir Mensaje 1';
	@override String get repeatShort => 'Repetir M1';
	@override String get cooldown => 'Pausa antes de repetir';
	@override String cooldownSeconds({required Object n}) => '${n} segundos';
	@override String get repeatWait => 'Repitiendo';
	@override String get keyboard => 'Escribir para enviar';
	@override String get keyboardField => 'Escribe para enviar';
	@override String get help => 'Ayuda';
	@override String get helpTitle => 'Cómo Escribir Mensajes de CW';
	@override String get helpIntro => 'Los mensajes pueden usar plantillas con los siguientes valores:';
	@override String get helpOpCall => 'Tu indicativo';
	@override String get helpQsoCall => 'Su indicativo: en una pila //, el indicativo que se registrará';
	@override String get helpQsoFullCall => 'Su indicativo, si hay un indicativo válido; vacío si es parcial';
	@override String get helpQsoPartial => 'Un indicativo parcial; vacío si hay un indicativo completo válido';
	@override String get helpQsoNextCall => 'En una pila //, el indicativo que se seleccionará para registrar a continuación, si hay un indicativo completo válido';
	@override String get helpQsoNextPartial => 'En una pila //, el siguiente parcial después de registrar el contacto actual';
	@override String get helpQsoName => 'Su nombre de pila, el que escribiste o, si no, el de la búsqueda';
	@override String get helpQsoState => 'Su estado, el que escribiste o, si no, el de la búsqueda';
	@override String get helpKeyerMsg => 'El mensaje 1 tal como se enviaría, dentro de otro mensaje. Válido para los mensajes 1 a 8';
	@override String get helpQsoRst => 'El reporte que envías';
	@override String get helpQsoSerial => 'Tu número de serie, en los concursos que envían uno';
	@override String get helpPad => 'Rellena con ceros hasta esa cantidad de dígitos: 7 se envía como 007';
	@override String get helpCut => 'Números abreviados, T por 0 y N por 9: 599 se envía como 5NN';
	@override String get helpCutDigits => 'Elige qué dígitos abreviar, entre comillas: 0 es T, 1 es A, 5 es E, 9 es N';
	@override String get helpFullExample => 'Ejemplo completo:';
	@override String get helpExample => 'Envía W1AW 5NN TT7';
	@override String get helpEsmIntro => 'Con Enter Envía Mensajes activado, Enter envía los mensajes según su tecla de función, como hace N1MM. El conjunto Mensajes ESM empieza con estos:';
	@override String get helpEsmCq => 'En Run, Enter con el campo de indicativo vacío llama CQ';
	@override String get helpEsmExchange => 'Tu intercambio: tras su indicativo en Run, tras su respuesta en S&P';
	@override String get helpEsmThanks => 'Agradecimiento, una vez registrado el contacto: qso es el contacto tal como se registró, next el que sigue';
	@override String get helpEsmMyCall => 'En S&P, tu indicativo a la estación a la que respondes';
	@override String get helpEsmHisCall => 'En Run, su indicativo antes de tu intercambio';
	@override String get helpEsmAgain => 'Pide repetir cuando no se copió nada de su intercambio';
	@override String get helpEsmStackThanks => 'F3 sugerido para pilas //: da las gracias, luego llama a la siguiente estación de la pila y envía tu intercambio, o pregunta por un parcial (TU KR?); si no queda nada, solo TU';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$es extends Translations$settings$radio$keyerControl$en {
	_Translations$settings$radio$keyerControl$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => 'Keyer';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'Voz';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$es extends Translations$settings$radio$voiceMessages$en {
	_Translations$settings$radio$voiceMessages$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mensajes del Keyer de Fonía';
	@override String get notSupported => 'La radio actual no admite mensajes de Fonía';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'Mensaje ${n}';
	@override String messageTitle({required Object n}) => 'Memoria de voz ${n}';
	@override String get labelField => 'Etiqueta';
	@override String labelKey({required Object n}) => 'Etiqueta de la memoria de voz ${n}';
	@override String durationSeconds({required Object n}) => '${n} s';
	@override String get emptyOnRadio => 'Vacía';
	@override String get notMeasured => 'Duración desconocida';
	@override String get recordButton => 'Grabar';
	@override String get stopButton => 'Detener';
	@override String get repeat => 'Repetir Mensaje 1';
	@override String recordHelpTitle({required Object model}) => 'Notas para ${model}:';
	@override String namedOnDevice({required Object device}) => 'Estas memorias están en la radio de ${device}. Sus nombres y duraciones pertenecen a ese dispositivo.';
	@override String get namedOnRadio => 'Se guarda en la radio, donde también lo ven sus otros clientes.';
	@override String get recordHelpYaesuDvs => 'Espera a que aparezca el indicador [REC] en la radio, luego mantén pulsado el botón PTT y graba tu mensaje. Termina pulsando el botón Detener aquí en la aplicación antes de soltar el PTT, para evitar clics no deseados.';
	@override String get recordHelpFt891 => 'Espera a que el indicador [REC] parpadee al menos cuatro veces, luego mantén pulsado el botón PTT y graba tu mensaje. Termina pulsando el botón Detener aquí en la aplicación antes de soltar el PTT, para evitar clics no deseados.';
	@override String get recordHelpK3 => 'Ajusta la ganancia de MIC para 5 barras de ALC en los picos de voz. Toca REC (nunca PTT), luego M1–M4, habla y toca REC para detener. Mantén pulsado REC para cambiar entre los dos bancos de la radio.';
	@override String get pill => 'Voz';
	@override String play({required Object n}) => 'Reproducir la memoria ${n}';
	@override String get stop => 'Detener';
	@override String record({required Object n}) => 'Grabar la memoria ${n}';
	@override String get stopRecording => 'Detener la grabación';
	@override String get playing => 'Reproduciendo…';
	@override String get recording => 'Grabando…';
	@override String recordingMemory({required Object label}) => 'Grabando ${label}';
	@override String get doubtful => '¿La radio lo reprodujo? Indicó de inmediato que estaba en reposo.';
	@override String get recordOnRadio => 'Tienes que grabar las memorias en la propia radio.';
	@override String get sets => 'Conjunto de Mensajes';
	@override String get soundFilesSet => 'Archivos de sonido en esta computadora';
	@override String get openFileButton => 'Abrir Archivo';
	@override String deleteSetConfirm({required Object name}) => '¿Eliminar ${name} y sus grabaciones? Esto no se puede deshacer.';
	@override String get setsTitle => 'Conjuntos de Mensajes de Voz';
	@override String get manageSets => 'Gestionar Conjuntos de Voz…';
	@override String get fileLabel => 'Conjunto de mensajes de voz de Ham2K';
	@override String get fileStem => 'Mensajes de Voz';
	@override String get output => 'Enviar audio a';
	@override String outputFor({required Object radio}) => 'Enviar audio de la Radio ${radio} a';
	@override String get input => 'Grabar desde';
	@override String get outputRadio => 'Enviar a la radio por la red';
	@override String get inputDefault => 'Por defecto del sistema';
	@override String get pickDevice => 'Elegir un dispositivo de sonido';
	@override String deviceMissing({required Object name}) => '${name} (sin conectar)';
	@override String get lead => 'Retardo al pasar a TX';
	@override String get tail => 'Retardo al volver a RX';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => 'Escuchar';
	@override String get notRecorded => 'Sin grabar';
	@override String get unplayable => 'No se puede reproducir este archivo';
	@override String get problemNoOutput => 'Elige el dispositivo de sonido que alimenta la radio antes de reproducir un mensaje.';
	@override String get problemOutputMissing => 'El dispositivo de sonido que alimenta la radio no está conectado.';
	@override String get problemInputMissing => 'El dispositivo de grabación no está conectado.';
	@override String get problemDeviceFailed => 'No se pudo abrir el dispositivo de sonido.';
	@override String get problemNotRecorded => 'Ese mensaje aún no tiene grabación.';
	@override String get problemRecordingSilent => 'El dispositivo de grabación no captó ningún sonido, así que el mensaje quedó como estaba. Revisa la entrada y que la aplicación tenga permiso para usar el micrófono.';
	@override String get problemRadioAudioUnavailable => 'La radio no está tomando audio de la aplicación en este momento. Necesita una conexión de red con la radio.';
	@override String get problemSourceRefused => 'La radio no cambió su audio de transmisión a la aplicación, así que el mensaje se detuvo. Configura la radio para transmitir el audio de la aplicación.';
	@override String get problemCannotKey => 'Esta radio no puede ponerse en transmisión por CAT, así que la computadora no puede reproducir mensajes a través de ella.';
	@override String get problemUnplayable => 'El archivo de ese mensaje no es un archivo de sonido que la aplicación pueda reproducir. Usa un archivo WAV, FLAC o MP3, o grábalo de nuevo.';
	@override String get problemRecordingFailed => 'La grabación se cortó, así que el mensaje quedó como estaba. Revisa que el dispositivo de grabación siga conectado y que haya espacio en el disco.';
	@override String get problemFileFailed => 'La grabación no se pudo guardar en el lugar del mensaje, así que el mensaje quedó como estaba.';
	@override String problemWordsMissing({required Object words}) => 'Ese mensaje necesita palabras que no has grabado: ${words}.';
	@override String problemTemplateFailed({required Object error}) => 'La plantilla de ese mensaje tiene un problema: ${error}';
	@override String get problemNoOperation => 'Los mensajes dichos con tus palabras se reproducen dentro de una operación o en Caza, donde hay un contacto para el cual decirlos.';
	@override String get problemNothingSaid => 'Ese mensaje no dice nada para este contacto.';
	@override String get templateField => 'Decir con mis palabras';
	@override String get templateHelp => 'Déjalo vacío para reproducir la grabación. Si no, el mensaje se dice con las palabras que grabaste, completadas para cada contacto, usando estos valores:';
	@override String get help => 'Ayuda';
	@override String get helpTitle => 'Decir Mensajes con tus Palabras';
	@override String get helpFullExample => 'Un mensaje completo:';
	@override String get helpExample => 'Su indicativo, su reporte y tu grabación de “QSL?”';
	@override String get playOnRadio => 'Reproducir en la Radio';
	@override String get templateHelpCall => 'Su indicativo';
	@override String get templateHelpReport => 'El reporte que le das';
	@override String get templateHelpMessage => 'La grabación del mensaje 2, reproducida tal como se grabó';
	@override String get voiced => 'Dicho con tus palabras';
	@override String willSay({required Object words}) => 'Dice: ${words}';
	@override String willSayMissing({required Object words}) => 'Aún sin grabar: ${words}';
	@override String get previewNoOperation => 'Abre una operación para ver qué dirá.';
	@override String get wordsDescription => 'Usa tu propia voz para indicativos, números y más.';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$es extends Translations$settings$radio$voiceWords$en {
	_Translations$settings$radio$voiceWords$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Grabaciones de Palabras';
	@override String get callField => 'Palabras para el operador';
	@override String get intro => 'Graba cada palabra o número tres veces, seguidas y rápido, como lo dices en un indicativo. Las frases más largas se graban una sola vez. Graba otra lectura, hasta cinco, y los mensajes las combinan, para que nunca suenen igual dos veces.';
	@override String get recordAnother => 'Grabar Otra';
	@override String reading({required Object n}) => 'Grabación ${n}';
	@override String takeOpening({required Object n}) => 'Toma inicial ${n}';
	@override String takeMiddle({required Object n}) => 'Toma intermedia ${n}';
	@override String takeClosing({required Object n}) => 'Toma final ${n}';
	@override String get deleteReading => 'Eliminar grabación';
	@override String deleteReadingTitle({required Object word}) => '¿Eliminar esta grabación de “${word}”?';
	@override String get recordAll => 'Grabar Todo';
	@override String get deleteAll => 'Eliminar Todo';
	@override String deleteAllTitle({required Object call}) => '¿Eliminar todas las grabaciones de ${call}?';
	@override String get recordAllIntro => 'Lee cada una como lo harías al aire y luego detén la grabación. Cada palabra que dijiste se reproduce por separado: acéptala y pasa a la siguiente, o grábala de nuevo.';
	@override String recordAllSet({required Object n, required Object missing, required Object total}) => 'Serie ${n}: faltan ${missing} de ${total} por grabar';
	@override String get recordAllDone => 'Cada palabra ya tiene las cinco grabaciones de cada toma.';
	@override String get reRecord => 'Volver a grabar (Retroceso)';
	@override String get acceptNext => 'Siguiente (Espacio)';
	@override String get recordSpace => 'Grabar (Espacio)';
	@override String get stopSpace => 'Detener (Espacio)';
	@override String get skip => 'Omitir';
	@override String get splitWordCount => 'No se pudieron encontrar todas las palabras. Léelo de nuevo, con un poco más de claridad.';
	@override String recordingOne({required Object word}) => 'Di “${word} ${word} ${word}” y luego pulsa Detener.';
	@override String recordingOnce({required Object words}) => 'Di “${words}” y luego pulsa Detener.';
	@override String get notRecorded => 'Sin grabar';
	@override String get addPhrase => 'Agregar Frase';
	@override String get phraseField => 'Frase, tal como la escribes en un mensaje';
	@override String get deletePhrase => 'Eliminar frase';
	@override String get tryField => 'Prueba a decir';
	@override String get pauseLetters => 'Pausa entre letras';
	@override String get pauseWords => 'Pausa entre palabras';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => 'Velocidad';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => 'Configuración Avanzada';
	@override String get splitSilent => 'La grabación está en silencio.';
	@override String get splitNotThreeTakes => 'No se pudieron encontrar tres tomas. Di la palabra tres veces, seguidas, e inténtalo de nuevo.';
	@override String get splitLineCount => 'No se pudieron encontrar todas las palabras en la lectura. Lee cada una tres veces, con un respiro entre palabras.';
	@override String get splitLinesTooClose => 'No se pudieron distinguir las palabras. Deja un respiro más largo entre palabras.';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$es extends Translations$settings$radio$avoidZeroBeat$en {
	_Translations$settings$radio$avoidZeroBeat$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Evitar el Batido Cero en los Spots';
	@override String get descriptionOn => 'Con una radio conectada, sintonizar unos pocos Hz fuera de un spot de CW, para que quienes respondan no llamen todos en el mismo tono.';
	@override String get descriptionOff => 'Sintonizando exactamente la frecuencia del spot.';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$es extends Translations$settings$radio$zeroBeatRange$en {
	_Translations$settings$radio$zeroBeatRange$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Batido Cero: Margen de separación';
	@override String get description => 'A qué distancia de la frecuencia del spot quedar, a cada lado. El desplazamiento nunca es cercano a cero: eso sería otra vez un batido cero.';
}

// Path: settings.map.style
class _Translations$settings$map$style$es extends Translations$settings$map$style$en {
	_Translations$settings$map$style$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Estilo del Mapa';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$es extends Translations$settings$map$showCallsigns$en {
	_Translations$settings$map$showCallsigns$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar Indicativos';
	@override String get description => 'Cada contacto es una píldora con su indicativo, en el color de su banda';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$es extends Translations$settings$map$showGrayline$en {
	_Translations$settings$map$showGrayline$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar Línea Gris';
	@override String get description => 'Sombrea el lado nocturno de la Tierra, con el crepúsculo como degradado';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$es extends Translations$settings$map$movement$en {
	_Translations$settings$map$movement$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Movimientos del Mapa';
	@override String get zoomLine => 'Acercar a la línea del QSO actual';
	@override String get zoomLocation => 'Acercar a la ubicación del QSO actual';
	@override String get centerLine => 'Centrar en la línea del QSO actual';
	@override String get centerLocation => 'Centrar en la ubicación del QSO actual';
	@override String get none => 'No cambiar la vista del mapa';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$es extends Translations$settings$map$framing$en {
	_Translations$settings$map$framing$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Encuadre del Mapa';
	@override String get allQsos => 'Encuadrar para mostrar todos los QSOs';
	@override String get country => 'Encuadrar nuestro país';
	@override String get continent => 'Encuadrar nuestro continente';
	@override String get world => 'Encuadrar el mundo entero';
	@override String get none => 'No cambiar la vista del mapa';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$es extends Translations$settings$map$styleOpts$en {
	_Translations$settings$map$styleOpts$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get automatic => 'Automático';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$es extends Translations$settings$privacy$shareAppData$en {
	_Translations$settings$privacy$shareAppData$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Compartir datos de uso de la aplicación';
	@override String get descriptionOn => 'Ayudándonos a mejorar la aplicación compartiendo datos de uso, configuración, fallos y rendimiento';
	@override String get descriptionOff => 'Manteniendo privados los datos de uso de la aplicación.\nEl equipo de Ham2K no podrá detectar fallos u otros problemas.';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$es extends Translations$settings$privacy$shareOpData$en {
	_Translations$settings$privacy$shareOpData$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Compartir datos de operación';
	@override String get descriptionOn => 'Compartiendo algunos datos de operación de forma pública y con otros usuarios';
	@override String get descriptionOff => 'Manteniendo privados los datos de operación';
}

// Path: settings.station.models
class _Translations$settings$station$models$es extends Translations$settings$station$models$en {
	_Translations$settings$station$models$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get flexRadio => 'FlexRadio (SmartSDR)';
	@override String get ananThetis => 'Apache Labs ANAN (Thetis)';
	@override String get sunSdr => 'Expert Electronics SunSDR (ExpertSDR3)';
	@override String get ft891 => 'Yaesu FT-891';
	@override String get ft991a => 'Yaesu FT-991/A';
	@override String get ft710 => 'Yaesu FT-710';
	@override String get ftdx10 => 'Yaesu FTDX10';
	@override String get ftx1 => 'Yaesu FTX-1';
	@override String get ft817 => 'Yaesu FT-817 / FT-818';
	@override String get ft857 => 'Yaesu FT-857';
	@override String get ft897 => 'Yaesu FT-897';
	@override String get ft450 => 'Yaesu FT-450 / FT-450D';
	@override String get ftdx3000 => 'Yaesu FTDX3000';
	@override String get ft950 => 'Yaesu FT-950';
	@override String get ftdx1200 => 'Yaesu FTDX1200';
	@override String get ft2000 => 'Yaesu FT-2000 / FT-2000D';
	@override String get ftdx5000 => 'Yaesu FTDX5000';
	@override String get q900 => 'Guohetec Q900';
	@override String get tenTecEagle => 'Ten-Tec Eagle (599)';
	@override String get tenTecOrion => 'Ten-Tec Orion (565)';
	@override String get tenTecOrionII => 'Ten-Tec Orion II (566)';
	@override String get sotacat => 'SOTAcat (Elecraft KX2/KX3)';
	@override String get yaesuGeneric => 'Yaesu - Genérico';
	@override String get icomGeneric => 'Icom - Genérico';
	@override String get kenwoodGeneric => 'Kenwood - Genérico';
	@override String get ts590sg => 'Kenwood TS-590SG';
	@override String get ts480 => 'Kenwood TS-480SAT';
	@override String get ts480hx => 'Kenwood TS-480HX';
	@override String get ts2000 => 'Kenwood TS-2000';
	@override String get qmx => 'QRP Labs QMX';
	@override String get fx4cr => 'BG2FX FX-4CR';
	@override String get tx500 => 'Lab599 TX-500';
	@override String get tx500mp => 'Lab599 TX-500MP';
	@override String get rgoOne => 'RGO ONE';
	@override String get qcx => 'QRP Labs QCX';
	@override String get elecraftGeneric => 'Elecraft - Genérico';
	@override String get k3 => 'Elecraft K3';
	@override String get k3s => 'Elecraft K3S';
	@override String get kx2 => 'Elecraft KX2';
	@override String get kx3 => 'Elecraft KX3';
	@override String get k4 => 'Elecraft K4';
	@override String get ic705 => 'Icom IC-705';
	@override String get ic7300 => 'Icom IC-7300';
	@override String get ic7300mk2 => 'Icom IC-7300 MK2';
	@override String get ic706mkiig => 'Icom IC-706MKIIG';
	@override String get ic7100 => 'Icom IC-7100';
	@override String get ic7200 => 'Icom IC-7200';
	@override String get ic7610 => 'Icom IC-7610';
	@override String get ic7760 => 'Icom IC-7760';
	@override String get ic9700 => 'Icom IC-9700';
	@override String get ic905 => 'Icom IC-905';
	@override String get ic7850 => 'Icom IC-7850';
	@override String get ic7851 => 'Icom IC-7851';
	@override String get x6100 => 'Xiegu X6100';
	@override String get g90 => 'Xiegu G90';
	@override String get rigctld => 'Radio controlada vía rigctld';
	@override String get rigctldNodeName => 'Mi Radio (vía rigctld)';
	@override String get flrig => 'Radio controlada vía flrig';
	@override String get flrigNodeName => 'Mi Radio (vía flrig)';
	@override String get hrd => 'Radio controlada vía Ham Radio Deluxe®';
	@override String get hrdNodeName => 'Mi Radio (vía HRD)';
	@override String get n3fjp => 'Radio controlada vía N3FJP';
	@override String get n3fjpNodeName => 'Mi Radio (vía N3FJP)';
	@override String get commander => 'Radio controlada vía DXLab Commander';
	@override String get commanderNodeName => 'Mi Radio (vía Commander)';
	@override String get antenna => 'Antena';
	@override String get key => 'Manipulador';
	@override String get midiController => 'Controlador MIDI';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'Receptor GPS';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'Radio Simulada';
	@override String get placeholderRadioNodeName => 'Radio Simulada';
	@override String get simulatedRotator => 'Rotor Simulado';
	@override String get simulatedSwitch => 'Swiche de Antenas Simulado';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Swiche Coaxial Sierra Radio CX-1';
	@override String get gs232a => 'Interfaz de Rotor Yaesu GS-232A';
	@override String get pstRotator => 'PstRotator (Control UDP)';
	@override String get buddihex => 'Rotor de Mástil BuddiHex (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Servidor Green Heron Everyware';
	@override String get everywareRotor => 'Rotor Green Heron Everyware';
	@override String get everywareSwitch => 'Swiche Green Heron Everyware';
	@override String get everywareDirectional => 'Swiche direccional Green Heron Everyware';
	@override String get otrsp => 'Swiche SO2R (OTRSP)';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer (cualquier receptor)';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$es extends Translations$settings$station$transports$en {
	_Translations$settings$station$transports$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get network => 'Red/WiFi';
	@override String get networkListen => 'Red/WiFi (Entrante)';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'Red/WiFi Segura';
	@override String get usbSerial => 'Serie USB';
	@override String get wifi => 'Red/WiFi';
	@override String get bluetoothSerial => 'Serie Bluetooth';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'Serie por TCP';
	@override String get placeholder => 'Ficticio';
	@override String get usb => 'USB';
	@override String get everywareServer => 'A través de su servidor Everyware';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$es extends Translations$settings$station$systemLocation$en {
	_Translations$settings$station$systemLocation$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Servicios de Ubicación de Windows';
	@override String get macos => 'Servicios de Ubicación de macOS';
	@override String get linux => 'Servicios de Ubicación de Linux';
	@override String get browser => 'Ubicación del Navegador';
	@override String get device => 'Ubicación del Dispositivo';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$es extends Translations$settings$station$antennaTypes$en {
	_Translations$settings$station$antennaTypes$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'Dipolo';
	@override String get vertical => 'Vertical';
	@override String get yagiBeam => 'Yagi / Directiva';
	@override String get loop => 'Loop';
	@override String get longWire => 'Hilo Largo / EFHW';
	@override String get otherType => 'Otra';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$es extends Translations$settings$station$keyTypes$en {
	_Translations$settings$station$keyTypes$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get straight => 'Manipulador Vertical';
	@override String get sideswiper => 'Sideswiper';
	@override String get bug => 'Bug (semiautomático mecánico)';
	@override String get fullyAutomatic => 'Keyer totalmente automático';
	@override String get singlePaddle => 'Paleta Simple';
	@override String get dualPaddle => 'Paleta Doble';
	@override String get computerDriven => 'Controlado por Computadora';
	@override String get otherType => 'Otro';
}

// Path: settings.station.midi
class _Translations$settings$station$midi$es extends Translations$settings$station$midi$en {
	_Translations$settings$station$midi$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get name => 'Nombre';
	@override String get device => 'Dispositivo';
	@override String get deviceNone => 'Elige un dispositivo';
	@override String deviceMissing({required Object name}) => '${name} (sin conectar)';
	@override String get statusConnected => 'Conectado';
	@override String get statusWaiting => 'No conectado: conéctalo o enciéndelo';
	@override String get statusNoDevice => 'Elige qué dispositivo es este controlador';
	@override String get statusUnavailable => 'MIDI no está disponible en este dispositivo';
	@override String statusFailed({required Object message}) => 'No se pudo abrir: ${message}';
	@override String get lastMessage => 'Último mensaje';
	@override String get lastNone => 'Mueve un control para ver qué envía';
	@override String get notMapped => 'sin asignar';
	@override String shortcut({required Object command}) => 'atajo ${command}';
	@override String get sectionRadioA => 'Radio A';
	@override String get sectionRadioB => 'Radio B';
	@override String get radioBNeedsSo2r => 'Los controles de la Radio B solo actúan mientras SO2R está activado.';
	@override String get sectionKeying => 'Mensajes';
	@override String get learn => 'Aprender';
	@override String get learning => 'Mueve un control…';
	@override String get clear => 'Borrar';
	@override String get unmapped => '—';
	@override String get needsButton => 'Necesita un botón o un pad: prueba con otro';
	@override String get needsEncoder => 'Necesita una perilla que envíe CC: prueba con otra';
	@override String get needsFader => 'Necesita una perilla o un deslizador: prueba con otro';
	@override String get coding => 'Codificación';
	@override late final _Translations$settings$station$midi$codings$es codings = _Translations$settings$station$midi$codings$es._(_root);
	@override String get step => 'Paso';
	@override String get stepCw => 'Paso en CW';
	@override String get pttHold => 'Mantener';
	@override String get pttToggle => 'Alternar';
	@override String get pttMode => 'Modo del PTT';
	@override String settingsFor({required Object target}) => 'Configuración de ${target}';
	@override late final _Translations$settings$station$midi$control$es control = _Translations$settings$station$midi$control$es._(_root);
	@override late final _Translations$settings$station$midi$targets$es targets = _Translations$settings$station$midi$targets$es._(_root);
	@override late final _Translations$settings$station$midi$ignored$es ignored = _Translations$settings$station$midi$ignored$es._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$es extends Translations$settings$station$amplifierWarnings$en {
	_Translations$settings$station$amplifierWarnings$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'Alarma del amplificador';
	@override String get noAntenna => 'Sin antena seleccionada';
	@override String get antennaSwr => 'SWR de antena alto';
	@override String get noBand => 'Sin banda válida';
	@override String get powerLimit => 'Límite de potencia superado';
	@override String get overheating => 'Sobrecalentamiento';
	@override String get tunerUnavailable => 'Acoplador no disponible';
	@override String get tuningWithoutPower => 'Sintonizando sin potencia';
	@override String get tunerBypassed => 'Acoplador en bypass';
	@override String get heldByRemote => 'Mantenido encendido a distancia';
	@override String get combinerOverheating => 'Sobrecalentamiento del combinador';
	@override String get combinerFault => 'Fallo del combinador';
	@override String get generic => 'Advertencia';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$es extends Translations$settings$station$amplifierAlarms$en {
	_Translations$settings$station$amplifierAlarms$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get swr => 'SWR por encima del límite';
	@override String get protection => 'Protección disparada';
	@override String get overdrive => 'Entrada sobreexcitada';
	@override String get overheating => 'Sobrecalentamiento';
	@override String get combinerFault => 'Fallo del combinador';
	@override String get generic => 'Disparada';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$es extends Translations$operation$layout$panels$weatherConditions$en {
	_Translations$operation$layout$panels$weatherConditions$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Desconocido';
	@override String get sunny => 'Soleado';
	@override String get clear => 'Despejado';
	@override String get mainlySunny => 'Mayormente Soleado';
	@override String get mainlyClear => 'Mayormente Despejado';
	@override String get partlyCloudy => 'Parcialmente Nublado';
	@override String get cloudy => 'Nublado';
	@override String get foggy => 'Niebla';
	@override String get rimeFog => 'Niebla Helada';
	@override String get lightDrizzle => 'Llovizna Ligera';
	@override String get drizzle => 'Llovizna';
	@override String get heavyDrizzle => 'Llovizna Intensa';
	@override String get lightFreezingDrizzle => 'Llovizna Helada Ligera';
	@override String get freezingDrizzle => 'Llovizna Helada';
	@override String get lightRain => 'Lluvia Ligera';
	@override String get rain => 'Lluvia';
	@override String get heavyRain => 'Lluvia Intensa';
	@override String get lightFreezingRain => 'Lluvia Helada Ligera';
	@override String get freezingRain => 'Lluvia Helada';
	@override String get lightSnow => 'Nieve Ligera';
	@override String get snow => 'Nieve';
	@override String get heavySnow => 'Nieve Intensa';
	@override String get snowGrains => 'Granos de Nieve';
	@override String get lightShowers => 'Chubascos Ligeros';
	@override String get showers => 'Chubascos';
	@override String get heavyShowers => 'Chubascos Intensos';
	@override String get lightSnowShowers => 'Chubascos de Nieve Ligeros';
	@override String get snowShowers => 'Chubascos de Nieve';
	@override String get thunderstorm => 'Tormenta';
	@override String get lightThunderstormsWithHail => 'Tormentas Ligeras con Granizo';
	@override String get thunderstormWithHail => 'Tormenta con Granizo';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$es extends Translations$settings$radio$pttKey$modes$en {
	_Translations$settings$radio$pttKey$modes$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get off => 'No';
	@override String get toggle => 'Alternar';
	@override String get hold => 'Mantener';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$es extends Translations$settings$radio$pttKey$descriptions$en {
	_Translations$settings$radio$pttKey$descriptions$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get off => 'El teclado no activa el PTT de la radio.';
	@override String get toggle => 'En modos de Fonía, la tecla PTT pone la radio en transmisión y, al pulsarla de nuevo, la devuelve a recepción. Vuelve a recepción por sí sola después de un minuto.';
	@override String get hold => 'En modos de Fonía, la radio transmite mientras mantienes pulsada la tecla PTT, hasta un minuto.';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$es extends Translations$settings$station$midi$codings$en {
	_Translations$settings$station$midi$codings$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get relative => 'Relativa (auto)';
	@override String get twos => 'Relativa (complemento a dos)';
	@override String get offset64 => 'Relativa (desplazamiento 64)';
	@override String get sign => 'Relativa (bit de signo)';
	@override String get absolute => 'Perilla absoluta';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$es extends Translations$settings$station$midi$control$en {
	_Translations$settings$station$midi$control$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · canal ${channel}';
	@override String note({required Object number, required Object channel}) => 'Nota ${number} · canal ${channel}';
	@override String pb({required Object channel}) => 'Pitch bend · canal ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$es extends Translations$settings$station$midi$targets$en {
	_Translations$settings$station$midi$targets$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO Grueso';
	@override String get vfoFine => 'VFO Fino';
	@override String get ptt => 'PTT';
	@override String get power => 'Potencia';
	@override String get wpm => 'Velocidad del Keyer';
	@override String get bandUp => 'Subir Banda';
	@override String get bandDown => 'Bajar Banda';
	@override String get modeNext => 'Modo Siguiente';
	@override String get passbandLow => 'Borde Inferior de la Banda de Paso';
	@override String get passbandHigh => 'Borde Superior de la Banda de Paso';
	@override String get afGain => 'Ganancia de AF';
	@override String get rfGain => 'Ganancia de RF';
	@override String get mute => 'Silenciar';
	@override String message({required Object n}) => 'Mensaje ${n}';
	@override String get stop => 'Detener la Transmisión';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$es extends Translations$settings$station$midi$ignored$en {
	_Translations$settings$station$midi$ignored$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get noRadio => 'sin radio';
	@override String get so2rOff => 'SO2R está desactivado';
	@override String get dataMode => 'no se sintoniza en un modo Digital';
	@override String get noPtt => 'esta radio no tiene un PTT que la aplicación pueda activar';
	@override String get notPhone => 'el PTT solo se activa en modos de Fonía';
	@override String get keyedElsewhere => 'ya activado desde otro lugar: no se toca';
	@override String get unsupported => 'la radio no lo indica';
	@override String get noMovement => 'sin movimiento';
	@override String get muteNeedsAf => 'esta radio silencia con su ganancia de AF: mueve antes una vez el control Ganancia de AF';
}

/// The flat map containing all translations for locale <es>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => 'Guardar',
			'common.ok' => 'OK',
			'common.cancel' => 'Cancelar',
			'common.delete' => 'Eliminar',
			'common.create' => 'Crear',
			'common.error' => 'Error',
			'common.close' => 'Cerrar',
			'common.done' => 'Listo',
			'common.revert' => 'Revertir',
			'common.callsign' => 'Indicativo',
			'common.clear' => 'Borrar',
			'common.dismiss' => 'Descartar',
			'common.copyDetails' => 'Copiar detalles',
			'common.expand' => 'Expandir',
			'common.collapse' => 'Contraer',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} y ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}, ${rest}',
			'onboarding.welcomeHeading' => '¡Bienvenido a Ham2K Power Logger!',
			'onboarding.welcomeBody' => 'Tenemos algunas preguntas para adaptarnos mejor a tus necesidades.',
			'onboarding.skip' => 'Omitir',
			'onboarding.kContinue' => 'Continuar',
			'onboarding.back' => 'Atrás',
			'onboarding.next' => 'Siguiente',
			'onboarding.done' => 'Listo',
			'onboarding.callsignTitle' => '¿Cuál es tu indicativo?',
			'onboarding.callsignBody' => 'Necesitas una licencia de radioaficionado para que esta aplicación te resulte útil',
			'onboarding.callsignLabel' => 'Indicativo del Operador',
			'onboarding.alreadyHaveAccount' => '¿Ya tienes una cuenta?',
			'onboarding.foundSiblingTitle' => '¿Vincular una cuenta existente?',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'Encontramos ${app} en este dispositivo. Vincula esta aplicación a la misma cuenta y aquí tendrás también tu indicativo y tus logs.',
			'onboarding.foundPoloBody' => 'Encontramos una versión anterior de Ham2K Portable Logger en este dispositivo. Vincula esta aplicación a la misma cuenta y aquí tendrás también tu indicativo y tus logs.',
			'onboarding.foundSiblingsBody' => 'Encontramos otras aplicaciones de Ham2K en este dispositivo. Vincula esta aplicación a una de sus cuentas y aquí tendrás también tu indicativo y tus logs.',
			'onboarding.linkWithApp' => ({required Object app}) => 'Vincular con ${app}',
			'onboarding.linkWithPolo' => 'Vincular con la cuenta de la versión anterior',
			'onboarding.setUpFresh' => 'Empezar de cero',
			'onboarding.activitiesTitle' => 'Actividades Favoritas',
			'onboarding.activitiesBody' => '¿Te interesa alguno de estos populares programas de activación?',
			'onboarding.activitiesFooter' => '(Puedes encontrar más opciones en la Configuración)',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'Sincronización en la Nube',
			'onboarding.syncBody' => 'Ham2K Log Filer guarda un respaldo de tus logs en la nube y los sincroniza entre todos los dispositivos donde usas aplicaciones de Ham2K.',
			'onboarding.syncPricing' => '¡Es gratuito! Pero con una suscripción de pago será más rápido.',
			'onboarding.syncLabel' => 'Habilitar Sincronización en la Nube',
			'onboarding.syncOffWarning' => 'ADVERTENCIA: esto aumenta el riesgo de perder los datos de tus operaciones, por ejemplo si tu dispositivo falla o se pierde.',
			'onboarding.notNow' => 'Ahora no',
			'onboarding.consentTitle' => 'Datos y Privacidad',
			'onboarding.consentUsageBody' => 'Para ayudarnos a mejorar la aplicación, nos gustaría recopilar datos de rendimiento, fallos y uso.',
			'onboarding.consentUsageLabel' => 'Compartir datos de uso de la aplicación',
			'onboarding.consentOperationBody' => 'Algunas funcionalidades pueden implicar compartir los datos de tus operaciones con otros usuarios. Puedes desactivarlo en cualquier momento.',
			'onboarding.consentOperationLabel' => 'Compartir Datos de Operación',
			'onboarding.finishingSetupTitle' => 'Terminando la configuración…',
			'onboarding.finishingSetup' => 'Descargando datos de referencia…',
			'startScreen.credits' => 'por KI2D y sus amigos',
			'testerOverlay.tape' => 'PRECAUCIÓN: EN OBRAS',
			'testerOverlay.warningTitle' => 'Esta aplicación todavía está en obras',
			'testerOverlay.warningBody' => 'La mayoría de las funcionalidades tienen superficies irregulares y hay riesgo de tropiezos por todas partes. Por favor, busca actualizaciones con regularidad.',
			'testerOverlay.whatsNew' => ({required Object build}) => 'Novedades del build ${build}',
			'testerOverlay.thanks' => '¡Gracias por poner tu log en riesgo para ayudarnos a mejorar esta aplicación!',
			'extensionsPanel.categoryActivity' => 'Actividades',
			'extensionsPanel.categoryAward' => 'Diplomas',
			'extensionsPanel.categoryContest' => 'Concursos',
			'extensionsPanel.categoryLookup' => 'Búsquedas de Indicativo',
			'extensionsPanel.categorySpots' => 'Fuentes de Spots',
			'extensionsPanel.categoryDashboard' => 'Paneles del Tablero',
			'extensionsPanel.categoryIntegration' => 'Integraciones',
			'extensionsPanel.categoryOther' => 'Otras Extensiones',
			'extensionsPanel.searchHint' => 'Buscar extensiones',
			'extensionsPanel.applying' => 'Activando los cambios de extensiones, esto puede tomar un momento…',
			'extensionsPanel.noMatches' => 'Ninguna extensión coincide con tu búsqueda',
			'extensionsPanel.installFromFile' => 'Instalar desde archivo…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'Versión ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => 'Captura ${n} de ${count}',
			'extensionsPanel.aboutSection' => 'Acerca de esta extensión',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => 'Captura anterior',
			'extensionsPanel.nextScreenshot' => 'Captura siguiente',
			'extensionsPanel.screenshotUnavailable' => 'Captura no disponible',
			'extensionsPanel.canReach' => 'Esta extensión puede acceder a',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}, mediante una conexión permanente',
			'extensionsPanel.canHoldLocalConnection' => 'Dispositivos de tu red local, mediante una conexión permanente',
			'extensionsPanel.canHearProgram' => ({required Object program}) => '${program} en tu red local, para escuchar lo que envía',
			'extensionsPanel.canSendProgram' => ({required Object program}) => '${program} en tu red local, para enviarle mensajes',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => '${program} en tu red local, para escuchar lo que envía y enviarle mensajes',
			'extensionsPanel.canUseLocation' => 'Tu ubicación',
			'extensionsPanel.canReadRadio' => 'Tu radio, swiches de antenas y rotores, para leer su configuración',
			'extensionsPanel.canControlRadio' => 'Tu radio, swiches de antenas y rotores, para controlarlos y transmitir: sintonía, potencia, CW, memorias de voz, PTT, antenas y rumbos',
			'extensionsPanel.canCommandRadioRaw' => 'Tu radio, para enviarle cualquier comando en su propio protocolo, incluidos los que transmiten o cambian su configuración',
			'extensionsPanel.canReadCluster' => 'El clúster DX, conectado como tú, para leer lo que envía',
			'extensionsPanel.canSpotCluster' => 'El clúster DX, conectado como tú, para publicar spots en tu nombre',
			'extensionsPanel.canCommandCluster' => 'El clúster DX, conectado como tú, para enviarle cualquier comando en tu nombre',
			'extensionsPanel.canSetUserAgent' => 'Identificarse ante los servidores con su propio nombre',
			'extensionsPanel.canChangeSettings' => 'Tu configuración, para cambiar cualquier ajuste, mediante sus comandos o por su cuenta; mediante sus comandos, también el modo desarrollador y los experimentos',
			'extensionsPanel.canControlLayouts' => 'Tus diseños, para cambiar entre ellos, traer un panel al frente y agregar diseños propios',
			'extensionsPanel.canControlTheme' => 'Los colores de la aplicación, para cambiarlos por encima de los tuyos en una vista, un diseño o un panel, mientras esté en ejecución',
			'extensionsPanel.canDownloadAnyUrl' => 'Archivos de datos de cualquier dirección web, por ejemplo una que tú le indiques',
			'extensionsPanel.canChangeDraft' => 'El contacto que estás registrando, para cambiar cualquiera de sus campos, incluido el indicativo, mientras escribes',
			'extensionsPanel.canCapture' => 'Tus QSOs capturados, para agregar contactos que registran otros programas, que se suman a la operación que los recibe, y cambiarlos o eliminarlos como lo hagan esos programas',
			'extensionsPanel.noCapabilities' => 'No pide nada fuera de la aplicación.',
			'extensionsPanel.sandboxNote' => 'Las extensiones se ejecutan aisladas: sin acceso a tus archivos y sin más red que la indicada aquí.',
			'extensionsPanel.installAction' => 'Instalar',
			'extensionsPanel.updateAction' => 'Actualizar',
			'extensionsPanel.installFailed' => 'No se pudo instalar esa extensión',
			'extensionsPanel.uninstallAction' => 'Eliminar',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => '¿Eliminar ${name}?',
			'extensionsPanel.uninstallBody' => 'Se eliminarán esta extensión y su configuración. Tus logs quedarán intactos.',
			'extensionsPanel.installedMessage' => ({required Object name}) => 'Se instaló ${name}',
			'extensionsPanel.installDownloading' => 'Descargando…',
			'extensionsPanel.installWaiting' => 'Esperando para instalar…',
			'extensionsPanel.installInstalling' => 'Instalando…',
			'extensionsPanel.installAwaitingApproval' => 'Esperando tu aprobación…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => 'Ya se está instalando ${name}.',
			'extensionsPanel.updatedTo' => ({required Object version}) => 'Actualizada a ${version}',
			'extensionsPanel.installIncomplete' => ({required Object name}) => 'La instalación de ${name} no se completó. Puede que haya que instalarla de nuevo.',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => 'No se pudo eliminar ${name}',
			'extensionsPanel.installedFrom' => ({required Object source}) => 'Descargada desde ${source}',
			'extensionsPanel.secretsTitle' => ({required Object name}) => 'Credenciales guardadas de ${name}',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => 'Estás instalando ${name} desde ${source}, pero la versión que tienes se instaló desde ${installedSource}. ¿Quieres darle acceso a los usuarios y contraseñas que guardaste para esa versión?',
			'extensionsPanel.secretsAllow' => 'Permitir',
			'extensionsPanel.secretsRemove' => 'Eliminarlas',
			'extensionsPanel.sourceHam2k' => 'el catálogo de Ham2K',
			'extensionsPanel.sourceFile' => 'un archivo',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => 'No se pudieron eliminar todas las credenciales guardadas de ${name}, así que no se instaló. La versión que tienes no ha cambiado.',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => 'No se pudieron copiar todas las credenciales guardadas a ${name}, así que no se instaló. La extensión a la que reemplaza no ha cambiado.',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'No se pudo determinar de dónde vino la versión instalada de ${name}, así que no se actualizó.',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => '${source} respondió ${status} para esa extensión.',
			'extensionsPanel.downloadTooLarge' => 'Esa descarga es demasiado grande para ser una extensión.',
			'extensionsPanel.downloadNotSecure' => 'Esa descarga redirigió a un sitio no seguro.',
			'extensionsPanel.catalogLoading' => 'Cargando el catálogo…',
			'extensionsPanel.catalogUnreachable' => 'Catálogo inaccesible',
			'extensionsPanel.builtIn' => 'Incorporada',
			'extensionsPanel.updateAvailableBadge' => 'Actualización disponible',
			'extensionsPanel.updatesAvailableTitle' => 'Actualizaciones de extensiones',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => 'Hay una actualización disponible para ${name}.',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} y ${count} más necesitan actualizarse.',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} necesitan actualizarse.',
			'extensionsPanel.pendingUpdatesSection' => 'Actualizaciones Pendientes',
			'extensionsPanel.updateAllAction' => 'Actualizar todas',
			'extensionsPanel.updatesUnderWay' => 'Esas actualizaciones ya están en curso.',
			'extensionsPanel.updatesNothingLeft' => 'Tus extensiones están al día.',
			'extensionsPanel.updatesNoticeAction' => 'Más información',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '¿Actualizar ${count} extensión?', other: '¿Actualizar ${count} extensiones?', ), 
			'extensionsPanel.upgradeDoneTitle' => 'Tus extensiones están listas',
			'extensionsPanel.upgradeDoneBody' => 'Ahora vienen del catálogo de extensiones de Ham2K, así que pueden actualizarse sin esperar a una nueva versión de la aplicación.',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'No se actualizaron: ${names}.',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => 'No pudieron ejecutarse: ${names}.',
			'extensionsPanel.upgradeDoneRefusedHint' => 'Siguen instaladas y marcadas en Configuración › Extensiones: si las actualizas allí, volverán a funcionar.',
			'extensionsPanel.upgradeDoneUnservedHint' => 'El catálogo no tiene un reemplazo directo para estas, así que busca allí extensiones que cubran lo que usabas.',
			'extensionsPanel.retiredQp' => 'QSO Parties',
			'extensionsPanel.retiredStateparks' => 'Eventos de Parques Estatales',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => '${count} de tus extensiones aún no han llegado. Se descargarán la próxima vez que se pueda acceder al catálogo de extensiones.',
			'extensionsPanel.runtimeDeadBody' => 'Tus extensiones no se iniciaron. Reiniciar la aplicación debería recuperarlas.',
			'extensionsPanel.refusedTitle' => 'Algunas extensiones no pudieron ejecutarse',
			'extensionsPanel.upgradeBusyTitle' => 'Todavía en preparación',
			'extensionsPanel.upgradeRuntimeDeadTitle' => 'Tus extensiones no están en ejecución',
			'extensionsPanel.restoreTitle' => 'Faltan algunas de tus extensiones',
			'extensionsPanel.restoreBody' => 'Estas extensiones que instalaste no están en este dispositivo. Podemos descargarlas de nuevo del catálogo de extensiones de Ham2K:',
			'extensionsPanel.restoreFromFile' => 'Instaladas desde un archivo. Instálalas de nuevo desde sus archivos, u olvídalas:',
			'extensionsPanel.restoreOtherCatalog' => 'Instaladas desde otro catálogo de extensiones, así que no están disponibles aquí:',
			'extensionsPanel.restoreForget' => 'Olvidar',
			'extensionsPanel.restoreInstall' => 'Instalar',
			'extensionsPanel.restoreLater' => 'Más tarde',
			'extensionsPanel.restoreInstalling' => 'Instalando tus extensiones…',
			'extensionsPanel.restoreDoneTitle' => 'Tus extensiones están de vuelta',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => 'Instaladas de nuevo: ${names}.',
			'extensionsPanel.restorePartialTitle' => 'No se pudieron instalar algunas extensiones',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'No se pudieron instalar: ${names}. Te las ofreceremos de nuevo la próxima vez que abras la aplicación.',
			'extensionsPanel.restoreBusyBody' => 'La aplicación todavía está preparando tus extensiones. Te ofreceremos estas de nuevo la próxima vez que abras la aplicación.',
			'extensionsPanel.restoreRuntimeDeadBody' => 'Las instalamos de nuevo, pero tus extensiones no se iniciaron. Reiniciar la aplicación debería recuperarlas.',
			'extensionsPanel.revokedTitle' => ({required Object name}) => 'Se retiró ${name}',
			'extensionsPanel.revokedBody' => 'El catálogo retiró esta versión, así que se deshabilitó.',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => 'Se deshabilitó ${name}',
			'extensionsPanel.forceDisabledBody' => 'Ham2K ha deshabilitado esta extensión por ahora.',
			'extensionsPanel.replacedTitle' => ({required Object name}) => 'Se reemplazó ${name}',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => '${replacement} ocupa su lugar. Puedes hacer el cambio en Extensiones.',
			'extensionsPanel.replacedBy' => ({required Object name}) => 'Reemplazada por ${name}',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'Reemplazada por ${name}, que ya tienes',
			'extensionsPanel.replaceAction' => 'Reemplazar',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => 'Su configuración pasa a ${replacement}, que ya tienes. Tus logs quedarán intactos.',
			'extensionsPanel.downloadHashMismatch' => 'Esa descarga no es la extensión que describía el catálogo.',
			'extensionsPanel.catalogVersionUnknown' => ({required Object version, required Object key}) => 'El catálogo no tiene la versión ${version} de ${key}.',
			'extensionsPanel.catalogLinkUnknown' => 'Ese enlace del catálogo no indica una versión de extensión.',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'El catálogo no tiene ninguna versión de ${key} en ese track.',
			'extensionsPanel.installFromLink' => 'Instalar desde enlace',
			'extensionsPanel.unstableReleaseWarning' => 'Esta es una versión inestable, que quien la publica aún no da por terminada. Puede funcionar mal, y seguirá recibiendo actualizaciones inestables.',
			'extensionsPanel.assistantWarning' => 'Esto es un asistente: observa todo lo que haces mientras operas y actúa en consecuencia sin que se lo pidas. Los asistentes tienen acceso directo a la configuración de la aplicación, pueden controlar tus diseños y pueden interrumpirte durante una operación. Instala uno solo si viene de una fuente en la que confíes de verdad.',
			'extensionsPanel.bleedingReleaseWarning' => 'Esta es una versión "Bleeding Edge": trabajo en curso que puede fallar o perder su configuración. Seguirá recibiendo actualizaciones "Bleeding Edge".',
			'extensionsPanel.channelUnstable' => 'Inestable',
			'extensionsPanel.channelBleeding' => 'Bleeding',
			'extensionsPanel.followsUnstable' => 'Recibe versiones inestables y estables',
			'extensionsPanel.followsBleeding' => 'Recibe versiones "Bleeding Edge", inestables y estables',
			'extensionsPanel.followStableAction' => 'Seguir solo versiones estables',
			'extensionsPanel.revokedBadge' => 'Retirada',
			'extensionsPanel.forceDisabledBadge' => 'Deshabilitada por Ham2K',
			'extensionsPanel.refusedBadge' => 'No se cargó',
			'extensionsPanel.downloadNotHttps' => 'Esa descarga no usa una conexión segura.',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => 'No se pudo contactar con ${source} para esa extensión.',
			'extensionsPanel.detailsAction' => 'Detalles',
			'extensionsPanel.installedFromFile' => 'Instalada desde un archivo',
			'extensionsPanel.detailsWhatItDoes' => 'Ofrece soporte para',
			'extensionsPanel.installedPreloaded' => 'Preinstalada',
			'extensionsPanel.hookAccount' => 'Inicio de sesión en cuentas',
			'extensionsPanel.hookCallNotes' => 'Notas de indicativo',
			'extensionsPanel.hookDataFile' => 'Datos offline',
			'extensionsPanel.hookExport' => 'Exportación',
			'extensionsPanel.hookLookup' => 'Búsquedas de indicativo',
			'extensionsPanel.hookScoring' => 'Puntuación',
			'extensionsPanel.hookSpots' => 'Spots',
			'extensionsPanel.hookHunting' => ({required Object program}) => 'Caza de ${program}',
			'extensionsPanel.hookActivating' => ({required Object program}) => 'Activación de ${program}',
			'extensionsPanel.suggestedSection' => 'Sugeridas',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => 'Más disponibles (${count})',
			'home.newOperation' => 'Nueva operación',
			'home.stationCallsign' => 'Indicativo de estación',
			'home.titleOptional' => 'Título (opcional)',
			'home.emptyList' => 'No hay ninguna operación. Crea una para empezar a registrar QSOs.',
			'home.quickLookup' => 'Búsqueda Rápida',
			'home.nav.operations' => 'Operaciones',
			'home.nav.chase' => 'Caza',
			'home.nav.logs' => 'Logs',
			'home.nav.maps' => 'Mapas',
			'home.nav.settings' => 'Configuración',
			'home.panels.operations' => 'Lista de Operaciones',
			'home.panels.operationsDescription' => 'Tus operaciones, las más recientes primero.',
			'home.panels.version' => 'Versión Actual',
			'home.panels.versionDescription' => 'La marca Ham2K, el nombre de esta aplicación y el build que estás usando.',
			'home.toggleNav' => 'Mostrar u ocultar las etiquetas de navegación',
			'home.logs.title' => 'Logs',
			'home.logs.titleFor' => 'Logs de',
			'home.logs.emptyCallsigns' => 'No hay ningún QSO registrado',
			'home.logs.emptyQsos' => ({required Object call}) => 'No hay QSOs de ${call}',
			'home.logs.mapNoSelection' => 'Selecciona un QSO para verlo en el mapa',
			'home.logs.searchHint' => 'Buscar indicativo o nombre',
			'home.logs.noSearchMatches' => 'Ningún QSO coincide con tu búsqueda',
			'home.logs.readFailed' => 'No se pudo leer este log',
			'home.logs.refreshFailed' => 'No se pudo actualizar este log, así que se muestra como se leyó la última vez',
			'home.logs.exportStale' => 'No se pudo actualizar este log, y una exportación no incluiría lo que cambió desde entonces',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'No se pudo leer ${n} QSO de este log', other: 'No se pudieron leer ${n} QSOs de este log', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'No se pudo leer ${n} QSO de este log, y una exportación lo dejaría fuera', other: 'No se pudieron leer ${n} QSOs de este log, y una exportación los dejaría fuera', ), 
			'home.logs.unreadable.details' => 'Detalles…',
			'home.logs.unreadable.title' => 'QSOs que no se pudieron leer',
			'home.logs.unreadable.intro' => 'Estos QSOs están almacenados en este dispositivo, pero sus datos están dañados, así que el log los deja fuera. Copia los detalles para enviarlos con una solicitud de soporte.',
			'home.logs.unreadable.notJson' => ({required Object detail}) => 'JSON inválido: ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'No es un registro de QSO: los datos son JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => 'Operación: ${title}',
			'home.logs.unreadable.unknownOperation' => 'Operación no encontrada en este dispositivo',
			'home.logs.unreadable.operationLookupFailed' => 'No se pudo buscar la operación',
			'home.logs.unreadable.storedData' => ({required Object count}) => 'Datos almacenados (${count} caracteres)',
			'home.logs.unreadable.copied' => 'Detalles copiados al portapapeles',
			'home.logs.unreadable.notCopied' => 'No se pudieron copiar los detalles',
			'home.logs.titleAll' => 'Todos los Logs',
			'home.logs.allCallsigns' => 'Todos los indicativos',
			'home.logs.noOperation' => 'No forma parte de ninguna operación',
			'home.logs.unsavedTitle' => 'Cambios sin guardar',
			'home.logs.unsavedBody' => 'Este QSO tiene cambios que no has guardado.',
			'home.logs.pendingDeleteBody' => 'Este QSO está marcado para eliminarse.',
			'home.logs.editGone' => 'No se guardó: ese QSO ya no está en este log.',
			'home.logs.discard' => 'Descartar',
			'home.logs.sheet.callsigns' => 'Indicativos de Estación',
			'home.logs.sheet.groupBy' => 'Agrupar por',
			'home.logs.sheet.period' => 'Período',
			'home.logs.groupBy.none' => 'Sin agrupar',
			'home.logs.groupBy.date' => 'Fecha',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => 'Continente desconocido',
			'home.logs.groupBy.unknownEntity' => 'Entidad desconocida',
			'home.logs.groupBy.unknownDate' => 'Sin fecha',
			'home.logs.period.thisMonth' => 'Este mes',
			'home.logs.period.last3Months' => 'Últimos 3 meses',
			'home.logs.period.thisYear' => 'Este año',
			'home.logs.period.lastYear' => 'Año pasado',
			'home.logs.period.allTime' => 'Desde siempre',
			'home.logs.period.custom' => 'Rango personalizado',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => 'en ${span}',
			'home.logs.periodTitle.custom' => 'Rango Personalizado',
			'home.logs.columns.date' => 'Fecha',
			'home.logs.columns.time' => 'Hora',
			'home.logs.columns.freq' => 'Frecuencia',
			'home.logs.columns.mode' => 'Modo',
			'home.logs.columns.call' => 'Indicativo',
			'home.logs.columns.name' => 'Nombre',
			'home.logs.columns.station' => 'Estación',
			'home.logs.columns.band' => 'Banda',
			'home.logs.columns.sent' => 'Env.',
			'home.logs.columns.rcvd' => 'Recib.',
			'home.logs.columns.grid' => 'Cuadrícula',
			'home.logs.columns.state' => 'Estado',
			'home.logs.columns.country' => 'País',
			'home.logs.columns.refs' => 'Refs',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => 'Importaciones',
			'home.logs.imports.adif' => 'Importar ADIF…',
			'home.logs.imports.adifDescription' => 'Agregar a tus logs los contactos de un archivo ADIF',
			'home.logs.imports.pullSection' => 'Descargar desde Servicios',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => 'Última descarga: ${date}',
			'home.logs.imports.neverPulled' => 'Nunca descargado: la primera descarga trae todo',
			'home.logs.imports.pullEverything' => 'Descargar todo',
			'home.logs.imports.pulling' => ({required Object service}) => 'Descargando desde ${service}…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => 'No se pudo descargar desde ${service}: ${error}',
			'home.logs.imports.pullsUnavailable' => 'Los servicios no están disponibles en este momento',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'Tarjeta QSL',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'Log de QSOs',
			'home.logs.panels.qsosDescription' => 'Los QSOs del indicativo seleccionado, en todas las operaciones.',
			'home.logs.panels.info' => 'Info',
			'home.logs.panels.infoDescription' => 'Total de QSOs, o la búsqueda de indicativo del QSO seleccionado.',
			'home.logs.panels.map' => 'Mapa',
			'home.logs.panels.mapDescription' => 'La ubicación del QSO seleccionado.',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Indicativo: ${calls}', other: 'Indicativos: ${calls}', ), 
			'home.logs.import.noStationCall' => 'Sin Indicativo de Estación',
			'home.logs.import.date' => ({required Object date}) => 'Fecha: ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => 'Rango de fechas: ${range}',
			'home.logs.import.skippedOne' => 'No se pudo leer 1 registro',
			'home.logs.import.skippedOther' => ({required Object count}) => 'No se pudieron leer ${count} registros',
			'home.logs.import.readingTitle' => 'Leyendo archivo ADIF…',
			'home.logs.import.parsingTitle' => 'Analizando registros…',
			'home.logs.import.comparingTitle' => 'Comparando con importaciones anteriores…',
			'home.logs.import.checkingTitle' => 'Buscando duplicados…',
			'home.logs.import.importingTitle' => 'Importando QSOs…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Kb',
			'home.logs.import.checkingDetail' => ({required Object done, required Object total}) => '${done} de ${total} verificados',
			'home.logs.import.parsingDetail' => ({required Object done, required Object total}) => '${done} de ${total} Kb',
			'home.logs.import.comparingDetail' => ({required Object done, required Object total}) => '${done} de ${total} comparados',
			'home.logs.import.importingDetail' => ({required Object imported, required Object total}) => '${imported} importados, de ${total}',
			'home.logs.review.sheet' => 'Conjuntos de Revisión',
			'home.logs.review.title' => 'Revisión',
			'home.logs.review.column' => 'Problema',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} QSO por revisar', other: '${n} QSOs por revisar', ), 
			'home.logs.review.pin' => 'Conservar para después',
			'home.logs.review.unpin' => 'Dejar de conservar',
			'home.logs.review.dismissAll' => 'Descartar todos',
			'home.logs.review.close' => 'Volver al log',
			'home.logs.review.dismiss' => 'Descartar',
			'home.logs.review.restore' => 'Restaurar',
			'home.logs.review.edited' => 'Editado después',
			'home.logs.review.empty' => 'No queda nada por revisar aquí',
			'home.logs.review.gone' => 'Ese conjunto de revisión ya no existe',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'cazando',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} y ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}, ${second} y más',
			'chase.station.title' => 'Estación Cazadora',
			'chase.station.stationLabel' => 'Estación: ',
			'chase.station.operatorLabel' => 'Op: ',
			'chase.station.noLocation' => 'Sin ubicación',
			'chase.periodInline.today' => 'hoy',
			'chase.periodInline.thisWeek' => 'esta semana',
			'chase.periodInline.last14Days' => 'en los últimos 14 días',
			'chase.periodInline.thisMonth' => 'este mes',
			'chase.periodStats.today' => 'Estadísticas de hoy',
			'chase.periodStats.thisWeek' => 'Estadísticas de esta semana',
			'chase.periodStats.last14Days' => 'Estadísticas de los últimos 14 días',
			'chase.periodStats.thisMonth' => 'Estadísticas de este mes',
			'chase.period.today' => 'Hoy',
			'chase.period.thisWeek' => 'Esta Semana',
			'chase.period.last14Days' => 'Últimos 14 Días',
			'chase.period.thisMonth' => 'Este Mes',
			'chase.goals.title' => 'Objetivos de Caza',
			'chase.goals.remove' => ({required Object name}) => 'Dejar de cazar ${name}',
			'chase.goals.extensionsTitle' => 'Más programas de caza',
			'chase.goals.setSetting' => ({required Object label}) => 'Establecer ${label}',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} no es una cuadrícula',
			'chase.panels.logging' => 'QSOs',
			'chase.panels.loggingDescription' => 'Controles de logging encima de los QSOs cazados en el período.',
			'chase.panels.info' => 'Info',
			'chase.panels.infoDescription' => 'El indicativo que se está registrando, o las estadísticas del período.',
			'chase.panels.spots' => 'Spots',
			'chase.panels.spotsDescription' => 'Estaciones con spots al aire, listas para cazar.',
			'chase.panels.map' => 'Mapa',
			'chase.panels.mapDescription' => 'Los QSOs del período y la estación que se está registrando.',
			'chase.claims.checking' => 'Revisando QSOs para la caza',
			'chase.claims.rebuilding' => ({required Object program}) => 'Revisando el log para ${program}',
			'chase.claims.progress' => ({required Object done, required Object total}) => '${done} de ${total} QSOs',
			'chase.notice.newRef' => ({required Object program}) => 'Nuevo ${program}',
			'chase.notice.newRefGuess' => ({required Object program}) => 'Probablemente nuevo ${program}',
			'chase.notice.newBand' => ({required Object program}) => 'Nueva banda ${program}',
			'chase.notice.newBandGuess' => ({required Object program}) => 'Probablemente nueva banda ${program}',
			'chase.notice.newMode' => ({required Object program}) => 'Nuevo modo ${program}',
			'chase.notice.newModeGuess' => ({required Object program}) => 'Probablemente nuevo modo ${program}',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program} sin confirmar',
			'chase.notice.programGuess' => ({required Object notice}) => 'Probablemente ${notice}',
			'chase.alerts.title' => 'Alertas',
			'chase.alerts.newRef' => 'Nueva referencia',
			'chase.alerts.newBand' => 'Nueva banda',
			'chase.alerts.newMode' => 'Nuevo modo',
			'chase.alerts.unconfirmed' => 'Sin confirmar',
			'chase.checklists' => 'Progreso de Caza',
			'chase.imports.importFrom' => ({required Object label}) => 'Importar ${label}',
			'chase.imports.pickTitle' => ({required Object file}) => 'Importar ${file} como',
			'chase.imports.done' => ({required Object count, required Object program, required Object file}) => 'Se importaron ${count} entradas de ${program} desde ${file}',
			'chase.imports.doneSkipped' => ({required Object count, required Object program, required Object file, required Object skipped}) => 'Se importaron ${count} entradas de ${program} desde ${file}, se omitieron ${skipped} que no se pudieron leer',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file} no tiene nada que ${program} pueda importar',
			'chase.imports.failed' => ({required Object program, required Object file}) => '${program} no pudo leer ${file}',
			'chase.imports.unreadable' => ({required Object program, required Object skipped, required Object file}) => '${program} no pudo leer ninguno de los ${skipped} registros de ${file}',
			'chase.imports.noProgram' => ({required Object file}) => 'Ningún programa de caza importa ${file}',
			'dialogs.operationDetails' => 'Detalles de la operación',
			'dialogs.activities' => 'Actividades',
			'dialogs.stationCallsign' => 'Indicativo de Estación',
			'dialogs.advanced' => 'Avanzado',
			'dialogs.operatingPosition' => 'Posición de Operación (multiestación)',
			'dialogs.stationOwnerCall' => 'Indicativo del Propietario de la Estación',
			'dialogs.assistance' => 'Asistencia',
			'dialogs.assistanceDescription' => 'Usar servicios de spotting y otras fuentes de información',
			'dialogs.selfSpotting' => 'Self-spotting',
			'dialogs.selfSpottingDescription' => 'Permitir funcionalidades que reportan los datos de tu propia frecuencia',
			'dialogs.disabledByRules' => ({required Object rules}) => 'Deshabilitado para cumplir las reglas de ${rules}',
			'dialogs.lookupDespiteAssistance.title' => '¿Buscar en línea?',
			'dialogs.lookupDespiteAssistance.body' => 'La asistencia está deshabilitada para esta operación. Buscar todos los QSOs usará servicios en línea como QRZ solo por esta vez.',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'La asistencia está deshabilitada para esta operación para cumplir las reglas de ${rules}. Buscar todos los QSOs usará servicios en línea como QRZ solo por esta vez.',
			'dialogs.lookupDespiteAssistance.action' => 'Buscar en Línea',
			'dialogs.notes' => 'Notas',
			'dialogs.deleteOperationTitle' => 'Eliminar Operación',
			'dialogs.purgeTestsTitle' => 'Purgar Operaciones de Prueba',
			'dialogs.purgeTestsBody' => 'Esto elimina permanentemente estas operaciones de prueba y sus QSOs. No se puede deshacer.',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Además, ${count} contacto de prueba que no pertenece a ninguna operación.', other: 'Además, ${count} contactos de prueba que no pertenecen a ninguna operación.', ), 
			'dialogs.purgeTestsAction' => 'Purgar',
			'dialogs.syncAllTitle' => '¿Reemplazar el log de este dispositivo?',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALL respalda y borra ${qsos} de este dispositivo, y luego vuelve a descargar el log de la cuenta desde el servidor. El respaldo se conserva en la base de datos de este dispositivo.',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} QSO aún no se ha sincronizado: el servidor nunca lo recibió y NO volverá.', other: '${n} QSOs aún no se han sincronizado: el servidor nunca los recibió y NO volverán.', ), 
			'dialogs.syncAllAction' => 'Borrar y Resincronizar',
			'dialogs.receivedPurgesTitle' => 'Operaciones de Prueba Eliminadas en Otro Dispositivo',
			'dialogs.receivedPurgesBody' => 'Estas se eliminaron como operaciones de prueba en otro dispositivo. ¿Eliminarlas aquí también? Esto las elimina permanentemente junto con sus QSOs y no se puede deshacer.',
			'dialogs.receivedPurgesAction' => 'Eliminar',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => 'Indicativo inválido: ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => 'Indicativos inválidos: ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => '${previous} ha operado hasta ahora. ${typed} se registrará en los nuevos contactos.',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'No se ha registrado ningún operador hasta ahora. ${typed} se registrará en los nuevos contactos.',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'Esta operación ya tiene contactos de ${calls}. ${typed} solo se registrará en los nuevos.',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Registrar también a ${typed} como operador del contacto ya registrado', other: 'Registrar también a ${typed} como operador de los ${count} contactos ya registrados', ), 
			'dialogs.callChange.operatorSeveralStations' => 'Al usar varias estaciones al aire, no se admiten operadores separados',
			'dialogs.callChange.contactsUnreadable' => 'No se pudieron leer los contactos de esta operación, así que cambiar un indicativo aquí no ofrecerá actualizarlos',
			'dialogs.callChange.restampFailed' => ({required Object error}) => 'No se pudieron actualizar los contactos ya registrados, así que no se cambió nada: ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object written, required Object planned}) => 'Se actualizaron ${written} de ${planned} contactos: el resto ya no está en esta operación',
			'operation.deletedReadOnly' => 'Esta operación está eliminada. Restáurala para registrar contactos o hacer cambios.',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSOs',
			'operation.tabs.info' => 'INFO',
			'operation.tabs.spots' => 'SPOTS',
			'operation.tabs.map' => 'MAPA',
			'operation.tabs.qsosPlain' => 'QSOs',
			'operation.tabs.clock' => 'Reloj',
			'operation.tabs.weather' => 'Clima',
			'operation.tabs.website' => 'Sitio Web',
			'operation.tabs.remoteScreen' => 'Pantalla Remota',
			'operation.tabs.solar' => 'Solar',
			'operation.tabs.radio' => 'Radio',
			'operation.tabs.summaries' => 'Resúmenes de la Operación',
			'operation.positions.nobodyYet' => 'Aún no hay otras posiciones de operación compartiendo esta operación.',
			'operation.positions.positionLabel' => ({required Object number}) => 'Pos: ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op: ${call}',
			'operation.positions.unnamedPosition' => 'Otra posición',
			'operation.positions.thisDevice' => 'Nuestra posición de operación',
			'operation.positions.nameIn' => ' en ',
			'operation.positions.panelTitle' => 'Posiciones',
			'operation.positions.panelDescription' => 'Lo que está registrando ahora mismo cada posición de operación que comparte esta operación.',
			'operation.deleteOperation' => 'Eliminar operación',
			'operation.loggingControlsStale' => 'Los campos de actividad pueden estar desactualizados: vuelve a abrir la operación para actualizarlos',
			'operation.scoringQsos' => 'Puntuando QSOs',
			'operation.vfoKeysNoFrequency' => 'No hay frecuencia desde la que sintonizar: escribe una, o conecta una radio',
			'operation.spotKeysNoneUp' => 'No hay más spots hacia arriba en la banda',
			'operation.spotKeysNoneDown' => 'No hay más spots hacia abajo en la banda',
			'operation.spotKeysNoMultUp' => 'No hay más multiplicadores nuevos hacia arriba en la banda',
			'operation.spotKeysNoMultDown' => 'No hay más multiplicadores nuevos hacia abajo en la banda',
			'operation.spotKeysWrappedUp' => 'Se saltó al extremo inferior de la banda',
			'operation.spotKeysWrappedDown' => 'Se saltó al extremo superior de la banda',
			'operation.generalOperation' => 'Operación General',
			'operation.lifecycle.paused' => 'En pausa',
			'operation.lifecycle.pausedFor' => ({required Object time}) => 'En pausa desde hace ${time}',
			'operation.lifecycle.completed' => 'Operación Completada',
			'operation.lifecycle.start' => 'Marcar el inicio',
			'operation.lifecycle.pause' => 'Pausar',
			'operation.lifecycle.continueOperation' => 'Continuar',
			'operation.lifecycle.restart' => 'Reiniciar',
			'operation.lifecycle.exports' => 'Exportaciones',
			'operation.lifecycle.end' => 'Finalizar operación',
			'operation.lifecycle.moveFailed' => 'No se pudo cambiar el estado de la operación',
			'operation.lifecycle.started' => 'Iniciada',
			'operation.lifecycle.restarted' => 'Reiniciada',
			'operation.lifecycle.restartedAfter' => ({required Object name, required Object time}) => '${name} tras ${time}',
			'operation.lifecycle.finished' => 'Finalizada',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object qsos, required Object time}) => '${name}, con ${qsos} en ${time}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => 'Última exportación\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => 'Última exportación el\n${date}',
			'operation.lifecycle.justNow' => 'ahora mismo',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'hace ${count} minuto', other: 'hace ${count} minutos', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'hace ${count} hora', other: 'hace ${count} horas', ), 
			'operation.titleFor' => ({required Object value}) => 'para ${value}',
			'operation.titleAt' => ({required Object value}) => 'en ${value}',
			'operation.segmentNow' => ({required Object description}) => 'Ahora ${description}',
			'operation.testOperationSuffix' => 'Prueba',
			'operation.menu.showRstFields' => 'Mostrar campos RST',
			'operation.menu.showStateField' => 'Mostrar campo de Estado',
			'operation.menu.showGridField' => 'Mostrar campo de Cuadrícula',
			'operation.menu.showOptionalFields' => 'Mostrar campos de logging opcionales',
			'operation.menu.includeOurExchange' => 'Incluir nuestro intercambio en los campos de logging',
			'operation.menu.showDeletedQsos' => 'Mostrar QSOs eliminados',
			'operation.menu.showDeletedOps' => 'Mostrar operaciones eliminadas',
			'operation.menu.showQsoNumbers' => 'Mostrar Números de QSO',
			'operation.menu.lookupAllQsos' => 'Buscar todos los QSOs',
			'operation.menu.loggingSettingsTitle' => 'Configuración de Logging',
			'operation.menu.actionsSection' => 'Acciones',
			'operation.layout.title' => 'Agregar un Panel',
			'operation.layout.availableSection' => 'Paneles disponibles',
			'operation.layout.panelSettings' => ({required Object panel}) => 'Configuración de ${panel}',
			'operation.layout.panelSettingsAction' => 'Configuración del Panel',
			'operation.layout.panelImportFile' => 'Importar desde Archivo…',
			'operation.layout.panelExportFile' => 'Exportar a Archivo…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => 'Guardado en ${location}',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'No se pudo guardar el archivo: ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'No se pudo leer ese archivo: ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => '${panel} no pudo aceptar ese archivo',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => '${panel} no pudo ejecutar ${entry}',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => '${panel} no pudo guardar su configuración',
			'operation.layout.viewName' => 'Vista de Operación',
			'operation.layout.viewOptions' => 'Opciones de diseño de la vista',
			'operation.layout.viewTitleBuiltIn' => 'Esta vista viene integrada en la aplicación, y su nombre también',
			'operation.layout.resetOptions' => 'Restaurar Valores por Defecto',
			'operation.layout.removePane' => 'Eliminar',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => '¿Restaurar ${panel} a sus valores por defecto?',
			'operation.layout.resetPaneConfirmBody' => 'Su título, encabezado y tamaño vuelven a los valores por defecto. El resto del diseño queda como está.',
			'operation.layout.resetViewConfirm' => '¿Restaurar esta vista a su diseño por defecto?',
			'operation.layout.resetViewConfirmBody' => 'Los paneles vuelven a su disposición por defecto, y las opciones de la vista y las de cada panel vuelven a los valores por defecto.',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => 'Configuración de Diseño de ${panel}',
			'operation.layout.paneTitle' => 'Título',
			'operation.layout.paneShowHeader' => 'Mostrar encabezado',
			'operation.layout.paneShowHeaderTabset' => 'Siempre visible mientras este panel comparta un grupo: el encabezado es la forma de llegar a los demás',
			'operation.layout.paneInherit' => 'Igual que la aplicación',
			'operation.layout.searchHint' => 'Buscar paneles',
			'operation.layout.noPanelsMatch' => 'Ningún panel coincide con tu búsqueda.',
			'operation.layout.nothingToAdd' => 'Esta vista ya tiene todos los paneles posibles',
			'operation.layout.addPanel' => ({required Object panel}) => 'Agregar ${panel}',
			'operation.layout.showPreview' => ({required Object panel}) => 'Vista previa de ${panel}',
			'operation.layout.missingExtension' => ({required Object name}) => 'Falta la extensión "${name}"',
			'operation.layout.missingExtensionEnable' => 'Habilitar',
			'operation.layout.missingExtensionInstall' => 'Instalar…',
			'operation.layout.missingExtensionWontRun' => 'Esta versión no se ejecutará. Actualízala en Configuración › Extensiones.',
			'operation.layout.missingExtensionUnavailable' => 'No disponible en esta aplicación',
			'operation.layout.missingExtensionNotInCatalog' => 'No está en el catálogo',
			'operation.layout.missingExtensionCatalogUnreachable' => 'No se pudo acceder al catálogo. Inténtalo de nuevo',
			'operation.layout.missingExtensionFailed' => 'Eso no funcionó. Inténtalo de nuevo',
			'operation.layout.previewUnavailable' => 'No se pudo mostrar la imagen de vista previa de este panel.',
			'operation.layout.nestedPaneTitle' => 'Más',
			'operation.layout.layouts.defaultName' => 'Por defecto',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'Diseño ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'Diseño: ${name}',
			'operation.layout.layouts.menuNew' => 'Nuevo…',
			'operation.layout.layouts.menuExport' => 'Exportar…',
			'operation.layout.layouts.menuImport' => 'Importar…',
			'operation.layout.layouts.menuTitle' => 'Diseños',
			'operation.layout.layouts.newTitle' => 'Nuevo Diseño',
			'operation.layout.layouts.editTitle' => 'Editar Diseño',
			'operation.layout.layouts.edit' => 'Editar',
			'operation.layout.layouts.duplicateCurrent' => 'Duplicar el diseño actual',
			'operation.layout.layouts.startFromDefault' => 'Empezar desde el diseño por defecto',
			'operation.layout.layouts.nameLabel' => 'Nombre',
			'operation.layout.layouts.descriptionLabel' => 'Descripción',
			'operation.layout.layouts.create' => 'Crear',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => '¿Guardar los cambios en "${name}"?',
			'operation.layout.layouts.leaveEditBody' => 'Este diseño tiene cambios que no has guardado.',
			'operation.layout.layouts.discard' => 'Descartar',
			'operation.layout.layouts.deleteTitle' => '¿Eliminar este diseño?',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => '¿Estás seguro de querer eliminar el diseño "${name}"?',
			'operation.layout.layouts.exportTitle' => 'Exportar Diseño',
			'operation.layout.layouts.exportPick' => 'Paneles a exportar',
			'operation.layout.layouts.tabSet' => 'Grupo de Tabs',
			'operation.layout.layouts.exportAction' => 'Exportar',
			'operation.layout.layouts.exported' => ({required Object location}) => 'Diseño guardado en ${location}',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'No se pudo exportar el diseño: ${error}',
			'operation.layout.layouts.importTitle' => 'Importar Diseño',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => 'Hecho para la vista ${view}: se omiten los paneles que solo tiene esa vista.',
			'operation.layout.layouts.viewHome' => 'Inicio',
			'operation.layout.layouts.viewOperation' => 'Operación',
			'operation.layout.layouts.viewLogs' => 'Logs',
			'operation.layout.layouts.viewChase' => 'Caza',
			'operation.layout.layouts.importAsNew' => 'Como un diseño nuevo',
			'operation.layout.layouts.importReplace' => 'En lugar de este diseño',
			'operation.layout.layouts.importAdd' => 'Agregado a este diseño',
			'operation.layout.layouts.importAddHint' => 'Los paneles se colocan en una nueva columna a la derecha.',
			'operation.layout.layouts.importPick' => 'Paneles a importar',
			'operation.layout.layouts.importReplaceSettings' => 'Reemplazar la configuración de los paneles ya configurados aquí',
			'operation.layout.layouts.importAction' => 'Importar',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} no es un diseño que esta aplicación pueda leer: ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'el texto no es YAML válido (línea ${line})',
			'operation.layout.layouts.problemNotLayoutFile' => 'no es un archivo de diseño de Ham2K',
			'operation.layout.layouts.problemNewerVersion' => 'fue creado por una versión más reciente de la aplicación',
			'operation.layout.layouts.problemNoArrangement' => 'no contiene ninguna disposición de paneles',
			'operation.layout.layouts.problemMalformed' => 'parte de él no sigue el formato de diseño',
			'operation.layout.layouts.problemTooLarge' => 'es demasiado grande',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'No se pudo abrir el archivo: ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'No se pudo importar el diseño: ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'No se pudo copiar el diseño: ${error}',
			'operation.layout.layouts.importNothing' => 'No se eligió ningún panel, así que no se importó nada.',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => 'Omitidos: ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => 'Se conservó ${panels}: la disposición para pantallas pequeñas no puede prescindir de él.',
			'operation.layout.layouts.notOffered' => 'No disponible en esta vista',
			'operation.layout.layouts.alreadyPlaced' => 'Ya está en este diseño',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => 'Necesita ${name}',
			'operation.layout.layouts.listRecoveredTitle' => 'No se pudieron leer los nombres de los diseños',
			'operation.layout.layouts.listRecoveredBody' => 'No se pudo leer la lista de diseños de esta vista. Todos los diseños siguen aquí, con un número en lugar de su nombre.',
			'operation.layout.editLayout' => 'Editar Diseño',
			'operation.layout.editingLayout' => 'Editando Diseño',
			'operation.layout.editingLayoutShort' => 'Editando',
			'operation.layout.revertLayout' => 'Descartar los cambios del diseño',
			'operation.layout.done' => 'Listo',
			'operation.layout.layoutUnreadableTitle' => 'No se pudo leer el diseño',
			'operation.layout.layoutUnreadableBody' => 'No se pudo leer tu diseño guardado, así que en su lugar se muestra la disposición por defecto. No se guardará sobre tu original hasta que elijas conservarla.',
			'operation.layout.layoutUnreadableAction' => 'Usar este diseño',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => 'No se pudo mostrar ${panel}',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: envió más de ${max} caracteres',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: su gráfico tiene más de ${max} elementos',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: su gráfico tiene más de ${max} niveles de anidación',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => 'No se pudo mostrar ${panel}: su gráfico no es autocontenido',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: su escena tiene más de ${max} capas',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: su escena tiene más de ${max} controles',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: parte de su escena tiene más de ${max} entradas',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: una cadena de la escena supera los ${max} caracteres',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => 'No se pudo mostrar ${panel}: su diseño tiene más de ${max} niveles de anidación',
			'operation.layout.panelRenderRetry' => 'Reintentar',
			'operation.layout.panelActionFailed' => 'Esa acción del panel falló. Inténtalo de nuevo.',
			'operation.layout.panels.loggingDescription' => 'El log y los campos de entrada',
			'operation.layout.panels.infoDescription' => 'Lo que sabemos de la estación que se está trabajando',
			'operation.layout.panels.infoTheme' => 'Tema',
			'operation.layout.panels.infoThemeApp' => 'Automático',
			'operation.layout.panels.infoThemeGray' => 'Gris',
			'operation.layout.panels.infoThemeMuted' => 'Atenuado',
			'operation.layout.panels.infoThemeContrast' => 'Contraste',
			'operation.layout.panels.infoThemeTeal' => 'Verde azulado',
			'operation.layout.panels.infoChecklistStyle' => 'Estilo de Lista de Verificación',
			'operation.layout.panels.infoHighlightPending' => 'Resaltar pendientes',
			'operation.layout.panels.infoHighlightWorked' => 'Resaltar trabajados',
			'operation.layout.panels.spotsDescription' => 'Spots de los clústeres y los programas de actividad',
			'operation.layout.panels.mapDescription' => 'Dónde están los contactos',
			'operation.layout.panels.summariesDescription' => 'Las estadísticas y puntuaciones de la operación, en las secciones y el orden que elijas',
			'operation.layout.panels.summariesSections' => 'Secciones y Orden',
			'operation.layout.panels.summariesDays' => 'Cada día',
			'operation.layout.panels.summariesReset' => 'Restablecer lista',
			'operation.layout.panels.summariesAllHidden' => 'Todas las secciones están ocultas. Elige cuáles mostrar en la configuración de este panel.',
			'operation.layout.panels.clockDescription' => 'Una esfera de reloj, en cualquier zona horaria',
			'operation.layout.panels.clockFace' => 'Esfera',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'Analógica',
			'operation.layout.panels.clockZone' => 'Zona Horaria',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'Este dispositivo',
			'operation.layout.panels.clockShowSeconds' => 'Mostrar segundos',
			'operation.layout.panels.weatherDescription' => 'Las condiciones actuales y de las próximas ocho horas, donde estás operando',
			'operation.layout.panels.weatherUseOperationLocation' => 'Usar la ubicación de la operación',
			'operation.layout.panels.weatherLocation' => 'Ubicación',
			'operation.layout.panels.weatherLocationDescription' => 'Una cuadrícula (FN31pr) o lat,lon. Se ignora mientras esté marcado \'Usar la ubicación de la operación\'.',
			'operation.layout.panels.weatherNoLocation' => 'Sin ubicación establecida. Dale una ubicación a este panel en su configuración, o colócalo dentro de una operación que tenga una.',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => 'No se pudo leer la ubicación ${location}. Usa una cuadrícula como FN31pr, o 42.36,-71.06.',
			'operation.layout.panels.weatherUnreachable' => 'No se pudo acceder a Open-Meteo. ¿Sin red? Se intentará de nuevo en breve.',
			'operation.layout.panels.weatherUnreadable' => 'Open-Meteo respondió, pero con algo ilegible. Se intentará de nuevo en breve.',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => 'ráfagas de ${speed}',
			'operation.layout.panels.panelAgeNow' => 'ahora mismo',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'hace ${count} min', other: 'hace ${count} min', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'hace ${count} h', other: 'hace ${count} h', ), 
			'operation.layout.panels.weatherConditions.unknown' => 'Desconocido',
			'operation.layout.panels.weatherConditions.sunny' => 'Soleado',
			'operation.layout.panels.weatherConditions.clear' => 'Despejado',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'Mayormente Soleado',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'Mayormente Despejado',
			'operation.layout.panels.weatherConditions.partlyCloudy' => 'Parcialmente Nublado',
			'operation.layout.panels.weatherConditions.cloudy' => 'Nublado',
			'operation.layout.panels.weatherConditions.foggy' => 'Niebla',
			'operation.layout.panels.weatherConditions.rimeFog' => 'Niebla Helada',
			'operation.layout.panels.weatherConditions.lightDrizzle' => 'Llovizna Ligera',
			'operation.layout.panels.weatherConditions.drizzle' => 'Llovizna',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => 'Llovizna Intensa',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => 'Llovizna Helada Ligera',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => 'Llovizna Helada',
			'operation.layout.panels.weatherConditions.lightRain' => 'Lluvia Ligera',
			'operation.layout.panels.weatherConditions.rain' => 'Lluvia',
			'operation.layout.panels.weatherConditions.heavyRain' => 'Lluvia Intensa',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => 'Lluvia Helada Ligera',
			'operation.layout.panels.weatherConditions.freezingRain' => 'Lluvia Helada',
			'operation.layout.panels.weatherConditions.lightSnow' => 'Nieve Ligera',
			'operation.layout.panels.weatherConditions.snow' => 'Nieve',
			'operation.layout.panels.weatherConditions.heavySnow' => 'Nieve Intensa',
			'operation.layout.panels.weatherConditions.snowGrains' => 'Granos de Nieve',
			'operation.layout.panels.weatherConditions.lightShowers' => 'Chubascos Ligeros',
			'operation.layout.panels.weatherConditions.showers' => 'Chubascos',
			'operation.layout.panels.weatherConditions.heavyShowers' => 'Chubascos Intensos',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => 'Chubascos de Nieve Ligeros',
			'operation.layout.panels.weatherConditions.snowShowers' => 'Chubascos de Nieve',
			'operation.layout.panels.weatherConditions.thunderstorm' => 'Tormenta',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'Tormentas Ligeras con Granizo',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'Tormenta con Granizo',
			'operation.layout.panels.websiteDescription' => 'Una página web de tu elección, en un panel',
			'operation.layout.panels.websiteUrl' => 'Dirección',
			'operation.layout.panels.websiteRefresh' => 'Actualizar',
			'operation.layout.panels.websiteRefreshNever' => 'Nunca',
			'operation.layout.panels.websiteRefresh1' => 'Cada minuto',
			'operation.layout.panels.websiteRefresh5' => 'Cada 5 minutos',
			'operation.layout.panels.websiteRefresh15' => 'Cada 15 minutos',
			'operation.layout.panels.websiteTitle' => 'Nombre del Panel',
			'operation.layout.panels.websiteRefreshNow' => 'Actualizar ahora',
			'operation.layout.panels.websiteNoUrl' => 'Aún no hay dirección. Abre la configuración de este panel para elegir una página.',
			'operation.layout.panels.websiteBadUrl' => 'Eso no parece una dirección web. Debe empezar con https://',
			'operation.layout.panels.websiteNotHttps' => 'Aquí solo se pueden mostrar direcciones https://.',
			'operation.layout.panels.websiteUnsupported' => 'En este sistema no se pueden mostrar páginas web en un panel.',
			'operation.layout.panels.websiteOpenExternally' => 'Abrir en el Navegador',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'No se pudo cargar la página: ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => 'Volver a ${site}',
			'operation.layout.panels.remoteScreenDescription' => 'Una pantalla, aplicación o ventana compartida por otro de tus dispositivos.',
			'operation.layout.panels.remoteScreenTarget' => 'Pantalla',
			'operation.layout.panels.remoteScreenChoose' => 'Elegir una pantalla…',
			'operation.layout.panels.remoteScreenPickerTitle' => 'Pantallas Compartidas',
			'operation.layout.panels.remoteScreenPickerEmpty' => 'Ninguno de tus dispositivos está compartiendo una pantalla. Activa Compartir pantallas y ventanas en Configuración → Otros Dispositivos, en el dispositivo que quieras ver.',
			'operation.layout.panels.remoteScreenUnset' => 'Ninguna pantalla elegida. Abre la configuración de este panel para elegir una de las que comparten tus otros dispositivos.',
			'operation.layout.panels.remoteScreenConnecting' => 'Conectando…',
			'operation.layout.panels.remoteScreenPeerAway' => 'Ese dispositivo no está conectado ahora mismo.',
			'operation.layout.panels.remoteScreenNotOffered' => 'Ese dispositivo dejó de compartir esta pantalla.',
			'operation.layout.panels.remoteScreenNoListener' => 'Ese dispositivo no puede aceptar conexiones: revisa su firewall.',
			'operation.layout.panels.remoteScreenNoLan' => 'Las pantallas solo se comparten por la red local, no por Bluetooth.',
			'operation.layout.panels.remoteScreenRefused' => 'Ese dispositivo no quiso compartir esta pantalla.',
			'operation.layout.panels.remoteScreenAdjust' => 'Ajustar Vista',
			'operation.layout.panels.remoteScreenDetail' => 'Detalle',
			'operation.layout.panels.remoteScreenDetailStandard' => 'Estándar',
			'operation.layout.panels.remoteScreenDetailHigh' => 'Alto',
			'operation.layout.panels.remoteScreenDetailMaximum' => 'Máximo',
			'operation.layout.panels.remoteScreenAdjustDone' => 'OK',
			'operation.layout.panels.remoteScreenZoomIn' => 'Acercar',
			'operation.layout.panels.remoteScreenZoomOut' => 'Alejar',
			'operation.layout.panels.remoteScreenStopped' => 'Esa pantalla o ventana ya no se está mostrando.',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'Ese dispositivo no pudo capturar esa pantalla: puede que necesite el permiso de Grabación de Pantalla.',
			'operation.layout.panels.remoteScreenNoAnswer' => 'Ese dispositivo no respondió. Puede que no tenga activado el uso compartido de pantallas.',
			'operation.layout.panels.remoteScreenNoMedia' => 'No se pudo abrir una conexión para la imagen. Revisa el firewall de este dispositivo.',
			'operation.layout.panels.remoteScreenWrongAddress' => 'Ese dispositivo rechazó la conexión para la imagen porque venía de otra dirección de red. Si este dispositivo está en más de una red, usa solo una.',
			'operation.layout.panels.solarDescription' => 'Condiciones solares y geomagnéticas, con propagación banda por banda',
			'operation.layout.panels.solarUnreachable' => 'No se pudo acceder a hamqsl.com. ¿Sin red? Se intentará de nuevo en breve.',
			'operation.layout.panels.solarUnreadable' => 'hamqsl.com respondió, pero no con datos que podamos usar. Se intentará de nuevo en breve.',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => 'Día',
			'operation.layout.panels.solarBandNight' => 'Noche',
			'operation.layout.panels.solarBandGood' => 'Buena',
			'operation.layout.panels.solarBandFair' => 'Regular',
			'operation.layout.panels.solarBandPoor' => 'Mala',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => 'Fuentes: ${primary}, ${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => 'La conexión tiene dificultades: se están omitiendo cuadros.',
			'operation.layout.panels.remoteScreenStalled' => 'Dejaron de llegar cuadros: puede que esta conexión sea demasiado lenta.',
			'operation.layout.panels.radioDescription' => 'El panel frontal de una radio: frecuencia, modo y potencia, bajo control CAT',
			'operation.layout.panels.radioStyle' => 'Estilo',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'Moderno',
			'operation.layout.panels.radioRadio' => 'Radio',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A: ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A: ninguna radio designada',
			'operation.layout.panels.radioNoRadio' => 'No hay ninguna radio para mostrar. Elige una en la configuración de este panel, o agrega una en Configuración de Estación.',
			'operation.layout.panels.radioNotConfigured' => 'Esta radio aún no está configurada. Elige su puerto o dirección en Configuración de Estación.',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => 'Radio no conectada',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'Conectar esta radio',
			'operation.layout.panels.radioDisconnect' => 'Desconectar esta radio',
			'operation.layout.panels.radioStopConnecting' => 'Dejar de conectar esta radio',
			'operation.layout.panels.radioStale' => 'SIN DATOS',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'SWR',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'SWR alto',
			'operation.layout.panels.rotatorNoRotator' => 'No hay ningún rotor para mostrar. Elige uno en la configuración de este panel, o agrega uno en Configuración de Estación.',
			'operation.layout.panels.rotatorNoLocation' => 'No hay ubicación en la que centrar el mapa. Establece una en la configuración de este panel.',
			'operation.layout.panels.rotatorDisconnected' => 'desconectado',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => 'no responde',
			'operation.layout.panels.rotatorResetView' => 'Volver a mostrar todo el mapa',
			'operation.layout.panels.mapResetView' => 'Volver a la vista propia del panel',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '${degrees}° el',
			'operation.layout.panels.rotatorNorth' => 'N',
			'operation.layout.panels.rotatorEast' => 'E',
			'operation.layout.panels.rotatorSouth' => 'S',
			'operation.layout.panels.rotatorWest' => 'O',
			'operation.layout.htmlPanelUnsupported' => 'Este panel necesita una vista web, que esta plataforma no ofrece',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'Este panel necesita un entorno aislado que la versión web no puede ofrecer',
			'operation.export.title' => 'Exportaciones de la Operación',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Exportaciones de la Operación: ${n} QSO', other: 'Exportaciones de la Operación: ${n} QSOs', ), 
			'operation.export.logTitle' => 'Exportaciones del Log',
			'operation.export.chaseTitle' => 'Exportaciones de Caza',
			'operation.export.filesTitle' => 'Exportaciones de Archivos',
			'operation.export.cloudSync' => 'Sincronización en la Nube Ham2K',
			'operation.export.syncNow' => 'Sincronizar Ahora',
			'operation.export.syncOff' => 'La sincronización está desactivada',
			'operation.export.syncFailed' => ({required Object error}) => 'Error al sincronizar: ${error}',
			'operation.export.syncNotRun' => 'La sincronización no se ejecutó. Revisa Sincronización en la Nube Ham2K en Configuración.',
			'operation.export.syncedOperation' => 'La operación está sincronizada',
			'operation.export.unsyncedOperation' => 'La operación tiene cambios sin sincronizar',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} QSO en esta operación', other: '${n} QSOs en esta operación', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} QSO por exportar', other: '${n} QSOs por exportar', ), 
			'operation.export.progressTitle' => 'Exportando',
			'operation.export.progressCount' => ({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${done} de ${n} QSO', other: '${done} de ${n} QSOs', ), 
			'operation.export.qsosSynced' => ({required Object total}) => 'Los ${total} QSOs están sincronizados',
			'operation.export.qsosPending' => ({required Object pending, required Object total}) => '${pending} de ${total} QSOs pendientes de sincronizar',
			'operation.export.eventsSynced' => ({required Object total}) => '${total} marcadores de evento sincronizados',
			'operation.export.eventsPending' => ({required Object pending, required Object total}) => '${pending} de ${total} marcadores de evento pendientes',
			'operation.export.loading' => 'Cargando opciones de exportación…',
			'operation.export.noOptions' => 'No hay formatos de exportación disponibles (¿el motor de extensiones aún se está iniciando?)',
			'operation.export.nothingLogged' => 'Aún no hay nada que exportar: esta operación no tiene QSOs.',
			'operation.export.share' => 'Compartir',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Guardar ${n} archivo', other: 'Guardar ${n} archivos', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Compartir ${n} archivo', other: 'Compartir ${n} archivos', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Exportar ${n} archivo', other: 'Exportar ${n} archivos', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Descargar ${n} archivo', other: 'Descargar ${n} archivos', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Guardar ${n} archivo combinado', other: 'Guardar ${n} archivos combinados', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Guardar ${n} archivo', other: 'Guardar los ${n} archivos', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Compartir ${n} archivo combinado', other: 'Compartir ${n} archivos combinados', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Compartir ${n} archivo', other: 'Compartir los ${n} archivos', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Exportar ${n} archivo combinado', other: 'Exportar ${n} archivos combinados', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Exportar ${n} archivo', other: 'Exportar los ${n} archivos', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Descargar ${n} archivo combinado', other: 'Descargar ${n} archivos combinados', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Descargar ${n} archivo', other: 'Descargar los ${n} archivos', ), 
			'operation.export.saveOne' => ({required Object name}) => 'Guardar ${name}',
			'operation.export.shareOne' => ({required Object name}) => 'Compartir ${name}',
			'operation.export.exportOne' => ({required Object name}) => 'Exportar ${name}',
			'operation.export.downloadOne' => ({required Object name}) => 'Descargar ${name}',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Almacenar ${n} archivo', other: 'Almacenar ${n} archivos', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Almacenar ${n} archivo combinado', other: 'Almacenar ${n} archivos combinados', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Almacenar ${n} archivo', other: 'Almacenar los ${n} archivos', ), 
			'operation.export.settingsButton' => 'Configuración de exportación',
			'operation.export.settingsTitle' => 'Configuración de Exportación',
			'operation.export.compactFileNames.title' => 'Usar nombres de archivos compactos',
			'operation.export.compactFileNames.descriptionOn' => 'Nombres cortos, pensados para subir logs, como N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => 'Nombres legibles, como 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => 'Incluir información privada',
			'operation.export.includePrivateData.descriptionOn' => 'Se incluyen nombres, direcciones, correos electrónicos, cuadrículas y notas',
			'operation.export.includePrivateData.descriptionOff' => 'Se omiten nombres, direcciones, correos electrónicos, cuadrículas y notas',
			'operation.export.includePrivateData.note' => 'La Exportación ADIF Completa siempre incluye todo',
			'operation.export.resultTitle' => 'Exportación completada',
			'operation.export.resultFailedTitle' => 'Exportación fallida',
			'operation.export.resultPartialTitle' => 'Exportación incompleta',
			'operation.export.replaceTitle' => '¿Reemplazar los archivos existentes?',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${names} ya está en esta carpeta. ¿Reemplazarlo?', other: '${count} de estos archivos ya están en esta carpeta: ${names}. ¿Reemplazarlos?', ), 
			'operation.export.replaceConfirm' => 'Reemplazar',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'No se pudo crear este archivo:', other: 'No se pudieron crear estos archivos:', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} archivo exportado a ${path}', other: '${n} archivos exportados a ${path}', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} archivo exportado: ${path}', other: '${n} archivos exportados: ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} archivo compartido', other: '${n} archivos compartidos', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} archivo descargado', other: '${n} archivos descargados', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'Error al exportar: ${error}',
			'operation.export.stash.needsEmailTitle' => 'Agrega primero una dirección de correo electrónico',
			'operation.export.stash.needsEmailBody' => 'El Almacén de Ficheros Ham2K envía tus archivos a la dirección de correo electrónico de tu cuenta LoFi, y con ella inicias sesión en stash.ham2k.net. Tu cuenta aún no tiene una confirmada: agrégala en Configuración › Sincronización en la Nube.',
			'operation.export.stash.openSyncSettings' => 'Abrir Sincronización en la Nube',
			'operation.export.stash.replaceTitle' => 'El envío reciente será reemplazado',
			'operation.export.stash.replaceBody' => ({required Object name}) => 'Enviaste “${name}” hace menos de 6 horas y aún no se ha descargado. Las cuentas gratuitas solo conservan un envío a la vez, así que enviar ahora lo reemplaza.',
			'operation.export.stash.replaceConfirm' => 'Enviar de todas formas',
			'operation.export.stash.failedTitle' => 'No se pudo enviar al Almacén de Ficheros Ham2K',
			'operation.export.stash.sentTitle' => 'Enviado al Almacén de Ficheros Ham2K',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Puedes recuperar este archivo visitando **[stash.ham2k.net](https://stash.ham2k.net)** desde cualquier navegador.', other: 'Puedes recuperar estos archivos visitando **[stash.ham2k.net](https://stash.ham2k.net)** desde cualquier navegador.', ), 
			'operation.export.stash.mayHaveArrived' => 'El Almacén de Ficheros no respondió: puede que el archivo haya llegado de todos modos. Revisa stash.ham2k.net antes de volver a enviarlo',
			'operation.export.stash.notSent' => 'no enviado',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Este archivo no llegó:', other: 'Estos ${n} archivos no llegaron:', ), 
			'operation.export.stash.emailOffer' => 'O, para tu comodidad, podemos enviarte un correo electrónico con un enlace directo.',
			'operation.export.stash.emailMe' => 'Enlace por email',
			'operation.export.stash.emailSent' => 'Te enviamos un enlace de descarga por correo electrónico.',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'No se pudo enviar el correo electrónico: ${error}',
			'operation.export.stash.freeTier' => 'Las cuentas gratuitas solo pueden archivar un fichero de cada vez. Los suscriptores pueden archivar tantos como quieran.',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} archivo enviado al Almacén de Ficheros Ham2K (stash.ham2k.net)', other: '${n} archivos enviados al Almacén de Ficheros Ham2K (stash.ham2k.net)', ), 
			'operation.export.push.title' => 'Sincronizar y Enviar a Servicios',
			'operation.export.push.pushOnlyTitle' => 'Enviar a Servicios',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} QSO por enviar', other: '${n} QSOs por enviar', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} por eliminar', other: '${n} por eliminar', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} QSO por enviar a ${destination}', other: '${n} QSOs por enviar a ${destination}', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Se envió ${n} QSO', other: 'Se enviaron los ${n} QSOs', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Se envió ${n} QSO a ${destination}', other: 'Se enviaron los ${n} QSOs a ${destination}', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} QSO enviado', other: '${n} QSOs enviados', ), 
			'operation.export.push.nothingToSend' => 'Nada para enviar',
			'operation.export.push.done' => 'Listo',
			'operation.export.push.pending' => ({required Object count}) => '${count} pendientes',
			'operation.export.push.completed' => ({required Object count}) => '${count} completados',
			'operation.export.push.button' => 'Enviar',
			'operation.export.push.buttonFor' => ({required Object name}) => 'Enviar: ${name}',
			'operation.export.push.progress' => ({required Object done, required Object total}) => 'Enviando ${done} de ${total}…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Falló ${n}: ${error}', other: 'Fallaron ${n}, el primero: ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => 'Error al enviar: ${error}',
			'operation.export.push.timedOut' => 'El servicio tardó demasiado en responder, así que el envío se detuvo. Vuelve a enviar para terminar.',
			'operation.export.push.loadFailed' => ({required Object error}) => 'No se pudieron comprobar los servicios: ${error}',
			'operation.export.push.checkFailed' => 'No se pudo comprobar',
			'operation.export.push.review' => 'Revisar',
			'operation.export.push.reviewFor' => ({required Object name}) => 'Revisar los QSOs que ${name} no aceptó',
			'operation.export.push.reviewNotKept' => 'Por razones inesperadas, no se pudo preparar la lista de errores y otros problemas para revisar. Vuelve a enviar para intentarlo de nuevo.',
			'operation.spots.empty' => 'Ningún spot coincide con tus filtros',
			'operation.spots.disabledNoLocal' => 'Spots deshabilitados para esta operación, sin entradas manuales',
			'operation.spots.disabledLocalOff' => 'Spots deshabilitados para esta operación, habilita Spots Locales en Configuración › Spotting',
			'operation.spots.error' => ({required Object error}) => 'Error al cargar los spots: ${error}',
			'operation.spots.unknownBand' => 'Otra',
			'operation.spots.auto' => 'Automático',
			'operation.spots.autoValue' => ({required Object value}) => 'Automático (Actualmente ${value})',
			'operation.spots.valueAuto' => ({required Object value}) => '${value} (Auto)',
			'operation.spots.any' => 'Cualquiera',
			'operation.spots.allBands' => 'Todas las Bandas',
			'operation.spots.allModes' => 'Todos los Modos',
			'operation.spots.phoneAndCw' => 'Fonía y Telegrafía',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} spot', other: '${count} spots', ), 
			'operation.spots.spotsCountFiltered' => ({required Object count, required Object total}) => 'Mostrando ${count} de ${total} spots',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Actualiza para ver ${count} novedad', other: 'Actualiza para ver ${count} novedades', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} minutos',
			'operation.spots.callsOfNote' => 'Indicativos con Notas',
			'operation.spots.yourSpots' => 'Tus Spots',
			'operation.spots.picks' => 'Selección de Asistentes',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} spot oculto por ${names}', other: '${count} spots ocultos por ${names}', ), 
			'operation.spots.showHidden' => 'Mostrar',
			'operation.spots.hideHidden' => 'Ocultar',
			'operation.spots.allSpots' => 'Todos los Spots',
			'operation.spots.continents.af' => 'África',
			'operation.spots.continents.as' => 'Asia',
			'operation.spots.continents.eu' => 'Europa',
			'operation.spots.continents.na' => 'Norteamérica',
			'operation.spots.continents.oc' => 'Oceanía',
			'operation.spots.continents.sa' => 'Sudamérica',
			'operation.spots.continents.an' => 'Antártida',
			'operation.spots.filters.title' => 'Filtrar Spots',
			'operation.spots.filters.band' => 'Banda',
			'operation.spots.filters.mode' => 'Modo',
			'operation.spots.filters.age' => 'Antigüedad',
			'operation.spots.filters.sources' => 'Fuentes',
			'operation.spots.filters.continent' => 'Continente',
			'operation.spots.filters.sorting' => 'Ordenar por',
			'operation.spots.filters.sortByTime' => 'Tiempo',
			'operation.spots.filters.sortByFrequency' => 'Frecuencia',
			'operation.spots.filters.sortByWanted' => 'Más Buscados',
			'operation.spots.filters.groupByBand' => 'Agrupar por Banda',
			'operation.spots.filters.groupCallsWithNotes' => 'Agrupar Indicativos con Notas',
			'operation.spots.filters.alertingOnly' => 'Solo Spots con Alertas',
			'operation.spots.filters.sourceNoReply' => 'Sin respuesta',
			'operation.spots.filters.sourceError' => 'Error',
			'operation.spots.filters.sourceLocal' => 'Ingresados aquí',
			'operation.spots.unavailableTitle' => 'Spots no disponibles',
			'operation.spots.unavailableText' => ({required Object sources}) => 'Sin respuesta de ${sources}.',
			'operation.spots.failedTitle' => 'Error en la fuente de spots',
			'operation.spots.failedText' => ({required Object sources}) => 'Se recibió un error de ${sources}.',
			'operation.spots.slideLogIt' => 'Registrar',
			'operation.spots.slideIgnore' => 'Ignorar',
			'operation.spots.slideRestore' => 'Restaurar',
			'operation.spots.logConflict.title' => 'El panel de logging está ocupado',
			'operation.spots.logConflict.editingBody' => 'Estás editando un contacto registrado. ¿Registrar este spot en su lugar, o volver y terminar la edición?',
			'operation.spots.logConflict.composingBody' => 'Empezaste a ingresar un contacto. ¿Registrar este spot en su lugar, o volver y terminar lo que estabas escribiendo?',
			'operation.spots.logConflict.goBack' => 'Volver',
			'operation.spots.logConflict.clearAndLog' => 'Borrar y registrar spot',
			'operation.import.integrationsTitle' => 'Integraciones',
			'operation.import.integrationSettingsButton' => ({required Object title}) => 'Configuración de ${title}',
			'operation.import.manageIntegrationExtensions' => 'Gestionar tus extensiones de integración…',
			'operation.import.importAdifAction' => 'Importar QSOs desde ADIF',
			'operation.import.protocolStatusReceiving' => 'Recibiendo datos',
			'operation.import.protocolStatusNoData' => 'No se han recibido datos recientemente',
			'operation.import.protocolBindError' => ({required Object error}) => 'No se pudo empezar a escuchar: ${error}',
			'operation.import.protocolPortShared' => 'Puerto en uso por otra aplicación',
			'operation.import.captureFailed' => ({required Object error}) => 'No se pudieron guardar los QSOs entrantes y se está reintentando: ${error}',
			'operation.import.listenFor' => ({required Object program}) => 'Escuchar a ${program}',
			'operation.import.listenerOffer' => ({required Object program}) => 'Instala su extensión para capturar los QSOs que registra ${program}',
			'operation.import.heardSectionTitle' => 'A la escucha de QSOs',
			'operation.import.senderThisComputer' => 'Esta computadora',
			'operation.import.senderNetwork' => 'La red',
			'operation.import.senderNothingHeard' => 'Nada todavía',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name} (${address})',
			'operation.import.thisDeviceNoAddress' => '(esta computadora no está en ninguna red)',
			'operation.import.senderApps' => ({required Object apps, required Object address}) => '${apps} en ${address}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => '${apps} en esta computadora',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => '${apps} en la red',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} QSO agregado', other: '${count} QSOs agregados', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} QSO en espera', other: '${count} QSOs en espera', ), 
			'operation.import.senderAddToOperation' => 'Agregar a la operación',
			'operation.import.senderAddToChasing' => 'Agregar a Caza',
			'operation.import.senderStopAdding' => 'Dejar de agregar',
			'operation.import.stationMismatch' => ({required Object call}) => 'Registrado como ${call}, que no es la estación de esta operación',
			'operation.import.stationMismatchChasing' => ({required Object call}) => 'Registrado como ${call}, que no es la estación de caza',
			'operation.import.discardAction' => 'Descartar',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} QSO nuevo de ${programs}', other: '${count} QSOs nuevos de ${programs}', ), 
			'operation.import.gapDialogTitle' => '¿Incluir capturas anteriores?',
			'operation.import.gapDialogBody' => ({required Object count}) => 'Antes se capturaron ${count} QSOs más, previos a una interrupción en los datos. ¿Incluirlos también?',
			'operation.import.gapDialogRecentOnly' => 'Solo los recientes',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => 'Incluir los ${count}',
			'map.outlineIssue.link' => '¿Problemas?',
			'map.outlineIssue.title' => 'Informar un problema con un contorno',
			'map.outlineIssue.reference' => 'Qué contorno',
			'map.outlineIssue.severity' => '¿Qué tan grave es?',
			'map.outlineIssue.minor' => 'Detalle menor',
			'map.outlineIssue.major' => 'Algo serio',
			'map.outlineIssue.explanation' => '¿Qué está mal?',
			'map.outlineIssue.explanationHint' => 'En qué falla el contorno, y dónde',
			'map.outlineIssue.send' => 'Enviar',
			'map.outlineIssue.sending' => 'Enviando tu informe, gracias',
			'map.outlineIssue.copy' => 'Copiar informe',
			'map.outlineIssue.notSent' => 'No se pudo enviar el informe',
			'map.outlineIssue.copied' => 'Informe copiado',
			'map.outlineIssue.notCopied' => 'No se pudo copiar el informe',
			'map.outlinesDisclaimer' => 'Los contornos son solo orientativos. ¡Investiga por tu cuenta!',
			'map.outlinesCredit' => ({required Object sources}) => 'Contornos: ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => 'Límites: ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => 'Instalaciones: ${sources}',
			'map.fullCredits' => 'Créditos completos de los datos',
			'map.fewerCredits' => 'Menos créditos',
			'map.emptyState' => 'No hay ninguna ubicación de QSO.\nLos QSOs con cuadrícula, estado o país aparecerán aquí.',
			'map.unavailable' => 'El mapa no está disponible en este momento.',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH: ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => 'Plano',
			'map.globe' => 'Globo',
			'map.zoomIn' => 'Acercar',
			'map.zoomOut' => 'Alejar',
			'map.resetNorth' => 'Orientar al norte',
			'map.postcard.button' => 'Postal de la Operación',
			'map.postcard.title' => ({required Object title}) => 'Postal de ${title}',
			'map.postcard.portrait' => 'Vertical',
			'map.postcard.landscape' => 'Horizontal',
			'map.postcard.square' => 'Cuadrada',
			'map.postcard.save' => 'Guardar…',
			'map.postcard.download' => 'Descargar',
			'map.postcard.share' => 'Compartir',
			'map.postcard.copy' => 'Copiar',
			'map.postcard.copied' => 'Copiada al portapapeles',
			'map.postcard.saved' => ({required Object path}) => 'Guardada en ${path}',
			'map.postcard.downloaded' => ({required Object name}) => 'Se descargó ${name}',
			'map.postcard.savedMany' => ({required Object count, required Object path}) => 'Se guardaron ${count} imágenes en ${path}',
			'map.postcard.savedFiles' => ({required Object names}) => 'Guardado: ${names}',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error}, aunque ya se habían guardado ${names}',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${error}, aunque ya se había guardado la primera página', other: '${error}, aunque ya se habían guardado las primeras ${count} páginas', ), 
			'map.postcard.saveToPhotos' => 'Guardar en Fotos',
			'map.postcard.saveToGallery' => 'Guardar en la Galería',
			'map.postcard.saveToFiles' => 'Guardar en Archivos…',
			'map.postcard.savedToPhotos' => 'Guardada en Fotos',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => 'Se guardaron ${count} imágenes en Fotos',
			'map.postcard.savedToGallery' => 'Guardada en la galería',
			'map.postcard.savedManyToGallery' => ({required Object count}) => 'Se guardaron ${count} imágenes en la galería',
			'map.postcard.photosDenied' => 'El acceso a Fotos está desactivado para esta aplicación: permite Agregar solo fotos en Configuración',
			'map.postcard.photosRestricted' => 'Agregar a Fotos está restringido en este dispositivo, por Tiempo en pantalla o por un perfil del dispositivo',
			'map.postcard.downloadedMany' => ({required Object count}) => 'Descargando ${count} imágenes: permítelas si el navegador pregunta',
			'map.postcard.mapLeftOut' => 'El mapa no cargó, así que se omitió',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome}: el mapa no cargó, así que se omitió',
			'map.postcard.continued' => ({required Object title}) => '${title} (continuación)',
			'map.postcard.previousPage' => 'Página anterior',
			'map.postcard.nextPage' => 'Página siguiente',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => 'Página ${page} de ${count}',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} Q', other: '${count} Qs', ), 
			'map.postcard.options' => 'Opciones de la Postal',
			'map.postcard.bandLegend' => 'Mostrar leyenda de bandas',
			'map.postcard.grayline' => 'Mostrar línea gris',
			'map.postcard.sectionsAndOrder' => 'Secciones del Resumen y Orden',
			'map.postcard.sectionDays' => 'Cada día',
			'map.postcard.reset' => 'Restablecer',
			'map.postcard.failed' => ({required Object error}) => 'No se pudo crear la postal: ${error}',
			'map.postcard.mapNotReady' => 'El mapa no terminó de cargar. Revisa la conexión e inténtalo de nuevo.',
			'map.postcard.saveFailed' => ({required Object error}) => 'No se pudo guardar la postal: ${error}',
			'map.postcard.copyFailed' => 'El portapapeles no aceptó la imagen. Inténtalo de nuevo.',
			'map.postcard.shareFailed' => 'No se pudo compartir la postal. Inténtalo de nuevo.',
			'map.postcard.fileName' => 'postal',
			'mapsView.title' => 'Mapas',
			'mapsView.searchHint' => 'Busca parques, cumbres y más',
			'mapsView.activities' => 'Actividades',
			'mapsView.layers' => 'Capas',
			'mapsView.baseMap' => 'Mapa base',
			'mapsView.satellite' => 'Satélite (Esri)',
			'mapsView.facilities' => 'Instalaciones de parques',
			'mapsView.boundaries' => 'Límites',
			'mapsView.currentLocation' => 'Ubicación actual',
			'mapsView.noMatches' => ({required Object text}) => 'Nada coincide con “${text}”',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} referencia en ${where}', other: '${count} referencias en ${where}', ), 
			'mapsView.startOperation' => 'Iniciar una operación con estas referencias',
			'activitiesView.title' => 'Actividades',
			'activitiesView.activitiesCountZero' => 'Sin Actividades Seleccionadas',
			'activitiesView.activitiesCountOne' => '1 actividad',
			'activitiesView.activitiesCountOther' => ({required Object count}) => '${count} actividades',
			'activitiesView.empty' => 'No hay ninguna actividad: usa Sugerencias y Búsqueda abajo para agregar una',
			'activitiesView.removeActivity' => 'Eliminar',
			'activitiesView.openReferenceLink' => ({required Object name}) => 'Abrir ${name}',
			'activitiesView.editActivity' => 'Editar actividad',
			'activitiesView.chooseLocation' => 'Elige en cuál de sus ubicaciones estás',
			'activitiesView.changeLocation' => ({required Object location}) => 'En ${location}. Cambiar ubicación',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${location} (de ${count} ubicación)', other: '${location} (de ${count} ubicaciones)', ), 
			'activitiesView.manageExtensions' => 'Gestionar Extensiones',
			'activitiesView.manage' => 'Gestionar',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'Tipos de Actividad: ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'Tipos de Actividad: ${first} y ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'Tipos de Actividad: ${first}, ${second} y ${more} más',
			'activitiesView.reference' => 'Referencia',
			'activitiesView.invalidReference' => 'No válida',
			'activitiesView.duplicateReference' => 'Ya agregada',
			'activitiesView.gpsOrReference.title' => '¿Qué ubicación debemos usar?',
			'activitiesView.gpsOrReference.body' => ({required Object distance, required Object ref}) => 'Tu ubicación GPS está a ${distance} de ${ref}',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object distance, required Object other}) => '${ref} está a ${distance} de ${other}',
			'activitiesView.gpsOrReference.gps' => 'Ubicación GPS',
			'activitiesView.gpsOrReference.currentGps' => 'Ubicación GPS actual',
			'activitiesView.gpsOrReference.liveGps' => 'Ubicación GPS en tiempo real',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => '${grid} ahora, se actualiza cada 5 minutos',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'No se pudo cambiar la ubicación GPS en tiempo real',
			'activitiesView.searchHint' => 'Busca por nombre, referencia o cualquier otra cosa…',
			'activitiesView.noSuggestions' => 'Sin coincidencias',
			'activitiesView.noSuggestionsHint' => 'Busca arriba por nombre o número de referencia',
			'activitiesView.noSuggestionsExample' => '(por ejemplo \'trail\' o \'4556\')',
			'activitiesView.allOptions' => 'Tipos de Actividad',
			'activitiesView.determiningLocation' => 'Determinando la ubicación actual…\nEsperando la señal GPS para encontrar referencias cercanas',
			'activitiesView.locationUnavailableTitle' => 'Datos de ubicación no disponibles',
			'activitiesView.locationDeniedTitle' => 'Permiso de ubicación denegado',
			'activitiesView.locationBlockedTitle' => 'Permiso de ubicación bloqueado',
			'activitiesView.noNearbyReason' => 'No se pueden determinar las referencias cercanas',
			'activitiesView.locationManualHint' => ({required Object icon}) => 'Toca ${icon} para ingresar tu ubicación manualmente,\no simplemente busca referencias por nombre',
			'activitiesView.locationGrantAction' => 'Permitir acceso a la ubicación',
			'activitiesView.locationSettingsAction' => 'Abrir Configuración',
			'activitiesView.locationSettingsUnavailable' => 'Permite el acceso a la ubicación en la configuración del sistema',
			'activitiesView.locationGrantRefused' => 'Aún sin ubicación: el sistema volvió a decir que no',
			'activitiesView.searchUnavailableTitle' => 'Búsqueda de actividades no disponible',
			'activitiesView.searchUnavailableReason' => 'Una extensión de actividades no pudo responder a la búsqueda. Inténtalo de nuevo en un momento.',
			'activitiesView.emptySheet' => 'Usa las sugerencias y la búsqueda de abajo para agregar una',
			'activitiesView.exports' => 'Exportaciones',
			'activitiesView.exportLogs' => 'Exportar Logs',
			'activitiesView.tools' => 'Herramientas',
			'activitiesView.toolsTitle' => 'Herramientas de la Operación',
			'activitiesView.operationDetails' => 'Detalles de la Operación',
			'activitiesView.share' => 'Compartir',
			'activitiesView.shareOperation' => 'Compartir Operación…',
			'activitiesView.sharingOperation' => 'Compartiendo…',
			'activitiesView.sharedOperation' => 'Operación Compartida',
			'activitiesView.operatorTitle' => 'Operador',
			'activitiesView.joinCode' => 'Código de Invitación',
			'activitiesView.joinCodeHint' => 'Otros pueden unirse a esta operación con este código',
			'activitiesView.joinCodeNotSynced' => 'Aún no sincronizado',
			'activitiesView.joinCodeWaiting' => 'El código llegará cuando este dispositivo se sincronice.',
			'activitiesView.newJoinCode' => 'Nuevo Código',
			'activitiesView.copyJoinCode' => 'Copiar código',
			'activitiesView.copiedJoinCode' => 'Código de invitación copiado',
			'activitiesView.sharingAutoAdmit' => 'Aceptar todas las solicitudes nuevas como “lector”',
			'activitiesView.sharingAutoAdmitOn' => 'Cualquiera con el código de invitación se agrega como “lector”, sin preguntar',
			'activitiesView.sharingAutoAdmitOff' => 'Cada miembro debe aprobarse manualmente',
			'activitiesView.shareFailed' => 'No se pudo compartir esta operación',
			'activitiesView.sharingRequests' => 'Solicitudes',
			'activitiesView.sharingMembers' => 'Miembros',
			'activitiesView.sharingRemoved' => 'Eliminados',
			'activitiesView.sharingDevice' => ({required Object id}) => 'Dispositivo #${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'Dispositivo #${id} - ${name}',
			'activitiesView.sharingViewer' => 'Lector',
			'activitiesView.sharingLogger' => 'Registrador',
			'activitiesView.sharingEditor' => 'Editor',
			'activitiesView.sharingManager' => 'Administrador',
			'activitiesView.sharingDecline' => 'Rechazar',
			'activitiesView.sharingRemove' => 'Eliminar',
			'activitiesView.sharingLetBackIn' => 'Readmitir',
			'activitiesView.sharingRefusedTitle' => 'Miembro no cambiado',
			'activitiesView.sharingRefusedText' => 'Otra decisión sobre este miembro llegó primero.',
			'activitiesView.archive' => 'Archivar',
			'activitiesView.deleteOperation' => 'Eliminar Operación',
			'activitiesView.undeleteOperation' => 'Deshacer Eliminación de Operación',
			'activitiesView.alreadySelected' => 'Ya seleccionada',
			'activitiesView.selected' => 'Seleccionada',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} de ${count}',
			'activitiesView.previousPick' => 'Coincidencia anterior',
			'activitiesView.nextPick' => 'Coincidencia siguiente',
			'activitiesView.retiredReference' => 'Retirada',
			'activitiesView.enableExtension' => ({required Object name}) => 'Habilitar ${name}',
			'activitiesView.enableExtensionHint' => 'Esta extensión coincide con tu búsqueda, pero no está habilitada actualmente',
			'activitiesView.enableExtensionForRefHint' => 'Esta extensión gestiona una de las referencias de esta operación, pero no está habilitada actualmente',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} no está en ejecución',
			'activitiesView.extensionNotRunningHint' => 'Esta extensión ha sido deshabilitada; abre la Configuración de Extensiones para más información',
			'activitiesView.installExtension' => ({required Object name}) => 'Instalar ${name}',
			'activitiesView.installExtensionHint' => 'Esta extensión coincide con tu búsqueda, pero no está instalada',
			'activitiesView.onlyCatalogMatches' => 'Sin coincidencias\nAlgunas extensiones del catálogo podrían tener resultados.\nInstálalas en Tipos de Actividad, más abajo.',
			'activitiesView.setupUnavailable' => 'No se pudo cargar la configuración de esta actividad: inténtalo de nuevo desde Gestionar',
			'activitiesView.controlsUnavailableTitle' => 'Controles de actividad no disponibles',
			'activitiesView.controlsUnavailableReason' => 'Tus referencias están a salvo, pero ahora mismo no se pueden editar.',
			'activitiesView.controlsUnavailableRetry' => 'Reintentar',
			'activitiesView.onlyDisabledMatches' => 'Sin coincidencias\nAlgunas extensiones disponibles podrían tener resultados.\nHabilítalas en Tipos de Actividad, más abajo.',
			'activitiesView.onlyNotRunningMatches' => 'Sin coincidencias\nAlgunas extensiones que podrían tener resultados no están en ejecución.\nConsulta Tipos de Actividad, más abajo.',
			'activitiesView.mapToggle' => 'Mapa',
			'activitiesView.searchToggle' => 'Buscar',
			'activitiesView.addToOperation' => 'Agregar a la Operación',
			'activitiesView.addToOperationShort' => 'Agregar a Op.',
			'activitiesView.mapEmptyState' => 'No hay resultados para mostrar en el mapa',
			'activitiesView.mapEmptyStateHint' => 'Vuelve a la lista o busca otra cosa',
			'activitiesView.integrations' => 'Integraciones',
			'loggingControls.timeUtc' => 'Hora (UTC)',
			'loggingControls.timeInvalid' => 'No es una hora: escríbela como 0802 o 08:02',
			'loggingControls.dateInvalid' => 'No es una fecha: escríbela como 2026-12-12 o 20261212',
			'loggingControls.date' => 'Fecha',
			'loggingControls.now' => 'Ahora',
			'loggingControls.manualTimeSettings' => 'Hora Manual',
			'loggingControls.manualTimeIncrement' => 'Incremento por QSO',
			'loggingControls.manualTimeIncrementNone' => 'Ninguno',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} minuto', other: '${count} minutos', ), 
			'loggingControls.frequency' => 'Frecuencia',
			'loggingControls.mode' => 'Modo',
			'loggingControls.theirCall' => 'Indicativo',
			'loggingControls.noteField' => 'Nota',
			'loggingControls.todoField' => 'Tarea',
			'loggingControls.sent' => 'Env.',
			'loggingControls.rcvd' => 'Recib.',
			'loggingControls.more' => 'Más',
			'loggingControls.revert' => 'Revertir',
			'loggingControls.undoDelete' => 'Deshacer eliminación',
			'loggingControls.restore' => 'Restaurar',
			'loggingControls.wipe' => 'Borrar',
			'loggingControls.undo' => 'Deshacer',
			'loggingControls.pendingDeleteTapWarning' => 'Toca la papelera una vez más para eliminar este QSO',
			'loggingControls.pendingDeleteClickWarning' => 'Haz clic en la papelera una vez más para eliminar este QSO',
			'loggingControls.deletedQsoWarning' => 'QSO eliminado',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'Toca la papelera una vez más para eliminar este evento ${kind}',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'Haz clic en la papelera una vez más para eliminar este evento ${kind}',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => 'Evento ${kind} eliminado',
			'loggingControls.timeControl' => 'Hora',
			'loggingControls.radioControl' => 'Radio',
			'loggingControls.powerControl' => 'Potencia',
			'loggingControls.notesControl' => 'Notas',
			'loggingControls.operatorControl' => 'Operador',
			'loggingControls.operatorField' => 'Operador',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} indicativo', other: '${count} indicativos', ), 
			'loggingControls.editStationCalls' => 'Editar lista',
			'loggingControls.stationCallsTitle' => 'Indicativos de Estación',
			'loggingControls.stationCallsHint' => 'Los indicativos agregados aquí cuentan a partir del próximo contacto. Un indicativo eliminado aquí conserva los contactos ya registrados con él.',
			'loggingControls.stationCallsAdd' => 'Agregar un indicativo',
			'loggingControls.stationCallsAddButton' => 'Agregar',
			'loggingControls.stationCallsRemove' => ({required Object call}) => 'Eliminar ${call}',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'No se pudo cambiar el operador ni los indicativos de estación: ${error}',
			'loggingControls.power' => 'Potencia',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'Controles de Logging',
			'loggingControls.spottingControl' => 'Spotting',
			'loggingControls.spottingSelfControl' => 'Self-spotting',
			'loggingControls.spotSelfAt' => ({required Object freq}) => 'Self-spot en ${freq}',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => 'Spot ${call} en ${freq}',
			'loggingControls.spotTooLate' => ({required Object call}) => 'Demasiado tarde para hacer spot de ${call}',
			'loggingControls.spotNoFreq' => 'Primero establece una frecuencia para spotting',
			'loggingControls.selfSpotDisabled' => 'Self-spot deshabilitado',
			'loggingControls.spotComment' => 'Comentario',
			'loggingControls.spottingAutoControl' => 'Auto re-spot',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => 'Re-spot cada ${minutes} min',
			'loggingControls.spotAutoNext' => ({required Object time}) => 'Auto en ${time}. ¿Detener?',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => 'Auto en ${minutes}m',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => 'Auto en ${seconds}s',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => 'Auto en ${seconds}',
			'loggingControls.spotAutoNotStarted' => 'Auto re-spot no iniciado: el spot no se envió',
			'loggingControls.spotAutoMoved' => 'Auto re-spot no iniciado: la frecuencia cambió mientras se enviaba el spot',
			'loggingControls.spotAutoStopped' => 'Auto re-spot detenido',
			'loggingControls.spotAutoLeftFreq' => 'Auto re-spot detenido: la frecuencia cambió',
			'loggingControls.spotAutoNoFreq' => 'Auto re-spot detenido: la radio no indica ninguna frecuencia',
			'loggingControls.spotBusy' => 'Todavía se está enviando otro spot',
			'loggingControls.bandOrFreqRequired' => 'Establece una frecuencia o una banda antes de registrar',
			'loggingControls.modeRequired' => 'Elige un modo antes de registrar',
			'loggingControls.localSpotNeedsFrequency' => 'Un spot local necesita una frecuencia',
			'loggingControls.localSpotNeedsLiveTime' => 'Los spots locales solo se hacen en tiempo real',
			'loggingControls.localSpotsOff' => 'Los spots locales están desactivados en Configuración › Spotting',
			'loggingControls.incompleteExchange' => ({required Object fields}) => 'Completa ${fields}, o pon un ? donde no copiaste',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => 'Completa ${fields}, o pon un ? donde no copiaste. Shift+Enter lo registra tal cual',
			'loggingControls.missingBand' => 'Sin Banda',
			'loggingControls.missingMode' => 'Sin Modo',
			'loggingControls.saveFailed' => ({required Object error}) => 'No se pudo guardar: ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => 'No se pudo eliminar: ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call} no registrado. ${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call} no registrado',
			'loggingControls.slideNoCall' => 'Spot no registrado: no tiene indicativo',
			'loggingControls.slideEditOpen' => 'Hay un contacto abierto para edición',
			'loggingControls.slideEntryInProgress' => 'El panel de logging tiene una entrada en curso',
			'loggingControls.info.noQsos' => 'No hay ningún QSO… ¡Vamos al aire!',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSOs',
			'loggingControls.info.qsosInTime' => ({required Object count, required Object time}) => '${count} en ${time}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/h',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} en pausa, ${active} en actividad)',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/día',
			'loggingControls.info.sinceLast' => ({required Object time}) => '${time} desde el último',
			'loggingControls.info.ratePer10' => ({required Object rate}) => '${rate} Q/h en los últimos 10',
			'loggingControls.info.ratePer100' => ({required Object rate}) => '${rate} Q/h en los últimos 100',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '${distance} a',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) a',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) a',
			'loggingControls.info.distanceAway' => ({required Object distance}) => 'a ${distance}',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => 'a ${distance} (${bearing}°)',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => 'a ${distance} (${bearing}° / ${reverse}°)',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer}: ${notice}',
			'loggingControls.info.noticeDupe' => '¡Duplicado!',
			'loggingControls.info.noticeNewBand' => 'Nueva Banda',
			'loggingControls.info.noticeNewMode' => 'Nuevo Modo',
			'loggingControls.info.noticeNewDXCC' => 'Nuevo DXCC',
			'loggingControls.info.noticeNewState' => 'Nuevo Estado',
			'loggingControls.info.noticeNewProvince' => 'Nueva Provincia',
			'loggingControls.info.noticeNewDay' => 'Nuevo Día',
			'loggingControls.info.noticeNewRef' => 'Nueva Ref',
			'loggingControls.info.noticeNewMult' => 'Nuevo Mult',
			'loggingControls.info.noticeNewZone' => 'Nueva Zona',
			'loggingControls.info.noticeInvalidMode' => 'Modo Incorrecto',
			'loggingControls.info.noticeInvalidBand' => 'Banda Incorrecta',
			'loggingControls.info.noticeInvalidCategory' => 'No Trabajable',
			'loggingControls.info.noticeOverTime' => 'Fuera de Tiempo',
			'loggingControls.info.noticeWorkedBefore' => 'Ya Trabajado',
			'loggingControls.info.noticeNewPark' => 'Nuevo Parque',
			'loggingControls.info.noticeNewSection' => 'Nueva Sección',
			'loggingControls.info.noticeBonusStation' => '¡Estación Bonus!',
			'loggingControls.info.noticeMissingExchange' => 'Sin Intercambio',
			'loggingControls.info.noticeInvalidExchange' => 'Intercambio Inválido',
			'loggingControls.info.noticeUnknownEvent' => 'Evento Desconocido',
			'loggingControls.info.noticeIncompleteCall' => 'Indicativo Incompleto: No Puntúa',
			'loggingControls.info.noticeOurGrid' => 'Establece Nuestra Cuadrícula',
			'loggingControls.info.noticeRareCounty' => '¡Condado Raro!',
			'loggingControls.info.noticeOurLocation' => 'Establece Nuestro Condado',
			'loggingControls.info.noticeShortGrid' => 'Cuadrícula Demasiado Corta',
			'formChrome.untitled' => '(sin título)',
			'formChrome.showMore' => 'Mostrar más',
			'formChrome.showAll' => 'Mostrar todo',
			'formChrome.showFewer' => 'Mostrar menos',
			'formChrome.defaults' => 'Por Defecto',
			'formChrome.search' => 'Buscar',
			'formChrome.clear' => 'Borrar',
			'formChrome.openPage' => 'Abrir página',
			'formChrome.connected' => 'Conectado',
			'formChrome.notConnected' => 'Sin Conectar',
			'formChrome.manage' => 'Gestionar',
			'formChrome.connect' => 'Conectar',
			'formChrome.formTitle' => 'Formulario',
			'formChrome.addItem' => ({required Object label}) => 'Agregar ${label}',
			'formChrome.editItem' => ({required Object label}) => 'Editar ${label}',
			'formChrome.multiselectStatus' => ({required Object shown, required Object total, required Object selected}) => 'Mostrando ${shown} de ${total} (${selected} seleccionados)',
			'formChrome.validationError' => ({required Object error}) => 'Error de validación: ${error}',
			'formChrome.transformationError' => ({required Object error}) => 'Error de transformación: ${error}',
			'formChrome.notANumber' => 'No es un número',
			'formChrome.actionError' => ({required Object error}) => 'Error: ${error}',
			'formChrome.removeItem' => 'Eliminar',
			'formChrome.deleteItemTitle' => ({required Object name}) => '¿Eliminar ${name}?',
			'formChrome.storageUnavailable' => 'Credenciales no disponibles',
			'formChrome.notSaved' => 'No guardado: no se pudo almacenar este cambio',
			'qsoEditForm.title' => 'Editar QSO',
			'qsoEditForm.operatorCall' => 'Operador',
			'qsoEditForm.position' => 'Posición',
			'qsoEditForm.ourGrid' => 'Nuestra cuadrícula',
			'qsoEditForm.theirName' => 'Nombre',
			'qsoEditForm.theirGrid' => 'Cuadrícula',
			'qsoEditForm.theirState' => 'Estado',
			'qsoEditForm.band' => 'Banda',
			'qsoEditForm.notes' => 'Notas',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => 'Su información',
			'qsoEditForm.sectionOur' => 'Nuestra información',
			'qsoEditForm.sectionNotes' => 'Notas',
			'qsoEditForm.theirCity' => 'Ciudad',
			'qsoEditForm.theirCounty' => 'Condado',
			'qsoEditForm.theirEntity' => 'Entidad',
			'qsoEditForm.theirCqZone' => 'Zona CQ',
			'qsoEditForm.theirItuZone' => 'Zona ITU',
			'qsoEditForm.theirArrlSection' => 'Sección ARRL',
			'qsoEditForm.theirLat' => 'Latitud',
			'qsoEditForm.theirLon' => 'Longitud',
			'qsoEditForm.theirPower' => 'Su potencia',
			'qsoList.empty' => 'No hay ningún QSO, ¡haz un contacto!',
			'qsoList.bandOrModeWarning' => 'Por favor, asegúrate de que tu banda y modo sean correctos',
			'qsoList.today' => 'Hoy',
			'qsoList.yesterday' => 'Ayer',
			'qsoList.tomorrow' => 'mañana',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'Buscar en el Log (${shortcut})',
			'qsoList.find.menuItemNoShortcut' => 'Buscar en el Log',
			'qsoList.find.hint' => 'Número de QSO o indicativo',
			'qsoList.find.noMatches' => 'Sin coincidencias',
			'qsoList.find.noOperationQsos' => 'No hay QSOs en esta operación',
			'qsoList.find.noPeriodQsos' => 'No hay QSOs en este período',
			'qsoList.find.outsideQsosOne' => '1 QSO fuera de esta operación',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => '${count} QSOs fuera de esta operación',
			'qsoList.find.pastQsosOne' => '1 QSO anterior',
			'qsoList.find.pastQsosOther' => ({required Object count}) => '${count} QSOs anteriores',
			'loggingPanel.stats' => 'Estadísticas de la Operación',
			'loggingPanel.scoring' => 'Puntuación',
			'loggingPanel.duplicates' => 'Duplicados',
			'fyi.swrAlert' => ({required Object swr}) => 'SWR alto ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'SWR ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => 'Re-spot en ${seconds} s',
			'fyi.spottedBy' => ({required Object spotter}) => '${spotter} te hizo spot',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => '${spotter} te hizo spot en ${freq}',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => 'Mostrar Imagen',
			'callInfo.loadPhotoFrom' => ({required Object host}) => 'Cargar foto desde ${host}',
			'callInfo.imageUnavailable' => 'Foto no disponible',
			'callInfo.photo' => 'Foto',
			'callInfo.notes' => 'Notas',
			'callInfo.distanceTo' => ({required Object distance}) => '${distance} a',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) a',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) a',
			'callInfo.distanceAway' => ({required Object distance}) => 'a ${distance}',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => 'a ${distance} (${bearing}°)',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => 'a ${distance} (${bearing}° / ${reverse}°)',
			'callInfo.awayPortable' => 'Portable',
			'callInfo.awayMobile' => 'Móvil',
			'callInfo.awayMaritimeMobile' => 'Móvil Marítimo',
			'callInfo.awayAeronauticalMobile' => 'Móvil Aeronáutico',
			'callInfo.awayParachuteMobile' => 'Móvil en Paracaídas',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place} (${away})',
			'callInfo.thisOpCountOne' => '1 QSO en esta operación',
			'callInfo.thisOpCountOther' => ({required Object count}) => '${count} QSOs en esta operación',
			'callInfo.otherOpsCountOne' => '1 QSO en otras operaciones',
			'callInfo.otherOpsCountOther' => ({required Object count}) => '${count} QSOs en otras operaciones',
			'callInfo.andMore' => ({required Object count}) => '… y ${count} más',
			'callInfo.withCall' => ({required Object call}) => 'con ${call}',
			'callInfo.fromOperation' => ({required Object where}) => 'desde ${where}',
			'callInfo.history.last7days' => ({required Object n}) => '${n} en 7 días',
			'callInfo.history.today' => ({required Object n}) => '${n} hoy',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} QSO', other: '${n} QSOs', ), 
			'settings.title' => 'Configuración',
			'settings.language' => 'Idioma',
			'settings.languageSystem' => ({required Object language}) => 'Seguir la configuración del sistema (${language})',
			'settings.theme.title' => 'Modo de Tema',
			'settings.theme.system' => 'Seguir la configuración del sistema',
			'settings.theme.light' => 'Claro',
			'settings.theme.dark' => 'Oscuro',
			'settings.themeDescription.system' => 'Siguiendo la configuración del sistema',
			'settings.themeDescription.light' => 'Siempre en Modo Claro',
			'settings.themeDescription.dark' => 'Siempre en Modo Oscuro',
			'settings.fontScale' => 'Tamaño de Textos',
			'settings.fontScaleOpts.smallestMinusMinus' => 'Más pequeño--',
			'settings.fontScaleOpts.smallestMinus' => 'Más pequeño-',
			'settings.fontScaleOpts.smallest' => 'Más pequeño',
			'settings.fontScaleOpts.smaller' => 'Pequeño',
			'settings.fontScaleOpts.normal' => 'Normal',
			'settings.fontScaleOpts.larger' => 'Grande',
			'settings.fontScaleOpts.largest' => 'Más grande',
			'settings.fontScaleOpts.largestPlus' => 'Más grande+',
			'settings.fontScaleOpts.largestPlusPlus' => 'Más grande++',
			'settings.keepDeviceAwake.title' => 'Mantener Dispositivo Encendido',
			'settings.keepDeviceAwake.descriptionOn' => 'Manteniendo el dispositivo encendido mientras estás en la vista de logging o hay una sincronización en curso',
			'settings.keepDeviceAwake.descriptionOff' => 'Dejando que se suspenda como siempre',
			'settings.layoutDensity' => 'Densidad del Diseño',
			'settings.layoutDensityOpts.auto' => 'Automática',
			'settings.layoutDensityOpts.densest' => 'Muy compacta',
			'settings.layoutDensityOpts.dense' => 'Compacta',
			'settings.layoutDensityOpts.normal' => 'Normal',
			'settings.layoutDensityOpts.sparse' => 'Amplia',
			'settings.layoutDensityOpts.sparsest' => 'Muy amplia',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'la ventana es demasiado baja, usando ${effective}',
			'settings.layoutDensityAtLimit' => 'al límite',
			'settings.distanceUnits' => 'Unidades de Distancia',
			'settings.distanceUnitsOpts.kilometers' => 'Kilómetros',
			'settings.distanceUnitsOpts.miles' => 'Millas',
			'settings.userInterface' => 'Interfaz de Usuario',
			'settings.logging.title' => 'Logging',
			'settings.logging.leftieMode.title' => 'Modo para Zurdos',
			'settings.logging.leftieMode.descriptionOn' => 'Usando el diseño para zurdos',
			'settings.logging.leftieMode.descriptionOff' => 'Usando el diseño para diestros',
			'settings.logging.countryFlags.title' => 'Banderas de País',
			'settings.logging.countryFlags.dx' => 'Mostrar solo para contactos DX',
			'settings.logging.countryFlags.all' => 'Mostrar banderas para todos los contactos',
			'settings.logging.countryFlags.none' => 'No mostrar banderas',
			'settings.logging.countryFlagsDescription.dx' => 'Mostrando banderas solo para contactos DX',
			'settings.logging.countryFlagsDescription.all' => 'Mostrando banderas para todos los contactos',
			'settings.logging.countryFlagsDescription.none' => 'Sin mostrar banderas',
			'settings.logging.suggestDefaultOperator.title' => 'Sugerir Operador',
			'settings.logging.suggestDefaultOperator.descriptionOn' => 'Ofreciendo tu indicativo como operador cuando una operación usa un indicativo de estación distinto',
			'settings.logging.suggestDefaultOperator.descriptionOff' => 'Dejando el operador vacío a menos que lo completes',
			'settings.logging.showBearing.title' => 'Mostrar Rumbo',
			'settings.logging.showBearing.descriptionOn' => 'Mostrando el rumbo estimado hacia la estación',
			'settings.logging.showBearing.descriptionOff' => 'Sin mostrar información de rumbo',
			'settings.logging.showReverseBearing.title' => 'Mostrar también el rumbo inverso',
			'settings.logging.showReverseBearing.descriptionOn' => 'Mostrando también el rumbo desde la estación, como "45° / 225°"',
			'settings.logging.showReverseBearing.descriptionOff' => 'Mostrando solo el rumbo hacia la estación',
			'settings.logging.swapLoggingFields.title' => 'Invertir campos de logging',
			'settings.logging.swapLoggingFields.oursFirst' => 'Los nuestros primero',
			'settings.logging.swapLoggingFields.theirsFirst' => 'Los suyos primero',
			'settings.logging.swapLoggingFields.byStyle' => 'Según Run / S&P',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => 'Mostrando siempre primero nuestros campos',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => 'Mostrando siempre primero sus campos',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => 'Sus campos primero al buscar y contestar',
			'settings.logging.trackOpStyle.title' => 'Seguir los estilos de operación run / S&P',
			'settings.logging.trackOpStyle.never' => 'Nunca',
			'settings.logging.trackOpStyle.keyer' => 'Al usar un keyer',
			'settings.logging.trackOpStyle.always' => 'Siempre',
			'settings.logging.trackOpStyleDescription.never' => 'Sin seguir si haces run o buscas y contestas',
			'settings.logging.trackOpStyleDescription.keyer' => 'Siguiendo desde que envías un mensaje con el keyer, o eliges Run o S&P tú mismo, en una operación',
			'settings.logging.trackOpStyleDescription.always' => 'Siguiendo si haces run o buscas y contestas, y registrándolo en cada contacto',
			'settings.logging.alwaysShowStyle.title' => 'Mostrar siempre el indicador Run/S&P',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'Mostrar en run o en S&P',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'Mostrar solo en run',
			'settings.logging.autoAdvanceFields.title' => 'Avance Automático de Campos',
			'settings.logging.autoAdvanceFields.description' => 'Avanzar automáticamente al ingresar el valor completo, solo en algunos campos (marcados con *)',
			'settings.logging.defaultReport.title' => 'Reporte por defecto: Fonía',
			'settings.logging.defaultReport.description' => 'Se usa cuando Env. o Recib. quedan vacíos en SSB, FM o AM',
			'settings.logging.defaultReportCW.title' => 'Reporte por defecto: CW y digitales',
			'settings.logging.defaultReportCW.description' => 'Se usa cuando Env. o Recib. quedan vacíos en CW, RTTY y otros modos digitales',
			'settings.logging.invalidReport' => ({required Object example}) => 'No es un reporte completo: ingrésalo en cifras, como ${example}',
			'settings.logging.defaultReportFT8.title' => 'Reporte por defecto: FT8 y modos de señal débil',
			'settings.logging.defaultReportFT8.description' => 'Se usa cuando Env. o Recib. quedan vacíos en FT8, FT4, JS8, Q65 y los modos JT',
			'settings.logging.numbersRow.title' => 'Teclas de Números',
			'settings.logging.numbersRow.description' => 'Mostrar una fila de teclas de números sobre el teclado mientras registras',
			'settings.logging.numbersRowExtra.title' => 'Tecla de barra y punto',
			'settings.logging.numbersRowExtra.description' => 'Agrega una tecla contextual: “/” para indicativos, “.” para números',
			'settings.logging.numbersRowVibrate.title' => 'Vibrar al pulsar una tecla',
			'settings.logging.numbersRowVibrate.description' => 'Respuesta háptica al tocar una tecla de número',
			'settings.logging.bands' => 'Bandas Preferidas',
			'settings.logging.modes' => 'Modos Preferidos',
			'settings.catServer.title' => 'Servidor CAT',
			'settings.catServer.description' => 'Permitir que otras aplicaciones (WSJT-X, programas de registro, etc.) controlen la radio a través de Ham2K Power Logger.',
			'settings.catServer.protocol' => 'Protocolo',
			'settings.catServer.protocolOpts.off' => 'Deshabilitado',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'Puerto',
			'settings.catServer.openAccess' => 'Acceso abierto',
			'settings.catServer.openAccessOn' => 'Cualquier computadora de la red local puede conectarse.',
			'settings.catServer.openAccessOff' => 'Solo las aplicaciones de esta computadora pueden conectarse.',
			'settings.catServer.allowTransmit' => 'Permitir que las aplicaciones transmitan',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'Las aplicaciones pueden activar el PTT de la radio, hasta ${minutes} minutos seguidos.',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'Las aplicaciones de cualquier computadora de la red local pueden activar el PTT de la radio, hasta ${minutes} minutos seguidos.',
			'settings.catServer.allowTransmitOff' => 'Las aplicaciones no pueden activar el PTT de la radio. Usa VOX o su propia configuración de PTT.',
			'settings.catServer.allowTransmitUnsupported' => 'El PTT de la radio del VFO Principal no se puede activar desde Ham2K Power Logger, así que las aplicaciones no pueden transmitir a través de ella.',
			'settings.catServer.off' => 'Desactivado.',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}, iniciando…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol} en el puerto ${port}. Clientes conectados: ${clients}.',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol} en el puerto ${port}, pero no hay ninguna radio del VFO Principal conectada.',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol} no puede escuchar en el puerto ${port}: ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol} no puede escuchar en el puerto ${port}: otro programa lo está usando, a menudo el propio ${protocol}. Cierra ese programa o elige otro puerto.',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol} no puede escuchar en el puerto ${port}: esta computadora no lo permite. Elige un puerto superior a 1024.',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol} dejó de escuchar en el puerto ${port}. Intentando de nuevo…',
			'settings.cluster.title' => 'Clúster DX',
			'settings.cluster.description' => 'El servidor en el que las extensiones publican y leen spots, con la sesión iniciada como el operador.',
			'settings.cluster.connect' => 'Conectar al clúster',
			'settings.cluster.connectOn' => 'Las extensiones se conectan al clúster cuando lo necesitan',
			'settings.cluster.connectOff' => 'Nada se conecta al clúster',
			'settings.cluster.nodeFilters' => 'Establecer filtros en el clúster',
			'settings.cluster.nodeFiltersOn' => 'Las extensiones limitan lo que te envía el clúster, también para tus otros programas de clúster',
			'settings.cluster.nodeFiltersOff' => 'El clúster envía todo lo que dejan pasar sus filtros para tu indicativo',
			'settings.cluster.console' => 'Mostrar Consola',
			'settings.cluster.consoleDescription' => 'Lo que envía el clúster, y un lugar para escribir comandos',
			'settings.cluster.consoleTitle' => 'Consola del Clúster',
			'settings.cluster.consoleConnect' => 'Conectar',
			'settings.cluster.consoleDisconnect' => 'Desconectar',
			'settings.cluster.consoleCommand' => 'Comando',
			'settings.cluster.consoleEmpty' => 'Nada todavía. Conéctate, o espera a que una extensión use el clúster.',
			'settings.cluster.consoleRetry' => ({required Object command}) => 'Enviando de nuevo: ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => 'No enviado: ${command} (${reason})',
			'settings.cluster.server' => 'Servidor del Clúster',
			'settings.cluster.selectServer' => 'Seleccionar Servidor',
			'settings.cluster.serverOther' => 'Otro',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'Aún no se ingresó ningún servidor, así que los spots van a ${node}',
			'settings.cluster.customHost' => 'Servidor',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'Puerto',
			'settings.cluster.password' => 'Contraseña',
			'settings.cluster.passwordDescription' => 'Solo si es necesaria',
			'settings.cluster.passwordStored' => ({required Object node}) => 'Contraseña guardada para ${node}',
			'settings.cluster.scrollback' => 'Líneas conservadas',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} líneas',
			'settings.cluster.connection' => 'Conexión',
			'settings.cluster.statusIdle' => 'No conectado. Se conecta cuando una extensión lo necesita. Toca para probar.',
			'settings.cluster.statusConnecting' => ({required Object node}) => 'Conectando a ${node}…',
			'settings.cluster.statusConnected' => ({required Object node, required Object call}) => 'Conectado a ${node} como ${call}.',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => 'No se pudo conectar a ${node}: ${reason}',
			'settings.cluster.statusUnsupported' => 'No disponible en la versión web.',
			'settings.cluster.statusOff' => 'Desactivado. Activa Conectar al clúster para usarlo.',
			'settings.cluster.errors.noCall' => 'no hay indicativo de operador con el que iniciar sesión',
			'settings.cluster.errors.connectFailed' => 'no se pudo acceder al nodo',
			'settings.cluster.errors.needsPassword' => 'el nodo pide una contraseña y no hay ninguna guardada',
			'settings.cluster.errors.loginFailed' => 'el nodo no aceptó el inicio de sesión',
			'settings.cluster.errors.disconnected' => 'el nodo cerró la conexión',
			'settings.cluster.errors.timeout' => 'el nodo no respondió',
			'settings.cluster.errors.off' => 'Conectar al clúster está desactivado',
			'settings.spotting.title' => 'Spotting',
			'settings.spotting.respotInterval' => 'Auto re-spot cada',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} min',
			'settings.spotting.autoRespotByDefault' => 'Auto re-spot por defecto',
			'settings.spotting.autoRespotByDefaultOn' => 'Habilitar el auto re-spot después de publicar cualquier spot',
			'settings.spotting.autoRespotByDefaultOff' => 'Requerir una acción del usuario para habilitar el auto re-spot',
			'settings.spotting.pulseBeforeRespot' => 'Parpadeo antes de cada auto re-spot',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => 'El chip de Spotting parpadea en azul durante los ${seconds} segundos previos a cada re-spot',
			'settings.spotting.pulseBeforeRespotOff' => 'Sin parpadeo antes de un auto re-spot',
			'settings.spotting.localSpots' => 'Habilitar spots locales',
			'settings.spotting.localSpotsDescription' => 'Guardar en la lista de spots los indicativos que escuchas',
			'settings.spotting.destinations' => 'Destinos',
			'settings.spotting.destinationAll' => 'Todos los spots',
			'settings.spotting.destinationQrvQrt' => 'Solo QRV y QRT',
			'settings.spotting.destinationExceptAuto' => 'Todos excepto los auto re-spots',
			'settings.spotting.destinationNone' => 'No enviar spots',
			'settings.radio.title' => 'Control CAT',
			'settings.radio.loggingAndCat' => 'Logging y CAT',
			'settings.radio.tuningSection' => 'Sintonía',
			'settings.radio.keyerSection' => 'Keyer',
			'settings.radio.servicesSection' => 'Servicios',
			'settings.radio.stationConfigurationSection' => 'Configuración de Estación',
			'settings.radio.moreSettings' => 'Más ajustes de configuración de la estación',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'Controlar el PTT con el Teclado',
			'settings.radio.pttKey.modes.off' => 'No',
			'settings.radio.pttKey.modes.toggle' => 'Alternar',
			'settings.radio.pttKey.modes.hold' => 'Mantener',
			'settings.radio.pttKey.descriptions.off' => 'El teclado no activa el PTT de la radio.',
			'settings.radio.pttKey.descriptions.toggle' => 'En modos de Fonía, la tecla PTT pone la radio en transmisión y, al pulsarla de nuevo, la devuelve a recepción. Vuelve a recepción por sí sola después de un minuto.',
			'settings.radio.pttKey.descriptions.hold' => 'En modos de Fonía, la radio transmite mientras mantienes pulsada la tecla PTT, hasta un minuto.',
			'settings.radio.pttKey.key' => 'Tecla PTT',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => 'Transmitiendo',
			'settings.radio.smartVfoSnap.title' => 'Ajuste Inteligente del VFO',
			'settings.radio.smartVfoSnap.descriptionOn' => 'Al dejar de girar el dial, redondear la frecuencia a un paso razonable. Solo en modos de voz.',
			'settings.radio.smartVfoSnap.descriptionOff' => 'Manteniendo la frecuencia exactamente donde la sintonizaste.',
			'settings.radio.snapDebounce.title' => 'Ajuste Inteligente: Tiempo de reposo',
			'settings.radio.snapDebounce.description' => 'Cuánto tiempo debe estar detenido el dial antes de redondear la frecuencia. Más corto se siente inmediato; más largo deja margen para un giro lento.',
			'settings.radio.snapLongMove.title' => 'Ajuste Inteligente: Giro largo',
			'settings.radio.snapLongMove.description' => 'Si te mueves al menos esta distancia, la frecuencia se redondea a un kHz entero, por más lento que hayas terminado.',
			'settings.radio.snapMinMove.title' => 'Ajuste Inteligente: Giro mínimo',
			'settings.radio.snapMinMove.description' => 'Si te mueves menos que esto, la frecuencia no se redondea, así que la sintonía fina se respeta.',
			'settings.radio.snapMinSpeed.title' => 'Ajuste Inteligente: Giro más lento',
			'settings.radio.snapMinSpeed.description' => 'Si giras el dial más despacio que esto, la frecuencia no se redondea, salvo que haya sido un giro largo.',
			'settings.radio.enterSends.pillOff' => 'ESM Desactivado',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Enter envía mensajes',
			'settings.radio.enterSends.off' => 'Desactivado',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Enter Envía Mensajes: ${state}. Toca para cambiar.',
			'settings.radio.keyerSpeed.title' => 'Velocidad del keyer',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'Mensajes del Keyer de CW',
			'settings.radio.cwMessages.notSupported' => 'La radio actual no admite manipulación de CW',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'Mensaje ${n}',
			'settings.radio.cwMessages.labelField' => 'Etiqueta',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'Etiqueta de F${n}',
			'settings.radio.cwMessages.details' => 'Detalles',
			'settings.radio.cwMessages.empty' => '(vacío)',
			'settings.radio.cwMessages.sets' => 'Conjunto de Mensajes',
			'settings.radio.cwMessages.setDefault' => 'Por defecto',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'Mensajes ESM',
			'settings.radio.cwMessages.setSaved' => 'Mis Mensajes',
			'settings.radio.cwMessages.setsTitle' => 'Conjuntos de Mensajes de CW',
			'settings.radio.cwMessages.manageSets' => 'Gestionar Conjuntos de CW…',
			'settings.radio.cwMessages.fileLabel' => 'Conjunto de mensajes de CW de Ham2K',
			'settings.radio.cwMessages.fileStem' => 'Mensajes de CW',
			'settings.radio.cwMessages.repeat' => 'Repetir Mensaje 1',
			'settings.radio.cwMessages.repeatShort' => 'Repetir M1',
			'settings.radio.cwMessages.cooldown' => 'Pausa antes de repetir',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} segundos',
			'settings.radio.cwMessages.repeatWait' => 'Repitiendo',
			'settings.radio.cwMessages.keyboard' => 'Escribir para enviar',
			'settings.radio.cwMessages.keyboardField' => 'Escribe para enviar',
			'settings.radio.cwMessages.help' => 'Ayuda',
			'settings.radio.cwMessages.helpTitle' => 'Cómo Escribir Mensajes de CW',
			'settings.radio.cwMessages.helpIntro' => 'Los mensajes pueden usar plantillas con los siguientes valores:',
			'settings.radio.cwMessages.helpOpCall' => 'Tu indicativo',
			'settings.radio.cwMessages.helpQsoCall' => 'Su indicativo: en una pila //, el indicativo que se registrará',
			'settings.radio.cwMessages.helpQsoFullCall' => 'Su indicativo, si hay un indicativo válido; vacío si es parcial',
			'settings.radio.cwMessages.helpQsoPartial' => 'Un indicativo parcial; vacío si hay un indicativo completo válido',
			'settings.radio.cwMessages.helpQsoNextCall' => 'En una pila //, el indicativo que se seleccionará para registrar a continuación, si hay un indicativo completo válido',
			'settings.radio.cwMessages.helpQsoNextPartial' => 'En una pila //, el siguiente parcial después de registrar el contacto actual',
			'settings.radio.cwMessages.helpQsoName' => 'Su nombre de pila, el que escribiste o, si no, el de la búsqueda',
			'settings.radio.cwMessages.helpQsoState' => 'Su estado, el que escribiste o, si no, el de la búsqueda',
			'settings.radio.cwMessages.helpKeyerMsg' => 'El mensaje 1 tal como se enviaría, dentro de otro mensaje. Válido para los mensajes 1 a 8',
			'settings.radio.cwMessages.helpQsoRst' => 'El reporte que envías',
			'settings.radio.cwMessages.helpQsoSerial' => 'Tu número de serie, en los concursos que envían uno',
			'settings.radio.cwMessages.helpPad' => 'Rellena con ceros hasta esa cantidad de dígitos: 7 se envía como 007',
			'settings.radio.cwMessages.helpCut' => 'Números abreviados, T por 0 y N por 9: 599 se envía como 5NN',
			'settings.radio.cwMessages.helpCutDigits' => 'Elige qué dígitos abreviar, entre comillas: 0 es T, 1 es A, 5 es E, 9 es N',
			'settings.radio.cwMessages.helpFullExample' => 'Ejemplo completo:',
			'settings.radio.cwMessages.helpExample' => 'Envía W1AW 5NN TT7',
			'settings.radio.cwMessages.helpEsmIntro' => 'Con Enter Envía Mensajes activado, Enter envía los mensajes según su tecla de función, como hace N1MM. El conjunto Mensajes ESM empieza con estos:',
			'settings.radio.cwMessages.helpEsmCq' => 'En Run, Enter con el campo de indicativo vacío llama CQ',
			'settings.radio.cwMessages.helpEsmExchange' => 'Tu intercambio: tras su indicativo en Run, tras su respuesta en S&P',
			'settings.radio.cwMessages.helpEsmThanks' => 'Agradecimiento, una vez registrado el contacto: qso es el contacto tal como se registró, next el que sigue',
			'settings.radio.cwMessages.helpEsmMyCall' => 'En S&P, tu indicativo a la estación a la que respondes',
			'settings.radio.cwMessages.helpEsmHisCall' => 'En Run, su indicativo antes de tu intercambio',
			'settings.radio.cwMessages.helpEsmAgain' => 'Pide repetir cuando no se copió nada de su intercambio',
			'settings.radio.cwMessages.helpEsmStackThanks' => 'F3 sugerido para pilas //: da las gracias, luego llama a la siguiente estación de la pila y envía tu intercambio, o pregunta por un parcial (TU KR?); si no queda nada, solo TU',
			'settings.radio.keyerControl.label' => 'Keyer',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'Voz',
			'settings.radio.voiceMessages.title' => 'Mensajes del Keyer de Fonía',
			'settings.radio.voiceMessages.notSupported' => 'La radio actual no admite mensajes de Fonía',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'Mensaje ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'Memoria de voz ${n}',
			'settings.radio.voiceMessages.labelField' => 'Etiqueta',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'Etiqueta de la memoria de voz ${n}',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.voiceMessages.emptyOnRadio' => 'Vacía',
			'settings.radio.voiceMessages.notMeasured' => 'Duración desconocida',
			'settings.radio.voiceMessages.recordButton' => 'Grabar',
			'settings.radio.voiceMessages.stopButton' => 'Detener',
			'settings.radio.voiceMessages.repeat' => 'Repetir Mensaje 1',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => 'Notas para ${model}:',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'Estas memorias están en la radio de ${device}. Sus nombres y duraciones pertenecen a ese dispositivo.',
			'settings.radio.voiceMessages.namedOnRadio' => 'Se guarda en la radio, donde también lo ven sus otros clientes.',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => 'Espera a que aparezca el indicador [REC] en la radio, luego mantén pulsado el botón PTT y graba tu mensaje. Termina pulsando el botón Detener aquí en la aplicación antes de soltar el PTT, para evitar clics no deseados.',
			'settings.radio.voiceMessages.recordHelpFt891' => 'Espera a que el indicador [REC] parpadee al menos cuatro veces, luego mantén pulsado el botón PTT y graba tu mensaje. Termina pulsando el botón Detener aquí en la aplicación antes de soltar el PTT, para evitar clics no deseados.',
			'settings.radio.voiceMessages.recordHelpK3' => 'Ajusta la ganancia de MIC para 5 barras de ALC en los picos de voz. Toca REC (nunca PTT), luego M1–M4, habla y toca REC para detener. Mantén pulsado REC para cambiar entre los dos bancos de la radio.',
			'settings.radio.voiceMessages.pill' => 'Voz',
			'settings.radio.voiceMessages.play' => ({required Object n}) => 'Reproducir la memoria ${n}',
			'settings.radio.voiceMessages.stop' => 'Detener',
			'settings.radio.voiceMessages.record' => ({required Object n}) => 'Grabar la memoria ${n}',
			'settings.radio.voiceMessages.stopRecording' => 'Detener la grabación',
			'settings.radio.voiceMessages.playing' => 'Reproduciendo…',
			'settings.radio.voiceMessages.recording' => 'Grabando…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => 'Grabando ${label}',
			'settings.radio.voiceMessages.doubtful' => '¿La radio lo reprodujo? Indicó de inmediato que estaba en reposo.',
			'settings.radio.voiceMessages.recordOnRadio' => 'Tienes que grabar las memorias en la propia radio.',
			'settings.radio.voiceMessages.sets' => 'Conjunto de Mensajes',
			'settings.radio.voiceMessages.soundFilesSet' => 'Archivos de sonido en esta computadora',
			'settings.radio.voiceMessages.openFileButton' => 'Abrir Archivo',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => '¿Eliminar ${name} y sus grabaciones? Esto no se puede deshacer.',
			'settings.radio.voiceMessages.setsTitle' => 'Conjuntos de Mensajes de Voz',
			'settings.radio.voiceMessages.manageSets' => 'Gestionar Conjuntos de Voz…',
			'settings.radio.voiceMessages.fileLabel' => 'Conjunto de mensajes de voz de Ham2K',
			'settings.radio.voiceMessages.fileStem' => 'Mensajes de Voz',
			'settings.radio.voiceMessages.output' => 'Enviar audio a',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => 'Enviar audio de la Radio ${radio} a',
			'settings.radio.voiceMessages.input' => 'Grabar desde',
			'settings.radio.voiceMessages.outputRadio' => 'Enviar a la radio por la red',
			'settings.radio.voiceMessages.inputDefault' => 'Por defecto del sistema',
			'settings.radio.voiceMessages.pickDevice' => 'Elegir un dispositivo de sonido',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name} (sin conectar)',
			'settings.radio.voiceMessages.lead' => 'Retardo al pasar a TX',
			'settings.radio.voiceMessages.tail' => 'Retardo al volver a RX',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => 'Escuchar',
			'settings.radio.voiceMessages.notRecorded' => 'Sin grabar',
			'settings.radio.voiceMessages.unplayable' => 'No se puede reproducir este archivo',
			'settings.radio.voiceMessages.problemNoOutput' => 'Elige el dispositivo de sonido que alimenta la radio antes de reproducir un mensaje.',
			'settings.radio.voiceMessages.problemOutputMissing' => 'El dispositivo de sonido que alimenta la radio no está conectado.',
			'settings.radio.voiceMessages.problemInputMissing' => 'El dispositivo de grabación no está conectado.',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'No se pudo abrir el dispositivo de sonido.',
			'settings.radio.voiceMessages.problemNotRecorded' => 'Ese mensaje aún no tiene grabación.',
			'settings.radio.voiceMessages.problemRecordingSilent' => 'El dispositivo de grabación no captó ningún sonido, así que el mensaje quedó como estaba. Revisa la entrada y que la aplicación tenga permiso para usar el micrófono.',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => 'La radio no está tomando audio de la aplicación en este momento. Necesita una conexión de red con la radio.',
			'settings.radio.voiceMessages.problemSourceRefused' => 'La radio no cambió su audio de transmisión a la aplicación, así que el mensaje se detuvo. Configura la radio para transmitir el audio de la aplicación.',
			'settings.radio.voiceMessages.problemCannotKey' => 'Esta radio no puede ponerse en transmisión por CAT, así que la computadora no puede reproducir mensajes a través de ella.',
			'settings.radio.voiceMessages.problemUnplayable' => 'El archivo de ese mensaje no es un archivo de sonido que la aplicación pueda reproducir. Usa un archivo WAV, FLAC o MP3, o grábalo de nuevo.',
			'settings.radio.voiceMessages.problemRecordingFailed' => 'La grabación se cortó, así que el mensaje quedó como estaba. Revisa que el dispositivo de grabación siga conectado y que haya espacio en el disco.',
			'settings.radio.voiceMessages.problemFileFailed' => 'La grabación no se pudo guardar en el lugar del mensaje, así que el mensaje quedó como estaba.',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'Ese mensaje necesita palabras que no has grabado: ${words}.',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'La plantilla de ese mensaje tiene un problema: ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => 'Los mensajes dichos con tus palabras se reproducen dentro de una operación o en Caza, donde hay un contacto para el cual decirlos.',
			'settings.radio.voiceMessages.problemNothingSaid' => 'Ese mensaje no dice nada para este contacto.',
			'settings.radio.voiceMessages.templateField' => 'Decir con mis palabras',
			'settings.radio.voiceMessages.templateHelp' => 'Déjalo vacío para reproducir la grabación. Si no, el mensaje se dice con las palabras que grabaste, completadas para cada contacto, usando estos valores:',
			'settings.radio.voiceMessages.help' => 'Ayuda',
			'settings.radio.voiceMessages.helpTitle' => 'Decir Mensajes con tus Palabras',
			'settings.radio.voiceMessages.helpFullExample' => 'Un mensaje completo:',
			'settings.radio.voiceMessages.helpExample' => 'Su indicativo, su reporte y tu grabación de “QSL?”',
			'settings.radio.voiceMessages.playOnRadio' => 'Reproducir en la Radio',
			'settings.radio.voiceMessages.templateHelpCall' => 'Su indicativo',
			'settings.radio.voiceMessages.templateHelpReport' => 'El reporte que le das',
			'settings.radio.voiceMessages.templateHelpMessage' => 'La grabación del mensaje 2, reproducida tal como se grabó',
			'settings.radio.voiceMessages.voiced' => 'Dicho con tus palabras',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => 'Dice: ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => 'Aún sin grabar: ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => 'Abre una operación para ver qué dirá.',
			'settings.radio.voiceMessages.wordsDescription' => 'Usa tu propia voz para indicativos, números y más.',
			'settings.radio.voiceWords.title' => 'Grabaciones de Palabras',
			'settings.radio.voiceWords.callField' => 'Palabras para el operador',
			'settings.radio.voiceWords.intro' => 'Graba cada palabra o número tres veces, seguidas y rápido, como lo dices en un indicativo. Las frases más largas se graban una sola vez. Graba otra lectura, hasta cinco, y los mensajes las combinan, para que nunca suenen igual dos veces.',
			'settings.radio.voiceWords.recordAnother' => 'Grabar Otra',
			'settings.radio.voiceWords.reading' => ({required Object n}) => 'Grabación ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => 'Toma inicial ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => 'Toma intermedia ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => 'Toma final ${n}',
			'settings.radio.voiceWords.deleteReading' => 'Eliminar grabación',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => '¿Eliminar esta grabación de “${word}”?',
			'settings.radio.voiceWords.recordAll' => 'Grabar Todo',
			'settings.radio.voiceWords.deleteAll' => 'Eliminar Todo',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => '¿Eliminar todas las grabaciones de ${call}?',
			'settings.radio.voiceWords.recordAllIntro' => 'Lee cada una como lo harías al aire y luego detén la grabación. Cada palabra que dijiste se reproduce por separado: acéptala y pasa a la siguiente, o grábala de nuevo.',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object missing, required Object total}) => 'Serie ${n}: faltan ${missing} de ${total} por grabar',
			'settings.radio.voiceWords.recordAllDone' => 'Cada palabra ya tiene las cinco grabaciones de cada toma.',
			'settings.radio.voiceWords.reRecord' => 'Volver a grabar (Retroceso)',
			'settings.radio.voiceWords.acceptNext' => 'Siguiente (Espacio)',
			'settings.radio.voiceWords.recordSpace' => 'Grabar (Espacio)',
			'settings.radio.voiceWords.stopSpace' => 'Detener (Espacio)',
			'settings.radio.voiceWords.skip' => 'Omitir',
			'settings.radio.voiceWords.splitWordCount' => 'No se pudieron encontrar todas las palabras. Léelo de nuevo, con un poco más de claridad.',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => 'Di “${word} ${word} ${word}” y luego pulsa Detener.',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => 'Di “${words}” y luego pulsa Detener.',
			'settings.radio.voiceWords.notRecorded' => 'Sin grabar',
			'settings.radio.voiceWords.addPhrase' => 'Agregar Frase',
			'settings.radio.voiceWords.phraseField' => 'Frase, tal como la escribes en un mensaje',
			'settings.radio.voiceWords.deletePhrase' => 'Eliminar frase',
			'settings.radio.voiceWords.tryField' => 'Prueba a decir',
			'settings.radio.voiceWords.pauseLetters' => 'Pausa entre letras',
			'settings.radio.voiceWords.pauseWords' => 'Pausa entre palabras',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => 'Velocidad',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => 'Configuración Avanzada',
			'settings.radio.voiceWords.splitSilent' => 'La grabación está en silencio.',
			'settings.radio.voiceWords.splitNotThreeTakes' => 'No se pudieron encontrar tres tomas. Di la palabra tres veces, seguidas, e inténtalo de nuevo.',
			'settings.radio.voiceWords.splitLineCount' => 'No se pudieron encontrar todas las palabras en la lectura. Lee cada una tres veces, con un respiro entre palabras.',
			'settings.radio.voiceWords.splitLinesTooClose' => 'No se pudieron distinguir las palabras. Deja un respiro más largo entre palabras.',
			'settings.radio.avoidZeroBeat.title' => 'Evitar el Batido Cero en los Spots',
			'settings.radio.avoidZeroBeat.descriptionOn' => 'Con una radio conectada, sintonizar unos pocos Hz fuera de un spot de CW, para que quienes respondan no llamen todos en el mismo tono.',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'Sintonizando exactamente la frecuencia del spot.',
			'settings.radio.zeroBeatRange.title' => 'Batido Cero: Margen de separación',
			'settings.radio.zeroBeatRange.description' => 'A qué distancia de la frecuencia del spot quedar, a cada lado. El desplazamiento nunca es cercano a cero: eso sería otra vez un batido cero.',
			'settings.help.title' => 'Ayuda y Recursos',
			'settings.help.description' => 'Comunidad y soporte',
			'settings.help.forums' => 'Foros de Ham2K',
			'settings.help.forumsDescription' => 'Encuentra ayuda, da feedback, discute ideas…',
			'settings.help.chat' => 'Chat de Ham2K',
			'settings.help.chatDescription' => 'El servidor de Discord para nuestra comunidad en línea',
			'settings.help.youtube' => 'Ham2K YouTube',
			'settings.help.youtubeDescription' => 'Videos y streams en vivo',
			'settings.help.instagram' => 'Ham2K Instagram',
			'settings.help.instagramDescription' => 'Porque nunca tienes demasiadas fotos…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => 'Síguenos para noticias y actualizaciones',
			'settings.help.contact' => 'Contáctanos',
			'settings.help.contactDescription' => 'help@ham2k.com, ¡pero intenta los Foros o el Chat primero!',
			'settings.exports.title' => 'Exportaciones e Importaciones',
			'settings.exports.fileOptions' => 'Opciones de Exportación de Archivos',
			'settings.exports.services' => 'Servicios',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}: ${identity}',
			'settings.assistants.title' => 'Asistentes',
			'settings.assistants.on' => 'Observando mientras hay una operación abierta',
			'settings.assistants.off' => 'Desactivado',
			'settings.assistants.connectedApps' => 'Aplicaciones Conectadas',
			'settings.assistants.connectedAppsHint' => 'Las aplicaciones de agentes en esta computadora, como Claude o Gemini, pueden conectarse a Ham2K Power Logger mediante el comando halo-mcp, con tu aprobación.',
			'settings.assistants.setupCommand' => 'El comando halo-mcp',
			'settings.assistants.setupClaudeCode' => 'Agregar a Claude Code',
			'settings.assistants.setupOtherApps' => 'Agregar a otra aplicación de agentes',
			'settings.assistants.setupOtherAppsDescription' => 'Copia la entrada mcpServers que leen Claude Desktop, Cursor, Gemini CLI y otros',
			'settings.assistants.setupCopied' => 'Copiado al portapapeles',
			'settings.assistants.setupNoCommand' => 'Este build de Ham2K Power Logger no incluye el comando halo-mcp.',
			'settings.assistants.setupMoveApp' => 'Ham2K Power Logger se está ejecutando desde una ubicación temporal. Muévelo a tu carpeta Aplicaciones y ábrelo desde allí para configurar una aplicación de agentes.',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => 'Otro programa ocupa el puerto ${port}, o el sistema lo reserva, así que las aplicaciones de agentes no pueden conectarse.',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'Ham2K Power Logger no pudo escuchar en el puerto ${port}, así que las aplicaciones de agentes no pueden conectarse. Sigue intentándolo.',
			'settings.assistants.appWatch' => 'Solo observar',
			'settings.assistants.appChange' => 'Observar y hacer cambios',
			'settings.assistants.appRemove' => 'Eliminar',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · conectada ahora',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}, iniciada por ${launcher}',
			'settings.agentLink.title' => ({required Object name}) => '¿Permitir a ${name}?',
			'settings.agentLink.body' => ({required Object name}) => '${name} solicita usar Ham2K Power Logger.',
			'settings.agentLink.bodyLauncher' => ({required Object name, required Object launcher}) => '${name}, iniciada por ${launcher}, solicita usar Ham2K Power Logger.',
			'settings.agentLink.watch' => 'Observar',
			'settings.agentLink.watchDetail' => 'Leer tus operaciones y sus QSOs, los spots, la radio y tu equipo, observar lo que haces mientras registras y mostrar mensajes.',
			'settings.agentLink.change' => 'Hacer cambios',
			'settings.agentLink.changeDetail' => 'Completar el QSO, marcar spots, controlar la radio y el equipo, y cambiar la configuración y los diseños.',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name} dejó de esperar. Si lo permites, entrará la próxima vez que se conecte.',
			'settings.agentLink.warning' => 'Permite solo una aplicación que hayas iniciado tú mismo. El nombre es el que la propia aplicación declara, y puedes cambiar o eliminar lo que puede hacer en Configuración, en Aplicaciones Conectadas.',
			'settings.agentLink.deny' => 'No Permitir',
			'settings.agentLink.allow' => 'Permitir',
			'settings.extensionSections.activities' => 'Actividades',
			'settings.extensionSections.hunting' => 'Caza',
			'settings.extensionSections.contests' => 'Concursos',
			'settings.extensionSections.lookups' => 'Búsquedas',
			'settings.extensionSections.dashboard' => 'Tablero',
			'settings.map.title' => 'Mapas',
			'settings.map.style.title' => 'Estilo del Mapa',
			'settings.map.showCallsigns.title' => 'Mostrar Indicativos',
			'settings.map.showCallsigns.description' => 'Cada contacto es una píldora con su indicativo, en el color de su banda',
			'settings.map.showGrayline.title' => 'Mostrar Línea Gris',
			'settings.map.showGrayline.description' => 'Sombrea el lado nocturno de la Tierra, con el crepúsculo como degradado',
			'settings.map.movement.title' => 'Movimientos del Mapa',
			'settings.map.movement.zoomLine' => 'Acercar a la línea del QSO actual',
			'settings.map.movement.zoomLocation' => 'Acercar a la ubicación del QSO actual',
			'settings.map.movement.centerLine' => 'Centrar en la línea del QSO actual',
			'settings.map.movement.centerLocation' => 'Centrar en la ubicación del QSO actual',
			'settings.map.movement.none' => 'No cambiar la vista del mapa',
			'settings.map.framing.title' => 'Encuadre del Mapa',
			'settings.map.framing.allQsos' => 'Encuadrar para mostrar todos los QSOs',
			'settings.map.framing.country' => 'Encuadrar nuestro país',
			'settings.map.framing.continent' => 'Encuadrar nuestro continente',
			'settings.map.framing.world' => 'Encuadrar el mundo entero',
			'settings.map.framing.none' => 'No cambiar la vista del mapa',
			'settings.map.styleOpts.automatic' => 'Automático',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => 'Integraciones',
			'settings.linkSenders.title' => 'Enlaces de Otras Aplicaciones',
			'settings.linkSenders.unknownSender' => 'Cualquier otra aplicación',
			'settings.linkSenders.allowed' => 'Permitido',
			'settings.linkSenders.denied' => 'Denegado',
			'settings.linkSenders.remove' => 'Eliminar',
			'settings.privacy.title' => 'Privacidad',
			'settings.privacy.shareAppData.title' => 'Compartir datos de uso de la aplicación',
			'settings.privacy.shareAppData.descriptionOn' => 'Ayudándonos a mejorar la aplicación compartiendo datos de uso, configuración, fallos y rendimiento',
			'settings.privacy.shareAppData.descriptionOff' => 'Manteniendo privados los datos de uso de la aplicación.\nEl equipo de Ham2K no podrá detectar fallos u otros problemas.',
			'settings.privacy.shareOpData.title' => 'Compartir datos de operación',
			'settings.privacy.shareOpData.descriptionOn' => 'Compartiendo algunos datos de operación de forma pública y con otros usuarios',
			'settings.privacy.shareOpData.descriptionOff' => 'Manteniendo privados los datos de operación',
			'settings.privacy.privacyPolicy' => 'Política de Privacidad',
			'settings.privacy.termsOfService' => 'Términos de Servicio',
			'settings.operatorCall' => 'Indicativo del Operador',
			'settings.sync.title' => 'Sincronización en la Nube',
			'settings.sync.moreSettings' => 'Más ajustes de sincronización',
			'settings.sync.enable' => 'Habilitar Sincronización',
			'settings.sync.deviceKey' => 'Clave del Dispositivo',
			'settings.peers.title' => 'Otros Dispositivos',
			'settings.peers.enable' => 'Conectar con otros dispositivos',
			'settings.peers.enableDescription' => 'Permitir compartir operaciones, logging, CAT y GPS con otros dispositivos a través de la red local',
			'settings.peers.bleEnable' => 'Conectar por Bluetooth',
			'settings.peers.bleDescription' => 'Usar Bluetooth LE para conectar aunque no haya red local',
			'settings.peers.thisDevice' => 'Este Dispositivo',
			'settings.peers.deviceName' => 'Nombre',
			'settings.peers.deviceNameHint' => 'Cómo ven este dispositivo los demás dispositivos',
			'settings.peers.pairedDevices' => 'Dispositivos Vinculados',
			'settings.peers.noPairedDevices' => 'Aún no hay dispositivos vinculados. Activa esto en otro dispositivo de esta red para vincularlos.',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'No se pueden leer tus dispositivos vinculados: ${error}',
			'settings.peers.nearby' => 'Cercano',
			'settings.peers.connected' => 'Conectado',
			'settings.peers.viaBluetooth' => 'vía Bluetooth',
			'settings.peers.connecting' => 'Conectando…',
			'settings.peers.syncing' => 'Sincronizando…',
			'settings.peers.waitingForThem' => 'Esperando al otro dispositivo',
			'settings.peers.notConnected' => 'No conectado',
			'settings.peers.wantsToPair' => 'quiere compartir esta operación',
			'settings.peers.allow' => 'Permitir',
			'settings.peers.link' => 'Vincular',
			'settings.peers.reject' => 'Rechazar',
			'settings.peers.forget' => 'Olvidar',
			'settings.peers.forgetTitle' => ({required Object name}) => '¿Olvidar ${name}?',
			'settings.peers.forgetBody' => 'Dejará de sincronizarse con este dispositivo. Puedes permitirlo de nuevo más tarde, y los contactos ya registrados se conservan.',
			'settings.peers.pairTitle' => ({required Object name}) => 'Vincular con ${name}',
			'settings.peers.pairBody' => 'Este dispositivo está en tu red local y quiere conectarse.',
			'settings.peers.pairBodyBle' => 'Este dispositivo está cerca y quiere conectarse por Bluetooth LE.',
			'settings.peers.pairIdLabel' => 'ID del Dispositivo',
			'settings.peers.pairWarning' => 'Vincula solo dispositivos que reconozcas. Cualquier dispositivo de esta red puede enviar una solicitud.',
			'settings.peers.pairWarningBle' => 'Vincula solo dispositivos que reconozcas. Cualquier dispositivo cercano puede enviar una solicitud.',
			'settings.peers.problem' => ({required Object error}) => 'No se puede acceder a la red local: ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth: ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => 'Conectado a ${device}',
			'settings.peers.statusLost' => ({required Object device}) => 'Se perdió la conexión con ${device}',
			'settings.peers.statusLeft' => ({required Object device}) => '${device} salió',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '1 contacto de ${device} no se pudo guardar aquí. Se omitió para que el resto del log pudiera sincronizarse.', other: '${formatted} contactos de ${device} no se pudieron guardar aquí. Se omitieron para que el resto del log pudiera sincronizarse.', ), 
			'settings.peers.statusPerma' => ({required Object connected, required Object linked}) => 'Otros Dispositivos: ${connected} de ${linked} conectados',
			'settings.peers.screenEnable' => 'Compartir pantallas y ventanas',
			'settings.peers.screenDescription' => 'Permitir que otros dispositivos muestren pantallas o ventanas de esta computadora',
			'settings.peers.screenSources' => 'Pantallas y Ventanas',
			'settings.peers.screenRefresh' => 'Actualizar la lista',
			'settings.peers.screenUnsupportedPlatform' => 'Este dispositivo no puede compartir su pantalla. macOS sí puede; cualquier dispositivo puede mostrar una pantalla compartida por otro.',
			'settings.peers.screenUnsupportedVersion' => 'Compartir una pantalla requiere macOS 12.3 o posterior. Este dispositivo aún puede mostrar una pantalla compartida por otro.',
			'settings.peers.screenNeedsPermission' => 'macOS necesita tu permiso para grabar la pantalla antes de que esta aplicación pueda compartir una.',
			'settings.peers.screenGrantPermission' => 'Pedir permiso',
			'settings.peers.screenRelaunchAfterGranting' => 'Permítelo en Configuración del Sistema, en Privacidad y seguridad → Grabación de pantalla, y luego cierra y vuelve a abrir esta aplicación: macOS solo informa a una aplicación del cambio en su siguiente inicio.',
			'settings.peers.screenProblem' => ({required Object error}) => 'Compartir pantalla: ${error}',
			'settings.peers.screenChooseTitle' => 'Elegir Qué Compartir',
			'settings.peers.screenChooseButton' => 'Elegir qué compartir…',
			'settings.peers.screenTabScreens' => 'Pantallas',
			'settings.peers.screenTabApps' => 'Aplicaciones',
			'settings.peers.screenTabWindows' => 'Ventanas',
			'settings.peers.screenTabEmpty' => 'No se encontró nada de este tipo.',
			'settings.peers.screenSharedSummaryNone' => 'Aún no has elegido nada.',
			'settings.peers.screenThisDevice' => 'Este dispositivo',
			'settings.peers.screenSharedTo' => ({required Object devices}) => 'Se muestra en ${devices}',
			'settings.peers.screenSharedToNobody' => 'No se está mostrando',
			'settings.peers.screenStopSharing' => ({required Object name}) => 'Dejar de compartir ${name}',
			'settings.developerMode' => 'Modo Desarrollador',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} apoya a Ham2K',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} podría apoyar a Ham2K',
			'settings.supporter.contribute' => 'Contribuir',
			'settings.supporter.badge' => ({required Object year}) => 'Insignia de apoyo ${year}',
			'settings.syncPanel.subscription' => 'Suscripción',
			'settings.syncPanel.subscribe' => 'Suscribirse',
			'settings.syncPanel.subscribeDescription' => 'El plan gratuito sincroniza tus últimos 7 días entre dos dispositivos a velocidad reducida. Una suscripción sincroniza todas tus operaciones entre todos tus dispositivos a velocidad máxima.',
			'settings.syncPanel.subscribed' => 'Suscrito',
			'settings.syncPanel.subscribedDescription' => '¡Gracias por suscribirte! Todo se sincroniza a velocidad máxima entre todos tus dispositivos. Toca para gestionar.',
			'settings.syncPanel.purchasePending' => 'Termina la compra en tu navegador. Aparecerá aquí cuando se complete.',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => 'El servidor de sincronización no aceptó la suscripción: ${error}',
			'settings.syncPanel.purchaseUnavailable' => 'Las compras se asocian a tu cuenta de sincronización, y no se pudo acceder a ella. Inténtalo de nuevo cuando tengas conexión.',
			'settings.syncPanel.manageUnavailable' => 'La página de gestión de tu suscripción no se puede abrir en este momento. Una suscripción comprada en un teléfono se gestiona en la tienda de aplicaciones de ese teléfono.',
			'settings.syncPanel.configuration' => 'Configuración de Sincronización',
			'settings.syncPanel.enableTitle' => 'Sincronizar con Ham2K Log Filer',
			'settings.syncPanel.enabledDescription' => 'Respaldando y sincronizando tu log entre dispositivos',
			'settings.syncPanel.disabledDescription' => 'Desactivado: el log se queda solo en este dispositivo',
			'settings.syncPanel.syncing' => 'Sincronizando',
			'settings.syncPanel.account' => 'Cuenta',
			'settings.syncPanel.refresh' => 'Actualizar',
			'settings.syncPanel.switchAccounts' => 'Cambiar de Cuenta',
			'settings.syncPanel.switchAccountsDescription' => 'Vincular este dispositivo a otra cuenta con un código QR o por correo electrónico',
			'settings.syncPanel.connectionRequests' => 'Solicitudes de Conexión',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Un dispositivo está esperando para unirse a esta cuenta', other: '${n} dispositivos están esperando para unirse a esta cuenta', ), 
			'settings.syncPanel.accountEmailTitle' => 'Correo electrónico de la cuenta',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => 'Confirmación enviada a ${email}. Abre el enlace allí para completar el cambio.',
			'settings.syncPanel.resendConfirmation' => 'Reenviar Correo de Confirmación',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => 'Esperando confirmación de ${email}',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => 'Enviado de nuevo a ${email}.',
			'settings.syncPanel.deviceLinked' => 'Ese dispositivo ya está vinculado a esta cuenta.',
			'settings.syncPanel.checking' => 'Comprobando…',
			'settings.syncPanel.notLinked' => 'Aún no vinculado',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => '¿Reemplazar datos locales?',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} operación', other: '${n} operaciones', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} QSO', other: '${n} QSOs', ), 
			'settings.syncPanel.counts' => 'Datos Sincronizados',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'Este dispositivo: ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'Pendiente de subir: ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'Servidor: ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'Este dispositivo: comprobando…',
			'settings.syncPanel.countsServerChecking' => 'Servidor: comprobando…',
			'settings.syncPanel.countsServerUnavailable' => 'Servidor: no disponible',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'Esto respalda y borra ${operations} y ${qsos} de este dispositivo, y luego descarga los datos de la cuenta en su lugar. El respaldo se conserva en la base de datos de este dispositivo.',
			'settings.syncPanel.replace' => 'Reemplazar',
			'settings.syncPanel.pendingBannerTitle' => 'Nueva cuenta de Ham2K Log Filer detectada',
			'settings.syncPanel.pendingBannerBody' => 'Conserva las operaciones y QSOs existentes en este dispositivo y combínalos con la cuenta, o reemplázalos con los datos de la cuenta (en ambos casos queda un respaldo en este dispositivo).',
			'settings.syncPanel.combine' => 'Combinar',
			'settings.syncPanel.authIssueTitle' => 'La sincronización no puede conectarse',
			'settings.syncPanel.authIssueText' => 'Ham2K Log Filer sigue rechazando este dispositivo. Revisa tu indicativo en la configuración de sincronización.',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => 'Log sin respaldar desde ${time}',
			'settings.syncPanel.stuckText' => 'La sincronización sigue fallando. Lo que registres se queda en este dispositivo hasta que logre completarse.',
			'settings.syncPanel.openSettings' => 'Abrir configuración de sincronización',
			'settings.accounts.title' => 'Cuentas, Servicios y Fuentes de Datos',
			'settings.accounts.none' => 'No hay extensiones activas con cuentas',
			'settings.accounts.notConfigured' => 'Sin configurar',
			'settings.accounts.connected' => 'Conectado',
			'settings.accounts.cancelLogin' => 'Cancelar el inicio de sesión',
			'settings.accounts.openInBrowser' => 'Abrir en el Navegador',
			'settings.accounts.loggedInAs' => ({required Object identity}) => 'Sesión iniciada como ${identity}',
			'settings.accounts.pressSaveToKeep' => 'Pulsa Guardar para mantener esta cuenta conectada.',
			'settings.accounts.connectedTo' => ({required Object label}) => 'Conectado a ${label}',
			'settings.accounts.connect' => 'Conectar',
			'settings.accounts.signsInAt' => ({required Object host, required Object extension}) => 'Inicia sesión en ${host}, para ${extension}',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'Este inicio de sesión está registrado a nombre de ${owner}, así que ${extension} no puede usarlo',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => 'Otro servicio respondió al inicio de sesión de ${extension}, así que se detuvo',
			'settings.accounts.disconnect' => 'Desconectar',
			'settings.accounts.connectedAs' => 'Conectado como',
			'settings.accounts.test' => 'Probar',
			'settings.accounts.chooseFile' => 'Elegir Archivo…',
			'settings.accounts.removeFile' => 'Eliminar',
			'settings.accounts.noFileChosen' => 'Sin archivo elegido',
			'settings.accounts.fileChosen' => 'Archivo elegido',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name} es demasiado grande: esta cuenta admite un archivo de hasta ${size} KB',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name} es demasiado grande: esta cuenta admite un archivo de hasta ${size} bytes',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'No se pudo leer ese archivo: ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name} está vacío',
			'settings.accounts.certificatePassword' => 'Contraseña de este archivo de certificado',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'La contraseña no abre ${name}',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name} no contiene una clave privada, así que no puede firmar. Guarda el certificado de nuevo, con su clave',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} no es un archivo de certificado (.p12)',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name} contiene un certificado con el que esta aplicación no puede firmar',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'Este dispositivo no tiene la clave de ${name}. Elige el archivo de nuevo para firmar desde aquí',
			'settings.accounts.saveFailed' => ({required Object error}) => 'Error al guardar: ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'Error al iniciar sesión: ${error}',
			'settings.accounts.lookupFailed' => 'Las cuentas no están disponibles ahora mismo: inténtalo de nuevo en un momento',
			'settings.accounts.browserLoginTitle' => 'Termina de iniciar sesión con tu navegador',
			'settings.accounts.relayLoginWaiting' => 'Esperando a que termines de iniciar sesión: esto continuará automáticamente en cuanto lo hagas.',
			'settings.accounts.loginNoResponse' => 'Este dispositivo aún no ha recibido respuesta del inicio de sesión. Si ya terminaste en tu navegador, cancela e intenta conectarte de nuevo.',
			'settings.accounts.relayLoginNotOpened' => 'Ham2K Power Logger no pudo abrir tu navegador automáticamente. Usa el botón de abajo para abrir tú mismo la página de inicio de sesión.',
			'settings.accounts.relayLoginUnavailable' => 'No se pudo conectar con el servidor de sincronización necesario para completar este inicio de sesión. Revisa tu conexión e inténtalo de nuevo.',
			'settings.accounts.loginIncompleteResponse' => 'Ese intento de inicio de sesión no se completó correctamente. Por favor, intenta conectarte de nuevo.',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'el servicio de inicio de sesión no aceptó canjear el código (HTTP ${status})',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'el servicio de inicio de sesión no aceptó canjear el código (HTTP ${status}: ${code})',
			'settings.accounts.tokenReplyUnreadable' => 'el servicio de inicio de sesión respondió sin los tokens',
			'settings.accounts.noKeyringTitle' => 'No se pueden guardar las credenciales de las cuentas',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'Ham2K Power Logger no puede acceder a un servicio de llavero en esta computadora, así que no puede guardar ni leer las credenciales de las cuentas: conectar una cuenta fallará hasta que esto se resuelva. Instala e inicia **gnome-keyring**, **KWallet** o **KeePassXC**, o desbloquea el llavero que ya tienes, y luego reinicia. El logging, las exportaciones y los archivos de datos no se ven afectados; la sincronización del log permanece desactivada mientras tanto.',
			'settings.accounts.noKeyringInline' => 'No se pueden guardar las credenciales: no se puede acceder al llavero de esta computadora. Instala e inicia gnome-keyring, KWallet o KeePassXC, o desbloquea el que ya tienes.',
			'settings.accounts.noSecureStorageInline' => 'No se pueden guardar las credenciales: no se puede acceder al almacenamiento seguro de esta computadora.',
			'settings.station.title' => 'Configuración de Estación y Control CAT',
			'settings.station.none' => 'No hay equipos configurados',
			'settings.station.add' => 'Agregar',
			'settings.station.addTitle' => 'Agregar equipo',
			'settings.station.searchHint' => 'Buscar equipos',
			'settings.station.noMatches' => 'Ningún equipo coincide',
			'settings.station.detectedEquipment' => 'Equipos Detectados',
			'settings.station.discoveryUnavailable' => ({required Object error}) => 'No se puede escuchar en busca de radios: ${error}',
			'settings.station.edit' => 'Editar equipo',
			'settings.station.name' => 'Nombre',
			'settings.station.nameDescription' => 'Cómo lo llamas: "Radio Izquierda". Opcional.',
			'settings.station.transport' => 'Conexión',
			'settings.station.transportOther' => 'Otra…',
			'settings.station.speExpertNotes' => '- **Cierra primero el programa Term de SPE.** El puerto del amplificador admite un solo programa a la vez, y sus puertos USB y RS-232 no se pueden usar al mismo tiempo.\n- **Encender mantiene encendido el amplificador.** Pone en alto la línea DTR del puerto y la mantiene así, como hace el propio programa de SPE, y este amplificador lo recuerda, así que cada conexión vuelve a ponerla en alto. Mientras esté en alto, el interruptor de encendido del propio amplificador no puede apagarlo. Apagar la baja y apaga el amplificador. Salir de la aplicación o desconectar el cable también puede apagarlo.\n- **El amplificador elige su propia banda** a partir del CAT o de los datos de banda de la radio, igual que sin la aplicación. Bajar Banda y Subir Banda solo la cambian paso a paso, a mano.',
			'settings.station.serialTcpNotes' => 'Un puente serie de red (ser2net, un servidor de dispositivos serie, socat) entrega el puerto serie del equipo a un socket TCP, y la aplicación habla con el equipo a través del puente como a través de un cable. Ingresa la dirección y el puerto del puente, no los del equipo.\n\n- **Solo modo raw.** Un puente en modo telnet o RFC 2217 agrega sus propios bytes al flujo, y el equipo los lee como basura. En ser2net, haz que el accepter de la conexión sea `tcp` a secas, sin `telnet`.\n- **El puente establece la velocidad**, y debe coincidir con la del propio equipo, igual que con un cable. Pon Velocidad, en Configuración Avanzada, al mismo valor, para que la aplicación ajuste su ritmo a esa línea. Una línea que el equipo necesite mantenida, como RTS en un Kenwood o DTR en un amplificador SPE, también le corresponde al puente mantenerla: la aplicación no puede moverla.\n- **Un cliente a la vez.** La mayoría de los puentes admiten una conexión por puerto y cortan de inmediato cualquier otra. La conexión falla entonces con el motivo que da el puente o, cuando no da ninguno, indica que algo más puede estar usando el puerto, como un programa de registro, WSJT-X o rigctld en la estación.\n- **La aplicación espera medio segundo después de conectar** antes de enviar nada, mientras el puente abre el puerto serie: un puente descarta lo que llega antes.',
			'settings.station.serialTcpBaudRateDescription' => 'La velocidad a la que el puente opera el puerto serie de la radio: la velocidad CAT de la radio. La establece el ajuste del propio puente; esto le indica a la aplicación qué tan rápida es esa línea.',
			'settings.station.moreBand' => 'Más',
			'settings.station.host' => 'Dirección',
			'settings.station.hostDescription' => 'El nombre de host o la dirección IP de la radio en tu red.',
			'settings.station.port' => 'Puerto',
			'settings.station.hostRequired' => 'Se requiere una dirección',
			'settings.station.portInvalid' => 'El puerto debe estar entre 1 y 65535',
			'settings.station.listenPort' => 'Escuchar en el Puerto',
			'settings.station.listenPortDescription' => 'El puerto al que está configurada para enviar la aplicación que comparte el GPS.',
			'settings.station.listeningOn' => ({required Object port}) => 'Escuchando en el puerto ${port}',
			'settings.station.connect' => 'Conectar',
			'settings.station.disconnect' => 'Desconectar',
			'settings.station.stopConnecting' => 'Dejar de conectar',
			'settings.station.remove' => 'Eliminar',
			'settings.station.removeTitle' => ({required Object name}) => '¿Eliminar ${name}?',
			'settings.station.removeMessage' => 'Esto solo lo elimina de la aplicación. La configuración del equipo queda como está.',
			'settings.station.unknownType' => ({required Object typeKey}) => 'Tipo de equipo no reconocido "${typeKey}"',
			'settings.station.report' => 'Informar',
			'settings.station.reportTitle' => 'Informar sobre esta radio',
			'settings.station.reportIntro' => 'Cuéntanos qué radio es realmente y cómo te fue. Tu informe se convierte en una tarjeta que lee el equipo de Ham2K, y lo que escribas sobre cómo lograste hacerla funcionar puede terminar ayudando al próximo operador con la misma radio.',
			'settings.station.reportManufacturer' => 'Fabricante',
			'settings.station.reportManufacturerDescription' => 'Quién la fabrica: Icom, Yaesu, Kenwood, Elecraft…',
			'settings.station.reportManufacturerRequired' => 'Se requiere un fabricante',
			'settings.station.reportModel' => 'Modelo',
			'settings.station.reportModelDescription' => 'El modelo, tal como lo llama la propia radio: "IC-7300", "FT-991A".',
			'settings.station.reportModelRequired' => 'Se requiere un modelo',
			'settings.station.reportOutcome' => '¿Cómo te fue?',
			'settings.station.reportOutcomeWorks' => 'Funcionó bien',
			'settings.station.reportOutcomeIssues' => 'Funcionó, con problemas',
			'settings.station.reportOutcomeFails' => 'No funcionó en absoluto',
			'settings.station.reportOutcomeRequired' => 'Por favor, cuéntanos cómo te fue',
			'settings.station.reportComments' => 'Comentarios',
			'settings.station.reportCommentsPlaceholder' => 'Qué funcionó, qué no, cualquier cosa que te haya sorprendido.',
			'settings.station.reportHints' => 'Consejos de resolución de problemas',
			'settings.station.reportHintsPlaceholder' => '¿Quieres sugerir algunos consejos de resolución de problemas para otros usuarios?',
			'settings.station.reportSend' => 'Enviar informe',
			'settings.station.reportSending' => 'Enviando tu informe…',
			'settings.station.reportSent' => ({required Object ref}) => 'Gracias, tu informe quedó registrado como ${ref}.',
			'settings.station.reportSentNoRef' => 'Gracias, tu informe fue enviado.',
			'settings.station.reportFailed' => ({required Object error}) => 'El informe no se envió: ${error}',
			'settings.station.troubleshootingNotes' => 'Notas de Resolución de Problemas',
			'settings.station.mainVfo' => 'VFO Principal',
			'settings.station.serialPort' => 'Puerto serie',
			'settings.station.serialPortDescription' => 'El puerto donde aparece la interfaz CAT de la radio.',
			'settings.station.serialPortRequired' => 'Elige un puerto serie',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => 'puerto ${n} de ${total}',
			'settings.station.serialPortSuggested' => 'sugerido',
			'settings.station.serialPortJustNow' => 'Conectado recientemente',
			'settings.station.serialPortNoDriver' => 'sin controlador',
			'settings.station.serialDeviceRequest' => 'Agregar un dispositivo USB…',
			'settings.station.bleDevice' => 'Dispositivo Bluetooth LE',
			'settings.station.bleDeviceDescription' => 'El puente serie a través del cual se conecta tu radio, como un LiNK500MP en Modo 4 o un adaptador serie BLE.',
			'settings.station.bleScan' => 'Buscar dispositivos Bluetooth LE…',
			'settings.station.bleScanNoneFound' => 'No se encontraron dispositivos Bluetooth LE. Comprueba que el puente esté encendido, cerca y en su modo Bluetooth LE (Modo 4 en un LiNK500MP).',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'No se pudo ejecutar la búsqueda de Bluetooth LE: ${reason}',
			'settings.station.bleOff' => 'El Bluetooth está desactivado.',
			'settings.station.bleDenied' => 'No se concedió el permiso de Bluetooth. Permítelo en la configuración del sistema e inténtalo de nuevo.',
			'settings.station.bleUnsupported' => 'Este dispositivo no tiene Bluetooth LE.',
			'settings.station.bleStarting' => 'El Bluetooth todavía se está iniciando. Inténtalo de nuevo en un momento.',
			'settings.station.bleConnectFailed' => 'No se puede conectar con el dispositivo Bluetooth LE. Comprueba que esté encendido, cerca y que no esté conectado a otra aplicación.',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'Este dispositivo Bluetooth LE no tiene ningún servicio serie que la aplicación reconozca. Por favor, informa de ello indicando sus servicios: ${services}',
			'settings.station.baudRate' => 'Velocidad (baudios)',
			'settings.station.baudRateDescription' => 'Debe coincidir con el menú CAT de la radio. Si no coinciden, la radio devuelve basura y ningún error.',
			'settings.station.serialRtsHigh' => 'Mantener RTS en alto',
			'settings.station.serialRtsHighDescription' => 'Solo para una radio que espera RTS antes de responder, como un Yaesu con CAT RTS activado. En un Digirig, un SignaLink y la mayoría de los cables caseros, RTS es el PTT, y mantenerlo en alto transmite.',
			'settings.station.serialDtrHigh' => 'Mantener DTR en alto',
			'settings.station.serialDtrHighDescription' => 'Solo para una interfaz CAT que se alimenta de DTR, como algunos cables RS-232 para el FT-817. En muchos cables, DTR manipula el CW o activa el PTT, y mantenerlo en alto transmite.',
			'settings.station.serialUsbDriver' => 'Controlador del chip USB',
			'settings.station.serialUsbDriverDescription' => 'Automático reconoce la mayoría de los adaptadores. Elige el chip solo para uno que la lista de puertos muestre sin controlador: su empaque o una lista de dispositivos USB indican cuál es.',
			'settings.station.serialUsbDriverAuto' => 'Automático',
			'settings.station.civAddress' => 'Dirección CI-V de la radio',
			'settings.station.civAddressDescription' => 'Hexadecimal, como aparece en el menú CI-V de la radio. El IC-705 viene de fábrica con A4.',
			'settings.station.civAddressInvalid' => 'Una dirección CI-V son dos dígitos hexadecimales, de 01 a FF',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'Slice ${letter} en esta aplicación',
			'settings.station.flexSliceOnApp' => ({required Object letter, required Object app}) => 'Slice ${letter} en ${app}',
			'settings.station.flexSliceOnAppAt' => ({required Object letter, required Object app, required Object station}) => 'Slice ${letter} en ${app}, en ${station}',
			'settings.station.flexSliceAt' => ({required Object letter, required Object station}) => 'Slice ${letter} en ${station}',
			'settings.station.flexNewSlice' => 'Nuevo Slice',
			'settings.station.flexNewSliceRefused' => 'La radio no abrió un nuevo slice',
			'settings.station.flexCloseSliceRefused' => 'La radio no cerró el slice',
			'settings.station.flexStationRefused' => 'La radio rechazó esta aplicación como estación',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'No se activó el PTT: aún se intenta contactar con ${station}, que controla el slice',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'No se puede escuchar aquí: la salida ${name} no está conectada',
			'settings.station.audioProblemOutputOpen' => 'No se puede escuchar aquí: no se pudo abrir la salida de audio',
			'settings.station.audioProblemRoute' => 'No se puede escuchar aquí: esta aplicación no pudo enrutar su audio',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'No se puede escuchar aquí: la tarjeta de sonido ${name} no está conectada',
			'settings.station.audioProblemReceiveCardOpen' => 'No se puede escuchar aquí: no se pudo abrir su tarjeta de sonido',
			'settings.station.audioProblemDaxChannels' => 'No se puede escuchar aquí: todos los canales DAX de la radio están ocupados',
			'settings.station.audioProblemStream' => 'No se puede escuchar aquí: la radio rechazó su flujo de audio',
			'settings.station.audioProblemStreamUnanswered' => 'No se puede escuchar aquí: la radio no respondió cuando se le pidió su audio',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'No se puede hablar aquí: el micrófono ${name} no está conectado',
			'settings.station.audioProblemMicrophoneOpen' => 'No se puede hablar aquí: no se pudo abrir el micrófono',
			'settings.station.audioProblemTalkStream' => 'No se puede hablar aquí: la radio rechazó el flujo del micrófono',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'No se puede hablar aquí: la tarjeta de sonido ${name} no está conectada',
			'settings.station.audioProblemTalkCardOpen' => 'No se puede hablar aquí: no se pudo abrir su tarjeta de sonido',
			'settings.station.audioProblemTalkCardRefused' => 'No se puede transmitir: la radio no aceptó el audio de la computadora',
			'settings.station.audioProblemTalkNotReady' => 'Aún no se puede hablar aquí: la radio no ha tomado el flujo del micrófono',
			'settings.station.audioProblemIpv4' => 'El audio no puede pasar por esta computadora: conéctate a la radio por una dirección IPv4',
			'settings.station.audioProblemEngine' => 'El audio no puede pasar por esta computadora: no se pudo iniciar el motor de audio de esta aplicación',
			'settings.station.flexStationNameComputer' => 'Nombre en SmartSDR de esta computadora',
			'settings.station.flexStationNameDevice' => 'Nombre en SmartSDR de este dispositivo',
			'settings.station.flexStationNameDescription' => 'El nombre bajo el que SmartSDR y las demás estaciones de la radio muestran los slices de esta aplicación. Si se deja vacío, es el nombre de este sistema.',
			'settings.station.flexCloseSlice' => 'Cerrar Slice',
			'settings.station.flexSliceInvalid' => 'Elige uno de los slices de la radio, de la A a la H',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'El slice ${letter} no está en uso en esta radio: elige otro slice o créalo en SmartSDR',
			'settings.station.listenToAudio' => 'Escuchar Audio',
			'settings.station.fullDuplex' => 'Full Duplex',
			'settings.station.fullDuplexOn' => 'Los demás slices de la radio siguen recibiendo mientras transmite',
			'settings.station.fullDuplexOff' => 'Los demás slices de la radio se silencian mientras transmite',
			'settings.station.fullDuplexRefused' => 'La radio no permitió cambiar Full Duplex',
			'settings.station.audioMixing' => 'Mezcla de Audio',
			'settings.station.audioVolume' => 'Volumen',
			'settings.station.audioOutput' => 'Salida',
			'settings.station.audioOutputDefault' => 'La salida por defecto del sistema',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name} (no se pudieron listar los dispositivos)',
			'settings.station.audioOnThisComputer' => 'En Esta Computadora',
			'settings.station.audioOnThisDevice' => 'En Este Dispositivo',
			'settings.station.audioOnTheRadio' => 'En la Radio',
			'settings.station.audioThroughCard' => ({required Object name}) => 'A través de ${name}',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}: ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'I',
			'settings.station.audioBalanceRightShort' => 'D',
			'settings.station.audioBalanceOf' => ({required Object name}) => 'Balance de ${name}',
			'settings.station.audioBalanceCentered' => 'Centrado',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '${percent}% a la izquierda',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '${percent}% a la derecha',
			'settings.station.audioMute' => ({required Object name}) => 'Silenciar ${name}',
			'settings.station.audioUnmute' => ({required Object name}) => 'Activar el sonido de ${name}',
			'settings.station.audioMixAllMuted' => 'En silencio',
			'settings.station.audioMixMuted' => ({required Object names}) => 'En silencio: ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name} (sin conectar)',
			'settings.station.receiveAudioDelay' => 'Búfer máximo del audio de recepción',
			'settings.station.receiveAudioDelayDescription' => 'Cuánto puede retrasarse el audio respecto a la radio para aguantar una red congestionada. Más corto es más inmediato, pero se corta más a menudo, sobre todo por Wi-Fi.',
			'settings.station.receiveAudioDelay40' => 'Corto, hasta 40 ms (red cableada)',
			'settings.station.receiveAudioDelay100' => 'Medio, hasta 100 ms',
			'settings.station.receiveAudioDelay250' => 'Largo, hasta 250 ms (Wi-Fi)',
			'settings.station.receiveAudioDelay500' => 'El más largo, hasta 500 ms',
			'settings.station.microphone' => 'Micrófono',
			'settings.station.microphoneDefault' => 'La entrada por defecto del sistema',
			'settings.station.channelNotInUse' => 'sin usar',
			'settings.station.channelHeldByUnknown' => 'en uso por otro programa',
			'settings.station.flexNoSlices' => 'Esta radio no ha informado de ningún slice: comprueba que SmartSDR esté en ejecución y que este cliente pueda suscribirse',
			'settings.station.spectrumUnsupported' => 'Esta radio no envía espectro por CAT',
			'settings.station.spectrumRequiresBaud' => 'Requiere CAT a 115200 bps',
			'settings.station.spectrumNoRadio' => 'No hay ninguna radio conectada',
			'settings.station.spectrumWaiting' => 'Esperando el espectro de la radio…',
			'settings.station.spectrumUnavailable' => 'La visualización del espectro no está disponible',
			'settings.station.spectrumScopeUnavailable' => 'Este SDR no está disponible',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'Este SDR sigue a ${radio}',
			'settings.station.spectrumFlexNoSlice' => 'El Flex no tiene ningún slice libre para mostrar la banda de esta radio',
			'settings.station.spectrumFlexNotConnected' => 'El Flex no está conectado',
			'settings.station.spectrumFlexRefused' => 'El Flex no permitió abrir un slice para mostrar la banda de esta radio',
			'settings.station.spectrumFlexSliceDisconnected' => 'Uno de los slices del Flex está desconectado',
			'settings.station.spectrumFlexOwnSlice' => 'Esta radio es uno de los slices del propio Flex y tiene su propio visor de espectro',
			'settings.station.spectrumNoDaxChannel' => 'Todos los canales DAX IQ de esta radio están en uso',
			'settings.station.spectrumNoPanadapter' => 'Este slice no tiene panadaptador en la radio',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => 'La radio rechazó un flujo DAX IQ (error ${code})',
			'settings.station.spectrumNoUdp' => 'Los datos de espectro de la radio no pueden llegar a este dispositivo',
			'settings.station.spectrumTciNoIq' => 'No llega IQ desde el servidor TCI. Thetis lo envía a partir de la versión 2.10.3.13.',
			'settings.station.spectrumK4Unavailable' => 'No se puede recibir el espectro LAN del K4. Reintentando…',
			'settings.station.spectrumK4RemoteUnavailable' => 'No se puede recibir el espectro remoto del K4',
			'settings.station.spectrumScopeRefused' => 'La radio rechazó los comandos de su visor de espectro',
			'settings.station.spectrumOutOfRange' => 'El visor de espectro de la radio está ajustado fuera del rango que puede mostrar',
			'settings.station.spectrumBandUnsupported' => 'El visor de espectro de la radio no se puede mostrar en esta banda',
			'settings.station.spectrumCropped' => ({required Object why}) => 'Recortado de un barrido más ancho. ${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => 'Ya hay ${max} barridos más estrechos de esta radio en ejecución',
			'settings.station.spectrumNoSweepToSpare' => 'La radio no tiene ningún otro barrido libre',
			'settings.station.spectrumSweepFailed' => 'Este barrido más estrecho dejó de funcionar',
			'settings.station.civScopeAdjust' => 'Ajustar automáticamente el visor de espectro',
			'settings.station.civScopeAdjustApp' => 'Dejar que esta aplicación ajuste el visor de espectro',
			'settings.station.civScopeAdjustRadio' => 'Usar la configuración del visor de espectro de la radio tal como está',
			'settings.station.spectrumSdrNoRadio' => 'Esperando la frecuencia de la radio vinculada…',
			'settings.station.spectrumSdrNotConnected' => 'El SDR no está conectado',
			'settings.station.spectrumSdrNoIf' => 'Establece la frecuencia de FI de la radio en la configuración de este SDR',
			'settings.station.spectrumSdrUnreachable' => 'El SDR no puede sintonizar donde está la radio, o bien otro programa lo tiene sintonizado en otra parte',
			'settings.station.spectrumSdrServerClosed' => 'La conexión con el servidor SDR terminó. Puede que esté ocupado, que no tenga ningún receptor conectado o que esté fuera de alcance',
			'settings.station.sdrTuning' => 'Entrada de antena',
			'settings.station.sdrTuningDescription' => 'De dónde viene la señal del receptor. Con su propia antena se sintoniza solo para seguir a la radio; en la salida de FI de la radio se queda en la FI.',
			'settings.station.sdrTuningIndependent' => 'Su propia antena',
			'settings.station.sdrTuningIfTap' => 'La salida de FI de la radio',
			'settings.station.sdrIfHz' => 'Frecuencia de FI (Hz)',
			'settings.station.sdrIfHzDescription' => 'Solo para una salida de FI: la frecuencia a la que queda el dial de la radio en su FI, como 68330000 en un FT-817.',
			'settings.station.sdrIfInverted' => 'La FI está invertida',
			'settings.station.sdrGainDb' => 'Ganancia (dB)',
			'settings.station.sdrGainDbDescription' => 'Déjalo vacío para usar la ganancia automática del receptor.',
			'settings.station.sdrOffsetHz' => 'Desplazamiento de frecuencia (Hz)',
			'settings.station.sdrOffsetHzDescription' => 'Se suma a cada frecuencia enviada al receptor, para un upconverter: 125000000 para un Ham It Up.',
			'settings.station.sdrPpm' => 'Corrección de frecuencia (ppm)',
			'settings.station.rtlDirectSampling' => 'Muestreo directo',
			'settings.station.rtlDirectSamplingDescription' => 'Para HF en un RTL-SDR V3 sin upconverter. Un RTL-SDR V4 llega a HF sin él.',
			'settings.station.rtlDirectSamplingOff' => 'Desactivado',
			'settings.station.rtlDirectSamplingI' => 'Rama I',
			'settings.station.rtlDirectSamplingQ' => 'Rama Q',
			'settings.station.rtlTcpNotAServer' => 'Esto no es un servidor rtl_tcp',
			'settings.station.rtlTcpNotes' => 'Esto se conecta a un **servidor rtl_tcp que ejecutas tú mismo** en la computadora donde está enchufado el dongle.\n\n- **Inícialo** con `rtl_tcp -a 0.0.0.0` para que otras máquinas puedan acceder a él; en la misma máquina basta con `rtl_tcp`.\n- **El puerto** es 1234 salvo que lo hayas iniciado con `-p`.\n- **Un programa a la vez:** rtl_tcp atiende a un solo cliente. La aplicación se conecta solo mientras se muestra el espectro, y lo suelta unos segundos después de que se cierra.\n- **En Android**, la aplicación *SDR driver* ejecuta el mismo servidor en el teléfono.',
			'settings.station.rspTcpNotes' => 'Esto se conecta a un **servidor rsp_tcp que ejecutas tú mismo** en la computadora donde está enchufado el RSP, con la API de SDRplay instalada allí.\n\n- **Inícialo** con `rsp_tcp -a 0.0.0.0`.\n- **El puerto** es 1234 salvo que lo hayas iniciado con `-p`.\n- **Un programa a la vez:** el servidor acepta un solo cliente. La aplicación se conecta solo mientras se muestra el espectro.',
			'settings.station.spyServerNoDevice' => 'El SpyServer no tiene ningún receptor conectado',
			'settings.station.spyServerNotAServer' => 'Esto no es un SpyServer, o no es una versión con la que esta aplicación pueda comunicarse',
			'settings.station.spyServerGarbled' => 'No se pudo leer el flujo de datos del SpyServer',
			'settings.station.spyServerNoSpectrum' => 'El SpyServer no está enviando un espectro',
			'settings.station.spyServerGain' => 'Paso de ganancia',
			'settings.station.spyServerGainDescription' => 'De 0 al paso más alto del receptor. Déjalo vacío para conservar la ganancia propia del servidor. Solo el primer programa conectado al servidor puede cambiarla.',
			'settings.station.sdrUsbSerial' => 'Número de serie',
			'settings.station.sdrUsbSerialDescription' => 'Qué receptor usar cuando hay más de uno enchufado. Déjalo vacío para usar el primero que se encuentre.',
			'settings.station.sdrUsbGain' => 'Paso de ganancia',
			'settings.station.sdrUsbGainDescription' => 'De 0 a 21. Déjalo vacío para usar la ganancia automática del receptor.',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => 'No se pudo abrir el receptor: ${why}',
			'settings.station.sdrUsbUnavailable' => 'Este build de la aplicación no puede usar receptores por USB',
			'settings.station.sdrUsbSdrplayMissing' => 'La API de SDRplay no está instalada. Instala el software de SDRplay para esta computadora e inténtalo de nuevo',
			'settings.station.sdrUsbSdrplayOnMac' => 'En un Mac, un receptor SDRplay se conecta mediante rsp_tcp: agrégalo como SDRplay en la red',
			'settings.station.sdrUsbLost' => 'El receptor se detuvo. ¿Sigue enchufado?',
			'settings.station.sdrUsbNotes' => 'Esto abre el receptor en el USB de esta computadora, sin ningún otro software en ejecución.\n\n- **Solo un programa puede usarlo a la vez.** Cierra primero SDR#, SDR++ o SpyServer.\n- **En Windows**, si no se encuentra, el receptor necesita el controlador WinUSB: instálalo con Zadig, o con el instalador de controladores que viene con SDR#.\n- **En Linux**, el receptor necesita una regla udev para poder abrirse sin root, por ejemplo en `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` para un Airspy R2 o Mini, y `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` para un Airspy HF+. Luego desenchúfalo y vuelve a enchufarlo.',
			'settings.station.sdrUsbSdrplayNotes' => 'Esto abre un receptor SDRplay mediante la **API de SDRplay**, que viene con el software propio de SDRplay para Windows y Linux: instálalo primero.\n\n- **Solo un programa puede usarlo a la vez.** Cierra primero SDRuno, SDRconnect o SDR++.\n- **En un Mac**, conecta el receptor mediante `rsp_tcp` y agrégalo como SDRplay en la red.\n- Un RSPduo se usa como un solo receptor, con su primer sintonizador.',
			'settings.station.spyServerNotes' => 'Esto se conecta al **SpyServer de Airspy**, en ejecución en la computadora donde está enchufado el receptor, o a uno público.\n\n- **El puerto** es 5555 salvo que el `spyserver.config` del servidor indique otra cosa.\n- **El servidor calcula el espectro** y envía unas pocas decenas de kilobytes por segundo, así que también funciona por internet.\n- **Solo el primer programa conectado puede resintonizar el receptor.** Mientras haya otro conectado, el espectro muestra solo lo que el receptor ya tiene sintonizado.\n- **Si se conecta y se corta enseguida,** el servidor está lleno o no tiene ningún receptor conectado.',
			'settings.station.n3fjpNoRig' => 'N3FJP no tiene configurada una interfaz de radio, así que esto sigue lo que se escribe en N3FJP, no una radio',
			'settings.station.winkeyerKeyPort' => 'Salida de manipulación',
			'settings.station.winkeyerKeyPortDescription' => 'En cuál de los dos conectores de salida del keyer está enchufada tu radio.',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'Puerto ${n}',
			'settings.station.winkeyerPtt' => 'Usar el PTT del keyer',
			'settings.station.winkeyerPttDescription' => 'Activa la línea PTT del mismo conector, para un amplificador o una radio que lo necesite. Déjalo desactivado para una radio que se manipula por su conector de manipulador.',
			'settings.station.winkeyerNoAnswer' => 'Ningún WinKeyer respondió en este puerto',
			'settings.station.winkeyerStoppedAnswering' => 'El WinKeyer dejó de responder mientras enviaba; el mensaje se descartó',
			'settings.station.icomControlPort' => 'Puerto de control (UDP)',
			'settings.station.icomControlPortDescription' => 'El Control Port (UDP) de la radio: 50001 salvo que se haya cambiado en su configuración de red, o redirigido a otro.',
			'settings.station.icomSerialPort' => 'Puerto serie (UDP)',
			'settings.station.icomSerialPortDescription' => 'El Serial Port (UDP) de la radio: 50002 salvo que se haya cambiado en su configuración de red, o redirigido a otro.',
			'settings.station.icomPortsDiffer' => 'Los puertos de control y serie deben ser distintos',
			'settings.station.radioUser' => 'Usuario de la radio',
			'settings.station.radioPass' => 'Contraseña de la radio',
			'settings.station.radioLoginDescription' => 'El inicio de sesión remoto de la radio (Network → Remote), no la contraseña de tu WiFi.',
			'settings.station.radioUserRequired' => 'Se requiere el usuario de control remoto de la radio',
			'settings.station.connectFailedBridgeClosed' => 'El puente cortó la conexión de inmediato. Puede que otro programa de la estación tenga el puerto de la radio: un programa de registro, WSJT-X o rigctld.',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'El puente cortó la conexión de inmediato, diciendo “${said}”.',
			'settings.station.connectFailedBusy' => 'Dispositivo en uso',
			'settings.station.connectFailedDenied' => 'Acceso denegado',
			'settings.station.connectFailedDevice' => 'Dispositivo no encontrado',
			'settings.station.connectFailedUnsupported' => 'Ningún controlador reconoce el chip de este adaptador USB. Si sabes cuál es, elígelo en Controlador del chip USB, en Configuración Avanzada.',
			'settings.station.connectFailedLines' => 'No se pudieron mantener RTS/DTR como están configurados, así que se cerró el puerto. Puede que otro programa haya dejado activado el control de flujo por hardware: desenchufa el cable y vuelve a enchufarlo.',
			'settings.station.connectFailedNetwork' => 'No se puede encontrar la radio en la red. Comprueba su dirección y que esté encendida y accesible.',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'El puerto ${port} de este dispositivo ya está en uso. Cierra lo que esté escuchando en él, o cambia el puerto.',
			'settings.station.connectFailedListen' => ({required Object port}) => 'No se pudo escuchar en el puerto ${port}. Elige un puerto entre 1024 y 65535.',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => 'No se pudo escuchar en el puerto ${port}: ${detail}',
			'settings.station.gpsdNoDevice' => 'gpsd no tiene ningún receptor GPS',
			'settings.station.gpsdSaid' => ({required Object message}) => 'gpsd lo rechazó: ${message}',
			'settings.station.gpsWaiting' => 'Esperando datos NMEA',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'El puerto ${port} de este dispositivo ya está en uso, y las respuestas llegan ahí. Cierra lo que esté escuchando en él, incluido otro nodo de PstRotator, o cambia el puerto.',
			'settings.station.connectFailedTimeout' => 'La radio no respondió a tiempo. Comprueba que esté encendida y accesible.',
			'settings.station.models.flexRadio' => 'FlexRadio (SmartSDR)',
			'settings.station.models.ananThetis' => 'Apache Labs ANAN (Thetis)',
			'settings.station.models.sunSdr' => 'Expert Electronics SunSDR (ExpertSDR3)',
			'settings.station.models.ft891' => 'Yaesu FT-891',
			'settings.station.models.ft991a' => 'Yaesu FT-991/A',
			'settings.station.models.ft710' => 'Yaesu FT-710',
			'settings.station.models.ftdx10' => 'Yaesu FTDX10',
			'settings.station.models.ftx1' => 'Yaesu FTX-1',
			'settings.station.models.ft817' => 'Yaesu FT-817 / FT-818',
			'settings.station.models.ft857' => 'Yaesu FT-857',
			'settings.station.models.ft897' => 'Yaesu FT-897',
			'settings.station.models.ft450' => 'Yaesu FT-450 / FT-450D',
			'settings.station.models.ftdx3000' => 'Yaesu FTDX3000',
			'settings.station.models.ft950' => 'Yaesu FT-950',
			'settings.station.models.ftdx1200' => 'Yaesu FTDX1200',
			'settings.station.models.ft2000' => 'Yaesu FT-2000 / FT-2000D',
			'settings.station.models.ftdx5000' => 'Yaesu FTDX5000',
			'settings.station.models.q900' => 'Guohetec Q900',
			'settings.station.models.tenTecEagle' => 'Ten-Tec Eagle (599)',
			'settings.station.models.tenTecOrion' => 'Ten-Tec Orion (565)',
			'settings.station.models.tenTecOrionII' => 'Ten-Tec Orion II (566)',
			'settings.station.models.sotacat' => 'SOTAcat (Elecraft KX2/KX3)',
			'settings.station.models.yaesuGeneric' => 'Yaesu - Genérico',
			'settings.station.models.icomGeneric' => 'Icom - Genérico',
			'settings.station.models.kenwoodGeneric' => 'Kenwood - Genérico',
			'settings.station.models.ts590sg' => 'Kenwood TS-590SG',
			'settings.station.models.ts480' => 'Kenwood TS-480SAT',
			'settings.station.models.ts480hx' => 'Kenwood TS-480HX',
			'settings.station.models.ts2000' => 'Kenwood TS-2000',
			'settings.station.models.qmx' => 'QRP Labs QMX',
			'settings.station.models.fx4cr' => 'BG2FX FX-4CR',
			'settings.station.models.tx500' => 'Lab599 TX-500',
			'settings.station.models.tx500mp' => 'Lab599 TX-500MP',
			'settings.station.models.rgoOne' => 'RGO ONE',
			'settings.station.models.qcx' => 'QRP Labs QCX',
			'settings.station.models.elecraftGeneric' => 'Elecraft - Genérico',
			'settings.station.models.k3' => 'Elecraft K3',
			'settings.station.models.k3s' => 'Elecraft K3S',
			'settings.station.models.kx2' => 'Elecraft KX2',
			'settings.station.models.kx3' => 'Elecraft KX3',
			'settings.station.models.k4' => 'Elecraft K4',
			'settings.station.models.ic705' => 'Icom IC-705',
			'settings.station.models.ic7300' => 'Icom IC-7300',
			'settings.station.models.ic7300mk2' => 'Icom IC-7300 MK2',
			'settings.station.models.ic706mkiig' => 'Icom IC-706MKIIG',
			'settings.station.models.ic7100' => 'Icom IC-7100',
			'settings.station.models.ic7200' => 'Icom IC-7200',
			'settings.station.models.ic7610' => 'Icom IC-7610',
			'settings.station.models.ic7760' => 'Icom IC-7760',
			'settings.station.models.ic9700' => 'Icom IC-9700',
			'settings.station.models.ic905' => 'Icom IC-905',
			'settings.station.models.ic7850' => 'Icom IC-7850',
			'settings.station.models.ic7851' => 'Icom IC-7851',
			'settings.station.models.x6100' => 'Xiegu X6100',
			'settings.station.models.g90' => 'Xiegu G90',
			'settings.station.models.rigctld' => 'Radio controlada vía rigctld',
			'settings.station.models.rigctldNodeName' => 'Mi Radio (vía rigctld)',
			'settings.station.models.flrig' => 'Radio controlada vía flrig',
			'settings.station.models.flrigNodeName' => 'Mi Radio (vía flrig)',
			'settings.station.models.hrd' => 'Radio controlada vía Ham Radio Deluxe®',
			'settings.station.models.hrdNodeName' => 'Mi Radio (vía HRD)',
			'settings.station.models.n3fjp' => 'Radio controlada vía N3FJP',
			'settings.station.models.n3fjpNodeName' => 'Mi Radio (vía N3FJP)',
			'settings.station.models.commander' => 'Radio controlada vía DXLab Commander',
			'settings.station.models.commanderNodeName' => 'Mi Radio (vía Commander)',
			'settings.station.models.antenna' => 'Antena',
			'settings.station.models.key' => 'Manipulador',
			'settings.station.models.midiController' => 'Controlador MIDI',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'Receptor GPS',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'Radio Simulada',
			'settings.station.models.placeholderRadioNodeName' => 'Radio Simulada',
			'settings.station.models.simulatedRotator' => 'Rotor Simulado',
			'settings.station.models.simulatedSwitch' => 'Swiche de Antenas Simulado',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Swiche Coaxial Sierra Radio CX-1',
			'settings.station.models.gs232a' => 'Interfaz de Rotor Yaesu GS-232A',
			'settings.station.models.pstRotator' => 'PstRotator (Control UDP)',
			'settings.station.models.buddihex' => 'Rotor de Mástil BuddiHex (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Servidor Green Heron Everyware',
			'settings.station.models.everywareRotor' => 'Rotor Green Heron Everyware',
			'settings.station.models.everywareSwitch' => 'Swiche Green Heron Everyware',
			'settings.station.models.everywareDirectional' => 'Swiche direccional Green Heron Everyware',
			'settings.station.models.otrsp' => 'Swiche SO2R (OTRSP)',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer (cualquier receptor)',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'Red/WiFi',
			'settings.station.transports.networkListen' => 'Red/WiFi (Entrante)',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'Red/WiFi Segura',
			'settings.station.transports.usbSerial' => 'Serie USB',
			'settings.station.transports.wifi' => 'Red/WiFi',
			'settings.station.transports.bluetoothSerial' => 'Serie Bluetooth',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'Serie por TCP',
			'settings.station.transports.placeholder' => 'Ficticio',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'A través de su servidor Everyware',
			'settings.station.troubleshootingTitle' => 'Si la radio se conecta pero no muestra ninguna frecuencia',
			'settings.station.ft891Troubleshooting' => 'La radio está recibiendo comandos pero no responde. Casi siempre es por una de estas causas:\n\n- **CAT RTS desactivado en la radio, o Mantener RTS en alto activado.** Con **CAT RTS** activado (menú **05-08** del FT-891), la radio se queda en silencio mientras RTS está en bajo: puede responder una vez al abrirse el puerto, y luego nada. Al elegir el puerto USB de la propia radio se activa **Mantener RTS en alto** en Configuración Avanzada. En un Digirig, un SignaLink o la mayoría de los cables caseros, RTS es el PTT, y mantenerlo en alto pone tu transmisor al aire: en ese caso, desactiva CAT RTS en la radio.\n- **La velocidad debe coincidir** con el CAT RATE de la radio (menú **05-06**). Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.',
			'settings.station.yaesuBinaryTroubleshootingTitle' => 'Si la radio se conecta pero no muestra ninguna frecuencia',
			'settings.station.yaesuBinaryTroubleshooting' => 'Esta radio habla el CAT antiguo de Yaesu, de cinco bytes, y no responde en absoluto cuando algo no está bien. Casi siempre es por una de estas causas:\n\n- **El cable debe convertir niveles.** El conector CAT de la parte trasera no es RS-232 ni USB; necesita un CT-62 o un adaptador equivalente. Un cable común de audio o de datos no sirve para CAT.\n- **La velocidad debe coincidir** con el menú CAT RATE de la radio (**#14** en un FT-817, **#19** en un FT-857 o FT-897). Si no coinciden, la radio no devuelve nada, y nunca un error.\n- **Nunca dejes que nada ponga en alto RTS o DTR en este puerto.** En la mayoría de los cables para estas radios esas líneas son el PTT y la manipulación. La excepción es una interfaz antigua alimentada desde DTR: para esa, activa **Mantener DTR en alto** en Configuración Avanzada.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n\nEste controlador se escribió a partir de la tabla CAT publicada por Yaesu y no se ha probado con una de estas radios. Si funciona a medias, vale la pena informarlo.',
			'settings.station.tenTecTroubleshootingTitle' => 'Si la radio se conecta pero no muestra ninguna frecuencia',
			'settings.station.tenTecEagleTroubleshooting' => '- **El puerto USB-B de la parte trasera es el enlace CAT.** La radio aparece como un puerto serie USB; en Windows necesita el controlador USB to UART de Ten-Tec, que aparece en el Administrador de dispositivos como "USB to UART (COMx)".\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto, y también el actualizador de firmware de Ten-Tec.\n- **Ajustar el ancho del filtro desde la aplicación se lo quita a la perilla BW** hasta que la radio se apague y se vuelva a encender. Así funciona la radio.\n\nEste controlador se escribió a partir de la guía de referencia para programadores de Ten-Tec. Si funciona a medias, vale la pena informarlo, con la versión de firmware que aparece en el menú de la radio.',
			'settings.station.tenTecOrionTroubleshooting' => '- **Usa un cable serie DB-9 directo** al puerto SERIAL DATA, no uno null-modem.\n- **Esta entrada mantiene RTS en alto**, porque el Orion usa RTS y CTS como handshake. En una interfaz que activa el PTT desde RTS, como un Digirig, desactiva Mantener RTS en alto en Configuración Avanzada, o la radio transmitirá en cuanto la aplicación se conecte.\n- **El CW desde la aplicación necesita que el keyer interno de la radio esté activado.** Con él desactivado, la radio ignora lo que envía la aplicación.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n\nEste controlador se escribió a partir de la guía de referencia para programadores de Ten-Tec y no se ha probado con un Orion. Si funciona a medias, vale la pena informarlo, con la versión de firmware que aparece en el menú de la radio.',
			'settings.station.tenTecNoCw' => 'El firmware de esta radio no acepta CW desde la aplicación. Ten-Tec lo agregó en el firmware 1.366 del Orion.',
			'settings.station.tenTecKeyerOff' => 'El keyer interno de la radio está desactivado, así que ignora el CW enviado desde la aplicación. Activa el keyer en el menú de la radio.',
			'settings.station.guohetecTroubleshootingTitle' => 'Si la radio se conecta pero no muestra ninguna frecuencia',
			'settings.station.guohetecTroubleshooting' => 'El Q900 tiene dos protocolos CAT, y esta entrada usa el nativo en lugar de la imitación del FT-817. Elige **Guohetec Q900** aquí, no un FT-817: la imitación admite menos comandos, y la radio no indica cuál de los dos está usando.\n\n- **El cable USB-C es el enlace CAT**, y también conecta la tarjeta de sonido. La velocidad no importa en él; el puerto ignora la que se le configure.\n- **Nunca dejes que nada ponga en alto RTS o DTR en este puerto.** En un cable serie esas líneas son el PTT y la manipulación.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n- **Una radio de segunda generación se comporta de forma distinta** a una de primera. Mantén pulsado Menu y luego entra en About: HW 2.0 es la segunda generación.\n\nEste controlador se escribió a partir del protocolo publicado por el fabricante y no se ha probado con una de estas radios. Si funciona a medias, vale la pena informarlo.',
			'settings.station.thetisTroubleshootingTitle' => 'Si la radio no se conecta, o se conecta pero no sigue los cambios',
			'settings.station.thetisTroubleshooting' => 'Esto se conecta a **Thetis**, el programa que maneja la radio, no a la radio en sí: un ANAN no tiene CAT propio.\n\n- **El servidor CAT de Thetis debe estar en ejecución.** En Thetis, en Setup → Serial/Network/Midi CAT → Network, marca **Server Running**. No es el servidor TCI, que es otra cosa.\n- **El puerto** es 13013 salvo que lo hayas cambiado allí.\n- **Desde otra computadora**, el servidor de Thetis debe escuchar en su dirección de red en lugar de 127.0.0.1, y su firewall debe dejar pasar el puerto.\n- **La potencia nominal** es la que entrega a plena excitación: 100 W en la mayoría de los ANAN, 200 W en el 8000DLE, 10 W en el 10E. La aplicación establece la potencia como una fracción de ella.\n- **Los mensajes de CW salen por el keyer CWX de Thetis.** Si alguno no sale, abre la ventana CWX en Thetis e inténtalo de nuevo.\n\nEsta entrada se escribió a partir de la referencia CAT publicada de Thetis y no se ha probado con una radio. Si funciona a medias, vale la pena informarlo.',
			'settings.station.tciTroubleshootingTitle' => 'Si la radio no se conecta, o se conecta pero no sigue los cambios',
			'settings.station.thetisTciTroubleshooting' => 'Esto se conecta a **Thetis**, el programa que maneja la radio, mediante **TCI**, no a la radio en sí: un ANAN no tiene CAT propio. El **servidor TCI** de Thetis debe estar en ejecución; se configura en el Setup de Thetis, aparte de su servidor CAT por TCP/IP. El visor de espectro necesita Thetis 2.10.3.13 o posterior.',
			'settings.station.expertSdrTciTroubleshooting' => 'Esto se conecta a **ExpertSDR3**, el programa que maneja la radio, mediante **TCI**. El **servidor TCI** de ExpertSDR3 debe estar activado en su configuración.',
			'settings.station.tciTroubleshooting' => '- **El puerto** es 50001, a menos que lo hayas cambiado allí. ExpertSDR2 usaba 40001.\n- **Desde otra computadora**, el servidor debe escuchar en su dirección de red en lugar de 127.0.0.1, y su firewall debe dejar pasar el puerto.\n- **La potencia nominal** es la que sale a plena excitación. La aplicación establece la potencia como una fracción de ella.\n\nEsta entrada se escribió a partir de la especificación TCI y no se ha probado con una radio. Si funciona a medias, vale la pena informarlo.',
			'settings.station.yaesuTroubleshootingTitle' => 'Si la radio se conecta pero no muestra ninguna frecuencia',
			'settings.station.yaesuTroubleshooting' => 'La radio está recibiendo comandos pero no responde. Casi siempre es por una de estas causas:\n\n- **CAT RTS debe estar en OFF en la radio.** Con CAT RTS activado, la radio espera una línea de handshake que la aplicación mantiene en bajo. En un Digirig, un SignaLink o la mayoría de los cables caseros esa misma línea es el PTT, así que ponerla en alto pondría tu transmisor al aire. En el puerto USB de la propia radio, la alternativa es **Mantener RTS en alto**, en Configuración Avanzada. Dónde está ese ajuste depende del modelo (menú **05-08** en un FT-891).\n- **La velocidad debe coincidir** con el menú CAT RATE de la radio. Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n- **Los modos siguen la tabla del FT-891.** La mayor parte de la línea Yaesu coincide con ella, pero una radio que numere sus modos de otra manera mostrará y establecerá el modo equivocado en esos casos. La frecuencia no se ve afectada.',
			'settings.station.ftdx3000Troubleshooting' => '**El menú 037 CAT SELECT debe estar en USB** para usar CAT por el puerto USB de la radio; si está en RS232C, el CAT está en el conector trasero.\n\nEsta entrada se escribió a partir de la documentación CAT publicada y no se ha probado con un FTDX3000. Si funciona a medias, vale la pena informarlo.',
			'settings.station.yaesuRs232Troubleshooting' => 'La radio está recibiendo comandos pero no responde. Casi siempre es por una de estas causas:\n\n- **El conector CAT es RS-232.** Necesita un adaptador de USB a serie y un cable DB-9 directo: un cable null-modem cruza las líneas y la radio nunca recibe nada.\n- **CAT RTS debe estar en OFF en la radio.** Con CAT RTS activado, la radio espera una línea de handshake que la aplicación mantiene en bajo, a menos que **Mantener RTS en alto** esté activado en Configuración Avanzada.\n- **La velocidad debe coincidir** con el menú CAT RATE de la radio. Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n\nEsta entrada se escribió a partir de la documentación CAT publicada y no se ha probado con ninguna de estas radios. Si funciona a medias, vale la pena informarlo.',
			'settings.station.yaesuUsbTroubleshooting' => 'La radio está recibiendo comandos pero no responde. Casi siempre es por una de estas causas:\n\n- **Usa el primero de los dos puertos USB de la radio.** El CAT normalmente está en el primero (el puerto COM **Enhanced** en Windows); el segundo (**Standard**) es para el PTT y la manipulación. El selector apunta al primero siempre que puede distinguirlos.\n- **CAT RTS desactivado en la radio, o Mantener RTS en alto activado.** Con el menú **CAT RTS** de la radio activado, esta se queda en silencio mientras RTS está en bajo: puede que responda una vez al abrirse el puerto, y luego nada. Al elegir el puerto USB de la propia radio se activa **Mantener RTS en alto** en Configuración Avanzada. En un Digirig, un SignaLink o la mayoría de los cables caseros, RTS es el PTT, y mantenerlo en alto pone tu transmisor al aire: en ese caso, desactiva CAT RTS en la radio.\n- **La velocidad debe coincidir** con el menú CAT RATE de la radio. Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.',
			'settings.station.k4SerialNotes' => 'Conecta la toma USB-B (PC) trasera del K4. Tanto USB-PC1 como USB-PC2 sirven para CAT; elige un puerto que no esté en uso y haz coincidir su ajuste Serial USB-PCn: Baud Rate en la radio. Esta aplicación rellena 38400 de antemano; cámbialo si hace falta. Cualquier otra aplicación debe usar el otro puerto o Ethernet.\n\nEsta conexión controla la radio y sus keyers; no envía audio a esta aplicación.',
			'settings.station.k4TcpNotes' => 'Conecta la toma Ethernet del K4 a tu red local. Ingresa su nombre de host o dirección IP y el puerto CAT 9200. Esta aplicación usa el mismo host en el puerto fijo 9201 cuando hay un panadaptador o una cascada visible; cambiar el puerto CAT no cambia el puerto del espectro.\n\nEl espectro muestra el receptor principal. Sus controles de zoom, ajuste de referencia y velocidad solo afectan a lo que muestra esta aplicación. No se admite el streaming de audio.',
			'settings.station.k4PowerTimeout' => 'No se cambió la potencia del K4 porque la radio no confirmó su rango de salida. Inténtalo de nuevo.',
			'settings.station.k4RemoteNotes' => 'Habilita el acceso remoto en tu K4 e ingresa su contraseña de red. Main y Sub comparten una sola conexión cifrada para el control de la radio y el espectro. El puerto por defecto es 9204; ingresa tu puerto redirigido cuando te conectes de forma remota.\n\nNo se admiten la reproducción de audio ni el streaming del micrófono.',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'El receptor Sub del K4 está apagado',
			'settings.station.k4RemotePasswordRequired' => 'Ingresa la contraseña de red del K4 para conectarte de forma segura.',
			'settings.station.k4RemoteHandshakeFailed' => 'El K4 no pudo establecer una conexión segura. Revisa su contraseña de red y la configuración de acceso remoto.',
			'settings.station.k4RemoteUnreachable' => 'No se pudo acceder a la conexión segura del K4. Revisa su dirección, su puerto y la configuración de acceso remoto.',
			'settings.station.k4PowerRange' => 'La potencia del K4 debe ser de 0,1–110 W, o de 0,0001–0,01 W cuando está activa la salida en milivatios del transversor.',
			'settings.station.k3CwVoxOff' => 'El VOX está desactivado para CW, así que la radio solo emite el tono lateral. Toca VOX en la radio para salir al aire.',
			'settings.station.elecraftTroubleshootingTitle' => 'Si la radio se conecta pero no muestra ninguna frecuencia',
			'settings.station.elecraftTroubleshooting' => 'Los equipos Elecraft hablan CAT de Kenwood, y tanto un KX2 como un KX3 se han probado así: VFO en ambos sentidos, cambio de modo y batido cero en CW, todo funcionando.\n\nSi la radio no responde, casi siempre es por una de estas causas:\n\n- **La velocidad debe coincidir** con la establecida en **RS232** en el menú de la radio. 38400 es la que traen de fábrica. Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n\n**Si la frecuencia es correcta pero el modo no**, avísanos. Las entradas del KX2 y del KX3 leen el modo de una posición en la respuesta de estado de la radio que hemos fijado a partir de los equipos que hemos visto, y de un firmware que lo ponga en otro lugar solo nos enteramos por un informe.\n\nDel K3 nadie ha informado ni en un sentido ni en otro, así que, por favor, cuéntanos qué pasa si usas uno. El K4 tiene su propia entrada.',
			'settings.station.lab599TroubleshootingTitle' => 'Si la radio se conecta pero no muestra ninguna frecuencia',
			'settings.station.lab599Troubleshooting' => 'La línea TX-500 habla CAT de Kenwood. La frecuencia y el modo se han probado a través de un LiNK500MP; la potencia y los medidores están escritos a partir de la referencia CAT de Lab599, así que, por favor, infórmanos de lo que ocurra, funcione o no.\n\n- **La velocidad debe coincidir** con el ajuste CAT de la radio, 9600 a menos que lo hayas cambiado. Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Elige el protocolo CAT en la radio.** TS-2000 cubre frecuencia, modo y potencia. LAB599 además permite que la aplicación cambie la radio a DIG, vea cuándo transmite en DIG y lea su voltaje de alimentación.\n- **A través de un LiNK500MP**, mantén pulsado el dial del VFO unos tres segundos para pasar el control CAT a la interfaz.\n- **Establece el modo del LiNK500MP según la conexión**: Modo 3 para Bluetooth, Modo 4 para Bluetooth LE. En cualquier otro modo, una búsqueda de Bluetooth LE no lo encuentra.\n- **Por Bluetooth**, el LiNK500MP se empareja como dos puertos serie y solo uno lleva el CAT. Si la radio se queda en silencio, elige el otro.',
			'settings.station.lab599TroubleshootingIos' => 'La línea TX-500 habla CAT de Kenwood. La frecuencia y el modo se han probado a través de un LiNK500MP; la potencia y los medidores están escritos a partir de la referencia CAT de Lab599, así que, por favor, infórmanos de lo que ocurra, funcione o no.\n\n- **Pon el LiNK500MP en Modo 4**, su modo Bluetooth LE, antes de buscarlo. En cualquier otro modo, un iPhone o iPad no puede encontrarlo.\n- **Pasa el control CAT al LiNK500MP**: mantén pulsado el dial del VFO de la radio unos tres segundos.\n- **Elige el protocolo CAT en la radio.** TS-2000 cubre frecuencia, modo y potencia. LAB599 además permite que la aplicación cambie la radio a DIG, vea cuándo transmite en DIG y lea su voltaje de alimentación.',
			'settings.station.rgoTroubleshootingTitle' => 'Si la radio se conecta pero no muestra ninguna frecuencia',
			'settings.station.rgoTroubleshooting' => 'El RGO ONE habla CAT de Kenwood por su puerto USB, con firmware 1.11 o posterior (el menú 37 muestra el tuyo). La frecuencia, el modo, la transmisión, la potencia, el S-meter y la manipulación de CW se han probado en la radio.\n\n- **Usa el puerto USB.** Aparece como un puerto serie y responde a cualquier velocidad: el menú 22 solo establece la velocidad del puerto CAT TTL trasero.\n- **Deja desactivados Mantener RTS en alto y Mantener DTR en alto** (en Configuración Avanzada). Con los menús 32 y 33 activados, la radio manipula CW desde DTR y transmite con RTS.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.',
			'settings.station.kenwoodTroubleshootingTitle' => 'Si la radio se conecta pero no muestra ninguna frecuencia',
			'settings.station.kenwoodTroubleshooting' => 'Este controlador está probado con los TS-590SG y TS-480 de Kenwood, los QMX y QCX-mini de QRP Labs, y los KX2 y KX3 de Elecraft. El resto de la línea está escrito a partir de referencias CAT publicadas, así que, por favor, infórmanos de lo que ocurra, funcione o no.\n\nSi la radio no responde, casi siempre es por una de estas causas:\n\n- **La velocidad debe coincidir** con el menú CAT de la radio. Si no coinciden, la radio devuelve basura o nada, y nunca un error.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.\n- **Algunos equipos necesitan tener el CAT habilitado** en el menú antes de responder siquiera.\n- **Las radios Kenwood esperan RTS**: su puerto CAT lo usa como handshake, así que Mantener RTS en alto (en Configuración Avanzada) debe estar activado. Una conexión configurada antes de que viniera activado por defecto puede tenerlo desactivado. En un Digirig u otro cable que active el PTT desde RTS, desactívalo, o la radio transmitirá.\n\n**Varios front-ends SDR hablan este mismo protocolo**, así que también vale la pena probar esta entrada con ellos; los equipos Elecraft aparecen por separado, en Elecraft. Si la frecuencia es correcta pero el modo es incorrecto o falta, esa es la única parte que varía a lo largo de la línea: la aplicación lo deduce de la radio y, si no puede, lo pregunta directamente, así que puede que el modo simplemente se retrase.',
			'settings.station.statusConnected' => 'Conectado',
			'settings.station.statusLost' => 'Desconectado',
			'settings.station.notConfigured' => 'Sin configurar',
			'settings.station.currentConfiguration' => 'Configuración Actual',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => 'Poner los mensajes en cola en lugar de interrumpir',
			'settings.station.so2rQueueMessagesDescription' => 'Con dos radios, un mensaje para una espera mientras la otra está enviando, en lugar de detenerla.',
			'settings.station.so2rSwitch' => 'Swiche SO2R',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => 'Integrado en ${radio}',
			'settings.station.so2rSwitchComputer' => 'Esta Computadora',
			'settings.station.so2rSwitchSettings' => 'Configuración del swiche SO2R',
			'settings.station.so2rStereo' => 'Estéreo: Radio A a la izquierda, Radio B a la derecha',
			'settings.station.so2rListenWhileTransmitting' => 'Escuchar la otra radio mientras se transmite',
			'settings.station.noRadioBSelected' => 'Sin Radio B seleccionada',
			'settings.station.radioMode' => 'Modo de la Radio',
			'settings.station.keyerNotSupported' => 'No compatible con la radio actual',
			'settings.station.catControlPreferences' => 'Preferencias de Control CAT',
			'settings.station.chooseTransceiver' => 'Elegir radio',
			'settings.station.configurationSection' => 'Más detalles',
			'settings.station.noTransceiverSelected' => 'Sin radio seleccionada',
			'settings.station.makeMainVfo' => ({required Object name}) => 'Usar ${name} para el VFO Principal',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, zero: 'No hay radios', one: '${count} radio', other: '${count} radios', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} antena', other: '${count} antenas', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} otro dispositivo', other: '${count} otros dispositivos', ), 
			'settings.station.equipmentInventory' => 'Inventario de Equipos',
			'settings.station.equipmentInUse' => 'Controles de Radio',
			'settings.station.noTransceiver' => 'Ninguno',
			'settings.station.peerRadioNotAvailable' => 'No disponible',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => 'En ${device}',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} está en otro dispositivo',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'Esta radio está conectada a ${device}. Su conexión y sus ajustes se configuran en ese dispositivo.',
			'settings.station.antennaInUse' => 'Antena en Uso',
			'settings.station.loggedKey' => 'Manipulador en Uso',
			'settings.station.chooseLocationSource' => 'Elegir de dónde viene la ubicación',
			'settings.station.locationFromThis' => ({required Object name}) => 'Tomar la ubicación de ${name}',
			'settings.station.systemLocation.windows' => 'Servicios de Ubicación de Windows',
			'settings.station.systemLocation.macos' => 'Servicios de Ubicación de macOS',
			'settings.station.systemLocation.linux' => 'Servicios de Ubicación de Linux',
			'settings.station.systemLocation.browser' => 'Ubicación del Navegador',
			'settings.station.systemLocation.device' => 'Ubicación del Dispositivo',
			'settings.station.scopeInUse' => 'Fuente del Espectro',
			'settings.station.scopeRadiosOwn' => 'El visor de espectro de la propia radio',
			'settings.station.split' => 'Split',
			'settings.station.splitSwap' => 'Intercambiar A/B',
			'settings.station.splitCopy' => 'Copiar A en B',
			'settings.station.splitMode' => 'Modo',
			'settings.station.splitNormal' => 'Normal',
			'settings.station.splitNormalDetail' => 'Normal (RX en A, TX y sintonía en B)',
			'settings.station.splitRunning' => 'Running',
			'settings.station.splitRunningDetail' => 'Running (RX y sintonía en A, TX en B)',
			'settings.station.secondReceiver' => 'Segundo Receptor',
			'settings.station.secondReceiverFollows' => 'El Segundo Receptor Sigue',
			'settings.station.secondReceiverFollowsNothing' => 'Nada, se sintoniza por separado',
			'settings.station.secondReceiverFollowsReceive' => 'La frecuencia de recepción',
			'settings.station.secondReceiverFollowsTransmit' => 'La frecuencia de transmisión',
			'settings.station.keyInUse' => 'Manipulación de CW',
			'settings.station.phoneKeying' => 'Manipulación de Fonía',
			'settings.station.phoneKeyingNone' => 'Ninguna',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => 'Memorias en ${radio}',
			'settings.station.phoneKeyingComputer' => 'Audio en esta computadora',
			'settings.station.phoneKeyingComputerWords' => 'Audio y palabras en esta computadora',
			'settings.station.phoneKeyingOff' => 'La manipulación de Fonía está desactivada',
			'settings.station.computerVoiceSettings' => 'Audio de la Computadora',
			'settings.station.cwKeyingOptions' => 'Opciones de Manipulación de CW',
			'settings.station.noneSelected' => 'Ninguno',
			'settings.station.moreSettings' => 'Más Ajustes',
			'settings.station.icomCivTroubleshootingTitle' => 'Si aparecen dos puertos serie para la misma radio',
			'settings.station.icomCivTroubleshooting' => 'Varias radios Icom, entre ellas el IC-705, presentan **dos** puertos serie USB a la vez (Icom los llama Puerto A y Puerto B), ambos configurados en CI-V por defecto. Ni esta aplicación ni tu sistema operativo pueden distinguirlos más allá de eso: el mismo ID de fabricante/producto USB simplemente aparece dos veces, a veces marcado aquí con un sufijo `#2`. **El Puerto A suele ser el correcto**: normalmente es el primero que lista tu sistema operativo o navegador, y donde esta aplicación puede distinguir los dos puertos, lo marca como sugerido. Si los comandos salen y la radio nunca responde, prueba después con el otro puerto.',
			'settings.station.civAddressTroubleshootingTitle' => 'Si la radio nunca responde',
			'settings.station.civAddressTroubleshooting' => '- **La dirección CI-V debe coincidir** con la del menú de la radio. Esta entrada rellena de antemano la dirección con la que el modelo viene de fábrica, pero un equipo que comparte un bus CI-V es justo donde se suele cambiar. Una trama enviada a la dirección equivocada se ignora en silencio, lo que se ve exactamente igual que un cable defectuoso.\n- **La velocidad debe coincidir** con el CI-V BAUD RATE de la radio (por USB, CI-V USB Baud Rate). Pon en la radio el mismo número que se muestra aquí, **no Auto**. En Auto algunas radios, entre ellas el IC-7300, se conectan y luego dejan de responder al cabo de un minuto más o menos.\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **La dirección CI-V debe coincidir** con la del menú de la radio. Esta entrada rellena de antemano la dirección con la que el modelo viene de fábrica, pero un equipo que comparte un bus CI-V es justo donde se suele cambiar. Una trama enviada a la dirección equivocada se ignora en silencio, lo que se ve exactamente igual que un cable defectuoso.\n${speed}\n- **Otra aplicación puede estar ocupando el puerto**: WSJT-X, fldigi y rigctld lo mantienen abierto.',
			'settings.station.icomUsbSpeedFollows' => '- **No hay ninguna velocidad que establecer.** Por USB esta radio habla a la velocidad que use la computadora, y esta entrada siempre usa 115200, la velocidad que necesita el visor de espectro.',
			'settings.station.ic7610UsbSpeed' => '- **Pon CI-V USB Baud Rate en 115200**, la velocidad que esta entrada usa siempre, ya que el visor de espectro la necesita, y **no en Auto**. Una radio puesta en cualquier otra velocidad responde con silencio.',
			'settings.station.civTransceiveTitle' => 'Si la aplicación tarda en seguir a la radio',
			'settings.station.civTransceive' => 'Si la aplicación tarda varios segundos en mostrar un cambio de frecuencia o de modo hecho en la radio, activa el ajuste **CI-V Transceive** de la radio (en la mayoría de los modelos actuales, en SET > Connectors > CI-V). Con él activado, la radio notifica cada cambio en el momento en que ocurre. Con él desactivado, la aplicación solo ve un cambio la próxima vez que pregunta, cada pocos segundos.',
			'settings.station.ic7300Mk2Note' => '\n- El **IC-7300 MK2** viene de fábrica con la dirección `B6`, no con la `94` que se rellena aquí: elige en su lugar la entrada IC-7300 MK2.',
			'settings.station.ic705PortNote' => '\n- El **IC-705** presenta dos puertos serie USB, ambos con el nombre de la radio. CI-V está en el **primero** de ellos, al que el selector apunta siempre que puede distinguirlos.',
			'settings.station.ic7760PortNote' => '\n- El **IC-7760** habla CI-V por el **Puerto A** de los dos puertos serie USB que presenta.',
			'settings.station.x6100PortNote' => '\n- El **X6100** habla CI-V por su puerto **DEV**: el segundo de los dos puertos serie que presenta, y al que apunta el selector.',
			'settings.station.rigctldTroubleshootingTitle' => 'Si la aplicación no puede conectarse',
			'settings.station.rigctldTroubleshooting' => 'Esto se conecta a un **daemon rigctld que ejecutas tú mismo**, no directamente a la radio: el backend de Hamlib habla con la radio y es compatible con cientos de modelos.\n\n- **El daemon ya debe estar en ejecución**, por ej., `rigctld -m 1035 -r /dev/ttyUSB0`. Busca el número de modelo de tu radio con `rigctl -l`.\n- **Desde otra máquina**, inícialo con `-T 0.0.0.0`: por defecto, rigctld solo acepta conexiones desde la máquina en la que se ejecuta.\n- **El puerto** es 4532, a menos que hayas iniciado el daemon con `-t`.\n- Una vez conectado, si falta la frecuencia suele ser porque el propio daemon no logra comunicarse con la radio. Pruébalo con `rigctl -m 2 f` en la máquina del daemon.',
			'settings.station.flrigTroubleshootingTitle' => 'Si la aplicación no puede conectarse',
			'settings.station.flrigTroubleshooting' => 'Esto se conecta a un **programa flrig que ejecutas tú mismo**, no directamente a la radio: flrig habla con la radio y es compatible con la mayoría de las marcas y modelos.\n\n- **flrig ya debe estar en ejecución**, con su radio configurada y conectada.\n- **El puerto** es 12345, a menos que lo hayas cambiado en la configuración de flrig (Config → Setup → Server).\n- **Desde otra máquina**, asegúrate de que se pueda acceder al servidor de flrig. Escucha en todas las interfaces, pero puede que tu firewall no esté de acuerdo.\n- Una vez conectado, si falta la frecuencia suele ser porque el propio flrig no logra comunicarse con la radio. Comprueba que la pantalla de flrig siga al dial.',
			'settings.station.hrdTroubleshootingTitle' => 'Si la aplicación no puede conectarse',
			'settings.station.hrdTroubleshooting' => 'Esto se conecta al **Rig Control de Ham Radio Deluxe, en ejecución en tu computadora**, no directamente a la radio: HRD habla con la radio.\n\n- **Rig Control ya debe estar en ejecución** y conectado a la radio.\n- **Su servidor IP debe estar habilitado.** Rig Control solo se comunica con otros programas a través de él.\n- **El puerto** es 7809, a menos que lo hayas cambiado en la configuración del servidor IP.\n- **Desde otra máquina**, asegúrate de que tu firewall deje pasar la conexión.\n\nEsta entrada se escribió a partir de descripciones publicadas del protocolo de HRD y no se ha probado con HRD. Si funciona a medias, vale la pena informarlo.',
			'settings.station.n3fjpTroubleshootingTitle' => 'Si la aplicación no puede conectarse',
			'settings.station.n3fjpTroubleshooting' => 'Esto se conecta a **un programa de registro de N3FJP en ejecución en tu computadora**, no directamente a la radio: N3FJP habla con la radio.\n\n- **La API del programa debe estar activada**: en Settings → Application Program Interface, marca **TCP API Enabled**.\n- **El puerto** es 1100, a menos que lo hayas cambiado allí.\n- **N3FJP debe tener configurada una interfaz de radio** para seguir o sintonizar la radio. Sin ella, solo indica lo que se escribe en su ventana de entrada.\n- N3FJP solo indica banda, modo y frecuencia: ni potencia ni estado de transmisión.\n\nEsta entrada se escribió a partir de la API publicada de N3FJP y no se ha probado con N3FJP. Si funciona a medias, vale la pena informarlo.',
			'settings.station.commanderTroubleshootingTitle' => 'Si la aplicación no puede conectarse',
			'settings.station.commanderTroubleshooting' => 'Esto se conecta a **DXLab Commander, en ejecución en tu computadora**, no directamente a la radio: Commander habla con la radio.\n\n- **Commander ya debe estar en ejecución** y conectado a la radio.\n- **Su servicio de red debe estar activado**: el botón **Net Serv** del panel Radio, en la ventana Configuration de Commander.\n- **El puerto** es 52002, el tercer puerto del bloque que empieza en el **Base Port** de Net Serv (52000, a menos que lo hayas cambiado).\n- **Desde otra máquina**, asegúrate de que tu firewall deje pasar la conexión.\n\nEsta entrada se escribió a partir de los mensajes TCP publicados de Commander y no se ha probado con Commander. Si funciona a medias, vale la pena informarlo.',
			'settings.station.ic705TroubleshootingTitle' => 'Si la radio nunca responde',
			'settings.station.ic705Troubleshooting' => 'La radio tiene una **única** sesión de control remoto. Cuando se ignora el inicio de sesión, casi siempre es porque otra cosa la está usando.\n\n- **Cierra cualquier otro cliente.** Si wfview o RS-BA1 está conectado a la misma radio, ocupa esa única sesión, y mientras tanto el inicio de sesión de aquí simplemente se ignora.\n- **Revisa la configuración de red de la radio.** La WLAN debe estar activada, la radio debe estar en la misma red y su función de control remoto (Network) debe estar habilitada.\n- **Los puertos deben coincidir** con el Control Port y el Serial Port (UDP) de la radio, o con los puertos redirigidos hacia ellos. Un puerto equivocado solo recibe silencio, igual que una radio apagada.\n- **Desactiva y vuelve a activar la WLAN de la radio** si sigue bloqueada. Eso libera de forma fiable una sesión que quedó bloqueada en la radio.\n\nUna **contraseña incorrecta se rechaza de forma explícita**, no con silencio. Si llegaste aquí en lugar de ver un mensaje de "rechazado", el problema no es la contraseña.',
			'settings.station.icomLanTroubleshooting' => 'La radio tiene una **única** sesión de control remoto. Cuando se ignora el inicio de sesión, casi siempre es porque otra cosa la está usando.\n\n- **Cierra cualquier otro cliente.** Si wfview, RS-BA1 o el Remote Utility de Icom está conectado a la misma radio, ocupa esa única sesión, y mientras tanto el inicio de sesión de aquí simplemente se ignora.\n- **Revisa la configuración de red de la radio.** Su puerto LAN debe estar conectado a la misma red que este dispositivo, su **Network Control** debe estar activado, y el nombre de usuario y la contraseña deben estar configurados como usuario de red en la radio.\n- **Los puertos deben coincidir** con el Control Port y el Serial Port (UDP) de la radio, o con los puertos redirigidos hacia ellos. Un puerto equivocado solo recibe silencio, igual que una radio apagada.\n- **Si se conecta pero nunca responde**, la dirección CI-V de aquí debe coincidir con el menú CI-V ADDRESS de la radio. Esta entrada trae ya puesta la dirección con la que el modelo sale de fábrica.\n- **Apaga y enciende la radio** si sigue bloqueada.',
			'settings.station.statusStale' => 'Sin respuesta',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => 'Sin conectar',
			'settings.station.statusConnecting' => 'Conectando…',
			'settings.station.statusDisconnecting' => 'Desconectando…',
			'settings.station.statusError' => 'Error de conexión',
			'settings.station.currentRadioSettings' => 'Configuración actual de la radio',
			'settings.station.antennaBands' => 'Bandas',
			'settings.station.antennaType' => 'Tipo de antena',
			'settings.station.antennaTypeRequired' => 'Elige un tipo de antena',
			'settings.station.antennaTypes.dipole' => 'Dipolo',
			'settings.station.antennaTypes.vertical' => 'Vertical',
			'settings.station.antennaTypes.yagiBeam' => 'Yagi / Directiva',
			'settings.station.antennaTypes.loop' => 'Loop',
			'settings.station.antennaTypes.longWire' => 'Hilo Largo / EFHW',
			'settings.station.antennaTypes.otherType' => 'Otra',
			'settings.station.keyType' => 'Tipo de manipulador',
			'settings.station.keyTypeRequired' => 'Elige un tipo de manipulador',
			'settings.station.keyTypes.straight' => 'Manipulador Vertical',
			'settings.station.keyTypes.sideswiper' => 'Sideswiper',
			'settings.station.keyTypes.bug' => 'Bug (semiautomático mecánico)',
			'settings.station.keyTypes.fullyAutomatic' => 'Keyer totalmente automático',
			'settings.station.keyTypes.singlePaddle' => 'Paleta Simple',
			'settings.station.keyTypes.dualPaddle' => 'Paleta Doble',
			'settings.station.keyTypes.computerDriven' => 'Controlado por Computadora',
			'settings.station.keyTypes.otherType' => 'Otro',
			'settings.station.softwareIntermediaries' => 'Intermediarios de Software',
			'settings.station.otherBrands' => 'Otras Marcas',
			'settings.station.otherEquipment' => 'Otros Equipos (Antenas, Manipuladores, etc.)',
			'settings.station.developmentTools' => 'Herramientas de Desarrollo',
			'settings.station.newAntenna' => 'Nueva Antena',
			'settings.station.newKey' => 'Nuevo Manipulador',
			'settings.station.newKeyer' => 'WinKeyer (K1EL o compatible)',
			'settings.station.newMidiController' => 'Controlador MIDI',
			'settings.station.newGpsReceiver' => 'Receptor GPS (USB, Serie o Red)',
			'settings.station.newGpsd' => 'gpsd (Daemon de GPS)',
			'settings.station.midi.name' => 'Nombre',
			'settings.station.midi.device' => 'Dispositivo',
			'settings.station.midi.deviceNone' => 'Elige un dispositivo',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name} (sin conectar)',
			'settings.station.midi.statusConnected' => 'Conectado',
			'settings.station.midi.statusWaiting' => 'No conectado: conéctalo o enciéndelo',
			'settings.station.midi.statusNoDevice' => 'Elige qué dispositivo es este controlador',
			'settings.station.midi.statusUnavailable' => 'MIDI no está disponible en este dispositivo',
			'settings.station.midi.statusFailed' => ({required Object message}) => 'No se pudo abrir: ${message}',
			'settings.station.midi.lastMessage' => 'Último mensaje',
			'settings.station.midi.lastNone' => 'Mueve un control para ver qué envía',
			'settings.station.midi.notMapped' => 'sin asignar',
			'settings.station.midi.shortcut' => ({required Object command}) => 'atajo ${command}',
			'settings.station.midi.sectionRadioA' => 'Radio A',
			'settings.station.midi.sectionRadioB' => 'Radio B',
			'settings.station.midi.radioBNeedsSo2r' => 'Los controles de la Radio B solo actúan mientras SO2R está activado.',
			'settings.station.midi.sectionKeying' => 'Mensajes',
			'settings.station.midi.learn' => 'Aprender',
			'settings.station.midi.learning' => 'Mueve un control…',
			'settings.station.midi.clear' => 'Borrar',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'Necesita un botón o un pad: prueba con otro',
			'settings.station.midi.needsEncoder' => 'Necesita una perilla que envíe CC: prueba con otra',
			'settings.station.midi.needsFader' => 'Necesita una perilla o un deslizador: prueba con otro',
			'settings.station.midi.coding' => 'Codificación',
			'settings.station.midi.codings.relative' => 'Relativa (auto)',
			'settings.station.midi.codings.twos' => 'Relativa (complemento a dos)',
			'settings.station.midi.codings.offset64' => 'Relativa (desplazamiento 64)',
			'settings.station.midi.codings.sign' => 'Relativa (bit de signo)',
			'settings.station.midi.codings.absolute' => 'Perilla absoluta',
			'settings.station.midi.step' => 'Paso',
			'settings.station.midi.stepCw' => 'Paso en CW',
			'settings.station.midi.pttHold' => 'Mantener',
			'settings.station.midi.pttToggle' => 'Alternar',
			'settings.station.midi.pttMode' => 'Modo del PTT',
			'settings.station.midi.settingsFor' => ({required Object target}) => 'Configuración de ${target}',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · canal ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => 'Nota ${number} · canal ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => 'Pitch bend · canal ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO Grueso',
			'settings.station.midi.targets.vfoFine' => 'VFO Fino',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => 'Potencia',
			'settings.station.midi.targets.wpm' => 'Velocidad del Keyer',
			'settings.station.midi.targets.bandUp' => 'Subir Banda',
			'settings.station.midi.targets.bandDown' => 'Bajar Banda',
			'settings.station.midi.targets.modeNext' => 'Modo Siguiente',
			'settings.station.midi.targets.passbandLow' => 'Borde Inferior de la Banda de Paso',
			'settings.station.midi.targets.passbandHigh' => 'Borde Superior de la Banda de Paso',
			'settings.station.midi.targets.afGain' => 'Ganancia de AF',
			'settings.station.midi.targets.rfGain' => 'Ganancia de RF',
			'settings.station.midi.targets.mute' => 'Silenciar',
			'settings.station.midi.targets.message' => ({required Object n}) => 'Mensaje ${n}',
			'settings.station.midi.targets.stop' => 'Detener la Transmisión',
			'settings.station.midi.ignored.noRadio' => 'sin radio',
			'settings.station.midi.ignored.so2rOff' => 'SO2R está desactivado',
			'settings.station.midi.ignored.dataMode' => 'no se sintoniza en un modo Digital',
			'settings.station.midi.ignored.noPtt' => 'esta radio no tiene un PTT que la aplicación pueda activar',
			'settings.station.midi.ignored.notPhone' => 'el PTT solo se activa en modos de Fonía',
			'settings.station.midi.ignored.keyedElsewhere' => 'ya activado desde otro lugar: no se toca',
			'settings.station.midi.ignored.unsupported' => 'la radio no lo indica',
			'settings.station.midi.ignored.noMovement' => 'sin movimiento',
			'settings.station.midi.ignored.muteNeedsAf' => 'esta radio silencia con su ganancia de AF: mueve antes una vez el control Ganancia de AF',
			'settings.station.keyViaRadio' => ({required Object radio}) => 'Keyer CAT en ${radio}',
			'settings.station.keyOnDevice' => ({required Object device}) => 'Manipulador en ${device}',
			'settings.station.trackStationInfo' => 'Registrar Información de la Estación en cada QSO',
			'settings.station.includeStationInfoInAdif' => 'Incluir en las exportaciones ADIF',
			'settings.station.whatToTrack' => '¿Qué registrar?',
			'settings.station.trackFieldRig' => 'Radio',
			'settings.station.trackFieldPower' => 'Potencia',
			'settings.station.watts' => 'Vatios',
			'settings.station.trackFieldAntenna' => 'Antena',
			'settings.station.trackFieldKey' => 'Manipulador',
			'settings.station.placeholderConnectDelay' => 'Retardo de conexión (ms)',
			'settings.station.placeholderConnectDelayDescription' => 'Cuánto tarda el handshake simulado. Vacío o 0 conecta al instante.',
			'settings.station.placeholderDropAfter' => 'Desconectar tras (segundos)',
			'settings.station.placeholderDropAfterDescription' => 'Cerrar la conexión por su cuenta, para probar la reconexión. Vacío o 0 nunca desconecta.',
			'settings.station.placeholderFailConnect' => 'Fallar siempre al conectar',
			'settings.station.placeholderConnectFailure' => 'A este equipo se le indicó que rechazara la conexión',
			'settings.station.placeholderFreq' => 'Frecuencia (kHz)',
			'settings.station.placeholderFreqDescription' => 'Dónde empieza esta radio. Después indica la frecuencia a la que la aplicación la sintonice.',
			'settings.station.placeholderMode' => 'Modo',
			'settings.station.placeholderModeDescription' => 'El modo en el que empieza esta radio, por ej., USB, CW, FT8.',
			'settings.station.placeholderPower' => 'Potencia (vatios)',
			'settings.station.placeholderPurpose' => 'Usa esta radio para dejar registrado en el log qué equipo estás usando',
			'settings.station.placeholderReplyDelay' => 'Retardo de respuesta (ms)',
			'settings.station.placeholderReplyDelayDescription' => 'Cuánto tarda esta radio en indicar un cambio. Vacío o 0 responde de inmediato.',
			'settings.station.cwKeyerField' => 'Keyer de CW por CAT',
			'settings.station.cwKeyerFieldDescription' => 'Si esta radio manipula CW a partir de texto por CAT. Desactivado para un equipo que la aplicación no conoce.',
			'settings.station.voiceMemories' => 'Memorias de voz',
			'settings.station.voiceMemoriesDescription' => 'Cuántas memorias de voz reproduce la radio por CAT. 0 si no tiene ninguna.',
			'settings.station.voiceMemoriesInvalid' => 'Un número entero, 0 o más',
			'settings.station.provides' => 'Proporciona',
			'settings.station.providesScope' => 'Visor de Espectro',
			'settings.station.providesKeyer' => 'Keyer de CW',
			'settings.station.providesVoice' => 'Keyer de Voz',
			'settings.station.providesSwitch' => 'Swiche de Antenas',
			'settings.station.providesRotator' => 'Rotor',
			'settings.station.providesAudioMixer' => 'Mezclador de Audio',
			'settings.station.providesSo2rController' => 'Controlador SO2R',
			'settings.station.providesAntenna' => 'Antena',
			'settings.station.providesKey' => 'Manipulador',
			'settings.station.yaesuMeterCapture' => 'Capturar lecturas de medidores',
			'settings.station.yaesuBinaryMeterCaptureDescription' => 'Lee el medidor de potencia de salida y el indicador de SWR alto de la radio mientras transmite y escribe los valores en bruto en el log. Sirve para construir la escala que Yaesu no publica: los valores no se muestran como medidores.',
			'settings.station.kenwoodMeterCaptureDescription' => 'Lee el S-meter de la radio mientras recibe y sus medidores de potencia, SWR, COMP y ALC mientras transmite, y escribe los valores en bruto en el log. Sirve para construir las escalas que Kenwood no publica.',
			'settings.station.yaesuMeterCaptureDescription' => 'Lee los medidores PO, SWR y ALC de la radio mientras transmite y escribe los valores en bruto en el log. Sirve para construir la escala que Yaesu no publica: los valores no se muestran como medidores.',
			'settings.station.telemetryInterval' => 'Intervalo de lectura de medidores (ms)',
			'settings.station.telemetryIntervalDescription' => 'Cada cuánto leer los medidores de la radio mientras transmite. Déjalo vacío para leer lo más rápido que admita esta conexión, hasta 200 ms.',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => 'Un número entero de milisegundos, de ${min} a ${max}',
			'settings.station.pollInterval' => 'Intervalo de consulta en reposo (ms)',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => 'Cada cuánto pedir a la radio su frecuencia y modo mientras ninguno de los dos cambia. Déjalo vacío para usar ${fallback} ms.',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => 'Un número entero de milisegundos, de ${min} a ${max}',
			'settings.station.ratedPower' => 'Potencia nominal (W)',
			'settings.station.ratedPowerDescription' => 'Lo que entrega esta radio a plena excitación. Su programa SDR ajusta la potencia como una fracción de ese valor. Déjalo vacío para usar 100 W.',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => 'Un número entero de vatios, de 1 a ${max}',
			'settings.station.advancedSettings' => 'Configuración Avanzada',
			'settings.station.placeholderSwr' => 'Lectura de SWR',
			'settings.station.placeholderSwrDescription' => 'Lo que indica esta radio en su medidor de SWR mientras transmite. Por encima de 1,8 el panel avisa.',
			'settings.station.placeholderSwrInvalid' => 'Un número, 1 o más',
			'settings.station.keyerNone' => 'Ninguno',
			'settings.station.cwDialect' => 'Dialecto de manipulación de CW',
			'settings.station.cwDialectDescription' => 'Qué forma del comando KY acepta esta radio. Ninguno significa que no hay manipulación de CW por CAT.',
			'settings.station.cwDialectKenwood' => 'Kenwood (KY, rellenado hasta 24)',
			'settings.station.cwDialectElecraft' => 'Elecraft (KY texto)',
			'settings.station.voiceDialect' => 'Dialecto del keyer de voz',
			'settings.station.voiceDialectDescription' => 'Cómo reproduce esta radio sus memorias de voz por CAT. Ninguno significa que no hay memorias de voz por CAT. Con un dialecto y sin cantidad, se aplica la cantidad por defecto del dialecto.',
			'settings.station.voiceDialectPb' => 'Kenwood (PB, estilo TS-590)',
			'settings.station.voiceDialectK4' => 'Elecraft K4 (PB y DA)',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3 (pulsaciones de teclas)',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S con KDVR3 (pulsaciones de teclas)',
			'settings.station.placeholderDiagnostic' => 'Simulada',
			'settings.station.placeholderWholeNumberInvalid' => 'Debe ser un número entero, 0 o más',
			'settings.station.placeholderFreqInvalid' => 'Debe ser una frecuencia en kHz, mayor que cero',
			'settings.station.placeholderModeInvalid' => 'Debe ser un nombre de modo, por ej., USB, CW, FT8',
			'settings.station.simulatedSwitchAntennas' => 'Antenas',
			'settings.station.simulatedSwitchRadios' => 'Puertos de radio',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => 'Un número entero, de ${min} a ${max}',
			'settings.station.switchLayout' => 'Disposición',
			'settings.station.switchLayoutDescription' => 'En qué lado del swiche están conectadas tus radios.',
			'settings.station.switchLayoutRequired' => 'Elige cómo está cableado el swiche',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => 'El swiche rechazó "${command}" (error ${code})',
			'settings.station.switchBusyTransmitting' => 'Ese puerto está transmitiendo: no se cambió la antena',
			'settings.station.switchNoAntenna' => 'Ninguna',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => '${antennas} antenas, ${radios} radios',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => '${antennas} antenas, 1 radio',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 antena, ${radios} radios',
			'settings.station.switchCommonPort' => 'Común',
			'settings.station.dcnAddress' => 'Dirección del dispositivo',
			'settings.station.dcnAddressDescription' => 'La dirección establecida en los interruptores DIP del módulo. Un módulo de relés coaxiales sale de fábrica con la 2.',
			'settings.station.dcnAddressRequired' => 'Debe ser una dirección de dispositivo del 1 al 99',
			'settings.station.switchPortLabel' => ({required Object port}) => 'Puerto ${port}',
			'settings.station.switchPortAutoHint' => 'sigue los datos de banda',
			'settings.station.switchPortTransmittingHint' => 'transmitiendo: no se puede cambiar ahora',
			'settings.station.switchCurrentStateHeader' => 'Estado Actual',
			'settings.station.switchCurrentStateDescription' => 'En qué antena está ahora mismo cada puerto de radio. Los cambios se aplican de inmediato.',
			'settings.station.switchWiringHeader' => 'Cableado',
			'settings.station.switchWiringDescription' => 'Ponle a cada puerto de antena el nombre con el que lo conoces y elige cuál de tus antenas está conectada a él.',
			'settings.station.switchPortNamePlaceholder' => 'El nombre que le das',
			'settings.station.switchPortAntenna' => 'Antena',
			'settings.station.switchPortInhibitedHint' => 'transmisión inhibida',
			'settings.station.rotatorAxes' => 'Ejes',
			'settings.station.rotatorAxesDescription' => 'Si el rotor gira solo en azimut, o también en elevación (un G-5500 o similar).',
			'settings.station.rotatorAxesAzimuth' => 'Solo azimut',
			'settings.station.rotatorAxesAzimuthElevation' => 'Azimut y elevación',
			'settings.station.rotatorAzimuthOffset' => 'Desplazamiento de azimut',
			'settings.station.rotatorAzimuthOffsetDescription' => 'Grados que se suman a lo que lee el controlador, cuando su cero no es el norte verdadero. Los giros se corrigen en consecuencia.',
			'settings.station.rotatorElevationOffset' => 'Desplazamiento de elevación',
			'settings.station.rotatorAzimuthMin' => 'Azimut mínimo',
			'settings.station.rotatorAzimuthMax' => 'Azimut máximo',
			'settings.station.rotatorAzimuthMaxDescription' => 'En los grados propios del controlador. Más de 360 para un rotor con solapamiento, que entonces toma el giro más corto.',
			'settings.station.rotatorElevationMin' => 'Elevación mínima',
			'settings.station.rotatorElevationMax' => 'Elevación máxima',
			'settings.station.rotatorElevationMaxDescription' => 'En los grados propios del controlador. Más de 90 para un rotor que se da la vuelta.',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => 'Grados enteros, de ${min} a ${max}',
			'settings.station.rotatorLimitsInvalid' => 'El límite inferior tiene que ser menor que el superior',
			'settings.station.rotatorPollInterval' => 'Intervalo de consulta (ms)',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'Cada cuánto preguntar al rotor hacia dónde apunta. Déjalo vacío para usar ${fallback} ms.',
			'settings.station.rotatorAxesRequired' => 'Elige en qué ejes gira el rotor',
			'settings.station.rotatorRefused' => 'El controlador rechazó un comando. Comprueba que esté en modo GS-232.',
			'settings.station.buddihexStuck' => 'El mástil dejó de girar antes de llegar a la última posición que se le indicó. Revisa si hay algo en su camino y luego gíralo más de 5° desde donde está para borrar este aviso.',
			'settings.station.buddihexCompassMissing' => 'El controlador del rotor no encuentra su brújula. Revisa el cableado de la brújula a la placa del controlador.',
			'settings.station.buddihexCompassNotReady' => 'La brújula del rotor aún no está lista. Apaga y enciende el controlador si esto no se resuelve.',
			'settings.station.buddihexCompassCalibration' => 'La brújula del rotor no superó la comprobación de calibración al iniciar el controlador. Apaga y enciende el controlador para comprobarla de nuevo.',
			'settings.station.buddihexFault' => 'El controlador del rotor indica un fallo en su brújula.',
			'settings.station.buddihexTroubleshooting' => 'El controlador del rotor BuddiHex responde por WiFi, en el puerto UDP 4210:\n\n- **En su propia red WiFi**, la que crea hasta que se configura (llamada ESP- y seis letras y dígitos), su dirección es 192.168.4.1. Únete primero a esa red en este dispositivo.\n- **En tu WiFi**, una vez que la hayas ingresado en la página web del controlador, usa la dirección que le dio tu router: en su lista de dispositivos, el controlador aparece como ESP- y las mismas seis letras y dígitos.\n- **Calibra su rumbo después de cada encendido**: apunta la antena al norte verdadero y luego pulsa Calibrate North en la página web del controlador. Olvida la calibración cuando se apaga, y hasta entonces indica el rumbo magnético de la brújula.\n- **En un Mac, iPhone o iPad**, Ham2K Power Logger necesita acceso a la red local (Configuración → Privacidad y seguridad → Red local).',
			'settings.station.rotctldRefused' => ({required Object code}) => 'rotctld rechazó el comando (error de Hamlib ${code}).',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'rotctld no pudo leer hacia dónde apunta el rotor (error de Hamlib ${code}).',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'rotctld rechazó ese rumbo por estar fuera de los límites del rotor (error de Hamlib ${code}). Revisa los límites con los que se inició rotctld.',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'rotctld no recibió respuesta del rotor (error de Hamlib ${code}). Revisa la conexión del rotor con la computadora que ejecuta rotctld.',
			'settings.station.rotctldUnreadable' => 'Algo responde en este puerto, pero no como lo hace rotctld. Revisa el host y el puerto.',
			'settings.station.rotctldTroubleshooting' => 'Esto se conecta a un **daemon rotctld que ejecutas tú mismo**, no directamente al rotor: el backend de Hamlib habla con el controlador y es compatible con la mayoría de ellos.\n\n- **El daemon ya debe estar en ejecución**, por ej., `rotctld -m 601 -r /dev/ttyUSB0` para un GS-232A. Busca el número de modelo de tu controlador con `rotctl -l`.\n- **Desde otra máquina**, permite el puerto 4533 en el firewall de esa máquina. rotctld escucha en todas las direcciones, a menos que se inicie con `-T`.\n- **El puerto** es 4533, a menos que hayas iniciado el daemon con `-t`.\n- **PstRotator** también responde, con **Gpredict** seleccionado como su tracker y Tracking activado.\n- Los giros solo llegan hasta los límites que impone rotctld, que él mismo indica: establécelos con `-C min_az=…,max_az=…` al iniciarlo. Los desplazamientos de aquí son para un controlador cuyo cero no es el norte verdadero.',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} dispositivo', other: '${count} dispositivos', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => 'Buscando satélites',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => 'Buscando · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} satélite', other: '${count} satélites', ), 
			'settings.station.everywareUser' => 'Usuario',
			'settings.station.everywareUserDescription' => 'Solo cuando el servidor pide iniciar sesión. Si no, déjalo vacío.',
			'settings.station.everywarePassword' => 'Contraseña',
			'settings.station.everywareNeedsLogin' => 'Este servidor pide usuario y contraseña.',
			'settings.station.everywareLoginRefused' => 'El servidor rechazó este usuario y contraseña.',
			'settings.station.everywareServerOffline' => 'Conecta primero su servidor Everyware.',
			'settings.station.everywareRotorUnreachable' => 'El servidor no puede comunicarse con el controlador de este rotor.',
			'settings.station.everywareDeviceGone' => 'El servidor ya no tiene este dispositivo.',
			'settings.station.everywareNoDirectionOpen' => 'Otro swiche bloquea todas las direcciones.',
			'settings.station.everywarePositionLocked' => ({required Object position}) => 'Otro swiche bloquea ${position}.',
			'settings.station.everywareDevicesHeader' => 'Dispositivos',
			'settings.station.everywareDevicesDescription' => 'Cada uno que actives pasa a ser un equipo propio, en esta lista y en todos los paneles. Al desactivarlo, se elimina.',
			'settings.station.everywareDevicesDisconnected' => 'Conéctate para ver los rotores y swiches de este servidor.',
			'settings.station.everywareDevicesLastSeen' => 'No conectado: estos son los que tenía el servidor la última vez que se conectó.',
			'settings.station.everywareKindRotor' => 'Rotor',
			'settings.station.everywareKindSwitch' => 'Swiche',
			'settings.station.everywareKindMap' => 'Swiche direccional',
			'settings.station.everywareKindBand' => 'Swiche de bandas',
			'settings.station.everywareKindBank' => 'Banco de interruptores de encendido/apagado, aún no compatible',
			'settings.station.everywareKindStack' => 'Stack, aún no compatible',
			'settings.station.everywareFollowHeader' => 'Conmutación Automática',
			'settings.station.everywareFollowRadio' => 'Sigue a',
			'settings.station.everywareFollowRadioA' => 'Radio A',
			'settings.station.everywareFollowRadioB' => 'Radio B (SO2R)',
			'settings.station.everywareFollowBand' => 'Seguir la banda de la radio',
			'settings.station.everywareFollowBandDescription' => 'Elige la posición que cubre la frecuencia de la radio principal cada vez que cambia. Los demás que comparten la estación también ven el cambio.',
			'settings.station.everywareFollowBearing' => 'Apuntar hacia la estación que se está trabajando',
			'settings.station.everywareFollowBearingDescription' => 'Elige la dirección más cercana a la estación del campo de indicativo cada vez que cambia. Los demás que comparten la estación también ven el cambio.',
			'settings.station.everywareTroubleshooting' => 'Esto se conecta a un **servidor GH Everyware**, el programa que comparte por la red los rotores y swiches Green Heron de una estación.\n\n- **El puerto** es el 17220, salvo que el servidor se haya configurado en otro. Desde fuera de la red de la estación, el router debe redirigir ese puerto a la computadora del servidor.\n- **Usuario y contraseña** solo cuando el servidor tiene activada la autenticación de usuarios. Si no, deja ambos vacíos.\n- **El servidor admite un número limitado de clientes**, cuatro salvo que se configure otra cosa. Cuando esté lleno, cierra otro cliente y vuelve a conectarte.\n- Una vez conectado, marca los rotores y swiches que quieras en **Dispositivos**. Cada uno pasa a ser un equipo propio, en esta lista y en todos los paneles.\n- **Otros operadores pueden compartir la estación.** Girar un rotor o conmutar una antena aquí lo mueve para todos.',
			'settings.station.pstRotatorTroubleshooting' => 'PstRotator solo responde una vez que está configurado para ello; si no, no dice absolutamente nada:\n\n- **Activa UDP Control** en el menú Setup de PstRotator.\n- **Usa el mismo puerto**: Communication → UDP Control Port, 12000 salvo que se haya cambiado. PstRotator responde en el puerto siguiente (12001), que tiene que estar libre en este dispositivo.\n- **Conecta PstRotator a su controlador.** Hasta que lo esté, no responde nada por UDP.\n- **Permítelo en el firewall** del PC que ejecuta PstRotator, y en este dispositivo, que escucha las respuestas.\n- **En un Mac, iPhone o iPad**, Ham2K Power Logger necesita acceso a la red local (Configuración → Privacidad y seguridad → Red local).',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => 'Estado Actual: ${position}',
			'settings.station.rotatorDisconnected' => 'desconectado',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '${degrees}° de azimut',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '${degrees}° az',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '${degrees}° de elevación',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '${degrees}° el',
			'settings.station.rotatorNoReading' => 'Esperando a que el controlador indique su posición…',
			'settings.station.rotatorNotResponding' => 'no responde',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => 'Girando hacia ${heading}, hasta donde lo permiten los límites de este rotor',
			'settings.station.rotatorTargetAzimuth' => 'Girar a azimut',
			'settings.station.rotatorTargetAzimuthShort' => 'Girar a az',
			'settings.station.rotatorTargetElevation' => 'Girar a elevación',
			'settings.station.rotatorTargetElevationShort' => 'Girar a el',
			'settings.station.rotatorAzimuthInvalid' => 'Debe ser de 0 a 360',
			'settings.station.rotatorElevationInvalid' => 'Debe ser de 0 a 180',
			'settings.station.rotatorTurn' => 'Girar',
			'settings.station.rotatorStop' => 'Detener',
			'settings.station.amplifierDisconnected' => 'Desconectado',
			'settings.station.amplifierOperate' => 'Operar',
			'settings.station.amplifierStandby' => 'En espera',
			'settings.station.amplifierAntenna' => ({required Object port}) => 'Ant ${port}',
			'settings.station.amplifierLevelLow' => 'Baja',
			'settings.station.amplifierLevelMid' => 'Media',
			'settings.station.amplifierLevelHigh' => 'Alta',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W, SWR ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => 'sin banda',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => 'Alarma: ${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model}: ${reading}',
			'settings.station.amplifierOff' => 'Apagado, o no responde',
			'settings.station.amplifierWaiting' => 'Esperando a que el amplificador informe su estado…',
			'settings.station.amplifierHeldOn' => 'Esta computadora lo mantiene encendido. Mientras dure, su propio interruptor no puede apagarlo: usa Apagar.',
			'settings.station.amplifierKeyOperate' => 'Operar',
			'settings.station.amplifierKeyStandby' => 'En espera',
			'settings.station.amplifierKeyTune' => 'Sintonizar',
			'settings.station.amplifierKeyAntenna' => 'Antena',
			'settings.station.amplifierKeyInput' => 'Entrada',
			'settings.station.amplifierKeyLevel' => 'Nivel de Potencia',
			'settings.station.amplifierKeyBandDown' => 'Bajar Banda',
			'settings.station.amplifierKeyBandUp' => 'Subir Banda',
			'settings.station.amplifierPowerOn' => 'Encender',
			'settings.station.amplifierPowerOff' => 'Apagar',
			'settings.station.amplifierPowerUnsupported' => 'Esta conexión no puede encender el amplificador. Hace falta la línea DTR del puerto propio del amplificador, en una computadora.',
			'settings.station.amplifierPowerFailed' => 'El puerto no permitió cambiar su línea DTR.',
			'settings.station.amplifierPowerDisconnected' => 'No conectado, así que no se envió nada al amplificador.',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'Alarma del amplificador',
			'settings.station.amplifierWarnings.noAntenna' => 'Sin antena seleccionada',
			'settings.station.amplifierWarnings.antennaSwr' => 'SWR de antena alto',
			'settings.station.amplifierWarnings.noBand' => 'Sin banda válida',
			'settings.station.amplifierWarnings.powerLimit' => 'Límite de potencia superado',
			'settings.station.amplifierWarnings.overheating' => 'Sobrecalentamiento',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'Acoplador no disponible',
			'settings.station.amplifierWarnings.tuningWithoutPower' => 'Sintonizando sin potencia',
			'settings.station.amplifierWarnings.tunerBypassed' => 'Acoplador en bypass',
			'settings.station.amplifierWarnings.heldByRemote' => 'Mantenido encendido a distancia',
			'settings.station.amplifierWarnings.combinerOverheating' => 'Sobrecalentamiento del combinador',
			'settings.station.amplifierWarnings.combinerFault' => 'Fallo del combinador',
			'settings.station.amplifierWarnings.generic' => 'Advertencia',
			'settings.station.amplifierAlarms.swr' => 'SWR por encima del límite',
			'settings.station.amplifierAlarms.protection' => 'Protección disparada',
			'settings.station.amplifierAlarms.overdrive' => 'Entrada sobreexcitada',
			'settings.station.amplifierAlarms.overheating' => 'Sobrecalentamiento',
			'settings.station.amplifierAlarms.combinerFault' => 'Fallo del combinador',
			'settings.station.amplifierAlarms.generic' => 'Disparada',
			'settings.station.configUnreadable' => 'No se pudo leer la configuración guardada de esta radio. Abre su configuración y vuelve a ingresarla, o elimínala y agrégala de nuevo.',
			'settings.station.serialUnavailableHere' => 'Los puertos serie no están disponibles en iPhone o iPad. Conecta esta radio por Bluetooth o por la red.',
			'settings.station.transportUnavailableHere' => 'La conexión de esta radio no está disponible en este dispositivo.',
			'settings.station.autoConnectHeld' => 'Esta aplicación dejó de responder la última vez que se conectó a esta radio, así que esta vez no se conectó por su cuenta. Pulsa Conectar para intentarlo de nuevo.',
			'settings.offlineData.title' => 'Datos Offline',
			'settings.offlineData.noFiles' => 'No hay archivos de datos',
			'settings.offlineData.noFilesDescription' => 'Habilita extensiones de actividades o de búsqueda para descargar aquí sus datos offline.',
			'settings.offlineData.refresh' => 'Actualizar',
			'settings.offlineData.refreshing' => 'Actualizando…',
			'settings.offlineData.updateAll' => 'Actualizar Todo',
			'settings.offlineData.updatingAll' => 'Actualizando todos los archivos de datos…',
			'settings.offlineData.neverDownloaded' => 'Nunca descargado',
			'settings.offlineData.updatedJustNow' => 'Actualizado hace un momento',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => 'Actualizado hace ${days}d',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => 'Actualizado hace ${days}d ${hours}h',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => 'Actualizado hace ${hours}h',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => 'Actualizado hace ${hours}h ${minutes}m',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => 'Actualizado hace ${minutes}m',
			'settings.offlineData.lastDownloadRefused' => ({required Object imported, required Object existing}) => 'La última descarga traía solo ${imported} de ${existing} registros y no se usó. Actualiza para aceptarla.',
			'settings.offlineData.extensionsSection' => 'Extensiones',
			'settings.profiles.notSet' => 'Sin establecer',
			'settings.profiles.personalInfo' => 'Información Personal',
			'settings.profiles.personalInfoNote' => 'Esto puede incluirse en los logs generados cuando sea relevante para los envíos',
			'settings.profiles.name' => 'Nombre',
			'settings.profiles.email' => 'Correo Electrónico',
			'settings.profiles.club' => 'Club',
			'settings.profiles.arrlSection' => 'Sección ARRL',
			'settings.profiles.racSection' => 'Sección RAC',
			'settings.profiles.section' => 'Sección',
			'settings.search.clear' => 'Borrar',
			'settings.search.hint' => 'Buscar preferencias',
			'settings.developer.developerModeDescription' => 'Habilitar advertencias de desarrollador, logs de depuración y herramientas.',
			'settings.developer.experiments' => 'Experimentos',
			'settings.developer.showIdleMetrics' => 'Mostrar métricas de inactividad',
			'settings.developer.showIdleMetricsDescription' => 'Mostrar en la barra de estado cuánto tiempo estuvo inactivo el motor de extensiones durante el último segundo. Tócalo para ver los promedios de 10 y 60 segundos.',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '${percent}% inactivo',
			'settings.developer.idleMetricsAverages' => 'Inactividad prom.:',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}s ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} habilitado', other: '${count} habilitados', ), 
			'settings.developer.patchTrack' => 'Track de Code Push',
			'settings.developer.patchTrackDescription' => 'Qué track de code push OTA sigue este dispositivo. Los tracks más arriesgados reciben las correcciones antes, pero menos probadas. Los code push se aplican en el próximo reinicio.',
			'settings.developer.trackStable' => 'Estable',
			'settings.developer.trackUnstable' => 'Inestable',
			'settings.developer.trackBleeding' => 'Bleeding',
			'settings.developer.checkingTrack' => ({required Object track}) => 'Buscando un code push en "${track}"…',
			'settings.developer.patchDownloaded' => 'Code push descargado: reinicia la aplicación para aplicarlo.',
			'settings.developer.noNewPatch' => ({required Object track}) => 'No hay ningún code push nuevo en "${track}".',
			'settings.developer.noPatchInstalled' => 'No hay ningún code push instalado: se está ejecutando el binario de la versión publicada.',
			'settings.developer.runningPatch' => ({required Object patch}) => 'Ejecutando el code push #${patch}.',
			'settings.developer.deepLinks' => 'Enlaces profundos',
			'settings.developer.registerUrlSchemes' => 'Registrar esquemas de URL',
			'settings.developer.registerUrlSchemesDescription' => 'Permitir que los enlaces com.ham2k:// abran esta copia de la aplicación',
			'settings.developer.registerUrlSchemesDone' => 'Esta copia ahora abre los enlaces com.ham2k://',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => 'No se pudo registrar: ${error}',
			'settings.developer.diagnostics' => 'Diagnóstico',
			'settings.developer.importExport' => 'Importar / Exportar',
			'settings.developer.systemInformation' => 'Información del Sistema',
			'settings.developer.appVersion' => 'Versión de la Aplicación',
			'settings.developer.dataFolder' => 'Carpeta de Datos',
			'settings.developer.worktree' => 'Worktree',
			'settings.developer.launchedAt' => 'Iniciada',
			'settings.developer.loading' => '(cargando…)',
			'settings.developer.panelLoadFailed' => 'No se pudo cargar este panel de configuración.',
			'settings.developer.extDevServer' => 'Servidor de Desarrollo de Extensiones',
			'settings.developer.extensionSettings' => 'Configuración de Extensiones',
			'settings.developer.extDevServerDescription' => 'Cargar extensiones desde un servidor de desarrollo en tu red, y recargarlas cada vez que guardas.',
			'settings.developer.extDevServerAddress' => 'Dirección del servidor',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => 'Conectar',
			'settings.developer.extDevServerDisconnect' => 'Desconectar',
			'settings.developer.extDevServerConnecting' => 'Conectando…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Sirviendo ${count} extensión: ${keys}', other: 'Sirviendo ${count} extensiones: ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => 'No conectado',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => 'Última recarga: ${key} a las ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} extensión con errores de compilación', other: '${count} extensiones con errores de compilación', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'Sin cargar desde el servidor: ${reasons}',
			'settings.developer.extDevLink' => 'Herramientas de desarrollo en esta computadora',
			'settings.developer.extDevLinkListening' => ({required Object port}) => 'h2kext-dev, ejecutado en la carpeta de una extensión, pide aquí que se cargue (puerto ${port}).',
			'settings.developer.extDevLinkStarting' => 'Preparándose para escuchar a las herramientas de desarrollo…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => 'Las herramientas de desarrollo no pueden comunicarse con esta aplicación: los puertos ${ports} están todos ocupados.',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => 'Las herramientas de desarrollo no pueden comunicarse con esta aplicación: el puerto ${port} está ocupado.',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => 'Las herramientas de desarrollo no pueden comunicarse con esta aplicación: ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => '¿Ejecutar una extensión desde ${tool}?',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object keys, required Object dir}) => '${tool} pide cargar ${keys} desde ${dir}, y recargarla cada vez que guardas.',
			'settings.developer.extDevLinkWarning' => 'Se ejecuta hasta que la aplicación se cierre, con todo lo que puede hacer una extensión instalada. Permítelo solo si lo iniciaste tú mismo.',
			'settings.developer.extDevLinkAllow' => 'Permitir',
			'settings.developer.extDevLinkDeny' => 'No Permitir',
			'settings.developer.catalog' => 'Catálogo de Extensiones',
			'settings.developer.catalogSearchTracks' => 'Tracks de Búsqueda del Catálogo',
			'settings.developer.catalogSearchStable' => 'Solo Estables',
			'settings.developer.catalogSearchUnstable' => 'Inestables o mejores',
			'settings.developer.catalogSearchBleeding' => 'Bleeding o mejores',
			'settings.about.notices' => 'Avisos y Mensajes',
			'settings.about.noticesDescription' => 'Anuncios y mensajes de estado',
			'settings.about.releaseNotes' => 'Notas de la Versión',
			'settings.about.copiedVersion' => 'Detalles de la versión copiados al portapapeles',
			'settings.about.credits' => 'Créditos',
			'settings.about.creditsDescription' => 'Las personas que hacen esta aplicación',
			'settings.credits.title' => 'Créditos',
			'settings.credits.createdBy' => ({required Object callsign}) => 'Creado por ${callsign}',
			'settings.credits.openSource' => ({required Object app}) => '${app} es Open Source',
			'settings.credits.checkOutCode' => '¡Echa un vistazo al código y contribuye en GitHub!',
			'settings.credits.teamPoLo' => 'Equipo PoLo',
			'settings.credits.creator' => 'Creador, Desarrollador Principal y Novio de la madrina',
			'settings.credits.developer' => 'Desarrollador',
			'settings.credits.leadSupport' => 'Soporte Principal y Documentación',
			'settings.credits.moreContributors' => 'Otros contribuidores',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'Código: ${contributions}',
			'settings.credits.documentation' => 'Documentación',
			'settings.panels.settings' => 'Preferencias de la Aplicación',
			'settings.panels.settingsDescription' => 'Haz que la aplicación funcione como tú quieras',
			'settings.panels.commonSettings' => 'Preferencias Comunes',
			'settings.panels.syncDescription' => 'Respalda y sincroniza tus logs entre dispositivos',
			'settings.panels.accountsDescription' => 'Credenciales de servicios, datos offline y más',
			'settings.panels.extensions' => 'Extensiones y Funcionalidades',
			'settings.panels.extensionsDescription' => 'Actividades, Concursos, Paneles del Tablero y más funcionalidades',
			'settings.panels.profilesDescription' => 'Indicativo del operador y perfil de la estación',
			'settings.panels.stationProfiles' => 'Perfiles de Estación',
			'settings.panels.developerSettings' => 'Configuración de Desarrollador',
			'settings.panels.developerSettingsDescription' => 'Herramientas de depuración y desarrollo',
			'settings.panels.about' => 'Acerca de',
			'settings.panels.aboutDescription' => 'Versión, créditos e información legal',
			'settings.panels.unavailableTitle' => 'Parte de la configuración no está disponible',
			'settings.panels.unavailableText' => 'El motor de extensiones no pudo iniciarse, así que falta la configuración que aportan las extensiones.',
			'settings.panels.station' => 'Configuración de Estación',
			'settings.panels.stationDescription' => 'Control CAT y más opciones',
			'settings.panels.peers' => 'Otros Dispositivos',
			'settings.panels.peersDescription' => 'Conéctate con otros dispositivos cercanos',
			'settings.showMoreSettings' => 'Mostrar más ajustes',
			'settings.gridPrecision' => 'Precisión de la Cuadrícula',
			'settings.gridPrecisionOpts.six' => '6 dígitos (FN31pr)',
			'settings.gridPrecisionOpts.eight' => '8 dígitos (FN31pr55)',
			'settings.gridPrecisionDescription.six' => '6 dígitos',
			'settings.gridPrecisionDescription.eight' => '8 dígitos',
			'settings.systemLists.currentRadio' => 'Radio Actual',
			'settings.systemLists.radioForPosition' => ({required Object position}) => 'Radio para la Posición ${position}',
			'settings.systemLists.currentRadioPhrase' => 'la radio principal configurada',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => 'la radio seleccionada para la posición ${position}',
			'commands.enableSyncFirst' => 'Primero habilita la sincronización en Configuración.',
			'commands.fullResyncStarted' => 'Resincronización completa iniciada: antes se respaldaron los datos locales.',
			'commands.noDataFilesMatched' => ({required Object target}) => 'Ningún archivo de datos coincide con "${target}".',
			'commands.reloadFailed' => ({required Object error}) => 'Error al recargar: ${error}',
			'commands.reloadingAll' => 'Recargando todos los archivos de datos…',
			'commands.reloadingTarget' => ({required Object target}) => 'Recargando archivos de datos de ${target}…',
			'commands.updatingAllDataFiles' => 'Buscando actualizaciones de todos los archivos de datos…',
			'commands.updatingDataFiles' => ({required Object names}) => 'Buscando actualizaciones de ${names}…',
			'commands.updateDataFilesFailed' => ({required Object error}) => 'Error al actualizar: ${error}',
			'commands.appUpdatesNotChecked' => 'Este build no busca actualizaciones',
			'commands.appUpToDate' => 'La aplicación está actualizada',
			'commands.appUpdateCheckFailed' => 'No se pudieron buscar actualizaciones de la aplicación',
			'commands.appUpdateNotOpened' => 'Hay una actualización disponible, pero no se abrió su página en la tienda',
			'commands.noCatalogExtensions' => 'No hay extensiones instaladas desde el catálogo',
			'commands.extensionCheckFailed' => 'No se pudo acceder al catálogo de extensiones',
			'commands.extensionCheckUnderWay' => 'Ya se está consultando el catálogo de extensiones: inténtalo de nuevo en un momento',
			'commands.extensionsUpToDate' => 'Las extensiones están actualizadas',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Se reemplazó una extensión instalada: consulta su aviso', other: 'Se reemplazaron ${count} extensiones instaladas: consulta sus avisos', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} actualización de extensión encontrada', other: '${count} actualizaciones de extensiones encontradas', ), 
			'commands.unknownExperiment' => ({required Object token}) => 'Experimento desconocido "${token}"',
			'commands.experimentEnabled' => ({required Object name}) => '${name} habilitado',
			'commands.experimentDisabled' => ({required Object name}) => '${name} deshabilitado',
			'commands.sentryTestSent' => 'Informe de error de prueba enviado a Sentry',
			'commands.idleMetricsEnabled' => 'Métricas de inactividad habilitadas en la barra de estado',
			'commands.idleMetricsDisabled' => 'Métricas de inactividad deshabilitadas',
			'commands.sentryTestLocalOnly' => 'Sentry está deshabilitado en este build: el error de prueba solo se registró localmente',
			'commands.noOperationOpen' => 'Ese comando necesita una operación abierta',
			'commands.notInChasing' => 'Caza registra fuera de cualquier operación, así que ese comando no tiene nada que cambiar',
			'commands.operatorNotInChasing' => 'Caza registra fuera de cualquier operación: configura su operador en Estación Cazadora',
			'commands.unknownSegmentKind' => ({required Object kind}) => 'No sé cómo marcar un \'${kind}\'',
			'commands.goUnavailable' => ({required Object place}) => '${place} no está activado en esta aplicación',
			'commands.goUnknown' => ({required Object to}) => 'No sé cómo ir a \'${to}\'',
			'commands.goBlocked' => 'Cierra primero el diálogo abierto',
			'commands.operationAlreadyStarted' => 'Esta operación ya tiene una marca de inicio',
			'commands.couldNotOpenLocation' => 'Se agregó la pausa, pero no se pudo abrir la pantalla de ubicación',
			'commands.noTestOperations' => 'No hay operaciones de prueba que purgar',
			'commands.purgeTestsUnavailable' => 'PURGETESTS necesita mostrar un diálogo de confirmación, que no está disponible aquí',
			'commands.syncAllUnavailable' => 'SYNCALL necesita mostrar un diálogo de confirmación, que no está disponible aquí',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Se purgó ${count} operación de prueba', other: 'Se purgaron ${count} operaciones de prueba', ), 
			'commands.purgeTestsSomeFailed' => ({required Object purged, required Object total}) => 'Se purgaron ${purged} de ${total} operaciones de prueba, el resto falló; inténtalo de nuevo con PURGETESTS',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Se purgó ${count} contacto de prueba sin operación', other: 'Se purgaron ${count} contactos de prueba sin operación', ), 
			'commands.purgeTestsContactsFailed' => 'Se purgaron las operaciones de prueba, pero fallaron los contactos de prueba sin operación; inténtalo de nuevo con PURGETESTS',
			'commands.purgeTestsNothingToDo' => 'No se purgó nada',
			'commands.receivedPurgesSomeFailed' => ({required Object removed, required Object total}) => 'Se eliminaron ${removed} de ${total} operaciones de prueba, el resto falló; inténtalo de nuevo con Revisar',
			'commands.receivedPurgesFailed' => 'No se pudieron eliminar esas operaciones de prueba: inténtalo de nuevo con Revisar',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} operación de prueba se eliminó en otro dispositivo', other: '${count} operaciones de prueba se eliminaron en otro dispositivo', ), 
			'commands.receivedPurgesReview' => 'Revisar',
			'commands.settingOn' => 'Activado',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'Desactivado',
			'commands.settingEmpty' => '(vacío)',
			'commands.settingSecretSet' => '(establecido)',
			'commands.settingSecretUnset' => '(sin establecer)',
			'commands.settingSelectedCount' => ({required Object count}) => '${count} seleccionados',
			'commands.settingExpectsOnOff' => 'activado o desactivado',
			'commands.settingExpectsOneOf' => ({required Object choices}) => 'uno de: ${choices}',
			'commands.settingExpectsNumber' => 'un número',
			'commands.settingVanished' => ({required Object label}) => '“${label}” ya no está disponible',
			'commands.noCwKeyer' => 'Ninguna radio conectada puede manipular CW',
			'commands.noKeyer' => 'Ninguna radio conectada puede manipular CW ni reproducir memorias de voz',
			'commands.keyerNeedsOperation' => 'Abre una operación para usar el keyer de CW',
			'commands.esmExperimentOff' => 'Enter Envía Mensajes está desactivado: actívalo con EXP ESM',
			'commands.cwSending' => ({required Object text}) => 'Enviando CW: ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'Mensaje de CW F${n}: ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'El mensaje de CW F${n} no se envió: las extensiones no están listas',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => 'Mensaje de Fonía M${n}: ${error}',
			'commands.voiceMessageNotRendered' => 'las extensiones no están listas',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => 'No se envió nada: la Radio ${radio} no puede transmitir eso',
			'commands.opStyleUnknown' => ({required Object opStyle}) => 'No es un estilo de operación: ${opStyle}',
			'commands.opStyleTrackingOff' => 'El seguimiento de Run/S&P está desactivado: actívalo en Configuración › Logging',
			'commands.opStyleNeedsOperation' => 'Abre una operación para establecer Run o S&P',
			'commands.so2rNoRadioB' => 'No se envió nada: elige una Radio B en Configuración de Estación para transmitir desde este conjunto',
			'commands.swapExperimentOff' => 'SO2R está desactivado: actívalo con EXP SO2R',
			'commands.swapNeedsOperation' => 'Abre una operación para intercambiar las radios',
			'commands.swapNoRadioB' => 'No se intercambió nada: elige una Radio B en Configuración de Estación',
			'commands.swapEditing' => 'No se intercambió nada: primero termina de editar el contacto',
			'commands.swapOnAir' => ({required Object radio}) => 'No se intercambió nada: la Radio ${radio} está al aire',
			'commands.swapKeyerBusy' => ({required Object radio}) => 'No se intercambió nada: la Radio ${radio} tiene mensajes en curso o en espera',
			'commands.swapLocked' => 'No se intercambió nada: esta operación no admite cambios en este momento',
			'commands.swapDone' => 'Radios A y B intercambiadas',
			'commands.swapNotConnected' => ({required Object radio}) => 'Intercambiadas, pero la Radio ${radio} no está conectada y no se movió',
			'commands.swapNoneConnected' => 'Intercambiadas, pero ninguna de las radios está conectada, así que ninguna se movió',
			'commands.swapSplitDone' => 'A y B intercambiados',
			'commands.swapSplitOnAir' => 'No se intercambió nada: la radio está al aire',
			'commands.swapNothing' => 'Nada que intercambiar: el split está desactivado',
			'commands.settingNotStored' => ({required Object label}) => '“${label}” no aceptó ese valor',
			'commandDialog.hint' => 'Busca indicativos o escribe un comando',
			'commandDialog.noResults' => ({required Object text}) => 'Nada coincide con “${text}”',
			'commandDialog.sectionCommands' => 'Comandos',
			'commandDialog.sectionGoTo' => 'Ir a',
			'commandDialog.sectionOperations' => 'Operaciones',
			'commandDialog.goHome' => 'Inicio',
			'commandDialog.goSettings' => 'Configuración',
			'commandDialog.goNewOperation' => 'Nueva operación',
			'commandDialog.sectionSuggestions' => 'Prueba',
			'commandDialog.lookingUp' => 'Buscando indicativo…',
			'commandDialog.blockedByPane' => 'No se pueden usar comandos mientras haya un panel o un diálogo abierto',
			'sets.newFolder' => 'Nueva Carpeta',
			'sets.deleteFolder' => 'Eliminar Carpeta',
			'sets.deleteFolderConfirm' => ({required Object name}) => '¿Eliminar la carpeta ${name}? Su contenido sube un nivel.',
			'sets.rename' => 'Renombrar',
			'sets.duplicate' => 'Duplicar',
			'sets.duplicateName' => ({required Object name}) => 'Copia de ${name}',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => 'No se pudo duplicar ${name}: ${error}',
			'sets.moveTo' => 'Mover a…',
			'sets.moveTitle' => ({required Object name}) => 'Mover ${name} a',
			'sets.topLevel' => 'Nivel superior',
			'sets.export' => 'Exportar…',
			'sets.import' => 'Importar…',
			'sets.delete' => 'Eliminar…',
			'sets.deleteSet' => 'Eliminar Conjunto',
			'sets.deleteConfirm' => ({required Object name}) => '¿Eliminar ${name}? Esto no se puede deshacer.',
			'sets.deleteFailed' => ({required Object name, required Object error}) => 'No se pudo eliminar ${name}: ${error}',
			'sets.inUse' => 'En uso',
			'sets.actions' => ({required Object name}) => 'Acciones para ${name}',
			'sets.empty' => 'Carpeta vacía',
			'sets.exported' => ({required Object location}) => 'Guardado en ${location}',
			'sets.exportedNamed' => ({required Object names}) => 'Guardado: ${names}',
			'sets.exportFailed' => ({required Object error}) => 'No se pudo exportar: ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'No se pudo abrir el archivo: ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => 'No se pudo importar ${filename}: ${error}',
			'sets.imported' => ({required Object name}) => 'Se importó ${name}',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} no es un conjunto que esta aplicación pueda leer: ${problem}',
			'sets.problemUnreadable' => 'no es un archivo de conjunto',
			'sets.problemWrongKind' => 'contiene otro tipo de conjunto',
			'sets.problemNewerVersion' => 'fue creado por una versión más reciente de la aplicación',
			'sets.problemMalformed' => 'algunas de sus partes están dañadas',
			'sets.extensionsFolder' => 'Extensiones',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name} proviene de la extensión ${extension}.\nPara hacer cambios, duplícalo en ${manage} y usa la copia.',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Se importó ${name}, con ${n} problema', other: 'Se importó ${name}, con ${n} problemas', ), 
			'sets.problems' => 'Problemas…',
			'sets.problemsTitle' => ({required Object name}) => 'Problemas en ${name}',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${n} problema', other: '${n} problemas', ), 
			'themes.label' => 'Tema de Color',
			'themes.title' => 'Temas',
			'themes.manage' => 'Gestionar Temas…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'Mi Tema',
			'themes.fileLabel' => 'Tema de Ham2K',
			'themes.fileStem' => 'Tema',
			'themes.missing' => 'Este tema no está en este dispositivo',
			'themes.modeFixed.light' => 'Este tema está siempre en Modo Claro',
			'themes.modeFixed.dark' => 'Este tema está siempre en Modo Oscuro',
			'themes.replaceTitle' => 'Reemplazar Tema',
			'themes.replaceText' => ({required Object name}) => 'Ya tienes ${name}. ¿Reemplazarlo con este archivo o conservar ambos?',
			'themes.replace' => 'Reemplazar',
			'themes.keepBoth' => 'Conservar Ambos',
			'themes.allLayouts' => 'Tema de Color para Todos los Diseños',
			'themes.overrideOption' => 'Personalizar…',
			'themes.overrideEdit' => 'Editar Personalización…',
			'themes.overrideTitle' => ({required Object name}) => 'Personalización del Tema de ${name}',
			'themes.overrideColors' => 'Colores',
			'themes.overrideColorsHelp' => 'Establece colores y ajústalos como lo hace un archivo de tema, sobre el tema y el modo elegidos arriba.',
			'themes.overrideUnreadable' => 'De este texto no se puede leer una personalización.',
			'keyboardShortcuts.title' => 'Atajos de Teclado',
			'keyboardShortcuts.description' => 'Personaliza las asignaciones de teclas',
			'keyboardShortcuts.search' => 'Buscar comandos y teclas',
			'keyboardShortcuts.sets.label' => 'Conjunto de Atajos',
			'keyboardShortcuts.sets.title' => 'Conjuntos de Atajos de Teclado',
			'keyboardShortcuts.sets.manage' => 'Gestionar Conjuntos de Atajos…',
			'keyboardShortcuts.sets.appDefaults' => 'Atajos por Defecto',
			'keyboardShortcuts.sets.carriedName' => 'Mis Atajos',
			'keyboardShortcuts.sets.appDefaultsLocked' => 'Atajos por Defecto son las teclas propias de la aplicación. Para cambiarlas, duplica Atajos por Defecto en Gestionar Conjuntos de Atajos… y usa la copia.',
			'keyboardShortcuts.sets.fileLabel' => 'Atajos de teclado de Ham2K',
			'keyboardShortcuts.sets.fileStem' => 'Atajos de Teclado',
			'keyboardShortcuts.resetAll' => 'Restablecer Todo',
			'keyboardShortcuts.resetAllTitle' => '¿Restablecer todos los atajos?',
			'keyboardShortcuts.resetAllBody' => 'Cada comando vuelve a sus teclas por defecto, y se eliminan las teclas asignadas a comandos escritos.',
			'keyboardShortcuts.resetAllKeepsMidi' => 'Los comandos conservan los controles MIDI que tienen asignados.',
			'keyboardShortcuts.reset' => 'Restablecer',
			'keyboardShortcuts.noKey' => 'Sin tecla',
			'keyboardShortcuts.changed' => 'Modificado',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} también está asignado a ${commands}',
			'keyboardShortcuts.groupApp' => 'Aplicación',
			'keyboardShortcuts.groupKeying' => 'Manipulación',
			'keyboardShortcuts.groupStation' => 'Estación',
			'keyboardShortcuts.groupLogging' => 'Logging',
			'keyboardShortcuts.groupCommands' => 'Comandos',
			'keyboardShortcuts.groupFixed' => 'Teclas Fijas',
			'keyboardShortcuts.contextApp' => 'En cualquier lugar',
			'keyboardShortcuts.contextLogView' => 'Vistas de Operación, Caza y Logs',
			'keyboardShortcuts.contextOperation' => 'Vista de Operación, manipulando una radio CAT',
			'keyboardShortcuts.contextLogging' => 'En el panel de logging',
			'keyboardShortcuts.contextStation' => 'Vistas de Operación y Caza',
			'keyboardShortcuts.addCommand' => 'Agregar un Comando…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => 'Comando desconocido: ${command}',
			'keyboardShortcuts.command.commandDialog' => 'Abrir el diálogo de comandos',
			'keyboardShortcuts.command.toggleTheme' => 'Cambiar entre claro y oscuro',
			'keyboardShortcuts.command.toggleLanguage' => 'Cambiar entre inglés y español',
			'keyboardShortcuts.command.fontScaleUp' => 'Texto más grande',
			'keyboardShortcuts.command.fontScaleDown' => 'Texto más pequeño',
			'keyboardShortcuts.command.fontScaleReset' => 'Tamaño de texto normal',
			'keyboardShortcuts.command.densityLooser' => 'Diseño más amplio',
			'keyboardShortcuts.command.densityDenser' => 'Diseño más compacto',
			'keyboardShortcuts.command.densityAuto' => 'Densidad de diseño automática',
			'keyboardShortcuts.command.find' => 'Buscar en el log',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => 'Enviar mensaje ${n}',
			'keyboardShortcuts.command.keyboardMode' => 'Activar o desactivar el modo teclado',
			'keyboardShortcuts.command.stopKeying' => 'Detener el envío',
			'keyboardShortcuts.command.toggleStyle' => 'Cambiar entre Run y S&P',
			'keyboardShortcuts.command.ptt' => 'Pulsar para hablar (PTT)',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R: escuchar ambas radios, o solo la que tiene el foco',
			'keyboardShortcuts.command.wipe' => 'Borrar el contacto que se está registrando',
			'keyboardShortcuts.command.nextSuggestion' => 'Siguiente indicativo sugerido',
			'keyboardShortcuts.command.previousSuggestion' => 'Indicativo sugerido anterior',
			'keyboardShortcuts.command.vfoFineUp' => 'Subir el VFO un paso fino',
			'keyboardShortcuts.command.vfoFineDown' => 'Bajar el VFO un paso fino',
			'keyboardShortcuts.command.vfoCoarseUp' => 'Subir el VFO un paso grueso',
			'keyboardShortcuts.command.vfoCoarseDown' => 'Bajar el VFO un paso grueso',
			'keyboardShortcuts.command.spotsNext' => 'Siguiente spot hacia arriba en la banda',
			'keyboardShortcuts.command.spotsPrevious' => 'Siguiente spot hacia abajo en la banda',
			'keyboardShortcuts.command.spotsNextMult' => 'Siguiente multiplicador nuevo hacia arriba en la banda',
			'keyboardShortcuts.command.spotsPreviousMult' => 'Siguiente multiplicador nuevo hacia abajo en la banda',
			'keyboardShortcuts.fixed.callsign' => 'Escribir indicativos',
			'keyboardShortcuts.fixed.escape' => 'Detener el envío, retroceder un paso o cerrar',
			'keyboardShortcuts.fixed.enter' => 'Registrar el contacto',
			'keyboardShortcuts.fixed.space' => 'Siguiente campo',
			'keyboardShortcuts.fixed.tab' => 'Campo siguiente o anterior',
			'keyboardShortcuts.fixed.arrows' => 'Moverse entre campos, controles y el log',
			'keyboardShortcuts.fixed.walk' => 'Recorrer el log por páginas, o ir a sus extremos',
			'keyboardShortcuts.fixed.undo' => 'Deshacer un borrado o una eliminación',
			'keyboardShortcuts.editor.addShortcut' => 'Agregar Atajo',
			'keyboardShortcuts.editor.listening' => 'Pulsa las teclas del atajo…',
			'keyboardShortcuts.editor.listeningHint' => 'Esc deja de escuchar',
			'keyboardShortcuts.editor.addMidi' => 'Agregar Control MIDI',
			'keyboardShortcuts.editor.listeningMidi' => 'Pulsa un botón de tu controlador MIDI…',
			'keyboardShortcuts.editor.midiNoController' => 'No hay ningún controlador MIDI conectado. Agrega uno en Configuración de Estación.',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'Ese control está asignado en la configuración propia de ${controller}, que tiene prioridad sobre un atajo.',
			'keyboardShortcuts.editor.midiAlready' => 'Ese control ya está aquí.',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => 'Activaba ${command}; al guardar se mueve aquí.',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => 'Agregar',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} pertenece a los campos de logging o a un diálogo, y no se puede cambiar.',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => 'Con ${keys} se escriben los indicativos. Mantén pulsado Cmd, Ctrl o Alt junto con ella.',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => 'El sistema puede capturar ${keys} antes de que la aplicación la reciba.',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys} también se escribe en el campo de indicativo, para los comandos de hora y las etiquetas de banda. Si la asignas, el atajo tiene prioridad allí.',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} ya es una de las teclas de este comando.',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => 'Quitarle ${keys} a “${command}”',
			'keyboardShortcuts.editor.resetDefault' => 'Restablecer por Defecto',
			'keyboardShortcuts.editor.remove' => 'Eliminar',
			'keyboardShortcuts.editor.commandLabel' => 'Comando',
			'keyboardShortcuts.editor.commandHint' => 'Ingresa cualquier comando válido, o varios comandos separados por ";"',
			'keyboardShortcuts.editor.removeCommand' => 'Eliminar Comando',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => 'Ningún comando coincide con “${text}”',
			'keyboardShortcuts.editor.noShortcuts' => 'Aún sin tecla',
			'keyboardShortcuts.file.importTitle' => 'Importar Atajos',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => 'Escrito en ${platform}.',
			'keyboardShortcuts.file.writtenOnUnknown' => 'El archivo no indica en qué teclado se escribió.',
			'keyboardShortcuts.file.translate' => '¿A qué debe corresponder cada una de estas teclas en este teclado?',
			'keyboardShortcuts.file.leaveOut' => 'Omitir esos atajos',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'Desconocidos en esta versión, así que se omiten: ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'No son atajos, así que se omiten: ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'Teclas que la aplicación se reserva, así que se omiten: ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'Asignadas a más de un comando tras la importación: ${keys}',
			'keyboardShortcuts.file.importAction' => 'Importar',
			'keyboardShortcuts.modifier.cmd' => '⌘ Comando',
			'keyboardShortcuts.modifier.ctrl' => 'Ctrl',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => 'Este build ha caducado',
			'expiredBuild.body' => 'Por favor, visita ham2k.com y consigue una versión más reciente.',
			'expiredBuild.visit' => 'Visitar ham2k.com',
			'expiredBuild.dismiss' => 'Continuar de todos modos',
			'staleness.codePushFloorTitle' => 'Hay una actualización importante pendiente',
			'staleness.codePushFloorBody' => 'Esta versión tiene una corrección que aún no tienes.',
			'staleness.restartToApply' => 'Reinicia la aplicación para aplicarla.',
			'staleness.quitAndReopen' => 'Sal de la aplicación y vuelve a abrirla para aplicarla.',
			'staleness.reopenToApply' => 'Cierra la aplicación y vuelve a abrirla para aplicarla.',
			'staleness.ignoreForNow' => 'Ignorar por ahora',
			'spotting.noQsoYet' => 'Aún no hay ningún QSO registrado para hacer spot.',
			'spotting.setFrequencyFirst' => 'Primero establece una frecuencia.',
			'spotting.nothingToSpot' => 'Nada para hacer spot: ninguna extensión ofrece spotting aquí.',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => 'Ninguna fuente de spots coincide con "${source}". Instaladas: ${sources}.',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '"${source}" no ofrece spotting aquí. Disponibles: ${sources}.',
			'spotting.selfSpotTo' => ({required Object sources}) => '¿Hacer self-spot en ${sources}?',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => '¿Hacer self-spot en ${sources} con "${comment}"?',
			'spotting.selfSpottingTo' => ({required Object sources}) => 'Haciendo self-spot en ${sources}…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => 'Haciendo self-spot en ${sources}: ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => '¿Hacer spot en ${sources} del último QSO registrado?',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => '¿Hacer spot en ${sources} del último QSO registrado, con "${comment}"?',
			'spotting.spottingLastTo' => ({required Object sources}) => 'Haciendo spot del último QSO en ${sources}…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => 'Haciendo spot del último QSO en ${sources}: ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => '¿Hacer spot de ${call} en ${sources}?',
			'spotting.spotCallToWithComment' => ({required Object call, required Object sources, required Object comment}) => '¿Hacer spot de ${call} en ${sources} con "${comment}"?',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => 'Haciendo spot de ${call} en ${sources}…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => 'Haciendo spot de ${call} en ${sources}: ${comment}',
			'spotting.incompleteCall' => 'No se puede hacer spot de un indicativo incompleto: termina primero el indicativo.',
			'spotting.notACall' => ({required Object call}) => 'No se puede hacer spot de ${call}: no es un indicativo.',
			'spotting.needsLiveTime' => 'Los spots solo se hacen en tiempo real.',
			'spotting.spotFailed' => ({required Object source, required Object message}) => '${source} falló: ${message}',
			'spotting.unknownError' => 'error desconocido',
			'spotting.notSent' => 'Spot no enviado.',
			'spotting.allSkipped' => 'Spot no enviado: todas las fuentes de spots lo omitieron.',
			'spotting.notRefreshedOffline' => 'Sin conexión: los spots no se actualizaron',
			'spotting.noDestination' => 'Spot no enviado: ningún destino lo acepta. Consulta Destinos en la configuración de Spotting.',
			'spotting.noAutoDestination' => 'Ningún destino acepta los re-spots automáticos. Consulta Destinos en la configuración de Spotting.',
			'dataFiles.downloading' => 'Descargando…',
			'dataFiles.upToDate' => 'Ya está al día',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => 'No se pudo descargar ${name}',
			'dataFiles.downloadFailedWebHint' => 'Podría ser un problema de red, o puede que el servidor de este enlace no permita descargas directas desde un navegador web. Prueba con la aplicación de escritorio o móvil, o con otro lugar de alojamiento.',
			'dataFiles.downloadTimedOut' => 'El servidor tardó demasiado en responder. Inténtalo de nuevo más tarde.',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host} respondió con un error (HTTP ${status}). Inténtalo de nuevo más tarde.',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host} no pudo proporcionar este archivo (HTTP ${status}). Comprueba que su dirección siga siendo correcta.',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host} no es una dirección desde la que esta extensión pueda descargar.',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host} respondió con algo que no es el archivo, a menudo la página de inicio de sesión de una red Wi-Fi. Inténtalo de nuevo cuando tengas conexión.',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'N1MM no tiene un archivo de historial de indicativos para ${stem}.',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => 'La descarga del historial de indicativos de N1MM para ${stem} no funcionó. Inténtalo de nuevo más tarde.',
			'dataFiles.processingFailedTitle' => ({required Object name}) => 'No se pudo procesar ${name}',
			'dataFiles.importTooSmall' => ({required Object imported, required Object existing}) => 'La descarga traía solo ${imported} de los ${existing} registros de este dispositivo, así que se conservaron los que faltaban. Si la actualizas en Configuración › Datos Offline, se acepta de todos modos.',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Se importó ${count} registro de ${label}.', other: 'Se importaron ${count} registros de ${label}.', ), 
			'dataFiles.importedData' => ({required Object label}) => 'Se importaron datos de ${label}.',
			'dataFiles.cleanedUpTitle' => 'Se limpiaron datos de extensiones',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Se eliminaron los datos de ${count} archivo de datos de extensiones que ya no están instaladas.', other: 'Se eliminaron los datos de ${count} archivos de datos de extensiones que ya no están instaladas.', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} registros',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} registro', other: '${count} registros', ), 
			'dataFiles.definitionUnavailable' => 'La fuente del archivo no proporcionó una definición: puede que su extensión se esté reiniciando o esté mal configurada. Inténtalo de nuevo en un momento.',
			'updates.updateAvailable' => 'Actualización disponible',
			'updates.newVersionAvailable' => ({required Object version}) => 'Hay una nueva versión (${version}) disponible.',
			'updates.getIt' => 'Obtener',
			'updates.ok' => 'OK',
			'updates.updateReady' => 'Actualización lista',
			'updates.restartToApply' => 'Se descargó una actualización. Reinicia para aplicarla.',
			'updates.appliesNextLaunch' => 'Se descargó una actualización. Se aplicará la próxima vez que abras la aplicación.',
			'updates.restartNow' => 'Reiniciar ahora',
			'updates.reloadToUpdate' => 'Hay una versión más reciente de esta página disponible. Recarga para obtenerla.',
			'updates.reloadNow' => 'Recargar ahora',
			'updates.checkForUpdates' => 'Buscar Actualizaciones',
			'updates.checkingForUpdates' => 'Buscando actualizaciones…',
			'updates.upToDate' => 'Al día',
			'updates.checkFailed' => 'No se pudo buscar actualizaciones',
			'updates.automaticChecks' => 'Buscar automáticamente',
			'updates.automaticChecksDescription' => 'Buscar nuevas versiones en segundo plano, a partir de la próxima vez que inicies la aplicación',
			'extensionService.runtimeNotReady' => 'El motor de extensiones no está listo.',
			'extensionService.testFailed' => ({required Object error}) => 'Prueba fallida: ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => 'Conectado como ${identity}',
			'extensionService.invalidFieldConfiguration' => 'Configuración de campo inválida',
			'extensionService.invalidValue' => 'Valor inválido',
			'extensionService.validationError' => ({required Object error}) => 'Error de validación: ${error}',
			'extensionService.actionFailed' => ({required Object error}) => 'Acción fallida: ${error}',
			'extensionService.commandFailed' => 'El comando no se pudo ejecutar',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name} no puede cambiar la configuración: no lo pidió al instalarse',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name} no puede controlar la radio: no lo pidió al instalarse',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name} no puede ejecutar eso: es uno de los comandos de desarrollador propios de la aplicación',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name} cambió ${setting} a ${value}',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name} cambió al diseño ${layout}',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name} agregó el diseño ${layout}',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name} modificó el diseño ${layout}',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name} eliminó el diseño ${layout}',
			'extensionService.changedTheme' => ({required Object name}) => '${name} cambió los colores',
			'extensionService.restoredTheme' => ({required Object name}) => '${name} restauró tus colores',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name} no pudo cambiar un ajuste',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name} no pudo cambiar los diseños',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name} no pudo cambiar los colores',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => 'Ahora mismo no se pueden enviar informes',
			'extensionService.stashUnavailable' => 'No se puede acceder al Almacén de Ficheros Ham2K en este momento',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => 'Sin respuesta de ${names} a la búsqueda de actividades, así que pueden faltar algunos resultados.',
			'extensionService.activitySearchSomeSourcesFailed' => 'Algunas extensiones de actividades no respondieron a la búsqueda, así que pueden faltar algunos resultados.',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name} pasó demasiado tiempo en sus temporizadores. Quedan detenidos hasta que se reinicien las extensiones.',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => 'Los temporizadores de ${name} seguían fallando. Quedan detenidos hasta que se reinicien las extensiones.',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => '${name} se atascó en un temporizador. Sus temporizadores quedan detenidos hasta que se reinicien las extensiones.',
			'gpsFollower.noPermissionTitle' => 'La ubicación GPS en tiempo real está en pausa',
			'gpsFollower.noPermission' => 'No se puede determinar la ubicación de este dispositivo. Permite el acceso a la ubicación para mantener la ubicación de la operación en tiempo real.',
			'operationLocationScreen.title' => 'Ubicación de la Operación',
			'operationLocationScreen.selectedLocation' => 'Ubicación Seleccionada',
			'operationLocationScreen.gridSquare' => 'Cuadrícula de Maidenhead',
			'operationLocationScreen.gridInvalid' => 'Necesita 4, 6, 8 o 10 caracteres, como FN31pr',
			'operationLocationScreen.suggestedLocations' => 'Ubicaciones Sugeridas',
			'operationLocationScreen.deviceGps' => 'GPS del Dispositivo',
			'operationLocationScreen.peerGps' => ({required Object device}) => 'GPS de ${device}',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => 'GPS de ${receiver}',
			'operationLocationScreen.liveGps' => 'Ubicación GPS en tiempo real',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => '${grid} ahora, se actualiza cada 5 minutos',
			'operationLocationScreen.locating' => 'Localizando…',
			'operationLocationScreen.gpsUnavailable' => 'Ubicación no disponible',
			'operationLocationScreen.permissionDenied' => 'Permiso de ubicación denegado',
			'operationLocationScreen.permissionBlocked' => 'Permiso de ubicación bloqueado',
			'operationLocationScreen.moreDetails' => 'Más Detalles',
			'operationLocationScreen.stateOrProvince' => 'Estado o Provincia (opcional)',
			'operationLocationScreen.controlsUnavailableTitle' => 'Controles de actividad no disponibles',
			'operationLocationScreen.controlsUnavailableReason' => 'Estas referencias se pueden seguir usando; simplemente no se pudo acceder a sus actividades.',
			'operationLocationScreen.controlsUnavailableRetry' => 'Reintentar',
			'operationLocationScreen.county' => 'Condado (opcional)',
			'versionLabel.version' => ({required Object version}) => 'Versión ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'Parche ${patch}',
			'versionLabel.build' => ({required Object build}) => 'build ${build}',
			'notices.emptyHistory' => 'No hay ningún aviso',
			'notices.webStorageInMemory' => 'Este navegador no pudo ofrecer almacenamiento persistente: el log existe solo en memoria y se PERDERÁ al cerrar esta pestaña. Usa una versión actual de Chrome, Firefox, Safari o Edge.',
			'notices.webStorageUnreliable' => 'Este navegador está usando un almacenamiento alternativo que no es seguro con varias pestañas: mantén una sola pestaña abierta y la sincronización activada.',
			'notices.logFromNewerBuildTitle' => 'Este log necesita una versión más reciente',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'Tu log fue escrito por una versión más reciente de esta aplicación (versión de almacenamiento ${storage}; esta entiende la ${understood}), así que no se puede abrir y los contactos nuevos no se guardarán. Instala de nuevo la versión más reciente o, si querías usar esta versión, indícale otra carpeta de datos. El log está en ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'Tu log fue escrito por una versión más reciente de esta aplicación (versión de almacenamiento ${storage}; esta entiende la ${understood}), así que no se puede abrir y los contactos nuevos no se guardarán. Abre este log con esa versión más reciente.',
			'notices.uncleanQuit' => 'La última vez, esta aplicación se cerró antes de terminar de guardar, así que pueden faltar tus cambios más recientes.',
			'notices.unfinishedImportTitle' => 'Una importación no terminó',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => 'Esta aplicación se cerró antes de terminar de importar ${filename}, así que pueden faltar algunos de sus ${total} contactos. Importa el archivo de nuevo para agregar el resto: los contactos que ya están en el log se reconocen y no se agregan dos veces.',
			'notices.quitDuringImportTitle' => 'Una importación sigue en curso',
			'notices.quitDuringImport' => ({required Object filename, required Object written, required Object total}) => '${filename} aún se está importando (${written} de ${total} contactos). Si sales ahora, la importación se detiene ahí.',
			'notices.quitDuringImportKeep' => 'Seguir importando',
			'notices.quitDuringImportQuit' => 'Salir de todos modos',
			'notices.preferencesRestoredTitle' => 'Configuración restaurada desde un respaldo',
			'notices.preferencesRestored' => 'No se pudo leer el archivo de configuración, así que la aplicación restauró su última copia válida. Puede que tengas que volver a configurar lo que cambiaste en tu sesión anterior. El archivo ilegible se conserva junto a ella, con el nombre shared_preferences.corrupt-….json.',
			'notices.preferencesResetTitle' => 'Configuración restablecida',
			'notices.preferencesReset' => 'No se pudo leer el archivo de configuración y no había ningún respaldo al que recurrir, así que la aplicación se inició con sus valores por defecto. El archivo ilegible se conserva en la carpeta de datos de la aplicación, con el nombre shared_preferences.corrupt-….json.',
			'notices.autoConnectHeldTitle' => ({required Object name}) => '${name} no se conectó automáticamente',
			'notices.autoConnectHeld' => ({required Object name}) => 'Esta aplicación dejó de responder la última vez que empezó a conectarse a ${name}, así que esta vez no lo intentó para no arriesgarse a que se repita. Comprueba que la radio esté encendida y su cable conectado, y luego pulsa Conectar para esa radio en Configuración.',
			'notices.keychainMoveTitle' => 'No se pudieron mover algunas contraseñas',
			'notices.keychainMove' => 'Ham2K Power Logger ahora guarda sus contraseñas e inicios de sesión en el llavero bajo su propio nombre, pero algunos de los tuyos aún no se pudieron mover allí. Hasta que elijas, seguirá usándolos donde están. Elige Reintentar para probar de nuevo (macOS puede pedirte la contraseña de tu llavero de inicio de sesión), o continúa sin ellos e ingrésalos de nuevo donde hagan falta.',
			'notices.keychainMoveRetry' => 'Reintentar',
			'notices.keychainMoveContinue' => 'Continuar sin ellos',
			'notices.syncAccountReplacedTitle' => 'Este Mac se está sincronizando con una cuenta nueva',
			'notices.so2rSplit' => ({required Object radio}) => 'La radio ${radio} está trabajando en split bajo SO2R.',
			'notices.so2rSplitEnd' => 'Terminar split',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'La aplicación no pudo conservar la identidad de sincronización de este Mac al mover sus contraseñas en el llavero, así que el servidor de sincronización lo puso en una cuenta nueva (#${account}) y tu log se está sincronizando allí ahora. Para sincronizar con tu cuenta anterior (#${previous}), vuelve a vincular este Mac a ella en la configuración de sincronización.',
			'syncAccount.anonymous' => ({required Object id}) => 'Cuenta Anónima (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email} (pendiente de confirmación)',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email} (pendiente de confirmación - #${id})',
			'deepLink.needsAnOperation' => 'Inicia una operación primero y luego vuelve a enviar ese contacto',
			'deepLink.waitingInOperation' => 'Ese contacto está esperando en la operación que está detrás de esta pantalla',
			'deepLink.waitingInChasing' => 'Ese contacto está esperando en Caza, detrás de esta pantalla',
			'deepLink.unknownActivities' => ({required Object refs}) => 'Este dispositivo no tiene ninguna actividad para ${refs}, así que esas referencias se omitieron',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'No se pudo acceder a tus actividades, así que se omitió ${refs}: prueba ese enlace de nuevo',
			'deepLink.askTitle' => ({required Object sender}) => 'Enlace de ${sender}',
			'deepLink.askTitleUnknown' => 'Enlace de otra aplicación',
			'deepLink.askTune' => ({required Object where}) => '¿Sintonizar la radio en ${where}?',
			'deepLink.askQso' => ({required Object calls}) => '¿Rellenar un contacto con ${calls}?',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => '¿Rellenar un contacto con ${calls} y sintonizar la radio en ${where}?',
			'deepLink.askOperation' => ({required Object refs}) => '¿Abrir la operación de ${refs}, iniciando una si hace falta?',
			'deepLink.askJoin' => '¿Pedir unirte a la operación compartida a la que lleva este enlace?',
			'deepLink.askRemember' => ({required Object sender}) => 'No volver a preguntar por enlaces de ${sender}',
			'deepLink.askRememberUnknown' => 'No volver a preguntar por enlaces de ninguna otra aplicación',
			'deepLink.allow' => 'Permitir',
			'deepLink.deny' => 'Denegar',
			'confirmDevice.title' => 'Confirmar un Dispositivo',
			'confirmDevice.codePrompt' => 'Ingresa el código que muestra el dispositivo que quiere unirse a esta cuenta.',
			'confirmDevice.code' => 'Código',
			'confirmDevice.lookUp' => 'Buscar',
			'confirmDevice.codeNotFound' => 'Ninguna solicitud coincide con ese código. Los códigos caducan a los 10 minutos: pide uno nuevo en el otro dispositivo.',
			'confirmDevice.linkExpired' => 'Ese enlace ha caducado. Pide al otro dispositivo que muestre un código QR nuevo.',
			'confirmDevice.areYouSure' => ({required Object device}) => '¿Vincular ${device} a esta cuenta?',
			'confirmDevice.unnamedDevice' => 'un dispositivo sin nombre',
			'confirmDevice.grantWarning' => 'Podrá leer y cambiar todas las operaciones y QSOs de esta cuenta.',
			'confirmDevice.needsSyncTitle' => 'Este dispositivo aún no sincroniza',
			'confirmDevice.needsSyncText' => 'Activa la sincronización de Ham2K Log Filer y vincula este dispositivo a una cuenta antes de que pueda admitir a otro.',
			'confirmDevice.malformedRequest' => 'El servidor de sincronización envió una solicitud que esta aplicación no pudo leer. Pide al otro dispositivo que lo intente de nuevo.',
			'confirmDevice.linkIt' => 'Vincular Dispositivo',
			'switchAccounts.noAccountDetails' => 'Aún no hay detalles de la cuenta',
			'switchAccounts.currentAccount' => 'Cuenta actual',
			'switchAccounts.otherAccounts' => 'Otras cuentas',
			'switchAccounts.linkToAnother' => 'Vincular a otra cuenta',
			'switchAccounts.linkWithSibling' => 'Vincular con otra aplicación Ham2K',
			'switchAccounts.linkWithPolo' => 'Vincular con la cuenta de la versión anterior',
			'switchAccounts.linkWithSiblingDescription' => 'Tienes otra aplicación Ham2K instalada. Vincula con la cuenta que se usa allí.',
			'switchAccounts.siblingPrompt' => ({required Object app}) => 'Aprueba la solicitud en ${app} y luego vuelve aquí.',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => 'Abrir ${app} de nuevo',
			'switchAccounts.siblingNoGrant' => '¿No funcionó? Ábrela de nuevo, o vuelve atrás y vincula de otra manera.',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => 'No se pudo abrir ${app}.',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'El enlace caducó y hay uno nuevo listo: abre ${app} de nuevo.',
			'switchAccounts.tryAgain' => 'Reintentar',
			'switchAccounts.linkWithQr' => 'Vincular con un código QR',
			'switchAccounts.linkWithQrDescription' => 'Escanéalo desde un dispositivo que ya use la cuenta',
			'switchAccounts.linkWithEmail' => 'Vincular con una dirección de correo electrónico',
			'switchAccounts.linkWithEmailDescription' => 'Confirma con un código o un enlace por correo electrónico',
			'switchAccounts.enterEmailPrompt' => 'Ingresa la dirección de correo electrónico de la cuenta que quieres usar en este dispositivo.',
			'switchAccounts.emailAddress' => 'Dirección de correo electrónico',
			'switchAccounts.linkAccount' => 'Vincular cuenta',
			'switchAccounts.copiedCode' => 'Código copiado al portapapeles',
			'switchAccounts.copyCode' => 'Copiar código',
			'switchAccounts.codePrompt' => ({required Object email}) => 'Abre la aplicación Ham2K en un dispositivo ya vinculado con ${email} e ingresa este código para aprobar la solicitud:',
			'switchAccounts.waitingForConfirmation' => 'Esperando confirmación…',
			'switchAccounts.sendEmailInstead' => 'Enviar un correo de confirmación en su lugar',
			'switchAccounts.emailSent' => ({required Object email}) => 'Se envió un correo electrónico a ${email}. Ábrelo y confirma la solicitud para vincular este dispositivo.',
			'switchAccounts.resendEmail' => 'Reenviar correo',
			'switchAccounts.qrPrompt' => 'Escanea este código QR desde un dispositivo ya vinculado a la cuenta que quieres, por ejemplo con una aplicación Ham2K en tu teléfono.',
			'switchAccounts.serverUnreachable' => 'No se pudo acceder al servidor de sincronización. Inténtalo de nuevo más tarde.',
			'switchAccounts.emailRequired' => 'Ingresa una dirección de correo electrónico para vincular.',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => 'No se encontró ninguna cuenta para ${email}.',
			'switchAccounts.serverRejected' => ({required Object error}) => 'El servidor de sincronización rechazó la solicitud: ${error}',
			'switchAccounts.noLinkCode' => 'El servidor de sincronización no devolvió un código de vinculación. Inténtalo de nuevo más tarde.',
			'switchAccounts.noConfirmationCode' => 'El servidor de sincronización no envió un código de confirmación. Inténtalo de nuevo más tarde.',
			'switchAccounts.switchNotAccepted' => 'Esa cuenta no aceptó el cambio. Intenta vincularla con una dirección de correo electrónico en su lugar.',
			'switchAccounts.requestFailed' => 'Algo salió mal al comunicarse con el servidor de sincronización. Inténtalo de nuevo más tarde.',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} QSO', other: '${count} QSOs', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} operación', other: '${count} operaciones', ), 
			'qsonImport.title' => 'Importar Operación QSON',
			'qsonImport.description' => 'Crea una nueva operación a partir de un archivo QSON, como los que exporta el Modo Desarrollador aquí o en PoLo.',
			'qsonImport.importing' => ({required Object filename}) => 'Importando ${filename}…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => 'No se pudo importar ${filename}: ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'No se pudo abrir un archivo para importar: ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} no es texto UTF-8, así que no es un archivo QSON',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} no es un archivo JSON, así que no es un archivo QSON',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} no contiene una operación QSON',
			'qsonImport.busy' => 'Ya hay una importación en curso. Espera a que termine antes de empezar otra.',
			'adifImport.title' => 'Importar QSOs desde ADIF',
			'adifImport.reading' => ({required Object filename}) => 'Leyendo ${filename}…',
			'adifImport.comparing' => ({required Object filename}) => 'Comparando ${filename} con importaciones anteriores…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} registro', other: '${formatted} registros', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${total} registros, ${unique} QSO único', other: '${total} registros, ${unique} QSOs únicos', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} ya está en tu log', other: '${formatted} ya están en tu log', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'Este archivo ya se importó el ${date}',
			'adifImport.downloadCopy' => 'Descargarlo',
			'adifImport.copyUnavailable' => ({required Object filename}) => 'No se pudo descargar la copia de ${filename}.',
			'adifImport.noCopyKept' => ({required Object filename}) => 'No se conserva ninguna copia de ${filename}.',
			'adifImport.copySaved' => ({required Object location}) => 'Guardado en ${location}',
			'adifImport.copySavedNamed' => ({required Object names}) => 'Guardado: ${names}',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} eliminado de tu log, así que no se importa de nuevo', other: '${formatted} eliminados de tu log, así que no se importan de nuevo', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} QSO no indica con qué indicativo se hizo', other: '${formatted} QSOs no indican con qué indicativo se hicieron', ), 
			'adifImport.stationCallLabel' => 'Importarlos como',
			'adifImport.stationCallConfirm' => 'Continuar',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} se importará', other: '${formatted} se importarán', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} contacto nuevo', other: '${formatted} contactos nuevos', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} se combinará con un contacto existente', other: '${formatted} se combinarán con contactos existentes', ), 
			'adifImport.showChanges' => 'Mostrar cambios',
			'adifImport.hideChanges' => 'Ocultar cambios',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}',
			'adifImport.emptyValue' => '(vacío)',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} campo vacío rellenado', other: '${formatted} campos vacíos rellenados', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'y ${count} contacto más', other: 'y ${formatted} contactos más', ), 
			'adifImport.noReplacements' => 'No se reemplaza nada en tu log',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} no se puede importar (sin indicativo)', other: '${formatted} no se pueden importar (sin indicativo)', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} requiere revisión', other: '${formatted} requieren revisión', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'No se pudieron leer las referencias ni las confirmaciones de ${count} contacto', other: 'No se pudieron leer las referencias ni las confirmaciones de ${formatted} contactos', ), 
			'adifImport.partialRefs' => ({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Las referencias o confirmaciones de ${programs} pueden estar incompletas en ${count} contacto', other: 'Las referencias o confirmaciones de ${programs} pueden estar incompletas en ${formatted} contactos', ), 
			'adifImport.stackingTypesUnknown' => 'Los contactos combinados podrían perder una referencia: las actividades no pudieron indicar qué tipos se acumulan. Cancela y reintenta para evitarlo.',
			'adifImport.nothingToImport' => 'No hay nada en este archivo que se pueda importar',
			'adifImport.confirm' => 'Importar',
			'adifImport.importing' => ({required Object filename}) => 'Importando ${filename}…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} contacto importado desde ${filename}', other: '${formatted} contactos importados desde ${filename}', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => 'No se pudo importar ${filename}: ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} no parece un archivo ADIF',
			'adifImport.needsManage' => 'Solo el propietario o un administrador de esta operación compartida puede importar archivos en ella',
			'adifImport.needsAccountManage' => 'Solo el propietario o un administrador de esta cuenta puede importar archivos en ella',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => 'Advertencia: este ADIF tiene QSOs de ${calls}, pero se importarán como ${station} si continúas.',
			'adifImport.stationCallJoin' => ' y ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} no tiene fecha y no se puede importar', other: '${formatted} no tienen fecha y no se pueden importar', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'Este archivo registra una activación de ${refs}.',
			'adifImport.addActivation' => 'Agregarla a esta operación',
			'adifImport.recordFailed' => ({required Object filename}) => 'No se pudo guardar el registro de la importación de ${filename}, así que al importarlo de nuevo no se indicará que ya se había importado.',
			'adifImport.shortfall' => ({required Object written, required Object planned}) => 'Solo se pudieron aplicar ${written} de ${planned}: el log cambió mientras decidías.',
			'adifImport.busy' => 'Ya hay una importación en curso. Espera a que termine antes de empezar otra.',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename} tiene más de ${limit} QSOs, el máximo que una operación puede importar a la vez.',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename} tiene más de ${limit} QSOs. Importar un ADIF en una operación está pensado para agregar unos pocos QSOs, no para traer un log grande: para eso usa la vista de Logs. El modo desarrollador te permite importarlo de todos modos, si estás seguro.',
			'adifImport.importAnyway' => 'Importar de todos modos',
			'offline.statusOffline' => 'Internet: OFFLINE',
			'offline.statusOnline' => 'Internet: conectado',
			'offline.noRoute' => 'No hay ninguna conexión de red.',
			'offline.unreachable' => 'La red funciona, pero ningún servidor responde: suele ser una página de inicio de sesión esperando en un navegador.',
			'offline.reachable' => 'Todos los servicios responden con normalidad.',
			'offline.whatStops' => 'Las búsquedas, los spots y los archivos de datos están en pausa. El logging y la sincronización con dispositivos cercanos, no.',
			'offline.servicesTitle' => 'Servicios',
			'offline.noServices' => 'Aún no ha respondido ningún servicio.',
			'offline.lastSuccess' => ({required Object when}) => 'Respondió por última vez hace ${when}',
			'offline.neverSucceeded' => 'Aún no ha respondido',
			'offline.nextAttempt' => ({required Object when}) => 'Próximo intento en ${when}',
			'offline.nextAttemptNow' => 'Próximo intento pendiente',
			'offline.retry' => 'Reintentar ahora',
			'offline.retrying' => 'Intentando…',
			'offline.retryReached' => 'Conexión restablecida.',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'Sigue sin responder.',
			'offline.retryNotAttempted' => 'No hay nada que enviar ahora mismo.',
			'offline.retryThrottled' => 'Acabas de intentarlo: espera un momento.',
			'offline.retryDisabled' => 'La sincronización está desactivada, así que no hay con qué probar la conexión.',
			'offline.syncService' => 'Sincronización Ham2K LoFi',
			'offline.retryInFlight' => 'Ya se está intentando: espera un momento.',
			'exportSettings.defaultsDescription' => 'Configuración base para todas las exportaciones, con plantillas de nombre de archivo y de título separadas para actividades de referencia y otras actividades. Cada tipo de exportación puede aportar sus propios valores por defecto o su configuración personalizada.',
			'exportSettings.referenceActivities' => 'Actividades de Referencia',
			'exportSettings.otherActivities' => 'Otras Actividades',
			'exportSettings.adifFields' => 'Campos ADIF',
			'exportSettings.loadFailed' => 'No se pudo cargar la configuración de exportación.',
			'exportSettings.retry' => 'Reintentar',
			'exportSettings.compactFileNamesDescriptionOn' => 'Nombres de archivo compactos, como N0CALL@US-1234-20260715.adi.',
			'exportSettings.compactFileNamesDescriptionOff' => 'Nombres de archivo descriptivos, como 2026-07-15 N0CALL at US-1234.adi.',
			'exportSettings.includePrivateDataDescriptionOn' => 'Incluyendo nombres, direcciones, correos electrónicos, notas y ubicaciones precisas en los archivos ADIF.',
			'exportSettings.includePrivateDataDescriptionOff' => 'Omitiendo nombres, direcciones, correos electrónicos y notas; limitando las ubicaciones a cuadrículas de seis caracteres.',
			'exportSettings.includeLookupDataDescriptionOn' => 'Incluyendo la información de los servicios de búsqueda de indicativos.',
			'exportSettings.includeLookupDataDescriptionOff' => 'Omitiendo la información de los servicios de búsqueda de indicativos; conservando los valores ingresados manualmente.',
			'exportSettings.customTemplatesDescriptionOn' => 'Tus plantillas personalizadas están activas y se pueden editar a continuación.',
			'exportSettings.customTemplatesDescriptionOff' => 'Las plantillas por defecto están activas. Tus plantillas personalizadas se conservan para más adelante.',
			'exportSettings.type' => 'Tipo de exportación',
			'exportSettings.defaults' => 'Por Defecto',
			'exportSettings.includeLookupData' => 'Incluir datos de búsqueda',
			'exportSettings.customTemplates' => 'Plantillas Personalizadas',
			'exportSettings.filenameTemplate' => 'Plantilla de Nombre de Archivo',
			'exportSettings.compactFilenameTemplate' => 'Plantilla de Nombre de Archivo Compacto',
			'exportSettings.titleTemplate' => 'Plantilla de Título',
			'exportSettings.adifNotesTemplate' => 'Notas de QSO en ADIF',
			'exportSettings.adifCommentTemplate' => 'Comentarios de QSO en ADIF',
			'exportSettings.adifQslMessageTemplate' => 'Mensaje de QSL en ADIF',
			'exportSettings.shared' => 'La configuración se aplica a todas las extensiones que usan este tipo de exportación.',
			'templateEditor.previewLabel' => 'Vista previa:',
			'templateEditor.reset' => 'Restablecer',
			'templateEditor.docs' => 'Documentación de Plantillas',
			'templateEditor.preview' => 'Vista previa de ejemplo',
			'templateEditor.reference' => 'Referencia de plantillas',
			'templateEditor.attributes' => 'Atributos Disponibles',
			'templateEditor.filters' => 'Filtros',
			'templateEditor.flowControl' => 'Control de Flujo',
			'templateEditor.unavailable' => 'La vista previa no está disponible hasta que las extensiones estén listas.',
			'templateEditor.empty' => '(resultado vacío)',
			'fileOpen.dropHint' => 'Suelta tu archivo aquí',
			'fileOpen.chooseTitle' => ({required Object filename}) => 'Abrir ${filename}',
			'fileOpen.cannotOpen' => ({required Object filename}) => 'No se puede abrir ${filename}',
			'fileOpen.cannotOpenDetail' => 'No reconocemos el contenido de este archivo',
			'fileOpen.installExtension' => 'Instalar la extensión',
			'fileOpen.importKeyboardShortcuts' => 'Importar como conjunto de atajos de teclado',
			'fileOpen.importCwMessages' => 'Importar como conjunto de mensajes de CW',
			'fileOpen.importVoiceMessages' => 'Importar como conjunto de mensajes de voz',
			'fileOpen.importTheme' => 'Importar como tema',
			'fileOpen.importIntoLogs' => 'Importar en Logs',
			'fileOpen.importInto' => ({required Object name}) => 'Importar en ${name}',
			'fileOpen.importAsOperation' => 'Importar como nueva operación',
			'fileOpen.importLayoutInto' => ({required Object view}) => 'Importar como diseño de ${view}',
			'fileOpen.importChaseClaims' => 'Importar en Caza',
			'sharedOperations.joined' => 'Te uniste a una operación compartida',
			'sharedOperations.joinedFor' => ({required Object owner}) => 'Te uniste a una operación compartida de ${owner}',
			'sharedOperations.asked' => 'Pediste unirte. El propietario o un administrador decidirá',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => 'Pediste unirte a ${title}. ${owner} o un administrador decidirá',
			'sharedOperations.unknownCode' => 'Ninguna operación compartida tiene ese código de invitación',
			'sharedOperations.removed' => 'Este dispositivo fue eliminado de esa operación',
			'sharedOperations.rateLimited' => 'Demasiados intentos. Inténtalo de nuevo más tarde',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Demasiados intentos. Inténtalo de nuevo en ${count} minuto', other: 'Demasiados intentos. Inténtalo de nuevo en ${count} minutos', ), 
			'sharedOperations.ownOperation' => 'Esa es una de tus operaciones',
			'sharedOperations.unexpected' => 'No te pudiste unir: no se entendió la respuesta',
			'sharedOperations.noAccount' => 'Activa la sincronización en Configuración para unirte a una operación compartida',
			'sharedOperations.failed' => ({required Object error}) => 'No te pudiste unir: ${error}',
			'sharedOperations.unavailable' => 'No se pudo conectar con el servidor de sincronización para unirte',
			'sharedOperations.noNearby' => 'Ningún dispositivo cercano tiene ese código de invitación, y no se puede conectar con el servidor de sincronización',
			'sharedOperations.request' => ({required Object call}) => '${call} pide unirse',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call} pide unirse a ${title}',
			'sharedOperations.requestOpen' => 'Abrir',
			'sharedOperations.joinedTo' => ({required Object title}) => 'Te uniste a ${title}',
			'sharedOperations.declinedFor' => ({required Object owner}) => 'Tu solicitud para unirte a la operación compartida de ${owner} fue rechazada',
			'sharedOperations.declined' => 'Tu solicitud para unirte a una operación compartida fue rechazada',
			'sharedOperations.recoverFrom' => ({required Object title, required Object device}) => '¿Recuperar ${title} desde ${device}?',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => '¿Recuperar tu operación compartida desde ${device}?',
			'sharedOperations.recover' => 'Recuperar',
			'sharedOperations.recoverLater' => 'Ahora no',
			'sharedOperations.proposed.kept' => ({required Object title}) => 'Los miembros conservaron ${title} mientras tus dispositivos estaban ausentes',
			'sharedOperations.proposed.keptAny' => 'Los miembros conservaron una de tus operaciones compartidas mientras tus dispositivos estaban ausentes',
			'sharedOperations.proposed.review' => 'Revisar',
			'sharedOperations.proposed.title' => 'Lo que conservaron los miembros',
			'sharedOperations.proposed.body' => 'Mientras tus dispositivos estaban ausentes, los dispositivos de los miembros conservaron esta operación compartida. Acepta para agregarla a tus logs con todo lo que conservaron.',
			'sharedOperations.proposed.station' => ({required Object call}) => 'Estación: ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${count} contacto', other: '${count} contactos', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => 'Conservada por ${calls}',
			'sharedOperations.proposed.accept' => 'Aceptar',
			'sharedOperations.proposed.unreadable' => 'No se pudo leer lo que conservaron los miembros. Inténtalo de nuevo más tarde',
			'sharedOperations.proposed.gone' => 'Ya no hay nada pendiente para esta operación',
			'sharedOperations.proposed.notTaken' => 'No se pudo agregar esta operación a tus logs',
			'sharedOperations.proposed.noRecord' => 'Los miembros conservaron contactos, pero no la operación en sí. Inténtalo de nuevo cuando hayan sincronizado',
			'sharedOperations.ended.offer' => ({required Object title}) => '${title} terminó. ¿Conservar una copia en tus logs?',
			'sharedOperations.ended.offerAny' => 'Una operación compartida terminó. ¿Conservar una copia en tus logs?',
			'sharedOperations.ended.keep' => 'Conservar una copia',
			'sharedOperations.ended.noThanks' => 'No, gracias',
			'sharedOperations.ended.notKept' => ({required Object title}) => 'No se pudo conservar una copia de ${title}. ¿Intentarlo de nuevo?',
			'sharedOperations.ended.untitled' => 'una operación compartida',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => 'Se eliminó ${title} de este dispositivo: dejó de compartirse',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => 'Se eliminó ${title} de este dispositivo: te eliminaron de ella',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => 'Se eliminó ${title} de este dispositivo: saliste de ella',
			'sharedOperations.noAnswer' => 'El dispositivo cercano con ese código de invitación no respondió. Inténtalo de nuevo',
			'sharedOperations.refused.title' => 'Cambio no guardado',
			'sharedOperations.refused.sharingEnded' => 'Esta operación compartida terminó. Puedes seguir consultándola, pero no cambiarla',
			'sharedOperations.refused.notAdmitted' => 'Este dispositivo no participa en esta operación compartida en este momento, así que no puede cambiarla',
			'sharedOperations.refused.noMaker' => 'La sincronización debe estar activada y conectada a tu cuenta para registrar contactos en esta operación compartida',
			'sharedOperations.refused.viewOnly' => 'Puedes ver esta operación compartida, pero no registrar contactos en ella',
			'sharedOperations.refused.notOwnContact' => 'En esta operación compartida, solo puedes cambiar los contactos que registró este dispositivo',
			'sharedOperations.refused.needsManage' => 'Solo el propietario o un administrador de esta operación compartida puede cambiar eso',
			'sharedOperations.refused.needsOwner' => 'Solo el propietario de esta operación compartida puede cambiar eso',
			'diagInfo.title' => 'Información de Diagnóstico',
			'diagInfo.gathering' => 'Recopilando información de diagnóstico…',
			'diagInfo.copy' => 'Copiar',
			'diagInfo.copied' => 'Información de diagnóstico copiada al portapapeles',
			'diagInfo.send' => 'Enviar al servidor',
			'diagInfo.sent' => 'Enviado. ¡Gracias!',
			'diagInfo.notSent' => 'Este build no puede enviar informes. Mejor copia el texto y envíanoslo',
			'diagInfo.sendFailed' => 'No se pudo enviar. Mejor copia el texto y envíanoslo',
			'diagInfo.offline' => 'Estás offline. Mejor copia el texto y envíanoslo',
			'diagInfo.copyFailed' => 'No se pudo copiar. Mejor selecciona el texto y cópialo',
			'wrapped.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.close' => 'Cerrar Wrapped',
			'wrapped.previous' => 'Diapositiva anterior',
			'wrapped.next' => 'Diapositiva siguiente',
			'wrapped.shareMessage' => ({required Object year}) => 'Mi ${year} al aire, con Ham2K Power Logger #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'No se pudo compartir la diapositiva. Inténtalo de nuevo.',
			'wrapped.saveFailed' => ({required Object error}) => 'No se pudo guardar la diapositiva: ${error}',
			'wrapped.copyFailed' => 'El portapapeles no aceptó la imagen. Inténtalo de nuevo.',
			'wrapped.footer.whose' => ({required Object call}) => '${call} en',
			'wrapped.intro.kicker' => 'Tu',
			'wrapped.intro.onTheAir' => 'al aire',
			'wrapped.intro.counting' => ({required Object percent}) => 'Sintonizando… ${percent}%',
			'wrapped.intro.error' => 'No se pudo leer tu log',
			'wrapped.intro.notEnough' => ({required Object count, required Object year}) => 'Wrapped necesita ${count} QSOs en ${year}',
			'wrapped.intro.swipe' => '¡Desliza hacia arriba para desenvolver tu año!',
			'wrapped.intro.swipeDesktop' => '¡Desplázate hacia abajo para desenvolver tu año!',
			'wrapped.totals.kicker' => 'Este año registraste',
			'wrapped.totals.qsos' => 'QSOs',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'en ${fmtCount} operación', other: 'en ${fmtCount} operaciones', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'en ${fmtCount} día', other: 'en ${fmtCount} días distintos', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'a lo largo de una hora al aire', other: 'a lo largo de ${fmtCount} horas al aire', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'a lo largo de un minuto al aire', other: 'a lo largo de ${fmtCount} minutos al aire', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${fmtCount} minuto', other: '${fmtCount} minutos', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${fmtCount} hora', other: '${fmtCount} horas', ), 
			'wrapped.totals.every' => ({required Object every}) => 'Eso es un QSO cada ${every},',
			'wrapped.totals.allYear' => 'durante todo el año.',
			'wrapped.bandsModes.kicker' => 'Tu hogar en el dial fue',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${freq} · ${fmtCount} QSO', other: '${freq} · ${fmtCount} QSOs', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${fmtCount} QSO en CW te convierte en', other: '${fmtCount} QSOs en CW te convierten en', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${fmtCount} QSO en fonía te convierte en', other: '${fmtCount} QSOs en fonía te convierten en', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${fmtCount} QSO digital te convierte en', other: '${fmtCount} QSOs digitales te convierten en', ), 
			'wrapped.bandsModes.cwPersona' => 'un conocedor de CW',
			'wrapped.bandsModes.phonePersona' => 'una voz de las ondas',
			'wrapped.bandsModes.dataPersona' => 'un susurrador digital',
			'wrapped.activations.kicker' => 'Saliste y activaste',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'en ${fmtCount} activación ${program} completa', other: 'en ${fmtCount} activaciones ${program} completas', ), 
			'wrapped.activations.favorite' => 'Tu lugar favorito',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${fmtCount} activación', other: '${fmtCount} activaciones', ), 
			'wrapped.hunting.kicker' => 'Desde el otro lado, cazaste',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'en ${fmtCount} QSO ${program}', other: 'en ${fmtCount} QSOs ${program}', ), 
			'wrapped.hunting.favorite' => 'Adonde volviste una y otra vez',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSOs', ), 
			'wrapped.programRefs' => ({required Object unit, required Object program}) => '${unit} ${program}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'parque', other: 'parques', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'cumbre', other: 'cumbres', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'reserva natural', other: 'reservas naturales', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'cumbre', other: 'cumbres', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'búnker', other: 'búnkeres', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'faro', other: 'faros', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'faro', other: 'faros', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'castillo', other: 'castillos', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'castillo', other: 'castillos', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'castillo', other: 'castillos', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'lago', other: 'lagos', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'silo', other: 'silos', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'torre', other: 'torres', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'molino', other: 'molinos', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'lugar', other: 'lugares', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'gmina', other: 'gminas', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'referencia', other: 'referencias', ), 
			'wrapped.people.kicker' => 'Trabajaste',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'estación distinta', other: 'estaciones distintas', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => '${fmtCount} de ellas solo una vez',
			'wrapped.people.bestie' => 'Tu mejor amigo al aire',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${fmtCount} QSO juntos', other: '${fmtCount} QSOs juntos', ), 
			'wrapped.people.regulars' => 'También en tu marcación rápida',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSOs', ), 
			'wrapped.dxcc.kicker' => 'Tus señales llegaron a',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'entidad DXCC', other: 'entidades DXCC', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'en ${fmtCount} continente', other: 'en ${fmtCount} continentes', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => '${fmtCount} nuevas en tu log',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 'y ${fmtCount} más',
			'wrapped.dxcc.mostWorked' => 'Las más trabajadas',
			'wrapped.map.kicker' => 'Adonde llegaron tus QSOs',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'cuadrícula', other: 'cuadrículas', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'en ${fmtCount} campo Maidenhead', other: 'en ${fmtCount} campos Maidenhead', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'y operaste desde ${fmtCount} cuadrícula', other: 'y operaste desde ${fmtCount} cuadrículas', ), 
			'wrapped.distance.kicker' => 'Tus señales recorrieron',
			'wrapped.distance.km' => 'kilómetros',
			'wrapped.distance.miles' => 'millas',
			'wrapped.distance.moon' => ({required Object fmtCount}) => 'Eso equivale a ${fmtCount} viajes a la Luna',
			'wrapped.distance.laps' => ({required Object fmtCount}) => 'Eso equivale a ${fmtCount} vueltas a la Tierra',
			'wrapped.distance.partLap' => ({required Object percent}) => 'Eso equivale al ${percent}% de una vuelta a la Tierra',
			'wrapped.distance.longest' => 'Tu QSO más lejano llegó a',
			'wrapped.time.kicker' => 'Tus horas de operación dicen',
			'wrapped.time.nightOwl' => 'Búho Nocturno',
			'wrapped.time.nightOwlLine' => 'Las bandas mejoran al caer la noche',
			'wrapped.time.earlyBird' => 'Patrulla del Amanecer',
			'wrapped.time.earlyBirdLine' => 'Al aire antes del desayuno',
			'wrapped.time.lunchBreak' => 'Operador de la Hora del Almuerzo',
			'wrapped.time.lunchBreakLine' => 'Sándwich en una mano, micrófono en la otra',
			'wrapped.time.weekendWarrior' => 'Guerrero de Fin de Semana',
			'wrapped.time.weekendWarriorLine' => 'Los sábados y domingos son de la radio',
			'wrapped.time.anytime' => 'Operador a Cualquier Hora',
			'wrapped.time.anytimeLine' => 'Cualquier hora es buena para la radio',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Mejor hora: ${fmtCount} QSO, ${date} a las ${time}', other: 'Mejor hora: ${fmtCount} QSOs, ${date} a las ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(count, one: 'Día más activo: ${date}, ${fmtCount} QSO', other: 'Día más activo: ${date}, ${fmtCount} QSOs', ), 
			'wrapped.endings.kicker' => 'Trabajaste indicativos terminados en',
			'wrapped.endings.kickerAll' => 'Indicativos terminados en todas las letras,',
			'wrapped.endings.aToZ' => 'de la A a la Z',
			'wrapped.endings.ofLetters' => ({required Object total}) => 'de ${total} letras',
			'wrapped.endings.all' => 'Todas y cada una.',
			'wrapped.endings.missing' => ({required Object letters}) => 'Aún faltan: ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => '${fmtCount} letras aún por encontrar',
			'wrapped.endings.nextYear' => 'Algo que cazar el próximo año',
			'wrapped.support.weWantTo' => 'Queremos darte las',
			'wrapped.support.thankYou' => 'Gracias',
			'wrapped.support.trusting' => '¡por confiarle a Ham2K todos esos QSOs!',
			'wrapped.support.isSupporter' => ({required Object year}) => '¡y gracias por apoyar a Ham2K en ${year}!',
			'wrapped.support.moreHelp' => 'Pero siempre nos viene bien más ayuda para mantener este proyecto en marcha.',
			'wrapped.support.isSubscriber' => '¡y gracias por tu suscripción!',
			'wrapped.support.badgeToo' => ({required Object year}) => '¿Quieres también la insignia de ${year}?',
			'wrapped.support.lastChance' => ({required Object year}) => 'Esta es tu última oportunidad de conseguir la insignia de ${year}',
			'wrapped.support.openSource' => 'Esta aplicación es gratuita y Open Source.',
			'wrapped.support.relyOnYou' => '¡Dependemos del apoyo de usuarios como tú para mantener este proyecto en marcha!',
			'wrapped.support.sharingHelps' => '¿Hoy no? Compartir tu Wrapped también ayuda.',
			'wrapped.support.become' => ({required Object year}) => 'Apoyar a Ham2K en ${year}',
			'wrapped.support.contributeMore' => 'Contribuir más',
			'wrapped.notice.title' => 'Es hora de reflexionar',
			'wrapped.notice.text' => ({required Object year}) => 'sobre tu ${year}',
			'wrapped.notice.go' => '¡Vamos!',
			'wrapped.settingsRow.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.settingsRow.description' => '¡Tu año en la radioafición!',
			_ => null,
		};
	}
}
