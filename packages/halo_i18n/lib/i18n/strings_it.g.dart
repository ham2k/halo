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
class TranslationsIt extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsIt({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.it,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <it>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsIt _root = this; // ignore: unused_field

	@override 
	TranslationsIt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsIt(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$it common = _Translations$common$it._(_root);
	@override late final _Translations$onboarding$it onboarding = _Translations$onboarding$it._(_root);
	@override late final _Translations$startScreen$it startScreen = _Translations$startScreen$it._(_root);
	@override late final _Translations$testerOverlay$it testerOverlay = _Translations$testerOverlay$it._(_root);
	@override late final _Translations$extensionsPanel$it extensionsPanel = _Translations$extensionsPanel$it._(_root);
	@override late final _Translations$home$it home = _Translations$home$it._(_root);
	@override late final _Translations$chase$it chase = _Translations$chase$it._(_root);
	@override late final _Translations$dialogs$it dialogs = _Translations$dialogs$it._(_root);
	@override late final _Translations$operation$it operation = _Translations$operation$it._(_root);
	@override late final _Translations$map$it map = _Translations$map$it._(_root);
	@override late final _Translations$mapsView$it mapsView = _Translations$mapsView$it._(_root);
	@override late final _Translations$activitiesView$it activitiesView = _Translations$activitiesView$it._(_root);
	@override late final _Translations$loggingControls$it loggingControls = _Translations$loggingControls$it._(_root);
	@override late final _Translations$formChrome$it formChrome = _Translations$formChrome$it._(_root);
	@override late final _Translations$qsoEditForm$it qsoEditForm = _Translations$qsoEditForm$it._(_root);
	@override late final _Translations$qsoList$it qsoList = _Translations$qsoList$it._(_root);
	@override late final _Translations$loggingPanel$it loggingPanel = _Translations$loggingPanel$it._(_root);
	@override late final _Translations$fyi$it fyi = _Translations$fyi$it._(_root);
	@override late final _Translations$callInfo$it callInfo = _Translations$callInfo$it._(_root);
	@override late final _Translations$settings$it settings = _Translations$settings$it._(_root);
	@override late final _Translations$commands$it commands = _Translations$commands$it._(_root);
	@override late final _Translations$commandDialog$it commandDialog = _Translations$commandDialog$it._(_root);
	@override late final _Translations$sets$it sets = _Translations$sets$it._(_root);
	@override late final _Translations$themes$it themes = _Translations$themes$it._(_root);
	@override late final _Translations$keyboardShortcuts$it keyboardShortcuts = _Translations$keyboardShortcuts$it._(_root);
	@override late final _Translations$expiredBuild$it expiredBuild = _Translations$expiredBuild$it._(_root);
	@override late final _Translations$staleness$it staleness = _Translations$staleness$it._(_root);
	@override late final _Translations$spotting$it spotting = _Translations$spotting$it._(_root);
	@override late final _Translations$dataFiles$it dataFiles = _Translations$dataFiles$it._(_root);
	@override late final _Translations$updates$it updates = _Translations$updates$it._(_root);
	@override late final _Translations$extensionService$it extensionService = _Translations$extensionService$it._(_root);
	@override late final _Translations$gpsFollower$it gpsFollower = _Translations$gpsFollower$it._(_root);
	@override late final _Translations$operationLocationScreen$it operationLocationScreen = _Translations$operationLocationScreen$it._(_root);
	@override late final _Translations$versionLabel$it versionLabel = _Translations$versionLabel$it._(_root);
	@override late final _Translations$notices$it notices = _Translations$notices$it._(_root);
	@override late final _Translations$syncAccount$it syncAccount = _Translations$syncAccount$it._(_root);
	@override late final _Translations$deepLink$it deepLink = _Translations$deepLink$it._(_root);
	@override late final _Translations$confirmDevice$it confirmDevice = _Translations$confirmDevice$it._(_root);
	@override late final _Translations$switchAccounts$it switchAccounts = _Translations$switchAccounts$it._(_root);
	@override late final _Translations$qsonImport$it qsonImport = _Translations$qsonImport$it._(_root);
	@override late final _Translations$adifImport$it adifImport = _Translations$adifImport$it._(_root);
	@override late final _Translations$offline$it offline = _Translations$offline$it._(_root);
	@override late final _Translations$exportSettings$it exportSettings = _Translations$exportSettings$it._(_root);
	@override late final _Translations$templateEditor$it templateEditor = _Translations$templateEditor$it._(_root);
	@override late final _Translations$fileOpen$it fileOpen = _Translations$fileOpen$it._(_root);
	@override late final _Translations$sharedOperations$it sharedOperations = _Translations$sharedOperations$it._(_root);
	@override late final _Translations$diagInfo$it diagInfo = _Translations$diagInfo$it._(_root);
	@override late final _Translations$wrapped$it wrapped = _Translations$wrapped$it._(_root);
}

// Path: common
class _Translations$common$it extends Translations$common$en {
	_Translations$common$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get save => 'Salva';
	@override String get ok => 'OK';
	@override String get cancel => 'Annulla';
	@override String get delete => 'Elimina';
	@override String get create => 'Crea';
	@override String get error => 'Errore';
	@override String get close => 'Chiudi';
	@override String get done => 'Fatto';
	@override String get revert => 'Ripristina';
	@override String get callsign => 'Nominativo';
	@override String get clear => 'Cancella';
	@override String get dismiss => 'Ignora';
	@override String get copyDetails => 'Copia dettagli';
	@override String get expand => 'Espandi';
	@override String get collapse => 'Comprimi';
	@override late final _Translations$common$list$it list = _Translations$common$list$it._(_root);
}

// Path: onboarding
class _Translations$onboarding$it extends Translations$onboarding$en {
	_Translations$onboarding$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => 'Benvenuto in Ham2K Power Logger!';
	@override String get welcomeBody => 'Abbiamo alcune domande per adattarci meglio alle tue esigenze.';
	@override String get skip => 'Salta';
	@override String get kContinue => 'Continua';
	@override String get back => 'Indietro';
	@override String get next => 'Avanti';
	@override String get done => 'Fatto';
	@override String get callsignTitle => 'Qual è il tuo nominativo?';
	@override String get callsignBody => 'Per trovare utile questa app ti serve una licenza di radioamatore';
	@override String get callsignLabel => 'Nominativo Operatore';
	@override String get alreadyHaveAccount => 'Hai già un account?';
	@override String get foundSiblingTitle => 'Collegare un account esistente?';
	@override String foundSiblingBody({required Object app}) => 'Abbiamo trovato ${app} su questo dispositivo. Collega questa app allo stesso account e il tuo nominativo e i tuoi log verranno trasferiti.';
	@override String get foundPoloBody => 'Abbiamo trovato una versione precedente di Ham2K Portable Logger su questo dispositivo. Collega questa app allo stesso account e il tuo nominativo e i tuoi log verranno trasferiti.';
	@override String get foundSiblingsBody => 'Abbiamo trovato altre app Ham2K su questo dispositivo. Collega questa app a uno dei loro account e il tuo nominativo e i tuoi log verranno trasferiti.';
	@override String linkWithApp({required Object app}) => 'Collega con ${app}';
	@override String get linkWithPolo => 'Collega con l\'account della versione precedente';
	@override String get setUpFresh => 'Configura da zero';
	@override String get activitiesTitle => 'Attività Preferite';
	@override String get activitiesBody => 'Ti interessa qualcuno di questi popolari programmi di attivazione?';
	@override String get activitiesFooter => '(Trovi altre opzioni nelle Impostazioni)';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'Sincronizzazione Cloud';
	@override String get syncBody => 'Ham2K Log Filer conserva un backup dei tuoi log nel cloud e li sincronizza tra tutti i dispositivi su cui usi le app Ham2K.';
	@override String get syncPricing => 'È gratuito! Ma con un abbonamento a pagamento sarà più veloce.';
	@override String get syncLabel => 'Abilita la Sincronizzazione Cloud';
	@override String get syncOffWarning => 'ATTENZIONE: così aumentano le probabilità di perdere i dati delle operazioni, ad esempio se il tuo dispositivo si guasta o viene smarrito.';
	@override String get notNow => 'Non ora';
	@override String get consentTitle => 'Dati & Privacy';
	@override String get consentUsageBody => 'Per aiutarci a migliorare l\'app, vorremmo raccogliere dati su prestazioni, arresti anomali e utilizzo dell\'app.';
	@override String get consentUsageLabel => 'Condividi i dati di utilizzo dell\'app';
	@override String get consentOperationBody => 'Alcune funzionalità potrebbero comportare la condivisione dei dati delle tue operazioni con altri utenti. Puoi disattivarla in qualsiasi momento.';
	@override String get consentOperationLabel => 'Condividi i Dati dell\'Operazione';
	@override String get finishingSetupTitle => 'Completamento della configurazione…';
	@override String get finishingSetup => 'Scaricamento dei dati di riferimento…';
}

// Path: startScreen
class _Translations$startScreen$it extends Translations$startScreen$en {
	_Translations$startScreen$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get credits => 'da KI2D e amici';
}

// Path: testerOverlay
class _Translations$testerOverlay$it extends Translations$testerOverlay$en {
	_Translations$testerOverlay$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get tape => 'ATTENZIONE: LAVORI IN CORSO';
	@override String get warningTitle => 'Questa app è un cantiere aperto';
	@override String get warningBody => 'La maggior parte delle funzionalità ha superfici irregolari e c\'è pericolo di inciampo dappertutto. Per favore controlla regolarmente gli aggiornamenti.';
	@override String whatsNew({required Object build}) => 'Novità della build ${build}';
	@override String get thanks => 'Grazie per aver messo a rischio il tuo log per aiutarci a migliorare questa app!';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$it extends Translations$extensionsPanel$en {
	_Translations$extensionsPanel$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'Attività';
	@override String get categoryAward => 'Diplomi';
	@override String get categoryContest => 'Contest';
	@override String get categoryLookup => 'Ricerca Nominativi';
	@override String get categorySpots => 'Fonti Spot';
	@override String get categoryDashboard => 'Pannelli Dashboard';
	@override String get categoryIntegration => 'Integrazioni';
	@override String get categoryOther => 'Altre Estensioni';
	@override String get searchHint => 'Cerca estensioni';
	@override String get applying => 'Attivazione delle modifiche alle estensioni, potrebbe richiedere un momento…';
	@override String get noMatches => 'Nessuna estensione corrisponde alla tua ricerca';
	@override String get installFromFile => 'Installa da file…';
	@override String installVersion({required Object version}) => 'Versione ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => 'Screenshot ${n} di ${count}';
	@override String get aboutSection => 'Informazioni su questa estensione';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => 'Screenshot precedente';
	@override String get nextScreenshot => 'Screenshot successivo';
	@override String get screenshotUnavailable => 'Screenshot non disponibile';
	@override String get canReach => 'Questa estensione può contattare';
	@override String canHoldConnection({required Object host}) => '${host}, tramite una connessione persistente';
	@override String get canHoldLocalConnection => 'Dispositivi sulla tua rete locale, tramite una connessione persistente';
	@override String canHearProgram({required Object program}) => '${program} sulla tua rete locale, per ascoltare ciò che invia';
	@override String canSendProgram({required Object program}) => '${program} sulla tua rete locale, per inviargli messaggi';
	@override String canHearAndSendProgram({required Object program}) => '${program} sulla tua rete locale, per ascoltare ciò che invia e inviargli messaggi';
	@override String get canUseLocation => 'La tua posizione';
	@override String get canReadRadio => 'La tua radio, i commutatori d\'antenna e i rotori, per leggerne le impostazioni';
	@override String get canControlRadio => 'La tua radio, i commutatori d\'antenna e i rotori, per controllarli e per trasmettere — sintonia, potenza, CW, memorie vocali, PTT, antenne e puntamenti';
	@override String get canCommandRadioRaw => 'La tua radio, per inviarle qualsiasi comando nel suo protocollo — compresi quelli che trasmettono o ne cambiano le impostazioni';
	@override String get canReadCluster => 'Il DX cluster, connesso come te, per leggere ciò che invia';
	@override String get canSpotCluster => 'Il DX cluster, connesso come te, per pubblicare spots a tuo nome';
	@override String get canCommandCluster => 'Il DX cluster, connesso come te, per inviargli qualsiasi comando a tuo nome';
	@override String get canSetUserAgent => 'Identificarsi presso i server con il proprio nome';
	@override String get canChangeSettings => 'Le tue impostazioni, per cambiarne una qualsiasi, tramite i suoi comandi o di propria iniziativa; tramite i suoi comandi, anche la modalità sviluppatore e gli esperimenti';
	@override String get canControlLayouts => 'I tuoi layout, per passare dall\'uno all\'altro, portare un pannello in primo piano e aggiungere layout propri';
	@override String get canControlTheme => 'I colori dell\'app, per cambiarli al posto dei tuoi in una vista, un layout o un pannello, finché resta in esecuzione';
	@override String get canDownloadAnyUrl => 'File di dati da qualsiasi indirizzo web, ad esempio uno che le fornisci tu';
	@override String get canChangeDraft => 'Il contatto che stai mettendo a log, per cambiarne qualsiasi campo, nominativo compreso, mentre scrivi';
	@override String get canCapture => 'I tuoi QSO catturati, per aggiungere i contatti che altri programmi mettono a log, che entrano nell\'operazione che li riceve, e per modificarli o eliminarli come fanno quei programmi';
	@override String get noCapabilities => 'Non richiede nulla al di fuori dell\'app.';
	@override String get sandboxNote => 'Le estensioni vengono eseguite in una sandbox: nessun accesso ai tuoi file e nessuna rete oltre a quanto elencato qui.';
	@override String get installAction => 'Installa';
	@override String get updateAction => 'Aggiorna';
	@override String get installFailed => 'Impossibile installare questa estensione';
	@override String get uninstallAction => 'Rimuovi';
	@override String uninstallTitle({required Object name}) => 'Rimuovere ${name}?';
	@override String get uninstallBody => 'Questa estensione e le sue impostazioni verranno rimosse. I tuoi log resteranno intatti.';
	@override String installedMessage({required Object name}) => '${name} installata';
	@override String get installDownloading => 'Scaricamento…';
	@override String get installWaiting => 'In attesa dell\'installazione…';
	@override String get installInstalling => 'Installazione…';
	@override String get installAwaitingApproval => 'In attesa della tua approvazione…';
	@override String installAlreadyRunning({required Object name}) => 'L\'installazione di ${name} è già in corso.';
	@override String updatedTo({required Object version}) => 'Aggiornata alla versione ${version}';
	@override String installIncomplete({required Object name}) => 'L\'installazione di ${name} non è stata completata. Potrebbe essere necessario installarla di nuovo.';
	@override String uninstallFailed({required Object name}) => 'Impossibile rimuovere ${name}';
	@override String installedFrom({required Object source}) => 'Scaricata da ${source}';
	@override String secretsTitle({required Object name}) => 'Credenziali salvate per ${name}';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => 'Stai installando ${name} tramite ${source}, ma la versione che hai è arrivata tramite ${installedSource}. Vuoi darle accesso alle credenziali e alle password che hai salvato per quella versione?';
	@override String get secretsAllow => 'Consenti';
	@override String get secretsRemove => 'Rimuovile';
	@override String get sourceHam2k => 'il catalogo Ham2K';
	@override String get sourceFile => 'un file';
	@override String secretsNotRemoved({required Object name}) => 'Impossibile rimuovere tutte le credenziali salvate per ${name}, quindi non è stata installata. La versione che hai resta invariata.';
	@override String secretsNotCarried({required Object name}) => 'Impossibile copiare tutte le credenziali salvate su ${name}, quindi non è stata installata. L\'estensione che sostituisce resta invariata.';
	@override String installSourceUnknown({required Object name}) => 'Impossibile stabilire la provenienza di ${name} già installata, quindi non è stata aggiornata.';
	@override String downloadFailed({required Object source, required Object status}) => '${source} ha risposto ${status} per questa estensione.';
	@override String get downloadTooLarge => 'Questo download è decisamente troppo grande per essere un\'estensione.';
	@override String get downloadNotSecure => 'Questo download è stato reindirizzato a un indirizzo non sicuro.';
	@override String get catalogLoading => 'Caricamento del catalogo…';
	@override String get catalogUnreachable => 'Catalogo non raggiungibile';
	@override String get builtIn => 'Integrata';
	@override String get updateAvailableBadge => 'Aggiornamento disponibile';
	@override String get updatesAvailableTitle => 'Aggiornamenti delle estensioni';
	@override String updateAvailableFor({required Object name}) => 'È disponibile un aggiornamento per ${name}.';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} e altre ${count} devono essere aggiornate.';
	@override String updatesAvailableFor({required Object names}) => '${names} devono essere aggiornate.';
	@override String get pendingUpdatesSection => 'Aggiornamenti in Sospeso';
	@override String get updateAllAction => 'Aggiorna tutte';
	@override String get updatesUnderWay => 'Questi aggiornamenti sono già in corso.';
	@override String get updatesNothingLeft => 'Le tue estensioni sono aggiornate.';
	@override String get updatesNoticeAction => 'Maggiori informazioni';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Aggiornare ${count} estensione?',
		other: 'Aggiornare ${count} estensioni?',
	);
	@override String get upgradeDoneTitle => 'Le tue estensioni sono pronte';
	@override String get upgradeDoneBody => 'Ora provengono dal catalogo estensioni di Ham2K, quindi possono essere aggiornate senza attendere una nuova versione dell\'app.';
	@override String upgradeDoneUnserved({required Object names}) => 'Non aggiornate: ${names}.';
	@override String upgradeDoneRefused({required Object names}) => 'Non si sono avviate: ${names}.';
	@override String get upgradeDoneRefusedHint => 'Sono ancora installate e segnalate in Impostazioni › Estensioni — aggiornandole da lì torneranno a funzionare.';
	@override String get upgradeDoneUnservedHint => 'Il catalogo non ha un sostituto diretto per queste, quindi cerca lì delle estensioni che coprano ciò che usavi.';
	@override String get retiredQp => 'QSO Party';
	@override String get retiredStateparks => 'Eventi nei Parchi Statali';
	@override String upgradeDoneMissing({required Object count}) => '${count} delle tue estensioni non sono ancora arrivate. Verranno scaricate la prossima volta che il catalogo estensioni sarà raggiungibile.';
	@override String get runtimeDeadBody => 'Le tue estensioni non si sono avviate. Riavviare l\'app dovrebbe farle ripartire.';
	@override String get refusedTitle => 'Alcune estensioni non si sono avviate';
	@override String get upgradeBusyTitle => 'Configurazione ancora in corso';
	@override String get upgradeRuntimeDeadTitle => 'Le tue estensioni non sono in esecuzione';
	@override String get restoreTitle => 'Mancano alcune delle tue estensioni';
	@override String get restoreBody => 'Queste estensioni che hai installato non sono su questo dispositivo. Possiamo scaricarle di nuovo dal catalogo estensioni di Ham2K:';
	@override String get restoreFromFile => 'Installate da un file. Installale di nuovo dai loro file, oppure dimenticale:';
	@override String get restoreOtherCatalog => 'Installate da un altro catalogo estensioni, quindi non sono disponibili qui:';
	@override String get restoreForget => 'Dimentica';
	@override String get restoreInstall => 'Installa';
	@override String get restoreLater => 'Più tardi';
	@override String get restoreInstalling => 'Installazione delle tue estensioni…';
	@override String get restoreDoneTitle => 'Le tue estensioni sono tornate';
	@override String restoreDoneBody({required Object names}) => 'Installate di nuovo: ${names}.';
	@override String get restorePartialTitle => 'Impossibile installare alcune estensioni';
	@override String restoreFailed({required Object names}) => 'Impossibile installare: ${names}. Te le riproporremo la prossima volta che apri l\'app.';
	@override String get restoreBusyBody => 'L\'app sta ancora configurando le tue estensioni. Te le riproporremo la prossima volta che apri l\'app.';
	@override String get restoreRuntimeDeadBody => 'Le abbiamo installate di nuovo, ma le tue estensioni non si sono avviate. Riavviare l\'app dovrebbe farle ripartire.';
	@override String revokedTitle({required Object name}) => '${name} è stata ritirata';
	@override String get revokedBody => 'Il catalogo ha ritirato questa versione, quindi è stata disabilitata.';
	@override String forceDisabledTitle({required Object name}) => '${name} è stata disabilitata';
	@override String get forceDisabledBody => 'Ham2K ha disabilitato questa estensione per il momento.';
	@override String replacedTitle({required Object name}) => '${name} è stata sostituita';
	@override String replacedBody({required Object replacement}) => '${replacement} prende il suo posto. Puoi fare il passaggio in Estensioni.';
	@override String replacedBy({required Object name}) => 'Sostituita da ${name}';
	@override String replacedByInstalled({required Object name}) => 'Sostituita da ${name}, che hai già';
	@override String get replaceAction => 'Sostituisci';
	@override String replaceInstalledBody({required Object replacement}) => 'Le sue impostazioni passano a ${replacement}, che hai già. I tuoi log resteranno intatti.';
	@override String get downloadHashMismatch => 'Questo download non è l\'estensione descritta dal catalogo.';
	@override String catalogVersionUnknown({required Object version, required Object key}) => 'Il catalogo non ha la versione ${version} di ${key}.';
	@override String get catalogLinkUnknown => 'Quel link al catalogo non indica una versione di un\'estensione.';
	@override String catalogNoRelease({required Object key}) => 'Il catalogo non ha alcuna versione di ${key} su quel canale.';
	@override String get installFromLink => 'Installa da link';
	@override String get unstableReleaseWarning => 'Questa è una versione instabile, che chi la pubblica non considera ancora finita. Potrebbe funzionare male e continuerà a ricevere aggiornamenti instabili.';
	@override String get assistantWarning => 'Questo è un assistente: osserva tutto ciò che fai mentre operi e agisce di conseguenza senza che gli venga chiesto. Gli assistenti hanno accesso diretto alle impostazioni dell\'app, possono controllare i tuoi layout e possono interromperti durante un\'operazione. Installane uno solo da una fonte di cui ti fidi davvero.';
	@override String get bleedingReleaseWarning => 'Questa è una versione bleeding-edge: un lavoro in corso che potrebbe rompersi o perdere le proprie impostazioni. Continuerà a ricevere aggiornamenti bleeding-edge.';
	@override String get channelUnstable => 'Instabile';
	@override String get channelBleeding => 'Bleeding';
	@override String get followsUnstable => 'Riceve versioni instabili e stabili';
	@override String get followsBleeding => 'Riceve versioni bleeding-edge, instabili e stabili';
	@override String get followStableAction => 'Segui solo le versioni stabili';
	@override String get revokedBadge => 'Revocata';
	@override String get forceDisabledBadge => 'Disabilitata da Ham2K';
	@override String get refusedBadge => 'Non caricata';
	@override String get downloadNotHttps => 'Questo download non avviene su una connessione sicura.';
	@override String downloadUnreachable({required Object source}) => 'Impossibile raggiungere ${source} per questa estensione.';
	@override String get detailsAction => 'Dettagli';
	@override String get installedFromFile => 'Installata da un file';
	@override String get detailsWhatItDoes => 'Fornisce supporto per';
	@override String get installedPreloaded => 'Preinstallata';
	@override String get hookAccount => 'Accesso all\'account';
	@override String get hookCallNotes => 'Note sul nominativo';
	@override String get hookDataFile => 'Dati fuori rete';
	@override String get hookExport => 'Esportazione';
	@override String get hookLookup => 'Ricerca nominativi';
	@override String get hookScoring => 'Punteggio';
	@override String get hookSpots => 'Spots';
	@override String hookHunting({required Object program}) => 'Caccia ${program}';
	@override String hookActivating({required Object program}) => 'Attivazione ${program}';
	@override String get suggestedSection => 'Suggerite';
	@override String moreAvailableSection({required Object count}) => 'Altre disponibili (${count})';
}

// Path: home
class _Translations$home$it extends Translations$home$en {
	_Translations$home$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get newOperation => 'Nuova operazione';
	@override String get stationCallsign => 'Nominativo di stazione';
	@override String get titleOptional => 'Titolo (opzionale)';
	@override String get emptyList => 'Ancora nessuna operazione. Creane una per iniziare a mettere a log i tuoi QSO.';
	@override String get quickLookup => 'Ricerca Rapida';
	@override late final _Translations$home$nav$it nav = _Translations$home$nav$it._(_root);
	@override late final _Translations$home$panels$it panels = _Translations$home$panels$it._(_root);
	@override String get toggleNav => 'Mostra o nascondi le etichette di navigazione';
	@override late final _Translations$home$logs$it logs = _Translations$home$logs$it._(_root);
}

// Path: chase
class _Translations$chase$it extends Translations$chase$en {
	_Translations$chase$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'a caccia di';
	@override String goalsTwo({required Object first, required Object second}) => '${first} & ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}, ${second} & altri';
	@override late final _Translations$chase$station$it station = _Translations$chase$station$it._(_root);
	@override late final _Translations$chase$periodInline$it periodInline = _Translations$chase$periodInline$it._(_root);
	@override late final _Translations$chase$periodStats$it periodStats = _Translations$chase$periodStats$it._(_root);
	@override late final _Translations$chase$period$it period = _Translations$chase$period$it._(_root);
	@override late final _Translations$chase$goals$it goals = _Translations$chase$goals$it._(_root);
	@override late final _Translations$chase$panels$it panels = _Translations$chase$panels$it._(_root);
	@override late final _Translations$chase$claims$it claims = _Translations$chase$claims$it._(_root);
	@override late final _Translations$chase$notice$it notice = _Translations$chase$notice$it._(_root);
	@override late final _Translations$chase$alerts$it alerts = _Translations$chase$alerts$it._(_root);
	@override String get checklists => 'Progressi di Caccia';
	@override late final _Translations$chase$imports$it imports = _Translations$chase$imports$it._(_root);
}

// Path: dialogs
class _Translations$dialogs$it extends Translations$dialogs$en {
	_Translations$dialogs$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'Dettagli operazione';
	@override String get activities => 'Attività';
	@override String get stationCallsign => 'Nominativo di Stazione';
	@override String get advanced => 'Avanzate';
	@override String get operatingPosition => 'Postazione Operativa (multi-stazione)';
	@override String get stationOwnerCall => 'Nominativo del Titolare della Stazione';
	@override String get assistance => 'Assistenza';
	@override String get assistanceDescription => 'Usa i servizi di spotting e altre fonti di informazioni';
	@override String get selfSpotting => 'Auto-spot';
	@override String get selfSpottingDescription => 'Consente le funzionalità che comunicano informazioni sulla tua frequenza';
	@override String disabledByRules({required Object rules}) => 'Disabilitato per rispettare il regolamento ${rules}';
	@override late final _Translations$dialogs$lookupDespiteAssistance$it lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$it._(_root);
	@override String get notes => 'Note';
	@override String get deleteOperationTitle => 'Elimina Operazione';
	@override String get purgeTestsTitle => 'Elimina le Operazioni di Test';
	@override String get purgeTestsBody => 'Queste Operazioni di Test e i loro QSO verranno eliminati definitivamente. Questa azione non può essere annullata.';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Più ${count} contatto di test che non appartiene ad alcuna operazione.',
		other: 'Più ${count} contatti di test che non appartengono ad alcuna operazione.',
	);
	@override String get purgeTestsAction => 'Elimina';
	@override String get syncAllTitle => 'Sostituire il log di questo dispositivo?';
	@override String syncAllBody({required Object qsos}) => 'SYNCALL salva in un backup e cancella ${qsos} da questo dispositivo, poi scarica di nuovo il log dell\'account dal server. Il backup resta nel database di questo dispositivo.';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} QSO non è ancora stato sincronizzato — il server non lo ha mai ricevuto e NON tornerà.',
		other: '${n} QSO non sono ancora stati sincronizzati — il server non li ha mai ricevuti e NON torneranno.',
	);
	@override String get syncAllAction => 'Cancella e Risincronizza';
	@override String get receivedPurgesTitle => 'Operazioni di Test Rimosse Altrove';
	@override String get receivedPurgesBody => 'Queste sono state eliminate come Operazioni di Test su un altro dispositivo. Rimuoverle anche qui? Verranno eliminate definitivamente insieme ai loro QSO, e questa azione non può essere annullata.';
	@override String get receivedPurgesAction => 'Rimuovi';
	@override late final _Translations$dialogs$callChange$it callChange = _Translations$dialogs$callChange$it._(_root);
}

// Path: operation
class _Translations$operation$it extends Translations$operation$en {
	_Translations$operation$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'Questa operazione è eliminata. Ripristinala per mettere a log o fare modifiche.';
	@override late final _Translations$operation$tabs$it tabs = _Translations$operation$tabs$it._(_root);
	@override late final _Translations$operation$positions$it positions = _Translations$operation$positions$it._(_root);
	@override String get deleteOperation => 'Elimina operazione';
	@override String get loggingControlsStale => 'I campi dell\'attività potrebbero non essere aggiornati — riapri l\'operazione per aggiornarli';
	@override String get scoringQsos => 'Calcolo del punteggio dei QSO';
	@override String get vfoKeysNoFrequency => 'Nessuna frequenza da cui sintonizzare — scrivine una, o connetti una radio';
	@override String get spotKeysNoneUp => 'Nessun altro spot più in alto in banda';
	@override String get spotKeysNoneDown => 'Nessun altro spot più in basso in banda';
	@override String get spotKeysNoMultUp => 'Nessun altro nuovo moltiplicatore più in alto in banda';
	@override String get spotKeysNoMultDown => 'Nessun altro nuovo moltiplicatore più in basso in banda';
	@override String get spotKeysWrappedUp => 'Si riparte dal limite inferiore della banda';
	@override String get spotKeysWrappedDown => 'Si riparte dal limite superiore della banda';
	@override String get generalOperation => 'Operazione Generale';
	@override late final _Translations$operation$lifecycle$it lifecycle = _Translations$operation$lifecycle$it._(_root);
	@override String titleFor({required Object value}) => 'per ${value}';
	@override String titleAt({required Object value}) => 'a ${value}';
	@override String segmentNow({required Object description}) => 'Adesso ${description}';
	@override String get testOperationSuffix => 'Test';
	@override late final _Translations$operation$menu$it menu = _Translations$operation$menu$it._(_root);
	@override late final _Translations$operation$layout$it layout = _Translations$operation$layout$it._(_root);
	@override late final _Translations$operation$export$it export = _Translations$operation$export$it._(_root);
	@override late final _Translations$operation$spots$it spots = _Translations$operation$spots$it._(_root);
	@override late final _Translations$operation$import$it import = _Translations$operation$import$it._(_root);
}

// Path: map
class _Translations$map$it extends Translations$map$en {
	_Translations$map$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$it outlineIssue = _Translations$map$outlineIssue$it._(_root);
	@override String get outlinesDisclaimer => 'I contorni sono solo indicativi. Verifica sempre per conto tuo!';
	@override String outlinesCredit({required Object sources}) => 'Contorni: ${sources}';
	@override String boundariesCredit({required Object sources}) => 'Confini: ${sources}';
	@override String facilitiesCredit({required Object sources}) => 'Strutture: ${sources}';
	@override String get fullCredits => 'Crediti completi dei dati';
	@override String get fewerCredits => 'Meno crediti';
	@override String get emptyState => 'Ancora nessuna posizione dei QSO.\nI QSO con locatore, stato o paese appariranno qui.';
	@override String get unavailable => 'La mappa non è disponibile al momento.';
	@override String qthPopupTitle({required Object grid}) => 'QTH: ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => 'Piatta';
	@override String get globe => 'Globo';
	@override String get zoomIn => 'Ingrandisci';
	@override String get zoomOut => 'Riduci';
	@override String get resetNorth => 'Riporta il nord in alto';
	@override late final _Translations$map$postcard$it postcard = _Translations$map$postcard$it._(_root);
}

// Path: mapsView
class _Translations$mapsView$it extends Translations$mapsView$en {
	_Translations$mapsView$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mappe';
	@override String get searchHint => 'Cerca parchi, vette e altro';
	@override String get activities => 'Attività';
	@override String get layers => 'Livelli';
	@override String get baseMap => 'Mappa di base';
	@override String get satellite => 'Satellite (Esri)';
	@override String get facilities => 'Strutture dei parchi';
	@override String get boundaries => 'Confini';
	@override String get currentLocation => 'Posizione attuale';
	@override String noMatches({required Object text}) => 'Nessun risultato per “${text}”';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} Referenza a ${where}',
		other: '${count} Referenze a ${where}',
	);
	@override String get startOperation => 'Inizia un\'operazione con queste referenze';
}

// Path: activitiesView
class _Translations$activitiesView$it extends Translations$activitiesView$en {
	_Translations$activitiesView$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Attività';
	@override String get activitiesCountZero => 'Nessuna Attività Selezionata';
	@override String get activitiesCountOne => '1 Attività';
	@override String activitiesCountOther({required Object count}) => '${count} Attività';
	@override String get empty => 'Ancora nessuna attività — usa Suggerimenti & Ricerca qui sotto per aggiungerne una';
	@override String get removeActivity => 'Rimuovi';
	@override String openReferenceLink({required Object name}) => 'Apri ${name}';
	@override String get editActivity => 'Modifica attività';
	@override String get chooseLocation => 'Scegli in quale delle sue posizioni ti trovi';
	@override String changeLocation({required Object location}) => 'In ${location}. Cambia posizione';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${location} (su ${count} posizione)',
		other: '${location} (su ${count} posizioni)',
	);
	@override String get manageExtensions => 'Gestisci Estensioni';
	@override String get manage => 'Gestisci';
	@override String activitiesTitle1({required Object first}) => 'Tipi di Attività: ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'Tipi di Attività: ${first} e ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'Tipi di Attività: ${first}, ${second} e ${more} altri';
	@override String get reference => 'Referenza';
	@override String get invalidReference => 'Non valida';
	@override String get duplicateReference => 'Già aggiunta';
	@override late final _Translations$activitiesView$gpsOrReference$it gpsOrReference = _Translations$activitiesView$gpsOrReference$it._(_root);
	@override String get searchHint => 'Cerca per nome, referenza o altro…';
	@override String get noSuggestions => 'Nessun risultato';
	@override String get noSuggestionsHint => 'Cerca sopra per nome o numero di referenza';
	@override String get noSuggestionsExample => '(per esempio \'trail\' o \'4556\')';
	@override String get allOptions => 'Tipi di Attività';
	@override String get determiningLocation => 'Rilevamento della posizione attuale…\nIn attesa del fix GPS per trovare le referenze nei dintorni';
	@override String get locationUnavailableTitle => 'Dati di posizione non disponibili';
	@override String get locationDeniedTitle => 'Autorizzazione alla posizione negata';
	@override String get locationBlockedTitle => 'Autorizzazione alla posizione bloccata';
	@override String get noNearbyReason => 'Impossibile determinare le referenze nei dintorni';
	@override String locationManualHint({required Object icon}) => 'Tocca ${icon} per inserire manualmente la tua posizione,\no cerca semplicemente le referenze per nome';
	@override String get locationGrantAction => 'Consenti l\'accesso alla posizione';
	@override String get locationSettingsAction => 'Apri Impostazioni';
	@override String get locationSettingsUnavailable => 'Consenti l\'accesso alla posizione nelle impostazioni di sistema';
	@override String get locationGrantRefused => 'Ancora nessuna posizione — il sistema ha detto di nuovo no';
	@override String get searchUnavailableTitle => 'Ricerca attività non disponibile';
	@override String get searchUnavailableReason => 'Un\'estensione di attività non è riuscita a rispondere alla ricerca. Riprova tra un momento.';
	@override String get emptySheet => 'Usa suggerimenti & ricerca qui sotto per aggiungerne una';
	@override String get exports => 'Esportazioni';
	@override String get exportLogs => 'Esporta Log';
	@override String get tools => 'Strumenti';
	@override String get toolsTitle => 'Strumenti dell\'Operazione';
	@override String get operationDetails => 'Dettagli dell\'Operazione';
	@override String get share => 'Condividi';
	@override String get shareOperation => 'Condividi Operazione…';
	@override String get sharingOperation => 'Condivisione…';
	@override String get sharedOperation => 'Operazione Condivisa';
	@override String get operatorTitle => 'Operatore';
	@override String get joinCode => 'Codice di Invito';
	@override String get joinCodeHint => 'Altri possono unirsi a questa operazione usando questo codice';
	@override String get joinCodeNotSynced => 'Non ancora sincronizzato';
	@override String get joinCodeWaiting => 'Il codice arriva quando questo dispositivo si sincronizza.';
	@override String get newJoinCode => 'Nuovo Codice';
	@override String get copyJoinCode => 'Copia codice';
	@override String get copiedJoinCode => 'Codice di invito copiato';
	@override String get sharingAutoAdmit => 'Accetta tutte le nuove richieste come “visualizzatore”';
	@override String get sharingAutoAdmitOn => 'Chiunque abbia il codice di invito viene aggiunto come “visualizzatore”, senza chiedere';
	@override String get sharingAutoAdmitOff => 'Ogni membro deve essere approvato manualmente';
	@override String get shareFailed => 'Impossibile condividere questa operazione';
	@override String get sharingRequests => 'Richieste';
	@override String get sharingMembers => 'Membri';
	@override String get sharingRemoved => 'Rimossi';
	@override String sharingDevice({required Object id}) => 'Dispositivo #${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'Dispositivo #${id} - ${name}';
	@override String get sharingViewer => 'Visualizzatore';
	@override String get sharingLogger => 'Logger';
	@override String get sharingEditor => 'Editor';
	@override String get sharingManager => 'Gestore';
	@override String get sharingDecline => 'Rifiuta';
	@override String get sharingRemove => 'Rimuovi';
	@override String get sharingLetBackIn => 'Riammetti';
	@override String get sharingRefusedTitle => 'Membro non cambiato';
	@override String get sharingRefusedText => 'Un\'altra decisione su questo membro è arrivata prima.';
	@override String get archive => 'Archivia';
	@override String get deleteOperation => 'Elimina Operazione';
	@override String get undeleteOperation => 'Ripristina Operazione';
	@override String get alreadySelected => 'Già selezionata';
	@override String get selected => 'Selezionata';
	@override String pickPosition({required Object index, required Object count}) => '${index} di ${count}';
	@override String get previousPick => 'Risultato precedente';
	@override String get nextPick => 'Risultato successivo';
	@override String get retiredReference => 'Ritirata';
	@override String enableExtension({required Object name}) => 'Abilita ${name}';
	@override String get enableExtensionHint => 'Questa estensione corrisponde alla ricerca, ma al momento non è abilitata';
	@override String get enableExtensionForRefHint => 'Questa estensione gestisce una delle referenze di questa operazione, ma al momento non è abilitata';
	@override String extensionNotRunning({required Object name}) => '${name} non è in esecuzione';
	@override String get extensionNotRunningHint => 'Questa estensione è stata disabilitata, apri Impostazioni Estensioni per maggiori informazioni';
	@override String installExtension({required Object name}) => 'Installa ${name}';
	@override String get installExtensionHint => 'Questa estensione corrisponde alla ricerca, ma non è installata';
	@override String get onlyCatalogMatches => 'Nessun risultato\nAlcune estensioni nel catalogo potrebbero avere risultati.\nInstallale in Tipi di Attività qui sotto.';
	@override String get setupUnavailable => 'Impossibile caricare la configurazione di questa attività — riprova da Gestisci';
	@override String get controlsUnavailableTitle => 'Controlli delle attività non disponibili';
	@override String get controlsUnavailableReason => 'Le tue referenze sono al sicuro, ma al momento non è possibile modificarle.';
	@override String get controlsUnavailableRetry => 'Riprova';
	@override String get onlyDisabledMatches => 'Nessun risultato\nAlcune estensioni disponibili potrebbero avere risultati.\nAbilitale in Tipi di Attività qui sotto.';
	@override String get onlyNotRunningMatches => 'Nessun risultato\nAlcune estensioni che potrebbero avere risultati non sono in esecuzione.\nVedi Tipi di Attività qui sotto.';
	@override String get mapToggle => 'Mappa';
	@override String get searchToggle => 'Cerca';
	@override String get addToOperation => 'Aggiungi all\'Operazione';
	@override String get addToOperationShort => 'Aggiungi all\'Op.';
	@override String get mapEmptyState => 'Nessun risultato da mostrare sulla mappa';
	@override String get mapEmptyStateHint => 'Torna all\'elenco, o cerca qualcos\'altro';
	@override String get integrations => 'Integrazioni';
}

// Path: loggingControls
class _Translations$loggingControls$it extends Translations$loggingControls$en {
	_Translations$loggingControls$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => 'Ora (UTC)';
	@override String get timeInvalid => 'Ora non valida: scrivila come 0802 o 08:02';
	@override String get dateInvalid => 'Data non valida: scrivila come 2026-12-12 o 20261212';
	@override String get date => 'Data';
	@override String get now => 'Adesso';
	@override String get manualTimeSettings => 'Ora Manuale';
	@override String get manualTimeIncrement => 'Incremento per QSO';
	@override String get manualTimeIncrementNone => 'Nessuno';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} minuto',
		other: '${count} minuti',
	);
	@override String get frequency => 'Frequenza';
	@override String get mode => 'Modo';
	@override String get theirCall => 'Nominativo';
	@override String get noteField => 'Nota';
	@override String get todoField => 'Da fare';
	@override String get sent => 'Inviato';
	@override String get rcvd => 'Ricev';
	@override String get more => 'Altro';
	@override String get revert => 'Ripristina';
	@override String get undoDelete => 'Annulla eliminazione';
	@override String get restore => 'Ripristina';
	@override String get wipe => 'Cancella';
	@override String get undo => 'Annulla';
	@override String get pendingDeleteTapWarning => 'Tocca ancora una volta il cestino per eliminare questo QSO';
	@override String get pendingDeleteClickWarning => 'Fai clic ancora una volta sul cestino per eliminare questo QSO';
	@override String get deletedQsoWarning => 'QSO eliminato';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'Tocca ancora una volta il cestino per eliminare questo ${kind}';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'Fai clic ancora una volta sul cestino per eliminare questo ${kind}';
	@override String deletedEventWarning({required Object kind}) => '${kind} eliminato';
	@override String get timeControl => 'Ora';
	@override String get radioControl => 'Radio';
	@override String get powerControl => 'Potenza';
	@override String get notesControl => 'Note';
	@override String get operatorControl => 'Operatore';
	@override String get operatorField => 'Operatore';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} nominativo',
		other: '${count} nominativi',
	);
	@override String get editStationCalls => 'Modifica elenco';
	@override String get stationCallsTitle => 'Nominativi di Stazione';
	@override String get stationCallsHint => 'I nominativi aggiunti qui valgono dal prossimo contatto in poi. Un nominativo rimosso qui mantiene i contatti già messi a log con esso.';
	@override String get stationCallsAdd => 'Aggiungi un nominativo';
	@override String get stationCallsAddButton => 'Aggiungi';
	@override String stationCallsRemove({required Object call}) => 'Rimuovi ${call}';
	@override String stationSaveFailed({required Object error}) => 'Impossibile cambiare l\'operatore o i nominativi di stazione: ${error}';
	@override String get power => 'Potenza';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'Controlli di Logging';
	@override String get spottingControl => 'Spotting';
	@override String get spottingSelfControl => 'Auto-spot';
	@override String spotSelfAt({required Object freq}) => 'Auto-spot a ${freq}';
	@override String spotOtherAt({required Object call, required Object freq}) => 'Spot ${call} a ${freq}';
	@override String spotTooLate({required Object call}) => 'Troppo tardi per spottare ${call}';
	@override String get spotNoFreq => 'Prima imposta una frequenza per lo spot';
	@override String get selfSpotDisabled => 'Auto-spot disabilitato';
	@override String get spotComment => 'Commento';
	@override String get spottingAutoControl => 'Re-spot automatico';
	@override String spotAutoEvery({required Object minutes}) => 'Re-invia uno spot ogni ${minutes} min';
	@override String spotAutoNext({required Object time}) => 'Auto tra ${time}. Fermare?';
	@override String spotAutoInMinutes({required Object minutes}) => 'Auto tra ${minutes}m';
	@override String spotAutoInSeconds({required Object seconds}) => 'Auto tra ${seconds}s';
	@override String spotAutoInCount({required Object seconds}) => 'Auto tra ${seconds}';
	@override String get spotAutoNotStarted => 'Re-spot automatico non avviato: lo spot non è andato a buon fine';
	@override String get spotAutoMoved => 'Re-spot automatico non avviato: la frequenza è cambiata durante lo spot';
	@override String get spotAutoStopped => 'Re-spot automatico fermato';
	@override String get spotAutoLeftFreq => 'Re-spot automatico fermato: la frequenza è cambiata';
	@override String get spotAutoNoFreq => 'Re-spot automatico fermato: la radio non indica alcuna frequenza';
	@override String get spotBusy => 'Invio di un altro spot ancora in corso';
	@override String get bandOrFreqRequired => 'Imposta una frequenza o una banda prima di mettere a log';
	@override String get modeRequired => 'Scegli un modo prima di mettere a log';
	@override String get localSpotNeedsFrequency => 'Uno spot locale richiede una frequenza';
	@override String get localSpotNeedsLiveTime => 'Gli spots locali si fanno solo con l\'ora in tempo reale';
	@override String get localSpotsOff => 'Gli spots locali sono disattivati in Impostazioni › Spotting';
	@override String incompleteExchange({required Object fields}) => 'Compila ${fields}, o metti un ? dove non hai copiato';
	@override String incompleteExchangeShift({required Object fields}) => 'Compila ${fields}, o metti un ? dove non hai copiato. Shift+Invio lo mette a log così com\'è';
	@override String get missingBand => 'Nessuna Banda';
	@override String get missingMode => 'Nessun Modo';
	@override String saveFailed({required Object error}) => 'Impossibile salvare: ${error}';
	@override String deleteFailed({required Object error}) => 'Impossibile eliminare: ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call} non messo a log. ${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call} non messo a log';
	@override String get slideNoCall => 'Spot non messo a log: non ha un nominativo';
	@override String get slideEditOpen => 'Un contatto è aperto in modifica';
	@override String get slideEntryInProgress => 'Il pannello di logging ha un inserimento in corso';
	@override late final _Translations$loggingControls$info$it info = _Translations$loggingControls$info$it._(_root);
}

// Path: formChrome
class _Translations$formChrome$it extends Translations$formChrome$en {
	_Translations$formChrome$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get untitled => '(senza titolo)';
	@override String get showMore => 'Mostra altro';
	@override String get showAll => 'Mostra tutto';
	@override String get showFewer => 'Mostra meno';
	@override String get defaults => 'Predefiniti';
	@override String get search => 'Cerca';
	@override String get clear => 'Cancella';
	@override String get openPage => 'Apri pagina';
	@override String get connected => 'Connesso';
	@override String get notConnected => 'Non Connesso';
	@override String get manage => 'Gestisci';
	@override String get connect => 'Connetti';
	@override String get formTitle => 'Modulo';
	@override String addItem({required Object label}) => 'Aggiungi ${label}';
	@override String editItem({required Object label}) => 'Modifica ${label}';
	@override String multiselectStatus({required Object shown, required Object total, required Object selected}) => '${shown} di ${total} visualizzati (${selected} selezionati)';
	@override String validationError({required Object error}) => 'Errore di validazione: ${error}';
	@override String transformationError({required Object error}) => 'Errore di trasformazione: ${error}';
	@override String get notANumber => 'Non è un numero';
	@override String actionError({required Object error}) => 'Errore: ${error}';
	@override String get removeItem => 'Elimina';
	@override String deleteItemTitle({required Object name}) => 'Eliminare ${name}?';
	@override String get storageUnavailable => 'Credenziali non disponibili';
	@override String get notSaved => 'Non salvato: impossibile memorizzare questa modifica';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$it extends Translations$qsoEditForm$en {
	_Translations$qsoEditForm$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modifica QSO';
	@override String get operatorCall => 'Operatore';
	@override String get position => 'Postazione';
	@override String get ourGrid => 'Nostro locatore';
	@override String get theirName => 'Nome';
	@override String get theirGrid => 'Locatore';
	@override String get theirState => 'Stato';
	@override String get band => 'Banda';
	@override String get notes => 'Note';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => 'Le loro informazioni';
	@override String get sectionOur => 'Le nostre informazioni';
	@override String get sectionNotes => 'Note';
	@override String get theirCity => 'Città';
	@override String get theirCounty => 'Contea';
	@override String get theirEntity => 'Entità';
	@override String get theirCqZone => 'Zona CQ';
	@override String get theirItuZone => 'Zona ITU';
	@override String get theirArrlSection => 'Sezione ARRL';
	@override String get theirLat => 'Latitudine';
	@override String get theirLon => 'Longitudine';
	@override String get theirPower => 'Loro potenza';
}

// Path: qsoList
class _Translations$qsoList$it extends Translations$qsoList$en {
	_Translations$qsoList$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Ancora nessun QSO — lavora qualcuno!';
	@override String get bandOrModeWarning => 'Per favore assicurati che banda e modo siano corretti';
	@override String get today => 'Oggi';
	@override String get yesterday => 'Ieri';
	@override String get tomorrow => 'Domani';
	@override late final _Translations$qsoList$find$it find = _Translations$qsoList$find$it._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$it extends Translations$loggingPanel$en {
	_Translations$loggingPanel$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get stats => 'Statistiche dell\'Operazione';
	@override String get scoring => 'Punteggio';
	@override String get duplicates => 'Duplicati';
}

// Path: fyi
class _Translations$fyi$it extends Translations$fyi$en {
	_Translations$fyi$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'ROS alto ${swr}';
	@override String swrWarning({required Object swr}) => 'ROS ${swr}';
	@override String respotIn({required Object seconds}) => 'Re-spot tra ${seconds} s';
	@override String spottedBy({required Object spotter}) => 'Spottato da ${spotter}';
	@override String spottedByOn({required Object spotter, required Object freq}) => 'Spottato da ${spotter} su ${freq}';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$it extends Translations$callInfo$en {
	_Translations$callInfo$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => 'Mostra Immagine';
	@override String loadPhotoFrom({required Object host}) => 'Carica foto da ${host}';
	@override String get imageUnavailable => 'Foto non disponibile';
	@override String get photo => 'Foto';
	@override String get notes => 'Note';
	@override String distanceTo({required Object distance}) => '${distance} verso';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) verso';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) verso';
	@override String distanceAway({required Object distance}) => '${distance} distante';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) distante';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) distante';
	@override String get awayPortable => 'Portatile';
	@override String get awayMobile => 'Mobile';
	@override String get awayMaritimeMobile => 'Mobile Marittimo';
	@override String get awayAeronauticalMobile => 'Mobile Aeronautico';
	@override String get awayParachuteMobile => 'Mobile in Paracadute';
	@override String withAway({required Object place, required Object away}) => '${place} (${away})';
	@override String get thisOpCountOne => '1 QSO in questa operazione';
	@override String thisOpCountOther({required Object count}) => '${count} QSO in questa operazione';
	@override String get otherOpsCountOne => '1 QSO in altre operazioni';
	@override String otherOpsCountOther({required Object count}) => '${count} QSO in altre operazioni';
	@override String andMore({required Object count}) => '… e ${count} altri';
	@override String withCall({required Object call}) => 'con ${call}';
	@override String fromOperation({required Object where}) => 'da ${where}';
	@override late final _Translations$callInfo$history$it history = _Translations$callInfo$history$it._(_root);
}

// Path: settings
class _Translations$settings$it extends Translations$settings$en {
	_Translations$settings$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Impostazioni';
	@override String get language => 'Lingua';
	@override String languageSystem({required Object language}) => 'Segui le impostazioni di sistema (${language})';
	@override late final _Translations$settings$theme$it theme = _Translations$settings$theme$it._(_root);
	@override late final _Translations$settings$themeDescription$it themeDescription = _Translations$settings$themeDescription$it._(_root);
	@override String get fontScale => 'Dimensione del Carattere';
	@override late final _Translations$settings$fontScaleOpts$it fontScaleOpts = _Translations$settings$fontScaleOpts$it._(_root);
	@override late final _Translations$settings$keepDeviceAwake$it keepDeviceAwake = _Translations$settings$keepDeviceAwake$it._(_root);
	@override String get layoutDensity => 'Densità del Layout';
	@override late final _Translations$settings$layoutDensityOpts$it layoutDensityOpts = _Translations$settings$layoutDensityOpts$it._(_root);
	@override String layoutDensityClamped({required Object effective}) => 'la finestra è troppo bassa, viene usata ${effective}';
	@override String get layoutDensityAtLimit => 'al limite';
	@override String get distanceUnits => 'Unità di Distanza';
	@override late final _Translations$settings$distanceUnitsOpts$it distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$it._(_root);
	@override String get userInterface => 'Interfaccia Utente';
	@override late final _Translations$settings$logging$it logging = _Translations$settings$logging$it._(_root);
	@override late final _Translations$settings$catServer$it catServer = _Translations$settings$catServer$it._(_root);
	@override late final _Translations$settings$cluster$it cluster = _Translations$settings$cluster$it._(_root);
	@override late final _Translations$settings$spotting$it spotting = _Translations$settings$spotting$it._(_root);
	@override late final _Translations$settings$radio$it radio = _Translations$settings$radio$it._(_root);
	@override late final _Translations$settings$help$it help = _Translations$settings$help$it._(_root);
	@override late final _Translations$settings$exports$it exports = _Translations$settings$exports$it._(_root);
	@override late final _Translations$settings$assistants$it assistants = _Translations$settings$assistants$it._(_root);
	@override late final _Translations$settings$agentLink$it agentLink = _Translations$settings$agentLink$it._(_root);
	@override late final _Translations$settings$extensionSections$it extensionSections = _Translations$settings$extensionSections$it._(_root);
	@override late final _Translations$settings$map$it map = _Translations$settings$map$it._(_root);
	@override late final _Translations$settings$integrations$it integrations = _Translations$settings$integrations$it._(_root);
	@override late final _Translations$settings$linkSenders$it linkSenders = _Translations$settings$linkSenders$it._(_root);
	@override late final _Translations$settings$privacy$it privacy = _Translations$settings$privacy$it._(_root);
	@override String get operatorCall => 'Nominativo Operatore';
	@override late final _Translations$settings$sync$it sync = _Translations$settings$sync$it._(_root);
	@override late final _Translations$settings$peers$it peers = _Translations$settings$peers$it._(_root);
	@override String get developerMode => 'Modalità Sviluppatore';
	@override late final _Translations$settings$supporter$it supporter = _Translations$settings$supporter$it._(_root);
	@override late final _Translations$settings$syncPanel$it syncPanel = _Translations$settings$syncPanel$it._(_root);
	@override late final _Translations$settings$accounts$it accounts = _Translations$settings$accounts$it._(_root);
	@override late final _Translations$settings$station$it station = _Translations$settings$station$it._(_root);
	@override late final _Translations$settings$offlineData$it offlineData = _Translations$settings$offlineData$it._(_root);
	@override late final _Translations$settings$profiles$it profiles = _Translations$settings$profiles$it._(_root);
	@override late final _Translations$settings$search$it search = _Translations$settings$search$it._(_root);
	@override late final _Translations$settings$developer$it developer = _Translations$settings$developer$it._(_root);
	@override late final _Translations$settings$about$it about = _Translations$settings$about$it._(_root);
	@override late final _Translations$settings$credits$it credits = _Translations$settings$credits$it._(_root);
	@override late final _Translations$settings$panels$it panels = _Translations$settings$panels$it._(_root);
	@override String get showMoreSettings => 'Mostra altre impostazioni';
	@override String get gridPrecision => 'Precisione del Locatore';
	@override late final _Translations$settings$gridPrecisionOpts$it gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$it._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$it gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$it._(_root);
	@override late final _Translations$settings$systemLists$it systemLists = _Translations$settings$systemLists$it._(_root);
}

// Path: commands
class _Translations$commands$it extends Translations$commands$en {
	_Translations$commands$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => 'Prima abilita la sincronizzazione nelle Impostazioni.';
	@override String get fullResyncStarted => 'Risincronizzazione completa avviata — prima è stato fatto un backup dei dati locali.';
	@override String noDataFilesMatched({required Object target}) => 'Nessun file di dati corrisponde a "${target}".';
	@override String reloadFailed({required Object error}) => 'Ricaricamento fallito: ${error}';
	@override String get reloadingAll => 'Ricaricamento di tutti i file di dati…';
	@override String reloadingTarget({required Object target}) => 'Ricaricamento dei file di dati ${target}…';
	@override String get updatingAllDataFiles => 'Controllo aggiornamenti per tutti i file di dati…';
	@override String updatingDataFiles({required Object names}) => 'Controllo aggiornamenti per ${names}…';
	@override String updateDataFilesFailed({required Object error}) => 'Aggiornamento fallito: ${error}';
	@override String get appUpdatesNotChecked => 'Questa build non controlla gli aggiornamenti';
	@override String get appUpToDate => 'L\'app è aggiornata';
	@override String get appUpdateCheckFailed => 'Impossibile controllare gli aggiornamenti dell\'app';
	@override String get appUpdateNotOpened => 'È disponibile un aggiornamento, ma la sua pagina dello store non si è aperta';
	@override String get noCatalogExtensions => 'Nessuna estensione installata dal catalogo';
	@override String get extensionCheckFailed => 'Impossibile raggiungere il catalogo delle estensioni';
	@override String get extensionCheckUnderWay => 'Controllo del catalogo delle estensioni già in corso — riprova tra un momento';
	@override String get extensionsUpToDate => 'Le estensioni sono aggiornate';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Un\'estensione installata è stata sostituita — vedi il suo avviso',
		other: '${count} estensioni installate sono state sostituite — vedi i loro avvisi',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} aggiornamento di estensioni trovato',
		other: '${count} aggiornamenti di estensioni trovati',
	);
	@override String unknownExperiment({required Object token}) => 'Esperimento sconosciuto "${token}"';
	@override String experimentEnabled({required Object name}) => '${name} abilitato';
	@override String experimentDisabled({required Object name}) => '${name} disabilitato';
	@override String get sentryTestSent => 'Segnalazione di errore di prova inviata a Sentry';
	@override String get idleMetricsEnabled => 'Metriche di inattività abilitate nella barra di stato';
	@override String get idleMetricsDisabled => 'Metriche di inattività disabilitate';
	@override String get sentryTestLocalOnly => 'Sentry è disabilitato in questa build — errore di prova scritto solo nel log locale';
	@override String get noOperationOpen => 'Quel comando richiede un\'operazione aperta';
	@override String get notInChasing => 'Caccia registra al di fuori di qualsiasi operazione, quindi quel comando non ha nulla da cambiare';
	@override String get operatorNotInChasing => 'Caccia registra al di fuori di qualsiasi operazione: imposta il suo operatore in Stazione di Caccia';
	@override String unknownSegmentKind({required Object kind}) => 'Non so come marcare un \'${kind}\'';
	@override String goUnavailable({required Object place}) => '${place} non è attivo in questa app';
	@override String goUnknown({required Object to}) => 'Non so come andare a \'${to}\'';
	@override String get goBlocked => 'Prima chiudi la finestra di dialogo aperta';
	@override String get operationAlreadyStarted => 'Questa operazione ha già un marcatore di inizio';
	@override String get couldNotOpenLocation => 'Pausa aggiunta, ma impossibile aprire la schermata della posizione';
	@override String get noTestOperations => 'Nessuna Operazione di Test da eliminare';
	@override String get purgeTestsUnavailable => 'PURGETESTS deve mostrare una finestra di dialogo di conferma, che qui non è disponibile';
	@override String get syncAllUnavailable => 'SYNCALL deve mostrare una finestra di dialogo di conferma, che qui non è disponibile';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Eliminata ${count} Operazione di Test',
		other: 'Eliminate ${count} Operazioni di Test',
	);
	@override String purgeTestsSomeFailed({required Object purged, required Object total}) => 'Eliminate ${purged} di ${total} Operazioni di Test — le altre sono fallite; riprova PURGETESTS';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Eliminato ${count} contatto di test senza operazione',
		other: 'Eliminati ${count} contatti di test senza operazione',
	);
	@override String get purgeTestsContactsFailed => 'Operazioni di Test eliminate, ma l\'eliminazione dei contatti di test senza operazione è fallita; riprova PURGETESTS';
	@override String get purgeTestsNothingToDo => 'Non è stato eliminato nulla';
	@override String receivedPurgesSomeFailed({required Object removed, required Object total}) => 'Rimosse ${removed} di ${total} Operazioni di Test — le altre sono fallite; riprova con Rivedi';
	@override String get receivedPurgesFailed => 'Impossibile rimuovere quelle Operazioni di Test — riprova con Rivedi';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} Operazione di Test è stata rimossa su un altro dispositivo',
		other: '${count} Operazioni di Test sono state rimosse su un altro dispositivo',
	);
	@override String get receivedPurgesReview => 'Rivedi';
	@override String get settingOn => 'On';
	@override String get settingOff => 'Off';
	@override String get settingEmpty => '(vuoto)';
	@override String get settingSecretSet => '(impostato)';
	@override String get settingSecretUnset => '(non impostato)';
	@override String settingSelectedCount({required Object count}) => '${count} selezionati';
	@override String get settingExpectsOnOff => 'on o off';
	@override String settingExpectsOneOf({required Object choices}) => 'uno tra: ${choices}';
	@override String get settingExpectsNumber => 'un numero';
	@override String settingVanished({required Object label}) => '“${label}” non è più disponibile';
	@override String get noCwKeyer => 'Nessuna radio connessa può manipolare in CW';
	@override String get noKeyer => 'Nessuna radio connessa può manipolare in CW o riprodurre memorie vocali';
	@override String get keyerNeedsOperation => 'Apri un\'operazione per usare il keyer CW';
	@override String get esmExperimentOff => 'Invio Trasmette i Messaggi è disattivato — attivalo con EXP ESM';
	@override String cwSending({required Object text}) => 'Trasmissione CW: ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'Messaggio CW F${n}: ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'Il messaggio CW F${n} non è stato trasmesso: le estensioni non sono pronte';
	@override String voiceMessageError({required Object n, required Object error}) => 'Messaggio in fonia M${n}: ${error}';
	@override String get voiceMessageNotRendered => 'le estensioni non sono pronte';
	@override String so2rRadioCannotKey({required Object radio}) => 'Nulla trasmesso: la Radio ${radio} non può trasmetterlo';
	@override String opStyleUnknown({required Object opStyle}) => 'Non è uno stile operativo: ${opStyle}';
	@override String get opStyleTrackingOff => 'Il tracciamento Run/S&P è disattivato — attivalo in Impostazioni › Logging';
	@override String get opStyleNeedsOperation => 'Apri un\'operazione per impostare Run o S&P';
	@override String get so2rNoRadioB => 'Nulla trasmesso: scegli una Radio B in Configurazione Stazione per trasmettere da questo set';
	@override String get swapExperimentOff => 'SO2R è disattivato — attivalo con EXP SO2R';
	@override String get swapNeedsOperation => 'Apri un\'operazione per scambiare le radio';
	@override String get swapNoRadioB => 'Nulla scambiato: scegli una Radio B in Configurazione Stazione';
	@override String get swapEditing => 'Nulla scambiato: prima finisci di modificare il contatto';
	@override String swapOnAir({required Object radio}) => 'Nulla scambiato: la Radio ${radio} è in aria';
	@override String swapKeyerBusy({required Object radio}) => 'Nulla scambiato: la Radio ${radio} ha messaggi in corso o in attesa';
	@override String get swapLocked => 'Nulla scambiato: questa operazione non può accettare modifiche in questo momento';
	@override String get swapDone => 'Radio A e B scambiate';
	@override String swapNotConnected({required Object radio}) => 'Scambiate, ma la Radio ${radio} non è connessa e non si è spostata';
	@override String get swapNoneConnected => 'Scambiate, ma nessuna delle due radio è connessa, quindi nessuna si è spostata';
	@override String get swapSplitDone => 'A e B scambiati';
	@override String get swapSplitOnAir => 'Nulla scambiato: la radio è in aria';
	@override String get swapNothing => 'Nulla da scambiare: lo split è disattivato';
	@override String settingNotStored({required Object label}) => '“${label}” non ha accettato quel valore';
}

// Path: commandDialog
class _Translations$commandDialog$it extends Translations$commandDialog$en {
	_Translations$commandDialog$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Cerca nominativi o digita un comando';
	@override String noResults({required Object text}) => 'Nessun risultato per “${text}”';
	@override String get sectionCommands => 'Comandi';
	@override String get sectionGoTo => 'Vai a';
	@override String get sectionOperations => 'Operazioni';
	@override String get goHome => 'Home';
	@override String get goSettings => 'Impostazioni';
	@override String get goNewOperation => 'Nuova operazione';
	@override String get sectionSuggestions => 'Prova';
	@override String get lookingUp => 'Ricerca del nominativo…';
	@override String get blockedByPane => 'Impossibile usare i comandi mentre è aperto un pannello o una finestra di dialogo';
}

// Path: sets
class _Translations$sets$it extends Translations$sets$en {
	_Translations$sets$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Nuova Cartella';
	@override String get deleteFolder => 'Elimina Cartella';
	@override String deleteFolderConfirm({required Object name}) => 'Eliminare la cartella ${name}? Il suo contenuto sale di un livello.';
	@override String get rename => 'Rinomina';
	@override String get duplicate => 'Duplica';
	@override String duplicateName({required Object name}) => 'Copia di ${name}';
	@override String duplicateFailed({required Object name, required Object error}) => 'Impossibile duplicare ${name}: ${error}';
	@override String get moveTo => 'Sposta in…';
	@override String moveTitle({required Object name}) => 'Sposta ${name} in';
	@override String get topLevel => 'Livello principale';
	@override String get export => 'Esporta…';
	@override String get import => 'Importa…';
	@override String get delete => 'Elimina…';
	@override String get deleteSet => 'Elimina Set';
	@override String deleteConfirm({required Object name}) => 'Eliminare ${name}? Questa azione non può essere annullata.';
	@override String deleteFailed({required Object name, required Object error}) => 'Impossibile eliminare ${name}: ${error}';
	@override String get inUse => 'In uso';
	@override String actions({required Object name}) => 'Azioni per ${name}';
	@override String get empty => 'Cartella vuota';
	@override String exported({required Object location}) => 'Salvato in ${location}';
	@override String exportedNamed({required Object names}) => 'Salvato: ${names}';
	@override String exportFailed({required Object error}) => 'Impossibile esportare: ${error}';
	@override String importPickerFailed({required Object error}) => 'Impossibile aprire il file: ${error}';
	@override String importFailed({required Object filename, required Object error}) => 'Impossibile importare ${filename}: ${error}';
	@override String imported({required Object name}) => 'Importato ${name}';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} non è un set che questa app può leggere: ${problem}';
	@override String get problemUnreadable => 'non è un file di set';
	@override String get problemWrongKind => 'contiene un altro tipo di set';
	@override String get problemNewerVersion => 'è stato scritto da una versione più recente dell\'app';
	@override String get problemMalformed => 'alcune sue parti sono danneggiate';
	@override String get extensionsFolder => 'Estensioni';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name} proviene dall\'estensione ${extension}.\nPer apportare modifiche, duplicalo in ${manage} e usa la copia.';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Importato ${name}, con ${n} problema',
		other: 'Importato ${name}, con ${n} problemi',
	);
	@override String get problems => 'Problemi…';
	@override String problemsTitle({required Object name}) => 'Problemi in ${name}';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} problema',
		other: '${n} problemi',
	);
}

// Path: themes
class _Translations$themes$it extends Translations$themes$en {
	_Translations$themes$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get label => 'Tema Colori';
	@override String get title => 'Temi';
	@override String get manage => 'Gestisci Temi…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'Il Mio Tema';
	@override String get fileLabel => 'Tema Ham2K';
	@override String get fileStem => 'Tema';
	@override String get missing => 'Questo tema non è su questo dispositivo';
	@override late final _Translations$themes$modeFixed$it modeFixed = _Translations$themes$modeFixed$it._(_root);
	@override String get replaceTitle => 'Sostituisci Tema';
	@override String replaceText({required Object name}) => 'Hai già ${name}. Sostituirlo con questo file, o tenerli entrambi?';
	@override String get replace => 'Sostituisci';
	@override String get keepBoth => 'Tieni Entrambi';
	@override String get allLayouts => 'Tema Colori per Tutti i Layout';
	@override String get overrideOption => 'Personalizza…';
	@override String get overrideEdit => 'Modifica Personalizzazione…';
	@override String overrideTitle({required Object name}) => 'Personalizzazione del Tema di ${name}';
	@override String get overrideColors => 'Colori';
	@override String get overrideColorsHelp => 'Imposta i colori e regolali come fa un file di tema, in aggiunta al tema e alla modalità scelti sopra.';
	@override String get overrideUnreadable => 'Da questo testo non è possibile leggere una personalizzazione.';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$it extends Translations$keyboardShortcuts$en {
	_Translations$keyboardShortcuts$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Scorciatoie da Tastiera';
	@override String get description => 'Personalizza le assegnazioni dei tasti';
	@override String get search => 'Cerca comandi e tasti';
	@override late final _Translations$keyboardShortcuts$sets$it sets = _Translations$keyboardShortcuts$sets$it._(_root);
	@override String get resetAll => 'Ripristina Tutto';
	@override String get resetAllTitle => 'Ripristinare tutte le scorciatoie?';
	@override String get resetAllBody => 'Ogni comando torna ai suoi tasti predefiniti, e i tasti assegnati ai comandi digitati vengono rimossi.';
	@override String get resetAllKeepsMidi => 'I comandi mantengono i controlli MIDI a loro assegnati.';
	@override String get reset => 'Ripristina';
	@override String get noKey => 'Nessun tasto';
	@override String get changed => 'Modificata';
	@override String conflict({required Object keys, required Object commands}) => '${keys} è assegnato anche a ${commands}';
	@override String get groupApp => 'App';
	@override String get groupKeying => 'Manipolazione';
	@override String get groupStation => 'Stazione';
	@override String get groupLogging => 'Logging';
	@override String get groupCommands => 'Comandi';
	@override String get groupFixed => 'Tasti Fissi';
	@override String get contextApp => 'Ovunque';
	@override String get contextLogView => 'Viste Operazione, Caccia e Log';
	@override String get contextOperation => 'Vista Operazione, quando si manipola una radio CAT';
	@override String get contextLogging => 'Nel pannello di logging';
	@override String get contextStation => 'Viste Operazione e Caccia';
	@override String get addCommand => 'Aggiungi un Comando…';
	@override String unknownCommand({required Object command}) => 'Comando sconosciuto: ${command}';
	@override late final _Translations$keyboardShortcuts$command$it command = _Translations$keyboardShortcuts$command$it._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$it fixed = _Translations$keyboardShortcuts$fixed$it._(_root);
	@override late final _Translations$keyboardShortcuts$editor$it editor = _Translations$keyboardShortcuts$editor$it._(_root);
	@override late final _Translations$keyboardShortcuts$file$it file = _Translations$keyboardShortcuts$file$it._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$it modifier = _Translations$keyboardShortcuts$modifier$it._(_root);
	@override late final _Translations$keyboardShortcuts$platform$it platform = _Translations$keyboardShortcuts$platform$it._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$it extends Translations$expiredBuild$en {
	_Translations$expiredBuild$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Questa build è scaduta';
	@override String get body => 'Per favore visita ham2k.com e scarica una versione più recente.';
	@override String get visit => 'Visita ham2k.com';
	@override String get dismiss => 'Continua comunque';
}

// Path: staleness
class _Translations$staleness$it extends Translations$staleness$en {
	_Translations$staleness$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => 'Un aggiornamento importante è in attesa';
	@override String get codePushFloorBody => 'Questa versione ha una correzione che non hai ancora.';
	@override String get restartToApply => 'Riavvia l\'app per applicarlo.';
	@override String get quitAndReopen => 'Esci dall\'app e riaprila per applicarlo.';
	@override String get reopenToApply => 'Chiudi l\'app e riaprila per applicarlo.';
	@override String get ignoreForNow => 'Ignora per ora';
}

// Path: spotting
class _Translations$spotting$it extends Translations$spotting$en {
	_Translations$spotting$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'Ancora nessun QSO a log da spottare.';
	@override String get setFrequencyFirst => 'Prima imposta una frequenza.';
	@override String get nothingToSpot => 'Niente da spottare — nessuna estensione offre lo spotting qui.';
	@override String noSuchSource({required Object source, required Object sources}) => 'Nessuna fonte spot corrisponde a "${source}" — installate: ${sources}.';
	@override String sourceNotOffered({required Object source, required Object sources}) => '"${source}" non fa spotting qui — disponibili: ${sources}.';
	@override String selfSpotTo({required Object sources}) => 'Auto-spot su ${sources}?';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => 'Auto-spot su ${sources} con "${comment}"?';
	@override String selfSpottingTo({required Object sources}) => 'Auto-spot su ${sources}…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => 'Auto-spot su ${sources}: ${comment}';
	@override String spotLastTo({required Object sources}) => 'Spottare l\'ultimo QSO a log su ${sources}?';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => 'Spottare l\'ultimo QSO a log su ${sources} con "${comment}"?';
	@override String spottingLastTo({required Object sources}) => 'Spot dell\'ultimo QSO su ${sources}…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => 'Spot dell\'ultimo QSO su ${sources}: ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => 'Spottare ${call} su ${sources}?';
	@override String spotCallToWithComment({required Object call, required Object sources, required Object comment}) => 'Spottare ${call} su ${sources} con "${comment}"?';
	@override String spottingCallTo({required Object call, required Object sources}) => 'Spot di ${call} su ${sources}…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => 'Spot di ${call} su ${sources}: ${comment}';
	@override String get incompleteCall => 'Impossibile spottare un nominativo incompleto — prima completa il nominativo.';
	@override String notACall({required Object call}) => 'Impossibile spottare ${call} — non è un nominativo.';
	@override String get needsLiveTime => 'Gli spots si pubblicano solo con l\'ora in tempo reale.';
	@override String spotFailed({required Object source, required Object message}) => 'Spot su ${source} fallito: ${message}';
	@override String get unknownError => 'errore sconosciuto';
	@override String get notSent => 'Spot non inviato.';
	@override String get allSkipped => 'Spot non inviato: tutte le fonti spot lo hanno saltato.';
	@override String get notRefreshedOffline => 'Nessuna connessione — gli spots non sono stati aggiornati';
	@override String get noDestination => 'Spot non inviato: nessuna destinazione lo accetta — vedi Destinazioni nelle impostazioni dello Spotting.';
	@override String get noAutoDestination => 'Nessuna destinazione accetta i re-spot automatici — vedi Destinazioni nelle impostazioni dello Spotting.';
}

// Path: dataFiles
class _Translations$dataFiles$it extends Translations$dataFiles$en {
	_Translations$dataFiles$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'Scaricamento…';
	@override String get upToDate => 'Già aggiornato';
	@override String downloadFailedTitle({required Object name}) => 'Impossibile scaricare ${name}';
	@override String get downloadFailedWebHint => 'Potrebbe essere un problema di rete, oppure l\'host di questo link potrebbe non consentire di scaricare direttamente da un browser web. Prova l\'app desktop o mobile, oppure un altro servizio di hosting.';
	@override String get downloadTimedOut => 'Il server ha impiegato troppo tempo a rispondere. Riprova più tardi.';
	@override String downloadServerError({required Object host, required Object status}) => '${host} ha risposto con un errore (HTTP ${status}). Riprova più tardi.';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host} non ha potuto fornire questo file (HTTP ${status}). Controlla che il suo indirizzo sia ancora corretto.';
	@override String downloadRefused({required Object host}) => '${host} non è un indirizzo da cui questa estensione può scaricare.';
	@override String downloadNotADatabase({required Object host}) => '${host} ha risposto con qualcosa di diverso dal file — spesso è la pagina di accesso di una rete Wi-Fi. Riprova quando sei in rete.';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'N1MM non ha un file di call history per ${stem}.';
	@override String n1mmHistoryUnavailable({required Object stem}) => 'Lo scaricamento della call history di N1MM per ${stem} non ha funzionato. Riprova più tardi.';
	@override String processingFailedTitle({required Object name}) => 'Impossibile elaborare ${name}';
	@override String importTooSmall({required Object imported, required Object existing}) => 'Il file scaricato conteneva solo ${imported} dei ${existing} record presenti su questo dispositivo, quindi quelli che mancavano sono stati mantenuti. Se lo aggiorni da Impostazioni › Dati Fuori Rete viene accettato comunque.';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Importato ${count} record per ${label}.',
		other: 'Importati ${count} record per ${label}.',
	);
	@override String importedData({required Object label}) => 'Dati importati per ${label}.';
	@override String get cleanedUpTitle => 'Dati delle estensioni ripuliti';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Rimossi i dati di ${count} file di dati di estensioni non più installate.',
		other: 'Rimossi i dati di ${count} file di dati di estensioni non più installate.',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} record';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} record',
		other: '${count} record',
	);
	@override String get definitionUnavailable => 'La fonte del file non ha fornito una definizione — la sua estensione potrebbe essere in fase di riavvio o mal configurata. Riprova tra un momento.';
}

// Path: updates
class _Translations$updates$it extends Translations$updates$en {
	_Translations$updates$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Aggiornamento disponibile';
	@override String newVersionAvailable({required Object version}) => 'È disponibile una nuova versione (${version}).';
	@override String get getIt => 'Scaricala';
	@override String get ok => 'OK';
	@override String get updateReady => 'Aggiornamento pronto';
	@override String get restartToApply => 'È stato scaricato un aggiornamento. Riavvia per applicarlo.';
	@override String get appliesNextLaunch => 'È stato scaricato un aggiornamento. Verrà applicato la prossima volta che apri l\'app.';
	@override String get restartNow => 'Riavvia ora';
	@override String get reloadToUpdate => 'È disponibile una versione più recente di questa pagina. Ricarica per ottenerla.';
	@override String get reloadNow => 'Ricarica ora';
	@override String get checkForUpdates => 'Controllo degli aggiornamenti';
	@override String get checkingForUpdates => 'Controllo aggiornamenti…';
	@override String get upToDate => 'Tutto aggiornato';
	@override String get checkFailed => 'Impossibile controllare gli aggiornamenti';
	@override String get automaticChecks => 'Controlla automaticamente';
	@override String get automaticChecksDescription => 'Cerca nuove versioni in background, dal prossimo avvio dell\'app';
}

// Path: extensionService
class _Translations$extensionService$it extends Translations$extensionService$en {
	_Translations$extensionService$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => 'L\'ambiente di esecuzione delle estensioni non è pronto.';
	@override String testFailed({required Object error}) => 'Test fallito: ${error}';
	@override String connectedAs({required Object identity}) => 'Connesso come ${identity}';
	@override String get invalidFieldConfiguration => 'Configurazione del campo non valida';
	@override String get invalidValue => 'Valore non valido';
	@override String validationError({required Object error}) => 'Errore di validazione: ${error}';
	@override String actionFailed({required Object error}) => 'Azione fallita: ${error}';
	@override String get commandFailed => 'Esecuzione del comando fallita';
	@override String commandMayNotChangeSettings({required Object name}) => '${name} non può cambiare le impostazioni: non l\'ha chiesto all\'installazione';
	@override String commandMayNotControlRadio({required Object name}) => '${name} non può controllare la radio: non l\'ha chiesto all\'installazione';
	@override String commandDeveloperOnly({required Object name}) => '${name} non può eseguirlo: è uno dei comandi da sviluppatore dell\'app stessa';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name} ha impostato ${setting} a ${value}';
	@override String switchedLayout({required Object name, required Object layout}) => '${name} ha attivato il layout ${layout}';
	@override String addedLayout({required Object name, required Object layout}) => '${name} ha aggiunto il layout ${layout}';
	@override String changedLayout({required Object name, required Object layout}) => '${name} ha modificato il layout ${layout}';
	@override String removedLayout({required Object name, required Object layout}) => '${name} ha rimosso il layout ${layout}';
	@override String changedTheme({required Object name}) => '${name} ha cambiato i colori';
	@override String restoredTheme({required Object name}) => '${name} ha ripristinato i tuoi colori';
	@override String settingChangeFailed({required Object name}) => '${name} non ha potuto cambiare un\'impostazione';
	@override String layoutChangeFailed({required Object name}) => '${name} non ha potuto modificare i layout';
	@override String themeChangeFailed({required Object name}) => '${name} non ha potuto cambiare i colori';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => 'Al momento non è possibile inviare segnalazioni';
	@override String get stashUnavailable => 'L\'Archivio File di Ham2K non è raggiungibile al momento';
	@override String activitySearchSourcesFailed({required Object names}) => 'Nessuna risposta da ${names} alla ricerca delle attività, quindi alcuni risultati potrebbero mancare.';
	@override String get activitySearchSomeSourcesFailed => 'Alcune estensioni di attività non hanno risposto alla ricerca, quindi alcuni risultati potrebbero mancare.';
	@override String timersSuspendedBudget({required Object name}) => '${name} ha impiegato troppo tempo nei suoi timer. Sono fermi finché le estensioni non si riavviano.';
	@override String timersSuspendedFailures({required Object name}) => 'I timer di ${name} continuavano a fallire. Sono fermi finché le estensioni non si riavviano.';
	@override String timersSuspendedInterrupted({required Object name}) => 'Un timer di ${name} si è bloccato. I suoi timer sono fermi finché le estensioni non si riavviano.';
}

// Path: gpsFollower
class _Translations$gpsFollower$it extends Translations$gpsFollower$en {
	_Translations$gpsFollower$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'Posizione GPS in tempo reale in pausa';
	@override String get noPermission => 'Impossibile determinare la posizione di questo dispositivo. Consenti l\'accesso alla posizione per mantenere aggiornata in tempo reale la posizione dell\'operazione.';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$it extends Translations$operationLocationScreen$en {
	_Translations$operationLocationScreen$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Posizione dell\'Operazione';
	@override String get selectedLocation => 'Posizione Selezionata';
	@override String get gridSquare => 'Locatore del quadrato della griglia di Maidenhead';
	@override String get gridInvalid => 'Servono 4, 6, 8 o 10 caratteri, come FN31pr';
	@override String get suggestedLocations => 'Localizzazioni Suggerite';
	@override String get deviceGps => 'GPS Dispositivo';
	@override String peerGps({required Object device}) => 'GPS da ${device}';
	@override String receiverGps({required Object receiver}) => 'GPS da ${receiver}';
	@override String get liveGps => 'Posizione GPS in tempo reale';
	@override String liveGpsNow({required Object grid}) => '${grid} adesso — si aggiorna ogni 5 minuti';
	@override String get locating => 'Localizzazione…';
	@override String get gpsUnavailable => 'Posizione non disponibile';
	@override String get permissionDenied => 'Autorizzazione alla posizione negata';
	@override String get permissionBlocked => 'Autorizzazione alla posizione bloccata';
	@override String get moreDetails => 'Altri Dettagli';
	@override String get stateOrProvince => 'Stato o Provincia (opzionale)';
	@override String get controlsUnavailableTitle => 'Controlli delle attività non disponibili';
	@override String get controlsUnavailableReason => 'Queste referenze sono ancora utilizzabili; semplicemente non è stato possibile raggiungere le loro attività.';
	@override String get controlsUnavailableRetry => 'Riprova';
	@override String get county => 'Contea (opzionale)';
}

// Path: versionLabel
class _Translations$versionLabel$it extends Translations$versionLabel$en {
	_Translations$versionLabel$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'Versione ${version}';
	@override String patch({required Object patch}) => 'Patch ${patch}';
	@override String build({required Object build}) => 'build ${build}';
}

// Path: notices
class _Translations$notices$it extends Translations$notices$en {
	_Translations$notices$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'Ancora nessun avviso';
	@override String get webStorageInMemory => 'Questo browser non ha potuto fornire uno spazio di archiviazione persistente — il log risiede solo in memoria e andrà PERSO alla chiusura di questa scheda. Usa una versione recente di Chrome, Firefox, Safari o Edge.';
	@override String get webStorageUnreliable => 'Questo browser sta usando un\'archiviazione di riserva che non è sicura con più schede — tieni aperta una sola scheda e lascia attiva la sincronizzazione.';
	@override String get logFromNewerBuildTitle => 'Questo log richiede una versione più recente';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'Il tuo log è stato scritto da una versione più recente di questa app (versione di archiviazione ${storage}; questa comprende la ${understood}), quindi non può essere aperto e i nuovi contatti non verranno salvati. Installa di nuovo la versione più recente — oppure, se volevi proprio usare questa build, indicale una cartella dei dati diversa. Il log si trova in ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'Il tuo log è stato scritto da una versione più recente di questa app (versione di archiviazione ${storage}; questa comprende la ${understood}), quindi non può essere aperto e i nuovi contatti non verranno salvati. Apri invece questo log con quella versione più recente.';
	@override String get uncleanQuit => 'L\'ultima volta questa app si è chiusa prima di finire di salvare, quindi le tue modifiche più recenti potrebbero mancare.';
	@override String get unfinishedImportTitle => 'Un\'importazione non è terminata';
	@override String unfinishedImport({required Object filename, required Object total}) => 'Questa app si è chiusa prima di finire di importare ${filename}, quindi alcuni dei suoi ${total} contatti potrebbero mancare. Importa di nuovo il file per aggiungere gli altri: i contatti già presenti nel log vengono riconosciuti, non aggiunti due volte.';
	@override String get quitDuringImportTitle => 'Un\'importazione è ancora in corso';
	@override String quitDuringImport({required Object filename, required Object written, required Object total}) => 'L\'importazione di ${filename} è ancora in corso (${written} di ${total} contatti). Se esci ora, si ferma lì.';
	@override String get quitDuringImportKeep => 'Continua a importare';
	@override String get quitDuringImportQuit => 'Esci comunque';
	@override String get preferencesRestoredTitle => 'Impostazioni ripristinate da un backup';
	@override String get preferencesRestored => 'Non è stato possibile leggere il file delle impostazioni, quindi l\'app ne ha ripristinato l\'ultima copia valida. Ciò che hai cambiato nella sessione precedente potrebbe dover essere impostato di nuovo. Il file illeggibile è conservato accanto, con il nome shared_preferences.corrupt-….json.';
	@override String get preferencesResetTitle => 'Impostazioni riportate ai valori predefiniti';
	@override String get preferencesReset => 'Non è stato possibile leggere il file delle impostazioni e non c\'era un backup a cui ricorrere, quindi l\'app è partita con i valori predefiniti. Il file illeggibile è conservato nella cartella dei dati dell\'app, con il nome shared_preferences.corrupt-….json.';
	@override String autoConnectHeldTitle({required Object name}) => '${name} non è stata connessa automaticamente';
	@override String autoConnectHeld({required Object name}) => 'L\'ultima volta che ha iniziato a connettersi a ${name} questa app ha smesso di rispondere, quindi stavolta l\'ha lasciata stare per non rischiare che succeda di nuovo. Controlla che la radio sia accesa e che il cavo sia collegato, poi premi Connetti per quella radio nelle Impostazioni.';
	@override String get keychainMoveTitle => 'Impossibile spostare alcune password';
	@override String get keychainMove => 'Ham2K Power Logger ora conserva le sue password e i suoi accessi nel portachiavi sotto il proprio nome, ma non è ancora stato possibile spostarvi alcuni dei tuoi. Finché non scegli, continua a usarli dove si trovano. Scegli Riprova per ritentare — macOS potrebbe chiederti la password del portachiavi di login — oppure continua senza e inseriscili di nuovo dove serve.';
	@override String get keychainMoveRetry => 'Riprova';
	@override String get keychainMoveContinue => 'Continua senza';
	@override String get syncAccountReplacedTitle => 'Questo Mac si sincronizza con un nuovo account';
	@override String so2rSplit({required Object radio}) => 'La radio ${radio} sta lavorando in split in SO2R.';
	@override String get so2rSplitEnd => 'Termina split';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'L\'app non ha potuto portare con sé l\'identità di sincronizzazione di questo Mac quando ha spostato le sue password nel portachiavi, quindi il server di sincronizzazione lo ha assegnato a un nuovo account (#${account}) e ora il tuo log si sincronizza lì. Per sincronizzare invece con il tuo account precedente (#${previous}), collega di nuovo questo Mac a quell\'account nelle impostazioni di Sincronizzazione.';
}

// Path: syncAccount
class _Translations$syncAccount$it extends Translations$syncAccount$en {
	_Translations$syncAccount$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => 'Account Anonimo (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email} (conferma in sospeso)';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email} (conferma in sospeso - #${id})';
}

// Path: deepLink
class _Translations$deepLink$it extends Translations$deepLink$en {
	_Translations$deepLink$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => 'Prima inizia un\'operazione, poi invia di nuovo quel contatto';
	@override String get waitingInOperation => 'Quel contatto è in attesa nell\'operazione dietro questa schermata';
	@override String get waitingInChasing => 'Quel contatto è in attesa in Caccia, dietro questa schermata';
	@override String unknownActivities({required Object refs}) => 'Questo dispositivo non ha alcuna attività per ${refs}, quindi quelle referenze sono state omesse';
	@override String activitiesUnavailable({required Object refs}) => 'Impossibile raggiungere le tue attività, quindi ${refs} è stata omessa — riprova con quel link';
	@override String askTitle({required Object sender}) => 'Link da ${sender}';
	@override String get askTitleUnknown => 'Link da un\'altra app';
	@override String askTune({required Object where}) => 'Sintonizzare la radio su ${where}?';
	@override String askQso({required Object calls}) => 'Compilare un contatto con ${calls}?';
	@override String askQsoTuned({required Object calls, required Object where}) => 'Compilare un contatto con ${calls} e sintonizzare la radio su ${where}?';
	@override String askOperation({required Object refs}) => 'Aprire l\'operazione per ${refs}, iniziandone una se serve?';
	@override String get askJoin => 'Chiedere di unirsi all\'operazione condivisa a cui si riferisce questo link?';
	@override String askRemember({required Object sender}) => 'Non chiedere più per i link da ${sender}';
	@override String get askRememberUnknown => 'Non chiedere più per i link da qualsiasi altra app';
	@override String get allow => 'Consenti';
	@override String get deny => 'Nega';
}

// Path: confirmDevice
class _Translations$confirmDevice$it extends Translations$confirmDevice$en {
	_Translations$confirmDevice$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Conferma un Dispositivo';
	@override String get codePrompt => 'Inserisci il codice mostrato sul dispositivo che vuole unirsi a questo account.';
	@override String get code => 'Codice';
	@override String get lookUp => 'Cerca';
	@override String get codeNotFound => 'Nessuna richiesta corrisponde a quel codice. I codici scadono dopo 10 minuti — chiedine uno nuovo all\'altro dispositivo.';
	@override String get linkExpired => 'Quel link è scaduto. Chiedi all\'altro dispositivo di mostrare un nuovo codice QR.';
	@override String areYouSure({required Object device}) => 'Collegare ${device} a questo account?';
	@override String get unnamedDevice => 'un dispositivo senza nome';
	@override String get grantWarning => 'Potrà leggere e modificare ogni operazione e QSO di questo account.';
	@override String get needsSyncTitle => 'Questo dispositivo non si sincronizza ancora';
	@override String get needsSyncText => 'Attiva la sincronizzazione con Ham2K Log Filer e collega questo dispositivo a un account prima che possa ammetterne un altro.';
	@override String get malformedRequest => 'Il server di sincronizzazione ha inviato una richiesta che questa app non è riuscita a leggere. Chiedi all\'altro dispositivo di riprovare.';
	@override String get linkIt => 'Collega Dispositivo';
}

// Path: switchAccounts
class _Translations$switchAccounts$it extends Translations$switchAccounts$en {
	_Translations$switchAccounts$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'Ancora nessun dettaglio dell\'account';
	@override String get currentAccount => 'Account attuale';
	@override String get otherAccounts => 'Altri account';
	@override String get linkToAnother => 'Collega a un altro account';
	@override String get linkWithSibling => 'Collega con un\'altra app Ham2K';
	@override String get linkWithPolo => 'Collega con l\'account della versione precedente';
	@override String get linkWithSiblingDescription => 'Hai installato un\'altra app Ham2K. Collegati con l\'account usato lì.';
	@override String siblingPrompt({required Object app}) => 'Approva la richiesta in ${app}, poi torna qui.';
	@override String openSiblingAgain({required Object app}) => 'Apri di nuovo ${app}';
	@override String get siblingNoGrant => 'Non ha funzionato? Aprila di nuovo, o torna indietro e collegati in un altro modo.';
	@override String siblingOpenFailed({required Object app}) => 'Impossibile aprire ${app}.';
	@override String siblingLinkRenewed({required Object app}) => 'Il link è scaduto e ne è pronto uno nuovo — apri di nuovo ${app}.';
	@override String get tryAgain => 'Riprova';
	@override String get linkWithQr => 'Collega con un codice QR';
	@override String get linkWithQrDescription => 'Scansionalo da un dispositivo che usa già l\'account';
	@override String get linkWithEmail => 'Collega con un indirizzo email';
	@override String get linkWithEmailDescription => 'Conferma con un codice o un link via email';
	@override String get enterEmailPrompt => 'Inserisci l\'indirizzo email dell\'account che vuoi far usare a questo dispositivo.';
	@override String get emailAddress => 'Indirizzo email';
	@override String get linkAccount => 'Collega account';
	@override String get copiedCode => 'Codice copiato negli appunti';
	@override String get copyCode => 'Copia codice';
	@override String codePrompt({required Object email}) => 'Apri l\'app Ham2K su un dispositivo già collegato con ${email} e inserisci questo codice per approvare la richiesta:';
	@override String get waitingForConfirmation => 'In attesa di conferma…';
	@override String get sendEmailInstead => 'Invia invece un\'email di conferma';
	@override String emailSent({required Object email}) => 'È stata inviata un\'email a ${email}. Aprila e conferma la richiesta per collegare questo dispositivo.';
	@override String get resendEmail => 'Invia di nuovo l\'email';
	@override String get qrPrompt => 'Scansiona questo codice QR da un dispositivo già collegato all\'account che vuoi — ad esempio con un\'app Ham2K sul tuo telefono.';
	@override String get serverUnreachable => 'Impossibile raggiungere il server di sincronizzazione. Riprova più tardi.';
	@override String get emailRequired => 'Inserisci un indirizzo email da collegare.';
	@override String noAccountForEmail({required Object email}) => 'Nessun account trovato per ${email}.';
	@override String serverRejected({required Object error}) => 'Il server di sincronizzazione ha rifiutato la richiesta: ${error}';
	@override String get noLinkCode => 'Il server di sincronizzazione non ha restituito un codice di collegamento. Riprova più tardi.';
	@override String get noConfirmationCode => 'Il server di sincronizzazione non ha inviato un codice di conferma. Riprova più tardi.';
	@override String get switchNotAccepted => 'Quell\'account non ha accettato il cambio. Prova invece a collegarlo con un indirizzo email.';
	@override String get requestFailed => 'Qualcosa è andato storto nella comunicazione con il server di sincronizzazione. Riprova più tardi.';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} QSO',
		other: '${count} QSO',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} operazione',
		other: '${count} operazioni',
	);
}

// Path: qsonImport
class _Translations$qsonImport$it extends Translations$qsonImport$en {
	_Translations$qsonImport$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importa Operazione QSON';
	@override String get description => 'Crea una nuova operazione da un file QSON, come quelli che la Modalità Sviluppatore esporta qui o in PoLo.';
	@override String importing({required Object filename}) => 'Importazione di ${filename}…';
	@override String failed({required Object filename, required Object error}) => 'Impossibile importare ${filename}: ${error}';
	@override String pickerFailed({required Object error}) => 'Impossibile aprire un file da importare: ${error}';
	@override String notUtf8({required Object filename}) => '${filename} non è testo UTF-8, quindi non è un file QSON';
	@override String notJson({required Object filename}) => '${filename} non è un file JSON, quindi non è un file QSON';
	@override String notOperation({required Object filename}) => '${filename} non contiene un\'operazione QSON';
	@override String get busy => 'È già in corso un\'importazione. Attendi che finisca prima di avviarne un\'altra.';
}

// Path: adifImport
class _Translations$adifImport$it extends Translations$adifImport$en {
	_Translations$adifImport$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importa QSO da ADIF';
	@override String reading({required Object filename}) => 'Lettura di ${filename}…';
	@override String comparing({required Object filename}) => 'Confronto di ${filename} con le importazioni precedenti…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} record',
		other: '${formatted} record',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${total} record, ${unique} QSO unico',
		other: '${total} record, ${unique} QSO unici',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} già nel tuo log',
		other: '${formatted} già nel tuo log',
	);
	@override String importedBefore({required Object date}) => 'Questo file è già stato importato il ${date}';
	@override String get downloadCopy => 'Scaricalo';
	@override String copyUnavailable({required Object filename}) => 'Impossibile scaricare la copia di ${filename}.';
	@override String noCopyKept({required Object filename}) => 'Non è conservata alcuna copia di ${filename}.';
	@override String copySaved({required Object location}) => 'Salvato in ${location}';
	@override String copySavedNamed({required Object names}) => 'Salvato: ${names}';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} eliminato dal tuo log, quindi non importato di nuovo',
		other: '${formatted} eliminati dal tuo log, quindi non importati di nuovo',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} QSO non indica con quale nominativo è stato fatto',
		other: '${formatted} QSO non indicano con quale nominativo sono stati fatti',
	);
	@override String get stationCallLabel => 'Importali come';
	@override String get stationCallConfirm => 'Continua';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} verrà importato',
		other: '${formatted} verranno importati',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} nuovo contatto',
		other: '${formatted} nuovi contatti',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} verrà unito a un contatto esistente',
		other: '${formatted} verranno uniti a contatti esistenti',
	);
	@override String get showChanges => 'Mostra modifiche';
	@override String get hideChanges => 'Nascondi modifiche';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}';
	@override String get emptyValue => '(vuoto)';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} campo vuoto compilato',
		other: '${formatted} campi vuoti compilati',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'e ${count} altro contatto',
		other: 'e ${formatted} altri contatti',
	);
	@override String get noReplacements => 'Nel tuo log non viene sostituito nulla';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} non può essere importato (nessun nominativo)',
		other: '${formatted} non possono essere importati (nessun nominativo)',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} richiede un controllo più attento',
		other: '${formatted} richiedono un controllo più attento',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Impossibile leggere referenze e conferme per ${count} contatto',
		other: 'Impossibile leggere referenze e conferme per ${formatted} contatti',
	);
	@override String partialRefs({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Le referenze o le conferme di ${programs} potrebbero essere incomplete per ${count} contatto',
		other: 'Le referenze o le conferme di ${programs} potrebbero essere incomplete per ${formatted} contatti',
	);
	@override String get stackingTypesUnknown => 'I contatti uniti potrebbero perdere una referenza — le attività non hanno saputo indicare quali tipi possono coesistere. Annulla e riprova per evitarlo.';
	@override String get nothingToImport => 'In questo file non c\'è niente che si possa importare';
	@override String get confirm => 'Importa';
	@override String importing({required Object filename}) => 'Importazione di ${filename}…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Importato ${count} contatto da ${filename}',
		other: 'Importati ${formatted} contatti da ${filename}',
	);
	@override String failed({required Object filename, required Object error}) => 'Impossibile importare ${filename}: ${error}';
	@override String notAdif({required Object filename}) => '${filename} non sembra un file ADIF';
	@override String get needsManage => 'Solo il proprietario o un gestore di questa operazione condivisa può importarvi dei file';
	@override String get needsAccountManage => 'Solo il proprietario o un gestore di questo account può importarvi dei file';
	@override String stationWarning({required Object calls, required Object station}) => 'Attenzione: questo ADIF contiene QSO di ${calls}, ma se continui verranno importati come ${station}.';
	@override String get stationCallJoin => ' e ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} non ha data e non può essere importato',
		other: '${formatted} non hanno data e non possono essere importati',
	);
	@override String activationFound({required Object refs}) => 'Questo file contiene un\'attivazione di ${refs}.';
	@override String get addActivation => 'Aggiungila a questa operazione';
	@override String recordFailed({required Object filename}) => 'Impossibile salvare la traccia dell\'importazione di ${filename}, quindi importandolo di nuovo non verrà indicato che era già stato importato.';
	@override String shortfall({required Object written, required Object planned}) => 'È stato possibile applicarne solo ${written} di ${planned} — il log è cambiato mentre decidevi.';
	@override String get busy => 'È già in corso un\'importazione. Attendi che finisca prima di avviarne un\'altra.';
	@override String tooMany({required Object filename, required Object limit}) => '${filename} ha più di ${limit} QSO, il massimo che un\'operazione può importare in una sola volta.';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename} ha più di ${limit} QSO. L\'importazione di un ADIF in un\'operazione serve ad aggiungere pochi QSO, non a portare dentro un log di grandi dimensioni — per quello usa la vista Log. La modalità sviluppatore ti permette comunque di importarlo, se sei sicuro.';
	@override String get importAnyway => 'Importa comunque';
}

// Path: offline
class _Translations$offline$it extends Translations$offline$en {
	_Translations$offline$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'Internet: FUORI RETE';
	@override String get statusOnline => 'Internet: connesso';
	@override String get noRoute => 'Nessuna connessione di rete.';
	@override String get unreachable => 'La rete è attiva, ma nessun server risponde — spesso è segno di una pagina di accesso in attesa in un browser.';
	@override String get reachable => 'Tutti i servizi rispondono come previsto.';
	@override String get whatStops => 'Ricerche, spots e file di dati sono in pausa. Il logging e la sincronizzazione nei dintorni no.';
	@override String get servicesTitle => 'Servizi';
	@override String get noServices => 'Nessun servizio ha ancora risposto.';
	@override String lastSuccess({required Object when}) => 'Ultima risposta ${when} fa';
	@override String get neverSucceeded => 'Non ha ancora risposto';
	@override String nextAttempt({required Object when}) => 'Prossimo tentativo tra ${when}';
	@override String get nextAttemptNow => 'Prossimo tentativo imminente';
	@override String get retry => 'Riprova ora';
	@override String get retrying => 'Tentativo…';
	@override String get retryReached => 'Di nuovo in rete.';
	@override String get retryUnreachable => 'Ancora nessuna risposta.';
	@override String get retryNotAttempted => 'Niente da inviare al momento.';
	@override String get retryThrottled => 'Appena tentato — attendi un momento.';
	@override String get retryDisabled => 'La sincronizzazione è disattivata, quindi non c\'è nulla con cui fare una prova.';
	@override String get syncService => 'Ham2K LoFi Sync';
	@override String get retryInFlight => 'Tentativo già in corso — attendi.';
}

// Path: exportSettings
class _Translations$exportSettings$it extends Translations$exportSettings$en {
	_Translations$exportSettings$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'Impostazioni di base per tutte le esportazioni, con modelli separati di nome file e titolo per le attività con referenze e per le altre attività. Ogni tipo di esportazione può fornire i propri valori predefiniti o le proprie impostazioni personalizzate.';
	@override String get referenceActivities => 'Attività con Referenze';
	@override String get otherActivities => 'Altre Attività';
	@override String get adifFields => 'Campi ADIF';
	@override String get loadFailed => 'Impossibile caricare le impostazioni di esportazione.';
	@override String get retry => 'Riprova';
	@override String get compactFileNamesDescriptionOn => 'Nomi file compatti, come N0CALL@US-1234-20260715.adi.';
	@override String get compactFileNamesDescriptionOff => 'Nomi file descrittivi, come 2026-07-15 N0CALL at US-1234.adi.';
	@override String get includePrivateDataDescriptionOn => 'Include nomi, indirizzi, email, note e posizioni precise nei file ADIF.';
	@override String get includePrivateDataDescriptionOff => 'Omette nomi, indirizzi, email e note; limita le posizioni a locatori di sei caratteri.';
	@override String get includeLookupDataDescriptionOn => 'Include le informazioni dei servizi di ricerca dei nominativi.';
	@override String get includeLookupDataDescriptionOff => 'Omette le informazioni dei servizi di ricerca dei nominativi; mantiene i valori inseriti manualmente.';
	@override String get customTemplatesDescriptionOn => 'I tuoi modelli personalizzati sono attivi e possono essere modificati qui sotto.';
	@override String get customTemplatesDescriptionOff => 'Sono attivi i modelli predefiniti. I tuoi modelli personalizzati vengono conservati per dopo.';
	@override String get type => 'Tipo di esportazione';
	@override String get defaults => 'Predefiniti';
	@override String get includeLookupData => 'Includi dati di ricerca';
	@override String get customTemplates => 'Modelli personalizzati';
	@override String get filenameTemplate => 'Nome file del modello';
	@override String get compactFilenameTemplate => 'Nome file compatto del modello';
	@override String get titleTemplate => 'Titolo del modello';
	@override String get adifNotesTemplate => 'Note ADIF QSO';
	@override String get adifCommentTemplate => 'Commenti ADIF QSO';
	@override String get adifQslMessageTemplate => 'Messaggio QSL ADIF';
	@override String get shared => 'Le impostazioni si applicano a ogni estensione che usa questo tipo di esportazione.';
}

// Path: templateEditor
class _Translations$templateEditor$it extends Translations$templateEditor$en {
	_Translations$templateEditor$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'Anteprima:';
	@override String get reset => 'Ripristina';
	@override String get docs => 'Documentazione dei Modelli';
	@override String get preview => 'Anteprima di esempio';
	@override String get reference => 'Guida ai modelli';
	@override String get attributes => 'Attributi Disponibili';
	@override String get filters => 'Filtri';
	@override String get flowControl => 'Controllo di Flusso';
	@override String get unavailable => 'L\'anteprima non è disponibile finché le estensioni non sono pronte.';
	@override String get empty => '(output vuoto)';
}

// Path: fileOpen
class _Translations$fileOpen$it extends Translations$fileOpen$en {
	_Translations$fileOpen$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'Rilascia qui il tuo file';
	@override String chooseTitle({required Object filename}) => 'Apri ${filename}';
	@override String cannotOpen({required Object filename}) => 'Impossibile aprire ${filename}';
	@override String get cannotOpenDetail => 'Non riconosciamo il contenuto di questo file';
	@override String get installExtension => 'Installa l\'estensione';
	@override String get importKeyboardShortcuts => 'Importa come set di scorciatoie da tastiera';
	@override String get importCwMessages => 'Importa come set di messaggi CW';
	@override String get importVoiceMessages => 'Importa come set di messaggi vocali';
	@override String get importTheme => 'Importa come tema';
	@override String get importIntoLogs => 'Importa nei Log';
	@override String importInto({required Object name}) => 'Importa in ${name}';
	@override String get importAsOperation => 'Importa come nuova operazione';
	@override String importLayoutInto({required Object view}) => 'Importa come layout di ${view}';
	@override String get importChaseClaims => 'Importa in Caccia';
}

// Path: sharedOperations
class _Translations$sharedOperations$it extends Translations$sharedOperations$en {
	_Translations$sharedOperations$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Ti sei unito a un\'operazione condivisa';
	@override String joinedFor({required Object owner}) => 'Ti sei unito a un\'operazione condivisa di ${owner}';
	@override String get asked => 'Hai chiesto di unirti. Deciderà il proprietario o un gestore';
	@override String askedTo({required Object title, required Object owner}) => 'Hai chiesto di unirti a ${title}. Deciderà ${owner} o un gestore';
	@override String get unknownCode => 'Nessuna operazione condivisa ha quel codice di invito';
	@override String get removed => 'Questo dispositivo è stato rimosso da quell\'operazione';
	@override String get rateLimited => 'Troppi tentativi. Riprova più tardi';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Troppi tentativi. Riprova tra ${count} minuto',
		other: 'Troppi tentativi. Riprova tra ${count} minuti',
	);
	@override String get ownOperation => 'Quella è una delle tue operazioni';
	@override String get unexpected => 'Impossibile unirsi: la risposta non è stata compresa';
	@override String get noAccount => 'Attiva la sincronizzazione nelle Impostazioni per unirti a un\'operazione condivisa';
	@override String failed({required Object error}) => 'Impossibile unirsi: ${error}';
	@override String get unavailable => 'Impossibile raggiungere il server di sincronizzazione per unirsi';
	@override String get noNearby => 'Nessun dispositivo nei dintorni ha quel codice di invito, e il server di sincronizzazione non è raggiungibile';
	@override String request({required Object call}) => '${call} chiede di unirsi';
	@override String requestTo({required Object call, required Object title}) => '${call} chiede di unirsi a ${title}';
	@override String get requestOpen => 'Apri';
	@override String joinedTo({required Object title}) => 'Ti sei unito a ${title}';
	@override String declinedFor({required Object owner}) => 'La tua richiesta di unirti all\'operazione condivisa di ${owner} è stata rifiutata';
	@override String get declined => 'La tua richiesta di unirti a un\'operazione condivisa è stata rifiutata';
	@override String recoverFrom({required Object title, required Object device}) => 'Recuperare ${title} da ${device}?';
	@override String recoverAnyFrom({required Object device}) => 'Recuperare la tua operazione condivisa da ${device}?';
	@override String get recover => 'Recupera';
	@override String get recoverLater => 'Non ora';
	@override late final _Translations$sharedOperations$proposed$it proposed = _Translations$sharedOperations$proposed$it._(_root);
	@override late final _Translations$sharedOperations$ended$it ended = _Translations$sharedOperations$ended$it._(_root);
	@override String get noAnswer => 'Il dispositivo nei dintorni con quel codice di invito non ha risposto. Riprova';
	@override late final _Translations$sharedOperations$refused$it refused = _Translations$sharedOperations$refused$it._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$it extends Translations$diagInfo$en {
	_Translations$diagInfo$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Informazioni Diagnostiche';
	@override String get gathering => 'Raccolta delle informazioni diagnostiche…';
	@override String get copy => 'Copia';
	@override String get copied => 'Informazioni diagnostiche copiate negli appunti';
	@override String get send => 'Invia al server';
	@override String get sent => 'Inviato. Grazie!';
	@override String get notSent => 'Questa build non può inviare segnalazioni. Copia invece il testo e inviacelo';
	@override String get sendFailed => 'Impossibile inviare. Copia invece il testo e inviacelo';
	@override String get offline => 'Sei fuori rete. Copia invece il testo e inviacelo';
	@override String get copyFailed => 'Impossibile copiare. Seleziona invece il testo e copialo';
}

// Path: wrapped
class _Translations$wrapped$it extends Translations$wrapped$en {
	_Translations$wrapped$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get close => 'Chiudi Wrapped';
	@override String get previous => 'Slide precedente';
	@override String get next => 'Slide successiva';
	@override String shareMessage({required Object year}) => 'Il mio ${year} in aria, con Ham2K Power Logger #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'Impossibile condividere la slide. Riprova.';
	@override String saveFailed({required Object error}) => 'Impossibile salvare la slide: ${error}';
	@override String get copyFailed => 'Gli appunti non hanno accettato l\'immagine. Riprova.';
	@override late final _Translations$wrapped$footer$it footer = _Translations$wrapped$footer$it._(_root);
	@override late final _Translations$wrapped$intro$it intro = _Translations$wrapped$intro$it._(_root);
	@override late final _Translations$wrapped$totals$it totals = _Translations$wrapped$totals$it._(_root);
	@override late final _Translations$wrapped$bandsModes$it bandsModes = _Translations$wrapped$bandsModes$it._(_root);
	@override late final _Translations$wrapped$activations$it activations = _Translations$wrapped$activations$it._(_root);
	@override late final _Translations$wrapped$hunting$it hunting = _Translations$wrapped$hunting$it._(_root);
	@override String programRefs({required Object unit, required Object program}) => '${unit} ${program}';
	@override late final _Translations$wrapped$programs$it programs = _Translations$wrapped$programs$it._(_root);
	@override late final _Translations$wrapped$people$it people = _Translations$wrapped$people$it._(_root);
	@override late final _Translations$wrapped$dxcc$it dxcc = _Translations$wrapped$dxcc$it._(_root);
	@override late final _Translations$wrapped$map$it map = _Translations$wrapped$map$it._(_root);
	@override late final _Translations$wrapped$distance$it distance = _Translations$wrapped$distance$it._(_root);
	@override late final _Translations$wrapped$time$it time = _Translations$wrapped$time$it._(_root);
	@override late final _Translations$wrapped$endings$it endings = _Translations$wrapped$endings$it._(_root);
	@override late final _Translations$wrapped$support$it support = _Translations$wrapped$support$it._(_root);
	@override late final _Translations$wrapped$notice$it notice = _Translations$wrapped$notice$it._(_root);
	@override late final _Translations$wrapped$settingsRow$it settingsRow = _Translations$wrapped$settingsRow$it._(_root);
}

// Path: common.list
class _Translations$common$list$it extends Translations$common$list$en {
	_Translations$common$list$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} & ${second}';
	@override String more({required Object first, required Object rest}) => '${first}, ${rest}';
}

// Path: home.nav
class _Translations$home$nav$it extends Translations$home$nav$en {
	_Translations$home$nav$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Operazioni';
	@override String get chase => 'Caccia';
	@override String get logs => 'Log';
	@override String get maps => 'Mappe';
	@override String get settings => 'Impostazioni';
}

// Path: home.panels
class _Translations$home$panels$it extends Translations$home$panels$en {
	_Translations$home$panels$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Elenco delle Operazioni';
	@override String get operationsDescription => 'Le tue operazioni, dalla più recente.';
	@override String get version => 'Versione Attuale';
	@override String get versionDescription => 'Il marchio Ham2K, il nome di questa app e la build che stai usando.';
}

// Path: home.logs
class _Translations$home$logs$it extends Translations$home$logs$en {
	_Translations$home$logs$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Log';
	@override String get titleFor => 'Log di';
	@override String get emptyCallsigns => 'Ancora nessun QSO a log';
	@override String emptyQsos({required Object call}) => 'Nessun QSO per ${call}';
	@override String get mapNoSelection => 'Seleziona un QSO per vederlo sulla mappa';
	@override String get searchHint => 'Cerca nominativo o nome';
	@override String get noSearchMatches => 'Nessun QSO corrisponde alla tua ricerca';
	@override String get readFailed => 'Impossibile leggere questo log';
	@override String get refreshFailed => 'Impossibile aggiornare questo log, quindi viene mostrato com\'era all\'ultima lettura';
	@override String get exportStale => 'Impossibile aggiornare questo log, e un\'esportazione non includerebbe ciò che è cambiato nel frattempo';
	@override late final _Translations$home$logs$unreadable$it unreadable = _Translations$home$logs$unreadable$it._(_root);
	@override String get titleAll => 'Tutti i Log';
	@override String get allCallsigns => 'Tutti i nominativi';
	@override String get noOperation => 'Non fa parte di un\'operazione';
	@override String get unsavedTitle => 'Modifiche non salvate';
	@override String get unsavedBody => 'Questo QSO ha modifiche che non hai salvato.';
	@override String get pendingDeleteBody => 'Questo QSO è contrassegnato per l\'eliminazione.';
	@override String get editGone => 'Non salvato: quel QSO non è più in questo log.';
	@override String get discard => 'Scarta';
	@override late final _Translations$home$logs$sheet$it sheet = _Translations$home$logs$sheet$it._(_root);
	@override late final _Translations$home$logs$groupBy$it groupBy = _Translations$home$logs$groupBy$it._(_root);
	@override late final _Translations$home$logs$period$it period = _Translations$home$logs$period$it._(_root);
	@override late final _Translations$home$logs$periodTitle$it periodTitle = _Translations$home$logs$periodTitle$it._(_root);
	@override late final _Translations$home$logs$columns$it columns = _Translations$home$logs$columns$it._(_root);
	@override late final _Translations$home$logs$imports$it imports = _Translations$home$logs$imports$it._(_root);
	@override late final _Translations$home$logs$qsl$it qsl = _Translations$home$logs$qsl$it._(_root);
	@override late final _Translations$home$logs$panels$it panels = _Translations$home$logs$panels$it._(_root);
	@override late final _Translations$home$logs$import$it import = _Translations$home$logs$import$it._(_root);
	@override late final _Translations$home$logs$review$it review = _Translations$home$logs$review$it._(_root);
}

// Path: chase.station
class _Translations$chase$station$it extends Translations$chase$station$en {
	_Translations$chase$station$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stazione di Caccia';
	@override String get stationLabel => 'Stazione: ';
	@override String get operatorLabel => 'Op: ';
	@override String get noLocation => 'Nessuna posizione';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$it extends Translations$chase$periodInline$en {
	_Translations$chase$periodInline$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get today => 'oggi';
	@override String get thisWeek => 'questa settimana';
	@override String get last14Days => 'negli ultimi 14 giorni';
	@override String get thisMonth => 'questo mese';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$it extends Translations$chase$periodStats$en {
	_Translations$chase$periodStats$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get today => 'Statistiche di oggi';
	@override String get thisWeek => 'Statistiche di questa settimana';
	@override String get last14Days => 'Statistiche degli ultimi 14 giorni';
	@override String get thisMonth => 'Statistiche di questo mese';
}

// Path: chase.period
class _Translations$chase$period$it extends Translations$chase$period$en {
	_Translations$chase$period$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get today => 'Oggi';
	@override String get thisWeek => 'Questa Settimana';
	@override String get last14Days => 'Ultimi 14 Giorni';
	@override String get thisMonth => 'Questo Mese';
}

// Path: chase.goals
class _Translations$chase$goals$it extends Translations$chase$goals$en {
	_Translations$chase$goals$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Obiettivi di Caccia';
	@override String remove({required Object name}) => 'Smetti di cacciare ${name}';
	@override String get extensionsTitle => 'Altri programmi di caccia';
	@override String setSetting({required Object label}) => 'Imposta ${label}';
	@override String settingTitle({required Object program, required Object label}) => '${program} ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} non è un locatore';
}

// Path: chase.panels
class _Translations$chase$panels$it extends Translations$chase$panels$en {
	_Translations$chase$panels$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSO';
	@override String get loggingDescription => 'I controlli di logging sopra i QSO cacciati nel periodo.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Il nominativo che stai mettendo a log, o le statistiche del periodo.';
	@override String get spots => 'Spots';
	@override String get spotsDescription => 'Stazioni spottate in aria, pronte da cacciare.';
	@override String get map => 'Mappa';
	@override String get mapDescription => 'I QSO del periodo e la stazione che stai mettendo a log.';
}

// Path: chase.claims
class _Translations$chase$claims$it extends Translations$chase$claims$en {
	_Translations$chase$claims$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get checking => 'Controllo dei QSO per la caccia';
	@override String rebuilding({required Object program}) => 'Controllo del log per ${program}';
	@override String progress({required Object done, required Object total}) => '${done} di ${total} QSO';
}

// Path: chase.notice
class _Translations$chase$notice$it extends Translations$chase$notice$en {
	_Translations$chase$notice$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => 'Nuovo ${program}';
	@override String newRefGuess({required Object program}) => 'Probabilmente nuovo ${program}';
	@override String newBand({required Object program}) => 'Nuova banda ${program}';
	@override String newBandGuess({required Object program}) => 'Probabilmente nuova banda ${program}';
	@override String newMode({required Object program}) => 'Nuovo modo ${program}';
	@override String newModeGuess({required Object program}) => 'Probabilmente nuovo modo ${program}';
	@override String unconfirmed({required Object program}) => '${program} non confermato';
	@override String programGuess({required Object notice}) => 'Probabilmente ${notice}';
}

// Path: chase.alerts
class _Translations$chase$alerts$it extends Translations$chase$alerts$en {
	_Translations$chase$alerts$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Avvisi';
	@override String get newRef => 'Nuova referenza';
	@override String get newBand => 'Nuova banda';
	@override String get newMode => 'Nuovo modo';
	@override String get unconfirmed => 'Non confermato';
}

// Path: chase.imports
class _Translations$chase$imports$it extends Translations$chase$imports$en {
	_Translations$chase$imports$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => 'Importa ${label}';
	@override String pickTitle({required Object file}) => 'Importa ${file} come';
	@override String done({required Object count, required Object program, required Object file}) => 'Importate ${count} voci ${program} da ${file}';
	@override String doneSkipped({required Object count, required Object program, required Object file, required Object skipped}) => 'Importate ${count} voci ${program} da ${file}, saltate ${skipped} illeggibili';
	@override String nothing({required Object file, required Object program}) => '${file} non contiene nulla che ${program} possa importare';
	@override String failed({required Object program, required Object file}) => '${program} non ha potuto leggere ${file}';
	@override String unreadable({required Object program, required Object skipped, required Object file}) => '${program} non ha potuto leggere nessuno dei ${skipped} record in ${file}';
	@override String noProgram({required Object file}) => 'Nessun programma di caccia importa ${file}';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$it extends Translations$dialogs$lookupDespiteAssistance$en {
	_Translations$dialogs$lookupDespiteAssistance$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cercare online?';
	@override String get body => 'L\'assistenza è disabilitata per questa operazione. La ricerca di tutti i QSO userà servizi online come QRZ solo per questa volta.';
	@override String bodyRules({required Object rules}) => 'L\'assistenza è disabilitata per questa operazione, per rispettare il regolamento ${rules}. La ricerca di tutti i QSO userà servizi online come QRZ solo per questa volta.';
	@override String get action => 'Cerca Online';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$it extends Translations$dialogs$callChange$en {
	_Translations$dialogs$callChange$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => 'Nominativo non valido: ${call}';
	@override String invalidCallsigns({required Object calls}) => 'Nominativi non validi: ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => 'Finora ha operato ${previous}. ${typed} verrà usato per i nuovi contatti.';
	@override String operatorNoneSoFar({required Object typed}) => 'Finora nessun operatore indicato. ${typed} verrà usato per i nuovi contatti.';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'Questa operazione ha già contatti di ${calls}. ${typed} verrà usato solo per quelli nuovi.';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Imposta ${typed} come operatore anche del contatto già a log',
		other: 'Imposta ${typed} come operatore anche di tutti i ${count} contatti già a log',
	);
	@override String get operatorSeveralStations => 'Quando usi più stazioni in aria, non c\'è supporto per operatori separati';
	@override String get contactsUnreadable => 'Impossibile leggere i contatti di questa operazione, quindi cambiando un nominativo qui non ti verrà proposto di aggiornarli';
	@override String restampFailed({required Object error}) => 'Impossibile aggiornare i contatti già a log, quindi non è stata fatta alcuna modifica: ${error}';
	@override String restampShortfall({required Object written, required Object planned}) => '${written} di ${planned} contatti sono stati aggiornati — gli altri non sono più in questa operazione';
}

// Path: operation.tabs
class _Translations$operation$tabs$it extends Translations$operation$tabs$en {
	_Translations$operation$tabs$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSO';
	@override String get info => 'INFO';
	@override String get spots => 'SPOTS';
	@override String get map => 'MAPPA';
	@override String get qsosPlain => 'QSO';
	@override String get clock => 'Orologio';
	@override String get weather => 'Meteo';
	@override String get website => 'Sito Web';
	@override String get remoteScreen => 'Schermo Remoto';
	@override String get solar => 'Solare';
	@override String get radio => 'Radio';
	@override String get summaries => 'Riepiloghi dell\'Operazione';
}

// Path: operation.positions
class _Translations$operation$positions$it extends Translations$operation$positions$en {
	_Translations$operation$positions$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'Ancora nessun\'altra postazione operativa condivide questa operazione.';
	@override String positionLabel({required Object number}) => 'Pos: ${number}';
	@override String operatorLabel({required Object call}) => 'Op: ${call}';
	@override String get unnamedPosition => 'Un\'altra postazione';
	@override String get thisDevice => 'La nostra postazione operativa';
	@override String get nameIn => ' in ';
	@override String get panelTitle => 'Postazioni';
	@override String get panelDescription => 'Cosa sta mettendo a log in questo momento ogni postazione operativa che condivide questa operazione.';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$it extends Translations$operation$lifecycle$en {
	_Translations$operation$lifecycle$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get paused => 'In pausa';
	@override String pausedFor({required Object time}) => 'In pausa da ${time}';
	@override String get completed => 'Operazione Completata';
	@override String get start => 'Segna l\'inizio';
	@override String get pause => 'Pausa';
	@override String get continueOperation => 'Continua';
	@override String get restart => 'Riavvia';
	@override String get exports => 'Esportazioni';
	@override String get end => 'Termina operazione';
	@override String get moveFailed => 'Impossibile cambiare lo stato dell\'operazione';
	@override String get started => 'Iniziata';
	@override String get restarted => 'Riavviata';
	@override String restartedAfter({required Object name, required Object time}) => '${name} dopo ${time}';
	@override String get finished => 'Terminata';
	@override String finishedWith({required Object name, required Object qsos, required Object time}) => '${name}, con ${qsos} in ${time}';
	@override String lastExportAgo({required Object time}) => 'Ultima esportazione\n${time}';
	@override String lastExportOn({required Object date}) => 'Ultima esportazione il\n${date}';
	@override String get justNow => 'adesso';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} minuto fa',
		other: '${count} minuti fa',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} ora fa',
		other: '${count} ore fa',
	);
}

// Path: operation.menu
class _Translations$operation$menu$it extends Translations$operation$menu$en {
	_Translations$operation$menu$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'Mostra campi RST';
	@override String get showStateField => 'Mostra campo Stato';
	@override String get showGridField => 'Mostra campo Locatore';
	@override String get showOptionalFields => 'Mostra campi di logging opzionali';
	@override String get includeOurExchange => 'Includi il nostro scambio nei campi di logging';
	@override String get showDeletedQsos => 'Mostra QSO eliminati';
	@override String get showDeletedOps => 'Mostra operazioni eliminate';
	@override String get showQsoNumbers => 'Mostra Numeri QSO';
	@override String get lookupAllQsos => 'Cerca tutti i QSO';
	@override String get loggingSettingsTitle => 'Impostazioni di Logging';
	@override String get actionsSection => 'Azioni';
}

// Path: operation.layout
class _Translations$operation$layout$it extends Translations$operation$layout$en {
	_Translations$operation$layout$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aggiungi un Pannello';
	@override String get availableSection => 'Pannelli disponibili';
	@override String panelSettings({required Object panel}) => 'Impostazioni di ${panel}';
	@override String get panelSettingsAction => 'Impostazioni del Pannello';
	@override String get panelImportFile => 'Importa da File…';
	@override String get panelExportFile => 'Esporta su File…';
	@override String panelFileSaved({required Object location}) => 'Salvato in ${location}';
	@override String panelFileFailed({required Object error}) => 'Impossibile salvare il file: ${error}';
	@override String panelFileUnreadable({required Object error}) => 'Impossibile leggere quel file: ${error}';
	@override String panelImportFailed({required Object panel}) => '${panel} non ha potuto usare quel file';
	@override String panelMenuFailed({required Object panel, required Object entry}) => '${panel} non ha potuto eseguire ${entry}';
	@override String panelSettingsFailed({required Object panel}) => '${panel} non ha potuto conservare le sue impostazioni';
	@override String get viewName => 'Vista Operazione';
	@override String get viewOptions => 'Opzioni di layout della vista';
	@override String get viewTitleBuiltIn => 'Questa vista è integrata nell\'app, così come il suo nome';
	@override String get resetOptions => 'Ripristina Valori Predefiniti';
	@override String get removePane => 'Rimuovi';
	@override String resetPaneConfirm({required Object panel}) => 'Ripristinare i valori predefiniti di ${panel}?';
	@override String get resetPaneConfirmBody => 'Titolo, intestazione e dimensione tornano ai valori predefiniti. Il resto del layout rimane com\'è.';
	@override String get resetViewConfirm => 'Ripristinare il layout predefinito di questa vista?';
	@override String get resetViewConfirmBody => 'I pannelli tornano alla disposizione predefinita, e le opzioni della vista e di ogni pannello tornano ai valori predefiniti.';
	@override String paneOptionsTitle({required Object panel}) => 'Impostazioni di Layout di ${panel}';
	@override String get paneTitle => 'Titolo';
	@override String get paneShowHeader => 'Mostra intestazione';
	@override String get paneShowHeaderTabset => 'Sempre visibile finché questo riquadro condivide un gruppo — l\'intestazione è il modo per raggiungere gli altri';
	@override String get paneInherit => 'Come l\'app';
	@override String get searchHint => 'Cerca pannelli';
	@override String get noPanelsMatch => 'Nessun pannello corrisponde alla ricerca.';
	@override String get nothingToAdd => 'Questa vista ha già tutti i pannelli possibili';
	@override String addPanel({required Object panel}) => 'Aggiungi ${panel}';
	@override String showPreview({required Object panel}) => 'Anteprima di ${panel}';
	@override String missingExtension({required Object name}) => 'Manca l\'estensione "${name}"';
	@override String get missingExtensionEnable => 'Abilita';
	@override String get missingExtensionInstall => 'Installa…';
	@override String get missingExtensionWontRun => 'Questa versione non può essere eseguita. Aggiornala in Impostazioni › Estensioni.';
	@override String get missingExtensionUnavailable => 'Non disponibile in questa app';
	@override String get missingExtensionNotInCatalog => 'Non presente nel catalogo';
	@override String get missingExtensionCatalogUnreachable => 'Impossibile raggiungere il catalogo. Riprova';
	@override String get missingExtensionFailed => 'Non ha funzionato. Riprova';
	@override String get previewUnavailable => 'Impossibile mostrare l\'immagine di anteprima di questo pannello.';
	@override String get nestedPaneTitle => 'Altro';
	@override late final _Translations$operation$layout$layouts$it layouts = _Translations$operation$layout$layouts$it._(_root);
	@override String get editLayout => 'Modifica Layout';
	@override String get editingLayout => 'Layout in Modifica';
	@override String get editingLayoutShort => 'In Modifica';
	@override String get revertLayout => 'Scarta le modifiche al layout';
	@override String get done => 'Fatto';
	@override String get layoutUnreadableTitle => 'Impossibile leggere il layout';
	@override String get layoutUnreadableBody => 'Impossibile leggere il tuo layout salvato, quindi al suo posto viene mostrata la disposizione predefinita. Non sostituirà il tuo originale finché non scegli di tenerla.';
	@override String get layoutUnreadableAction => 'Usa questo layout';
	@override String panelRenderFailed({required Object panel}) => 'Impossibile visualizzare ${panel}';
	@override String panelOverCharacters({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: ha inviato più di ${max} caratteri';
	@override String panelOverElements({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: la sua grafica ha più di ${max} elementi';
	@override String panelOverDepth({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: la sua grafica è annidata a più di ${max} livelli di profondità';
	@override String panelNotArtwork({required Object panel}) => 'Impossibile visualizzare ${panel}: la sua grafica non è autonoma';
	@override String panelOverLayers({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: la sua scena ha più di ${max} livelli';
	@override String panelOverControls({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: la sua scena ha più di ${max} controlli';
	@override String panelOverItems({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: una parte della sua scena ha più di ${max} voci';
	@override String panelOverStringLength({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: una stringa della scena supera i ${max} caratteri';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: il suo layout è annidato a più di ${max} livelli di profondità';
	@override String get panelRenderRetry => 'Riprova';
	@override String get panelActionFailed => 'Azione del pannello fallita. Riprova.';
	@override late final _Translations$operation$layout$panels$it panels = _Translations$operation$layout$panels$it._(_root);
	@override String get htmlPanelUnsupported => 'Questo pannello richiede una web view, che questa piattaforma non fornisce';
	@override String get htmlPanelUnsupportedOnWeb => 'Questo pannello richiede una sandbox che la versione web non può fornire';
}

// Path: operation.export
class _Translations$operation$export$it extends Translations$operation$export$en {
	_Translations$operation$export$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Esportazioni dell\'Operazione';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Esportazioni dell\'Operazione: ${n} QSO',
		other: 'Esportazioni dell\'Operazione: ${n} QSO',
	);
	@override String get logTitle => 'Esportazioni del Log';
	@override String get chaseTitle => 'Esportazioni di Caccia';
	@override String get filesTitle => 'Esportazioni su File';
	@override String get cloudSync => 'Sincronizzazione Cloud Ham2K';
	@override String get syncNow => 'Sincronizza ora';
	@override String get syncOff => 'La sincronizzazione è disattivata';
	@override String syncFailed({required Object error}) => 'Sincronizzazione fallita: ${error}';
	@override String get syncNotRun => 'La sincronizzazione non è stata eseguita. Controlla Sincronizzazione Cloud Ham2K nelle Impostazioni.';
	@override String get syncedOperation => 'L\'operazione è sincronizzata';
	@override String get unsyncedOperation => 'L\'operazione ha modifiche non sincronizzate';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} QSO in questa operazione',
		other: '${n} QSO in questa operazione',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} QSO da esportare',
		other: '${n} QSO da esportare',
	);
	@override String get progressTitle => 'Esportazione';
	@override String progressCount({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${done} di ${n} QSO',
		other: '${done} di ${n} QSO',
	);
	@override String qsosSynced({required Object total}) => 'Tutti i ${total} QSO sono sincronizzati';
	@override String qsosPending({required Object pending, required Object total}) => '${pending} di ${total} QSO in attesa di sincronizzazione';
	@override String eventsSynced({required Object total}) => '${total} marcatori di evento sincronizzati';
	@override String eventsPending({required Object pending, required Object total}) => '${pending} di ${total} marcatori di evento in sospeso';
	@override String get loading => 'Caricamento delle opzioni di esportazione…';
	@override String get noOptions => 'Nessun formato di esportazione disponibile (le estensioni si stanno ancora avviando?)';
	@override String get nothingLogged => 'Ancora niente da esportare — questa operazione non ha QSO.';
	@override String get share => 'Condividi';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Salva ${n} file',
		other: 'Salva ${n} file',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Condividi ${n} file',
		other: 'Condividi ${n} file',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Esporta ${n} file',
		other: 'Esporta ${n} file',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Scarica ${n} file',
		other: 'Scarica ${n} file',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Salva ${n} file combinato',
		other: 'Salva ${n} file combinati',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Salva ${n} file',
		other: 'Salva tutti i ${n} file',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Condividi ${n} file combinato',
		other: 'Condividi ${n} file combinati',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Condividi ${n} file',
		other: 'Condividi tutti i ${n} file',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Esporta ${n} file combinato',
		other: 'Esporta ${n} file combinati',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Esporta ${n} file',
		other: 'Esporta tutti i ${n} file',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Scarica ${n} file combinato',
		other: 'Scarica ${n} file combinati',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Scarica ${n} file',
		other: 'Scarica tutti i ${n} file',
	);
	@override String saveOne({required Object name}) => 'Salva ${name}';
	@override String shareOne({required Object name}) => 'Condividi ${name}';
	@override String exportOne({required Object name}) => 'Esporta ${name}';
	@override String downloadOne({required Object name}) => 'Scarica ${name}';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Archivia ${n} file',
		other: 'Archivia ${n} file',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Archivia ${n} file combinato',
		other: 'Archivia ${n} file combinati',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Archivia ${n} file',
		other: 'Archivia tutti i ${n} file',
	);
	@override String get settingsButton => 'Impostazioni di esportazione';
	@override String get settingsTitle => 'Impostazioni di Esportazione';
	@override late final _Translations$operation$export$compactFileNames$it compactFileNames = _Translations$operation$export$compactFileNames$it._(_root);
	@override late final _Translations$operation$export$includePrivateData$it includePrivateData = _Translations$operation$export$includePrivateData$it._(_root);
	@override String get resultTitle => 'Esportazione completata';
	@override String get resultFailedTitle => 'Esportazione fallita';
	@override String get resultPartialTitle => 'Esportazione incompleta';
	@override String get replaceTitle => 'Sostituire i file esistenti?';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${names} è già in questa cartella. Sostituirlo?',
		other: '${count} di questi file sono già in questa cartella: ${names}. Sostituirli?',
	);
	@override String get replaceConfirm => 'Sostituisci';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Impossibile creare questo file:',
		other: 'Impossibile creare questi file:',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Esportato ${n} file in ${path}',
		other: 'Esportati ${n} file in ${path}',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Esportato ${n} file: ${path}',
		other: 'Esportati ${n} file: ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Condiviso ${n} file',
		other: 'Condivisi ${n} file',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Scaricato ${n} file',
		other: 'Scaricati ${n} file',
	);
	@override String exportFailed({required Object error}) => 'Esportazione fallita: ${error}';
	@override late final _Translations$operation$export$stash$it stash = _Translations$operation$export$stash$it._(_root);
	@override late final _Translations$operation$export$push$it push = _Translations$operation$export$push$it._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$it extends Translations$operation$spots$en {
	_Translations$operation$spots$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Nessuno spot corrisponde ai filtri';
	@override String get disabledNoLocal => 'Spots disabilitati per questa operazione, nessun inserimento manuale';
	@override String get disabledLocalOff => 'Spots disabilitati per questa operazione, abilita Spots Locali in Impostazioni › Spotting';
	@override String error({required Object error}) => 'Caricamento spots fallito: ${error}';
	@override String get unknownBand => 'Altro';
	@override String get auto => 'Automatico';
	@override String autoValue({required Object value}) => 'Automatico (Attualmente ${value})';
	@override String valueAuto({required Object value}) => '${value} (Auto)';
	@override String get any => 'Qualsiasi';
	@override String get allBands => 'Tutte le Bande';
	@override String get allModes => 'Tutti i Modi';
	@override String get phoneAndCw => 'Fonia & CW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} spot',
		other: '${count} spots',
	);
	@override String spotsCountFiltered({required Object count, required Object total}) => 'Mostra ${count} di ${total} spots';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Aggiorna per vedere ${count} novità',
		other: 'Aggiorna per vedere ${count} novità',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} minuti';
	@override String get callsOfNote => 'Nominativi di Rilievo';
	@override String get yourSpots => 'I tuoi Spots';
	@override String get picks => 'Scelte degli Assistenti';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} spot nascosto da ${names}',
		other: '${count} spots nascosti da ${names}',
	);
	@override String get showHidden => 'Mostra';
	@override String get hideHidden => 'Nascondi';
	@override String get allSpots => 'Tutti gli Spots';
	@override late final _Translations$operation$spots$continents$it continents = _Translations$operation$spots$continents$it._(_root);
	@override late final _Translations$operation$spots$filters$it filters = _Translations$operation$spots$filters$it._(_root);
	@override String get unavailableTitle => 'Spots non disponibili';
	@override String unavailableText({required Object sources}) => 'Nessuna risposta da ${sources}.';
	@override String get failedTitle => 'Errore della fonte spot';
	@override String failedText({required Object sources}) => 'Errore restituito da ${sources}.';
	@override String get slideLogIt => 'Metti a log';
	@override String get slideIgnore => 'Ignora';
	@override String get slideRestore => 'Ripristina';
	@override late final _Translations$operation$spots$logConflict$it logConflict = _Translations$operation$spots$logConflict$it._(_root);
}

// Path: operation.import
class _Translations$operation$import$it extends Translations$operation$import$en {
	_Translations$operation$import$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => 'Integrazioni';
	@override String integrationSettingsButton({required Object title}) => 'Impostazioni di ${title}';
	@override String get manageIntegrationExtensions => 'Gestisci le tue estensioni di Integrazione…';
	@override String get importAdifAction => 'Importa QSO da ADIF';
	@override String get protocolStatusReceiving => 'Ricezione dati';
	@override String get protocolStatusNoData => 'Nessun dato ricevuto di recente';
	@override String protocolBindError({required Object error}) => 'Impossibile avviare l\'ascolto: ${error}';
	@override String get protocolPortShared => 'Porta in uso da un\'altra app';
	@override String captureFailed({required Object error}) => 'Impossibile salvare i QSO in arrivo, nuovo tentativo in corso: ${error}';
	@override String listenFor({required Object program}) => 'Ascolta ${program}';
	@override String listenerOffer({required Object program}) => 'Installa la sua estensione per catturare i QSO che ${program} mette a log';
	@override String get heardSectionTitle => 'In ascolto di QSO';
	@override String get senderThisComputer => 'Questo computer';
	@override String get senderNetwork => 'La rete';
	@override String get senderNothingHeard => 'Ancora niente';
	@override String senderComputer({required Object name, required Object address}) => '${name} (${address})';
	@override String get thisDeviceNoAddress => '(questo computer non è su nessuna rete)';
	@override String senderApps({required Object apps, required Object address}) => '${apps} su ${address}';
	@override String senderAppsThisComputer({required Object apps}) => '${apps} su questo computer';
	@override String senderAppsNetwork({required Object apps}) => '${apps} sulla rete';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} QSO aggiunto',
		other: '${count} QSO aggiunti',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} QSO in attesa',
		other: '${count} QSO in attesa',
	);
	@override String get senderAddToOperation => 'Aggiungi all\'operazione';
	@override String get senderAddToChasing => 'Aggiungi alla Caccia';
	@override String get senderStopAdding => 'Smetti di aggiungere';
	@override String stationMismatch({required Object call}) => 'Messo a log come ${call}, non come la stazione di questa operazione';
	@override String stationMismatchChasing({required Object call}) => 'Messo a log come ${call}, non come la stazione di caccia';
	@override String get discardAction => 'Scarta';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} nuovo QSO da ${programs}',
		other: '${count} nuovi QSO da ${programs}',
	);
	@override String get gapDialogTitle => 'Includere le catture precedenti?';
	@override String gapDialogBody({required Object count}) => 'Altri ${count} QSO erano stati catturati in precedenza, prima di un\'interruzione nei dati. Includere anche quelli?';
	@override String get gapDialogRecentOnly => 'Solo i recenti';
	@override String gapDialogIncludeAll({required Object count}) => 'Includi tutti i ${count}';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$it extends Translations$map$outlineIssue$en {
	_Translations$map$outlineIssue$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get link => 'Problemi?';
	@override String get title => 'Segnala un problema del contorno';
	@override String get reference => 'Quale contorno';
	@override String get severity => 'Quanto è grave?';
	@override String get minor => 'Dettaglio minore';
	@override String get major => 'Problema serio';
	@override String get explanation => 'Cosa c\'è che non va?';
	@override String get explanationHint => 'Cosa sbaglia il contorno, e dove';
	@override String get send => 'Invia';
	@override String get sending => 'Invio della segnalazione — grazie';
	@override String get copy => 'Copia segnalazione';
	@override String get notSent => 'Impossibile inviare la segnalazione';
	@override String get copied => 'Segnalazione copiata';
	@override String get notCopied => 'Impossibile copiare la segnalazione';
}

// Path: map.postcard
class _Translations$map$postcard$it extends Translations$map$postcard$en {
	_Translations$map$postcard$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get button => 'Cartolina dell\'Operazione';
	@override String title({required Object title}) => 'Cartolina per ${title}';
	@override String get portrait => 'Verticale';
	@override String get landscape => 'Orizzontale';
	@override String get square => 'Quadrata';
	@override String get save => 'Salva…';
	@override String get download => 'Scarica';
	@override String get share => 'Condividi';
	@override String get copy => 'Copia';
	@override String get copied => 'Copiata negli appunti';
	@override String saved({required Object path}) => 'Salvata in ${path}';
	@override String downloaded({required Object name}) => 'Scaricato ${name}';
	@override String savedMany({required Object count, required Object path}) => 'Salvate ${count} immagini in ${path}';
	@override String savedFiles({required Object names}) => 'Salvato: ${names}';
	@override String savePartial({required Object error, required Object names}) => '${error} — ${names} erano già stati salvati';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${error} — la prima pagina era già stata salvata',
		other: '${error} — le prime ${count} pagine erano già state salvate',
	);
	@override String get saveToPhotos => 'Salva in Foto';
	@override String get saveToGallery => 'Salva nella Galleria';
	@override String get saveToFiles => 'Salva su File…';
	@override String get savedToPhotos => 'Salvata in Foto';
	@override String savedManyToPhotos({required Object count}) => 'Salvate ${count} immagini in Foto';
	@override String get savedToGallery => 'Salvata nella galleria';
	@override String savedManyToGallery({required Object count}) => 'Salvate ${count} immagini nella galleria';
	@override String get photosDenied => 'L\'accesso a Foto è disattivato per questa app — consenti Aggiungi solo foto in Impostazioni';
	@override String get photosRestricted => 'L\'aggiunta a Foto è limitata su questo dispositivo, da Tempo di utilizzo o da un profilo del dispositivo';
	@override String downloadedMany({required Object count}) => 'Scaricamento di ${count} immagini — consentilo se il browser lo chiede';
	@override String get mapLeftOut => 'La mappa non si è caricata, quindi è stata omessa';
	@override String withMapLeftOut({required Object outcome}) => '${outcome} — la mappa non si è caricata, quindi è stata omessa';
	@override String continued({required Object title}) => '${title} (continua)';
	@override String get previousPage => 'Pagina precedente';
	@override String get nextPage => 'Pagina successiva';
	@override String pageOf({required Object page, required Object count}) => 'Pagina ${page} di ${count}';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} Q',
		other: '${count} Qs',
	);
	@override String get options => 'Opzioni Cartolina';
	@override String get bandLegend => 'Mostra la legenda delle bande';
	@override String get grayline => 'Mostra la grayline';
	@override String get sectionsAndOrder => 'Sezioni del Riepilogo e Ordine';
	@override String get sectionDays => 'Ogni giorno';
	@override String get reset => 'Ripristina';
	@override String failed({required Object error}) => 'Impossibile creare la cartolina: ${error}';
	@override String get mapNotReady => 'La mappa non ha finito di caricarsi. Controlla la connessione e riprova.';
	@override String saveFailed({required Object error}) => 'Impossibile salvare la cartolina: ${error}';
	@override String get copyFailed => 'Gli appunti non hanno accettato l\'immagine. Riprova.';
	@override String get shareFailed => 'Impossibile condividere la cartolina. Riprova.';
	@override String get fileName => 'cartolina';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$it extends Translations$activitiesView$gpsOrReference$en {
	_Translations$activitiesView$gpsOrReference$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Quale posizione dobbiamo usare?';
	@override String body({required Object distance, required Object ref}) => 'La tua posizione GPS è a ${distance} da ${ref}';
	@override String refBody({required Object ref, required Object distance, required Object other}) => '${ref} è a ${distance} da ${other}';
	@override String get gps => 'Posizione GPS';
	@override String get currentGps => 'Posizione GPS attuale';
	@override String get liveGps => 'Posizione GPS in tempo reale';
	@override String liveGpsNow({required Object grid}) => '${grid} adesso — si aggiorna ogni 5 minuti';
	@override String get liveGpsFailed => 'Impossibile cambiare la posizione GPS in tempo reale';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$it extends Translations$loggingControls$info$en {
	_Translations$loggingControls$info$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'Ancora nessun QSO… andiamo in aria!';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSO';
	@override String qsosInTime({required Object count, required Object time}) => '${count} in ${time}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/h';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} in pausa, ${active} attivo)';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/giorno';
	@override String sinceLast({required Object time}) => '${time} dall\'ultimo';
	@override String ratePer10({required Object rate}) => '${rate} Q/h per gli ultimi 10';
	@override String ratePer100({required Object rate}) => '${rate} Q/h per gli ultimi 100';
	@override String distanceTo({required Object distance}) => '${distance} verso';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) verso';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) verso';
	@override String distanceAway({required Object distance}) => '${distance} distante';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) distante';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) distante';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer}: ${notice}';
	@override String get noticeDupe => 'Duplicato!';
	@override String get noticeNewBand => 'Nuova Banda';
	@override String get noticeNewMode => 'Nuovo Modo';
	@override String get noticeNewDXCC => 'Nuovo DXCC';
	@override String get noticeNewState => 'Nuovo Stato';
	@override String get noticeNewProvince => 'Nuova Provincia';
	@override String get noticeNewDay => 'Nuovo Giorno';
	@override String get noticeNewRef => 'Nuova Ref';
	@override String get noticeNewMult => 'Nuovo Molt';
	@override String get noticeNewZone => 'Nuova Zona';
	@override String get noticeInvalidMode => 'Modo Errato';
	@override String get noticeInvalidBand => 'Banda Errata';
	@override String get noticeInvalidCategory => 'Non Lavorabile';
	@override String get noticeOverTime => 'Tempo Scaduto';
	@override String get noticeWorkedBefore => 'Già Lavorato';
	@override String get noticeNewPark => 'Nuovo Parco';
	@override String get noticeNewSection => 'Nuova Sezione';
	@override String get noticeBonusStation => 'Stazione Bonus!';
	@override String get noticeMissingExchange => 'Nessuno Scambio';
	@override String get noticeInvalidExchange => 'Scambio Errato';
	@override String get noticeUnknownEvent => 'Evento Sconosciuto';
	@override String get noticeIncompleteCall => 'Nominativo Incompleto — Non Conteggiato';
	@override String get noticeOurGrid => 'Imposta il Nostro Locatore';
	@override String get noticeRareCounty => 'Contea Rara!';
	@override String get noticeOurLocation => 'Imposta la Nostra Contea';
	@override String get noticeShortGrid => 'Locatore Troppo Corto';
}

// Path: qsoList.find
class _Translations$qsoList$find$it extends Translations$qsoList$find$en {
	_Translations$qsoList$find$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'Trova nel Log (${shortcut})';
	@override String get menuItemNoShortcut => 'Trova nel Log';
	@override String get hint => 'Numero QSO o nominativo';
	@override String get noMatches => 'Nessun risultato';
	@override String get noOperationQsos => 'Nessun QSO in questa operazione';
	@override String get noPeriodQsos => 'Nessun QSO in questo periodo';
	@override String get outsideQsosOne => '1 QSO fuori da questa operazione';
	@override String outsideQsosOther({required Object count}) => '${count} QSO fuori da questa operazione';
	@override String get pastQsosOne => '1 QSO precedente';
	@override String pastQsosOther({required Object count}) => '${count} QSO precedenti';
}

// Path: callInfo.history
class _Translations$callInfo$history$it extends Translations$callInfo$history$en {
	_Translations$callInfo$history$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '${n} negli ultimi 7 giorni';
	@override String today({required Object n}) => '${n} oggi';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} QSO',
		other: '${n} QSO',
	);
}

// Path: settings.theme
class _Translations$settings$theme$it extends Translations$settings$theme$en {
	_Translations$settings$theme$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modalità Tema';
	@override String get system => 'Segui le impostazioni di sistema';
	@override String get light => 'Chiaro';
	@override String get dark => 'Scuro';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$it extends Translations$settings$themeDescription$en {
	_Translations$settings$themeDescription$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get system => 'Segue le impostazioni di sistema';
	@override String get light => 'Sempre in Modalità Chiara';
	@override String get dark => 'Sempre in Modalità Scura';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$it extends Translations$settings$fontScaleOpts$en {
	_Translations$settings$fontScaleOpts$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => 'Più Piccolo--';
	@override String get smallestMinus => 'Più Piccolo-';
	@override String get smallest => 'Più Piccolo';
	@override String get smaller => 'Piccolo';
	@override String get normal => 'Normale';
	@override String get larger => 'Grande';
	@override String get largest => 'Più Grande';
	@override String get largestPlus => 'Più Grande+';
	@override String get largestPlusPlus => 'Più Grande++';
}

// Path: settings.keepDeviceAwake
class _Translations$settings$keepDeviceAwake$it extends Translations$settings$keepDeviceAwake$en {
	_Translations$settings$keepDeviceAwake$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mantieni il Dispositivo Attivo';
	@override String get descriptionOn => 'Resta attivo mentre sei nella vista di logging o è in corso una sincronizzazione';
	@override String get descriptionOff => 'Va in standby come al solito';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$it extends Translations$settings$layoutDensityOpts$en {
	_Translations$settings$layoutDensityOpts$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Automatica';
	@override String get densest => 'Più Densa';
	@override String get dense => 'Densa';
	@override String get normal => 'Normale';
	@override String get sparse => 'Ampia';
	@override String get sparsest => 'Più Ampia';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$it extends Translations$settings$distanceUnitsOpts$en {
	_Translations$settings$distanceUnitsOpts$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'Chilometri';
	@override String get miles => 'Miglia';
}

// Path: settings.logging
class _Translations$settings$logging$it extends Translations$settings$logging$en {
	_Translations$settings$logging$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logging';
	@override late final _Translations$settings$logging$leftieMode$it leftieMode = _Translations$settings$logging$leftieMode$it._(_root);
	@override late final _Translations$settings$logging$countryFlags$it countryFlags = _Translations$settings$logging$countryFlags$it._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$it countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$it._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$it suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$it._(_root);
	@override late final _Translations$settings$logging$showBearing$it showBearing = _Translations$settings$logging$showBearing$it._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$it showReverseBearing = _Translations$settings$logging$showReverseBearing$it._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$it swapLoggingFields = _Translations$settings$logging$swapLoggingFields$it._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$it swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$it._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$it trackOpStyle = _Translations$settings$logging$trackOpStyle$it._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$it trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$it._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$it alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$it._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$it autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$it._(_root);
	@override late final _Translations$settings$logging$defaultReport$it defaultReport = _Translations$settings$logging$defaultReport$it._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$it defaultReportCW = _Translations$settings$logging$defaultReportCW$it._(_root);
	@override String invalidReport({required Object example}) => 'Rapporto incompleto: scrivilo in cifre, come ${example}';
	@override late final _Translations$settings$logging$defaultReportFT8$it defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$it._(_root);
	@override late final _Translations$settings$logging$numbersRow$it numbersRow = _Translations$settings$logging$numbersRow$it._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$it numbersRowExtra = _Translations$settings$logging$numbersRowExtra$it._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$it numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$it._(_root);
	@override String get bands => 'Bande Preferite';
	@override String get modes => 'Modi Preferiti';
}

// Path: settings.catServer
class _Translations$settings$catServer$it extends Translations$settings$catServer$en {
	_Translations$settings$catServer$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Server CAT';
	@override String get description => 'Consente ad altre app (WSJT-X, logger, ecc.) di controllare la radio tramite Ham2K Power Logger.';
	@override String get protocol => 'Protocollo';
	@override late final _Translations$settings$catServer$protocolOpts$it protocolOpts = _Translations$settings$catServer$protocolOpts$it._(_root);
	@override String get port => 'Porta';
	@override String get openAccess => 'Accesso aperto';
	@override String get openAccessOn => 'Qualsiasi computer sulla rete locale può connettersi.';
	@override String get openAccessOff => 'Solo le app su questo computer possono connettersi.';
	@override String get allowTransmit => 'Consenti alle app di trasmettere';
	@override String allowTransmitOn({required Object minutes}) => 'Le app possono attivare il PTT della radio, per un massimo di ${minutes} minuti alla volta.';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'Le app su qualsiasi computer della rete locale possono attivare il PTT della radio, per un massimo di ${minutes} minuti alla volta.';
	@override String get allowTransmitOff => 'Le app non possono attivare il PTT della radio. Usa il VOX o la loro configurazione del PTT.';
	@override String get allowTransmitUnsupported => 'Ham2K Power Logger non può attivare il PTT della radio del VFO Principale, quindi le app non possono trasmettere attraverso di essa.';
	@override String get off => 'Disattivato.';
	@override String starting({required Object protocol}) => '${protocol}, avvio…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol} sulla porta ${port}. Client connessi: ${clients}.';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol} sulla porta ${port}, ma non è connessa nessuna radio del VFO Principale.';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol} non può mettersi in ascolto sulla porta ${port}: ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol} non può mettersi in ascolto sulla porta ${port}: un altro programma la sta usando, spesso ${protocol} stesso. Chiudi quel programma o scegli un\'altra porta.';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol} non può mettersi in ascolto sulla porta ${port}: questo computer non lo consente. Scegli una porta superiore a 1024.';
	@override String stopped({required Object protocol, required Object port}) => '${protocol} non è più in ascolto sulla porta ${port}. Nuovo tentativo…';
}

// Path: settings.cluster
class _Translations$settings$cluster$it extends Translations$settings$cluster$en {
	_Translations$settings$cluster$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'DX Cluster';
	@override String get description => 'Il server su cui le estensioni pubblicano gli spots e da cui li leggono, accedendo come operatore.';
	@override String get connect => 'Connetti al cluster';
	@override String get connectOn => 'Le estensioni si connettono al cluster quando ne hanno bisogno';
	@override String get connectOff => 'Niente si connette al cluster';
	@override String get nodeFilters => 'Imposta i filtri sul cluster';
	@override String get nodeFiltersOn => 'Le estensioni restringono ciò che il cluster ti invia, anche per gli altri tuoi programmi per il cluster';
	@override String get nodeFiltersOff => 'Il cluster invia tutto ciò che i suoi filtri per il tuo nominativo lasciano passare';
	@override String get console => 'Mostra Console';
	@override String get consoleDescription => 'Ciò che il cluster invia, e un posto dove digitare comandi';
	@override String get consoleTitle => 'Console del Cluster';
	@override String get consoleConnect => 'Connetti';
	@override String get consoleDisconnect => 'Disconnetti';
	@override String get consoleCommand => 'Comando';
	@override String get consoleEmpty => 'Ancora niente. Connettiti, o aspetta che un\'estensione usi il cluster.';
	@override String consoleRetry({required Object command}) => 'Nuovo invio: ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => 'Non inviato: ${command} (${reason})';
	@override String get server => 'Server del Cluster';
	@override String get selectServer => 'Seleziona Server';
	@override String get serverOther => 'Altro';
	@override String serverOtherIncomplete({required Object node}) => 'Ancora nessun host inserito, quindi gli spots vanno a ${node}';
	@override String get customHost => 'Server';
	@override String get customPort => 'Porta';
	@override String get password => 'Password';
	@override String get passwordDescription => 'Solo se necessaria';
	@override String passwordStored({required Object node}) => 'Password memorizzata per ${node}';
	@override String get scrollback => 'Righe conservate';
	@override String scrollbackOpt({required Object count}) => '${count} righe';
	@override String get connection => 'Connessione';
	@override String get statusIdle => 'Non connesso. Si connette quando un\'estensione ne ha bisogno. Tocca per provare.';
	@override String statusConnecting({required Object node}) => 'Connessione a ${node}…';
	@override String statusConnected({required Object node, required Object call}) => 'Connesso a ${node} come ${call}.';
	@override String statusFailed({required Object node, required Object reason}) => 'Impossibile connettersi a ${node}: ${reason}';
	@override String get statusUnsupported => 'Non disponibile nella versione web.';
	@override String get statusOff => 'Disattivato. Attiva Connetti al cluster per usarlo.';
	@override late final _Translations$settings$cluster$errors$it errors = _Translations$settings$cluster$errors$it._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$it extends Translations$settings$spotting$en {
	_Translations$settings$spotting$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotting';
	@override String get respotInterval => 'Re-spot automatico ogni';
	@override String minutes({required Object minutes}) => '${minutes} min';
	@override String get autoRespotByDefault => 'Re-spot automatico predefinito';
	@override String get autoRespotByDefaultOn => 'Abilita il re-spot automatico dopo la pubblicazione di qualsiasi spot';
	@override String get autoRespotByDefaultOff => 'Richiede un\'azione dell\'utente per abilitare il re-spot automatico';
	@override String get pulseBeforeRespot => 'Pulsazione prima di ogni re-spot automatico';
	@override String pulseBeforeRespotOn({required Object seconds}) => 'Il controllo Spotting pulsa in blu nei ${seconds} secondi che precedono ogni re-spot';
	@override String get pulseBeforeRespotOff => 'Nessuna pulsazione prima di un re-spot automatico';
	@override String get localSpots => 'Abilita gli spots locali';
	@override String get localSpotsDescription => 'Salva nell\'elenco degli spots i nominativi che senti';
	@override String get destinations => 'Destinazioni';
	@override String get destinationAll => 'Tutti gli spots';
	@override String get destinationQrvQrt => 'Solo QRV e QRT';
	@override String get destinationExceptAuto => 'Tutti tranne i re-spot automatici';
	@override String get destinationNone => 'Non inviare spots';
}

// Path: settings.radio
class _Translations$settings$radio$it extends Translations$settings$radio$en {
	_Translations$settings$radio$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Controllo CAT';
	@override String get loggingAndCat => 'Logging & CAT';
	@override String get tuningSection => 'Sintonia';
	@override String get keyerSection => 'Keyer';
	@override String get servicesSection => 'Servizi';
	@override String get stationConfigurationSection => 'Configurazione Stazione';
	@override String get moreSettings => 'Altre impostazioni di configurazione della stazione';
	@override late final _Translations$settings$radio$units$it units = _Translations$settings$radio$units$it._(_root);
	@override late final _Translations$settings$radio$pttKey$it pttKey = _Translations$settings$radio$pttKey$it._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$it smartVfoSnap = _Translations$settings$radio$smartVfoSnap$it._(_root);
	@override late final _Translations$settings$radio$snapDebounce$it snapDebounce = _Translations$settings$radio$snapDebounce$it._(_root);
	@override late final _Translations$settings$radio$snapLongMove$it snapLongMove = _Translations$settings$radio$snapLongMove$it._(_root);
	@override late final _Translations$settings$radio$snapMinMove$it snapMinMove = _Translations$settings$radio$snapMinMove$it._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$it snapMinSpeed = _Translations$settings$radio$snapMinSpeed$it._(_root);
	@override late final _Translations$settings$radio$enterSends$it enterSends = _Translations$settings$radio$enterSends$it._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$it keyerSpeed = _Translations$settings$radio$keyerSpeed$it._(_root);
	@override late final _Translations$settings$radio$cwMessages$it cwMessages = _Translations$settings$radio$cwMessages$it._(_root);
	@override late final _Translations$settings$radio$keyerControl$it keyerControl = _Translations$settings$radio$keyerControl$it._(_root);
	@override late final _Translations$settings$radio$voiceMessages$it voiceMessages = _Translations$settings$radio$voiceMessages$it._(_root);
	@override late final _Translations$settings$radio$voiceWords$it voiceWords = _Translations$settings$radio$voiceWords$it._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$it avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$it._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$it zeroBeatRange = _Translations$settings$radio$zeroBeatRange$it._(_root);
}

// Path: settings.help
class _Translations$settings$help$it extends Translations$settings$help$en {
	_Translations$settings$help$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aiuto & Risorse';
	@override String get description => 'Comunità e supporto';
	@override String get forums => 'Forum Ham2K';
	@override String get forumsDescription => 'Trova aiuto, dai feedback, discuti idee…';
	@override String get chat => 'Chat di Ham2K';
	@override String get chatDescription => 'Il server Discord per la nostra comunità online';
	@override String get youtube => 'Ham2K YouTube';
	@override String get youtubeDescription => 'Video e live stream';
	@override String get instagram => 'Ham2K Instagram';
	@override String get instagramDescription => 'Perché non puoi avere troppe foto…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => 'Seguici per notizie e aggiornamenti';
	@override String get contact => 'Contattaci';
	@override String get contactDescription => 'help@ham2k.com — ma prova prima i Forum o la Chat!';
}

// Path: settings.exports
class _Translations$settings$exports$it extends Translations$settings$exports$en {
	_Translations$settings$exports$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Esportazioni & Importazioni';
	@override String get fileOptions => 'Opzioni di Esportazione dei File';
	@override String get services => 'Servizi';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}: ${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$it extends Translations$settings$assistants$en {
	_Translations$settings$assistants$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Assistenti';
	@override String get on => 'Osserva mentre un\'operazione è aperta';
	@override String get off => 'Disattivati';
	@override String get connectedApps => 'App Connesse';
	@override String get connectedAppsHint => 'Le app agente su questo computer, come Claude o Gemini, possono connettersi a Ham2K Power Logger tramite il comando halo-mcp, con la tua approvazione.';
	@override String get setupCommand => 'Il comando halo-mcp';
	@override String get setupClaudeCode => 'Aggiungi a Claude Code';
	@override String get setupOtherApps => 'Aggiungi a un\'altra app agente';
	@override String get setupOtherAppsDescription => 'Copia la voce mcpServers che leggono Claude Desktop, Cursor, Gemini CLI e altri';
	@override String get setupCopied => 'Copiato negli appunti';
	@override String get setupNoCommand => 'Questa build di Ham2K Power Logger non include il comando halo-mcp.';
	@override String get setupMoveApp => 'Ham2K Power Logger è in esecuzione da una posizione temporanea. Sposta l\'app nella cartella Applicazioni e aprila da lì per configurare un\'app agente.';
	@override String connectedAppsPortInUse({required Object port}) => 'Un altro programma occupa la porta ${port}, oppure il sistema la riserva, quindi le app agente non possono connettersi.';
	@override String connectedAppsCannotListen({required Object port}) => 'Ham2K Power Logger non riesce a mettersi in ascolto sulla porta ${port}, quindi le app agente non possono connettersi. Continua a riprovare.';
	@override String get appWatch => 'Solo osservare';
	@override String get appChange => 'Osservare e apportare modifiche';
	@override String get appRemove => 'Rimuovi';
	@override String appConnected({required Object access}) => '${access} · connessa ora';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}, avviata da ${launcher}';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$it extends Translations$settings$agentLink$en {
	_Translations$settings$agentLink$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => 'Consentire l\'accesso a ${name}?';
	@override String body({required Object name}) => '${name} chiede di usare Ham2K Power Logger.';
	@override String bodyLauncher({required Object name, required Object launcher}) => '${name}, avviata da ${launcher}, chiede di usare Ham2K Power Logger.';
	@override String get watch => 'Osservare';
	@override String get watchDetail => 'Leggere le tue operazioni e i loro QSO, gli spots, la radio e i tuoi apparati, osservare quello che fai mentre metti a log e mostrare messaggi.';
	@override String get change => 'Apportare modifiche';
	@override String get changeDetail => 'Compilare il QSO, contrassegnare gli spots, controllare la radio e gli apparati, e modificare impostazioni e layout.';
	@override String stoppedWaiting({required Object name}) => '${name} ha smesso di attendere. Se lo consenti, entrerà alla prossima connessione.';
	@override String get warning => 'Consenti solo un\'app che hai avviato tu. Il nome è quello dichiarato dall\'app stessa, e puoi cambiare o rimuovere ciò che può fare in Impostazioni, sotto App Connesse.';
	@override String get deny => 'Non Consentire';
	@override String get allow => 'Consenti';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$it extends Translations$settings$extensionSections$en {
	_Translations$settings$extensionSections$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get activities => 'Attività';
	@override String get hunting => 'Caccia';
	@override String get contests => 'Contest';
	@override String get lookups => 'Ricerche';
	@override String get dashboard => 'Dashboard';
}

// Path: settings.map
class _Translations$settings$map$it extends Translations$settings$map$en {
	_Translations$settings$map$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mappe';
	@override late final _Translations$settings$map$style$it style = _Translations$settings$map$style$it._(_root);
	@override late final _Translations$settings$map$showCallsigns$it showCallsigns = _Translations$settings$map$showCallsigns$it._(_root);
	@override late final _Translations$settings$map$showGrayline$it showGrayline = _Translations$settings$map$showGrayline$it._(_root);
	@override late final _Translations$settings$map$movement$it movement = _Translations$settings$map$movement$it._(_root);
	@override late final _Translations$settings$map$framing$it framing = _Translations$settings$map$framing$it._(_root);
	@override late final _Translations$settings$map$styleOpts$it styleOpts = _Translations$settings$map$styleOpts$it._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$it extends Translations$settings$integrations$en {
	_Translations$settings$integrations$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Integrazioni';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$it extends Translations$settings$linkSenders$en {
	_Translations$settings$linkSenders$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Link da Altre App';
	@override String get unknownSender => 'Qualsiasi altra app';
	@override String get allowed => 'Consentito';
	@override String get denied => 'Negato';
	@override String get remove => 'Rimuovi';
}

// Path: settings.privacy
class _Translations$settings$privacy$it extends Translations$settings$privacy$en {
	_Translations$settings$privacy$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Privacy';
	@override late final _Translations$settings$privacy$shareAppData$it shareAppData = _Translations$settings$privacy$shareAppData$it._(_root);
	@override late final _Translations$settings$privacy$shareOpData$it shareOpData = _Translations$settings$privacy$shareOpData$it._(_root);
	@override String get privacyPolicy => 'Informativa sulla Privacy';
	@override String get termsOfService => 'Termini di Servizio';
}

// Path: settings.sync
class _Translations$settings$sync$it extends Translations$settings$sync$en {
	_Translations$settings$sync$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sincronizzazione Cloud';
	@override String get moreSettings => 'Altre impostazioni di sincronizzazione';
	@override String get enable => 'Abilita la Sincronizzazione';
	@override String get deviceKey => 'Chiave del Dispositivo';
}

// Path: settings.peers
class _Translations$settings$peers$it extends Translations$settings$peers$en {
	_Translations$settings$peers$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Altri Dispositivi';
	@override String get enable => 'Connetti ad altri dispositivi';
	@override String get enableDescription => 'Consente di condividere operazioni, logging, CAT e GPS con altri dispositivi sulla rete locale';
	@override String get bleEnable => 'Connetti via Bluetooth';
	@override String get bleDescription => 'Usa il Bluetooth LE per connettersi anche senza rete locale';
	@override String get thisDevice => 'Questo Dispositivo';
	@override String get deviceName => 'Nome';
	@override String get deviceNameHint => 'Come gli altri dispositivi vedono questo dispositivo';
	@override String get pairedDevices => 'Dispositivi Collegati';
	@override String get noPairedDevices => 'Ancora nessun dispositivo collegato. Attiva questa opzione su un altro dispositivo di questa rete per collegarli.';
	@override String deviceListProblem({required Object error}) => 'Impossibile leggere i tuoi dispositivi collegati: ${error}';
	@override String get nearby => 'Nei dintorni';
	@override String get connected => 'Connesso';
	@override String get viaBluetooth => 'via Bluetooth';
	@override String get connecting => 'Connessione in corso…';
	@override String get syncing => 'Sincronizzazione…';
	@override String get waitingForThem => 'In attesa dell\'altro dispositivo';
	@override String get notConnected => 'Non connesso';
	@override String get wantsToPair => 'vuole condividere questa operazione';
	@override String get allow => 'Consenti';
	@override String get link => 'Collega';
	@override String get reject => 'Rifiuta';
	@override String get forget => 'Dimentica';
	@override String forgetTitle({required Object name}) => 'Dimenticare ${name}?';
	@override String get forgetBody => 'Smetterà di sincronizzarsi con questo dispositivo. Potrai consentirlo di nuovo più tardi, e i contatti già a log vengono mantenuti.';
	@override String pairTitle({required Object name}) => 'Collegamento con ${name}';
	@override String get pairBody => 'Questo dispositivo è sulla tua rete locale e vuole connettersi.';
	@override String get pairBodyBle => 'Questo dispositivo è nei dintorni e vuole connettersi via Bluetooth LE.';
	@override String get pairIdLabel => 'ID del Dispositivo';
	@override String get pairWarning => 'Collega solo dispositivi che riconosci. Qualsiasi dispositivo su questa rete può inviare una richiesta.';
	@override String get pairWarningBle => 'Collega solo dispositivi che riconosci. Qualsiasi dispositivo nei dintorni può inviare una richiesta.';
	@override String problem({required Object error}) => 'Impossibile raggiungere la rete locale: ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth: ${error}';
	@override String statusConnected({required Object device}) => 'Connesso a ${device}';
	@override String statusLost({required Object device}) => 'Connessione persa con ${device}';
	@override String statusLeft({required Object device}) => '${device} è uscito';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Impossibile salvare qui 1 contatto da ${device}. È stato saltato per consentire la sincronizzazione del resto del log.',
		other: 'Impossibile salvare qui ${formatted} contatti da ${device}. Sono stati saltati per consentire la sincronizzazione del resto del log.',
	);
	@override String statusPerma({required Object connected, required Object linked}) => 'Altri Dispositivi: ${connected} di ${linked} connessi';
	@override String get screenEnable => 'Condividi schermi e finestre';
	@override String get screenDescription => 'Consente ad altri dispositivi di mostrare schermi o finestre di questo computer';
	@override String get screenSources => 'Schermi e Finestre';
	@override String get screenRefresh => 'Aggiorna l\'elenco';
	@override String get screenUnsupportedPlatform => 'Questo dispositivo non può condividere il suo schermo. macOS può farlo; ogni dispositivo può mostrare uno schermo condiviso da un altro.';
	@override String get screenUnsupportedVersion => 'Per condividere uno schermo serve macOS 12.3 o successivo. Questo dispositivo può comunque mostrare uno schermo condiviso da un altro.';
	@override String get screenNeedsPermission => 'macOS richiede la tua autorizzazione a registrare lo schermo prima che questa app possa condividerne uno.';
	@override String get screenGrantPermission => 'Chiedi l\'autorizzazione';
	@override String get screenRelaunchAfterGranting => 'Consentilo in Impostazioni di Sistema, sotto Privacy e sicurezza → Registrazione schermo, poi esci e riapri questa app — macOS comunica la modifica a un\'app solo al suo avvio successivo.';
	@override String screenProblem({required Object error}) => 'Condivisione schermo: ${error}';
	@override String get screenChooseTitle => 'Scegli Cosa Condividere';
	@override String get screenChooseButton => 'Scegli cosa condividere…';
	@override String get screenTabScreens => 'Schermi';
	@override String get screenTabApps => 'App';
	@override String get screenTabWindows => 'Finestre';
	@override String get screenTabEmpty => 'Non è stato trovato nulla di questo tipo.';
	@override String get screenSharedSummaryNone => 'Non hai ancora scelto nulla.';
	@override String get screenThisDevice => 'Questo dispositivo';
	@override String screenSharedTo({required Object devices}) => 'Mostrato su ${devices}';
	@override String get screenSharedToNobody => 'Non mostrato';
	@override String screenStopSharing({required Object name}) => 'Smetti di condividere ${name}';
}

// Path: settings.supporter
class _Translations$settings$supporter$it extends Translations$settings$supporter$en {
	_Translations$settings$supporter$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} è un Sostenitore di Ham2K';
	@override String couldBeSupporter({required Object call}) => '${call} potrebbe essere un Sostenitore di Ham2K';
	@override String get contribute => 'Contribuisci';
	@override String badge({required Object year}) => 'Badge Sostenitore ${year}';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$it extends Translations$settings$syncPanel$en {
	_Translations$settings$syncPanel$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'Abbonamento';
	@override String get subscribe => 'Abbonati';
	@override String get subscribeDescription => 'Il piano gratuito sincronizza i tuoi ultimi 7 giorni tra due dispositivi a velocità limitata. Un abbonamento sincronizza tutte le tue operazioni tra tutti i tuoi dispositivi alla massima velocità.';
	@override String get subscribed => 'Abbonato';
	@override String get subscribedDescription => 'Grazie per esserti abbonato! Tutto si sincronizza alla massima velocità tra tutti i tuoi dispositivi. Tocca per gestire.';
	@override String get purchasePending => 'Completa l\'acquisto nel tuo browser. Comparirà qui una volta concluso.';
	@override String subscriptionRefused({required Object error}) => 'Il server di sincronizzazione non ha accettato l\'abbonamento: ${error}';
	@override String get purchaseUnavailable => 'Gli acquisti vanno sul tuo account di sincronizzazione, che non è stato possibile raggiungere. Riprova quando sarai di nuovo in rete.';
	@override String get manageUnavailable => 'La pagina di gestione del tuo abbonamento non può essere aperta in questo momento. Un abbonamento acquistato su un telefono si gestisce nell\'app store di quel telefono.';
	@override String get configuration => 'Configurazione della Sincronizzazione';
	@override String get enableTitle => 'Sincronizza con Ham2K Log Filer';
	@override String get enabledDescription => 'Fa il backup e sincronizza il tuo log tra i dispositivi';
	@override String get disabledDescription => 'Disattivata — resta solo su questo dispositivo';
	@override String get syncing => 'Sincronizzazione in corso';
	@override String get account => 'Account';
	@override String get refresh => 'Aggiorna';
	@override String get switchAccounts => 'Cambia Account';
	@override String get switchAccountsDescription => 'Collega questo dispositivo a un altro account con un codice QR o via email';
	@override String get connectionRequests => 'Richieste di collegamento';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Un dispositivo è in attesa di unirsi a questo account',
		other: '${n} dispositivi sono in attesa di unirsi a questo account',
	);
	@override String get accountEmailTitle => 'Email dell\'account';
	@override String accountEmailSent({required Object email}) => 'Conferma inviata a ${email}. Apri il link ricevuto per completare la modifica.';
	@override String get resendConfirmation => 'Reinvia l\'Email di Conferma';
	@override String resendConfirmationDescription({required Object email}) => 'In attesa di ${email}';
	@override String accountEmailResent({required Object email}) => 'Inviata di nuovo a ${email}.';
	@override String get deviceLinked => 'Quel dispositivo è ora collegato a questo account.';
	@override String get checking => 'Controllo…';
	@override String get notLinked => 'Non ancora collegato';
	@override String linkedAccount({required Object account, required Object id}) => '${account} (#${id})';
	@override String get replaceDialogTitle => 'Sostituire i dati locali?';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} operazione',
		other: '${n} operazioni',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} QSO',
		other: '${n} QSO',
	);
	@override String get counts => 'Dati Sincronizzati';
	@override String countsLocal({required Object qsos, required Object operations}) => 'Questo dispositivo: ${qsos} · ${operations}';
	@override String countsPending({required Object items}) => 'In attesa di caricamento: ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'Questo dispositivo: controllo…';
	@override String get countsServerChecking => 'Server: controllo…';
	@override String get countsServerUnavailable => 'Server: non disponibile';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'Fa il backup di ${operations} e ${qsos} e li cancella da questo dispositivo, poi scarica al loro posto i dati dell\'account. Il backup resta nel database di questo dispositivo.';
	@override String get replace => 'Sostituisci';
	@override String get pendingBannerTitle => 'Rilevato un nuovo account Ham2K Log Filer';
	@override String get pendingBannerBody => 'Mantieni le operazioni e i QSO esistenti su questo dispositivo e uniscili all\'account, oppure sostituiscili con i dati dell\'account (in entrambi i casi un backup resta su questo dispositivo).';
	@override String get combine => 'Combina';
	@override String get authIssueTitle => 'La sincronizzazione non riesce a connettersi';
	@override String get authIssueText => 'Ham2K Log Filer continua a rifiutare questo dispositivo. Controlla il tuo nominativo nelle impostazioni di Sincronizzazione.';
	@override String stuckTitle({required Object time}) => 'Log senza backup da ${time}';
	@override String get stuckText => 'La sincronizzazione continua a fallire. Ciò che metti a log resta su questo dispositivo finché non riesce.';
	@override String get openSettings => 'Apri le impostazioni di Sincronizzazione';
}

// Path: settings.accounts
class _Translations$settings$accounts$it extends Translations$settings$accounts$en {
	_Translations$settings$accounts$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Account, Servizi & Fonti di Dati';
	@override String get none => 'Nessuna estensione attiva con account';
	@override String get notConfigured => 'Non configurato';
	@override String get connected => 'Connesso';
	@override String get cancelLogin => 'Annulla l\'accesso';
	@override String get openInBrowser => 'Apri nel Browser';
	@override String loggedInAs({required Object identity}) => 'Accesso effettuato come ${identity}';
	@override String get pressSaveToKeep => 'Premi Salva per mantenere connesso questo account.';
	@override String connectedTo({required Object label}) => 'Connesso a ${label}';
	@override String get connect => 'Connetti';
	@override String signsInAt({required Object host, required Object extension}) => 'Accede su ${host}, per ${extension}';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'Questo accesso è registrato a nome di ${owner}, quindi ${extension} non può usarlo';
	@override String oauthAnsweredByAnother({required Object extension}) => 'Un altro servizio ha risposto all\'accesso di ${extension}, che è stato quindi interrotto';
	@override String get disconnect => 'Disconnetti';
	@override String get connectedAs => 'Connesso come';
	@override String get test => 'Prova';
	@override String get chooseFile => 'Scegli File…';
	@override String get removeFile => 'Rimuovi';
	@override String get noFileChosen => 'Nessun file scelto';
	@override String get fileChosen => 'File scelto';
	@override String fileTooLarge({required Object name, required Object size}) => '${name} è troppo grande: questo account accetta un file fino a ${size} KB';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name} è troppo grande: questo account accetta un file fino a ${size} byte';
	@override String fileUnreadable({required Object error}) => 'Impossibile leggere quel file: ${error}';
	@override String fileEmpty({required Object name}) => '${name} è vuoto';
	@override String get certificatePassword => 'Password di questo file di certificato';
	@override String certificateWrongPassword({required Object name}) => 'La password non apre ${name}';
	@override String certificateNoKey({required Object name}) => '${name} non contiene una chiave privata, quindi non può firmare. Salva di nuovo il certificato, con la sua chiave';
	@override String certificateNotPkcs12({required Object name}) => '${name} non è un file di certificato (.p12)';
	@override String certificateUnsupported({required Object name}) => '${name} contiene un certificato con cui questa app non può firmare';
	@override String certificateNotOnDevice({required Object name}) => 'Questo dispositivo non ha la chiave per ${name}. Scegli di nuovo il file per firmare da qui';
	@override String saveFailed({required Object error}) => 'Salvataggio fallito: ${error}';
	@override String loginFailed({required Object error}) => 'Accesso fallito: ${error}';
	@override String get lookupFailed => 'Gli account non sono disponibili in questo momento — riprova tra poco';
	@override String get browserLoginTitle => 'Completa l\'accesso con il tuo browser web';
	@override String get relayLoginWaiting => 'In attesa che tu completi l\'accesso — proseguirà automaticamente quando avrai finito.';
	@override String get loginNoResponse => 'Questo dispositivo non ha ancora ricevuto risposta dall\'accesso. Se hai già completato nel browser, annulla e prova a connetterti di nuovo.';
	@override String get relayLoginNotOpened => 'Ham2K Power Logger non è riuscito ad aprire automaticamente il tuo browser. Usa il pulsante qui sotto per aprire tu stesso la pagina di accesso.';
	@override String get relayLoginUnavailable => 'Impossibile raggiungere il server di sincronizzazione necessario per completare l\'accesso. Controlla la connessione e riprova.';
	@override String get loginIncompleteResponse => 'Quel tentativo di accesso non è stato completato correttamente. Per favore prova a connetterti di nuovo.';
	@override String tokenExchangeFailed({required Object status}) => 'il servizio di accesso ha rifiutato di scambiare il codice (HTTP ${status})';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'il servizio di accesso ha rifiutato di scambiare il codice (HTTP ${status}: ${code})';
	@override String get tokenReplyUnreadable => 'il servizio di accesso ha risposto senza i token';
	@override String get noKeyringTitle => 'Impossibile salvare gli accessi agli account';
	@override String get noKeyringText => 'Ham2K Power Logger non riesce a raggiungere un servizio portachiavi su questo computer, quindi gli accessi agli account non possono essere salvati né letti — la connessione di un account fallirà finché il problema non sarà risolto. Installa e avvia **gnome-keyring**, **KWallet** o **KeePassXC**, oppure sblocca il portachiavi che hai già, poi riavvia. Logging, esportazioni e file di dati non ne risentono; la sincronizzazione del log resta disattivata nel frattempo.';
	@override String get noKeyringInline => 'Impossibile salvare gli accessi: il portachiavi di questo computer non è raggiungibile. Installa e avvia gnome-keyring, KWallet o KeePassXC, oppure sblocca quello che hai.';
	@override String get noSecureStorageInline => 'Impossibile salvare gli accessi: l\'archiviazione sicura di questo computer non è raggiungibile.';
}

// Path: settings.station
class _Translations$settings$station$it extends Translations$settings$station$en {
	_Translations$settings$station$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configurazione Stazione & Controllo CAT';
	@override String get none => 'Nessun apparato configurato';
	@override String get add => 'Aggiungi';
	@override String get addTitle => 'Aggiungi apparato';
	@override String get searchHint => 'Cerca apparati';
	@override String get noMatches => 'Nessun apparato corrispondente';
	@override String get detectedEquipment => 'Apparati Rilevati';
	@override String discoveryUnavailable({required Object error}) => 'Impossibile mettersi in ascolto delle radio: ${error}';
	@override String get edit => 'Modifica apparato';
	@override String get name => 'Nome';
	@override String get nameDescription => 'Come lo chiami tu — "Radio Sinistra". Opzionale.';
	@override String get transport => 'Connessione';
	@override String get transportOther => 'Altro…';
	@override String get speExpertNotes => '- **Chiudi prima il programma Term di SPE.** La porta dell\'amplificatore accetta un solo programma alla volta, e le sue porte USB e RS-232 non possono essere usate contemporaneamente.\n- **Il comando Accendi tiene acceso l\'amplificatore.** Alza la linea DTR della porta e la mantiene alta, come fa il programma di SPE, e questo amplificatore lo ricorda, quindi a ogni connessione viene alzata di nuovo. Finché è alta, l\'interruttore di accensione dell\'amplificatore non può spegnerlo. Il comando Spegni la abbassa e spegne l\'amplificatore. Anche chiudere l\'app o scollegare il cavo può spegnerlo.\n- **L\'amplificatore sceglie da solo la banda** in base al CAT o ai dati di banda della radio, come fa senza l\'app. Banda Giù e Banda Su servono solo a cambiarla a mano.';
	@override String get serialTcpNotes => 'Un bridge seriale di rete (ser2net, un server di porte seriali, socat) espone la porta seriale dell\'apparato su un socket TCP, e l\'app gli parla attraverso il bridge come attraverso un cavo. Inserisci l\'indirizzo e la porta del bridge, non quelli dell\'apparato.\n\n- **Solo modalità raw.** Un bridge in modalità telnet o RFC 2217 aggiunge i propri byte al flusso, che l\'apparato legge come dati senza senso. In ser2net, imposta l\'accepter della connessione su `tcp` semplice, senza `telnet`.\n- **È il bridge a impostare la velocità**, che deve corrispondere a quella dell\'apparato, come con un cavo. Imposta Velocità in Impostazioni Avanzate sullo stesso valore, così l\'app regola il proprio ritmo su quella linea. Anche una linea che l\'apparato richiede di mantenere alta, come RTS su un Kenwood o DTR su un amplificatore SPE, deve mantenerla il bridge: l\'app non può muoverla.\n- **Un client alla volta.** La maggior parte dei bridge accetta una sola connessione per porta e chiude subito qualsiasi altra. La connessione allora fallisce con il motivo indicato dal bridge oppure, quando non ne dà alcuno, dice che qualcos\'altro potrebbe avere la porta, come un logger, WSJT-X o rigctld in stazione.\n- **L\'app attende mezzo secondo dopo la connessione** prima di inviare qualcosa, mentre il bridge apre la porta seriale: un bridge scarta ciò che arriva prima.';
	@override String get serialTcpBaudRateDescription => 'La velocità a cui il bridge fa funzionare la porta seriale della radio: la velocità CAT della radio. È l\'impostazione del bridge a determinarla; questa dice all\'app quanto è veloce quella linea.';
	@override String get moreBand => 'Altro';
	@override String get host => 'Indirizzo';
	@override String get hostDescription => 'L\'hostname o l\'indirizzo IP della radio sulla tua rete.';
	@override String get port => 'Porta';
	@override String get hostRequired => 'L\'indirizzo è obbligatorio';
	@override String get portInvalid => 'La porta deve essere tra 1 e 65535';
	@override String get listenPort => 'Porta di Ascolto';
	@override String get listenPortDescription => 'La porta verso cui invia l\'app che condivide il GPS.';
	@override String listeningOn({required Object port}) => 'In ascolto sulla porta ${port}';
	@override String get connect => 'Connetti';
	@override String get disconnect => 'Disconnetti';
	@override String get stopConnecting => 'Interrompi il tentativo';
	@override String get remove => 'Rimuovi';
	@override String removeTitle({required Object name}) => 'Rimuovere ${name}?';
	@override String get removeMessage => 'Lo rimuove solo dall\'app. Le impostazioni dell\'apparato restano invariate.';
	@override String unknownType({required Object typeKey}) => 'Tipo di apparato non riconosciuto "${typeKey}"';
	@override String get report => 'Segnala';
	@override String get reportTitle => 'Segnala questa radio';
	@override String get reportIntro => 'Dicci quale radio è davvero e com\'è andata. La tua segnalazione diventa una scheda letta dal team Ham2K, e ciò che scrivi su come l\'hai fatta funzionare potrebbe aiutare il prossimo operatore con lo stesso apparato.';
	@override String get reportManufacturer => 'Produttore';
	@override String get reportManufacturerDescription => 'Chi la produce — Icom, Yaesu, Kenwood, Elecraft…';
	@override String get reportManufacturerRequired => 'Il produttore è obbligatorio';
	@override String get reportModel => 'Modello';
	@override String get reportModelDescription => 'Il modello, come lo chiama la radio stessa — "IC-7300", "FT-991A".';
	@override String get reportModelRequired => 'Il modello è obbligatorio';
	@override String get reportOutcome => 'Com\'è andata?';
	@override String get reportOutcomeWorks => 'Ha funzionato bene';
	@override String get reportOutcomeIssues => 'Ha funzionato, con problemi';
	@override String get reportOutcomeFails => 'Non ha funzionato per niente';
	@override String get reportOutcomeRequired => 'Per favore dicci com\'è andata';
	@override String get reportComments => 'Commenti';
	@override String get reportCommentsPlaceholder => 'Cosa ha funzionato, cosa no, qualsiasi cosa ti abbia sorpreso.';
	@override String get reportHints => 'Suggerimenti per la risoluzione dei problemi';
	@override String get reportHintsPlaceholder => 'Vuoi suggerire qualche consiglio per la risoluzione dei problemi ad altri utenti?';
	@override String get reportSend => 'Invia segnalazione';
	@override String get reportSending => 'Invio della segnalazione…';
	@override String reportSent({required Object ref}) => 'Grazie — la tua segnalazione è stata registrata come ${ref}.';
	@override String get reportSentNoRef => 'Grazie — la tua segnalazione è stata inviata.';
	@override String reportFailed({required Object error}) => 'La segnalazione non è stata inviata: ${error}';
	@override String get troubleshootingNotes => 'Note per la Risoluzione dei Problemi';
	@override String get mainVfo => 'VFO Principale';
	@override String get serialPort => 'Porta seriale';
	@override String get serialPortDescription => 'La porta su cui appare l\'interfaccia CAT della radio.';
	@override String get serialPortRequired => 'Scegli una porta seriale';
	@override String serialPortOrdinal({required Object n, required Object total}) => 'porta ${n} di ${total}';
	@override String get serialPortSuggested => 'suggerita';
	@override String get serialPortJustNow => 'Connessa di recente';
	@override String get serialPortNoDriver => 'nessun driver';
	@override String get serialDeviceRequest => 'Aggiungi un dispositivo USB…';
	@override String get bleDevice => 'Dispositivo Bluetooth LE';
	@override String get bleDeviceDescription => 'Il bridge seriale attraverso cui è collegata la radio, come un LiNK500MP in Mode 4 o un adattatore seriale BLE.';
	@override String get bleScan => 'Cerca dispositivi Bluetooth LE…';
	@override String get bleScanNoneFound => 'Nessun dispositivo Bluetooth LE trovato. Controlla che il bridge sia acceso, vicino e nella sua modalità Bluetooth LE (Mode 4 su un LiNK500MP).';
	@override String bleScanFailed({required Object reason}) => 'Impossibile eseguire la scansione Bluetooth LE: ${reason}';
	@override String get bleOff => 'Il Bluetooth è disattivato.';
	@override String get bleDenied => 'L\'autorizzazione Bluetooth non è stata concessa. Consentila nelle impostazioni di sistema, poi riprova.';
	@override String get bleUnsupported => 'Questo dispositivo non ha il Bluetooth LE.';
	@override String get bleStarting => 'Il Bluetooth si sta ancora avviando. Riprova tra un momento.';
	@override String get bleConnectFailed => 'Impossibile raggiungere il dispositivo Bluetooth LE. Controlla che sia acceso, vicino e non connesso a un\'altra app.';
	@override String bleNoSerialService({required Object services}) => 'Questo dispositivo Bluetooth LE non ha un servizio seriale che l\'app riconosca. Per favore segnalalo indicando i suoi servizi: ${services}';
	@override String get baudRate => 'Velocità (baud)';
	@override String get baudRateDescription => 'Deve corrispondere al menu CAT della radio. Se non corrisponde, la radio restituisce dati senza senso e nessun errore.';
	@override String get serialRtsHigh => 'Mantieni RTS alto';
	@override String get serialRtsHighDescription => 'Solo per una radio che attende RTS prima di rispondere, come una Yaesu con CAT RTS attivato. Su Digirig, SignaLink e la maggior parte dei cavi autocostruiti RTS è il PTT, e mantenerlo alto manda in trasmissione.';
	@override String get serialDtrHigh => 'Mantieni DTR alto';
	@override String get serialDtrHighDescription => 'Solo per un\'interfaccia CAT alimentata dal DTR, come alcuni cavi RS-232 per l\'FT-817. Su molti cavi DTR manipola il CW o attiva il PTT, e mantenerlo alto manda in trasmissione.';
	@override String get serialUsbDriver => 'Driver del chip USB';
	@override String get serialUsbDriverDescription => 'Automatico riconosce la maggior parte degli adattatori. Scegli il chip solo per un adattatore che l\'elenco delle porte indica senza driver — il nome è sulla confezione o in un elenco dei dispositivi USB.';
	@override String get serialUsbDriverAuto => 'Automatico';
	@override String get civAddress => 'Indirizzo CI-V della radio';
	@override String get civAddressDescription => 'Esadecimale, come mostrato nel menu CI-V della radio. L\'IC-705 esce di fabbrica con A4.';
	@override String get civAddressInvalid => 'Un indirizzo CI-V è di due cifre esadecimali, da 01 a FF';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'Slice ${letter} su questa app';
	@override String flexSliceOnApp({required Object letter, required Object app}) => 'Slice ${letter} su ${app}';
	@override String flexSliceOnAppAt({required Object letter, required Object app, required Object station}) => 'Slice ${letter} su ${app} presso ${station}';
	@override String flexSliceAt({required Object letter, required Object station}) => 'Slice ${letter} presso ${station}';
	@override String get flexNewSlice => 'Nuova Slice';
	@override String get flexNewSliceRefused => 'La radio non ha aperto una nuova slice';
	@override String get flexCloseSliceRefused => 'La radio non ha chiuso la slice';
	@override String get flexStationRefused => 'La radio ha rifiutato questa app come stazione';
	@override String flexSliceOtherStation({required Object station}) => 'Trasmissione non avviata: si sta ancora cercando di raggiungere ${station}, che controlla la slice';
	@override String audioProblemOutput({required Object name}) => 'Impossibile ascoltare qui: l\'uscita ${name} non è connessa';
	@override String get audioProblemOutputOpen => 'Impossibile ascoltare qui: l\'uscita audio non si è aperta';
	@override String get audioProblemRoute => 'Impossibile ascoltare qui: questa app non è riuscita a instradare il proprio audio';
	@override String audioProblemReceiveCard({required Object name}) => 'Impossibile ascoltare qui: la scheda audio ${name} non è connessa';
	@override String get audioProblemReceiveCardOpen => 'Impossibile ascoltare qui: la sua scheda audio non si è aperta';
	@override String get audioProblemDaxChannels => 'Impossibile ascoltare qui: tutti i canali DAX della radio sono occupati';
	@override String get audioProblemStream => 'Impossibile ascoltare qui: la radio ha rifiutato il suo flusso audio';
	@override String get audioProblemStreamUnanswered => 'Impossibile ascoltare qui: la radio non ha risposto alla richiesta del suo audio';
	@override String audioProblemMicrophone({required Object name}) => 'Impossibile parlare qui: il microfono ${name} non è connesso';
	@override String get audioProblemMicrophoneOpen => 'Impossibile parlare qui: il microfono non si è aperto';
	@override String get audioProblemTalkStream => 'Impossibile parlare qui: la radio ha rifiutato il flusso del microfono';
	@override String audioProblemTalkCard({required Object name}) => 'Impossibile parlare qui: la scheda audio ${name} non è connessa';
	@override String get audioProblemTalkCardOpen => 'Impossibile parlare qui: la sua scheda audio non si è aperta';
	@override String get audioProblemTalkCardRefused => 'Impossibile trasmettere: la radio non ha accettato l\'audio del computer';
	@override String get audioProblemTalkNotReady => 'Impossibile parlare qui per ora: la radio non ha ancora accettato il flusso del microfono';
	@override String get audioProblemIpv4 => 'L\'audio non può passare da questo computer: raggiungi la radio tramite un indirizzo IPv4';
	@override String get audioProblemEngine => 'L\'audio non può passare da questo computer: il motore audio di questa app non si è avviato';
	@override String get flexStationNameComputer => 'Nome SmartSDR di questo computer';
	@override String get flexStationNameDevice => 'Nome SmartSDR di questo dispositivo';
	@override String get flexStationNameDescription => 'Il nome sotto cui SmartSDR e le altre stazioni della radio elencano le slice di questa app. Se lasciato vuoto, è il nome di questo sistema.';
	@override String get flexCloseSlice => 'Chiudi Slice';
	@override String get flexSliceInvalid => 'Scegli una delle slice della radio, da A a H';
	@override String flexSliceMissing({required Object letter}) => 'La slice ${letter} non è in uso su questa radio — scegli un\'altra slice, o creala in SmartSDR';
	@override String get listenToAudio => 'Ascolta l\'Audio';
	@override String get fullDuplex => 'Full Duplex';
	@override String get fullDuplexOn => 'Le altre slice della radio continuano a ricevere mentre trasmette';
	@override String get fullDuplexOff => 'Le altre slice della radio vengono silenziate mentre trasmette';
	@override String get fullDuplexRefused => 'La radio ha rifiutato di cambiare il Full Duplex';
	@override String get audioMixing => 'Mixaggio Audio';
	@override String get audioVolume => 'Volume';
	@override String get audioOutput => 'Uscita';
	@override String get audioOutputDefault => 'L\'uscita predefinita del sistema';
	@override String audioDevicesUnlisted({required Object name}) => '${name} (impossibile elencare i dispositivi)';
	@override String get audioOnThisComputer => 'Su Questo Computer';
	@override String get audioOnThisDevice => 'Su Questo Dispositivo';
	@override String get audioOnTheRadio => 'Sulla Radio';
	@override String audioThroughCard({required Object name}) => 'Tramite ${name}';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}: ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'S';
	@override String get audioBalanceRightShort => 'D';
	@override String audioBalanceOf({required Object name}) => 'Bilanciamento di ${name}';
	@override String get audioBalanceCentered => 'Centrato';
	@override String audioBalanceLeft({required Object percent}) => '${percent}% a sinistra';
	@override String audioBalanceRight({required Object percent}) => '${percent}% a destra';
	@override String audioMute({required Object name}) => 'Silenzia ${name}';
	@override String audioUnmute({required Object name}) => 'Riattiva l\'audio di ${name}';
	@override String get audioMixAllMuted => 'Silenziato';
	@override String audioMixMuted({required Object names}) => 'Silenziati: ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name} (non connesso)';
	@override String get receiveAudioDelay => 'Buffer massimo dell\'audio in ricezione';
	@override String get receiveAudioDelayDescription => 'Di quanto l\'audio può restare indietro rispetto alla radio per assorbire i rallentamenti di una rete trafficata. Più corto è più immediato, ma si interrompe più spesso, soprattutto in Wi-Fi.';
	@override String get receiveAudioDelay40 => 'Corto, fino a 40 ms (rete cablata)';
	@override String get receiveAudioDelay100 => 'Medio, fino a 100 ms';
	@override String get receiveAudioDelay250 => 'Lungo, fino a 250 ms (Wi-Fi)';
	@override String get receiveAudioDelay500 => 'Lunghissimo, fino a 500 ms';
	@override String get microphone => 'Microfono';
	@override String get microphoneDefault => 'L\'ingresso predefinito del sistema';
	@override String get channelNotInUse => 'non in uso';
	@override String get channelHeldByUnknown => 'in uso da parte di un altro programma';
	@override String get flexNoSlices => 'Questa radio non ha comunicato alcuna slice — controlla che SmartSDR sia in esecuzione e che questo client possa iscriversi';
	@override String get spectrumUnsupported => 'Questa radio non invia lo spettro via CAT';
	@override String get spectrumRequiresBaud => 'Richiede il CAT a 115200 bps';
	@override String get spectrumNoRadio => 'Nessuna radio connessa';
	@override String get spectrumWaiting => 'In attesa dello spettro della radio…';
	@override String get spectrumUnavailable => 'La visualizzazione dello spettro non è disponibile';
	@override String get spectrumScopeUnavailable => 'Questo SDR non è disponibile';
	@override String spectrumScopeFollows({required Object radio}) => 'Questo SDR sta seguendo ${radio}';
	@override String get spectrumFlexNoSlice => 'Il Flex non ha una slice libera per mostrare la banda di questa radio';
	@override String get spectrumFlexNotConnected => 'Il Flex non è connesso';
	@override String get spectrumFlexRefused => 'Il Flex ha rifiutato di aprire una slice per mostrare la banda di questa radio';
	@override String get spectrumFlexSliceDisconnected => 'Una delle slice del Flex è disconnessa';
	@override String get spectrumFlexOwnSlice => 'Questa radio è una delle slice del Flex, con un proprio scope';
	@override String get spectrumNoDaxChannel => 'Tutti i canali DAX IQ di questa radio sono in uso';
	@override String get spectrumNoPanadapter => 'Questa slice non ha un panadapter sulla radio';
	@override String spectrumStreamRefused({required Object code}) => 'La radio ha rifiutato un flusso DAX IQ (errore ${code})';
	@override String get spectrumNoUdp => 'I dati dello spettro della radio non raggiungono questo dispositivo';
	@override String get spectrumTciNoIq => 'Nessun IQ in arrivo dal server TCI. Thetis lo invia dalla versione 2.10.3.13 in poi.';
	@override String get spectrumK4Unavailable => 'Impossibile ricevere lo spettro LAN del K4. Nuovo tentativo…';
	@override String get spectrumK4RemoteUnavailable => 'Impossibile ricevere lo spettro remoto del K4';
	@override String get spectrumScopeRefused => 'La radio ha rifiutato i comandi dello scope';
	@override String get spectrumOutOfRange => 'Lo scope della radio è impostato fuori dall\'intervallo che può mostrare';
	@override String get spectrumBandUnsupported => 'Lo scope della radio non può essere mostrato su questa banda';
	@override String spectrumCropped({required Object why}) => 'Ritagliato da una scansione più ampia. ${why}';
	@override String spectrumCroppedCap({required Object max}) => '${max} scansioni più strette di questa radio sono già in esecuzione';
	@override String get spectrumNoSweepToSpare => 'La radio non ha altre scansioni disponibili';
	@override String get spectrumSweepFailed => 'Questa scansione più stretta ha smesso di funzionare';
	@override String get civScopeAdjust => 'Regola automaticamente il bandscope';
	@override String get civScopeAdjustApp => 'Lascia che sia questa app a regolare il bandscope';
	@override String get civScopeAdjustRadio => 'Usa le impostazioni del bandscope della radio così come sono';
	@override String get spectrumSdrNoRadio => 'In attesa della frequenza della radio collegata…';
	@override String get spectrumSdrNotConnected => 'L\'SDR non è connesso';
	@override String get spectrumSdrNoIf => 'Imposta la frequenza IF della radio nelle impostazioni di questo SDR';
	@override String get spectrumSdrUnreachable => 'L\'SDR non può sintonizzarsi dove si trova la radio, oppure un altro programma lo tiene sintonizzato altrove';
	@override String get spectrumSdrServerClosed => 'La connessione al server SDR è terminata. Potrebbe essere occupato, non avere un ricevitore collegato o essere irraggiungibile';
	@override String get sdrTuning => 'Ingresso antenna';
	@override String get sdrTuningDescription => 'Da dove arriva il segnale del ricevitore. Con la propria antenna si sintonizza da solo per seguire la radio; sull\'uscita IF della radio resta sulla IF.';
	@override String get sdrTuningIndependent => 'La propria antenna';
	@override String get sdrTuningIfTap => 'L\'uscita IF della radio';
	@override String get sdrIfHz => 'Frequenza IF (Hz)';
	@override String get sdrIfHzDescription => 'Solo per un\'uscita IF: la frequenza a cui la sintonia della radio si trova sulla sua IF, ad esempio 68330000 su un FT-817.';
	@override String get sdrIfInverted => 'IF invertita';
	@override String get sdrGainDb => 'Guadagno (dB)';
	@override String get sdrGainDbDescription => 'Lascia vuoto per il guadagno automatico del ricevitore.';
	@override String get sdrOffsetHz => 'Offset di frequenza (Hz)';
	@override String get sdrOffsetHzDescription => 'Aggiunto a ogni frequenza inviata al ricevitore, per un upconverter: 125000000 per un Ham It Up.';
	@override String get sdrPpm => 'Correzione di frequenza (ppm)';
	@override String get rtlDirectSampling => 'Campionamento diretto';
	@override String get rtlDirectSamplingDescription => 'Per le HF con un RTL-SDR V3 senza upconverter. Un RTL-SDR V4 arriva alle HF anche senza.';
	@override String get rtlDirectSamplingOff => 'Disattivato';
	@override String get rtlDirectSamplingI => 'Ramo I';
	@override String get rtlDirectSamplingQ => 'Ramo Q';
	@override String get rtlTcpNotAServer => 'Questo non è un server rtl_tcp';
	@override String get rtlTcpNotes => 'Si connette a un **server rtl_tcp che esegui tu stesso** sul computer a cui è collegata la chiavetta.\n\n- **Avvialo** con `rtl_tcp -a 0.0.0.0` così che le altre macchine possano raggiungerlo; sulla stessa macchina basta `rtl_tcp` da solo.\n- **La porta** è 1234 a meno che tu non l\'abbia avviato con `-p`.\n- **Un programma alla volta:** rtl_tcp serve un solo client. L\'app si connette solo mentre è aperta una visualizzazione dello spettro, e si scollega qualche secondo dopo la sua chiusura.\n- **Su Android**, l\'app *SDR driver* esegue lo stesso server sul telefono.';
	@override String get rspTcpNotes => 'Si connette a un **server rsp_tcp che esegui tu stesso** sul computer a cui è collegato l\'RSP, con l\'API di SDRplay installata lì.\n\n- **Avvialo** con `rsp_tcp -a 0.0.0.0`.\n- **La porta** è 1234 a meno che tu non l\'abbia avviato con `-p`.\n- **Un programma alla volta:** il server accetta un solo client. L\'app si connette solo mentre è aperta una visualizzazione dello spettro.';
	@override String get spyServerNoDevice => 'Lo SpyServer non ha un ricevitore collegato';
	@override String get spyServerNotAServer => 'Questo non è uno SpyServer, o non è una versione con cui questa app può comunicare';
	@override String get spyServerGarbled => 'Impossibile leggere il flusso dello SpyServer';
	@override String get spyServerNoSpectrum => 'Lo SpyServer non sta inviando uno spettro';
	@override String get spyServerGain => 'Passo di guadagno';
	@override String get spyServerGainDescription => 'Da 0 fino al passo più alto del ricevitore. Lascia vuoto per mantenere il guadagno impostato sul server. Solo il primo programma connesso al server può cambiarlo.';
	@override String get sdrUsbSerial => 'Numero di serie';
	@override String get sdrUsbSerialDescription => 'Quale ricevitore, quando ne è collegato più di uno. Lascia vuoto per usare il primo trovato.';
	@override String get sdrUsbGain => 'Passo di guadagno';
	@override String get sdrUsbGainDescription => 'Da 0 a 21. Lascia vuoto per il guadagno automatico del ricevitore.';
	@override String sdrUsbOpenFailed({required Object why}) => 'Impossibile aprire il ricevitore: ${why}';
	@override String get sdrUsbUnavailable => 'Questa build dell\'app non può usare ricevitori via USB';
	@override String get sdrUsbSdrplayMissing => 'L\'API di SDRplay non è installata. Installa il software di SDRplay per questo computer, poi riprova';
	@override String get sdrUsbSdrplayOnMac => 'Su un Mac, un ricevitore SDRplay si connette tramite rsp_tcp: aggiungilo come SDRplay in rete';
	@override String get sdrUsbLost => 'Il ricevitore si è fermato. È ancora collegato?';
	@override String get sdrUsbNotes => 'Apre il ricevitore sulla USB di questo computer, senza altro software in esecuzione.\n\n- **Può usarlo un solo programma alla volta.** Chiudi prima SDR#, SDR++ o SpyServer.\n- **Su Windows**, se non viene trovato, il ricevitore ha bisogno del driver WinUSB: installalo con Zadig, o con l\'installer dei driver fornito con SDR#.\n- **Su Linux**, il ricevitore ha bisogno di una regola udev per essere aperto senza root, ad esempio in `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` per un Airspy R2 o Mini, e `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` per un Airspy HF+. Poi scollegalo e ricollegalo.';
	@override String get sdrUsbSdrplayNotes => 'Apre un ricevitore SDRplay tramite l\'**API di SDRplay**, fornita con il software di SDRplay per Windows e Linux: installa prima quello.\n\n- **Può usarlo un solo programma alla volta.** Chiudi prima SDRuno, SDRconnect o SDR++.\n- **Su un Mac**, connetti invece il ricevitore tramite `rsp_tcp`, e aggiungilo come SDRplay in rete.\n- Un RSPduo viene usato come un solo ricevitore, sul suo primo tuner.';
	@override String get spyServerNotes => 'Si connette allo **SpyServer di Airspy**, in esecuzione sul computer a cui è collegato il ricevitore, oppure a uno pubblico.\n\n- **La porta** è 5555 a meno che lo `spyserver.config` del server non dica altrimenti.\n- **Il server calcola lo spettro** e invia poche decine di kilobyte al secondo, quindi funziona anche via internet.\n- **Solo il primo programma connesso può risintonizzare il ricevitore.** Mentre ne è connesso un altro, la visualizzazione mostra solo ciò su cui il ricevitore è già sintonizzato.\n- **Se si connette e cade subito,** il server è pieno o non ha un ricevitore collegato.';
	@override String get n3fjpNoRig => 'N3FJP non ha un\'interfaccia radio configurata, quindi segue ciò che viene digitato in N3FJP, non una radio';
	@override String get winkeyerKeyPort => 'Uscita di manipolazione';
	@override String get winkeyerKeyPortDescription => 'A quale dei due jack di uscita del keyer è collegata la tua radio.';
	@override String winkeyerKeyPortLabel({required Object n}) => 'Porta ${n}';
	@override String get winkeyerPtt => 'Usa il PTT del keyer';
	@override String get winkeyerPttDescription => 'Attiva la linea PTT sullo stesso jack, per un amplificatore o una radio che lo richiede. Lascia disattivato per una radio manipolata dal suo jack del tasto.';
	@override String get winkeyerNoAnswer => 'Nessun WinKeyer ha risposto su questa porta';
	@override String get winkeyerStoppedAnswering => 'Il WinKeyer ha smesso di rispondere durante l\'invio; il messaggio è stato scartato';
	@override String get icomControlPort => 'Porta di controllo (UDP)';
	@override String get icomControlPortDescription => 'La Control Port (UDP) della radio — 50001 a meno che non sia stata cambiata nelle sue impostazioni di rete, o inoltrata su un\'altra.';
	@override String get icomSerialPort => 'Porta seriale (UDP)';
	@override String get icomSerialPortDescription => 'La Serial Port (UDP) della radio — 50002 a meno che non sia stata cambiata nelle sue impostazioni di rete, o inoltrata su un\'altra.';
	@override String get icomPortsDiffer => 'Le porte di controllo e seriale devono essere diverse';
	@override String get radioUser => 'Nome utente della radio';
	@override String get radioPass => 'Password della radio';
	@override String get radioLoginDescription => 'Le credenziali di Network → Remote della radio, non la password del tuo WiFi.';
	@override String get radioUserRequired => 'Il nome utente per il controllo remoto della radio è obbligatorio';
	@override String get connectFailedBridgeClosed => 'Il bridge ha chiuso subito la connessione. Un altro programma in stazione potrebbe occupare la porta della radio: un logger, WSJT-X o rigctld.';
	@override String connectFailedBridgeSaid({required Object said}) => 'Il bridge ha chiuso subito la connessione, dicendo “${said}”.';
	@override String get connectFailedBusy => 'Il dispositivo è in uso';
	@override String get connectFailedDenied => 'Accesso negato';
	@override String get connectFailedDevice => 'Dispositivo non trovato';
	@override String get connectFailedUnsupported => 'Nessun driver riconosce il chip di questo adattatore USB. Se sai quale chip è, sceglilo in Driver del chip USB nelle Impostazioni Avanzate.';
	@override String get connectFailedLines => 'Impossibile mantenere RTS/DTR come impostati, quindi la porta è stata chiusa. Un altro programma potrebbe aver lasciato attivo l\'handshake hardware — scollega e ricollega il cavo.';
	@override String get connectFailedNetwork => 'Impossibile trovare la radio sulla rete. Controlla il suo indirizzo e che sia accesa e raggiungibile.';
	@override String connectFailedListenPort({required Object port}) => 'La porta ${port} su questo dispositivo è già in uso. Chiudi qualsiasi altra cosa in ascolto su quella porta, oppure cambia porta.';
	@override String connectFailedListen({required Object port}) => 'Impossibile mettersi in ascolto sulla porta ${port}. Scegli una porta da 1024 a 65535.';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => 'Impossibile mettersi in ascolto sulla porta ${port}: ${detail}';
	@override String get gpsdNoDevice => 'gpsd non ha un ricevitore GPS';
	@override String gpsdSaid({required Object message}) => 'gpsd ha rifiutato: ${message}';
	@override String get gpsWaiting => 'In attesa di dati NMEA';
	@override String connectFailedReplyPort({required Object port}) => 'La porta ${port} su questo dispositivo è già in uso, e le risposte arrivano lì. Chiudi qualsiasi altra cosa in ascolto su quella porta — compreso un altro nodo PstRotator — oppure cambia porta.';
	@override String get connectFailedTimeout => 'La radio non ha risposto in tempo. Controlla che sia accesa e raggiungibile.';
	@override late final _Translations$settings$station$models$it models = _Translations$settings$station$models$it._(_root);
	@override late final _Translations$settings$station$transports$it transports = _Translations$settings$station$transports$it._(_root);
	@override String get troubleshootingTitle => 'Se la radio si connette ma non mostra la frequenza';
	@override String get ft891Troubleshooting => 'La radio riceve i comandi ma non risponde. Quasi sempre è uno di questi casi:\n\n- **CAT RTS disattivato sulla radio, oppure Mantieni RTS alto attivato.** Con **CAT RTS** attivo (menu **05-08** dell\'FT-891), la radio resta muta finché RTS è basso — può rispondere una volta all\'apertura della porta, poi più nulla. Scegliendo la porta USB della radio stessa si attiva **Mantieni RTS alto** nelle Impostazioni Avanzate. Su un Digirig, un SignaLink o la maggior parte dei cavi autocostruiti RTS è il PTT, e mantenerlo alto manda in trasmissione il tuo trasmettitore: in quel caso disattiva invece CAT RTS sulla radio.\n- **La velocità deve corrispondere** al CAT RATE della radio (menu **05-06**). Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.';
	@override String get yaesuBinaryTroubleshootingTitle => 'Se la radio si connette ma non mostra la frequenza';
	@override String get yaesuBinaryTroubleshooting => 'Questa radio usa il vecchio CAT Yaesu a cinque byte, e non risponde affatto quando qualcosa non va. Quasi sempre è uno di questi casi:\n\n- **Il cavo deve convertire i livelli.** Il jack CAT sul retro non è RS-232 né USB; serve un CT-62 o un adattatore equivalente. Un semplice cavo audio o dati non funziona per il CAT.\n- **La velocità deve corrispondere** al menu CAT RATE della radio (**#14** su un FT-817, **#19** su un FT-857 o FT-897). Se non corrisponde, la radio non restituisce nulla, e mai un errore.\n- **Non lasciare mai che qualcosa alzi RTS o DTR su questa porta.** Sulla maggior parte dei cavi per queste radio quelle linee sono PTT e manipolazione. L\'eccezione è una vecchia interfaccia alimentata dal DTR: per quella attiva **Mantieni DTR alto** nelle Impostazioni Avanzate.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n\nQuesto driver è stato scritto a partire dalla tabella CAT pubblicata da Yaesu e non è stato provato su nessuna di queste radio. Se funziona solo in parte, vale la pena segnalarlo.';
	@override String get tenTecTroubleshootingTitle => 'Se la radio si connette ma non mostra la frequenza';
	@override String get tenTecEagleTroubleshooting => '- **La porta USB-B sul retro è il collegamento CAT.** La radio appare come porta seriale USB; su Windows serve il driver USB to UART di Ten-Tec, che in Gestione dispositivi appare come "USB to UART (COMx)".\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta, e così anche il programma di aggiornamento firmware di Ten-Tec.\n- **Impostare la larghezza del filtro dall\'app la toglie alla manopola BW** finché la radio non viene spenta e riaccesa. La radio funziona così.\n\nQuesto driver è stato scritto a partire dalla guida di riferimento per programmatori di Ten-Tec. Se funziona solo in parte, vale la pena segnalarlo, indicando la versione del firmware dal menu della radio.';
	@override String get tenTecOrionTroubleshooting => '- **Usa un cavo seriale DB-9 diritto** verso la porta SERIAL DATA, non un null-modem.\n- **Questa voce mantiene RTS alto**, perché l\'Orion usa RTS e CTS come handshake. Su un\'interfaccia che attiva il PTT da RTS, come un Digirig, disattiva Mantieni RTS alto nelle Impostazioni Avanzate, altrimenti la radio trasmette appena l\'app si connette.\n- **Il CW dall\'app richiede il keyer interno della radio attivo.** Se è disattivato, la radio ignora ciò che l\'app invia.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n\nQuesto driver è stato scritto a partire dalla guida di riferimento per programmatori di Ten-Tec e non è stato provato su un Orion. Se funziona solo in parte, vale la pena segnalarlo, indicando la versione del firmware dal menu della radio.';
	@override String get tenTecNoCw => 'Il firmware di questa radio non accetta il CW dall\'app. Ten-Tec lo ha aggiunto nel firmware Orion 1.366.';
	@override String get tenTecKeyerOff => 'Il keyer interno della radio è disattivato, quindi ignora il CW inviato dall\'app. Attiva il keyer nel menu della radio.';
	@override String get guohetecTroubleshootingTitle => 'Se la radio si connette ma non mostra la frequenza';
	@override String get guohetecTroubleshooting => 'Il Q900 ha due protocolli CAT, e questa voce usa quello nativo invece dell\'imitazione dell\'FT-817. Scegli qui **Guohetec Q900**, non un FT-817 — l\'imitazione supporta meno comandi, e la radio non dice quale sta usando.\n\n- **Il cavo USB-C è il collegamento CAT**, e collega anche la scheda audio. Su questo la velocità non conta; la porta ignora qualunque valore impostato.\n- **Non lasciare mai che qualcosa alzi RTS o DTR su questa porta.** Su un cavo seriale quelle linee sono PTT e manipolazione.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n- **Una radio di seconda generazione si comporta diversamente** da una di prima. Tieni premuto Menu, poi About: HW 2.0 è la seconda generazione.\n\nQuesto driver è stato scritto a partire dal protocollo pubblicato dal produttore e non è stato provato su nessuna di queste radio. Se funziona solo in parte, vale la pena segnalarlo.';
	@override String get thetisTroubleshootingTitle => 'Se la radio non si connette, o si connette ma non segue';
	@override String get thetisTroubleshooting => 'Si connette a **Thetis**, il programma che gestisce la radio, non alla radio stessa: un ANAN non ha un CAT proprio.\n\n- **Il server CAT di Thetis deve essere in esecuzione.** In Thetis, Setup → Serial/Network/Midi CAT → Network, spunta **Server Running**. Non è il server TCI, che è un\'altra cosa.\n- **La porta** è 13013 a meno che tu non l\'abbia cambiata lì.\n- **Da un altro computer**, il server di Thetis deve essere in ascolto sul suo indirizzo di rete anziché su 127.0.0.1, e il suo firewall deve lasciar passare la porta.\n- **La potenza nominale** è quella erogata a pieno pilotaggio: 100 W sulla maggior parte degli ANAN, 200 W sull\'8000DLE, 10 W sul 10E. L\'app imposta la potenza come frazione di questa.\n- **I messaggi CW escono tramite il keyer CWX di Thetis.** Se uno non esce, apri la finestra CWX in Thetis e riprova.\n\nQuesta voce è stata scritta a partire dal riferimento CAT pubblicato di Thetis e non è stata provata su una radio. Se funziona solo in parte, vale la pena segnalarlo.';
	@override String get tciTroubleshootingTitle => 'Se la radio non si connette, o si connette ma non segue';
	@override String get thetisTciTroubleshooting => 'Si connette a **Thetis**, il programma che gestisce la radio, tramite **TCI**, non alla radio stessa: un ANAN non ha un CAT proprio. Il **server TCI** di Thetis deve essere in esecuzione; si configura nel Setup di Thetis, separatamente dal suo server CAT TCP/IP. Il bandscope richiede Thetis 2.10.3.13 o successivo.';
	@override String get expertSdrTciTroubleshooting => 'Si connette a **ExpertSDR3**, il programma che gestisce la radio, tramite **TCI**. Il **server TCI** di ExpertSDR3 deve essere attivato nelle sue impostazioni.';
	@override String get tciTroubleshooting => '- **La porta** è 50001 a meno che tu non l\'abbia cambiata lì. ExpertSDR2 usava 40001.\n- **Da un altro computer**, il server deve essere in ascolto sul suo indirizzo di rete anziché su 127.0.0.1, e il suo firewall deve lasciar passare la porta.\n- **La potenza nominale** è quella erogata a pieno pilotaggio. L\'app imposta la potenza come frazione di questa.\n\nQuesta voce è stata scritta a partire dalla specifica TCI e non è stata provata su una radio. Se funziona solo in parte, vale la pena segnalarlo.';
	@override String get yaesuTroubleshootingTitle => 'Se la radio si connette ma non mostra la frequenza';
	@override String get yaesuTroubleshooting => 'La radio riceve i comandi ma non risponde. Quasi sempre è uno di questi casi:\n\n- **CAT RTS deve essere su OFF sulla radio.** Se è attivo, la radio attende una linea di handshake che l\'app mantiene bassa. Su un Digirig, un SignaLink o la maggior parte dei cavi autocostruiti quella stessa linea è il PTT, quindi alzarla manderebbe in trasmissione il tuo trasmettitore. Sulla porta USB della radio stessa, l\'alternativa è **Mantieni RTS alto** nelle Impostazioni Avanzate. Dove si trova questa impostazione dipende dal modello (menu **05-08** su un FT-891).\n- **La velocità deve corrispondere** al menu CAT RATE della radio. Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n- **I modi seguono la tabella dell\'FT-891.** La maggior parte della gamma Yaesu vi corrisponde, ma una radio che numera i modi in modo diverso mostrerà e imposterà quello sbagliato per quei modi. La frequenza non ne risente.';
	@override String get ftdx3000Troubleshooting => '**Il menu 037 CAT SELECT deve essere su USB** per il CAT tramite la porta USB della radio; se è impostato su RS232C, il CAT è sul connettore posteriore.\n\nQuesta voce è stata scritta in base alla documentazione CAT pubblicata e non è stata provata su un FTDX3000. Se funziona solo in parte, vale la pena segnalarlo.';
	@override String get yaesuRs232Troubleshooting => 'La radio riceve i comandi ma non risponde. Quasi sempre è uno di questi casi:\n\n- **Il connettore CAT è RS-232.** Servono un adattatore USB-seriale e un cavo DB-9 diritto — un cavo null-modem scambia le linee, e la radio non riceve mai nulla.\n- **CAT RTS deve essere su OFF sulla radio.** Se è attivo, la radio attende una linea di handshake che l\'app mantiene bassa, a meno che **Mantieni RTS alto** non sia attivo nelle Impostazioni Avanzate.\n- **La velocità deve corrispondere** al menu CAT RATE della radio. Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n\nQuesta voce è stata scritta in base alla documentazione CAT pubblicata e non è stata provata su nessuna di queste radio. Se funziona solo in parte, vale la pena segnalarlo.';
	@override String get yaesuUsbTroubleshooting => 'La radio riceve i comandi ma non risponde. Quasi sempre è uno di questi casi:\n\n- **Usa la prima delle due porte USB della radio.** Il CAT è normalmente sulla prima (la porta COM **Enhanced** su Windows); la seconda (**Standard**) è per il PTT e la manipolazione. Il selettore indica la prima ogni volta che riesce a distinguerle.\n- **CAT RTS disattivato sulla radio, oppure Mantieni RTS alto attivato.** Con il menu **CAT RTS** della radio attivo, la radio resta muta finché RTS è basso — può rispondere una volta all\'apertura della porta, poi più nulla. Scegliendo la porta USB della radio stessa si attiva **Mantieni RTS alto** nelle Impostazioni Avanzate. Su un Digirig, un SignaLink o la maggior parte dei cavi autocostruiti RTS è il PTT, e mantenerlo alto manda in trasmissione il tuo trasmettitore: in quel caso disattiva invece CAT RTS sulla radio.\n- **La velocità deve corrispondere** al menu CAT RATE della radio. Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.';
	@override String get k4SerialNotes => 'Collega la presa USB-B (PC) posteriore del K4. Per il CAT vanno bene sia USB-PC1 sia USB-PC2; scegli una porta libera e usa la stessa velocità della sua impostazione Serial USB-PCn: Baud Rate sulla radio. Questa app precompila 38400; cambiala se necessario. Un\'altra applicazione deve usare l\'altra porta o l\'Ethernet.\n\nQuesta connessione controlla la radio e i suoi keyer; non invia audio a questa app.';
	@override String get k4TcpNotes => 'Collega la presa Ethernet del K4 alla tua rete locale. Inserisci il suo hostname o indirizzo IP e la porta CAT 9200. Questa app usa lo stesso host sulla porta fissa 9201 quando è visibile un panadapter o un waterfall; cambiare la porta CAT non cambia la porta dello spettro.\n\nLo spettro mostra il ricevitore principale. I controlli di zoom, regolazione del riferimento e velocità influiscono solo sulla visualizzazione in questa app. Lo streaming audio non è supportato.';
	@override String get k4PowerTimeout => 'La potenza del K4 non è stata cambiata perché la radio non ha confermato il suo intervallo di potenza in uscita. Riprova.';
	@override String get k4RemoteNotes => 'Abilita l\'accesso remoto sul tuo K4 e inserisci la sua password di rete. Main e Sub condividono un\'unica connessione cifrata per il controllo della radio e lo spettro. La porta predefinita è 9204; quando ti connetti da remoto, inserisci la porta che hai inoltrato.\n\nLa riproduzione audio e lo streaming del microfono non sono supportati.';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'Il ricevitore Sub del K4 è spento';
	@override String get k4RemotePasswordRequired => 'Inserisci la password di rete del K4 per connetterti in modo sicuro.';
	@override String get k4RemoteHandshakeFailed => 'Impossibile stabilire una connessione sicura con il K4. Controlla la sua password di rete e le impostazioni di accesso remoto.';
	@override String get k4RemoteUnreachable => 'Impossibile raggiungere la connessione sicura del K4. Controlla il suo indirizzo, la porta e le impostazioni di accesso remoto.';
	@override String get k4PowerRange => 'La potenza del K4 deve essere di 0,1–110 W, oppure di 0,0001–0,01 W quando è attiva l\'uscita in milliwatt del transverter.';
	@override String get k3CwVoxOff => 'Il VOX è disattivato per il CW, quindi la radio emette solo il sidetone. Premi VOX sulla radio per andare in aria.';
	@override String get elecraftTroubleshootingTitle => 'Se la radio si connette ma non mostra la frequenza';
	@override String get elecraftTroubleshooting => 'Gli apparati Elecraft usano il CAT Kenwood, e sia un KX2 sia un KX3 sono stati provati così — VFO in entrambe le direzioni, cambio di modo e zero-beat in CW, tutto funzionante.\n\nSe la radio non risponde, quasi sempre è uno di questi casi:\n\n- **La velocità deve corrispondere** a quella impostata in **RS232** nel menu della radio. Escono di fabbrica a 38400. Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n\n**Se la frequenza è giusta ma il modo è sbagliato**, faccelo sapere. Le voci KX2 e KX3 leggono il modo da una posizione nella risposta di stato della radio che abbiamo fissato in base agli apparati visti finora, e un firmware che lo mette altrove lo scopriamo solo tramite una segnalazione.\n\nPer il K3 non abbiamo ancora segnalazioni, né positive né negative, quindi se ne usi uno per favore facci sapere cosa succede. Il K4 ha una voce propria.';
	@override String get lab599TroubleshootingTitle => 'Se la radio si connette ma non mostra la frequenza';
	@override String get lab599Troubleshooting => 'La serie TX-500 usa il CAT Kenwood. Frequenza e modo sono stati provati tramite un LiNK500MP; potenza e strumenti sono scritti in base alla documentazione CAT di Lab599, quindi per favore segnala cosa succede, che funzioni o no.\n\n- **La velocità deve corrispondere** all\'impostazione CAT della radio, 9600 se non l\'hai cambiata. Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Scegli il protocollo CAT sulla radio.** TS-2000 copre frequenza, modo e potenza. LAB599 permette inoltre all\'app di mettere la radio in DIG, di vedere quando trasmette in DIG e di leggere la sua tensione di alimentazione.\n- **Tramite un LiNK500MP**, tieni premuta la manopola del VFO per circa tre secondi per passare il controllo CAT all\'interfaccia.\n- **Imposta la modalità del LiNK500MP in base alla connessione**: Mode 3 per il Bluetooth, Mode 4 per il Bluetooth LE. In qualsiasi altra modalità una scansione Bluetooth LE non lo trova.\n- **Via Bluetooth**, il LiNK500MP si associa come due porte seriali e il CAT passa solo su una. Se la radio resta muta, scegli l\'altra.';
	@override String get lab599TroubleshootingIos => 'La serie TX-500 usa il CAT Kenwood. Frequenza e modo sono stati provati tramite un LiNK500MP; potenza e strumenti sono scritti in base alla documentazione CAT di Lab599, quindi per favore segnala cosa succede, che funzioni o no.\n\n- **Imposta il LiNK500MP su Mode 4**, la sua modalità Bluetooth LE, prima di cercarlo. In qualsiasi altra modalità un iPhone o un iPad non riesce a trovarlo.\n- **Passa il controllo CAT al LiNK500MP**: tieni premuta la manopola del VFO della radio per circa tre secondi.\n- **Scegli il protocollo CAT sulla radio.** TS-2000 copre frequenza, modo e potenza. LAB599 permette inoltre all\'app di mettere la radio in DIG, di vedere quando trasmette in DIG e di leggere la sua tensione di alimentazione.';
	@override String get rgoTroubleshootingTitle => 'Se la radio si connette ma non mostra la frequenza';
	@override String get rgoTroubleshooting => 'L\'RGO ONE usa il CAT Kenwood sulla sua porta USB, con firmware 1.11 o successivo (il menu 37 mostra il tuo). Frequenza, modo, trasmissione, potenza, S-meter e manipolazione CW sono stati tutti provati sulla radio.\n\n- **Usa la porta USB.** Compare come porta seriale e risponde a qualsiasi velocità: il menu 22 imposta solo la velocità della porta CAT TTL posteriore.\n- **Lascia disattivati Mantieni RTS alto e Mantieni DTR alto** (nelle Impostazioni Avanzate). Con i menu 32 e 33 attivi, la radio manipola il CW da DTR e trasmette su RTS.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.';
	@override String get kenwoodTroubleshootingTitle => 'Se la radio si connette ma non mostra la frequenza';
	@override String get kenwoodTroubleshooting => 'Questo driver è collaudato con i Kenwood TS-590SG e TS-480, i QRP Labs QMX e QCX-mini e gli Elecraft KX2 e KX3. Il resto della gamma è scritto in base alla documentazione CAT pubblicata, quindi per favore segnala cosa succede, che funzioni o no.\n\nSe la radio non risponde, quasi sempre è uno di questi casi:\n\n- **La velocità deve corrispondere** al menu CAT della radio. Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n- **Alcuni apparati richiedono che il CAT sia abilitato** nel menu prima di rispondere.\n- **Le radio Kenwood attendono RTS**: la loro porta CAT lo usa come handshake, quindi Mantieni RTS alto (nelle Impostazioni Avanzate) deve essere attivo. Una connessione configurata prima che fosse attivo per impostazione predefinita potrebbe averlo disattivato. Su un Digirig o un altro cavo che attiva il PTT da RTS, disattivalo, altrimenti la radio trasmette.\n\n**Diversi front-end SDR usano questo stesso protocollo**, quindi vale la pena provare questa voce anche per quelli; gli apparati Elecraft sono elencati a parte, sotto Elecraft. Se la frequenza è giusta ma il modo è sbagliato o manca, è l\'unica parte che varia all\'interno della gamma — l\'app lo ricava dalla radio e, se non ci riesce, lo chiede direttamente, quindi il modo potrebbe semplicemente arrivare in ritardo.';
	@override String get statusConnected => 'Connesso';
	@override String get statusLost => 'Disconnesso';
	@override String get notConfigured => 'Non configurato';
	@override String get currentConfiguration => 'Configurazione Attuale';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => 'Messaggi in coda invece di interrompere';
	@override String get so2rQueueMessagesDescription => 'Con due radio, un messaggio per una attende mentre l\'altra sta trasmettendo, invece di interromperla.';
	@override String get so2rSwitch => 'Commutatore SO2R';
	@override String so2rSwitchBuiltIn({required Object radio}) => 'Integrato in ${radio}';
	@override String get so2rSwitchComputer => 'Questo Computer';
	@override String get so2rSwitchSettings => 'Impostazioni del commutatore SO2R';
	@override String get so2rStereo => 'Stereo: Radio A a sinistra, Radio B a destra';
	@override String get so2rListenWhileTransmitting => 'Ascolta l\'altra radio durante la trasmissione';
	@override String get noRadioBSelected => 'Nessuna Radio B selezionata';
	@override String get radioMode => 'Modo della Radio';
	@override String get keyerNotSupported => 'Non supportato dalla radio attuale';
	@override String get catControlPreferences => 'Preferenze del Controllo CAT';
	@override String get chooseTransceiver => 'Scegli il ricetrasmettitore';
	@override String get configurationSection => 'Maggiori dettagli';
	@override String get noTransceiverSelected => 'Nessun ricetrasmettitore selezionato';
	@override String makeMainVfo({required Object name}) => 'Usa ${name} per il VFO principale';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		zero: 'Nessun ricetrasmettitore',
		one: '${count} ricetrasmettitore',
		other: '${count} ricetrasmettitori',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} antenna',
		other: '${count} antenne',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} altro dispositivo',
		other: '${count} altri dispositivi',
	);
	@override String get equipmentInventory => 'Inventario Apparati';
	@override String get equipmentInUse => 'Controlli Radio';
	@override String get noTransceiver => 'Nessuno';
	@override String get peerRadioNotAvailable => 'Non disponibile';
	@override String peerRadioOnDevice({required Object device}) => 'Su ${device}';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} è su un altro dispositivo';
	@override String peerRadioElsewhereMessage({required Object device}) => 'Questa radio è connessa a ${device}. La sua connessione e le sue impostazioni si configurano su quel dispositivo.';
	@override String get antennaInUse => 'Antenna in Uso';
	@override String get loggedKey => 'Tasto in Uso';
	@override String get chooseLocationSource => 'Scegli da dove proviene la posizione';
	@override String locationFromThis({required Object name}) => 'Prendi la posizione da ${name}';
	@override late final _Translations$settings$station$systemLocation$it systemLocation = _Translations$settings$station$systemLocation$it._(_root);
	@override String get scopeInUse => 'Sorgente dello Spettro';
	@override String get scopeRadiosOwn => 'Lo scope della radio stessa';
	@override String get split => 'Split';
	@override String get splitSwap => 'Scambia A/B';
	@override String get splitCopy => 'Copia A in B';
	@override String get splitMode => 'Modalità';
	@override String get splitNormal => 'Normale';
	@override String get splitNormalDetail => 'Normale (RX su A, TX e sintonia su B)';
	@override String get splitRunning => 'Running';
	@override String get splitRunningDetail => 'Running (RX e sintonia su A, TX su B)';
	@override String get secondReceiver => 'Secondo Ricevitore';
	@override String get secondReceiverFollows => 'Il Secondo Ricevitore Segue';
	@override String get secondReceiverFollowsNothing => 'Niente, sintonia indipendente';
	@override String get secondReceiverFollowsReceive => 'La frequenza di ricezione';
	@override String get secondReceiverFollowsTransmit => 'La frequenza di trasmissione';
	@override String get keyInUse => 'Manipolazione CW';
	@override String get phoneKeying => 'Keyer in Fonia';
	@override String get phoneKeyingNone => 'Nessuno';
	@override String phoneKeyingRadio({required Object radio}) => 'Memorie in ${radio}';
	@override String get phoneKeyingComputer => 'Audio in questo computer';
	@override String get phoneKeyingComputerWords => 'Audio e parole in questo computer';
	@override String get phoneKeyingOff => 'Il keyer in fonia è disattivato';
	@override String get computerVoiceSettings => 'Audio del Computer';
	@override String get cwKeyingOptions => 'Opzioni di Manipolazione CW';
	@override String get noneSelected => 'Nessuno';
	@override String get moreSettings => 'Altre Impostazioni';
	@override String get icomCivTroubleshootingTitle => 'Se appaiono due porte seriali per la stessa radio';
	@override String get icomCivTroubleshooting => 'Diverse radio Icom, tra cui l\'IC-705, presentano **due** porte seriali USB contemporaneamente (Icom le chiama Port A e Port B), entrambe impostate su CI-V per impostazione predefinita. Né questa app né il tuo sistema operativo possono distinguerle in altro modo: lo stesso ID vendor/prodotto USB appare semplicemente due volte, a volte contrassegnato qui con il suffisso `#2`. **Port A di solito è quella giusta** — normalmente la prima elencata dal tuo sistema operativo o dal browser, e dove questa app riesce a distinguere le due porte la contrassegna come suggerita. Se i comandi partono e la radio non risponde mai, prova poi l\'altra porta.';
	@override String get civAddressTroubleshootingTitle => 'Se la radio non risponde mai';
	@override String get civAddressTroubleshooting => '- **L\'indirizzo CI-V deve corrispondere** al menu della radio. Questa voce precompila l\'indirizzo con cui il modello esce di fabbrica, ma un apparato che condivide un bus CI-V è proprio il caso in cui viene cambiato. Un frame inviato all\'indirizzo sbagliato viene ignorato in silenzio, e sembra in tutto e per tutto un cavo guasto.\n- **La velocità deve corrispondere** al CI-V BAUD RATE della radio (su USB, CI-V USB Baud Rate). Imposta sulla radio lo stesso valore mostrato qui, **non Auto**. Con Auto alcune radio, tra cui l\'IC-7300, si connettono e poi smettono di rispondere dopo un minuto circa.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **L\'indirizzo CI-V deve corrispondere** al menu della radio. Questa voce precompila l\'indirizzo con cui il modello esce di fabbrica, ma un apparato che condivide un bus CI-V è proprio il caso in cui viene cambiato. Un frame inviato all\'indirizzo sbagliato viene ignorato in silenzio, e sembra in tutto e per tutto un cavo guasto.\n${speed}\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.';
	@override String get icomUsbSpeedFollows => '- **Non c\'è alcuna velocità da impostare.** Via USB questa radio comunica alla velocità usata dal computer, qualunque sia, e questa voce usa sempre 115200, la velocità che serve allo scope.';
	@override String get ic7610UsbSpeed => '- **Imposta CI-V USB Baud Rate su 115200**, la velocità che questa voce usa sempre perché serve allo scope — **non Auto**. Una radio impostata su qualsiasi altra velocità risponde con il silenzio.';
	@override String get civTransceiveTitle => 'Se l\'app è lenta a seguire la radio';
	@override String get civTransceive => 'Se l\'app impiega diversi secondi a mostrare un cambio di frequenza o di modo fatto sulla radio, attiva l\'impostazione **CI-V Transceive** della radio (sulla maggior parte dei modelli attuali, in SET > Connectors > CI-V). Quando è attiva, la radio comunica ogni cambiamento nel momento in cui avviene. Quando è disattivata, l\'app vede un cambiamento solo la volta successiva in cui lo chiede, ogni pochi secondi.';
	@override String get ic7300Mk2Note => '\n- L\'**IC-7300 MK2** esce di fabbrica con l\'indirizzo `B6`, non il `94` precompilato qui — scegli invece la voce IC-7300 MK2.';
	@override String get ic705PortNote => '\n- L\'**IC-705** presenta due porte seriali USB, entrambe con il nome della radio. Il CI-V è sulla **prima**, che il selettore indica ogni volta che riesce a distinguerle.';
	@override String get ic7760PortNote => '\n- L\'**IC-7760** usa il CI-V sulla **Port A** delle due porte seriali USB che presenta.';
	@override String get x6100PortNote => '\n- L\'**X6100** usa il CI-V sulla sua porta **DEV** — la seconda delle due porte seriali che presenta, e quella che il selettore indica.';
	@override String get rigctldTroubleshootingTitle => 'Se l\'app non riesce a connettersi';
	@override String get rigctldTroubleshooting => 'Questa voce si connette a un **demone rigctld che esegui tu**, non direttamente alla radio — è il backend di Hamlib a comunicare con la radio, e supporta centinaia di modelli.\n\n- **Il demone deve essere già in esecuzione**, ad es. `rigctld -m 1035 -r /dev/ttyUSB0`. Trova il numero di modello della tua radio con `rigctl -l`.\n- **Da un\'altra macchina**, avvialo con `-T 0.0.0.0`: per impostazione predefinita rigctld accetta connessioni solo dalla macchina su cui è in esecuzione.\n- **La porta** è 4532, a meno che tu non abbia avviato il demone con `-t`.\n- Una volta connesso, se manca la frequenza di solito è il demone stesso che non riesce a raggiungere la radio. Provalo con `rigctl -m 2 f` sulla macchina del demone.';
	@override String get flrigTroubleshootingTitle => 'Se l\'app non riesce a connettersi';
	@override String get flrigTroubleshooting => 'Questa voce si connette a un **programma flrig che esegui tu**, non direttamente alla radio — flrig comunica con la radio e supporta la maggior parte di marche e modelli.\n\n- **flrig deve essere già in esecuzione**, con il suo ricetrasmettitore configurato e connesso.\n- **La porta** è 12345 a meno che tu non l\'abbia cambiata nella configurazione di flrig (Config → Setup → Server).\n- **Da un\'altra macchina**, assicurati che il server di flrig sia raggiungibile. È in ascolto su tutte le interfacce, ma il tuo firewall potrebbe non essere d\'accordo.\n- Una volta connesso, se manca la frequenza di solito è flrig stesso che non riesce a raggiungere la radio. Controlla che il display di flrig segua la manopola di sintonia.';
	@override String get hrdTroubleshootingTitle => 'Se l\'app non riesce a connettersi';
	@override String get hrdTroubleshooting => 'Questa voce si connette a **Rig Control di Ham Radio Deluxe, in esecuzione sul tuo computer**, non direttamente alla radio — HRD comunica con la radio.\n\n- **Rig Control deve essere già in esecuzione** e connesso alla radio.\n- **Il suo IP server deve essere abilitato.** Rig Control comunica con gli altri programmi solo attraverso di esso.\n- **La porta** è 7809 a meno che tu non l\'abbia cambiata nelle impostazioni dell\'IP server.\n- **Da un\'altra macchina**, assicurati che il tuo firewall lasci passare la connessione.\n\nQuesta voce è stata scritta a partire dalle descrizioni pubblicate del protocollo di HRD e non è stata provata con HRD. Se funziona solo in parte, vale la pena segnalarlo.';
	@override String get n3fjpTroubleshootingTitle => 'Se l\'app non riesce a connettersi';
	@override String get n3fjpTroubleshooting => 'Questa voce si connette a **un programma di logging N3FJP in esecuzione sul tuo computer**, non direttamente alla radio — N3FJP comunica con la radio.\n\n- **L\'API del programma deve essere attiva**: Settings → Application Program Interface, spunta **TCP API Enabled**.\n- **La porta** è 1100 a meno che tu non l\'abbia cambiata lì.\n- **N3FJP deve avere un\'interfaccia radio configurata** per seguire o sintonizzare la radio. Senza, riporta solo ciò che viene digitato nella sua finestra di inserimento.\n- N3FJP riporta solo banda, modo e frequenza: niente potenza, niente stato di trasmissione.\n\nQuesta voce è stata scritta a partire dall\'API pubblicata di N3FJP e non è stata provata con N3FJP. Se funziona solo in parte, vale la pena segnalarlo.';
	@override String get commanderTroubleshootingTitle => 'Se l\'app non riesce a connettersi';
	@override String get commanderTroubleshooting => 'Questa voce si connette a **DXLab Commander, in esecuzione sul tuo computer**, non direttamente alla radio — Commander comunica con la radio.\n\n- **Commander deve essere già in esecuzione** e connesso alla radio.\n- **Il suo servizio di rete deve essere attivo**: il pulsante **Net Serv** nel pannello Radio della finestra Configuration di Commander.\n- **La porta** è 52002, la terza porta del blocco che inizia dalla **Base Port** di Net Serv (52000 a meno che tu non l\'abbia cambiata).\n- **Da un\'altra macchina**, assicurati che il tuo firewall lasci passare la connessione.\n\nQuesta voce è stata scritta a partire dai messaggi TCP pubblicati di Commander e non è stata provata con Commander. Se funziona solo in parte, vale la pena segnalarlo.';
	@override String get ic705TroubleshootingTitle => 'Se la radio non risponde mai';
	@override String get ic705Troubleshooting => 'La radio ha una **sola** sessione di controllo remoto. Quando l\'accesso viene ignorato, quasi sempre qualcos\'altro la sta usando.\n\n- **Chiudi qualsiasi altro client.** wfview o RS-BA1 connessi alla stessa radio occupano quell\'unica sessione, e nel frattempo l\'accesso da qui viene semplicemente ignorato.\n- **Controlla le impostazioni di rete della radio.** La WLAN deve essere attiva, la radio deve essere sulla stessa rete e la sua funzione di controllo remoto (Network) deve essere abilitata.\n- **Le porte devono corrispondere** alla Control Port e alla Serial Port (UDP) della radio, o alle porte inoltrate verso di esse. A una porta sbagliata risponde solo il silenzio, come con una radio spenta.\n- **Spegni e riaccendi la WLAN della radio** se resta bloccata. Così si libera in modo affidabile una sessione rimasta bloccata sulla radio.\n\nUna **password errata viene rifiutata esplicitamente**, non ignorata in silenzio. Se sei arrivato qui invece di vedere un messaggio di "rifiuto", il problema non è la password.';
	@override String get icomLanTroubleshooting => 'La radio ha una **sola** sessione di controllo remoto. Quando l\'accesso viene ignorato, quasi sempre qualcos\'altro la sta usando.\n\n- **Chiudi qualsiasi altro client.** wfview, RS-BA1 o la Remote Utility di Icom connessi alla stessa radio occupano quell\'unica sessione, e nel frattempo l\'accesso da qui viene semplicemente ignorato.\n- **Controlla le impostazioni di rete della radio.** La sua porta LAN deve essere collegata alla stessa rete di questo dispositivo, il suo **Network Control** deve essere attivo, e nome utente e password devono essere configurati come utente di rete sulla radio.\n- **Le porte devono corrispondere** alla Control Port e alla Serial Port (UDP) della radio, o alle porte inoltrate verso di esse. A una porta sbagliata risponde solo il silenzio, come con una radio spenta.\n- **Se si connette ma non risponde mai**, l\'indirizzo CI-V qui deve corrispondere al menu CI-V ADDRESS della radio. Questa voce precompila l\'indirizzo di fabbrica del modello.\n- **Spegni e riaccendi la radio** se resta bloccata.';
	@override String get statusStale => 'Non risponde';
	@override String get statusDisconnected => 'Non connesso';
	@override String get statusConnecting => 'Connessione in corso…';
	@override String get statusDisconnecting => 'Disconnessione in corso…';
	@override String get statusError => 'Connessione fallita';
	@override String get currentRadioSettings => 'Impostazioni attuali della radio';
	@override String get antennaBands => 'Bande';
	@override String get antennaType => 'Tipo di antenna';
	@override String get antennaTypeRequired => 'Scegli un tipo di antenna';
	@override late final _Translations$settings$station$antennaTypes$it antennaTypes = _Translations$settings$station$antennaTypes$it._(_root);
	@override String get keyType => 'Tipo di tasto';
	@override String get keyTypeRequired => 'Scegli un tipo di tasto';
	@override late final _Translations$settings$station$keyTypes$it keyTypes = _Translations$settings$station$keyTypes$it._(_root);
	@override String get softwareIntermediaries => 'Software Intermediari';
	@override String get otherBrands => 'Altre Marche';
	@override String get otherEquipment => 'Altri Apparati (Antenne, Tasti, ecc.)';
	@override String get developmentTools => 'Strumenti di Sviluppo';
	@override String get newAntenna => 'Nuova Antenna';
	@override String get newKey => 'Nuovo Tasto';
	@override String get newKeyer => 'WinKeyer (K1EL o compatibile)';
	@override String get newMidiController => 'Controller MIDI';
	@override String get newGpsReceiver => 'Ricevitore GPS (USB, Seriale o Rete)';
	@override String get newGpsd => 'gpsd (GPS Daemon)';
	@override late final _Translations$settings$station$midi$it midi = _Translations$settings$station$midi$it._(_root);
	@override String keyViaRadio({required Object radio}) => 'Keyer CAT in ${radio}';
	@override String keyOnDevice({required Object device}) => 'Tasto su ${device}';
	@override String get trackStationInfo => 'Tieni Traccia delle Info di Stazione per ogni QSO';
	@override String get includeStationInfoInAdif => 'Includi nelle esportazioni ADIF';
	@override String get whatToTrack => 'Di cosa tenere traccia?';
	@override String get trackFieldRig => 'Ricetrasmettitore';
	@override String get trackFieldPower => 'Potenza';
	@override String get watts => 'Watt';
	@override String get trackFieldAntenna => 'Antenna';
	@override String get trackFieldKey => 'Tasto CW';
	@override String get placeholderConnectDelay => 'Ritardo di connessione (ms)';
	@override String get placeholderConnectDelayDescription => 'Quanto dura l\'handshake simulato. Con il campo vuoto o 0 si connette all\'istante.';
	@override String get placeholderDropAfter => 'Disconnetti dopo (secondi)';
	@override String get placeholderDropAfterDescription => 'Chiude la connessione da sola, per provare il percorso di riconnessione. Con il campo vuoto o 0 non si disconnette mai.';
	@override String get placeholderFailConnect => 'Fai sempre fallire la connessione';
	@override String get placeholderConnectFailure => 'Questo apparato è impostato per rifiutare la connessione';
	@override String get placeholderFreq => 'Frequenza (kHz)';
	@override String get placeholderFreqDescription => 'Da dove parte questa radio. In seguito riporta qualunque frequenza su cui l\'app la sintonizzi.';
	@override String get placeholderMode => 'Modo';
	@override String get placeholderModeDescription => 'Il modo con cui parte questa radio, ad es. USB, CW, FT8.';
	@override String get placeholderPower => 'Potenza (watt)';
	@override String get placeholderPurpose => 'Usa questa radio per tenere traccia di quale apparato stai usando, ai fini del log';
	@override String get placeholderReplyDelay => 'Ritardo di risposta (ms)';
	@override String get placeholderReplyDelayDescription => 'Quanto impiega questa radio a riportare una modifica. Con il campo vuoto o 0 risponde subito.';
	@override String get cwKeyerField => 'Keyer CW via CAT';
	@override String get cwKeyerFieldDescription => 'Se questa radio manipola il CW a partire da testo via CAT. Disattivato per un apparato che l\'app non conosce.';
	@override String get voiceMemories => 'Memorie vocali';
	@override String get voiceMemoriesDescription => 'Quante memorie vocali la radio riproduce via CAT. 0 per nessuna.';
	@override String get voiceMemoriesInvalid => 'Un numero intero, 0 o più';
	@override String get provides => 'Fornisce';
	@override String get providesScope => 'Band Scope';
	@override String get providesKeyer => 'Keyer CW';
	@override String get providesVoice => 'Keyer Vocale';
	@override String get providesSwitch => 'Commutatore d\'Antenna';
	@override String get providesRotator => 'Rotore';
	@override String get providesAudioMixer => 'Mixer Audio';
	@override String get providesSo2rController => 'Controller SO2R';
	@override String get providesAntenna => 'Antenna';
	@override String get providesKey => 'Tasto CW';
	@override String get yaesuMeterCapture => 'Cattura le letture degli strumenti';
	@override String get yaesuBinaryMeterCaptureDescription => 'Legge lo strumento della potenza in uscita e l\'indicatore di ROS alto della radio durante la trasmissione e scrive i valori grezzi nel log. Serve a costruire la scala che Yaesu non pubblica — i valori non vengono mostrati come strumenti.';
	@override String get kenwoodMeterCaptureDescription => 'Legge l\'S-meter della radio in ricezione e i suoi strumenti di potenza, ROS, COMP e ALC in trasmissione, e scrive i valori grezzi nel log. Serve a costruire le scale che Kenwood non pubblica.';
	@override String get yaesuMeterCaptureDescription => 'Legge gli strumenti PO, SWR e ALC della radio durante la trasmissione e scrive i valori grezzi nel log. Serve a costruire la scala che Yaesu non pubblica — i valori non vengono mostrati come strumenti.';
	@override String get telemetryInterval => 'Intervallo di lettura degli strumenti (ms)';
	@override String get telemetryIntervalDescription => 'Ogni quanto leggere gli strumenti della radio mentre trasmette. Lascia vuoto per la massima velocità che questa connessione riesce a gestire, fino a 200 ms.';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => 'Un numero intero di millisecondi, da ${min} a ${max}';
	@override String get pollInterval => 'Intervallo di interrogazione a riposo (ms)';
	@override String pollIntervalDescription({required Object fallback}) => 'Ogni quanto chiedere alla radio frequenza e modo quando nessuno dei due sta cambiando. Lascia vuoto per ${fallback} ms.';
	@override String pollIntervalInvalid({required Object min, required Object max}) => 'Un numero intero di millisecondi, da ${min} a ${max}';
	@override String get ratedPower => 'Potenza nominale (W)';
	@override String get ratedPowerDescription => 'Quanto eroga questa radio a pieno pilotaggio. Il suo programma SDR imposta la potenza come quota di questo valore. Lascia vuoto per 100 W.';
	@override String ratedPowerInvalid({required Object max}) => 'Un numero intero di watt, da 1 a ${max}';
	@override String get advancedSettings => 'Impostazioni Avanzate';
	@override String get placeholderSwr => 'Lettura del ROS';
	@override String get placeholderSwrDescription => 'Cosa riporta questa radio sul suo strumento del ROS durante la trasmissione. Sopra 1,8 il pannello avvisa.';
	@override String get placeholderSwrInvalid => 'Un numero, 1 o più';
	@override String get keyerNone => 'Nessuno';
	@override String get cwDialect => 'Dialetto di manipolazione CW';
	@override String get cwDialectDescription => 'Quale forma del comando KY accetta questa radio. Nessuno significa nessuna manipolazione CW via CAT.';
	@override String get cwDialectKenwood => 'Kenwood (KY, riempito a 24)';
	@override String get cwDialectElecraft => 'Elecraft (KY testo)';
	@override String get voiceDialect => 'Dialetto del keyer vocale';
	@override String get voiceDialectDescription => 'Come questa radio riproduce le sue memorie vocali via CAT. Nessuno significa nessuna memoria vocale via CAT. Con un dialetto e nessun numero, vale il numero predefinito del dialetto.';
	@override String get voiceDialectPb => 'Kenwood (PB, stile TS-590)';
	@override String get voiceDialectK4 => 'Elecraft K4 (PB e DA)';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3 (pressioni di tasti)';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S con KDVR3 (pressioni di tasti)';
	@override String get placeholderDiagnostic => 'Simulato';
	@override String get placeholderWholeNumberInvalid => 'Deve essere un numero intero, 0 o più';
	@override String get placeholderFreqInvalid => 'Deve essere una frequenza in kHz, maggiore di zero';
	@override String get placeholderModeInvalid => 'Deve essere il nome di un modo, ad es. USB, CW, FT8';
	@override String get simulatedSwitchAntennas => 'Antenne';
	@override String get simulatedSwitchRadios => 'Porte radio';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => 'Un numero intero, da ${min} a ${max}';
	@override String get switchLayout => 'Disposizione';
	@override String get switchLayoutDescription => 'A quale lato del commutatore sono collegate le tue radio.';
	@override String get switchLayoutRequired => 'Scegli come è cablato il commutatore';
	@override String switchCommandRefused({required Object command, required Object code}) => 'Il commutatore ha rifiutato "${command}" (errore ${code})';
	@override String get switchBusyTransmitting => 'Quella porta è in trasmissione — antenna non cambiata';
	@override String get switchNoAntenna => 'Nessuna';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => '${antennas} Antenne, ${radios} Radio';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => '${antennas} Antenne, 1 Radio';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 Antenna, ${radios} Radio';
	@override String get switchCommonPort => 'Comune';
	@override String get dcnAddress => 'Indirizzo del dispositivo';
	@override String get dcnAddressDescription => 'L\'indirizzo impostato sui DIP switch del modulo. Un modulo relè coassiale esce di fabbrica impostato a 2.';
	@override String get dcnAddressRequired => 'Deve essere un indirizzo di dispositivo da 1 a 99';
	@override String switchPortLabel({required Object port}) => 'Porta ${port}';
	@override String get switchPortAutoHint => 'segue i dati di banda';
	@override String get switchPortTransmittingHint => 'in trasmissione — impossibile cambiare ora';
	@override String get switchCurrentStateHeader => 'Stato Attuale';
	@override String get switchCurrentStateDescription => 'Su quale antenna si trova ogni porta radio in questo momento. Le modifiche hanno effetto immediato.';
	@override String get switchWiringHeader => 'Cablaggio';
	@override String get switchWiringDescription => 'Dai a ogni porta d\'antenna il nome con cui la conosci, e scegli quale delle tue antenne vi è collegata.';
	@override String get switchPortNamePlaceholder => 'Il nome che le dai tu';
	@override String get switchPortAntenna => 'Antenna';
	@override String get switchPortInhibitedHint => 'trasmissione inibita';
	@override String get rotatorAxes => 'Assi';
	@override String get rotatorAxesDescription => 'Se il rotore gira solo in azimut, o anche in elevazione (un G-5500 o simile).';
	@override String get rotatorAxesAzimuth => 'Solo azimut';
	@override String get rotatorAxesAzimuthElevation => 'Azimut ed elevazione';
	@override String get rotatorAzimuthOffset => 'Offset di azimut';
	@override String get rotatorAzimuthOffsetDescription => 'Gradi da aggiungere a quanto legge il controller, quando il suo zero non è il nord geografico. Le rotazioni vengono corrette di conseguenza.';
	@override String get rotatorElevationOffset => 'Offset di elevazione';
	@override String get rotatorAzimuthMin => 'Azimut minimo';
	@override String get rotatorAzimuthMax => 'Azimut massimo';
	@override String get rotatorAzimuthMaxDescription => 'Nei gradi del controller stesso. Oltre 360 per un rotore con sovrapposizione, che così compie la rotazione più breve.';
	@override String get rotatorElevationMin => 'Elevazione minima';
	@override String get rotatorElevationMax => 'Elevazione massima';
	@override String get rotatorElevationMaxDescription => 'Nei gradi del controller stesso. Oltre 90 per un rotore che si ribalta.';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => 'Gradi interi, da ${min} a ${max}';
	@override String get rotatorLimitsInvalid => 'Il limite minimo deve essere inferiore a quello massimo';
	@override String get rotatorPollInterval => 'Intervallo di interrogazione (ms)';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'Ogni quanto chiedere al rotore dove punta. Lascia vuoto per ${fallback} ms.';
	@override String get rotatorAxesRequired => 'Scegli su quali assi gira il rotore';
	@override String get rotatorRefused => 'Il controller ha rifiutato un comando. Controlla che sia impostato in modalità GS-232.';
	@override String get buddihexStuck => 'Il palo si è fermato prima di arrivare dove era stato mandato l\'ultima volta. Controlla che non ci sia qualcosa che lo ostacola, poi ruotalo di più di 5° rispetto a dove si trova per far sparire questo avviso.';
	@override String get buddihexCompassMissing => 'Il controller del rotore non trova la sua bussola. Controlla il cablaggio tra la bussola e la scheda del controller.';
	@override String get buddihexCompassNotReady => 'La bussola del rotore non è ancora pronta. Spegni e riaccendi il controller se la situazione non si risolve.';
	@override String get buddihexCompassCalibration => 'La bussola del rotore non ha superato il controllo di calibrazione all\'avvio del controller. Spegni e riaccendi il controller per ripetere il controllo.';
	@override String get buddihexFault => 'Il controller del rotore segnala un guasto alla bussola.';
	@override String get buddihexTroubleshooting => 'Il controller del rotore BuddiHex risponde via WiFi, sulla porta UDP 4210:\n\n- **Sulla sua rete WiFi**, quella che crea finché non viene configurato (chiamata ESP- seguito da sei lettere e cifre), il suo indirizzo è 192.168.4.1. Prima unisciti a quella rete con questo dispositivo.\n- **Sul tuo WiFi**, una volta che lo hai inserito nella pagina web del controller, usa l\'indirizzo che gli ha assegnato il tuo router: nel suo elenco dei dispositivi il controller compare come ESP- e le stesse sei lettere e cifre.\n- **Calibra il suo puntamento dopo ogni accensione**: punta l\'antenna verso il nord geografico, poi premi Calibrate North nella pagina web del controller. Dimentica la calibrazione quando viene spento, e fino alla calibrazione riporta il puntamento magnetico della bussola.\n- **Su un Mac, iPhone o iPad**, Ham2K Power Logger ha bisogno dell\'accesso alla Rete locale (Impostazioni → Privacy e sicurezza → Rete locale).';
	@override String rotctldRefused({required Object code}) => 'rotctld ha rifiutato il comando (errore Hamlib ${code}).';
	@override String rotctldReadFailed({required Object code}) => 'rotctld non è riuscito a leggere dove punta il rotore (errore Hamlib ${code}).';
	@override String rotctldPastLimits({required Object code}) => 'rotctld ha rifiutato quel puntamento perché oltre i limiti del rotore (errore Hamlib ${code}). Controlla i limiti con cui è stato avviato rotctld.';
	@override String rotctldTimedOut({required Object code}) => 'rotctld non ha ricevuto risposta dal rotore (errore Hamlib ${code}). Controlla il collegamento del rotore al computer su cui è in esecuzione rotctld.';
	@override String get rotctldUnreadable => 'Qualcosa risponde su questa porta, ma non come fa rotctld. Controlla host e porta.';
	@override String get rotctldTroubleshooting => 'Questa voce si connette a un **demone rotctld che esegui tu**, non direttamente al rotore — il backend di Hamlib comunica con il controller e supporta la maggior parte dei modelli.\n\n- **Il demone deve essere già in esecuzione**, ad es. `rotctld -m 601 -r /dev/ttyUSB0` per un GS-232A. Trova il numero di modello del tuo controller con `rotctl -l`.\n- **Da un\'altra macchina**, consenti la porta 4533 nel firewall di quella macchina. rotctld è in ascolto su tutti gli indirizzi a meno che non sia stato avviato con `-T`.\n- **La porta** è 4533 a meno che tu non abbia avviato il demone con `-t`.\n- Anche **PstRotator** risponde, con **Gpredict** selezionato come tracker e Tracking attivo.\n- Le rotazioni arrivano solo fino ai limiti imposti da rotctld, che li riporta lui stesso — impostali con `-C min_az=…,max_az=…` quando lo avvii. Gli offset qui servono per un controller il cui zero non è il nord geografico.';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} dispositivo',
		other: '${count} dispositivi',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => 'Ricerca dei satelliti';
	@override String gpsSearchingWith({required Object satellites}) => 'Ricerca · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} satellite',
		other: '${count} satelliti',
	);
	@override String get everywareUser => 'Utente';
	@override String get everywareUserDescription => 'Solo quando il server richiede l\'accesso. Altrimenti lascialo vuoto.';
	@override String get everywarePassword => 'Password';
	@override String get everywareNeedsLogin => 'Questo server richiede utente e password.';
	@override String get everywareLoginRefused => 'Il server ha rifiutato questo utente e questa password.';
	@override String get everywareServerOffline => 'Prima connetti il suo server Everyware.';
	@override String get everywareRotorUnreachable => 'Il server non riesce a raggiungere il controller di questo rotore.';
	@override String get everywareDeviceGone => 'Il server non ha più questo dispositivo.';
	@override String get everywareNoDirectionOpen => 'Tutte le direzioni sono bloccate da un altro commutatore.';
	@override String everywarePositionLocked({required Object position}) => '${position} è bloccata da un altro commutatore.';
	@override String get everywareDevicesHeader => 'Dispositivi';
	@override String get everywareDevicesDescription => 'Ognuno di quelli attivati diventa un apparato a sé, in questo elenco e in ogni pannello. Disattivandone uno lo si rimuove.';
	@override String get everywareDevicesDisconnected => 'Connettiti per vedere i rotori e i commutatori di questo server.';
	@override String get everywareDevicesLastSeen => 'Non connesso: questi sono i dispositivi che il server aveva all\'ultima connessione.';
	@override String get everywareKindRotor => 'Rotore';
	@override String get everywareKindSwitch => 'Commutatore';
	@override String get everywareKindMap => 'Commutatore direzionale';
	@override String get everywareKindBand => 'Commutatore di banda';
	@override String get everywareKindBank => 'Banco di interruttori on/off, non ancora supportato';
	@override String get everywareKindStack => 'Stack, non ancora supportato';
	@override String get everywareFollowHeader => 'Commutazione Automatica';
	@override String get everywareFollowRadio => 'Segue';
	@override String get everywareFollowRadioA => 'Radio A';
	@override String get everywareFollowRadioB => 'Radio B (SO2R)';
	@override String get everywareFollowBand => 'Segui la banda della radio';
	@override String get everywareFollowBandDescription => 'Sceglie la posizione che copre la frequenza della radio principale ogni volta che cambia. Anche gli altri che condividono la stazione vedono la commutazione.';
	@override String get everywareFollowBearing => 'Punta verso la stazione che stai lavorando';
	@override String get everywareFollowBearingDescription => 'Sceglie la direzione più vicina alla stazione nel campo del nominativo ogni volta che cambia. Anche gli altri che condividono la stazione vedono la commutazione.';
	@override String get everywareTroubleshooting => 'Si connette a un **server GH Everyware**, il programma che condivide in rete i rotori e i commutatori Green Heron di una stazione.\n\n- **La porta** è la 17220, a meno che il server non sia stato configurato su un\'altra. Dall\'esterno della rete della stazione, il router deve inoltrare quella porta al computer del server.\n- **Utente e password** solo quando il server ha l\'autenticazione degli utenti attivata. Altrimenti lasciali entrambi vuoti.\n- **Il server accetta un numero limitato di client**, quattro salvo diversa impostazione. Quando è pieno, chiudi un altro client e connettiti di nuovo.\n- Una volta connesso, spunta i rotori e i commutatori che vuoi sotto **Dispositivi**. Ognuno diventa un apparato a sé, in questo elenco e in ogni pannello.\n- **Altri operatori possono condividere la stazione.** Ruotare un rotore o commutare un\'antenna qui lo fa per tutti.';
	@override String get pstRotatorTroubleshooting => 'PstRotator risponde solo dopo essere stato configurato per farlo, altrimenti non dice assolutamente nulla:\n\n- **Attiva UDP Control** nel menu Setup di PstRotator.\n- **Fai corrispondere la porta**: Communication → UDP Control Port, 12000 se non è stata cambiata. PstRotator risponde sulla porta successiva (12001), che deve essere libera su questo dispositivo.\n- **Connetti PstRotator al suo controller.** Finché non lo è, non risponde a nulla via UDP.\n- **Consentilo nel firewall** sul PC che esegue PstRotator, e su questo dispositivo, che resta in ascolto delle risposte.\n- **Su un Mac, iPhone o iPad**, Ham2K Power Logger ha bisogno dell\'accesso alla Rete locale (Impostazioni → Privacy e sicurezza → Rete locale).';
	@override String rotatorCurrentStateHeader({required Object position}) => 'Stato Attuale: ${position}';
	@override String get rotatorDisconnected => 'disconnesso';
	@override String rotatorAzimuthReading({required Object degrees}) => '${degrees}° azimut';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '${degrees}° az';
	@override String rotatorElevationReading({required Object degrees}) => '${degrees}° elevazione';
	@override String rotatorElevationReadingShort({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNoReading => 'In attesa che il controller comunichi la sua posizione…';
	@override String get rotatorNotResponding => 'non risponde';
	@override String rotatorHeldAtLimit({required Object heading}) => 'Rotazione verso ${heading}, fin dove lo consentono i limiti di questo rotore';
	@override String get rotatorTargetAzimuth => 'Ruota all\'azimut';
	@override String get rotatorTargetAzimuthShort => 'Ruota ad az';
	@override String get rotatorTargetElevation => 'Ruota all\'elevazione';
	@override String get rotatorTargetElevationShort => 'Ruota a el';
	@override String get rotatorAzimuthInvalid => 'Deve essere tra 0 e 360';
	@override String get rotatorElevationInvalid => 'Deve essere tra 0 e 180';
	@override String get rotatorTurn => 'Ruota';
	@override String get rotatorStop => 'Stop';
	@override String get amplifierDisconnected => 'Disconnesso';
	@override String get amplifierOperate => 'Operate';
	@override String get amplifierStandby => 'Standby';
	@override String amplifierAntenna({required Object port}) => 'Ant ${port}';
	@override String get amplifierLevelLow => 'Basso';
	@override String get amplifierLevelMid => 'Medio';
	@override String get amplifierLevelHigh => 'Alto';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W, ROS ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => 'nessuna banda';
	@override String amplifierAlarmLine({required Object alarm}) => 'Allarme: ${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model}: ${reading}';
	@override String get amplifierOff => 'Spento, o non risponde';
	@override String get amplifierWaiting => 'In attesa che l\'amplificatore comunichi il suo stato…';
	@override String get amplifierHeldOn => 'Tenuto acceso da questo computer. Finché dura, il suo interruttore non può spegnerlo: usa Spegni.';
	@override String get amplifierKeyOperate => 'Operate';
	@override String get amplifierKeyStandby => 'Standby';
	@override String get amplifierKeyTune => 'Accorda';
	@override String get amplifierKeyAntenna => 'Antenna';
	@override String get amplifierKeyInput => 'Ingresso';
	@override String get amplifierKeyLevel => 'Livello di Potenza';
	@override String get amplifierKeyBandDown => 'Banda Giù';
	@override String get amplifierKeyBandUp => 'Banda Su';
	@override String get amplifierPowerOn => 'Accendi';
	@override String get amplifierPowerOff => 'Spegni';
	@override String get amplifierPowerUnsupported => 'Questa connessione non può accendere l\'amplificatore. Serve la linea DTR della porta dell\'amplificatore stesso, su un computer.';
	@override String get amplifierPowerFailed => 'La porta non ha cambiato la sua linea DTR.';
	@override String get amplifierPowerDisconnected => 'Non connesso, quindi non è stato inviato nulla all\'amplificatore.';
	@override late final _Translations$settings$station$amplifierWarnings$it amplifierWarnings = _Translations$settings$station$amplifierWarnings$it._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$it amplifierAlarms = _Translations$settings$station$amplifierAlarms$it._(_root);
	@override String get configUnreadable => 'Impossibile leggere le impostazioni salvate di questa radio. Apri le sue impostazioni e inseriscile di nuovo, oppure rimuovila e aggiungila di nuovo.';
	@override String get serialUnavailableHere => 'Le porte seriali non sono disponibili su iPhone o iPad. Connetti questa radio via Bluetooth o tramite la rete.';
	@override String get transportUnavailableHere => 'La connessione di questa radio non è disponibile su questo dispositivo.';
	@override String get autoConnectHeld => 'Questa app ha smesso di rispondere l\'ultima volta che si è connessa a questa radio, quindi questa volta non si è connessa da sola. Premi Connetti per riprovare.';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$it extends Translations$settings$offlineData$en {
	_Translations$settings$offlineData$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dati Fuori Rete';
	@override String get noFiles => 'Nessun file di dati';
	@override String get noFilesDescription => 'Abilita le estensioni di attività o di ricerca per scaricare qui i loro dati fuori rete.';
	@override String get refresh => 'Aggiorna';
	@override String get refreshing => 'Aggiornamento…';
	@override String get updateAll => 'Aggiorna Tutto';
	@override String get updatingAll => 'Aggiornamento di tutti i file di dati…';
	@override String get neverDownloaded => 'Mai scaricato';
	@override String get updatedJustNow => 'Aggiornato adesso';
	@override String updatedDaysAgo({required Object days}) => 'Aggiornato ${days}g fa';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => 'Aggiornato ${days}g ${hours}h fa';
	@override String updatedHoursAgo({required Object hours}) => 'Aggiornato ${hours}h fa';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => 'Aggiornato ${hours}h ${minutes}m fa';
	@override String updatedMinutesAgo({required Object minutes}) => 'Aggiornato ${minutes}m fa';
	@override String lastDownloadRefused({required Object imported, required Object existing}) => 'L\'ultimo scaricamento conteneva solo ${imported} di ${existing} record e non è stato usato. Aggiorna per accettarlo.';
	@override String get extensionsSection => 'Estensioni';
}

// Path: settings.profiles
class _Translations$settings$profiles$it extends Translations$settings$profiles$en {
	_Translations$settings$profiles$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get notSet => 'Non impostato';
	@override String get personalInfo => 'Informazioni Personali';
	@override String get personalInfoNote => 'Queste informazioni potrebbero essere incluse nei log generati quando rilevanti per l\'invio';
	@override String get name => 'Nome';
	@override String get email => 'Email';
	@override String get club => 'Club';
	@override String get arrlSection => 'Sezione ARRL';
	@override String get racSection => 'Sezione RAC';
	@override String get section => 'Sezione';
}

// Path: settings.search
class _Translations$settings$search$it extends Translations$settings$search$en {
	_Translations$settings$search$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get clear => 'Cancella';
	@override String get hint => 'Cerca nelle preferenze';
}

// Path: settings.developer
class _Translations$settings$developer$it extends Translations$settings$developer$en {
	_Translations$settings$developer$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => 'Abilita avvisi per sviluppatori, log di debug e strumenti.';
	@override String get experiments => 'Esperimenti';
	@override String get showIdleMetrics => 'Mostra metriche di inattività';
	@override String get showIdleMetricsDescription => 'Mostra nella barra di stato quanto è rimasto inattivo il motore delle estensioni nell\'ultimo secondo. Toccalo per le medie a 10 e 60 secondi.';
	@override String idleMetricsReadout({required Object percent}) => '${percent}% inattivo';
	@override String get idleMetricsAverages => 'Media inattività:';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}s ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} abilitato',
		other: '${count} abilitati',
	);
	@override String get patchTrack => 'Canale Code Push';
	@override String get patchTrackDescription => 'Quale canale di code push over-the-air segue questo dispositivo. I canali più avventurosi ricevono le correzioni prima, ma meno testate. I code push si applicano al riavvio successivo.';
	@override String get trackStable => 'Stabile';
	@override String get trackUnstable => 'Instabile';
	@override String get trackBleeding => 'Bleeding';
	@override String checkingTrack({required Object track}) => 'Controllo di un code push su "${track}"…';
	@override String get patchDownloaded => 'Code push scaricato — riavvia l\'app per applicarlo.';
	@override String noNewPatch({required Object track}) => 'Nessun nuovo code push su "${track}".';
	@override String get noPatchInstalled => 'Nessun code push installato — in esecuzione il binario della release.';
	@override String runningPatch({required Object patch}) => 'In esecuzione il code push #${patch}.';
	@override String get deepLinks => 'Deep link';
	@override String get registerUrlSchemes => 'Registra gli schemi URL';
	@override String get registerUrlSchemesDescription => 'Consenti ai link com.ham2k:// di aprire questa copia dell\'app';
	@override String get registerUrlSchemesDone => 'Questa copia ora apre i link com.ham2k://';
	@override String registerUrlSchemesFailed({required Object error}) => 'Impossibile registrare: ${error}';
	@override String get diagnostics => 'Diagnostica';
	@override String get importExport => 'Importazione / Esportazione';
	@override String get systemInformation => 'Informazioni di Sistema';
	@override String get appVersion => 'Versione dell\'App';
	@override String get dataFolder => 'Cartella dei Dati';
	@override String get worktree => 'Worktree';
	@override String get launchedAt => 'Avviata';
	@override String get loading => '(caricamento…)';
	@override String get panelLoadFailed => 'Impossibile caricare questo pannello delle impostazioni.';
	@override String get extDevServer => 'Server di Sviluppo Estensioni';
	@override String get extensionSettings => 'Impostazioni Estensioni';
	@override String get extDevServerDescription => 'Carica le estensioni da un server di sviluppo sulla tua rete, e ricaricale quando salvi.';
	@override String get extDevServerAddress => 'Indirizzo del server';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => 'Connetti';
	@override String get extDevServerDisconnect => 'Disconnetti';
	@override String get extDevServerConnecting => 'Connessione in corso…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Fornisce ${count} estensione: ${keys}',
		other: 'Fornisce ${count} estensioni: ${keys}',
	);
	@override String get extDevServerDisconnected => 'Non connesso';
	@override String extDevServerLastReload({required Object key, required Object time}) => 'Ultimo ricaricamento: ${key} alle ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} estensione con errori di build',
		other: '${count} estensioni con errori di build',
	);
	@override String extDevServerRefused({required Object reasons}) => 'Non caricate dal server: ${reasons}';
	@override String get extDevLink => 'Strumenti di sviluppo su questo computer';
	@override String extDevLinkListening({required Object port}) => 'h2kext-dev, eseguito nella cartella di un\'estensione, chiede qui di caricarla (porta ${port}).';
	@override String get extDevLinkStarting => 'Preparazione all\'ascolto degli strumenti di sviluppo…';
	@override String extDevLinkUnavailable({required Object ports}) => 'Gli strumenti di sviluppo non possono raggiungere questa app: le porte ${ports} sono tutte occupate.';
	@override String extDevLinkPortTaken({required Object port}) => 'Gli strumenti di sviluppo non possono raggiungere questa app: la porta ${port} è occupata.';
	@override String extDevLinkFailed({required Object error}) => 'Gli strumenti di sviluppo non possono raggiungere questa app: ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => 'Eseguire un\'estensione da ${tool}?';
	@override String extDevLinkBody({required Object tool, required Object keys, required Object dir}) => '${tool} chiede di caricare ${keys} da ${dir}, e di ricaricarla quando salvi.';
	@override String get extDevLinkWarning => 'Resta in esecuzione finché l\'app non viene chiusa, con tutto ciò che può fare un\'estensione installata. Consentilo solo se l\'hai avviato tu.';
	@override String get extDevLinkAllow => 'Consenti';
	@override String get extDevLinkDeny => 'Non Consentire';
	@override String get catalog => 'Catalogo Estensioni';
	@override String get catalogSearchTracks => 'Canali di Ricerca del Catalogo';
	@override String get catalogSearchStable => 'Solo Stabile';
	@override String get catalogSearchUnstable => 'Instabile o migliore';
	@override String get catalogSearchBleeding => 'Bleeding o migliore';
}

// Path: settings.about
class _Translations$settings$about$it extends Translations$settings$about$en {
	_Translations$settings$about$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get notices => 'Avvisi & Messaggi';
	@override String get noticesDescription => 'Annunci e messaggi di stato';
	@override String get releaseNotes => 'Note di Rilascio';
	@override String get copiedVersion => 'Dettagli della versione copiati negli appunti';
	@override String get credits => 'Crediti';
	@override String get creditsDescription => 'Le persone che realizzano questa app';
}

// Path: settings.credits
class _Translations$settings$credits$it extends Translations$settings$credits$en {
	_Translations$settings$credits$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Crediti';
	@override String createdBy({required Object callsign}) => 'Creato da ${callsign}';
	@override String openSource({required Object app}) => '${app} è Open Source';
	@override String get checkOutCode => 'Dai un\'occhiata al codice e contribuisci su GitHub!';
	@override String get teamPoLo => 'Team PoLo';
	@override String get creator => 'Creatore e sviluppatore principale';
	@override String get developer => 'Sviluppatore';
	@override String get leadSupport => 'Supporto Principale & Documentazione';
	@override String get moreContributors => 'Altri contributori';
	@override String codeContributor({required Object contributions}) => 'Contributore del Codice: ${contributions}';
	@override String get documentation => 'Documentazione';
}

// Path: settings.panels
class _Translations$settings$panels$it extends Translations$settings$panels$en {
	_Translations$settings$panels$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Preferenze dell\'Applicazione';
	@override String get settingsDescription => 'Fai funzionare l\'app come vuoi tu';
	@override String get commonSettings => 'Preferenze Comuni';
	@override String get syncDescription => 'Backup e sincronizzazione dei tuoi log tra i dispositivi';
	@override String get accountsDescription => 'Credenziali dei servizi, dati fuori rete e altro';
	@override String get extensions => 'Estensioni & Funzionalità';
	@override String get extensionsDescription => 'Attività, Contest, Pannelli della Dashboard e altre funzionalità';
	@override String get profilesDescription => 'Nominativo dell\'operatore e profilo di stazione';
	@override String get stationProfiles => 'Profili di Stazione';
	@override String get developerSettings => 'Impostazioni Sviluppatore';
	@override String get developerSettingsDescription => 'Strumenti di debug e sviluppo';
	@override String get about => 'Informazioni';
	@override String get aboutDescription => 'Versione, crediti e informazioni legali';
	@override String get unavailableTitle => 'Alcune impostazioni non sono disponibili';
	@override String get unavailableText => 'L\'ambiente di esecuzione delle estensioni non si è avviato, quindi mancano le impostazioni fornite dalle estensioni.';
	@override String get station => 'Configurazione Stazione';
	@override String get stationDescription => 'Controllo CAT e altre opzioni';
	@override String get peers => 'Altri Dispositivi';
	@override String get peersDescription => 'Connettiti ad altri dispositivi nei dintorni';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$it extends Translations$settings$gridPrecisionOpts$en {
	_Translations$settings$gridPrecisionOpts$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get six => '6 caratteri (FN31pr)';
	@override String get eight => '8 caratteri (FN31pr55)';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$it extends Translations$settings$gridPrecisionDescription$en {
	_Translations$settings$gridPrecisionDescription$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get six => '6 caratteri';
	@override String get eight => '8 caratteri';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$it extends Translations$settings$systemLists$en {
	_Translations$settings$systemLists$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => 'Radio Attuale';
	@override String radioForPosition({required Object position}) => 'Radio per la Posizione ${position}';
	@override String get currentRadioPhrase => 'la radio principale configurata';
	@override String radioForPositionPhrase({required Object position}) => 'la radio selezionata per la posizione ${position}';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$it extends Translations$themes$modeFixed$en {
	_Translations$themes$modeFixed$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get light => 'Questo tema è sempre in Modalità Chiara';
	@override String get dark => 'Questo tema è sempre in Modalità Scura';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$it extends Translations$keyboardShortcuts$sets$en {
	_Translations$keyboardShortcuts$sets$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get label => 'Set di Scorciatoie';
	@override String get title => 'Set di Scorciatoie da Tastiera';
	@override String get manage => 'Gestisci Set di Scorciatoie…';
	@override String get appDefaults => 'Predefinite dell\'App';
	@override String get carriedName => 'Le Mie Scorciatoie';
	@override String get appDefaultsLocked => 'Predefinite dell\'App sono i tasti propri dell\'app. Per cambiarli, duplica Predefinite dell\'App in Gestisci Set di Scorciatoie… e usa la copia.';
	@override String get fileLabel => 'Scorciatoie da tastiera Ham2K';
	@override String get fileStem => 'Scorciatoie da Tastiera';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$it extends Translations$keyboardShortcuts$command$en {
	_Translations$keyboardShortcuts$command$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'Apri la finestra dei comandi';
	@override String get toggleTheme => 'Alterna tra chiaro e scuro';
	@override String get toggleLanguage => 'Alterna tra inglese e spagnolo';
	@override String get fontScaleUp => 'Testo più grande';
	@override String get fontScaleDown => 'Testo più piccolo';
	@override String get fontScaleReset => 'Testo a dimensione normale';
	@override String get densityLooser => 'Layout più spazioso';
	@override String get densityDenser => 'Layout più compatto';
	@override String get densityAuto => 'Densità del layout automatica';
	@override String get find => 'Cerca nel log';
	@override String keyerMessage({required Object n}) => 'Trasmetti il messaggio ${n}';
	@override String get keyboardMode => 'Attiva o disattiva la modalità tastiera';
	@override String get stopKeying => 'Ferma la trasmissione';
	@override String get toggleStyle => 'Alterna tra Run e S&P';
	@override String get ptt => 'Push to talk';
	@override String get so2rStereo => 'SO2R: ascolta entrambe le radio, o solo quella con il focus';
	@override String get wipe => 'Cancella il contatto in inserimento';
	@override String get nextSuggestion => 'Nominativo suggerito successivo';
	@override String get previousSuggestion => 'Nominativo suggerito precedente';
	@override String get vfoFineUp => 'VFO su di un passo fine';
	@override String get vfoFineDown => 'VFO giù di un passo fine';
	@override String get vfoCoarseUp => 'VFO su di un passo ampio';
	@override String get vfoCoarseDown => 'VFO giù di un passo ampio';
	@override String get spotsNext => 'Prossimo spot salendo in banda';
	@override String get spotsPrevious => 'Prossimo spot scendendo in banda';
	@override String get spotsNextMult => 'Prossimo nuovo moltiplicatore salendo in banda';
	@override String get spotsPreviousMult => 'Prossimo nuovo moltiplicatore scendendo in banda';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$it extends Translations$keyboardShortcuts$fixed$en {
	_Translations$keyboardShortcuts$fixed$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'Digitazione dei nominativi';
	@override String get escape => 'Ferma la trasmissione, torna indietro di un passo o chiudi';
	@override String get enter => 'Metti a log il contatto';
	@override String get space => 'Campo successivo';
	@override String get tab => 'Campo successivo o precedente';
	@override String get arrows => 'Spostati tra campi, controlli e log';
	@override String get walk => 'Scorri il log a pagine, o vai all\'inizio o alla fine';
	@override String get undo => 'Annulla una cancellazione o un\'eliminazione';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$it extends Translations$keyboardShortcuts$editor$en {
	_Translations$keyboardShortcuts$editor$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'Aggiungi Scorciatoia';
	@override String get listening => 'Premi i tasti per la scorciatoia…';
	@override String get listeningHint => 'Esc interrompe l\'ascolto';
	@override String get addMidi => 'Aggiungi Controllo MIDI';
	@override String get listeningMidi => 'Premi un pulsante sul tuo controller MIDI…';
	@override String get midiNoController => 'Nessun controller MIDI è connesso. Aggiungine uno in Configurazione Stazione.';
	@override String midiMappedInController({required Object controller}) => 'Quel controllo è assegnato nelle impostazioni proprie di ${controller}, che prevalgono su una scorciatoia.';
	@override String get midiAlready => 'Quel controllo è già qui.';
	@override String midiMoves({required Object command}) => 'Era assegnato a ${command}; salvando viene spostato qui.';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => 'Aggiungi';
	@override String refusedFixed({required Object keys}) => '${keys} appartiene ai campi di logging o a una finestra di dialogo, e non può essere cambiato.';
	@override String refusedCallsign({required Object keys}) => '${keys} serve per digitare i nominativi. Tienilo premuto insieme a Cmd, Ctrl o Alt.';
	@override String reserved({required Object keys}) => 'Il sistema potrebbe intercettare ${keys} prima che l\'app lo veda.';
	@override String callField({required Object keys}) => '${keys} si digita anche nel campo del nominativo, per i comandi dell\'ora e i tag di banda. Se assegnato, lì prevale la scorciatoia.';
	@override String already({required Object keys}) => '${keys} è già uno dei tasti di questo comando.';
	@override String takeIt({required Object keys, required Object command}) => 'Togli ${keys} a “${command}”';
	@override String get resetDefault => 'Ripristina Predefinito';
	@override String get remove => 'Rimuovi';
	@override String get commandLabel => 'Comando';
	@override String get commandHint => 'Inserisci un comando valido, o più comandi separati da ";"';
	@override String get removeCommand => 'Rimuovi Comando';
	@override String commandUnknown({required Object text}) => 'Nessun comando corrisponde a “${text}”';
	@override String get noShortcuts => 'Ancora nessun tasto';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$it extends Translations$keyboardShortcuts$file$en {
	_Translations$keyboardShortcuts$file$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'Importa Scorciatoie';
	@override String writtenOn({required Object platform}) => 'Scritto su ${platform}.';
	@override String get writtenOnUnknown => 'Il file non dice su quale tastiera è stato scritto.';
	@override String get translate => 'A cosa deve corrispondere ciascuno di questi tasti su questa tastiera?';
	@override String get leaveOut => 'Escludi quelle scorciatoie';
	@override String unknown({required Object commands}) => 'Sconosciuti in questa versione, quindi esclusi: ${commands}';
	@override String unreadableChords({required Object chords}) => 'Non sono scorciatoie, quindi escluse: ${chords}';
	@override String refusedChords({required Object chords}) => 'Tasti che l\'app riserva a sé, quindi esclusi: ${chords}';
	@override String conflicts({required Object keys}) => 'Assegnati a più di un comando dopo l\'importazione: ${keys}';
	@override String get importAction => 'Importa';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$it extends Translations$keyboardShortcuts$modifier$en {
	_Translations$keyboardShortcuts$modifier$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Command';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$it extends Translations$keyboardShortcuts$platform$en {
	_Translations$keyboardShortcuts$platform$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$it extends Translations$sharedOperations$proposed$en {
	_Translations$sharedOperations$proposed$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => 'I membri hanno conservato ${title} mentre i tuoi dispositivi erano assenti';
	@override String get keptAny => 'I membri hanno conservato una delle tue operazioni condivise mentre i tuoi dispositivi erano assenti';
	@override String get review => 'Rivedi';
	@override String get title => 'Cosa hanno conservato i membri';
	@override String get body => 'Mentre i tuoi dispositivi erano assenti, i dispositivi dei membri hanno conservato questa operazione condivisa. Accetta per aggiungerla ai tuoi log con tutto ciò che hanno conservato.';
	@override String station({required Object call}) => 'Stazione: ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} contatto',
		other: '${count} contatti',
	);
	@override String members({required Object calls}) => 'Conservata da ${calls}';
	@override String get accept => 'Accetta';
	@override String get unreadable => 'Impossibile leggere cosa hanno conservato i membri. Riprova più tardi';
	@override String get gone => 'Non c\'è più nulla in attesa per questa operazione';
	@override String get notTaken => 'Impossibile aggiungere questa operazione ai tuoi log';
	@override String get noRecord => 'I membri hanno conservato i contatti ma non l\'operazione stessa. Riprova quando avranno sincronizzato';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$it extends Translations$sharedOperations$ended$en {
	_Translations$sharedOperations$ended$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => '${title} è terminata. Conservare una copia nei tuoi log?';
	@override String get offerAny => 'Un\'operazione condivisa è terminata. Conservare una copia nei tuoi log?';
	@override String get keep => 'Conserva una copia';
	@override String get noThanks => 'No, grazie';
	@override String notKept({required Object title}) => 'Impossibile conservare una copia di ${title}. Riprovare?';
	@override String get untitled => 'un\'operazione condivisa';
	@override String purgedEnded({required Object title}) => 'Rimossa ${title} da questo dispositivo: la condivisione è terminata';
	@override String purgedRemoved({required Object title}) => 'Rimossa ${title} da questo dispositivo: ne sei stato rimosso';
	@override String purgedLeft({required Object title}) => 'Rimossa ${title} da questo dispositivo: ne sei uscito';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$it extends Translations$sharedOperations$refused$en {
	_Translations$sharedOperations$refused$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modifica non salvata';
	@override String get sharingEnded => 'Questa operazione condivisa è terminata. Puoi ancora leggerla, ma non modificarla';
	@override String get notAdmitted => 'Questo dispositivo al momento non partecipa a questa operazione condivisa, quindi non può modificarla';
	@override String get noMaker => 'La sincronizzazione deve essere attiva e connessa al tuo account per mettere contatti a log in questa operazione condivisa';
	@override String get viewOnly => 'Puoi vedere questa operazione condivisa, ma non metterci contatti a log';
	@override String get notOwnContact => 'In questa operazione condivisa puoi modificare solo i contatti messi a log da questo dispositivo';
	@override String get needsManage => 'Solo il proprietario o un gestore di questa operazione condivisa può fare questa modifica';
	@override String get needsOwner => 'Solo il proprietario di questa operazione condivisa può fare questa modifica';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$it extends Translations$wrapped$footer$en {
	_Translations$wrapped$footer$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call}';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$it extends Translations$wrapped$intro$en {
	_Translations$wrapped$intro$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Il tuo';
	@override String get onTheAir => 'in aria';
	@override String counting({required Object percent}) => 'Sintonia… ${percent}%';
	@override String get error => 'Impossibile leggere il tuo log';
	@override String notEnough({required Object count, required Object year}) => 'Per Wrapped servono ${count} QSO nel ${year}';
	@override String get swipe => 'Scorri verso l\'alto per scoprire il tuo anno!';
	@override String get swipeDesktop => 'Scorri verso il basso per scoprire il tuo anno!';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$it extends Translations$wrapped$totals$en {
	_Translations$wrapped$totals$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Quest\'anno hai messo a log';
	@override String get qsos => 'QSO';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'in ${fmtCount} operazione',
		other: 'in ${fmtCount} operazioni',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'in ${fmtCount} giorno',
		other: 'in ${fmtCount} giorni diversi',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'nell\'arco di un\'ora in aria',
		other: 'nell\'arco di ${fmtCount} ore in aria',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'nell\'arco di un minuto in aria',
		other: 'nell\'arco di ${fmtCount} minuti in aria',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${fmtCount} minuto',
		other: '${fmtCount} minuti',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${fmtCount} ora',
		other: '${fmtCount} ore',
	);
	@override String every({required Object every}) => 'Cioè un QSO ogni ${every},';
	@override String get allYear => 'per tutto l\'anno.';
}

// Path: wrapped.bandsModes
class _Translations$wrapped$bandsModes$it extends Translations$wrapped$bandsModes$en {
	_Translations$wrapped$bandsModes$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'La tua casa sulla sintonia era';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${freq} · ${fmtCount} QSO',
		other: '${freq} · ${fmtCount} QSO',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${fmtCount} QSO in CW fa di te',
		other: '${fmtCount} QSO in CW fanno di te',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${fmtCount} QSO in fonia fa di te',
		other: '${fmtCount} QSO in fonia fanno di te',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${fmtCount} QSO in digitale fa di te',
		other: '${fmtCount} QSO in digitale fanno di te',
	);
	@override String get cwPersona => 'un intenditore di CW';
	@override String get phonePersona => 'una voce dell\'etere';
	@override String get dataPersona => 'un sussurratore digitale';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$it extends Translations$wrapped$activations$en {
	_Translations$wrapped$activations$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Sei uscito e hai attivato';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'in ${fmtCount} attivazione ${program} completa',
		other: 'in ${fmtCount} attivazioni ${program} complete',
	);
	@override String get favorite => 'Il tuo posto preferito';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${fmtCount} attivazione',
		other: '${fmtCount} attivazioni',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$it extends Translations$wrapped$hunting$en {
	_Translations$wrapped$hunting$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Dall\'altra parte, hai cacciato';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'in ${fmtCount} QSO ${program}',
		other: 'in ${fmtCount} QSO ${program}',
	);
	@override String get favorite => 'La referenza a cui tornavi sempre';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSO',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$it extends Translations$wrapped$programs$en {
	_Translations$wrapped$programs$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'parco',
		other: 'parchi',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'vetta',
		other: 'vette',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'riserva naturale',
		other: 'riserve naturali',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'vetta',
		other: 'vette',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'bunker',
		other: 'bunker',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'faro',
		other: 'fari',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'faro',
		other: 'fari',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'castello',
		other: 'castelli',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'castello',
		other: 'castelli',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'castello',
		other: 'castelli',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'lago',
		other: 'laghi',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'silo',
		other: 'silos',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'torre',
		other: 'torri',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'mulino',
		other: 'mulini',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'luogo',
		other: 'luoghi',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'gmina',
		other: 'gmina',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'referenza',
		other: 'referenze',
	);
}

// Path: wrapped.people
class _Translations$wrapped$people$it extends Translations$wrapped$people$en {
	_Translations$wrapped$people$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Hai lavorato';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'stazione diversa',
		other: 'stazioni diverse',
	);
	@override String once({required Object fmtCount}) => '${fmtCount} di queste una sola volta';
	@override String get bestie => 'Il tuo amico del cuore in aria';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${fmtCount} QSO insieme',
		other: '${fmtCount} QSO insieme',
	);
	@override String get regulars => 'Anche tra le tue chiamate rapide';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSO',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$it extends Translations$wrapped$dxcc$en {
	_Translations$wrapped$dxcc$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'I tuoi segnali hanno raggiunto';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'entità DXCC',
		other: 'entità DXCC',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'in ${fmtCount} continente',
		other: 'in ${fmtCount} continenti',
	);
	@override String newToLog({required Object fmtCount}) => '${fmtCount} nuove nel tuo log';
	@override String andMore({required Object fmtCount}) => 'e ${fmtCount} altre';
	@override String get mostWorked => 'Le più lavorate';
}

// Path: wrapped.map
class _Translations$wrapped$map$it extends Translations$wrapped$map$en {
	_Translations$wrapped$map$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Dove sono atterrati i tuoi QSO';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'locatore',
		other: 'locatori',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'in ${fmtCount} campo Maidenhead',
		other: 'in ${fmtCount} campi Maidenhead',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'e hai operato da ${fmtCount} locatore',
		other: 'e hai operato da ${fmtCount} locatori',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$it extends Translations$wrapped$distance$en {
	_Translations$wrapped$distance$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'I tuoi segnali hanno percorso';
	@override String get km => 'chilometri';
	@override String get miles => 'miglia';
	@override String moon({required Object fmtCount}) => 'Cioè ${fmtCount} viaggi fino alla Luna';
	@override String laps({required Object fmtCount}) => 'Cioè ${fmtCount} giri intorno alla Terra';
	@override String partLap({required Object percent}) => 'Cioè il ${percent}% del giro della Terra';
	@override String get longest => 'Il tuo QSO più lontano ha raggiunto';
}

// Path: wrapped.time
class _Translations$wrapped$time$it extends Translations$wrapped$time$en {
	_Translations$wrapped$time$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'I tuoi orari in radio dicono';
	@override String get nightOwl => 'Nottambulo';
	@override String get nightOwlLine => 'Dopo il tramonto le bande sono migliori';
	@override String get earlyBird => 'Pattuglia dell\'Alba';
	@override String get earlyBirdLine => 'In aria prima di colazione';
	@override String get lunchBreak => 'Operatore da Pausa Pranzo';
	@override String get lunchBreakLine => 'Panino in una mano, microfono nell\'altra';
	@override String get weekendWarrior => 'Guerriero del Weekend';
	@override String get weekendWarriorLine => 'Il sabato e la domenica sono della radio';
	@override String get anytime => 'Operatore a Tutte le Ore';
	@override String get anytimeLine => 'Ogni ora è buona per la radio';
	@override String bestHour({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Ora migliore: ${fmtCount} QSO, ${date} alle ${time}',
		other: 'Ora migliore: ${fmtCount} QSO, ${date} alle ${time}',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Giorno più intenso: ${date}, ${fmtCount} QSO',
		other: 'Giorno più intenso: ${date}, ${fmtCount} QSO',
	);
}

// Path: wrapped.endings
class _Translations$wrapped$endings$it extends Translations$wrapped$endings$en {
	_Translations$wrapped$endings$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Hai lavorato nominativi che terminano con';
	@override String get kickerAll => 'Nominativi che terminano con ogni lettera,';
	@override String get aToZ => 'dalla A alla Z';
	@override String ofLetters({required Object total}) => 'delle ${total} lettere';
	@override String get all => 'Proprio tutte.';
	@override String missing({required Object letters}) => 'Mancano ancora: ${letters}';
	@override String missingCount({required Object fmtCount}) => '${fmtCount} lettere ancora da trovare';
	@override String get nextYear => 'Qualcosa da cacciare l\'anno prossimo';
}

// Path: wrapped.support
class _Translations$wrapped$support$it extends Translations$wrapped$support$en {
	_Translations$wrapped$support$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => 'Vogliamo dirti';
	@override String get thankYou => 'Grazie';
	@override String get trusting => 'per aver affidato a Ham2K tutti quei QSO!';
	@override String isSupporter({required Object year}) => 'e grazie per essere un sostenitore ${year}!';
	@override String get moreHelp => 'Ma un aiuto in più ci fa sempre comodo per mandare avanti questo progetto.';
	@override String get isSubscriber => 'e grazie per essere un abbonato!';
	@override String badgeToo({required Object year}) => 'Vuoi anche il badge ${year}?';
	@override String lastChance({required Object year}) => 'Questa è la tua ultima occasione per ottenere il badge ${year}';
	@override String get openSource => 'Questa app è gratuita e open source.';
	@override String get relyOnYou => 'Contiamo sul sostegno di utenti come te per mandare avanti questo progetto!';
	@override String get sharingHelps => 'Non oggi? Anche condividere il tuo Wrapped aiuta.';
	@override String become({required Object year}) => 'Diventa Sostenitore ${year}';
	@override String get contributeMore => 'Contribuisci di più';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$it extends Translations$wrapped$notice$en {
	_Translations$wrapped$notice$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'È tempo di riflettere';
	@override String text({required Object year}) => 'sul tuo ${year}';
	@override String get go => 'Andiamo!';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$it extends Translations$wrapped$settingsRow$en {
	_Translations$wrapped$settingsRow$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get description => 'Il tuo anno da radioamatore!';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$it extends Translations$home$logs$unreadable$en {
	_Translations$home$logs$unreadable$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Impossibile leggere ${n} QSO di questo log',
		other: 'Impossibile leggere ${n} QSO di questo log',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Impossibile leggere ${n} QSO di questo log, e un\'esportazione lo escluderebbe',
		other: 'Impossibile leggere ${n} QSO di questo log, e un\'esportazione li escluderebbe',
	);
	@override String get details => 'Dettagli…';
	@override String get title => 'QSO illeggibili';
	@override String get intro => 'Questi QSO sono memorizzati su questo dispositivo, ma i loro dati sono danneggiati, quindi il log li esclude. Copia i dettagli per inviarli con una richiesta di assistenza.';
	@override String notJson({required Object detail}) => 'JSON non valido: ${detail}';
	@override String notAnObject({required Object detail}) => 'Non è un record di QSO: i dati sono JSON ${detail}';
	@override String operation({required Object title}) => 'Operazione: ${title}';
	@override String get unknownOperation => 'Operazione non trovata su questo dispositivo';
	@override String get operationLookupFailed => 'Impossibile cercare l\'operazione';
	@override String storedData({required Object count}) => 'Dati memorizzati (${count} caratteri)';
	@override String get copied => 'Dettagli copiati negli appunti';
	@override String get notCopied => 'Impossibile copiare i dettagli';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$it extends Translations$home$logs$sheet$en {
	_Translations$home$logs$sheet$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'Nominativi di Stazione';
	@override String get groupBy => 'Raggruppa per';
	@override String get period => 'Periodo';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$it extends Translations$home$logs$groupBy$en {
	_Translations$home$logs$groupBy$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get none => 'Non raggruppati';
	@override String get date => 'Data';
	@override String get dx => 'DX';
	@override String get unknownContinent => 'Continente sconosciuto';
	@override String get unknownEntity => 'Entità sconosciuta';
	@override String get unknownDate => 'Senza data';
}

// Path: home.logs.period
class _Translations$home$logs$period$it extends Translations$home$logs$period$en {
	_Translations$home$logs$period$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => 'Questo mese';
	@override String get last3Months => 'Ultimi 3 mesi';
	@override String get thisYear => 'Quest\'anno';
	@override String get lastYear => 'Anno scorso';
	@override String get allTime => 'Da sempre';
	@override String get custom => 'Intervallo personalizzato';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$it extends Translations$home$logs$periodTitle$en {
	_Translations$home$logs$periodTitle$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => '(${span})';
	@override String get custom => 'Intervallo Personalizzato';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$it extends Translations$home$logs$columns$en {
	_Translations$home$logs$columns$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get date => 'Data';
	@override String get time => 'Ora';
	@override String get freq => 'Frequenza';
	@override String get mode => 'Modo';
	@override String get call => 'Nominativo';
	@override String get name => 'Nome';
	@override String get station => 'Stazione';
	@override String get band => 'Banda';
	@override String get sent => 'Inviato';
	@override String get rcvd => 'Ricev';
	@override String get grid => 'Locatore';
	@override String get state => 'Stato';
	@override String get country => 'Paese';
	@override String get refs => 'Ref';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class _Translations$home$logs$imports$it extends Translations$home$logs$imports$en {
	_Translations$home$logs$imports$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importazioni';
	@override String get adif => 'Importa ADIF…';
	@override String get adifDescription => 'Aggiungi ai tuoi log i contatti di un file ADIF';
	@override String get pullSection => 'Scarica dai Servizi';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => 'Ultimo scaricamento: ${date}';
	@override String get neverPulled => 'Mai scaricato: il primo scaricamento porta tutto';
	@override String get pullEverything => 'Scarica tutto';
	@override String pulling({required Object service}) => 'Scaricamento da ${service}…';
	@override String pullFailed({required Object service, required Object error}) => 'Impossibile scaricare da ${service}: ${error}';
	@override String get pullsUnavailable => 'I servizi non sono disponibili in questo momento';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$it extends Translations$home$logs$qsl$en {
	_Translations$home$logs$qsl$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'Cartolina QSL';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$it extends Translations$home$logs$panels$en {
	_Translations$home$logs$panels$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'Log QSO';
	@override String get qsosDescription => 'I QSO del nominativo selezionato, in tutte le operazioni.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Il numero totale di QSO, o la ricerca del nominativo del QSO selezionato.';
	@override String get map => 'Mappa';
	@override String get mapDescription => 'La posizione del QSO selezionato.';
}

// Path: home.logs.import
class _Translations$home$logs$import$it extends Translations$home$logs$import$en {
	_Translations$home$logs$import$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Nominativo: ${calls}',
		other: 'Nominativi: ${calls}',
	);
	@override String get noStationCall => 'Nessun Nominativo di Stazione';
	@override String date({required Object date}) => 'Data: ${date}';
	@override String dateRange({required Object range}) => 'Intervallo di date: ${range}';
	@override String get skippedOne => 'Impossibile leggere 1 record';
	@override String skippedOther({required Object count}) => 'Impossibile leggere ${count} record';
	@override String get readingTitle => 'Lettura del file ADIF…';
	@override String get parsingTitle => 'Analisi dei record…';
	@override String get comparingTitle => 'Confronto con le importazioni precedenti…';
	@override String get checkingTitle => 'Controllo dei duplicati…';
	@override String get importingTitle => 'Importazione dei QSO…';
	@override String readingDetail({required Object kb}) => '${kb} Kb';
	@override String checkingDetail({required Object done, required Object total}) => '${done} di ${total} controllati';
	@override String parsingDetail({required Object done, required Object total}) => '${done} di ${total} Kb';
	@override String comparingDetail({required Object done, required Object total}) => '${done} di ${total} confrontati';
	@override String importingDetail({required Object imported, required Object total}) => '${imported} importati, su ${total}';
}

// Path: home.logs.review
class _Translations$home$logs$review$it extends Translations$home$logs$review$en {
	_Translations$home$logs$review$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'Gruppi di Revisione';
	@override String get title => 'Revisione';
	@override String get column => 'Problema';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} QSO da rivedere',
		other: '${n} QSO da rivedere',
	);
	@override String get pin => 'Tieni per dopo';
	@override String get unpin => 'Non tenere più';
	@override String get dismissAll => 'Ignora tutti';
	@override String get close => 'Torna al log';
	@override String get dismiss => 'Ignora';
	@override String get restore => 'Ripristina';
	@override String get edited => 'Modificato in seguito';
	@override String get empty => 'Qui non resta nulla da rivedere';
	@override String get gone => 'Quel gruppo di revisione non c\'è più';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$it extends Translations$operation$layout$layouts$en {
	_Translations$operation$layout$layouts$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Predefinito';
	@override String untitledName({required Object number}) => 'Layout ${number}';
	@override String switcherLabel({required Object name}) => 'Layout: ${name}';
	@override String get menuNew => 'Nuovo…';
	@override String get menuExport => 'Esporta…';
	@override String get menuImport => 'Importa…';
	@override String get menuTitle => 'Layout';
	@override String get newTitle => 'Nuovo Layout';
	@override String get editTitle => 'Modifica Layout';
	@override String get edit => 'Modifica';
	@override String get duplicateCurrent => 'Duplica il layout attuale';
	@override String get startFromDefault => 'Parti dal layout predefinito';
	@override String get nameLabel => 'Nome';
	@override String get descriptionLabel => 'Descrizione';
	@override String get create => 'Crea';
	@override String leaveEditTitle({required Object name}) => 'Salvare le modifiche a "${name}"?';
	@override String get leaveEditBody => 'Questo layout ha modifiche che non hai salvato.';
	@override String get discard => 'Scarta';
	@override String get deleteTitle => 'Eliminare questo layout?';
	@override String deleteBody({required Object name}) => 'Sei sicuro di voler eliminare il layout "${name}"?';
	@override String get exportTitle => 'Esporta Layout';
	@override String get exportPick => 'Pannelli da esportare';
	@override String get tabSet => 'Gruppo di Schede';
	@override String get exportAction => 'Esporta';
	@override String exported({required Object location}) => 'Layout salvato in ${location}';
	@override String exportFailed({required Object error}) => 'Impossibile esportare il layout: ${error}';
	@override String get importTitle => 'Importa Layout';
	@override String importFromOtherView({required Object view}) => 'Creato per la vista ${view}: i pannelli presenti solo in quella vista vengono esclusi.';
	@override String get viewHome => 'Home';
	@override String get viewOperation => 'Operazione';
	@override String get viewLogs => 'Log';
	@override String get viewChase => 'Caccia';
	@override String get importAsNew => 'Come nuovo layout';
	@override String get importReplace => 'Al posto di questo layout';
	@override String get importAdd => 'Aggiunto a questo layout';
	@override String get importAddHint => 'I pannelli vengono aggiunti in una nuova colonna a destra.';
	@override String get importPick => 'Pannelli da importare';
	@override String get importReplaceSettings => 'Sostituisci le impostazioni dei pannelli già configurati qui';
	@override String get importAction => 'Importa';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} non è un layout che questa app possa leggere: ${problem}';
	@override String problemNotYaml({required Object line}) => 'il testo non è YAML valido (riga ${line})';
	@override String get problemNotLayoutFile => 'non è un file di layout Ham2K';
	@override String get problemNewerVersion => 'è stato scritto da una versione più recente dell\'app';
	@override String get problemNoArrangement => 'non contiene alcuna disposizione';
	@override String get problemMalformed => 'una parte non rispetta il formato dei layout';
	@override String get problemTooLarge => 'è troppo grande';
	@override String importPickerFailed({required Object error}) => 'Impossibile aprire il file: ${error}';
	@override String importFailed({required Object error}) => 'Impossibile importare il layout: ${error}';
	@override String duplicateFailed({required Object error}) => 'Impossibile copiare il layout: ${error}';
	@override String get importNothing => 'Nessun pannello scelto, quindi non è stato importato nulla.';
	@override String importSkipped({required Object panels}) => 'Esclusi: ${panels}';
	@override String importKeptPinned({required Object panels}) => 'Mantenuto ${panels}: la disposizione per schermi piccoli non può farne a meno.';
	@override String get notOffered => 'Non disponibile in questa vista';
	@override String get alreadyPlaced => 'Già in questo layout';
	@override String needsExtension({required Object name}) => 'Richiede ${name}';
	@override String get listRecoveredTitle => 'Impossibile leggere i nomi dei layout';
	@override String get listRecoveredBody => 'Impossibile leggere l\'elenco dei layout di questa vista. Tutti i layout sono ancora qui, numerati al posto del nome.';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$it extends Translations$operation$layout$panels$en {
	_Translations$operation$layout$panels$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'Il log e i campi di inserimento';
	@override String get infoDescription => 'Cosa sappiamo della stazione che stai lavorando';
	@override String get infoTheme => 'Tema';
	@override String get infoThemeApp => 'Automatico';
	@override String get infoThemeGray => 'Grigio';
	@override String get infoThemeMuted => 'Tenue';
	@override String get infoThemeContrast => 'Contrasto';
	@override String get infoThemeTeal => 'Verde acqua';
	@override String get infoChecklistStyle => 'Stile della Checklist';
	@override String get infoHighlightPending => 'Evidenzia quelli in sospeso';
	@override String get infoHighlightWorked => 'Evidenzia quelli lavorati';
	@override String get spotsDescription => 'Spots dai cluster e dai programmi di attività';
	@override String get mapDescription => 'Dove si trovano i contatti';
	@override String get summariesDescription => 'Statistiche e punteggi dell\'operazione, nelle sezioni e nell\'ordine che scegli';
	@override String get summariesSections => 'Sezioni e Ordine';
	@override String get summariesDays => 'Ogni giorno';
	@override String get summariesReset => 'Ripristina elenco';
	@override String get summariesAllHidden => 'Tutte le sezioni sono nascoste. Scegli quelle da mostrare nelle impostazioni di questo pannello.';
	@override String get clockDescription => 'Un orologio, in qualsiasi fuso orario';
	@override String get clockFace => 'Quadrante';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'Analogico';
	@override String get clockZone => 'Fuso Orario';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'Questo dispositivo';
	@override String get clockShowSeconds => 'Mostra secondi';
	@override String get weatherDescription => 'Condizioni attuali e delle prossime otto ore, dove stai operando';
	@override String get weatherUseOperationLocation => 'Usa la posizione dell\'operazione';
	@override String get weatherLocation => 'Posizione';
	@override String get weatherLocationDescription => 'Un locatore (FN31pr) o lat,lon. Ignorato finché \'Usa la posizione dell\'operazione\' è selezionato.';
	@override String get weatherNoLocation => 'Nessuna posizione impostata. Assegna una posizione a questo pannello nelle sue impostazioni, o mettilo in un\'operazione che ne ha una.';
	@override String weatherBadLocation({required Object location}) => 'Impossibile leggere la posizione ${location}. Usa un locatore come FN31pr, o 42.36,-71.06.';
	@override String get weatherUnreachable => 'Impossibile raggiungere Open-Meteo — nessuna rete? Nuovo tentativo a breve.';
	@override String get weatherUnreadable => 'Open-Meteo ha risposto, ma con dati non leggibili. Nuovo tentativo a breve.';
	@override String weatherGusts({required Object speed}) => 'raffiche ${speed}';
	@override String get panelAgeNow => 'adesso';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} min fa',
		other: '${count} min fa',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${count} ora fa',
		other: '${count} ore fa',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$it weatherConditions = _Translations$operation$layout$panels$weatherConditions$it._(_root);
	@override String get websiteDescription => 'Una pagina web a tua scelta, in un riquadro';
	@override String get websiteUrl => 'Indirizzo';
	@override String get websiteRefresh => 'Aggiorna';
	@override String get websiteRefreshNever => 'Mai';
	@override String get websiteRefresh1 => 'Ogni minuto';
	@override String get websiteRefresh5 => 'Ogni 5 minuti';
	@override String get websiteRefresh15 => 'Ogni 15 minuti';
	@override String get websiteTitle => 'Nome del Pannello';
	@override String get websiteRefreshNow => 'Aggiorna ora';
	@override String get websiteNoUrl => 'Ancora nessun indirizzo. Apri le impostazioni di questo pannello per scegliere una pagina.';
	@override String get websiteBadUrl => 'Non sembra un indirizzo web. Deve iniziare con https://';
	@override String get websiteNotHttps => 'Solo gli indirizzi https:// possono essere mostrati qui.';
	@override String get websiteUnsupported => 'Su questo sistema non si possono mostrare pagine web in un pannello.';
	@override String get websiteOpenExternally => 'Apri nel Browser';
	@override String websiteLoadFailed({required Object reason}) => 'Impossibile caricare la pagina: ${reason}';
	@override String websiteBack({required Object site}) => 'Torna a ${site}';
	@override String get remoteScreenDescription => 'Uno schermo, un\'app o una finestra condivisi da un altro dei tuoi dispositivi.';
	@override String get remoteScreenTarget => 'Schermo';
	@override String get remoteScreenChoose => 'Scegli uno schermo…';
	@override String get remoteScreenPickerTitle => 'Schermi Condivisi';
	@override String get remoteScreenPickerEmpty => 'Nessuno dei tuoi dispositivi sta condividendo uno schermo. Attiva Condividi schermi e finestre in Impostazioni → Altri Dispositivi, sul dispositivo che vuoi vedere.';
	@override String get remoteScreenUnset => 'Nessuno schermo scelto. Apri le impostazioni di questo pannello per sceglierne uno condiviso dagli altri tuoi dispositivi.';
	@override String get remoteScreenConnecting => 'Connessione in corso…';
	@override String get remoteScreenPeerAway => 'Quel dispositivo non è connesso in questo momento.';
	@override String get remoteScreenNotOffered => 'Quel dispositivo ha smesso di condividere questo schermo.';
	@override String get remoteScreenNoListener => 'Quel dispositivo non può accettare connessioni — controlla il suo firewall.';
	@override String get remoteScreenNoLan => 'Gli schermi sono condivisi solo sulla rete locale, non via Bluetooth.';
	@override String get remoteScreenRefused => 'Quel dispositivo ha rifiutato di condividere questo schermo.';
	@override String get remoteScreenAdjust => 'Regola Vista';
	@override String get remoteScreenDetail => 'Dettaglio';
	@override String get remoteScreenDetailStandard => 'Standard';
	@override String get remoteScreenDetailHigh => 'Alto';
	@override String get remoteScreenDetailMaximum => 'Massimo';
	@override String get remoteScreenAdjustDone => 'OK';
	@override String get remoteScreenZoomIn => 'Ingrandisci';
	@override String get remoteScreenZoomOut => 'Riduci';
	@override String get remoteScreenStopped => 'Quello schermo o quella finestra non è più visibile.';
	@override String get remoteScreenCaptureFailed => 'Quel dispositivo non è riuscito a catturare quello schermo — potrebbe servirgli l\'autorizzazione Registrazione Schermo.';
	@override String get remoteScreenNoAnswer => 'Quel dispositivo non ha risposto. Potrebbe non avere la condivisione schermo attiva.';
	@override String get remoteScreenNoMedia => 'Impossibile aprire una connessione per l\'immagine. Controlla il firewall su questo dispositivo.';
	@override String get remoteScreenWrongAddress => 'Quel dispositivo ha rifiutato la connessione per l\'immagine perché proveniva da un altro indirizzo di rete. Se questo dispositivo è su più di una rete, usane una sola.';
	@override String get solarDescription => 'Condizioni solari e geomagnetiche, con la propagazione banda per banda';
	@override String get solarUnreachable => 'Impossibile raggiungere hamqsl.com — nessuna rete? Nuovo tentativo a breve.';
	@override String get solarUnreadable => 'hamqsl.com ha risposto, ma non con dati utilizzabili. Nuovo tentativo a breve.';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => 'Giorno';
	@override String get solarBandNight => 'Notte';
	@override String get solarBandGood => 'Buona';
	@override String get solarBandFair => 'Discreta';
	@override String get solarBandPoor => 'Scarsa';
	@override String solarSources({required Object primary, required Object secondary}) => 'Fonti: ${primary}, ${secondary}';
	@override String get remoteScreenDegraded => 'La connessione è in difficoltà — alcuni fotogrammi vengono saltati.';
	@override String get remoteScreenStalled => 'I fotogrammi non arrivano più — questa connessione potrebbe essere troppo lenta.';
	@override String get radioDescription => 'Il pannello frontale di una radio — frequenza, modo e potenza, sotto controllo CAT';
	@override String get radioStyle => 'Stile';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'Moderno';
	@override String get radioRadio => 'Radio';
	@override String radioAutoNamed({required Object name}) => 'VFO A — ${name}';
	@override String get radioAutoNone => 'VFO A — nessuna radio designata';
	@override String get radioNoRadio => 'Nessuna radio da mostrare. Scegline una nelle impostazioni di questo pannello, o aggiungine una in Configurazione Stazione.';
	@override String get radioNotConfigured => 'Questa radio non è ancora configurata. Scegli la sua porta o il suo indirizzo in Configurazione Stazione.';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => 'Radio non connessa';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'Connetti questa radio';
	@override String get radioDisconnect => 'Disconnetti questa radio';
	@override String get radioStopConnecting => 'Interrompi il tentativo di connessione a questa radio';
	@override String get radioStale => 'NESSUN DATO';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'ROS';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'ROS alto';
	@override String get rotatorNoRotator => 'Nessun rotore da mostrare. Scegline uno nelle impostazioni di questo pannello, o aggiungine uno in Configurazione Stazione.';
	@override String get rotatorNoLocation => 'Nessuna posizione su cui centrare la mappa. Impostane una nelle impostazioni di questo pannello.';
	@override String get rotatorDisconnected => 'disconnesso';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => 'non risponde';
	@override String get rotatorResetView => 'Mostra di nuovo tutta la mappa';
	@override String get mapResetView => 'Torna alla vista propria del pannello';
	@override String rotatorElevation({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNorth => 'N';
	@override String get rotatorEast => 'E';
	@override String get rotatorSouth => 'S';
	@override String get rotatorWest => 'O';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$it extends Translations$operation$export$compactFileNames$en {
	_Translations$operation$export$compactFileNames$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Usa nomi di file compatti';
	@override String get descriptionOn => 'Nomi brevi pensati per i sistemi di caricamento, come N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => 'Nomi leggibili, come 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$it extends Translations$operation$export$includePrivateData$en {
	_Translations$operation$export$includePrivateData$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Includi informazioni private';
	@override String get descriptionOn => 'Nomi, indirizzi, email, locatori e note sono inclusi';
	@override String get descriptionOff => 'Nomi, indirizzi, email, locatori e note sono esclusi';
	@override String get note => 'L\'Esportazione ADIF Completa include sempre tutto';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$it extends Translations$operation$export$stash$en {
	_Translations$operation$export$stash$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => 'Prima aggiungi un indirizzo email';
	@override String get needsEmailBody => 'L\'Archivio File di Ham2K invia i tuoi file all\'indirizzo email del tuo account LoFi, con cui accedi a stash.ham2k.net. Il tuo account non ne ha ancora uno confermato — aggiungilo in Impostazioni › Sincronizzazione Cloud.';
	@override String get openSyncSettings => 'Apri Sincronizzazione Cloud';
	@override String get replaceTitle => 'L\'archivio recente verrà sostituito';
	@override String replaceBody({required Object name}) => 'Hai inviato “${name}” meno di 6 ore fa e non è stato ancora scaricato. Gli account gratuiti conservano un solo archivio alla volta, quindi inviare ora lo sostituisce.';
	@override String get replaceConfirm => 'Invia lo stesso';
	@override String get failedTitle => 'Impossibile inviare all\'Archivio File di Ham2K';
	@override String get sentTitle => 'Inviato all\'Archivio File di Ham2K';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Puoi recuperare questo file visitando **[stash.ham2k.net](https://stash.ham2k.net)** da qualsiasi browser.',
		other: 'Puoi recuperare questi file visitando **[stash.ham2k.net](https://stash.ham2k.net)** da qualsiasi browser.',
	);
	@override String get mayHaveArrived => 'Nessuna risposta dall\'archivio — il file potrebbe essere arrivato comunque. Controlla stash.ham2k.net prima di inviare di nuovo';
	@override String get notSent => 'non inviato';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Questo file non è arrivato:',
		other: 'Questi ${n} file non sono arrivati:',
	);
	@override String get emailOffer => 'Oppure, per tua comodità, possiamo inviarti un\'email con un link diretto.';
	@override String get emailMe => 'Inviami un link via email';
	@override String get emailSent => 'Ti abbiamo inviato un link per il download.';
	@override String emailFailed({required Object error}) => 'Impossibile inviare l\'email: ${error}';
	@override String get freeTier => 'Gli account gratuiti possono conservare solo un archivio alla volta. Gli abbonati possono conservarne quanti ne vogliono.';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: 'Inviato ${n} file all\'Archivio File di Ham2K (stash.ham2k.net)',
		other: 'Inviati ${n} file all\'Archivio File di Ham2K (stash.ham2k.net)',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$it extends Translations$operation$export$push$en {
	_Translations$operation$export$push$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sincronizza & Invia ai Servizi';
	@override String get pushOnlyTitle => 'Invia ai Servizi';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} QSO da inviare',
		other: '${n} QSO da inviare',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} da rimuovere',
		other: '${n} da rimuovere',
	);
	@override String toSendTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} QSO da inviare a ${destination}',
		other: '${n} QSO da inviare a ${destination}',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} QSO inviato',
		other: 'Tutti i ${n} QSO inviati',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} QSO inviato a ${destination}',
		other: 'Tutti i ${n} QSO inviati a ${destination}',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} QSO inviato',
		other: '${n} QSO inviati',
	);
	@override String get nothingToSend => 'Niente da inviare';
	@override String get done => 'Fatto';
	@override String pending({required Object count}) => '${count} in sospeso';
	@override String completed({required Object count}) => '${count} completati';
	@override String get button => 'Invia';
	@override String buttonFor({required Object name}) => 'Invia: ${name}';
	@override String progress({required Object done, required Object total}) => 'Invio ${done} di ${total}…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count,
		one: '${n} fallito: ${error}',
		other: '${n} falliti, il primo: ${error}',
	);
	@override String pushFailed({required Object error}) => 'Invio fallito: ${error}';
	@override String get timedOut => 'Il servizio ha impiegato troppo tempo a rispondere, quindi l\'invio si è interrotto. Invia di nuovo per completarlo.';
	@override String loadFailed({required Object error}) => 'Impossibile controllare i servizi: ${error}';
	@override String get checkFailed => 'Impossibile controllare';
	@override String get review => 'Rivedi';
	@override String reviewFor({required Object name}) => 'Rivedi i QSO che ${name} non ha accettato';
	@override String get reviewNotKept => 'Per motivi imprevisti, non è stato possibile preparare l\'elenco di errori e altri problemi da rivedere. Invia di nuovo per riprovare.';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$it extends Translations$operation$spots$continents$en {
	_Translations$operation$spots$continents$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get af => 'Africa';
	@override String get as => 'Asia';
	@override String get eu => 'Europa';
	@override String get na => 'Nord America';
	@override String get oc => 'Oceania';
	@override String get sa => 'Sud America';
	@override String get an => 'Antartide';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$it extends Translations$operation$spots$filters$en {
	_Translations$operation$spots$filters$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtra Spots';
	@override String get band => 'Banda';
	@override String get mode => 'Modo';
	@override String get age => 'Durata';
	@override String get sources => 'Fonti';
	@override String get continent => 'Continente';
	@override String get sorting => 'Ordinamento';
	@override String get sortByTime => 'Per Orario Spot';
	@override String get sortByFrequency => 'Per Frequenza';
	@override String get sortByWanted => 'Più Ricercati';
	@override String get groupByBand => 'Raggruppa per Banda';
	@override String get groupCallsWithNotes => 'Raggruppa i Nominativi con annotazioni';
	@override String get alertingOnly => 'Solo Spots con Avvisi';
	@override String get sourceNoReply => 'Nessuna risposta';
	@override String get sourceError => 'Errore';
	@override String get sourceLocal => 'Inseriti qui';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$it extends Translations$operation$spots$logConflict$en {
	_Translations$operation$spots$logConflict$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Il pannello di logging è occupato';
	@override String get editingBody => 'Stai modificando un contatto già a log. Mettere a log invece questo spot, o tornare indietro e finire la modifica?';
	@override String get composingBody => 'Hai iniziato a inserire un contatto. Mettere a log invece questo spot, o tornare indietro e finire quello che stavi scrivendo?';
	@override String get goBack => 'Torna indietro';
	@override String get clearAndLog => 'Cancella e metti a log lo spot';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$it extends Translations$settings$logging$leftieMode$en {
	_Translations$settings$logging$leftieMode$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modalità Mancina';
	@override String get descriptionOn => 'Usa la disposizione per mancini';
	@override String get descriptionOff => 'Usa la disposizione per destrorsi';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$it extends Translations$settings$logging$countryFlags$en {
	_Translations$settings$logging$countryFlags$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bandiere dei Paesi';
	@override String get dx => 'Mostra solo per i contatti DX';
	@override String get all => 'Mostra le bandiere per tutti i contatti';
	@override String get none => 'Non mostrare alcuna bandiera';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$it extends Translations$settings$logging$countryFlagsDescription$en {
	_Translations$settings$logging$countryFlagsDescription$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get dx => 'Mostra le bandiere solo per i contatti DX';
	@override String get all => 'Mostra le bandiere per tutti i contatti';
	@override String get none => 'Non mostra alcuna bandiera';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$it extends Translations$settings$logging$suggestDefaultOperator$en {
	_Translations$settings$logging$suggestDefaultOperator$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Suggerisci Operatore';
	@override String get descriptionOn => 'Propone il tuo nominativo come operatore quando un\'operazione usa un nominativo di stazione diverso';
	@override String get descriptionOff => 'Lascia vuoto l\'operatore se non lo compili tu';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$it extends Translations$settings$logging$showBearing$en {
	_Translations$settings$logging$showBearing$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostra Direzione';
	@override String get descriptionOn => 'Mostra la direzione stimata verso la stazione';
	@override String get descriptionOff => 'Non mostra informazioni sulla direzione';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$it extends Translations$settings$logging$showReverseBearing$en {
	_Translations$settings$logging$showReverseBearing$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostra anche la direzione inversa';
	@override String get descriptionOn => 'Mostra anche la direzione dalla stazione, come "45° / 225°"';
	@override String get descriptionOff => 'Mostra solo la direzione verso la stazione';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$it extends Translations$settings$logging$swapLoggingFields$en {
	_Translations$settings$logging$swapLoggingFields$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Scambia i campi di logging';
	@override String get oursFirst => 'Prima i nostri';
	@override String get theirsFirst => 'Prima i loro';
	@override String get byStyle => 'In base a Run / S&P';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$it extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	_Translations$settings$logging$swapLoggingFieldsDescription$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => 'Mostra sempre prima i nostri campi';
	@override String get theirsFirst => 'Mostra sempre prima i loro campi';
	@override String get byStyle => 'Mostra prima i loro campi durante il search and pounce';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$it extends Translations$settings$logging$trackOpStyle$en {
	_Translations$settings$logging$trackOpStyle$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tieni traccia degli stili operativi run / S&P';
	@override String get never => 'Mai';
	@override String get keyer => 'Quando usi un Keyer';
	@override String get always => 'Sempre';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$it extends Translations$settings$logging$trackOpStyleDescription$en {
	_Translations$settings$logging$trackOpStyleDescription$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get never => 'Non tiene traccia se sei in run o in search and pounce';
	@override String get keyer => 'Tiene traccia da quando invii un messaggio con il keyer, o scegli tu Run o S&P, in un\'operazione';
	@override String get always => 'Tiene traccia se sei in run o in search and pounce, e lo annota in ogni contatto';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$it extends Translations$settings$logging$alwaysShowStyle$en {
	_Translations$settings$logging$alwaysShowStyle$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostra sempre l\'indicatore Run/S&P';
	@override String get descriptionOn => 'Mostra l\'indicatore in run o in S&P';
	@override String get descriptionOff => 'Mostra l\'indicatore solo in run';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$it extends Translations$settings$logging$autoAdvanceFields$en {
	_Translations$settings$logging$autoAdvanceFields$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Avanzamento Automatico dei Campi';
	@override String get description => 'Avanza automaticamente quando il valore è completo, solo per alcuni campi (contrassegnati con *)';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$it extends Translations$settings$logging$defaultReport$en {
	_Translations$settings$logging$defaultReport$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rapporto predefinito — Fonia';
	@override String get description => 'Usato quando Inviato o Ricev resta vuoto in SSB, FM o AM';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$it extends Translations$settings$logging$defaultReportCW$en {
	_Translations$settings$logging$defaultReportCW$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rapporto predefinito — CW e digitali';
	@override String get description => 'Usato quando Inviato o Ricev resta vuoto in CW, RTTY e altri modi digitali';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$it extends Translations$settings$logging$defaultReportFT8$en {
	_Translations$settings$logging$defaultReportFT8$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rapporto predefinito — FT8 e modi per segnali deboli';
	@override String get description => 'Usato quando Inviato o Ricev resta vuoto in FT8, FT4, JS8, Q65 e nei modi JT';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$it extends Translations$settings$logging$numbersRow$en {
	_Translations$settings$logging$numbersRow$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Riga Numerata';
	@override String get description => 'Mostra una riga di tasti numerici sopra la tastiera durante il logging';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$it extends Translations$settings$logging$numbersRowExtra$en {
	_Translations$settings$logging$numbersRowExtra$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tasto barra e punto';
	@override String get description => 'Aggiunge un tasto contestuale: “/” per i nominativi, “.” per i numeri';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$it extends Translations$settings$logging$numbersRowVibrate$en {
	_Translations$settings$logging$numbersRowVibrate$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vibra alla pressione dei tasti';
	@override String get description => 'Feedback aptico quando tocchi un tasto numerico';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$it extends Translations$settings$catServer$protocolOpts$en {
	_Translations$settings$catServer$protocolOpts$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get off => 'Disabilitato';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$it extends Translations$settings$cluster$errors$en {
	_Translations$settings$cluster$errors$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'nessun nominativo operatore con cui accedere';
	@override String get connectFailed => 'il nodo non è raggiungibile';
	@override String get needsPassword => 'il nodo chiede una password, ma non ce n\'è nessuna salvata';
	@override String get loginFailed => 'il nodo non ha accettato l\'accesso';
	@override String get disconnected => 'il nodo ha chiuso la connessione';
	@override String get timeout => 'il nodo non ha risposto';
	@override String get off => 'Connetti al cluster è disattivato';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$it extends Translations$settings$radio$units$en {
	_Translations$settings$radio$units$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$it extends Translations$settings$radio$pttKey$en {
	_Translations$settings$radio$pttKey$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Controlla il PTT con la Tastiera';
	@override late final _Translations$settings$radio$pttKey$modes$it modes = _Translations$settings$radio$pttKey$modes$it._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$it descriptions = _Translations$settings$radio$pttKey$descriptions$it._(_root);
	@override String get key => 'Tasto PTT';
	@override String get pill => 'TX';
	@override String get transmitting => 'In trasmissione';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$it extends Translations$settings$radio$smartVfoSnap$en {
	_Translations$settings$radio$smartVfoSnap$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aggancio VFO Intelligente';
	@override String get descriptionOn => 'Quando smetti di girare la manopola, arrotonda la frequenza a un passo ragionevole. Solo nei modi in fonia.';
	@override String get descriptionOff => 'Resta esattamente dove hai sintonizzato.';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$it extends Translations$settings$radio$snapDebounce$en {
	_Translations$settings$radio$snapDebounce$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aggancio Intelligente: Ritardo di assestamento';
	@override String get description => 'Per quanto tempo la manopola deve restare ferma prima che la frequenza venga arrotondata. Più breve dà una risposta immediata; più lungo lascia spazio a uno spostamento lento.';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$it extends Translations$settings$radio$snapLongMove$en {
	_Translations$settings$radio$snapLongMove$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aggancio Intelligente: Spostamento lungo';
	@override String get description => 'Con uno spostamento almeno di questa ampiezza la frequenza si arrotonda al kHz intero, per quanto lentamente tu abbia finito.';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$it extends Translations$settings$radio$snapMinMove$en {
	_Translations$settings$radio$snapMinMove$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aggancio Intelligente: Spostamento minimo';
	@override String get description => 'Con uno spostamento inferiore a questo la frequenza non viene arrotondata, così la sintonia fine resta intatta.';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$it extends Translations$settings$radio$snapMinSpeed$en {
	_Translations$settings$radio$snapMinSpeed$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aggancio Intelligente: Spostamento più lento';
	@override String get description => 'Girando la manopola più lentamente di così la frequenza non viene arrotondata, a meno che lo spostamento non sia stato lungo.';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$it extends Translations$settings$radio$enterSends$en {
	_Translations$settings$radio$enterSends$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESM Off';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Invio trasmette i messaggi';
	@override String get off => 'Off';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Invio Trasmette i Messaggi: ${state}. Tocca per cambiare.';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$it extends Translations$settings$radio$keyerSpeed$en {
	_Translations$settings$radio$keyerSpeed$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Velocità del keyer';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$it extends Translations$settings$radio$cwMessages$en {
	_Translations$settings$radio$cwMessages$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Messaggi del Keyer CW';
	@override String get notSupported => 'La radio attuale non supporta la manipolazione CW';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'Messaggio ${n}';
	@override String get labelField => 'Etichetta';
	@override String labelKey({required Object n}) => 'Etichetta F${n}';
	@override String get details => 'Dettagli';
	@override String get empty => '(vuoto)';
	@override String get sets => 'Set di Messaggi';
	@override String get setDefault => 'Predefinito';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'Messaggi ESM';
	@override String get setSaved => 'I Miei Messaggi';
	@override String get setsTitle => 'Set di Messaggi CW';
	@override String get manageSets => 'Gestisci i Set CW…';
	@override String get fileLabel => 'Set di messaggi CW Ham2K';
	@override String get fileStem => 'Messaggi CW';
	@override String get repeat => 'Ripeti il Messaggio 1';
	@override String get repeatShort => 'Ripeti M1';
	@override String get cooldown => 'Pausa prima della ripetizione';
	@override String cooldownSeconds({required Object n}) => '${n} secondi';
	@override String get repeatWait => 'In ripetizione';
	@override String get keyboard => 'Scrivi per trasmettere';
	@override String get keyboardField => 'Scrivi per trasmettere';
	@override String get help => 'Aiuto';
	@override String get helpTitle => 'Scrivere i Messaggi CW';
	@override String get helpIntro => 'I messaggi possono usare modelli con i seguenti valori:';
	@override String get helpOpCall => 'Il tuo nominativo';
	@override String get helpQsoCall => 'Il loro nominativo — in uno stack //, il nominativo che verrà messo a log';
	@override String get helpQsoFullCall => 'Il loro nominativo, se è un nominativo valido; vuoto se è parziale';
	@override String get helpQsoPartial => 'Un nominativo parziale; vuoto se c\'è un nominativo completo valido';
	@override String get helpQsoNextCall => 'In uno stack //, il nominativo che verrà selezionato come prossimo da mettere a log, se c\'è un nominativo completo valido';
	@override String get helpQsoNextPartial => 'In uno stack //, il prossimo parziale dopo aver messo a log il contatto attuale';
	@override String get helpQsoName => 'Il loro nome, come digitato o altrimenti preso dalla ricerca';
	@override String get helpQsoState => 'Il loro stato, come digitato o altrimenti preso dalla ricerca';
	@override String get helpKeyerMsg => 'Il Messaggio 1 come verrebbe trasmesso, all\'interno di un altro messaggio. Valido per i messaggi da 1 a 8';
	@override String get helpQsoRst => 'Il rapporto che stai inviando';
	@override String get helpQsoSerial => 'Il tuo numero progressivo, in un contest che lo prevede';
	@override String get helpPad => 'Riempie con zeri fino a quel numero di cifre: 7 viene trasmesso come 007';
	@override String get helpCut => 'Numeri abbreviati, T per 0 e N per 9: 599 viene trasmesso come 5NN';
	@override String get helpCutDigits => 'Sceglie le cifre da abbreviare, tra virgolette — 0 è T, 1 è A, 5 è E, 9 è N';
	@override String get helpFullExample => 'Esempio completo:';
	@override String get helpExample => 'Trasmette W1AW 5NN TT7';
	@override String get helpEsmIntro => 'Con Invio Trasmette i Messaggi attivo, Invio trasmette i messaggi in base al loro tasto funzione, come fa N1MM. Il set Messaggi ESM inizia con questi:';
	@override String get helpEsmCq => 'In Run, Invio con il campo nominativo vuoto chiama CQ';
	@override String get helpEsmExchange => 'Il tuo scambio: dopo il loro nominativo in Run, dopo la loro risposta in S&P';
	@override String get helpEsmThanks => 'Ringraziamento, una volta messo a log il contatto: qso è il contatto appena messo a log, next quello successivo';
	@override String get helpEsmMyCall => 'In S&P, il tuo nominativo alla stazione a cui stai rispondendo';
	@override String get helpEsmHisCall => 'In Run, il loro nominativo prima del tuo scambio';
	@override String get helpEsmAgain => 'Chiede di ripetere quando non è stato copiato nulla del loro scambio';
	@override String get helpEsmStackThanks => 'F3 suggerito per gli stack //: ringrazia, poi chiama la prossima stazione nello stack e trasmette il tuo scambio, oppure chiede a un parziale di ripetere (TU KR?); se non resta nulla, solo TU';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$it extends Translations$settings$radio$keyerControl$en {
	_Translations$settings$radio$keyerControl$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get label => 'Keyer';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'Voce';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$it extends Translations$settings$radio$voiceMessages$en {
	_Translations$settings$radio$voiceMessages$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Messaggi del Keyer in Fonia';
	@override String get notSupported => 'La radio attuale non supporta i messaggi in fonia';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'Messaggio ${n}';
	@override String messageTitle({required Object n}) => 'Memoria vocale ${n}';
	@override String get labelField => 'Etichetta';
	@override String labelKey({required Object n}) => 'Etichetta della memoria vocale ${n}';
	@override String durationSeconds({required Object n}) => '${n} s';
	@override String get emptyOnRadio => 'Vuota';
	@override String get notMeasured => 'Durata sconosciuta';
	@override String get recordButton => 'Registra';
	@override String get stopButton => 'Stop';
	@override String get repeat => 'Ripeti il Messaggio 1';
	@override String recordHelpTitle({required Object model}) => 'Note su ${model}:';
	@override String namedOnDevice({required Object device}) => 'Queste memorie sono nella radio di ${device}. I loro nomi e le loro durate appartengono a quel dispositivo.';
	@override String get namedOnRadio => 'Salvato nella radio, dove lo vedono anche gli altri suoi client.';
	@override String get recordHelpYaesuDvs => 'Attendi l\'indicatore [REC] sulla radio, poi tieni premuto il pulsante PTT e registra il tuo messaggio. Concludi premendo il pulsante STOP qui nell\'app prima di rilasciare il PTT, per evitare clic indesiderati.';
	@override String get recordHelpFt891 => 'Attendi che l\'indicatore [REC] lampeggi almeno quattro volte, poi tieni premuto il pulsante PTT e registra il tuo messaggio. Concludi premendo il pulsante STOP qui nell\'app prima di rilasciare il PTT, per evitare clic indesiderati.';
	@override String get recordHelpK3 => 'Regola il guadagno MIC per avere 5 barre di ALC sui picchi della voce. Tocca REC (mai il PTT), poi M1–M4, parla e tocca REC per fermare. Tieni premuto REC per passare dall\'uno all\'altro dei due banchi della radio.';
	@override String get pill => 'Voce';
	@override String play({required Object n}) => 'Riproduci la memoria ${n}';
	@override String get stop => 'Stop';
	@override String record({required Object n}) => 'Registra la memoria ${n}';
	@override String get stopRecording => 'Ferma la registrazione';
	@override String get playing => 'Riproduzione…';
	@override String get recording => 'Registrazione…';
	@override String recordingMemory({required Object label}) => 'Registrazione di ${label}';
	@override String get doubtful => 'La radio l\'ha riprodotta? Ha segnalato subito di essere inattiva.';
	@override String get recordOnRadio => 'Le memorie vanno registrate direttamente sulla radio.';
	@override String get sets => 'Set di Messaggi';
	@override String get soundFilesSet => 'File audio su questo computer';
	@override String get openFileButton => 'Apri File';
	@override String deleteSetConfirm({required Object name}) => 'Eliminare ${name} e le sue registrazioni? Questa azione non può essere annullata.';
	@override String get setsTitle => 'Set di Messaggi Vocali';
	@override String get manageSets => 'Gestisci i Set Vocali…';
	@override String get fileLabel => 'Set di messaggi vocali Ham2K';
	@override String get fileStem => 'Messaggi Vocali';
	@override String get output => 'Invia l\'audio a';
	@override String outputFor({required Object radio}) => 'Invia l\'audio per la Radio ${radio} a';
	@override String get input => 'Registra da';
	@override String get outputRadio => 'Invia alla radio via rete';
	@override String get inputDefault => 'Predefinito di sistema';
	@override String get pickDevice => 'Scegli un dispositivo audio';
	@override String deviceMissing({required Object name}) => '${name} (non connesso)';
	@override String get lead => 'Ritardo dopo il PTT';
	@override String get tail => 'Ritardo prima del rilascio';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => 'Ascolta';
	@override String get notRecorded => 'Non registrato';
	@override String get unplayable => 'Impossibile riprodurre questo file';
	@override String get problemNoOutput => 'Prima di riprodurre un messaggio, scegli il dispositivo audio che porta l\'audio alla radio.';
	@override String get problemOutputMissing => 'Il dispositivo audio che porta l\'audio alla radio non è connesso.';
	@override String get problemInputMissing => 'Il dispositivo di registrazione non è connesso.';
	@override String get problemDeviceFailed => 'Impossibile aprire il dispositivo audio.';
	@override String get problemNotRecorded => 'Quel messaggio non ha ancora una registrazione.';
	@override String get problemRecordingSilent => 'Il dispositivo di registrazione non ha captato alcun suono, quindi il messaggio è rimasto com\'era. Controlla l\'ingresso e che l\'app sia autorizzata a usare il microfono.';
	@override String get problemRadioAudioUnavailable => 'Al momento la radio non accetta audio dall\'app. Serve una connessione di rete alla radio.';
	@override String get problemSourceRefused => 'La radio non ha commutato il suo audio di trasmissione sull\'app, quindi il messaggio si è interrotto. Imposta la radio in modo che trasmetta l\'audio dell\'app.';
	@override String get problemCannotKey => 'Su questa radio il PTT non può essere attivato via CAT, quindi il computer non può riprodurvi i messaggi.';
	@override String get problemUnplayable => 'Il file di quel messaggio non è un file audio che l\'app può riprodurre. Usa un file WAV, FLAC o MP3, oppure registralo di nuovo.';
	@override String get problemRecordingFailed => 'La registrazione si è interrotta prima del tempo, quindi il messaggio è rimasto com\'era. Controlla che il dispositivo di registrazione sia ancora connesso e che ci sia spazio sul disco.';
	@override String get problemFileFailed => 'Impossibile salvare la registrazione al posto del messaggio, quindi il messaggio è rimasto com\'era.';
	@override String problemWordsMissing({required Object words}) => 'Quel messaggio richiede parole che non hai registrato: ${words}.';
	@override String problemTemplateFailed({required Object error}) => 'Il modello di quel messaggio ha un problema: ${error}';
	@override String get problemNoOperation => 'I messaggi detti con le tue parole vengono riprodotti in un\'operazione o in Caccia, dove c\'è un contatto per cui dirli.';
	@override String get problemNothingSaid => 'Quel messaggio non dice nulla per questo contatto.';
	@override String get templateField => 'Di\' con le mie parole';
	@override String get templateHelp => 'Lascia vuoto per riprodurre la registrazione. Altrimenti il messaggio viene detto con le parole che hai registrato, completato per ogni contatto, usando questi valori:';
	@override String get help => 'Aiuto';
	@override String get helpTitle => 'Dire i Messaggi con le Tue Parole';
	@override String get helpFullExample => 'Un messaggio intero:';
	@override String get helpExample => 'Il loro nominativo, il loro rapporto e la tua registrazione di “QSL?”';
	@override String get playOnRadio => 'Riproduci sulla Radio';
	@override String get templateHelpCall => 'Il loro nominativo';
	@override String get templateHelpReport => 'Il rapporto che gli dai';
	@override String get templateHelpMessage => 'La registrazione del Messaggio 2, riprodotta così com\'è';
	@override String get voiced => 'Detto con le tue parole';
	@override String willSay({required Object words}) => 'Dice: ${words}';
	@override String willSayMissing({required Object words}) => 'Non ancora registrate: ${words}';
	@override String get previewNoOperation => 'Apri un\'operazione per vedere cosa dirà.';
	@override String get wordsDescription => 'Usa la tua voce per nominativi, numeri e altro.';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$it extends Translations$settings$radio$voiceWords$en {
	_Translations$settings$radio$voiceWords$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Registrazioni delle Parole';
	@override String get callField => 'Parole per l\'operatore';
	@override String get intro => 'Registra ogni parola o numero tre volte, di seguito e velocemente, come lo dici in un nominativo. Le frasi più lunghe si registrano una volta sola. Registra un\'altra lettura, fino a cinque, e i messaggi le alternano, così non suonano mai due volte allo stesso modo.';
	@override String get recordAnother => 'Registra un\'Altra';
	@override String reading({required Object n}) => 'Registrazione ${n}';
	@override String takeOpening({required Object n}) => 'Prima ripetizione ${n}';
	@override String takeMiddle({required Object n}) => 'Ripetizione centrale ${n}';
	@override String takeClosing({required Object n}) => 'Ultima ripetizione ${n}';
	@override String get deleteReading => 'Elimina la registrazione';
	@override String deleteReadingTitle({required Object word}) => 'Eliminare questa registrazione di “${word}”?';
	@override String get recordAll => 'Registra Tutto';
	@override String get deleteAll => 'Elimina Tutto';
	@override String deleteAllTitle({required Object call}) => 'Eliminare tutte le registrazioni di ${call}?';
	@override String get recordAllIntro => 'Leggi ognuna come faresti in aria, poi ferma. Ogni parola che hai detto viene riprodotta da sola: accettala e passa alla successiva, oppure registrala di nuovo.';
	@override String recordAllSet({required Object n, required Object missing, required Object total}) => 'Set ${n}: ${missing} di ${total} ancora da registrare';
	@override String get recordAllDone => 'Ogni parola ha già cinque registrazioni per ogni ripetizione.';
	@override String get reRecord => 'Registra di nuovo (Backspace)';
	@override String get acceptNext => 'Avanti (Spazio)';
	@override String get recordSpace => 'Registra (Spazio)';
	@override String get stopSpace => 'Stop (Spazio)';
	@override String get skip => 'Salta';
	@override String get splitWordCount => 'Impossibile trovare tutte le parole nella lettura. Leggila di nuovo, un po\' più chiaramente.';
	@override String recordingOne({required Object word}) => 'Di\' “${word} ${word} ${word}”, poi premi Stop.';
	@override String recordingOnce({required Object words}) => 'Di\' “${words}”, poi premi Stop.';
	@override String get notRecorded => 'Non registrata';
	@override String get addPhrase => 'Aggiungi Frase';
	@override String get phraseField => 'Frase, come la scrivi in un messaggio';
	@override String get deletePhrase => 'Elimina frase';
	@override String get tryField => 'Prova a dire';
	@override String get pauseLetters => 'Pausa tra le lettere';
	@override String get pauseWords => 'Pausa tra le parole';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => 'Velocità';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => 'Impostazioni Avanzate';
	@override String get splitSilent => 'La registrazione è muta.';
	@override String get splitNotThreeTakes => 'Impossibile trovare tre ripetizioni. Di\' la parola tre volte, di seguito, e riprova.';
	@override String get splitLineCount => 'Impossibile trovare tutte le parole nella lettura. Leggi ognuna tre volte, con una pausa di respiro tra una parola e l\'altra.';
	@override String get splitLinesTooClose => 'Impossibile distinguere le parole. Lascia una pausa più lunga tra una parola e l\'altra.';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$it extends Translations$settings$radio$avoidZeroBeat$en {
	_Translations$settings$radio$avoidZeroBeat$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Evita lo Zero-Beat sugli Spots';
	@override String get descriptionOn => 'Con una radio connessa, sintonizza a qualche Hz di distanza da uno spot CW, così non tutti quelli che rispondono chiamano sulla stessa nota.';
	@override String get descriptionOff => 'Sintonizza esattamente sulla frequenza dello spot.';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$it extends Translations$settings$radio$zeroBeatRange$en {
	_Translations$settings$radio$zeroBeatRange$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zero-Beat: Intervallo di scostamento';
	@override String get description => 'Di quanto scostarsi dalla frequenza dello spot, da una parte o dall\'altra. Lo scostamento non è mai vicino a zero — sarebbe di nuovo uno zero beat.';
}

// Path: settings.map.style
class _Translations$settings$map$style$it extends Translations$settings$map$style$en {
	_Translations$settings$map$style$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stile della Mappa';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$it extends Translations$settings$map$showCallsigns$en {
	_Translations$settings$map$showCallsigns$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostra i Nominativi';
	@override String get description => 'Ogni contatto è un\'etichetta con il suo nominativo, nel colore della sua banda';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$it extends Translations$settings$map$showGrayline$en {
	_Translations$settings$map$showGrayline$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostra la Grayline';
	@override String get description => 'Ombreggia il lato notturno della Terra, con il crepuscolo in sfumatura';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$it extends Translations$settings$map$movement$en {
	_Translations$settings$map$movement$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Movimenti della Mappa';
	@override String get zoomLine => 'Zoom sulla linea del QSO attuale';
	@override String get zoomLocation => 'Zoom sulla posizione del QSO attuale';
	@override String get centerLine => 'Centra sulla linea del QSO attuale';
	@override String get centerLocation => 'Centra sulla posizione del QSO attuale';
	@override String get none => 'Non cambiare la vista della mappa';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$it extends Translations$settings$map$framing$en {
	_Translations$settings$map$framing$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Inquadratura della Mappa';
	@override String get allQsos => 'Inquadra tutti i QSO';
	@override String get country => 'Inquadra il nostro paese';
	@override String get continent => 'Inquadra il nostro continente';
	@override String get world => 'Inquadra il mondo intero';
	@override String get none => 'Non cambiare la vista della mappa';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$it extends Translations$settings$map$styleOpts$en {
	_Translations$settings$map$styleOpts$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get automatic => 'Automatico';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$it extends Translations$settings$privacy$shareAppData$en {
	_Translations$settings$privacy$shareAppData$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Condividi i dati di utilizzo dell\'app';
	@override String get descriptionOn => 'Condivide i dati di utilizzo, configurazione, arresti anomali e prestazioni per aiutarci a migliorare l\'app';
	@override String get descriptionOff => 'Mantiene privati i dati sull\'utilizzo dell\'app.\nIl team Ham2K non sarà in grado di rilevare arresti anomali o altri problemi.';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$it extends Translations$settings$privacy$shareOpData$en {
	_Translations$settings$privacy$shareOpData$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Condividi i dati dell\'operazione';
	@override String get descriptionOn => 'Condivide alcuni dati dell\'operazione pubblicamente e con altri utenti';
	@override String get descriptionOff => 'Mantiene privati i dati dell\'operazione';
}

// Path: settings.station.models
class _Translations$settings$station$models$it extends Translations$settings$station$models$en {
	_Translations$settings$station$models$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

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
	@override String get yaesuGeneric => 'Yaesu - Generica';
	@override String get icomGeneric => 'Icom - Generica';
	@override String get kenwoodGeneric => 'Kenwood - Generica';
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
	@override String get elecraftGeneric => 'Elecraft - Generica';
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
	@override String get rigctld => 'Radio controllata via rigctld';
	@override String get rigctldNodeName => 'La Mia Radio (via rigctld)';
	@override String get flrig => 'Radio controllata via flrig';
	@override String get flrigNodeName => 'La Mia Radio (via flrig)';
	@override String get hrd => 'Radio controllata via Ham Radio Deluxe®';
	@override String get hrdNodeName => 'La Mia Radio (via HRD)';
	@override String get n3fjp => 'Radio controllata via N3FJP';
	@override String get n3fjpNodeName => 'La Mia Radio (via N3FJP)';
	@override String get commander => 'Radio controllata via DXLab Commander';
	@override String get commanderNodeName => 'La Mia Radio (via Commander)';
	@override String get antenna => 'Antenna';
	@override String get key => 'Tasto CW';
	@override String get midiController => 'Controller MIDI';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'Ricevitore GPS';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'Radio Simulata';
	@override String get placeholderRadioNodeName => 'Radio Simulata';
	@override String get simulatedRotator => 'Rotore Simulato';
	@override String get simulatedSwitch => 'Commutatore d\'Antenna Simulato';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Commutatore Coassiale Sierra Radio CX-1';
	@override String get gs232a => 'Interfaccia Rotore Yaesu GS-232A';
	@override String get pstRotator => 'PstRotator (Controllo UDP)';
	@override String get buddihex => 'Rotore da Palo BuddiHex (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Server Green Heron Everyware';
	@override String get everywareRotor => 'Rotore Green Heron Everyware';
	@override String get everywareSwitch => 'Commutatore Green Heron Everyware';
	@override String get everywareDirectional => 'Commutatore direzionale Green Heron Everyware';
	@override String get otrsp => 'Commutatore SO2R (OTRSP)';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer (qualsiasi ricevitore)';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$it extends Translations$settings$station$transports$en {
	_Translations$settings$station$transports$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get network => 'Rete/WiFi';
	@override String get networkListen => 'Rete/WiFi (Entrante)';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'Rete/WiFi Sicura';
	@override String get usbSerial => 'Seriale USB';
	@override String get wifi => 'Rete/WiFi';
	@override String get bluetoothSerial => 'Seriale Bluetooth';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'Seriale su TCP';
	@override String get placeholder => 'Segnaposto';
	@override String get usb => 'USB';
	@override String get everywareServer => 'Tramite il suo server Everyware';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$it extends Translations$settings$station$systemLocation$en {
	_Translations$settings$station$systemLocation$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Servizi di Posizione di Windows';
	@override String get macos => 'Servizi di Localizzazione di macOS';
	@override String get linux => 'Servizi di Posizione di Linux';
	@override String get browser => 'Posizione del Browser';
	@override String get device => 'Posizione del Dispositivo';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$it extends Translations$settings$station$antennaTypes$en {
	_Translations$settings$station$antennaTypes$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'Dipolo';
	@override String get vertical => 'Verticale';
	@override String get yagiBeam => 'Yagi / Direttiva';
	@override String get loop => 'Loop';
	@override String get longWire => 'Filare / EFHW';
	@override String get otherType => 'Altro';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$it extends Translations$settings$station$keyTypes$en {
	_Translations$settings$station$keyTypes$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get straight => 'Tasto Verticale';
	@override String get sideswiper => 'Sideswiper';
	@override String get bug => 'Bug (semiautomatico meccanico)';
	@override String get fullyAutomatic => 'Keyer completamente automatico';
	@override String get singlePaddle => 'Paddle Singolo';
	@override String get dualPaddle => 'Paddle Doppio';
	@override String get computerDriven => 'Comandato da Computer';
	@override String get otherType => 'Altro';
}

// Path: settings.station.midi
class _Translations$settings$station$midi$it extends Translations$settings$station$midi$en {
	_Translations$settings$station$midi$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get name => 'Nome';
	@override String get device => 'Dispositivo';
	@override String get deviceNone => 'Scegli un dispositivo';
	@override String deviceMissing({required Object name}) => '${name} (non connesso)';
	@override String get statusConnected => 'Connesso';
	@override String get statusWaiting => 'Non connesso — collegalo o accendilo';
	@override String get statusNoDevice => 'Scegli a quale dispositivo corrisponde questo controller';
	@override String get statusUnavailable => 'Il MIDI non è disponibile su questo dispositivo';
	@override String statusFailed({required Object message}) => 'Impossibile aprirlo: ${message}';
	@override String get lastMessage => 'Ultimo messaggio';
	@override String get lastNone => 'Muovi un controllo per vedere cosa invia';
	@override String get notMapped => 'non assegnato';
	@override String shortcut({required Object command}) => 'scorciatoia ${command}';
	@override String get sectionRadioA => 'Radio A';
	@override String get sectionRadioB => 'Radio B';
	@override String get radioBNeedsSo2r => 'I controlli della Radio B agiscono solo quando SO2R è attivato.';
	@override String get sectionKeying => 'Messaggi';
	@override String get learn => 'Apprendi';
	@override String get learning => 'Muovi un controllo…';
	@override String get clear => 'Cancella';
	@override String get unmapped => '—';
	@override String get needsButton => 'Serve un pulsante o un pad — provane un altro';
	@override String get needsEncoder => 'Serve una manopola che invii CC — provane un\'altra';
	@override String get needsFader => 'Serve una manopola o un cursore — provane un altro';
	@override String get coding => 'Codifica';
	@override late final _Translations$settings$station$midi$codings$it codings = _Translations$settings$station$midi$codings$it._(_root);
	@override String get step => 'Passo';
	@override String get stepCw => 'Passo CW';
	@override String get pttHold => 'Tieni premuto';
	@override String get pttToggle => 'Alterna';
	@override String get pttMode => 'Modalità PTT';
	@override String settingsFor({required Object target}) => 'Impostazioni ${target}';
	@override late final _Translations$settings$station$midi$control$it control = _Translations$settings$station$midi$control$it._(_root);
	@override late final _Translations$settings$station$midi$targets$it targets = _Translations$settings$station$midi$targets$it._(_root);
	@override late final _Translations$settings$station$midi$ignored$it ignored = _Translations$settings$station$midi$ignored$it._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$it extends Translations$settings$station$amplifierWarnings$en {
	_Translations$settings$station$amplifierWarnings$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'Allarme amplificatore';
	@override String get noAntenna => 'Nessuna antenna selezionata';
	@override String get antennaSwr => 'ROS d\'antenna alto';
	@override String get noBand => 'Nessuna banda valida';
	@override String get powerLimit => 'Limite di potenza superato';
	@override String get overheating => 'Surriscaldamento';
	@override String get tunerUnavailable => 'Accordatore non disponibile';
	@override String get tuningWithoutPower => 'Accordo senza potenza';
	@override String get tunerBypassed => 'Accordatore in bypass';
	@override String get heldByRemote => 'Tenuto acceso da remoto';
	@override String get combinerOverheating => 'Surriscaldamento del combinatore';
	@override String get combinerFault => 'Guasto del combinatore';
	@override String get generic => 'Avviso';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$it extends Translations$settings$station$amplifierAlarms$en {
	_Translations$settings$station$amplifierAlarms$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get swr => 'ROS oltre il limite';
	@override String get protection => 'Protezione intervenuta';
	@override String get overdrive => 'Ingresso sovrapilotato';
	@override String get overheating => 'Surriscaldamento';
	@override String get combinerFault => 'Guasto del combinatore';
	@override String get generic => 'In protezione';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$it extends Translations$operation$layout$panels$weatherConditions$en {
	_Translations$operation$layout$panels$weatherConditions$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Sconosciuto';
	@override String get sunny => 'Soleggiato';
	@override String get clear => 'Sereno';
	@override String get mainlySunny => 'Prevalentemente Soleggiato';
	@override String get mainlyClear => 'Prevalentemente Sereno';
	@override String get partlyCloudy => 'Parzialmente Nuvoloso';
	@override String get cloudy => 'Nuvoloso';
	@override String get foggy => 'Nebbia';
	@override String get rimeFog => 'Nebbia con Galaverna';
	@override String get lightDrizzle => 'Pioviggine Leggera';
	@override String get drizzle => 'Pioviggine';
	@override String get heavyDrizzle => 'Pioviggine Intensa';
	@override String get lightFreezingDrizzle => 'Pioviggine Gelata Leggera';
	@override String get freezingDrizzle => 'Pioviggine Gelata';
	@override String get lightRain => 'Pioggia Leggera';
	@override String get rain => 'Pioggia';
	@override String get heavyRain => 'Pioggia Intensa';
	@override String get lightFreezingRain => 'Pioggia Gelata Leggera';
	@override String get freezingRain => 'Pioggia Gelata';
	@override String get lightSnow => 'Neve Leggera';
	@override String get snow => 'Neve';
	@override String get heavySnow => 'Neve Intensa';
	@override String get snowGrains => 'Neve Granulosa';
	@override String get lightShowers => 'Rovesci Leggeri';
	@override String get showers => 'Rovesci';
	@override String get heavyShowers => 'Rovesci Intensi';
	@override String get lightSnowShowers => 'Rovesci di Neve Leggeri';
	@override String get snowShowers => 'Rovesci di Neve';
	@override String get thunderstorm => 'Temporale';
	@override String get lightThunderstormsWithHail => 'Temporali Leggeri con Grandine';
	@override String get thunderstormWithHail => 'Temporale con Grandine';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$it extends Translations$settings$radio$pttKey$modes$en {
	_Translations$settings$radio$pttKey$modes$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get off => 'No';
	@override String get toggle => 'Alterna';
	@override String get hold => 'Tieni premuto';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$it extends Translations$settings$radio$pttKey$descriptions$en {
	_Translations$settings$radio$pttKey$descriptions$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get off => 'La tastiera non attiva il PTT della radio.';
	@override String get toggle => 'Nei modi in fonia, il tasto PTT manda la radio in trasmissione e, premuto di nuovo, la riporta in ricezione. Torna in ricezione da sola dopo un minuto.';
	@override String get hold => 'Nei modi in fonia, la radio trasmette finché tieni premuto il tasto PTT, per un minuto al massimo.';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$it extends Translations$settings$station$midi$codings$en {
	_Translations$settings$station$midi$codings$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get relative => 'Relativa (auto)';
	@override String get twos => 'Relativa (complemento a due)';
	@override String get offset64 => 'Relativa (offset 64)';
	@override String get sign => 'Relativa (bit di segno)';
	@override String get absolute => 'Manopola assoluta';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$it extends Translations$settings$station$midi$control$en {
	_Translations$settings$station$midi$control$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · ch ${channel}';
	@override String note({required Object number, required Object channel}) => 'Nota ${number} · ch ${channel}';
	@override String pb({required Object channel}) => 'Pitch bend · ch ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$it extends Translations$settings$station$midi$targets$en {
	_Translations$settings$station$midi$targets$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO Grossolano';
	@override String get vfoFine => 'VFO Fine';
	@override String get ptt => 'PTT';
	@override String get power => 'Potenza';
	@override String get wpm => 'Velocità Keyer';
	@override String get bandUp => 'Banda Su';
	@override String get bandDown => 'Banda Giù';
	@override String get modeNext => 'Modo Successivo';
	@override String get passbandLow => 'Limite Inferiore Banda Passante';
	@override String get passbandHigh => 'Limite Superiore Banda Passante';
	@override String get afGain => 'Guadagno AF';
	@override String get rfGain => 'Guadagno RF';
	@override String get mute => 'Muto';
	@override String message({required Object n}) => 'Messaggio ${n}';
	@override String get stop => 'Interrompi Trasmissione';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$it extends Translations$settings$station$midi$ignored$en {
	_Translations$settings$station$midi$ignored$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get noRadio => 'nessuna radio';
	@override String get so2rOff => 'SO2R è disattivato';
	@override String get dataMode => 'non sintonizzata in un modo Digitale';
	@override String get noPtt => 'questa radio non ha un PTT che l\'app possa attivare';
	@override String get notPhone => 'il PTT si attiva solo nei modi Fonia';
	@override String get keyedElsewhere => 'già in trasmissione da un\'altra fonte — lasciata com\'è';
	@override String get unsupported => 'la radio non lo riporta';
	@override String get noMovement => 'nessun movimento';
	@override String get muteNeedsAf => 'questa radio silenzia l\'audio con il guadagno AF — muovi prima una volta il controllo Guadagno AF';
}

/// The flat map containing all translations for locale <it>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsIt {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => 'Salva',
			'common.ok' => 'OK',
			'common.cancel' => 'Annulla',
			'common.delete' => 'Elimina',
			'common.create' => 'Crea',
			'common.error' => 'Errore',
			'common.close' => 'Chiudi',
			'common.done' => 'Fatto',
			'common.revert' => 'Ripristina',
			'common.callsign' => 'Nominativo',
			'common.clear' => 'Cancella',
			'common.dismiss' => 'Ignora',
			'common.copyDetails' => 'Copia dettagli',
			'common.expand' => 'Espandi',
			'common.collapse' => 'Comprimi',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} & ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}, ${rest}',
			'onboarding.welcomeHeading' => 'Benvenuto in Ham2K Power Logger!',
			'onboarding.welcomeBody' => 'Abbiamo alcune domande per adattarci meglio alle tue esigenze.',
			'onboarding.skip' => 'Salta',
			'onboarding.kContinue' => 'Continua',
			'onboarding.back' => 'Indietro',
			'onboarding.next' => 'Avanti',
			'onboarding.done' => 'Fatto',
			'onboarding.callsignTitle' => 'Qual è il tuo nominativo?',
			'onboarding.callsignBody' => 'Per trovare utile questa app ti serve una licenza di radioamatore',
			'onboarding.callsignLabel' => 'Nominativo Operatore',
			'onboarding.alreadyHaveAccount' => 'Hai già un account?',
			'onboarding.foundSiblingTitle' => 'Collegare un account esistente?',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'Abbiamo trovato ${app} su questo dispositivo. Collega questa app allo stesso account e il tuo nominativo e i tuoi log verranno trasferiti.',
			'onboarding.foundPoloBody' => 'Abbiamo trovato una versione precedente di Ham2K Portable Logger su questo dispositivo. Collega questa app allo stesso account e il tuo nominativo e i tuoi log verranno trasferiti.',
			'onboarding.foundSiblingsBody' => 'Abbiamo trovato altre app Ham2K su questo dispositivo. Collega questa app a uno dei loro account e il tuo nominativo e i tuoi log verranno trasferiti.',
			'onboarding.linkWithApp' => ({required Object app}) => 'Collega con ${app}',
			'onboarding.linkWithPolo' => 'Collega con l\'account della versione precedente',
			'onboarding.setUpFresh' => 'Configura da zero',
			'onboarding.activitiesTitle' => 'Attività Preferite',
			'onboarding.activitiesBody' => 'Ti interessa qualcuno di questi popolari programmi di attivazione?',
			'onboarding.activitiesFooter' => '(Trovi altre opzioni nelle Impostazioni)',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'Sincronizzazione Cloud',
			'onboarding.syncBody' => 'Ham2K Log Filer conserva un backup dei tuoi log nel cloud e li sincronizza tra tutti i dispositivi su cui usi le app Ham2K.',
			'onboarding.syncPricing' => 'È gratuito! Ma con un abbonamento a pagamento sarà più veloce.',
			'onboarding.syncLabel' => 'Abilita la Sincronizzazione Cloud',
			'onboarding.syncOffWarning' => 'ATTENZIONE: così aumentano le probabilità di perdere i dati delle operazioni, ad esempio se il tuo dispositivo si guasta o viene smarrito.',
			'onboarding.notNow' => 'Non ora',
			'onboarding.consentTitle' => 'Dati & Privacy',
			'onboarding.consentUsageBody' => 'Per aiutarci a migliorare l\'app, vorremmo raccogliere dati su prestazioni, arresti anomali e utilizzo dell\'app.',
			'onboarding.consentUsageLabel' => 'Condividi i dati di utilizzo dell\'app',
			'onboarding.consentOperationBody' => 'Alcune funzionalità potrebbero comportare la condivisione dei dati delle tue operazioni con altri utenti. Puoi disattivarla in qualsiasi momento.',
			'onboarding.consentOperationLabel' => 'Condividi i Dati dell\'Operazione',
			'onboarding.finishingSetupTitle' => 'Completamento della configurazione…',
			'onboarding.finishingSetup' => 'Scaricamento dei dati di riferimento…',
			'startScreen.credits' => 'da KI2D e amici',
			'testerOverlay.tape' => 'ATTENZIONE: LAVORI IN CORSO',
			'testerOverlay.warningTitle' => 'Questa app è un cantiere aperto',
			'testerOverlay.warningBody' => 'La maggior parte delle funzionalità ha superfici irregolari e c\'è pericolo di inciampo dappertutto. Per favore controlla regolarmente gli aggiornamenti.',
			'testerOverlay.whatsNew' => ({required Object build}) => 'Novità della build ${build}',
			'testerOverlay.thanks' => 'Grazie per aver messo a rischio il tuo log per aiutarci a migliorare questa app!',
			'extensionsPanel.categoryActivity' => 'Attività',
			'extensionsPanel.categoryAward' => 'Diplomi',
			'extensionsPanel.categoryContest' => 'Contest',
			'extensionsPanel.categoryLookup' => 'Ricerca Nominativi',
			'extensionsPanel.categorySpots' => 'Fonti Spot',
			'extensionsPanel.categoryDashboard' => 'Pannelli Dashboard',
			'extensionsPanel.categoryIntegration' => 'Integrazioni',
			'extensionsPanel.categoryOther' => 'Altre Estensioni',
			'extensionsPanel.searchHint' => 'Cerca estensioni',
			'extensionsPanel.applying' => 'Attivazione delle modifiche alle estensioni, potrebbe richiedere un momento…',
			'extensionsPanel.noMatches' => 'Nessuna estensione corrisponde alla tua ricerca',
			'extensionsPanel.installFromFile' => 'Installa da file…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'Versione ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => 'Screenshot ${n} di ${count}',
			'extensionsPanel.aboutSection' => 'Informazioni su questa estensione',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => 'Screenshot precedente',
			'extensionsPanel.nextScreenshot' => 'Screenshot successivo',
			'extensionsPanel.screenshotUnavailable' => 'Screenshot non disponibile',
			'extensionsPanel.canReach' => 'Questa estensione può contattare',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}, tramite una connessione persistente',
			'extensionsPanel.canHoldLocalConnection' => 'Dispositivi sulla tua rete locale, tramite una connessione persistente',
			'extensionsPanel.canHearProgram' => ({required Object program}) => '${program} sulla tua rete locale, per ascoltare ciò che invia',
			'extensionsPanel.canSendProgram' => ({required Object program}) => '${program} sulla tua rete locale, per inviargli messaggi',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => '${program} sulla tua rete locale, per ascoltare ciò che invia e inviargli messaggi',
			'extensionsPanel.canUseLocation' => 'La tua posizione',
			'extensionsPanel.canReadRadio' => 'La tua radio, i commutatori d\'antenna e i rotori, per leggerne le impostazioni',
			'extensionsPanel.canControlRadio' => 'La tua radio, i commutatori d\'antenna e i rotori, per controllarli e per trasmettere — sintonia, potenza, CW, memorie vocali, PTT, antenne e puntamenti',
			'extensionsPanel.canCommandRadioRaw' => 'La tua radio, per inviarle qualsiasi comando nel suo protocollo — compresi quelli che trasmettono o ne cambiano le impostazioni',
			'extensionsPanel.canReadCluster' => 'Il DX cluster, connesso come te, per leggere ciò che invia',
			'extensionsPanel.canSpotCluster' => 'Il DX cluster, connesso come te, per pubblicare spots a tuo nome',
			'extensionsPanel.canCommandCluster' => 'Il DX cluster, connesso come te, per inviargli qualsiasi comando a tuo nome',
			'extensionsPanel.canSetUserAgent' => 'Identificarsi presso i server con il proprio nome',
			'extensionsPanel.canChangeSettings' => 'Le tue impostazioni, per cambiarne una qualsiasi, tramite i suoi comandi o di propria iniziativa; tramite i suoi comandi, anche la modalità sviluppatore e gli esperimenti',
			'extensionsPanel.canControlLayouts' => 'I tuoi layout, per passare dall\'uno all\'altro, portare un pannello in primo piano e aggiungere layout propri',
			'extensionsPanel.canControlTheme' => 'I colori dell\'app, per cambiarli al posto dei tuoi in una vista, un layout o un pannello, finché resta in esecuzione',
			'extensionsPanel.canDownloadAnyUrl' => 'File di dati da qualsiasi indirizzo web, ad esempio uno che le fornisci tu',
			'extensionsPanel.canChangeDraft' => 'Il contatto che stai mettendo a log, per cambiarne qualsiasi campo, nominativo compreso, mentre scrivi',
			'extensionsPanel.canCapture' => 'I tuoi QSO catturati, per aggiungere i contatti che altri programmi mettono a log, che entrano nell\'operazione che li riceve, e per modificarli o eliminarli come fanno quei programmi',
			'extensionsPanel.noCapabilities' => 'Non richiede nulla al di fuori dell\'app.',
			'extensionsPanel.sandboxNote' => 'Le estensioni vengono eseguite in una sandbox: nessun accesso ai tuoi file e nessuna rete oltre a quanto elencato qui.',
			'extensionsPanel.installAction' => 'Installa',
			'extensionsPanel.updateAction' => 'Aggiorna',
			'extensionsPanel.installFailed' => 'Impossibile installare questa estensione',
			'extensionsPanel.uninstallAction' => 'Rimuovi',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => 'Rimuovere ${name}?',
			'extensionsPanel.uninstallBody' => 'Questa estensione e le sue impostazioni verranno rimosse. I tuoi log resteranno intatti.',
			'extensionsPanel.installedMessage' => ({required Object name}) => '${name} installata',
			'extensionsPanel.installDownloading' => 'Scaricamento…',
			'extensionsPanel.installWaiting' => 'In attesa dell\'installazione…',
			'extensionsPanel.installInstalling' => 'Installazione…',
			'extensionsPanel.installAwaitingApproval' => 'In attesa della tua approvazione…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => 'L\'installazione di ${name} è già in corso.',
			'extensionsPanel.updatedTo' => ({required Object version}) => 'Aggiornata alla versione ${version}',
			'extensionsPanel.installIncomplete' => ({required Object name}) => 'L\'installazione di ${name} non è stata completata. Potrebbe essere necessario installarla di nuovo.',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => 'Impossibile rimuovere ${name}',
			'extensionsPanel.installedFrom' => ({required Object source}) => 'Scaricata da ${source}',
			'extensionsPanel.secretsTitle' => ({required Object name}) => 'Credenziali salvate per ${name}',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => 'Stai installando ${name} tramite ${source}, ma la versione che hai è arrivata tramite ${installedSource}. Vuoi darle accesso alle credenziali e alle password che hai salvato per quella versione?',
			'extensionsPanel.secretsAllow' => 'Consenti',
			'extensionsPanel.secretsRemove' => 'Rimuovile',
			'extensionsPanel.sourceHam2k' => 'il catalogo Ham2K',
			'extensionsPanel.sourceFile' => 'un file',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => 'Impossibile rimuovere tutte le credenziali salvate per ${name}, quindi non è stata installata. La versione che hai resta invariata.',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => 'Impossibile copiare tutte le credenziali salvate su ${name}, quindi non è stata installata. L\'estensione che sostituisce resta invariata.',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'Impossibile stabilire la provenienza di ${name} già installata, quindi non è stata aggiornata.',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => '${source} ha risposto ${status} per questa estensione.',
			'extensionsPanel.downloadTooLarge' => 'Questo download è decisamente troppo grande per essere un\'estensione.',
			'extensionsPanel.downloadNotSecure' => 'Questo download è stato reindirizzato a un indirizzo non sicuro.',
			'extensionsPanel.catalogLoading' => 'Caricamento del catalogo…',
			'extensionsPanel.catalogUnreachable' => 'Catalogo non raggiungibile',
			'extensionsPanel.builtIn' => 'Integrata',
			'extensionsPanel.updateAvailableBadge' => 'Aggiornamento disponibile',
			'extensionsPanel.updatesAvailableTitle' => 'Aggiornamenti delle estensioni',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => 'È disponibile un aggiornamento per ${name}.',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} e altre ${count} devono essere aggiornate.',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} devono essere aggiornate.',
			'extensionsPanel.pendingUpdatesSection' => 'Aggiornamenti in Sospeso',
			'extensionsPanel.updateAllAction' => 'Aggiorna tutte',
			'extensionsPanel.updatesUnderWay' => 'Questi aggiornamenti sono già in corso.',
			'extensionsPanel.updatesNothingLeft' => 'Le tue estensioni sono aggiornate.',
			'extensionsPanel.updatesNoticeAction' => 'Maggiori informazioni',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Aggiornare ${count} estensione?', other: 'Aggiornare ${count} estensioni?', ), 
			'extensionsPanel.upgradeDoneTitle' => 'Le tue estensioni sono pronte',
			'extensionsPanel.upgradeDoneBody' => 'Ora provengono dal catalogo estensioni di Ham2K, quindi possono essere aggiornate senza attendere una nuova versione dell\'app.',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'Non aggiornate: ${names}.',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => 'Non si sono avviate: ${names}.',
			'extensionsPanel.upgradeDoneRefusedHint' => 'Sono ancora installate e segnalate in Impostazioni › Estensioni — aggiornandole da lì torneranno a funzionare.',
			'extensionsPanel.upgradeDoneUnservedHint' => 'Il catalogo non ha un sostituto diretto per queste, quindi cerca lì delle estensioni che coprano ciò che usavi.',
			'extensionsPanel.retiredQp' => 'QSO Party',
			'extensionsPanel.retiredStateparks' => 'Eventi nei Parchi Statali',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => '${count} delle tue estensioni non sono ancora arrivate. Verranno scaricate la prossima volta che il catalogo estensioni sarà raggiungibile.',
			'extensionsPanel.runtimeDeadBody' => 'Le tue estensioni non si sono avviate. Riavviare l\'app dovrebbe farle ripartire.',
			'extensionsPanel.refusedTitle' => 'Alcune estensioni non si sono avviate',
			'extensionsPanel.upgradeBusyTitle' => 'Configurazione ancora in corso',
			'extensionsPanel.upgradeRuntimeDeadTitle' => 'Le tue estensioni non sono in esecuzione',
			'extensionsPanel.restoreTitle' => 'Mancano alcune delle tue estensioni',
			'extensionsPanel.restoreBody' => 'Queste estensioni che hai installato non sono su questo dispositivo. Possiamo scaricarle di nuovo dal catalogo estensioni di Ham2K:',
			'extensionsPanel.restoreFromFile' => 'Installate da un file. Installale di nuovo dai loro file, oppure dimenticale:',
			'extensionsPanel.restoreOtherCatalog' => 'Installate da un altro catalogo estensioni, quindi non sono disponibili qui:',
			'extensionsPanel.restoreForget' => 'Dimentica',
			'extensionsPanel.restoreInstall' => 'Installa',
			'extensionsPanel.restoreLater' => 'Più tardi',
			'extensionsPanel.restoreInstalling' => 'Installazione delle tue estensioni…',
			'extensionsPanel.restoreDoneTitle' => 'Le tue estensioni sono tornate',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => 'Installate di nuovo: ${names}.',
			'extensionsPanel.restorePartialTitle' => 'Impossibile installare alcune estensioni',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'Impossibile installare: ${names}. Te le riproporremo la prossima volta che apri l\'app.',
			'extensionsPanel.restoreBusyBody' => 'L\'app sta ancora configurando le tue estensioni. Te le riproporremo la prossima volta che apri l\'app.',
			'extensionsPanel.restoreRuntimeDeadBody' => 'Le abbiamo installate di nuovo, ma le tue estensioni non si sono avviate. Riavviare l\'app dovrebbe farle ripartire.',
			'extensionsPanel.revokedTitle' => ({required Object name}) => '${name} è stata ritirata',
			'extensionsPanel.revokedBody' => 'Il catalogo ha ritirato questa versione, quindi è stata disabilitata.',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => '${name} è stata disabilitata',
			'extensionsPanel.forceDisabledBody' => 'Ham2K ha disabilitato questa estensione per il momento.',
			'extensionsPanel.replacedTitle' => ({required Object name}) => '${name} è stata sostituita',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => '${replacement} prende il suo posto. Puoi fare il passaggio in Estensioni.',
			'extensionsPanel.replacedBy' => ({required Object name}) => 'Sostituita da ${name}',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'Sostituita da ${name}, che hai già',
			'extensionsPanel.replaceAction' => 'Sostituisci',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => 'Le sue impostazioni passano a ${replacement}, che hai già. I tuoi log resteranno intatti.',
			'extensionsPanel.downloadHashMismatch' => 'Questo download non è l\'estensione descritta dal catalogo.',
			'extensionsPanel.catalogVersionUnknown' => ({required Object version, required Object key}) => 'Il catalogo non ha la versione ${version} di ${key}.',
			'extensionsPanel.catalogLinkUnknown' => 'Quel link al catalogo non indica una versione di un\'estensione.',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'Il catalogo non ha alcuna versione di ${key} su quel canale.',
			'extensionsPanel.installFromLink' => 'Installa da link',
			'extensionsPanel.unstableReleaseWarning' => 'Questa è una versione instabile, che chi la pubblica non considera ancora finita. Potrebbe funzionare male e continuerà a ricevere aggiornamenti instabili.',
			'extensionsPanel.assistantWarning' => 'Questo è un assistente: osserva tutto ciò che fai mentre operi e agisce di conseguenza senza che gli venga chiesto. Gli assistenti hanno accesso diretto alle impostazioni dell\'app, possono controllare i tuoi layout e possono interromperti durante un\'operazione. Installane uno solo da una fonte di cui ti fidi davvero.',
			'extensionsPanel.bleedingReleaseWarning' => 'Questa è una versione bleeding-edge: un lavoro in corso che potrebbe rompersi o perdere le proprie impostazioni. Continuerà a ricevere aggiornamenti bleeding-edge.',
			'extensionsPanel.channelUnstable' => 'Instabile',
			'extensionsPanel.channelBleeding' => 'Bleeding',
			'extensionsPanel.followsUnstable' => 'Riceve versioni instabili e stabili',
			'extensionsPanel.followsBleeding' => 'Riceve versioni bleeding-edge, instabili e stabili',
			'extensionsPanel.followStableAction' => 'Segui solo le versioni stabili',
			'extensionsPanel.revokedBadge' => 'Revocata',
			'extensionsPanel.forceDisabledBadge' => 'Disabilitata da Ham2K',
			'extensionsPanel.refusedBadge' => 'Non caricata',
			'extensionsPanel.downloadNotHttps' => 'Questo download non avviene su una connessione sicura.',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => 'Impossibile raggiungere ${source} per questa estensione.',
			'extensionsPanel.detailsAction' => 'Dettagli',
			'extensionsPanel.installedFromFile' => 'Installata da un file',
			'extensionsPanel.detailsWhatItDoes' => 'Fornisce supporto per',
			'extensionsPanel.installedPreloaded' => 'Preinstallata',
			'extensionsPanel.hookAccount' => 'Accesso all\'account',
			'extensionsPanel.hookCallNotes' => 'Note sul nominativo',
			'extensionsPanel.hookDataFile' => 'Dati fuori rete',
			'extensionsPanel.hookExport' => 'Esportazione',
			'extensionsPanel.hookLookup' => 'Ricerca nominativi',
			'extensionsPanel.hookScoring' => 'Punteggio',
			'extensionsPanel.hookSpots' => 'Spots',
			'extensionsPanel.hookHunting' => ({required Object program}) => 'Caccia ${program}',
			'extensionsPanel.hookActivating' => ({required Object program}) => 'Attivazione ${program}',
			'extensionsPanel.suggestedSection' => 'Suggerite',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => 'Altre disponibili (${count})',
			'home.newOperation' => 'Nuova operazione',
			'home.stationCallsign' => 'Nominativo di stazione',
			'home.titleOptional' => 'Titolo (opzionale)',
			'home.emptyList' => 'Ancora nessuna operazione. Creane una per iniziare a mettere a log i tuoi QSO.',
			'home.quickLookup' => 'Ricerca Rapida',
			'home.nav.operations' => 'Operazioni',
			'home.nav.chase' => 'Caccia',
			'home.nav.logs' => 'Log',
			'home.nav.maps' => 'Mappe',
			'home.nav.settings' => 'Impostazioni',
			'home.panels.operations' => 'Elenco delle Operazioni',
			'home.panels.operationsDescription' => 'Le tue operazioni, dalla più recente.',
			'home.panels.version' => 'Versione Attuale',
			'home.panels.versionDescription' => 'Il marchio Ham2K, il nome di questa app e la build che stai usando.',
			'home.toggleNav' => 'Mostra o nascondi le etichette di navigazione',
			'home.logs.title' => 'Log',
			'home.logs.titleFor' => 'Log di',
			'home.logs.emptyCallsigns' => 'Ancora nessun QSO a log',
			'home.logs.emptyQsos' => ({required Object call}) => 'Nessun QSO per ${call}',
			'home.logs.mapNoSelection' => 'Seleziona un QSO per vederlo sulla mappa',
			'home.logs.searchHint' => 'Cerca nominativo o nome',
			'home.logs.noSearchMatches' => 'Nessun QSO corrisponde alla tua ricerca',
			'home.logs.readFailed' => 'Impossibile leggere questo log',
			'home.logs.refreshFailed' => 'Impossibile aggiornare questo log, quindi viene mostrato com\'era all\'ultima lettura',
			'home.logs.exportStale' => 'Impossibile aggiornare questo log, e un\'esportazione non includerebbe ciò che è cambiato nel frattempo',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Impossibile leggere ${n} QSO di questo log', other: 'Impossibile leggere ${n} QSO di questo log', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Impossibile leggere ${n} QSO di questo log, e un\'esportazione lo escluderebbe', other: 'Impossibile leggere ${n} QSO di questo log, e un\'esportazione li escluderebbe', ), 
			'home.logs.unreadable.details' => 'Dettagli…',
			'home.logs.unreadable.title' => 'QSO illeggibili',
			'home.logs.unreadable.intro' => 'Questi QSO sono memorizzati su questo dispositivo, ma i loro dati sono danneggiati, quindi il log li esclude. Copia i dettagli per inviarli con una richiesta di assistenza.',
			'home.logs.unreadable.notJson' => ({required Object detail}) => 'JSON non valido: ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'Non è un record di QSO: i dati sono JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => 'Operazione: ${title}',
			'home.logs.unreadable.unknownOperation' => 'Operazione non trovata su questo dispositivo',
			'home.logs.unreadable.operationLookupFailed' => 'Impossibile cercare l\'operazione',
			'home.logs.unreadable.storedData' => ({required Object count}) => 'Dati memorizzati (${count} caratteri)',
			'home.logs.unreadable.copied' => 'Dettagli copiati negli appunti',
			'home.logs.unreadable.notCopied' => 'Impossibile copiare i dettagli',
			'home.logs.titleAll' => 'Tutti i Log',
			'home.logs.allCallsigns' => 'Tutti i nominativi',
			'home.logs.noOperation' => 'Non fa parte di un\'operazione',
			'home.logs.unsavedTitle' => 'Modifiche non salvate',
			'home.logs.unsavedBody' => 'Questo QSO ha modifiche che non hai salvato.',
			'home.logs.pendingDeleteBody' => 'Questo QSO è contrassegnato per l\'eliminazione.',
			'home.logs.editGone' => 'Non salvato: quel QSO non è più in questo log.',
			'home.logs.discard' => 'Scarta',
			'home.logs.sheet.callsigns' => 'Nominativi di Stazione',
			'home.logs.sheet.groupBy' => 'Raggruppa per',
			'home.logs.sheet.period' => 'Periodo',
			'home.logs.groupBy.none' => 'Non raggruppati',
			'home.logs.groupBy.date' => 'Data',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => 'Continente sconosciuto',
			'home.logs.groupBy.unknownEntity' => 'Entità sconosciuta',
			'home.logs.groupBy.unknownDate' => 'Senza data',
			'home.logs.period.thisMonth' => 'Questo mese',
			'home.logs.period.last3Months' => 'Ultimi 3 mesi',
			'home.logs.period.thisYear' => 'Quest\'anno',
			'home.logs.period.lastYear' => 'Anno scorso',
			'home.logs.period.allTime' => 'Da sempre',
			'home.logs.period.custom' => 'Intervallo personalizzato',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => '(${span})',
			'home.logs.periodTitle.custom' => 'Intervallo Personalizzato',
			'home.logs.columns.date' => 'Data',
			'home.logs.columns.time' => 'Ora',
			'home.logs.columns.freq' => 'Frequenza',
			'home.logs.columns.mode' => 'Modo',
			'home.logs.columns.call' => 'Nominativo',
			'home.logs.columns.name' => 'Nome',
			'home.logs.columns.station' => 'Stazione',
			'home.logs.columns.band' => 'Banda',
			'home.logs.columns.sent' => 'Inviato',
			'home.logs.columns.rcvd' => 'Ricev',
			'home.logs.columns.grid' => 'Locatore',
			'home.logs.columns.state' => 'Stato',
			'home.logs.columns.country' => 'Paese',
			'home.logs.columns.refs' => 'Ref',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => 'Importazioni',
			'home.logs.imports.adif' => 'Importa ADIF…',
			'home.logs.imports.adifDescription' => 'Aggiungi ai tuoi log i contatti di un file ADIF',
			'home.logs.imports.pullSection' => 'Scarica dai Servizi',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => 'Ultimo scaricamento: ${date}',
			'home.logs.imports.neverPulled' => 'Mai scaricato: il primo scaricamento porta tutto',
			'home.logs.imports.pullEverything' => 'Scarica tutto',
			'home.logs.imports.pulling' => ({required Object service}) => 'Scaricamento da ${service}…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => 'Impossibile scaricare da ${service}: ${error}',
			'home.logs.imports.pullsUnavailable' => 'I servizi non sono disponibili in questo momento',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'Cartolina QSL',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'Log QSO',
			'home.logs.panels.qsosDescription' => 'I QSO del nominativo selezionato, in tutte le operazioni.',
			'home.logs.panels.info' => 'Info',
			'home.logs.panels.infoDescription' => 'Il numero totale di QSO, o la ricerca del nominativo del QSO selezionato.',
			'home.logs.panels.map' => 'Mappa',
			'home.logs.panels.mapDescription' => 'La posizione del QSO selezionato.',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Nominativo: ${calls}', other: 'Nominativi: ${calls}', ), 
			'home.logs.import.noStationCall' => 'Nessun Nominativo di Stazione',
			'home.logs.import.date' => ({required Object date}) => 'Data: ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => 'Intervallo di date: ${range}',
			'home.logs.import.skippedOne' => 'Impossibile leggere 1 record',
			'home.logs.import.skippedOther' => ({required Object count}) => 'Impossibile leggere ${count} record',
			'home.logs.import.readingTitle' => 'Lettura del file ADIF…',
			'home.logs.import.parsingTitle' => 'Analisi dei record…',
			'home.logs.import.comparingTitle' => 'Confronto con le importazioni precedenti…',
			'home.logs.import.checkingTitle' => 'Controllo dei duplicati…',
			'home.logs.import.importingTitle' => 'Importazione dei QSO…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Kb',
			'home.logs.import.checkingDetail' => ({required Object done, required Object total}) => '${done} di ${total} controllati',
			'home.logs.import.parsingDetail' => ({required Object done, required Object total}) => '${done} di ${total} Kb',
			'home.logs.import.comparingDetail' => ({required Object done, required Object total}) => '${done} di ${total} confrontati',
			'home.logs.import.importingDetail' => ({required Object imported, required Object total}) => '${imported} importati, su ${total}',
			'home.logs.review.sheet' => 'Gruppi di Revisione',
			'home.logs.review.title' => 'Revisione',
			'home.logs.review.column' => 'Problema',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} QSO da rivedere', other: '${n} QSO da rivedere', ), 
			'home.logs.review.pin' => 'Tieni per dopo',
			'home.logs.review.unpin' => 'Non tenere più',
			'home.logs.review.dismissAll' => 'Ignora tutti',
			'home.logs.review.close' => 'Torna al log',
			'home.logs.review.dismiss' => 'Ignora',
			'home.logs.review.restore' => 'Ripristina',
			'home.logs.review.edited' => 'Modificato in seguito',
			'home.logs.review.empty' => 'Qui non resta nulla da rivedere',
			'home.logs.review.gone' => 'Quel gruppo di revisione non c\'è più',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'a caccia di',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} & ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}, ${second} & altri',
			'chase.station.title' => 'Stazione di Caccia',
			'chase.station.stationLabel' => 'Stazione: ',
			'chase.station.operatorLabel' => 'Op: ',
			'chase.station.noLocation' => 'Nessuna posizione',
			'chase.periodInline.today' => 'oggi',
			'chase.periodInline.thisWeek' => 'questa settimana',
			'chase.periodInline.last14Days' => 'negli ultimi 14 giorni',
			'chase.periodInline.thisMonth' => 'questo mese',
			'chase.periodStats.today' => 'Statistiche di oggi',
			'chase.periodStats.thisWeek' => 'Statistiche di questa settimana',
			'chase.periodStats.last14Days' => 'Statistiche degli ultimi 14 giorni',
			'chase.periodStats.thisMonth' => 'Statistiche di questo mese',
			'chase.period.today' => 'Oggi',
			'chase.period.thisWeek' => 'Questa Settimana',
			'chase.period.last14Days' => 'Ultimi 14 Giorni',
			'chase.period.thisMonth' => 'Questo Mese',
			'chase.goals.title' => 'Obiettivi di Caccia',
			'chase.goals.remove' => ({required Object name}) => 'Smetti di cacciare ${name}',
			'chase.goals.extensionsTitle' => 'Altri programmi di caccia',
			'chase.goals.setSetting' => ({required Object label}) => 'Imposta ${label}',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} non è un locatore',
			'chase.panels.logging' => 'QSO',
			'chase.panels.loggingDescription' => 'I controlli di logging sopra i QSO cacciati nel periodo.',
			'chase.panels.info' => 'Info',
			'chase.panels.infoDescription' => 'Il nominativo che stai mettendo a log, o le statistiche del periodo.',
			'chase.panels.spots' => 'Spots',
			'chase.panels.spotsDescription' => 'Stazioni spottate in aria, pronte da cacciare.',
			'chase.panels.map' => 'Mappa',
			'chase.panels.mapDescription' => 'I QSO del periodo e la stazione che stai mettendo a log.',
			'chase.claims.checking' => 'Controllo dei QSO per la caccia',
			'chase.claims.rebuilding' => ({required Object program}) => 'Controllo del log per ${program}',
			'chase.claims.progress' => ({required Object done, required Object total}) => '${done} di ${total} QSO',
			'chase.notice.newRef' => ({required Object program}) => 'Nuovo ${program}',
			'chase.notice.newRefGuess' => ({required Object program}) => 'Probabilmente nuovo ${program}',
			'chase.notice.newBand' => ({required Object program}) => 'Nuova banda ${program}',
			'chase.notice.newBandGuess' => ({required Object program}) => 'Probabilmente nuova banda ${program}',
			'chase.notice.newMode' => ({required Object program}) => 'Nuovo modo ${program}',
			'chase.notice.newModeGuess' => ({required Object program}) => 'Probabilmente nuovo modo ${program}',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program} non confermato',
			'chase.notice.programGuess' => ({required Object notice}) => 'Probabilmente ${notice}',
			'chase.alerts.title' => 'Avvisi',
			'chase.alerts.newRef' => 'Nuova referenza',
			'chase.alerts.newBand' => 'Nuova banda',
			'chase.alerts.newMode' => 'Nuovo modo',
			'chase.alerts.unconfirmed' => 'Non confermato',
			'chase.checklists' => 'Progressi di Caccia',
			'chase.imports.importFrom' => ({required Object label}) => 'Importa ${label}',
			'chase.imports.pickTitle' => ({required Object file}) => 'Importa ${file} come',
			'chase.imports.done' => ({required Object count, required Object program, required Object file}) => 'Importate ${count} voci ${program} da ${file}',
			'chase.imports.doneSkipped' => ({required Object count, required Object program, required Object file, required Object skipped}) => 'Importate ${count} voci ${program} da ${file}, saltate ${skipped} illeggibili',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file} non contiene nulla che ${program} possa importare',
			'chase.imports.failed' => ({required Object program, required Object file}) => '${program} non ha potuto leggere ${file}',
			'chase.imports.unreadable' => ({required Object program, required Object skipped, required Object file}) => '${program} non ha potuto leggere nessuno dei ${skipped} record in ${file}',
			'chase.imports.noProgram' => ({required Object file}) => 'Nessun programma di caccia importa ${file}',
			'dialogs.operationDetails' => 'Dettagli operazione',
			'dialogs.activities' => 'Attività',
			'dialogs.stationCallsign' => 'Nominativo di Stazione',
			'dialogs.advanced' => 'Avanzate',
			'dialogs.operatingPosition' => 'Postazione Operativa (multi-stazione)',
			'dialogs.stationOwnerCall' => 'Nominativo del Titolare della Stazione',
			'dialogs.assistance' => 'Assistenza',
			'dialogs.assistanceDescription' => 'Usa i servizi di spotting e altre fonti di informazioni',
			'dialogs.selfSpotting' => 'Auto-spot',
			'dialogs.selfSpottingDescription' => 'Consente le funzionalità che comunicano informazioni sulla tua frequenza',
			'dialogs.disabledByRules' => ({required Object rules}) => 'Disabilitato per rispettare il regolamento ${rules}',
			'dialogs.lookupDespiteAssistance.title' => 'Cercare online?',
			'dialogs.lookupDespiteAssistance.body' => 'L\'assistenza è disabilitata per questa operazione. La ricerca di tutti i QSO userà servizi online come QRZ solo per questa volta.',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'L\'assistenza è disabilitata per questa operazione, per rispettare il regolamento ${rules}. La ricerca di tutti i QSO userà servizi online come QRZ solo per questa volta.',
			'dialogs.lookupDespiteAssistance.action' => 'Cerca Online',
			'dialogs.notes' => 'Note',
			'dialogs.deleteOperationTitle' => 'Elimina Operazione',
			'dialogs.purgeTestsTitle' => 'Elimina le Operazioni di Test',
			'dialogs.purgeTestsBody' => 'Queste Operazioni di Test e i loro QSO verranno eliminati definitivamente. Questa azione non può essere annullata.',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Più ${count} contatto di test che non appartiene ad alcuna operazione.', other: 'Più ${count} contatti di test che non appartengono ad alcuna operazione.', ), 
			'dialogs.purgeTestsAction' => 'Elimina',
			'dialogs.syncAllTitle' => 'Sostituire il log di questo dispositivo?',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALL salva in un backup e cancella ${qsos} da questo dispositivo, poi scarica di nuovo il log dell\'account dal server. Il backup resta nel database di questo dispositivo.',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} QSO non è ancora stato sincronizzato — il server non lo ha mai ricevuto e NON tornerà.', other: '${n} QSO non sono ancora stati sincronizzati — il server non li ha mai ricevuti e NON torneranno.', ), 
			'dialogs.syncAllAction' => 'Cancella e Risincronizza',
			'dialogs.receivedPurgesTitle' => 'Operazioni di Test Rimosse Altrove',
			'dialogs.receivedPurgesBody' => 'Queste sono state eliminate come Operazioni di Test su un altro dispositivo. Rimuoverle anche qui? Verranno eliminate definitivamente insieme ai loro QSO, e questa azione non può essere annullata.',
			'dialogs.receivedPurgesAction' => 'Rimuovi',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => 'Nominativo non valido: ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => 'Nominativi non validi: ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => 'Finora ha operato ${previous}. ${typed} verrà usato per i nuovi contatti.',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'Finora nessun operatore indicato. ${typed} verrà usato per i nuovi contatti.',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'Questa operazione ha già contatti di ${calls}. ${typed} verrà usato solo per quelli nuovi.',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Imposta ${typed} come operatore anche del contatto già a log', other: 'Imposta ${typed} come operatore anche di tutti i ${count} contatti già a log', ), 
			'dialogs.callChange.operatorSeveralStations' => 'Quando usi più stazioni in aria, non c\'è supporto per operatori separati',
			'dialogs.callChange.contactsUnreadable' => 'Impossibile leggere i contatti di questa operazione, quindi cambiando un nominativo qui non ti verrà proposto di aggiornarli',
			'dialogs.callChange.restampFailed' => ({required Object error}) => 'Impossibile aggiornare i contatti già a log, quindi non è stata fatta alcuna modifica: ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object written, required Object planned}) => '${written} di ${planned} contatti sono stati aggiornati — gli altri non sono più in questa operazione',
			'operation.deletedReadOnly' => 'Questa operazione è eliminata. Ripristinala per mettere a log o fare modifiche.',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSO',
			'operation.tabs.info' => 'INFO',
			'operation.tabs.spots' => 'SPOTS',
			'operation.tabs.map' => 'MAPPA',
			'operation.tabs.qsosPlain' => 'QSO',
			'operation.tabs.clock' => 'Orologio',
			'operation.tabs.weather' => 'Meteo',
			'operation.tabs.website' => 'Sito Web',
			'operation.tabs.remoteScreen' => 'Schermo Remoto',
			'operation.tabs.solar' => 'Solare',
			'operation.tabs.radio' => 'Radio',
			'operation.tabs.summaries' => 'Riepiloghi dell\'Operazione',
			'operation.positions.nobodyYet' => 'Ancora nessun\'altra postazione operativa condivide questa operazione.',
			'operation.positions.positionLabel' => ({required Object number}) => 'Pos: ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op: ${call}',
			'operation.positions.unnamedPosition' => 'Un\'altra postazione',
			'operation.positions.thisDevice' => 'La nostra postazione operativa',
			'operation.positions.nameIn' => ' in ',
			'operation.positions.panelTitle' => 'Postazioni',
			'operation.positions.panelDescription' => 'Cosa sta mettendo a log in questo momento ogni postazione operativa che condivide questa operazione.',
			'operation.deleteOperation' => 'Elimina operazione',
			'operation.loggingControlsStale' => 'I campi dell\'attività potrebbero non essere aggiornati — riapri l\'operazione per aggiornarli',
			'operation.scoringQsos' => 'Calcolo del punteggio dei QSO',
			'operation.vfoKeysNoFrequency' => 'Nessuna frequenza da cui sintonizzare — scrivine una, o connetti una radio',
			'operation.spotKeysNoneUp' => 'Nessun altro spot più in alto in banda',
			'operation.spotKeysNoneDown' => 'Nessun altro spot più in basso in banda',
			'operation.spotKeysNoMultUp' => 'Nessun altro nuovo moltiplicatore più in alto in banda',
			'operation.spotKeysNoMultDown' => 'Nessun altro nuovo moltiplicatore più in basso in banda',
			'operation.spotKeysWrappedUp' => 'Si riparte dal limite inferiore della banda',
			'operation.spotKeysWrappedDown' => 'Si riparte dal limite superiore della banda',
			'operation.generalOperation' => 'Operazione Generale',
			'operation.lifecycle.paused' => 'In pausa',
			'operation.lifecycle.pausedFor' => ({required Object time}) => 'In pausa da ${time}',
			'operation.lifecycle.completed' => 'Operazione Completata',
			'operation.lifecycle.start' => 'Segna l\'inizio',
			'operation.lifecycle.pause' => 'Pausa',
			'operation.lifecycle.continueOperation' => 'Continua',
			'operation.lifecycle.restart' => 'Riavvia',
			'operation.lifecycle.exports' => 'Esportazioni',
			'operation.lifecycle.end' => 'Termina operazione',
			'operation.lifecycle.moveFailed' => 'Impossibile cambiare lo stato dell\'operazione',
			'operation.lifecycle.started' => 'Iniziata',
			'operation.lifecycle.restarted' => 'Riavviata',
			'operation.lifecycle.restartedAfter' => ({required Object name, required Object time}) => '${name} dopo ${time}',
			'operation.lifecycle.finished' => 'Terminata',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object qsos, required Object time}) => '${name}, con ${qsos} in ${time}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => 'Ultima esportazione\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => 'Ultima esportazione il\n${date}',
			'operation.lifecycle.justNow' => 'adesso',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} minuto fa', other: '${count} minuti fa', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} ora fa', other: '${count} ore fa', ), 
			'operation.titleFor' => ({required Object value}) => 'per ${value}',
			'operation.titleAt' => ({required Object value}) => 'a ${value}',
			'operation.segmentNow' => ({required Object description}) => 'Adesso ${description}',
			'operation.testOperationSuffix' => 'Test',
			'operation.menu.showRstFields' => 'Mostra campi RST',
			'operation.menu.showStateField' => 'Mostra campo Stato',
			'operation.menu.showGridField' => 'Mostra campo Locatore',
			'operation.menu.showOptionalFields' => 'Mostra campi di logging opzionali',
			'operation.menu.includeOurExchange' => 'Includi il nostro scambio nei campi di logging',
			'operation.menu.showDeletedQsos' => 'Mostra QSO eliminati',
			'operation.menu.showDeletedOps' => 'Mostra operazioni eliminate',
			'operation.menu.showQsoNumbers' => 'Mostra Numeri QSO',
			'operation.menu.lookupAllQsos' => 'Cerca tutti i QSO',
			'operation.menu.loggingSettingsTitle' => 'Impostazioni di Logging',
			'operation.menu.actionsSection' => 'Azioni',
			'operation.layout.title' => 'Aggiungi un Pannello',
			'operation.layout.availableSection' => 'Pannelli disponibili',
			'operation.layout.panelSettings' => ({required Object panel}) => 'Impostazioni di ${panel}',
			'operation.layout.panelSettingsAction' => 'Impostazioni del Pannello',
			'operation.layout.panelImportFile' => 'Importa da File…',
			'operation.layout.panelExportFile' => 'Esporta su File…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => 'Salvato in ${location}',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'Impossibile salvare il file: ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'Impossibile leggere quel file: ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => '${panel} non ha potuto usare quel file',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => '${panel} non ha potuto eseguire ${entry}',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => '${panel} non ha potuto conservare le sue impostazioni',
			'operation.layout.viewName' => 'Vista Operazione',
			'operation.layout.viewOptions' => 'Opzioni di layout della vista',
			'operation.layout.viewTitleBuiltIn' => 'Questa vista è integrata nell\'app, così come il suo nome',
			'operation.layout.resetOptions' => 'Ripristina Valori Predefiniti',
			'operation.layout.removePane' => 'Rimuovi',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => 'Ripristinare i valori predefiniti di ${panel}?',
			'operation.layout.resetPaneConfirmBody' => 'Titolo, intestazione e dimensione tornano ai valori predefiniti. Il resto del layout rimane com\'è.',
			'operation.layout.resetViewConfirm' => 'Ripristinare il layout predefinito di questa vista?',
			'operation.layout.resetViewConfirmBody' => 'I pannelli tornano alla disposizione predefinita, e le opzioni della vista e di ogni pannello tornano ai valori predefiniti.',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => 'Impostazioni di Layout di ${panel}',
			'operation.layout.paneTitle' => 'Titolo',
			'operation.layout.paneShowHeader' => 'Mostra intestazione',
			'operation.layout.paneShowHeaderTabset' => 'Sempre visibile finché questo riquadro condivide un gruppo — l\'intestazione è il modo per raggiungere gli altri',
			'operation.layout.paneInherit' => 'Come l\'app',
			'operation.layout.searchHint' => 'Cerca pannelli',
			'operation.layout.noPanelsMatch' => 'Nessun pannello corrisponde alla ricerca.',
			'operation.layout.nothingToAdd' => 'Questa vista ha già tutti i pannelli possibili',
			'operation.layout.addPanel' => ({required Object panel}) => 'Aggiungi ${panel}',
			'operation.layout.showPreview' => ({required Object panel}) => 'Anteprima di ${panel}',
			'operation.layout.missingExtension' => ({required Object name}) => 'Manca l\'estensione "${name}"',
			'operation.layout.missingExtensionEnable' => 'Abilita',
			'operation.layout.missingExtensionInstall' => 'Installa…',
			'operation.layout.missingExtensionWontRun' => 'Questa versione non può essere eseguita. Aggiornala in Impostazioni › Estensioni.',
			'operation.layout.missingExtensionUnavailable' => 'Non disponibile in questa app',
			'operation.layout.missingExtensionNotInCatalog' => 'Non presente nel catalogo',
			'operation.layout.missingExtensionCatalogUnreachable' => 'Impossibile raggiungere il catalogo. Riprova',
			'operation.layout.missingExtensionFailed' => 'Non ha funzionato. Riprova',
			'operation.layout.previewUnavailable' => 'Impossibile mostrare l\'immagine di anteprima di questo pannello.',
			'operation.layout.nestedPaneTitle' => 'Altro',
			'operation.layout.layouts.defaultName' => 'Predefinito',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'Layout ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'Layout: ${name}',
			'operation.layout.layouts.menuNew' => 'Nuovo…',
			'operation.layout.layouts.menuExport' => 'Esporta…',
			'operation.layout.layouts.menuImport' => 'Importa…',
			'operation.layout.layouts.menuTitle' => 'Layout',
			'operation.layout.layouts.newTitle' => 'Nuovo Layout',
			'operation.layout.layouts.editTitle' => 'Modifica Layout',
			'operation.layout.layouts.edit' => 'Modifica',
			'operation.layout.layouts.duplicateCurrent' => 'Duplica il layout attuale',
			'operation.layout.layouts.startFromDefault' => 'Parti dal layout predefinito',
			'operation.layout.layouts.nameLabel' => 'Nome',
			'operation.layout.layouts.descriptionLabel' => 'Descrizione',
			'operation.layout.layouts.create' => 'Crea',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => 'Salvare le modifiche a "${name}"?',
			'operation.layout.layouts.leaveEditBody' => 'Questo layout ha modifiche che non hai salvato.',
			'operation.layout.layouts.discard' => 'Scarta',
			'operation.layout.layouts.deleteTitle' => 'Eliminare questo layout?',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => 'Sei sicuro di voler eliminare il layout "${name}"?',
			'operation.layout.layouts.exportTitle' => 'Esporta Layout',
			'operation.layout.layouts.exportPick' => 'Pannelli da esportare',
			'operation.layout.layouts.tabSet' => 'Gruppo di Schede',
			'operation.layout.layouts.exportAction' => 'Esporta',
			'operation.layout.layouts.exported' => ({required Object location}) => 'Layout salvato in ${location}',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'Impossibile esportare il layout: ${error}',
			'operation.layout.layouts.importTitle' => 'Importa Layout',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => 'Creato per la vista ${view}: i pannelli presenti solo in quella vista vengono esclusi.',
			'operation.layout.layouts.viewHome' => 'Home',
			'operation.layout.layouts.viewOperation' => 'Operazione',
			'operation.layout.layouts.viewLogs' => 'Log',
			'operation.layout.layouts.viewChase' => 'Caccia',
			'operation.layout.layouts.importAsNew' => 'Come nuovo layout',
			'operation.layout.layouts.importReplace' => 'Al posto di questo layout',
			'operation.layout.layouts.importAdd' => 'Aggiunto a questo layout',
			'operation.layout.layouts.importAddHint' => 'I pannelli vengono aggiunti in una nuova colonna a destra.',
			'operation.layout.layouts.importPick' => 'Pannelli da importare',
			'operation.layout.layouts.importReplaceSettings' => 'Sostituisci le impostazioni dei pannelli già configurati qui',
			'operation.layout.layouts.importAction' => 'Importa',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} non è un layout che questa app possa leggere: ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'il testo non è YAML valido (riga ${line})',
			'operation.layout.layouts.problemNotLayoutFile' => 'non è un file di layout Ham2K',
			'operation.layout.layouts.problemNewerVersion' => 'è stato scritto da una versione più recente dell\'app',
			'operation.layout.layouts.problemNoArrangement' => 'non contiene alcuna disposizione',
			'operation.layout.layouts.problemMalformed' => 'una parte non rispetta il formato dei layout',
			'operation.layout.layouts.problemTooLarge' => 'è troppo grande',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'Impossibile aprire il file: ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'Impossibile importare il layout: ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'Impossibile copiare il layout: ${error}',
			'operation.layout.layouts.importNothing' => 'Nessun pannello scelto, quindi non è stato importato nulla.',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => 'Esclusi: ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => 'Mantenuto ${panels}: la disposizione per schermi piccoli non può farne a meno.',
			'operation.layout.layouts.notOffered' => 'Non disponibile in questa vista',
			'operation.layout.layouts.alreadyPlaced' => 'Già in questo layout',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => 'Richiede ${name}',
			'operation.layout.layouts.listRecoveredTitle' => 'Impossibile leggere i nomi dei layout',
			'operation.layout.layouts.listRecoveredBody' => 'Impossibile leggere l\'elenco dei layout di questa vista. Tutti i layout sono ancora qui, numerati al posto del nome.',
			'operation.layout.editLayout' => 'Modifica Layout',
			'operation.layout.editingLayout' => 'Layout in Modifica',
			'operation.layout.editingLayoutShort' => 'In Modifica',
			'operation.layout.revertLayout' => 'Scarta le modifiche al layout',
			'operation.layout.done' => 'Fatto',
			'operation.layout.layoutUnreadableTitle' => 'Impossibile leggere il layout',
			'operation.layout.layoutUnreadableBody' => 'Impossibile leggere il tuo layout salvato, quindi al suo posto viene mostrata la disposizione predefinita. Non sostituirà il tuo originale finché non scegli di tenerla.',
			'operation.layout.layoutUnreadableAction' => 'Usa questo layout',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => 'Impossibile visualizzare ${panel}',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: ha inviato più di ${max} caratteri',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: la sua grafica ha più di ${max} elementi',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: la sua grafica è annidata a più di ${max} livelli di profondità',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => 'Impossibile visualizzare ${panel}: la sua grafica non è autonoma',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: la sua scena ha più di ${max} livelli',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: la sua scena ha più di ${max} controlli',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: una parte della sua scena ha più di ${max} voci',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: una stringa della scena supera i ${max} caratteri',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => 'Impossibile visualizzare ${panel}: il suo layout è annidato a più di ${max} livelli di profondità',
			'operation.layout.panelRenderRetry' => 'Riprova',
			'operation.layout.panelActionFailed' => 'Azione del pannello fallita. Riprova.',
			'operation.layout.panels.loggingDescription' => 'Il log e i campi di inserimento',
			'operation.layout.panels.infoDescription' => 'Cosa sappiamo della stazione che stai lavorando',
			'operation.layout.panels.infoTheme' => 'Tema',
			'operation.layout.panels.infoThemeApp' => 'Automatico',
			'operation.layout.panels.infoThemeGray' => 'Grigio',
			'operation.layout.panels.infoThemeMuted' => 'Tenue',
			'operation.layout.panels.infoThemeContrast' => 'Contrasto',
			'operation.layout.panels.infoThemeTeal' => 'Verde acqua',
			'operation.layout.panels.infoChecklistStyle' => 'Stile della Checklist',
			'operation.layout.panels.infoHighlightPending' => 'Evidenzia quelli in sospeso',
			'operation.layout.panels.infoHighlightWorked' => 'Evidenzia quelli lavorati',
			'operation.layout.panels.spotsDescription' => 'Spots dai cluster e dai programmi di attività',
			'operation.layout.panels.mapDescription' => 'Dove si trovano i contatti',
			'operation.layout.panels.summariesDescription' => 'Statistiche e punteggi dell\'operazione, nelle sezioni e nell\'ordine che scegli',
			'operation.layout.panels.summariesSections' => 'Sezioni e Ordine',
			'operation.layout.panels.summariesDays' => 'Ogni giorno',
			'operation.layout.panels.summariesReset' => 'Ripristina elenco',
			'operation.layout.panels.summariesAllHidden' => 'Tutte le sezioni sono nascoste. Scegli quelle da mostrare nelle impostazioni di questo pannello.',
			'operation.layout.panels.clockDescription' => 'Un orologio, in qualsiasi fuso orario',
			'operation.layout.panels.clockFace' => 'Quadrante',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'Analogico',
			'operation.layout.panels.clockZone' => 'Fuso Orario',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'Questo dispositivo',
			'operation.layout.panels.clockShowSeconds' => 'Mostra secondi',
			'operation.layout.panels.weatherDescription' => 'Condizioni attuali e delle prossime otto ore, dove stai operando',
			'operation.layout.panels.weatherUseOperationLocation' => 'Usa la posizione dell\'operazione',
			'operation.layout.panels.weatherLocation' => 'Posizione',
			'operation.layout.panels.weatherLocationDescription' => 'Un locatore (FN31pr) o lat,lon. Ignorato finché \'Usa la posizione dell\'operazione\' è selezionato.',
			'operation.layout.panels.weatherNoLocation' => 'Nessuna posizione impostata. Assegna una posizione a questo pannello nelle sue impostazioni, o mettilo in un\'operazione che ne ha una.',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => 'Impossibile leggere la posizione ${location}. Usa un locatore come FN31pr, o 42.36,-71.06.',
			'operation.layout.panels.weatherUnreachable' => 'Impossibile raggiungere Open-Meteo — nessuna rete? Nuovo tentativo a breve.',
			'operation.layout.panels.weatherUnreadable' => 'Open-Meteo ha risposto, ma con dati non leggibili. Nuovo tentativo a breve.',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => 'raffiche ${speed}',
			'operation.layout.panels.panelAgeNow' => 'adesso',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} min fa', other: '${count} min fa', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} ora fa', other: '${count} ore fa', ), 
			'operation.layout.panels.weatherConditions.unknown' => 'Sconosciuto',
			'operation.layout.panels.weatherConditions.sunny' => 'Soleggiato',
			'operation.layout.panels.weatherConditions.clear' => 'Sereno',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'Prevalentemente Soleggiato',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'Prevalentemente Sereno',
			'operation.layout.panels.weatherConditions.partlyCloudy' => 'Parzialmente Nuvoloso',
			'operation.layout.panels.weatherConditions.cloudy' => 'Nuvoloso',
			'operation.layout.panels.weatherConditions.foggy' => 'Nebbia',
			'operation.layout.panels.weatherConditions.rimeFog' => 'Nebbia con Galaverna',
			'operation.layout.panels.weatherConditions.lightDrizzle' => 'Pioviggine Leggera',
			'operation.layout.panels.weatherConditions.drizzle' => 'Pioviggine',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => 'Pioviggine Intensa',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => 'Pioviggine Gelata Leggera',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => 'Pioviggine Gelata',
			'operation.layout.panels.weatherConditions.lightRain' => 'Pioggia Leggera',
			'operation.layout.panels.weatherConditions.rain' => 'Pioggia',
			'operation.layout.panels.weatherConditions.heavyRain' => 'Pioggia Intensa',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => 'Pioggia Gelata Leggera',
			'operation.layout.panels.weatherConditions.freezingRain' => 'Pioggia Gelata',
			'operation.layout.panels.weatherConditions.lightSnow' => 'Neve Leggera',
			'operation.layout.panels.weatherConditions.snow' => 'Neve',
			'operation.layout.panels.weatherConditions.heavySnow' => 'Neve Intensa',
			'operation.layout.panels.weatherConditions.snowGrains' => 'Neve Granulosa',
			'operation.layout.panels.weatherConditions.lightShowers' => 'Rovesci Leggeri',
			'operation.layout.panels.weatherConditions.showers' => 'Rovesci',
			'operation.layout.panels.weatherConditions.heavyShowers' => 'Rovesci Intensi',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => 'Rovesci di Neve Leggeri',
			'operation.layout.panels.weatherConditions.snowShowers' => 'Rovesci di Neve',
			'operation.layout.panels.weatherConditions.thunderstorm' => 'Temporale',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'Temporali Leggeri con Grandine',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'Temporale con Grandine',
			'operation.layout.panels.websiteDescription' => 'Una pagina web a tua scelta, in un riquadro',
			'operation.layout.panels.websiteUrl' => 'Indirizzo',
			'operation.layout.panels.websiteRefresh' => 'Aggiorna',
			'operation.layout.panels.websiteRefreshNever' => 'Mai',
			'operation.layout.panels.websiteRefresh1' => 'Ogni minuto',
			'operation.layout.panels.websiteRefresh5' => 'Ogni 5 minuti',
			'operation.layout.panels.websiteRefresh15' => 'Ogni 15 minuti',
			'operation.layout.panels.websiteTitle' => 'Nome del Pannello',
			'operation.layout.panels.websiteRefreshNow' => 'Aggiorna ora',
			'operation.layout.panels.websiteNoUrl' => 'Ancora nessun indirizzo. Apri le impostazioni di questo pannello per scegliere una pagina.',
			'operation.layout.panels.websiteBadUrl' => 'Non sembra un indirizzo web. Deve iniziare con https://',
			'operation.layout.panels.websiteNotHttps' => 'Solo gli indirizzi https:// possono essere mostrati qui.',
			'operation.layout.panels.websiteUnsupported' => 'Su questo sistema non si possono mostrare pagine web in un pannello.',
			'operation.layout.panels.websiteOpenExternally' => 'Apri nel Browser',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'Impossibile caricare la pagina: ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => 'Torna a ${site}',
			'operation.layout.panels.remoteScreenDescription' => 'Uno schermo, un\'app o una finestra condivisi da un altro dei tuoi dispositivi.',
			'operation.layout.panels.remoteScreenTarget' => 'Schermo',
			'operation.layout.panels.remoteScreenChoose' => 'Scegli uno schermo…',
			'operation.layout.panels.remoteScreenPickerTitle' => 'Schermi Condivisi',
			'operation.layout.panels.remoteScreenPickerEmpty' => 'Nessuno dei tuoi dispositivi sta condividendo uno schermo. Attiva Condividi schermi e finestre in Impostazioni → Altri Dispositivi, sul dispositivo che vuoi vedere.',
			'operation.layout.panels.remoteScreenUnset' => 'Nessuno schermo scelto. Apri le impostazioni di questo pannello per sceglierne uno condiviso dagli altri tuoi dispositivi.',
			'operation.layout.panels.remoteScreenConnecting' => 'Connessione in corso…',
			'operation.layout.panels.remoteScreenPeerAway' => 'Quel dispositivo non è connesso in questo momento.',
			'operation.layout.panels.remoteScreenNotOffered' => 'Quel dispositivo ha smesso di condividere questo schermo.',
			'operation.layout.panels.remoteScreenNoListener' => 'Quel dispositivo non può accettare connessioni — controlla il suo firewall.',
			'operation.layout.panels.remoteScreenNoLan' => 'Gli schermi sono condivisi solo sulla rete locale, non via Bluetooth.',
			'operation.layout.panels.remoteScreenRefused' => 'Quel dispositivo ha rifiutato di condividere questo schermo.',
			'operation.layout.panels.remoteScreenAdjust' => 'Regola Vista',
			'operation.layout.panels.remoteScreenDetail' => 'Dettaglio',
			'operation.layout.panels.remoteScreenDetailStandard' => 'Standard',
			'operation.layout.panels.remoteScreenDetailHigh' => 'Alto',
			'operation.layout.panels.remoteScreenDetailMaximum' => 'Massimo',
			'operation.layout.panels.remoteScreenAdjustDone' => 'OK',
			'operation.layout.panels.remoteScreenZoomIn' => 'Ingrandisci',
			'operation.layout.panels.remoteScreenZoomOut' => 'Riduci',
			'operation.layout.panels.remoteScreenStopped' => 'Quello schermo o quella finestra non è più visibile.',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'Quel dispositivo non è riuscito a catturare quello schermo — potrebbe servirgli l\'autorizzazione Registrazione Schermo.',
			'operation.layout.panels.remoteScreenNoAnswer' => 'Quel dispositivo non ha risposto. Potrebbe non avere la condivisione schermo attiva.',
			'operation.layout.panels.remoteScreenNoMedia' => 'Impossibile aprire una connessione per l\'immagine. Controlla il firewall su questo dispositivo.',
			'operation.layout.panels.remoteScreenWrongAddress' => 'Quel dispositivo ha rifiutato la connessione per l\'immagine perché proveniva da un altro indirizzo di rete. Se questo dispositivo è su più di una rete, usane una sola.',
			'operation.layout.panels.solarDescription' => 'Condizioni solari e geomagnetiche, con la propagazione banda per banda',
			'operation.layout.panels.solarUnreachable' => 'Impossibile raggiungere hamqsl.com — nessuna rete? Nuovo tentativo a breve.',
			'operation.layout.panels.solarUnreadable' => 'hamqsl.com ha risposto, ma non con dati utilizzabili. Nuovo tentativo a breve.',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => 'Giorno',
			'operation.layout.panels.solarBandNight' => 'Notte',
			'operation.layout.panels.solarBandGood' => 'Buona',
			'operation.layout.panels.solarBandFair' => 'Discreta',
			'operation.layout.panels.solarBandPoor' => 'Scarsa',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => 'Fonti: ${primary}, ${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => 'La connessione è in difficoltà — alcuni fotogrammi vengono saltati.',
			'operation.layout.panels.remoteScreenStalled' => 'I fotogrammi non arrivano più — questa connessione potrebbe essere troppo lenta.',
			'operation.layout.panels.radioDescription' => 'Il pannello frontale di una radio — frequenza, modo e potenza, sotto controllo CAT',
			'operation.layout.panels.radioStyle' => 'Stile',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'Moderno',
			'operation.layout.panels.radioRadio' => 'Radio',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A — ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A — nessuna radio designata',
			'operation.layout.panels.radioNoRadio' => 'Nessuna radio da mostrare. Scegline una nelle impostazioni di questo pannello, o aggiungine una in Configurazione Stazione.',
			'operation.layout.panels.radioNotConfigured' => 'Questa radio non è ancora configurata. Scegli la sua porta o il suo indirizzo in Configurazione Stazione.',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => 'Radio non connessa',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'Connetti questa radio',
			'operation.layout.panels.radioDisconnect' => 'Disconnetti questa radio',
			'operation.layout.panels.radioStopConnecting' => 'Interrompi il tentativo di connessione a questa radio',
			'operation.layout.panels.radioStale' => 'NESSUN DATO',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'ROS',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'ROS alto',
			'operation.layout.panels.rotatorNoRotator' => 'Nessun rotore da mostrare. Scegline uno nelle impostazioni di questo pannello, o aggiungine uno in Configurazione Stazione.',
			'operation.layout.panels.rotatorNoLocation' => 'Nessuna posizione su cui centrare la mappa. Impostane una nelle impostazioni di questo pannello.',
			'operation.layout.panels.rotatorDisconnected' => 'disconnesso',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => 'non risponde',
			'operation.layout.panels.rotatorResetView' => 'Mostra di nuovo tutta la mappa',
			'operation.layout.panels.mapResetView' => 'Torna alla vista propria del pannello',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '${degrees}° el',
			'operation.layout.panels.rotatorNorth' => 'N',
			'operation.layout.panels.rotatorEast' => 'E',
			'operation.layout.panels.rotatorSouth' => 'S',
			'operation.layout.panels.rotatorWest' => 'O',
			'operation.layout.htmlPanelUnsupported' => 'Questo pannello richiede una web view, che questa piattaforma non fornisce',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'Questo pannello richiede una sandbox che la versione web non può fornire',
			'operation.export.title' => 'Esportazioni dell\'Operazione',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Esportazioni dell\'Operazione: ${n} QSO', other: 'Esportazioni dell\'Operazione: ${n} QSO', ), 
			'operation.export.logTitle' => 'Esportazioni del Log',
			'operation.export.chaseTitle' => 'Esportazioni di Caccia',
			'operation.export.filesTitle' => 'Esportazioni su File',
			'operation.export.cloudSync' => 'Sincronizzazione Cloud Ham2K',
			'operation.export.syncNow' => 'Sincronizza ora',
			'operation.export.syncOff' => 'La sincronizzazione è disattivata',
			'operation.export.syncFailed' => ({required Object error}) => 'Sincronizzazione fallita: ${error}',
			'operation.export.syncNotRun' => 'La sincronizzazione non è stata eseguita. Controlla Sincronizzazione Cloud Ham2K nelle Impostazioni.',
			'operation.export.syncedOperation' => 'L\'operazione è sincronizzata',
			'operation.export.unsyncedOperation' => 'L\'operazione ha modifiche non sincronizzate',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} QSO in questa operazione', other: '${n} QSO in questa operazione', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} QSO da esportare', other: '${n} QSO da esportare', ), 
			'operation.export.progressTitle' => 'Esportazione',
			'operation.export.progressCount' => ({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${done} di ${n} QSO', other: '${done} di ${n} QSO', ), 
			'operation.export.qsosSynced' => ({required Object total}) => 'Tutti i ${total} QSO sono sincronizzati',
			'operation.export.qsosPending' => ({required Object pending, required Object total}) => '${pending} di ${total} QSO in attesa di sincronizzazione',
			'operation.export.eventsSynced' => ({required Object total}) => '${total} marcatori di evento sincronizzati',
			'operation.export.eventsPending' => ({required Object pending, required Object total}) => '${pending} di ${total} marcatori di evento in sospeso',
			'operation.export.loading' => 'Caricamento delle opzioni di esportazione…',
			'operation.export.noOptions' => 'Nessun formato di esportazione disponibile (le estensioni si stanno ancora avviando?)',
			'operation.export.nothingLogged' => 'Ancora niente da esportare — questa operazione non ha QSO.',
			'operation.export.share' => 'Condividi',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Salva ${n} file', other: 'Salva ${n} file', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Condividi ${n} file', other: 'Condividi ${n} file', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Esporta ${n} file', other: 'Esporta ${n} file', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Scarica ${n} file', other: 'Scarica ${n} file', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Salva ${n} file combinato', other: 'Salva ${n} file combinati', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Salva ${n} file', other: 'Salva tutti i ${n} file', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Condividi ${n} file combinato', other: 'Condividi ${n} file combinati', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Condividi ${n} file', other: 'Condividi tutti i ${n} file', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Esporta ${n} file combinato', other: 'Esporta ${n} file combinati', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Esporta ${n} file', other: 'Esporta tutti i ${n} file', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Scarica ${n} file combinato', other: 'Scarica ${n} file combinati', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Scarica ${n} file', other: 'Scarica tutti i ${n} file', ), 
			'operation.export.saveOne' => ({required Object name}) => 'Salva ${name}',
			'operation.export.shareOne' => ({required Object name}) => 'Condividi ${name}',
			'operation.export.exportOne' => ({required Object name}) => 'Esporta ${name}',
			'operation.export.downloadOne' => ({required Object name}) => 'Scarica ${name}',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Archivia ${n} file', other: 'Archivia ${n} file', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Archivia ${n} file combinato', other: 'Archivia ${n} file combinati', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Archivia ${n} file', other: 'Archivia tutti i ${n} file', ), 
			'operation.export.settingsButton' => 'Impostazioni di esportazione',
			'operation.export.settingsTitle' => 'Impostazioni di Esportazione',
			'operation.export.compactFileNames.title' => 'Usa nomi di file compatti',
			'operation.export.compactFileNames.descriptionOn' => 'Nomi brevi pensati per i sistemi di caricamento, come N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => 'Nomi leggibili, come 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => 'Includi informazioni private',
			'operation.export.includePrivateData.descriptionOn' => 'Nomi, indirizzi, email, locatori e note sono inclusi',
			'operation.export.includePrivateData.descriptionOff' => 'Nomi, indirizzi, email, locatori e note sono esclusi',
			'operation.export.includePrivateData.note' => 'L\'Esportazione ADIF Completa include sempre tutto',
			'operation.export.resultTitle' => 'Esportazione completata',
			'operation.export.resultFailedTitle' => 'Esportazione fallita',
			'operation.export.resultPartialTitle' => 'Esportazione incompleta',
			'operation.export.replaceTitle' => 'Sostituire i file esistenti?',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${names} è già in questa cartella. Sostituirlo?', other: '${count} di questi file sono già in questa cartella: ${names}. Sostituirli?', ), 
			'operation.export.replaceConfirm' => 'Sostituisci',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Impossibile creare questo file:', other: 'Impossibile creare questi file:', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Esportato ${n} file in ${path}', other: 'Esportati ${n} file in ${path}', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Esportato ${n} file: ${path}', other: 'Esportati ${n} file: ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Condiviso ${n} file', other: 'Condivisi ${n} file', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Scaricato ${n} file', other: 'Scaricati ${n} file', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'Esportazione fallita: ${error}',
			'operation.export.stash.needsEmailTitle' => 'Prima aggiungi un indirizzo email',
			'operation.export.stash.needsEmailBody' => 'L\'Archivio File di Ham2K invia i tuoi file all\'indirizzo email del tuo account LoFi, con cui accedi a stash.ham2k.net. Il tuo account non ne ha ancora uno confermato — aggiungilo in Impostazioni › Sincronizzazione Cloud.',
			'operation.export.stash.openSyncSettings' => 'Apri Sincronizzazione Cloud',
			'operation.export.stash.replaceTitle' => 'L\'archivio recente verrà sostituito',
			'operation.export.stash.replaceBody' => ({required Object name}) => 'Hai inviato “${name}” meno di 6 ore fa e non è stato ancora scaricato. Gli account gratuiti conservano un solo archivio alla volta, quindi inviare ora lo sostituisce.',
			'operation.export.stash.replaceConfirm' => 'Invia lo stesso',
			'operation.export.stash.failedTitle' => 'Impossibile inviare all\'Archivio File di Ham2K',
			'operation.export.stash.sentTitle' => 'Inviato all\'Archivio File di Ham2K',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Puoi recuperare questo file visitando **[stash.ham2k.net](https://stash.ham2k.net)** da qualsiasi browser.', other: 'Puoi recuperare questi file visitando **[stash.ham2k.net](https://stash.ham2k.net)** da qualsiasi browser.', ), 
			'operation.export.stash.mayHaveArrived' => 'Nessuna risposta dall\'archivio — il file potrebbe essere arrivato comunque. Controlla stash.ham2k.net prima di inviare di nuovo',
			'operation.export.stash.notSent' => 'non inviato',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Questo file non è arrivato:', other: 'Questi ${n} file non sono arrivati:', ), 
			'operation.export.stash.emailOffer' => 'Oppure, per tua comodità, possiamo inviarti un\'email con un link diretto.',
			'operation.export.stash.emailMe' => 'Inviami un link via email',
			'operation.export.stash.emailSent' => 'Ti abbiamo inviato un link per il download.',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'Impossibile inviare l\'email: ${error}',
			'operation.export.stash.freeTier' => 'Gli account gratuiti possono conservare solo un archivio alla volta. Gli abbonati possono conservarne quanti ne vogliono.',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Inviato ${n} file all\'Archivio File di Ham2K (stash.ham2k.net)', other: 'Inviati ${n} file all\'Archivio File di Ham2K (stash.ham2k.net)', ), 
			'operation.export.push.title' => 'Sincronizza & Invia ai Servizi',
			'operation.export.push.pushOnlyTitle' => 'Invia ai Servizi',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} QSO da inviare', other: '${n} QSO da inviare', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} da rimuovere', other: '${n} da rimuovere', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} QSO da inviare a ${destination}', other: '${n} QSO da inviare a ${destination}', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} QSO inviato', other: 'Tutti i ${n} QSO inviati', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} QSO inviato a ${destination}', other: 'Tutti i ${n} QSO inviati a ${destination}', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} QSO inviato', other: '${n} QSO inviati', ), 
			'operation.export.push.nothingToSend' => 'Niente da inviare',
			'operation.export.push.done' => 'Fatto',
			'operation.export.push.pending' => ({required Object count}) => '${count} in sospeso',
			'operation.export.push.completed' => ({required Object count}) => '${count} completati',
			'operation.export.push.button' => 'Invia',
			'operation.export.push.buttonFor' => ({required Object name}) => 'Invia: ${name}',
			'operation.export.push.progress' => ({required Object done, required Object total}) => 'Invio ${done} di ${total}…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} fallito: ${error}', other: '${n} falliti, il primo: ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => 'Invio fallito: ${error}',
			'operation.export.push.timedOut' => 'Il servizio ha impiegato troppo tempo a rispondere, quindi l\'invio si è interrotto. Invia di nuovo per completarlo.',
			'operation.export.push.loadFailed' => ({required Object error}) => 'Impossibile controllare i servizi: ${error}',
			'operation.export.push.checkFailed' => 'Impossibile controllare',
			'operation.export.push.review' => 'Rivedi',
			'operation.export.push.reviewFor' => ({required Object name}) => 'Rivedi i QSO che ${name} non ha accettato',
			'operation.export.push.reviewNotKept' => 'Per motivi imprevisti, non è stato possibile preparare l\'elenco di errori e altri problemi da rivedere. Invia di nuovo per riprovare.',
			'operation.spots.empty' => 'Nessuno spot corrisponde ai filtri',
			'operation.spots.disabledNoLocal' => 'Spots disabilitati per questa operazione, nessun inserimento manuale',
			'operation.spots.disabledLocalOff' => 'Spots disabilitati per questa operazione, abilita Spots Locali in Impostazioni › Spotting',
			'operation.spots.error' => ({required Object error}) => 'Caricamento spots fallito: ${error}',
			'operation.spots.unknownBand' => 'Altro',
			'operation.spots.auto' => 'Automatico',
			'operation.spots.autoValue' => ({required Object value}) => 'Automatico (Attualmente ${value})',
			'operation.spots.valueAuto' => ({required Object value}) => '${value} (Auto)',
			'operation.spots.any' => 'Qualsiasi',
			'operation.spots.allBands' => 'Tutte le Bande',
			'operation.spots.allModes' => 'Tutti i Modi',
			'operation.spots.phoneAndCw' => 'Fonia & CW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} spot', other: '${count} spots', ), 
			'operation.spots.spotsCountFiltered' => ({required Object count, required Object total}) => 'Mostra ${count} di ${total} spots',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Aggiorna per vedere ${count} novità', other: 'Aggiorna per vedere ${count} novità', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} minuti',
			'operation.spots.callsOfNote' => 'Nominativi di Rilievo',
			'operation.spots.yourSpots' => 'I tuoi Spots',
			'operation.spots.picks' => 'Scelte degli Assistenti',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} spot nascosto da ${names}', other: '${count} spots nascosti da ${names}', ), 
			'operation.spots.showHidden' => 'Mostra',
			'operation.spots.hideHidden' => 'Nascondi',
			'operation.spots.allSpots' => 'Tutti gli Spots',
			'operation.spots.continents.af' => 'Africa',
			'operation.spots.continents.as' => 'Asia',
			'operation.spots.continents.eu' => 'Europa',
			'operation.spots.continents.na' => 'Nord America',
			'operation.spots.continents.oc' => 'Oceania',
			'operation.spots.continents.sa' => 'Sud America',
			'operation.spots.continents.an' => 'Antartide',
			'operation.spots.filters.title' => 'Filtra Spots',
			'operation.spots.filters.band' => 'Banda',
			'operation.spots.filters.mode' => 'Modo',
			'operation.spots.filters.age' => 'Durata',
			'operation.spots.filters.sources' => 'Fonti',
			'operation.spots.filters.continent' => 'Continente',
			'operation.spots.filters.sorting' => 'Ordinamento',
			'operation.spots.filters.sortByTime' => 'Per Orario Spot',
			'operation.spots.filters.sortByFrequency' => 'Per Frequenza',
			'operation.spots.filters.sortByWanted' => 'Più Ricercati',
			'operation.spots.filters.groupByBand' => 'Raggruppa per Banda',
			'operation.spots.filters.groupCallsWithNotes' => 'Raggruppa i Nominativi con annotazioni',
			'operation.spots.filters.alertingOnly' => 'Solo Spots con Avvisi',
			'operation.spots.filters.sourceNoReply' => 'Nessuna risposta',
			'operation.spots.filters.sourceError' => 'Errore',
			'operation.spots.filters.sourceLocal' => 'Inseriti qui',
			'operation.spots.unavailableTitle' => 'Spots non disponibili',
			'operation.spots.unavailableText' => ({required Object sources}) => 'Nessuna risposta da ${sources}.',
			'operation.spots.failedTitle' => 'Errore della fonte spot',
			'operation.spots.failedText' => ({required Object sources}) => 'Errore restituito da ${sources}.',
			'operation.spots.slideLogIt' => 'Metti a log',
			'operation.spots.slideIgnore' => 'Ignora',
			'operation.spots.slideRestore' => 'Ripristina',
			'operation.spots.logConflict.title' => 'Il pannello di logging è occupato',
			'operation.spots.logConflict.editingBody' => 'Stai modificando un contatto già a log. Mettere a log invece questo spot, o tornare indietro e finire la modifica?',
			'operation.spots.logConflict.composingBody' => 'Hai iniziato a inserire un contatto. Mettere a log invece questo spot, o tornare indietro e finire quello che stavi scrivendo?',
			'operation.spots.logConflict.goBack' => 'Torna indietro',
			'operation.spots.logConflict.clearAndLog' => 'Cancella e metti a log lo spot',
			'operation.import.integrationsTitle' => 'Integrazioni',
			'operation.import.integrationSettingsButton' => ({required Object title}) => 'Impostazioni di ${title}',
			'operation.import.manageIntegrationExtensions' => 'Gestisci le tue estensioni di Integrazione…',
			'operation.import.importAdifAction' => 'Importa QSO da ADIF',
			'operation.import.protocolStatusReceiving' => 'Ricezione dati',
			'operation.import.protocolStatusNoData' => 'Nessun dato ricevuto di recente',
			'operation.import.protocolBindError' => ({required Object error}) => 'Impossibile avviare l\'ascolto: ${error}',
			'operation.import.protocolPortShared' => 'Porta in uso da un\'altra app',
			'operation.import.captureFailed' => ({required Object error}) => 'Impossibile salvare i QSO in arrivo, nuovo tentativo in corso: ${error}',
			'operation.import.listenFor' => ({required Object program}) => 'Ascolta ${program}',
			'operation.import.listenerOffer' => ({required Object program}) => 'Installa la sua estensione per catturare i QSO che ${program} mette a log',
			'operation.import.heardSectionTitle' => 'In ascolto di QSO',
			'operation.import.senderThisComputer' => 'Questo computer',
			'operation.import.senderNetwork' => 'La rete',
			'operation.import.senderNothingHeard' => 'Ancora niente',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name} (${address})',
			'operation.import.thisDeviceNoAddress' => '(questo computer non è su nessuna rete)',
			'operation.import.senderApps' => ({required Object apps, required Object address}) => '${apps} su ${address}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => '${apps} su questo computer',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => '${apps} sulla rete',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} QSO aggiunto', other: '${count} QSO aggiunti', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} QSO in attesa', other: '${count} QSO in attesa', ), 
			'operation.import.senderAddToOperation' => 'Aggiungi all\'operazione',
			'operation.import.senderAddToChasing' => 'Aggiungi alla Caccia',
			'operation.import.senderStopAdding' => 'Smetti di aggiungere',
			'operation.import.stationMismatch' => ({required Object call}) => 'Messo a log come ${call}, non come la stazione di questa operazione',
			'operation.import.stationMismatchChasing' => ({required Object call}) => 'Messo a log come ${call}, non come la stazione di caccia',
			'operation.import.discardAction' => 'Scarta',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} nuovo QSO da ${programs}', other: '${count} nuovi QSO da ${programs}', ), 
			'operation.import.gapDialogTitle' => 'Includere le catture precedenti?',
			'operation.import.gapDialogBody' => ({required Object count}) => 'Altri ${count} QSO erano stati catturati in precedenza, prima di un\'interruzione nei dati. Includere anche quelli?',
			'operation.import.gapDialogRecentOnly' => 'Solo i recenti',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => 'Includi tutti i ${count}',
			'map.outlineIssue.link' => 'Problemi?',
			'map.outlineIssue.title' => 'Segnala un problema del contorno',
			'map.outlineIssue.reference' => 'Quale contorno',
			'map.outlineIssue.severity' => 'Quanto è grave?',
			'map.outlineIssue.minor' => 'Dettaglio minore',
			'map.outlineIssue.major' => 'Problema serio',
			'map.outlineIssue.explanation' => 'Cosa c\'è che non va?',
			'map.outlineIssue.explanationHint' => 'Cosa sbaglia il contorno, e dove',
			'map.outlineIssue.send' => 'Invia',
			'map.outlineIssue.sending' => 'Invio della segnalazione — grazie',
			'map.outlineIssue.copy' => 'Copia segnalazione',
			'map.outlineIssue.notSent' => 'Impossibile inviare la segnalazione',
			'map.outlineIssue.copied' => 'Segnalazione copiata',
			'map.outlineIssue.notCopied' => 'Impossibile copiare la segnalazione',
			'map.outlinesDisclaimer' => 'I contorni sono solo indicativi. Verifica sempre per conto tuo!',
			'map.outlinesCredit' => ({required Object sources}) => 'Contorni: ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => 'Confini: ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => 'Strutture: ${sources}',
			'map.fullCredits' => 'Crediti completi dei dati',
			'map.fewerCredits' => 'Meno crediti',
			'map.emptyState' => 'Ancora nessuna posizione dei QSO.\nI QSO con locatore, stato o paese appariranno qui.',
			'map.unavailable' => 'La mappa non è disponibile al momento.',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH: ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => 'Piatta',
			'map.globe' => 'Globo',
			'map.zoomIn' => 'Ingrandisci',
			'map.zoomOut' => 'Riduci',
			'map.resetNorth' => 'Riporta il nord in alto',
			'map.postcard.button' => 'Cartolina dell\'Operazione',
			'map.postcard.title' => ({required Object title}) => 'Cartolina per ${title}',
			'map.postcard.portrait' => 'Verticale',
			'map.postcard.landscape' => 'Orizzontale',
			'map.postcard.square' => 'Quadrata',
			'map.postcard.save' => 'Salva…',
			'map.postcard.download' => 'Scarica',
			'map.postcard.share' => 'Condividi',
			'map.postcard.copy' => 'Copia',
			'map.postcard.copied' => 'Copiata negli appunti',
			'map.postcard.saved' => ({required Object path}) => 'Salvata in ${path}',
			'map.postcard.downloaded' => ({required Object name}) => 'Scaricato ${name}',
			'map.postcard.savedMany' => ({required Object count, required Object path}) => 'Salvate ${count} immagini in ${path}',
			'map.postcard.savedFiles' => ({required Object names}) => 'Salvato: ${names}',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error} — ${names} erano già stati salvati',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${error} — la prima pagina era già stata salvata', other: '${error} — le prime ${count} pagine erano già state salvate', ), 
			'map.postcard.saveToPhotos' => 'Salva in Foto',
			'map.postcard.saveToGallery' => 'Salva nella Galleria',
			'map.postcard.saveToFiles' => 'Salva su File…',
			'map.postcard.savedToPhotos' => 'Salvata in Foto',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => 'Salvate ${count} immagini in Foto',
			'map.postcard.savedToGallery' => 'Salvata nella galleria',
			'map.postcard.savedManyToGallery' => ({required Object count}) => 'Salvate ${count} immagini nella galleria',
			'map.postcard.photosDenied' => 'L\'accesso a Foto è disattivato per questa app — consenti Aggiungi solo foto in Impostazioni',
			'map.postcard.photosRestricted' => 'L\'aggiunta a Foto è limitata su questo dispositivo, da Tempo di utilizzo o da un profilo del dispositivo',
			'map.postcard.downloadedMany' => ({required Object count}) => 'Scaricamento di ${count} immagini — consentilo se il browser lo chiede',
			'map.postcard.mapLeftOut' => 'La mappa non si è caricata, quindi è stata omessa',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome} — la mappa non si è caricata, quindi è stata omessa',
			'map.postcard.continued' => ({required Object title}) => '${title} (continua)',
			'map.postcard.previousPage' => 'Pagina precedente',
			'map.postcard.nextPage' => 'Pagina successiva',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => 'Pagina ${page} di ${count}',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} Q', other: '${count} Qs', ), 
			'map.postcard.options' => 'Opzioni Cartolina',
			'map.postcard.bandLegend' => 'Mostra la legenda delle bande',
			'map.postcard.grayline' => 'Mostra la grayline',
			'map.postcard.sectionsAndOrder' => 'Sezioni del Riepilogo e Ordine',
			'map.postcard.sectionDays' => 'Ogni giorno',
			'map.postcard.reset' => 'Ripristina',
			'map.postcard.failed' => ({required Object error}) => 'Impossibile creare la cartolina: ${error}',
			'map.postcard.mapNotReady' => 'La mappa non ha finito di caricarsi. Controlla la connessione e riprova.',
			'map.postcard.saveFailed' => ({required Object error}) => 'Impossibile salvare la cartolina: ${error}',
			'map.postcard.copyFailed' => 'Gli appunti non hanno accettato l\'immagine. Riprova.',
			'map.postcard.shareFailed' => 'Impossibile condividere la cartolina. Riprova.',
			'map.postcard.fileName' => 'cartolina',
			'mapsView.title' => 'Mappe',
			'mapsView.searchHint' => 'Cerca parchi, vette e altro',
			'mapsView.activities' => 'Attività',
			'mapsView.layers' => 'Livelli',
			'mapsView.baseMap' => 'Mappa di base',
			'mapsView.satellite' => 'Satellite (Esri)',
			'mapsView.facilities' => 'Strutture dei parchi',
			'mapsView.boundaries' => 'Confini',
			'mapsView.currentLocation' => 'Posizione attuale',
			'mapsView.noMatches' => ({required Object text}) => 'Nessun risultato per “${text}”',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} Referenza a ${where}', other: '${count} Referenze a ${where}', ), 
			'mapsView.startOperation' => 'Inizia un\'operazione con queste referenze',
			'activitiesView.title' => 'Attività',
			'activitiesView.activitiesCountZero' => 'Nessuna Attività Selezionata',
			'activitiesView.activitiesCountOne' => '1 Attività',
			'activitiesView.activitiesCountOther' => ({required Object count}) => '${count} Attività',
			'activitiesView.empty' => 'Ancora nessuna attività — usa Suggerimenti & Ricerca qui sotto per aggiungerne una',
			'activitiesView.removeActivity' => 'Rimuovi',
			'activitiesView.openReferenceLink' => ({required Object name}) => 'Apri ${name}',
			'activitiesView.editActivity' => 'Modifica attività',
			'activitiesView.chooseLocation' => 'Scegli in quale delle sue posizioni ti trovi',
			'activitiesView.changeLocation' => ({required Object location}) => 'In ${location}. Cambia posizione',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${location} (su ${count} posizione)', other: '${location} (su ${count} posizioni)', ), 
			'activitiesView.manageExtensions' => 'Gestisci Estensioni',
			'activitiesView.manage' => 'Gestisci',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'Tipi di Attività: ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'Tipi di Attività: ${first} e ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'Tipi di Attività: ${first}, ${second} e ${more} altri',
			'activitiesView.reference' => 'Referenza',
			'activitiesView.invalidReference' => 'Non valida',
			'activitiesView.duplicateReference' => 'Già aggiunta',
			'activitiesView.gpsOrReference.title' => 'Quale posizione dobbiamo usare?',
			'activitiesView.gpsOrReference.body' => ({required Object distance, required Object ref}) => 'La tua posizione GPS è a ${distance} da ${ref}',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object distance, required Object other}) => '${ref} è a ${distance} da ${other}',
			'activitiesView.gpsOrReference.gps' => 'Posizione GPS',
			'activitiesView.gpsOrReference.currentGps' => 'Posizione GPS attuale',
			'activitiesView.gpsOrReference.liveGps' => 'Posizione GPS in tempo reale',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => '${grid} adesso — si aggiorna ogni 5 minuti',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'Impossibile cambiare la posizione GPS in tempo reale',
			'activitiesView.searchHint' => 'Cerca per nome, referenza o altro…',
			'activitiesView.noSuggestions' => 'Nessun risultato',
			'activitiesView.noSuggestionsHint' => 'Cerca sopra per nome o numero di referenza',
			'activitiesView.noSuggestionsExample' => '(per esempio \'trail\' o \'4556\')',
			'activitiesView.allOptions' => 'Tipi di Attività',
			'activitiesView.determiningLocation' => 'Rilevamento della posizione attuale…\nIn attesa del fix GPS per trovare le referenze nei dintorni',
			'activitiesView.locationUnavailableTitle' => 'Dati di posizione non disponibili',
			'activitiesView.locationDeniedTitle' => 'Autorizzazione alla posizione negata',
			'activitiesView.locationBlockedTitle' => 'Autorizzazione alla posizione bloccata',
			'activitiesView.noNearbyReason' => 'Impossibile determinare le referenze nei dintorni',
			'activitiesView.locationManualHint' => ({required Object icon}) => 'Tocca ${icon} per inserire manualmente la tua posizione,\no cerca semplicemente le referenze per nome',
			'activitiesView.locationGrantAction' => 'Consenti l\'accesso alla posizione',
			'activitiesView.locationSettingsAction' => 'Apri Impostazioni',
			'activitiesView.locationSettingsUnavailable' => 'Consenti l\'accesso alla posizione nelle impostazioni di sistema',
			'activitiesView.locationGrantRefused' => 'Ancora nessuna posizione — il sistema ha detto di nuovo no',
			'activitiesView.searchUnavailableTitle' => 'Ricerca attività non disponibile',
			'activitiesView.searchUnavailableReason' => 'Un\'estensione di attività non è riuscita a rispondere alla ricerca. Riprova tra un momento.',
			'activitiesView.emptySheet' => 'Usa suggerimenti & ricerca qui sotto per aggiungerne una',
			'activitiesView.exports' => 'Esportazioni',
			'activitiesView.exportLogs' => 'Esporta Log',
			'activitiesView.tools' => 'Strumenti',
			'activitiesView.toolsTitle' => 'Strumenti dell\'Operazione',
			'activitiesView.operationDetails' => 'Dettagli dell\'Operazione',
			'activitiesView.share' => 'Condividi',
			'activitiesView.shareOperation' => 'Condividi Operazione…',
			'activitiesView.sharingOperation' => 'Condivisione…',
			'activitiesView.sharedOperation' => 'Operazione Condivisa',
			'activitiesView.operatorTitle' => 'Operatore',
			'activitiesView.joinCode' => 'Codice di Invito',
			'activitiesView.joinCodeHint' => 'Altri possono unirsi a questa operazione usando questo codice',
			'activitiesView.joinCodeNotSynced' => 'Non ancora sincronizzato',
			'activitiesView.joinCodeWaiting' => 'Il codice arriva quando questo dispositivo si sincronizza.',
			'activitiesView.newJoinCode' => 'Nuovo Codice',
			'activitiesView.copyJoinCode' => 'Copia codice',
			'activitiesView.copiedJoinCode' => 'Codice di invito copiato',
			'activitiesView.sharingAutoAdmit' => 'Accetta tutte le nuove richieste come “visualizzatore”',
			'activitiesView.sharingAutoAdmitOn' => 'Chiunque abbia il codice di invito viene aggiunto come “visualizzatore”, senza chiedere',
			'activitiesView.sharingAutoAdmitOff' => 'Ogni membro deve essere approvato manualmente',
			'activitiesView.shareFailed' => 'Impossibile condividere questa operazione',
			'activitiesView.sharingRequests' => 'Richieste',
			'activitiesView.sharingMembers' => 'Membri',
			'activitiesView.sharingRemoved' => 'Rimossi',
			'activitiesView.sharingDevice' => ({required Object id}) => 'Dispositivo #${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'Dispositivo #${id} - ${name}',
			'activitiesView.sharingViewer' => 'Visualizzatore',
			'activitiesView.sharingLogger' => 'Logger',
			'activitiesView.sharingEditor' => 'Editor',
			'activitiesView.sharingManager' => 'Gestore',
			'activitiesView.sharingDecline' => 'Rifiuta',
			'activitiesView.sharingRemove' => 'Rimuovi',
			'activitiesView.sharingLetBackIn' => 'Riammetti',
			'activitiesView.sharingRefusedTitle' => 'Membro non cambiato',
			'activitiesView.sharingRefusedText' => 'Un\'altra decisione su questo membro è arrivata prima.',
			'activitiesView.archive' => 'Archivia',
			'activitiesView.deleteOperation' => 'Elimina Operazione',
			'activitiesView.undeleteOperation' => 'Ripristina Operazione',
			'activitiesView.alreadySelected' => 'Già selezionata',
			'activitiesView.selected' => 'Selezionata',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} di ${count}',
			'activitiesView.previousPick' => 'Risultato precedente',
			'activitiesView.nextPick' => 'Risultato successivo',
			'activitiesView.retiredReference' => 'Ritirata',
			'activitiesView.enableExtension' => ({required Object name}) => 'Abilita ${name}',
			'activitiesView.enableExtensionHint' => 'Questa estensione corrisponde alla ricerca, ma al momento non è abilitata',
			'activitiesView.enableExtensionForRefHint' => 'Questa estensione gestisce una delle referenze di questa operazione, ma al momento non è abilitata',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} non è in esecuzione',
			'activitiesView.extensionNotRunningHint' => 'Questa estensione è stata disabilitata, apri Impostazioni Estensioni per maggiori informazioni',
			'activitiesView.installExtension' => ({required Object name}) => 'Installa ${name}',
			'activitiesView.installExtensionHint' => 'Questa estensione corrisponde alla ricerca, ma non è installata',
			'activitiesView.onlyCatalogMatches' => 'Nessun risultato\nAlcune estensioni nel catalogo potrebbero avere risultati.\nInstallale in Tipi di Attività qui sotto.',
			'activitiesView.setupUnavailable' => 'Impossibile caricare la configurazione di questa attività — riprova da Gestisci',
			'activitiesView.controlsUnavailableTitle' => 'Controlli delle attività non disponibili',
			'activitiesView.controlsUnavailableReason' => 'Le tue referenze sono al sicuro, ma al momento non è possibile modificarle.',
			'activitiesView.controlsUnavailableRetry' => 'Riprova',
			'activitiesView.onlyDisabledMatches' => 'Nessun risultato\nAlcune estensioni disponibili potrebbero avere risultati.\nAbilitale in Tipi di Attività qui sotto.',
			'activitiesView.onlyNotRunningMatches' => 'Nessun risultato\nAlcune estensioni che potrebbero avere risultati non sono in esecuzione.\nVedi Tipi di Attività qui sotto.',
			'activitiesView.mapToggle' => 'Mappa',
			'activitiesView.searchToggle' => 'Cerca',
			'activitiesView.addToOperation' => 'Aggiungi all\'Operazione',
			'activitiesView.addToOperationShort' => 'Aggiungi all\'Op.',
			'activitiesView.mapEmptyState' => 'Nessun risultato da mostrare sulla mappa',
			'activitiesView.mapEmptyStateHint' => 'Torna all\'elenco, o cerca qualcos\'altro',
			'activitiesView.integrations' => 'Integrazioni',
			'loggingControls.timeUtc' => 'Ora (UTC)',
			'loggingControls.timeInvalid' => 'Ora non valida: scrivila come 0802 o 08:02',
			'loggingControls.dateInvalid' => 'Data non valida: scrivila come 2026-12-12 o 20261212',
			'loggingControls.date' => 'Data',
			'loggingControls.now' => 'Adesso',
			'loggingControls.manualTimeSettings' => 'Ora Manuale',
			'loggingControls.manualTimeIncrement' => 'Incremento per QSO',
			'loggingControls.manualTimeIncrementNone' => 'Nessuno',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} minuto', other: '${count} minuti', ), 
			'loggingControls.frequency' => 'Frequenza',
			'loggingControls.mode' => 'Modo',
			'loggingControls.theirCall' => 'Nominativo',
			'loggingControls.noteField' => 'Nota',
			'loggingControls.todoField' => 'Da fare',
			'loggingControls.sent' => 'Inviato',
			'loggingControls.rcvd' => 'Ricev',
			'loggingControls.more' => 'Altro',
			'loggingControls.revert' => 'Ripristina',
			'loggingControls.undoDelete' => 'Annulla eliminazione',
			'loggingControls.restore' => 'Ripristina',
			'loggingControls.wipe' => 'Cancella',
			'loggingControls.undo' => 'Annulla',
			'loggingControls.pendingDeleteTapWarning' => 'Tocca ancora una volta il cestino per eliminare questo QSO',
			'loggingControls.pendingDeleteClickWarning' => 'Fai clic ancora una volta sul cestino per eliminare questo QSO',
			'loggingControls.deletedQsoWarning' => 'QSO eliminato',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'Tocca ancora una volta il cestino per eliminare questo ${kind}',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'Fai clic ancora una volta sul cestino per eliminare questo ${kind}',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => '${kind} eliminato',
			'loggingControls.timeControl' => 'Ora',
			'loggingControls.radioControl' => 'Radio',
			'loggingControls.powerControl' => 'Potenza',
			'loggingControls.notesControl' => 'Note',
			'loggingControls.operatorControl' => 'Operatore',
			'loggingControls.operatorField' => 'Operatore',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} nominativo', other: '${count} nominativi', ), 
			'loggingControls.editStationCalls' => 'Modifica elenco',
			'loggingControls.stationCallsTitle' => 'Nominativi di Stazione',
			'loggingControls.stationCallsHint' => 'I nominativi aggiunti qui valgono dal prossimo contatto in poi. Un nominativo rimosso qui mantiene i contatti già messi a log con esso.',
			'loggingControls.stationCallsAdd' => 'Aggiungi un nominativo',
			'loggingControls.stationCallsAddButton' => 'Aggiungi',
			'loggingControls.stationCallsRemove' => ({required Object call}) => 'Rimuovi ${call}',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'Impossibile cambiare l\'operatore o i nominativi di stazione: ${error}',
			'loggingControls.power' => 'Potenza',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'Controlli di Logging',
			'loggingControls.spottingControl' => 'Spotting',
			'loggingControls.spottingSelfControl' => 'Auto-spot',
			'loggingControls.spotSelfAt' => ({required Object freq}) => 'Auto-spot a ${freq}',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => 'Spot ${call} a ${freq}',
			'loggingControls.spotTooLate' => ({required Object call}) => 'Troppo tardi per spottare ${call}',
			'loggingControls.spotNoFreq' => 'Prima imposta una frequenza per lo spot',
			'loggingControls.selfSpotDisabled' => 'Auto-spot disabilitato',
			'loggingControls.spotComment' => 'Commento',
			'loggingControls.spottingAutoControl' => 'Re-spot automatico',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => 'Re-invia uno spot ogni ${minutes} min',
			'loggingControls.spotAutoNext' => ({required Object time}) => 'Auto tra ${time}. Fermare?',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => 'Auto tra ${minutes}m',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => 'Auto tra ${seconds}s',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => 'Auto tra ${seconds}',
			'loggingControls.spotAutoNotStarted' => 'Re-spot automatico non avviato: lo spot non è andato a buon fine',
			'loggingControls.spotAutoMoved' => 'Re-spot automatico non avviato: la frequenza è cambiata durante lo spot',
			'loggingControls.spotAutoStopped' => 'Re-spot automatico fermato',
			'loggingControls.spotAutoLeftFreq' => 'Re-spot automatico fermato: la frequenza è cambiata',
			'loggingControls.spotAutoNoFreq' => 'Re-spot automatico fermato: la radio non indica alcuna frequenza',
			'loggingControls.spotBusy' => 'Invio di un altro spot ancora in corso',
			'loggingControls.bandOrFreqRequired' => 'Imposta una frequenza o una banda prima di mettere a log',
			'loggingControls.modeRequired' => 'Scegli un modo prima di mettere a log',
			'loggingControls.localSpotNeedsFrequency' => 'Uno spot locale richiede una frequenza',
			'loggingControls.localSpotNeedsLiveTime' => 'Gli spots locali si fanno solo con l\'ora in tempo reale',
			'loggingControls.localSpotsOff' => 'Gli spots locali sono disattivati in Impostazioni › Spotting',
			'loggingControls.incompleteExchange' => ({required Object fields}) => 'Compila ${fields}, o metti un ? dove non hai copiato',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => 'Compila ${fields}, o metti un ? dove non hai copiato. Shift+Invio lo mette a log così com\'è',
			'loggingControls.missingBand' => 'Nessuna Banda',
			'loggingControls.missingMode' => 'Nessun Modo',
			'loggingControls.saveFailed' => ({required Object error}) => 'Impossibile salvare: ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => 'Impossibile eliminare: ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call} non messo a log. ${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call} non messo a log',
			'loggingControls.slideNoCall' => 'Spot non messo a log: non ha un nominativo',
			'loggingControls.slideEditOpen' => 'Un contatto è aperto in modifica',
			'loggingControls.slideEntryInProgress' => 'Il pannello di logging ha un inserimento in corso',
			'loggingControls.info.noQsos' => 'Ancora nessun QSO… andiamo in aria!',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSO',
			'loggingControls.info.qsosInTime' => ({required Object count, required Object time}) => '${count} in ${time}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/h',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} in pausa, ${active} attivo)',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/giorno',
			'loggingControls.info.sinceLast' => ({required Object time}) => '${time} dall\'ultimo',
			'loggingControls.info.ratePer10' => ({required Object rate}) => '${rate} Q/h per gli ultimi 10',
			'loggingControls.info.ratePer100' => ({required Object rate}) => '${rate} Q/h per gli ultimi 100',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '${distance} verso',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) verso',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) verso',
			'loggingControls.info.distanceAway' => ({required Object distance}) => '${distance} distante',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) distante',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) distante',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer}: ${notice}',
			'loggingControls.info.noticeDupe' => 'Duplicato!',
			'loggingControls.info.noticeNewBand' => 'Nuova Banda',
			'loggingControls.info.noticeNewMode' => 'Nuovo Modo',
			'loggingControls.info.noticeNewDXCC' => 'Nuovo DXCC',
			'loggingControls.info.noticeNewState' => 'Nuovo Stato',
			'loggingControls.info.noticeNewProvince' => 'Nuova Provincia',
			'loggingControls.info.noticeNewDay' => 'Nuovo Giorno',
			'loggingControls.info.noticeNewRef' => 'Nuova Ref',
			'loggingControls.info.noticeNewMult' => 'Nuovo Molt',
			'loggingControls.info.noticeNewZone' => 'Nuova Zona',
			'loggingControls.info.noticeInvalidMode' => 'Modo Errato',
			'loggingControls.info.noticeInvalidBand' => 'Banda Errata',
			'loggingControls.info.noticeInvalidCategory' => 'Non Lavorabile',
			'loggingControls.info.noticeOverTime' => 'Tempo Scaduto',
			'loggingControls.info.noticeWorkedBefore' => 'Già Lavorato',
			'loggingControls.info.noticeNewPark' => 'Nuovo Parco',
			'loggingControls.info.noticeNewSection' => 'Nuova Sezione',
			'loggingControls.info.noticeBonusStation' => 'Stazione Bonus!',
			'loggingControls.info.noticeMissingExchange' => 'Nessuno Scambio',
			'loggingControls.info.noticeInvalidExchange' => 'Scambio Errato',
			'loggingControls.info.noticeUnknownEvent' => 'Evento Sconosciuto',
			'loggingControls.info.noticeIncompleteCall' => 'Nominativo Incompleto — Non Conteggiato',
			'loggingControls.info.noticeOurGrid' => 'Imposta il Nostro Locatore',
			'loggingControls.info.noticeRareCounty' => 'Contea Rara!',
			'loggingControls.info.noticeOurLocation' => 'Imposta la Nostra Contea',
			'loggingControls.info.noticeShortGrid' => 'Locatore Troppo Corto',
			'formChrome.untitled' => '(senza titolo)',
			'formChrome.showMore' => 'Mostra altro',
			'formChrome.showAll' => 'Mostra tutto',
			'formChrome.showFewer' => 'Mostra meno',
			'formChrome.defaults' => 'Predefiniti',
			'formChrome.search' => 'Cerca',
			'formChrome.clear' => 'Cancella',
			'formChrome.openPage' => 'Apri pagina',
			'formChrome.connected' => 'Connesso',
			'formChrome.notConnected' => 'Non Connesso',
			'formChrome.manage' => 'Gestisci',
			'formChrome.connect' => 'Connetti',
			'formChrome.formTitle' => 'Modulo',
			'formChrome.addItem' => ({required Object label}) => 'Aggiungi ${label}',
			'formChrome.editItem' => ({required Object label}) => 'Modifica ${label}',
			'formChrome.multiselectStatus' => ({required Object shown, required Object total, required Object selected}) => '${shown} di ${total} visualizzati (${selected} selezionati)',
			'formChrome.validationError' => ({required Object error}) => 'Errore di validazione: ${error}',
			'formChrome.transformationError' => ({required Object error}) => 'Errore di trasformazione: ${error}',
			'formChrome.notANumber' => 'Non è un numero',
			'formChrome.actionError' => ({required Object error}) => 'Errore: ${error}',
			'formChrome.removeItem' => 'Elimina',
			'formChrome.deleteItemTitle' => ({required Object name}) => 'Eliminare ${name}?',
			'formChrome.storageUnavailable' => 'Credenziali non disponibili',
			'formChrome.notSaved' => 'Non salvato: impossibile memorizzare questa modifica',
			'qsoEditForm.title' => 'Modifica QSO',
			'qsoEditForm.operatorCall' => 'Operatore',
			'qsoEditForm.position' => 'Postazione',
			'qsoEditForm.ourGrid' => 'Nostro locatore',
			'qsoEditForm.theirName' => 'Nome',
			'qsoEditForm.theirGrid' => 'Locatore',
			'qsoEditForm.theirState' => 'Stato',
			'qsoEditForm.band' => 'Banda',
			'qsoEditForm.notes' => 'Note',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => 'Le loro informazioni',
			'qsoEditForm.sectionOur' => 'Le nostre informazioni',
			'qsoEditForm.sectionNotes' => 'Note',
			'qsoEditForm.theirCity' => 'Città',
			'qsoEditForm.theirCounty' => 'Contea',
			'qsoEditForm.theirEntity' => 'Entità',
			'qsoEditForm.theirCqZone' => 'Zona CQ',
			'qsoEditForm.theirItuZone' => 'Zona ITU',
			'qsoEditForm.theirArrlSection' => 'Sezione ARRL',
			'qsoEditForm.theirLat' => 'Latitudine',
			'qsoEditForm.theirLon' => 'Longitudine',
			'qsoEditForm.theirPower' => 'Loro potenza',
			'qsoList.empty' => 'Ancora nessun QSO — lavora qualcuno!',
			'qsoList.bandOrModeWarning' => 'Per favore assicurati che banda e modo siano corretti',
			'qsoList.today' => 'Oggi',
			'qsoList.yesterday' => 'Ieri',
			'qsoList.tomorrow' => 'Domani',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'Trova nel Log (${shortcut})',
			'qsoList.find.menuItemNoShortcut' => 'Trova nel Log',
			'qsoList.find.hint' => 'Numero QSO o nominativo',
			'qsoList.find.noMatches' => 'Nessun risultato',
			'qsoList.find.noOperationQsos' => 'Nessun QSO in questa operazione',
			'qsoList.find.noPeriodQsos' => 'Nessun QSO in questo periodo',
			'qsoList.find.outsideQsosOne' => '1 QSO fuori da questa operazione',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => '${count} QSO fuori da questa operazione',
			'qsoList.find.pastQsosOne' => '1 QSO precedente',
			'qsoList.find.pastQsosOther' => ({required Object count}) => '${count} QSO precedenti',
			'loggingPanel.stats' => 'Statistiche dell\'Operazione',
			'loggingPanel.scoring' => 'Punteggio',
			'loggingPanel.duplicates' => 'Duplicati',
			'fyi.swrAlert' => ({required Object swr}) => 'ROS alto ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'ROS ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => 'Re-spot tra ${seconds} s',
			'fyi.spottedBy' => ({required Object spotter}) => 'Spottato da ${spotter}',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => 'Spottato da ${spotter} su ${freq}',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => 'Mostra Immagine',
			'callInfo.loadPhotoFrom' => ({required Object host}) => 'Carica foto da ${host}',
			'callInfo.imageUnavailable' => 'Foto non disponibile',
			'callInfo.photo' => 'Foto',
			'callInfo.notes' => 'Note',
			'callInfo.distanceTo' => ({required Object distance}) => '${distance} verso',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) verso',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) verso',
			'callInfo.distanceAway' => ({required Object distance}) => '${distance} distante',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) distante',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) distante',
			'callInfo.awayPortable' => 'Portatile',
			'callInfo.awayMobile' => 'Mobile',
			'callInfo.awayMaritimeMobile' => 'Mobile Marittimo',
			'callInfo.awayAeronauticalMobile' => 'Mobile Aeronautico',
			'callInfo.awayParachuteMobile' => 'Mobile in Paracadute',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place} (${away})',
			'callInfo.thisOpCountOne' => '1 QSO in questa operazione',
			'callInfo.thisOpCountOther' => ({required Object count}) => '${count} QSO in questa operazione',
			'callInfo.otherOpsCountOne' => '1 QSO in altre operazioni',
			'callInfo.otherOpsCountOther' => ({required Object count}) => '${count} QSO in altre operazioni',
			'callInfo.andMore' => ({required Object count}) => '… e ${count} altri',
			'callInfo.withCall' => ({required Object call}) => 'con ${call}',
			'callInfo.fromOperation' => ({required Object where}) => 'da ${where}',
			'callInfo.history.last7days' => ({required Object n}) => '${n} negli ultimi 7 giorni',
			'callInfo.history.today' => ({required Object n}) => '${n} oggi',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} QSO', other: '${n} QSO', ), 
			'settings.title' => 'Impostazioni',
			'settings.language' => 'Lingua',
			'settings.languageSystem' => ({required Object language}) => 'Segui le impostazioni di sistema (${language})',
			'settings.theme.title' => 'Modalità Tema',
			'settings.theme.system' => 'Segui le impostazioni di sistema',
			'settings.theme.light' => 'Chiaro',
			'settings.theme.dark' => 'Scuro',
			'settings.themeDescription.system' => 'Segue le impostazioni di sistema',
			'settings.themeDescription.light' => 'Sempre in Modalità Chiara',
			'settings.themeDescription.dark' => 'Sempre in Modalità Scura',
			'settings.fontScale' => 'Dimensione del Carattere',
			'settings.fontScaleOpts.smallestMinusMinus' => 'Più Piccolo--',
			'settings.fontScaleOpts.smallestMinus' => 'Più Piccolo-',
			'settings.fontScaleOpts.smallest' => 'Più Piccolo',
			'settings.fontScaleOpts.smaller' => 'Piccolo',
			'settings.fontScaleOpts.normal' => 'Normale',
			'settings.fontScaleOpts.larger' => 'Grande',
			'settings.fontScaleOpts.largest' => 'Più Grande',
			'settings.fontScaleOpts.largestPlus' => 'Più Grande+',
			'settings.fontScaleOpts.largestPlusPlus' => 'Più Grande++',
			'settings.keepDeviceAwake.title' => 'Mantieni il Dispositivo Attivo',
			'settings.keepDeviceAwake.descriptionOn' => 'Resta attivo mentre sei nella vista di logging o è in corso una sincronizzazione',
			'settings.keepDeviceAwake.descriptionOff' => 'Va in standby come al solito',
			'settings.layoutDensity' => 'Densità del Layout',
			'settings.layoutDensityOpts.auto' => 'Automatica',
			'settings.layoutDensityOpts.densest' => 'Più Densa',
			'settings.layoutDensityOpts.dense' => 'Densa',
			'settings.layoutDensityOpts.normal' => 'Normale',
			'settings.layoutDensityOpts.sparse' => 'Ampia',
			'settings.layoutDensityOpts.sparsest' => 'Più Ampia',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'la finestra è troppo bassa, viene usata ${effective}',
			'settings.layoutDensityAtLimit' => 'al limite',
			'settings.distanceUnits' => 'Unità di Distanza',
			'settings.distanceUnitsOpts.kilometers' => 'Chilometri',
			'settings.distanceUnitsOpts.miles' => 'Miglia',
			'settings.userInterface' => 'Interfaccia Utente',
			'settings.logging.title' => 'Logging',
			'settings.logging.leftieMode.title' => 'Modalità Mancina',
			'settings.logging.leftieMode.descriptionOn' => 'Usa la disposizione per mancini',
			'settings.logging.leftieMode.descriptionOff' => 'Usa la disposizione per destrorsi',
			'settings.logging.countryFlags.title' => 'Bandiere dei Paesi',
			'settings.logging.countryFlags.dx' => 'Mostra solo per i contatti DX',
			'settings.logging.countryFlags.all' => 'Mostra le bandiere per tutti i contatti',
			'settings.logging.countryFlags.none' => 'Non mostrare alcuna bandiera',
			'settings.logging.countryFlagsDescription.dx' => 'Mostra le bandiere solo per i contatti DX',
			'settings.logging.countryFlagsDescription.all' => 'Mostra le bandiere per tutti i contatti',
			'settings.logging.countryFlagsDescription.none' => 'Non mostra alcuna bandiera',
			'settings.logging.suggestDefaultOperator.title' => 'Suggerisci Operatore',
			'settings.logging.suggestDefaultOperator.descriptionOn' => 'Propone il tuo nominativo come operatore quando un\'operazione usa un nominativo di stazione diverso',
			'settings.logging.suggestDefaultOperator.descriptionOff' => 'Lascia vuoto l\'operatore se non lo compili tu',
			'settings.logging.showBearing.title' => 'Mostra Direzione',
			'settings.logging.showBearing.descriptionOn' => 'Mostra la direzione stimata verso la stazione',
			'settings.logging.showBearing.descriptionOff' => 'Non mostra informazioni sulla direzione',
			'settings.logging.showReverseBearing.title' => 'Mostra anche la direzione inversa',
			'settings.logging.showReverseBearing.descriptionOn' => 'Mostra anche la direzione dalla stazione, come "45° / 225°"',
			'settings.logging.showReverseBearing.descriptionOff' => 'Mostra solo la direzione verso la stazione',
			'settings.logging.swapLoggingFields.title' => 'Scambia i campi di logging',
			'settings.logging.swapLoggingFields.oursFirst' => 'Prima i nostri',
			'settings.logging.swapLoggingFields.theirsFirst' => 'Prima i loro',
			'settings.logging.swapLoggingFields.byStyle' => 'In base a Run / S&P',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => 'Mostra sempre prima i nostri campi',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => 'Mostra sempre prima i loro campi',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => 'Mostra prima i loro campi durante il search and pounce',
			'settings.logging.trackOpStyle.title' => 'Tieni traccia degli stili operativi run / S&P',
			'settings.logging.trackOpStyle.never' => 'Mai',
			'settings.logging.trackOpStyle.keyer' => 'Quando usi un Keyer',
			'settings.logging.trackOpStyle.always' => 'Sempre',
			'settings.logging.trackOpStyleDescription.never' => 'Non tiene traccia se sei in run o in search and pounce',
			'settings.logging.trackOpStyleDescription.keyer' => 'Tiene traccia da quando invii un messaggio con il keyer, o scegli tu Run o S&P, in un\'operazione',
			'settings.logging.trackOpStyleDescription.always' => 'Tiene traccia se sei in run o in search and pounce, e lo annota in ogni contatto',
			'settings.logging.alwaysShowStyle.title' => 'Mostra sempre l\'indicatore Run/S&P',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'Mostra l\'indicatore in run o in S&P',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'Mostra l\'indicatore solo in run',
			'settings.logging.autoAdvanceFields.title' => 'Avanzamento Automatico dei Campi',
			'settings.logging.autoAdvanceFields.description' => 'Avanza automaticamente quando il valore è completo, solo per alcuni campi (contrassegnati con *)',
			'settings.logging.defaultReport.title' => 'Rapporto predefinito — Fonia',
			'settings.logging.defaultReport.description' => 'Usato quando Inviato o Ricev resta vuoto in SSB, FM o AM',
			'settings.logging.defaultReportCW.title' => 'Rapporto predefinito — CW e digitali',
			'settings.logging.defaultReportCW.description' => 'Usato quando Inviato o Ricev resta vuoto in CW, RTTY e altri modi digitali',
			'settings.logging.invalidReport' => ({required Object example}) => 'Rapporto incompleto: scrivilo in cifre, come ${example}',
			'settings.logging.defaultReportFT8.title' => 'Rapporto predefinito — FT8 e modi per segnali deboli',
			'settings.logging.defaultReportFT8.description' => 'Usato quando Inviato o Ricev resta vuoto in FT8, FT4, JS8, Q65 e nei modi JT',
			'settings.logging.numbersRow.title' => 'Riga Numerata',
			'settings.logging.numbersRow.description' => 'Mostra una riga di tasti numerici sopra la tastiera durante il logging',
			'settings.logging.numbersRowExtra.title' => 'Tasto barra e punto',
			'settings.logging.numbersRowExtra.description' => 'Aggiunge un tasto contestuale: “/” per i nominativi, “.” per i numeri',
			'settings.logging.numbersRowVibrate.title' => 'Vibra alla pressione dei tasti',
			'settings.logging.numbersRowVibrate.description' => 'Feedback aptico quando tocchi un tasto numerico',
			'settings.logging.bands' => 'Bande Preferite',
			'settings.logging.modes' => 'Modi Preferiti',
			'settings.catServer.title' => 'Server CAT',
			'settings.catServer.description' => 'Consente ad altre app (WSJT-X, logger, ecc.) di controllare la radio tramite Ham2K Power Logger.',
			'settings.catServer.protocol' => 'Protocollo',
			'settings.catServer.protocolOpts.off' => 'Disabilitato',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'Porta',
			'settings.catServer.openAccess' => 'Accesso aperto',
			'settings.catServer.openAccessOn' => 'Qualsiasi computer sulla rete locale può connettersi.',
			'settings.catServer.openAccessOff' => 'Solo le app su questo computer possono connettersi.',
			'settings.catServer.allowTransmit' => 'Consenti alle app di trasmettere',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'Le app possono attivare il PTT della radio, per un massimo di ${minutes} minuti alla volta.',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'Le app su qualsiasi computer della rete locale possono attivare il PTT della radio, per un massimo di ${minutes} minuti alla volta.',
			'settings.catServer.allowTransmitOff' => 'Le app non possono attivare il PTT della radio. Usa il VOX o la loro configurazione del PTT.',
			'settings.catServer.allowTransmitUnsupported' => 'Ham2K Power Logger non può attivare il PTT della radio del VFO Principale, quindi le app non possono trasmettere attraverso di essa.',
			'settings.catServer.off' => 'Disattivato.',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}, avvio…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol} sulla porta ${port}. Client connessi: ${clients}.',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol} sulla porta ${port}, ma non è connessa nessuna radio del VFO Principale.',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol} non può mettersi in ascolto sulla porta ${port}: ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol} non può mettersi in ascolto sulla porta ${port}: un altro programma la sta usando, spesso ${protocol} stesso. Chiudi quel programma o scegli un\'altra porta.',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol} non può mettersi in ascolto sulla porta ${port}: questo computer non lo consente. Scegli una porta superiore a 1024.',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol} non è più in ascolto sulla porta ${port}. Nuovo tentativo…',
			'settings.cluster.title' => 'DX Cluster',
			'settings.cluster.description' => 'Il server su cui le estensioni pubblicano gli spots e da cui li leggono, accedendo come operatore.',
			'settings.cluster.connect' => 'Connetti al cluster',
			'settings.cluster.connectOn' => 'Le estensioni si connettono al cluster quando ne hanno bisogno',
			'settings.cluster.connectOff' => 'Niente si connette al cluster',
			'settings.cluster.nodeFilters' => 'Imposta i filtri sul cluster',
			'settings.cluster.nodeFiltersOn' => 'Le estensioni restringono ciò che il cluster ti invia, anche per gli altri tuoi programmi per il cluster',
			'settings.cluster.nodeFiltersOff' => 'Il cluster invia tutto ciò che i suoi filtri per il tuo nominativo lasciano passare',
			'settings.cluster.console' => 'Mostra Console',
			'settings.cluster.consoleDescription' => 'Ciò che il cluster invia, e un posto dove digitare comandi',
			'settings.cluster.consoleTitle' => 'Console del Cluster',
			'settings.cluster.consoleConnect' => 'Connetti',
			'settings.cluster.consoleDisconnect' => 'Disconnetti',
			'settings.cluster.consoleCommand' => 'Comando',
			'settings.cluster.consoleEmpty' => 'Ancora niente. Connettiti, o aspetta che un\'estensione usi il cluster.',
			'settings.cluster.consoleRetry' => ({required Object command}) => 'Nuovo invio: ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => 'Non inviato: ${command} (${reason})',
			'settings.cluster.server' => 'Server del Cluster',
			'settings.cluster.selectServer' => 'Seleziona Server',
			'settings.cluster.serverOther' => 'Altro',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'Ancora nessun host inserito, quindi gli spots vanno a ${node}',
			'settings.cluster.customHost' => 'Server',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'Porta',
			'settings.cluster.password' => 'Password',
			'settings.cluster.passwordDescription' => 'Solo se necessaria',
			'settings.cluster.passwordStored' => ({required Object node}) => 'Password memorizzata per ${node}',
			'settings.cluster.scrollback' => 'Righe conservate',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} righe',
			'settings.cluster.connection' => 'Connessione',
			'settings.cluster.statusIdle' => 'Non connesso. Si connette quando un\'estensione ne ha bisogno. Tocca per provare.',
			'settings.cluster.statusConnecting' => ({required Object node}) => 'Connessione a ${node}…',
			'settings.cluster.statusConnected' => ({required Object node, required Object call}) => 'Connesso a ${node} come ${call}.',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => 'Impossibile connettersi a ${node}: ${reason}',
			'settings.cluster.statusUnsupported' => 'Non disponibile nella versione web.',
			'settings.cluster.statusOff' => 'Disattivato. Attiva Connetti al cluster per usarlo.',
			'settings.cluster.errors.noCall' => 'nessun nominativo operatore con cui accedere',
			'settings.cluster.errors.connectFailed' => 'il nodo non è raggiungibile',
			'settings.cluster.errors.needsPassword' => 'il nodo chiede una password, ma non ce n\'è nessuna salvata',
			'settings.cluster.errors.loginFailed' => 'il nodo non ha accettato l\'accesso',
			'settings.cluster.errors.disconnected' => 'il nodo ha chiuso la connessione',
			'settings.cluster.errors.timeout' => 'il nodo non ha risposto',
			'settings.cluster.errors.off' => 'Connetti al cluster è disattivato',
			'settings.spotting.title' => 'Spotting',
			'settings.spotting.respotInterval' => 'Re-spot automatico ogni',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} min',
			'settings.spotting.autoRespotByDefault' => 'Re-spot automatico predefinito',
			'settings.spotting.autoRespotByDefaultOn' => 'Abilita il re-spot automatico dopo la pubblicazione di qualsiasi spot',
			'settings.spotting.autoRespotByDefaultOff' => 'Richiede un\'azione dell\'utente per abilitare il re-spot automatico',
			'settings.spotting.pulseBeforeRespot' => 'Pulsazione prima di ogni re-spot automatico',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => 'Il controllo Spotting pulsa in blu nei ${seconds} secondi che precedono ogni re-spot',
			'settings.spotting.pulseBeforeRespotOff' => 'Nessuna pulsazione prima di un re-spot automatico',
			'settings.spotting.localSpots' => 'Abilita gli spots locali',
			'settings.spotting.localSpotsDescription' => 'Salva nell\'elenco degli spots i nominativi che senti',
			'settings.spotting.destinations' => 'Destinazioni',
			'settings.spotting.destinationAll' => 'Tutti gli spots',
			'settings.spotting.destinationQrvQrt' => 'Solo QRV e QRT',
			'settings.spotting.destinationExceptAuto' => 'Tutti tranne i re-spot automatici',
			'settings.spotting.destinationNone' => 'Non inviare spots',
			'settings.radio.title' => 'Controllo CAT',
			'settings.radio.loggingAndCat' => 'Logging & CAT',
			'settings.radio.tuningSection' => 'Sintonia',
			'settings.radio.keyerSection' => 'Keyer',
			'settings.radio.servicesSection' => 'Servizi',
			'settings.radio.stationConfigurationSection' => 'Configurazione Stazione',
			'settings.radio.moreSettings' => 'Altre impostazioni di configurazione della stazione',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'Controlla il PTT con la Tastiera',
			'settings.radio.pttKey.modes.off' => 'No',
			'settings.radio.pttKey.modes.toggle' => 'Alterna',
			'settings.radio.pttKey.modes.hold' => 'Tieni premuto',
			'settings.radio.pttKey.descriptions.off' => 'La tastiera non attiva il PTT della radio.',
			'settings.radio.pttKey.descriptions.toggle' => 'Nei modi in fonia, il tasto PTT manda la radio in trasmissione e, premuto di nuovo, la riporta in ricezione. Torna in ricezione da sola dopo un minuto.',
			'settings.radio.pttKey.descriptions.hold' => 'Nei modi in fonia, la radio trasmette finché tieni premuto il tasto PTT, per un minuto al massimo.',
			'settings.radio.pttKey.key' => 'Tasto PTT',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => 'In trasmissione',
			'settings.radio.smartVfoSnap.title' => 'Aggancio VFO Intelligente',
			'settings.radio.smartVfoSnap.descriptionOn' => 'Quando smetti di girare la manopola, arrotonda la frequenza a un passo ragionevole. Solo nei modi in fonia.',
			'settings.radio.smartVfoSnap.descriptionOff' => 'Resta esattamente dove hai sintonizzato.',
			'settings.radio.snapDebounce.title' => 'Aggancio Intelligente: Ritardo di assestamento',
			'settings.radio.snapDebounce.description' => 'Per quanto tempo la manopola deve restare ferma prima che la frequenza venga arrotondata. Più breve dà una risposta immediata; più lungo lascia spazio a uno spostamento lento.',
			'settings.radio.snapLongMove.title' => 'Aggancio Intelligente: Spostamento lungo',
			'settings.radio.snapLongMove.description' => 'Con uno spostamento almeno di questa ampiezza la frequenza si arrotonda al kHz intero, per quanto lentamente tu abbia finito.',
			'settings.radio.snapMinMove.title' => 'Aggancio Intelligente: Spostamento minimo',
			'settings.radio.snapMinMove.description' => 'Con uno spostamento inferiore a questo la frequenza non viene arrotondata, così la sintonia fine resta intatta.',
			'settings.radio.snapMinSpeed.title' => 'Aggancio Intelligente: Spostamento più lento',
			'settings.radio.snapMinSpeed.description' => 'Girando la manopola più lentamente di così la frequenza non viene arrotondata, a meno che lo spostamento non sia stato lungo.',
			'settings.radio.enterSends.pillOff' => 'ESM Off',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Invio trasmette i messaggi',
			'settings.radio.enterSends.off' => 'Off',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Invio Trasmette i Messaggi: ${state}. Tocca per cambiare.',
			'settings.radio.keyerSpeed.title' => 'Velocità del keyer',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'Messaggi del Keyer CW',
			'settings.radio.cwMessages.notSupported' => 'La radio attuale non supporta la manipolazione CW',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'Messaggio ${n}',
			'settings.radio.cwMessages.labelField' => 'Etichetta',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'Etichetta F${n}',
			'settings.radio.cwMessages.details' => 'Dettagli',
			'settings.radio.cwMessages.empty' => '(vuoto)',
			'settings.radio.cwMessages.sets' => 'Set di Messaggi',
			'settings.radio.cwMessages.setDefault' => 'Predefinito',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'Messaggi ESM',
			'settings.radio.cwMessages.setSaved' => 'I Miei Messaggi',
			'settings.radio.cwMessages.setsTitle' => 'Set di Messaggi CW',
			'settings.radio.cwMessages.manageSets' => 'Gestisci i Set CW…',
			'settings.radio.cwMessages.fileLabel' => 'Set di messaggi CW Ham2K',
			'settings.radio.cwMessages.fileStem' => 'Messaggi CW',
			'settings.radio.cwMessages.repeat' => 'Ripeti il Messaggio 1',
			'settings.radio.cwMessages.repeatShort' => 'Ripeti M1',
			'settings.radio.cwMessages.cooldown' => 'Pausa prima della ripetizione',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} secondi',
			'settings.radio.cwMessages.repeatWait' => 'In ripetizione',
			'settings.radio.cwMessages.keyboard' => 'Scrivi per trasmettere',
			'settings.radio.cwMessages.keyboardField' => 'Scrivi per trasmettere',
			'settings.radio.cwMessages.help' => 'Aiuto',
			'settings.radio.cwMessages.helpTitle' => 'Scrivere i Messaggi CW',
			'settings.radio.cwMessages.helpIntro' => 'I messaggi possono usare modelli con i seguenti valori:',
			'settings.radio.cwMessages.helpOpCall' => 'Il tuo nominativo',
			'settings.radio.cwMessages.helpQsoCall' => 'Il loro nominativo — in uno stack //, il nominativo che verrà messo a log',
			'settings.radio.cwMessages.helpQsoFullCall' => 'Il loro nominativo, se è un nominativo valido; vuoto se è parziale',
			'settings.radio.cwMessages.helpQsoPartial' => 'Un nominativo parziale; vuoto se c\'è un nominativo completo valido',
			'settings.radio.cwMessages.helpQsoNextCall' => 'In uno stack //, il nominativo che verrà selezionato come prossimo da mettere a log, se c\'è un nominativo completo valido',
			'settings.radio.cwMessages.helpQsoNextPartial' => 'In uno stack //, il prossimo parziale dopo aver messo a log il contatto attuale',
			'settings.radio.cwMessages.helpQsoName' => 'Il loro nome, come digitato o altrimenti preso dalla ricerca',
			'settings.radio.cwMessages.helpQsoState' => 'Il loro stato, come digitato o altrimenti preso dalla ricerca',
			'settings.radio.cwMessages.helpKeyerMsg' => 'Il Messaggio 1 come verrebbe trasmesso, all\'interno di un altro messaggio. Valido per i messaggi da 1 a 8',
			'settings.radio.cwMessages.helpQsoRst' => 'Il rapporto che stai inviando',
			'settings.radio.cwMessages.helpQsoSerial' => 'Il tuo numero progressivo, in un contest che lo prevede',
			'settings.radio.cwMessages.helpPad' => 'Riempie con zeri fino a quel numero di cifre: 7 viene trasmesso come 007',
			'settings.radio.cwMessages.helpCut' => 'Numeri abbreviati, T per 0 e N per 9: 599 viene trasmesso come 5NN',
			'settings.radio.cwMessages.helpCutDigits' => 'Sceglie le cifre da abbreviare, tra virgolette — 0 è T, 1 è A, 5 è E, 9 è N',
			'settings.radio.cwMessages.helpFullExample' => 'Esempio completo:',
			'settings.radio.cwMessages.helpExample' => 'Trasmette W1AW 5NN TT7',
			'settings.radio.cwMessages.helpEsmIntro' => 'Con Invio Trasmette i Messaggi attivo, Invio trasmette i messaggi in base al loro tasto funzione, come fa N1MM. Il set Messaggi ESM inizia con questi:',
			'settings.radio.cwMessages.helpEsmCq' => 'In Run, Invio con il campo nominativo vuoto chiama CQ',
			'settings.radio.cwMessages.helpEsmExchange' => 'Il tuo scambio: dopo il loro nominativo in Run, dopo la loro risposta in S&P',
			'settings.radio.cwMessages.helpEsmThanks' => 'Ringraziamento, una volta messo a log il contatto: qso è il contatto appena messo a log, next quello successivo',
			'settings.radio.cwMessages.helpEsmMyCall' => 'In S&P, il tuo nominativo alla stazione a cui stai rispondendo',
			'settings.radio.cwMessages.helpEsmHisCall' => 'In Run, il loro nominativo prima del tuo scambio',
			'settings.radio.cwMessages.helpEsmAgain' => 'Chiede di ripetere quando non è stato copiato nulla del loro scambio',
			'settings.radio.cwMessages.helpEsmStackThanks' => 'F3 suggerito per gli stack //: ringrazia, poi chiama la prossima stazione nello stack e trasmette il tuo scambio, oppure chiede a un parziale di ripetere (TU KR?); se non resta nulla, solo TU',
			'settings.radio.keyerControl.label' => 'Keyer',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'Voce',
			'settings.radio.voiceMessages.title' => 'Messaggi del Keyer in Fonia',
			'settings.radio.voiceMessages.notSupported' => 'La radio attuale non supporta i messaggi in fonia',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'Messaggio ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'Memoria vocale ${n}',
			'settings.radio.voiceMessages.labelField' => 'Etichetta',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'Etichetta della memoria vocale ${n}',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.voiceMessages.emptyOnRadio' => 'Vuota',
			'settings.radio.voiceMessages.notMeasured' => 'Durata sconosciuta',
			'settings.radio.voiceMessages.recordButton' => 'Registra',
			'settings.radio.voiceMessages.stopButton' => 'Stop',
			'settings.radio.voiceMessages.repeat' => 'Ripeti il Messaggio 1',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => 'Note su ${model}:',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'Queste memorie sono nella radio di ${device}. I loro nomi e le loro durate appartengono a quel dispositivo.',
			'settings.radio.voiceMessages.namedOnRadio' => 'Salvato nella radio, dove lo vedono anche gli altri suoi client.',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => 'Attendi l\'indicatore [REC] sulla radio, poi tieni premuto il pulsante PTT e registra il tuo messaggio. Concludi premendo il pulsante STOP qui nell\'app prima di rilasciare il PTT, per evitare clic indesiderati.',
			'settings.radio.voiceMessages.recordHelpFt891' => 'Attendi che l\'indicatore [REC] lampeggi almeno quattro volte, poi tieni premuto il pulsante PTT e registra il tuo messaggio. Concludi premendo il pulsante STOP qui nell\'app prima di rilasciare il PTT, per evitare clic indesiderati.',
			'settings.radio.voiceMessages.recordHelpK3' => 'Regola il guadagno MIC per avere 5 barre di ALC sui picchi della voce. Tocca REC (mai il PTT), poi M1–M4, parla e tocca REC per fermare. Tieni premuto REC per passare dall\'uno all\'altro dei due banchi della radio.',
			'settings.radio.voiceMessages.pill' => 'Voce',
			'settings.radio.voiceMessages.play' => ({required Object n}) => 'Riproduci la memoria ${n}',
			'settings.radio.voiceMessages.stop' => 'Stop',
			'settings.radio.voiceMessages.record' => ({required Object n}) => 'Registra la memoria ${n}',
			'settings.radio.voiceMessages.stopRecording' => 'Ferma la registrazione',
			'settings.radio.voiceMessages.playing' => 'Riproduzione…',
			'settings.radio.voiceMessages.recording' => 'Registrazione…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => 'Registrazione di ${label}',
			'settings.radio.voiceMessages.doubtful' => 'La radio l\'ha riprodotta? Ha segnalato subito di essere inattiva.',
			'settings.radio.voiceMessages.recordOnRadio' => 'Le memorie vanno registrate direttamente sulla radio.',
			'settings.radio.voiceMessages.sets' => 'Set di Messaggi',
			'settings.radio.voiceMessages.soundFilesSet' => 'File audio su questo computer',
			'settings.radio.voiceMessages.openFileButton' => 'Apri File',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => 'Eliminare ${name} e le sue registrazioni? Questa azione non può essere annullata.',
			'settings.radio.voiceMessages.setsTitle' => 'Set di Messaggi Vocali',
			'settings.radio.voiceMessages.manageSets' => 'Gestisci i Set Vocali…',
			'settings.radio.voiceMessages.fileLabel' => 'Set di messaggi vocali Ham2K',
			'settings.radio.voiceMessages.fileStem' => 'Messaggi Vocali',
			'settings.radio.voiceMessages.output' => 'Invia l\'audio a',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => 'Invia l\'audio per la Radio ${radio} a',
			'settings.radio.voiceMessages.input' => 'Registra da',
			'settings.radio.voiceMessages.outputRadio' => 'Invia alla radio via rete',
			'settings.radio.voiceMessages.inputDefault' => 'Predefinito di sistema',
			'settings.radio.voiceMessages.pickDevice' => 'Scegli un dispositivo audio',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name} (non connesso)',
			'settings.radio.voiceMessages.lead' => 'Ritardo dopo il PTT',
			'settings.radio.voiceMessages.tail' => 'Ritardo prima del rilascio',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => 'Ascolta',
			'settings.radio.voiceMessages.notRecorded' => 'Non registrato',
			'settings.radio.voiceMessages.unplayable' => 'Impossibile riprodurre questo file',
			'settings.radio.voiceMessages.problemNoOutput' => 'Prima di riprodurre un messaggio, scegli il dispositivo audio che porta l\'audio alla radio.',
			'settings.radio.voiceMessages.problemOutputMissing' => 'Il dispositivo audio che porta l\'audio alla radio non è connesso.',
			'settings.radio.voiceMessages.problemInputMissing' => 'Il dispositivo di registrazione non è connesso.',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'Impossibile aprire il dispositivo audio.',
			'settings.radio.voiceMessages.problemNotRecorded' => 'Quel messaggio non ha ancora una registrazione.',
			'settings.radio.voiceMessages.problemRecordingSilent' => 'Il dispositivo di registrazione non ha captato alcun suono, quindi il messaggio è rimasto com\'era. Controlla l\'ingresso e che l\'app sia autorizzata a usare il microfono.',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => 'Al momento la radio non accetta audio dall\'app. Serve una connessione di rete alla radio.',
			'settings.radio.voiceMessages.problemSourceRefused' => 'La radio non ha commutato il suo audio di trasmissione sull\'app, quindi il messaggio si è interrotto. Imposta la radio in modo che trasmetta l\'audio dell\'app.',
			'settings.radio.voiceMessages.problemCannotKey' => 'Su questa radio il PTT non può essere attivato via CAT, quindi il computer non può riprodurvi i messaggi.',
			'settings.radio.voiceMessages.problemUnplayable' => 'Il file di quel messaggio non è un file audio che l\'app può riprodurre. Usa un file WAV, FLAC o MP3, oppure registralo di nuovo.',
			'settings.radio.voiceMessages.problemRecordingFailed' => 'La registrazione si è interrotta prima del tempo, quindi il messaggio è rimasto com\'era. Controlla che il dispositivo di registrazione sia ancora connesso e che ci sia spazio sul disco.',
			'settings.radio.voiceMessages.problemFileFailed' => 'Impossibile salvare la registrazione al posto del messaggio, quindi il messaggio è rimasto com\'era.',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'Quel messaggio richiede parole che non hai registrato: ${words}.',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'Il modello di quel messaggio ha un problema: ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => 'I messaggi detti con le tue parole vengono riprodotti in un\'operazione o in Caccia, dove c\'è un contatto per cui dirli.',
			'settings.radio.voiceMessages.problemNothingSaid' => 'Quel messaggio non dice nulla per questo contatto.',
			'settings.radio.voiceMessages.templateField' => 'Di\' con le mie parole',
			'settings.radio.voiceMessages.templateHelp' => 'Lascia vuoto per riprodurre la registrazione. Altrimenti il messaggio viene detto con le parole che hai registrato, completato per ogni contatto, usando questi valori:',
			'settings.radio.voiceMessages.help' => 'Aiuto',
			'settings.radio.voiceMessages.helpTitle' => 'Dire i Messaggi con le Tue Parole',
			'settings.radio.voiceMessages.helpFullExample' => 'Un messaggio intero:',
			'settings.radio.voiceMessages.helpExample' => 'Il loro nominativo, il loro rapporto e la tua registrazione di “QSL?”',
			'settings.radio.voiceMessages.playOnRadio' => 'Riproduci sulla Radio',
			'settings.radio.voiceMessages.templateHelpCall' => 'Il loro nominativo',
			'settings.radio.voiceMessages.templateHelpReport' => 'Il rapporto che gli dai',
			'settings.radio.voiceMessages.templateHelpMessage' => 'La registrazione del Messaggio 2, riprodotta così com\'è',
			'settings.radio.voiceMessages.voiced' => 'Detto con le tue parole',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => 'Dice: ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => 'Non ancora registrate: ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => 'Apri un\'operazione per vedere cosa dirà.',
			'settings.radio.voiceMessages.wordsDescription' => 'Usa la tua voce per nominativi, numeri e altro.',
			'settings.radio.voiceWords.title' => 'Registrazioni delle Parole',
			'settings.radio.voiceWords.callField' => 'Parole per l\'operatore',
			'settings.radio.voiceWords.intro' => 'Registra ogni parola o numero tre volte, di seguito e velocemente, come lo dici in un nominativo. Le frasi più lunghe si registrano una volta sola. Registra un\'altra lettura, fino a cinque, e i messaggi le alternano, così non suonano mai due volte allo stesso modo.',
			'settings.radio.voiceWords.recordAnother' => 'Registra un\'Altra',
			'settings.radio.voiceWords.reading' => ({required Object n}) => 'Registrazione ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => 'Prima ripetizione ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => 'Ripetizione centrale ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => 'Ultima ripetizione ${n}',
			'settings.radio.voiceWords.deleteReading' => 'Elimina la registrazione',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => 'Eliminare questa registrazione di “${word}”?',
			'settings.radio.voiceWords.recordAll' => 'Registra Tutto',
			'settings.radio.voiceWords.deleteAll' => 'Elimina Tutto',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => 'Eliminare tutte le registrazioni di ${call}?',
			'settings.radio.voiceWords.recordAllIntro' => 'Leggi ognuna come faresti in aria, poi ferma. Ogni parola che hai detto viene riprodotta da sola: accettala e passa alla successiva, oppure registrala di nuovo.',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object missing, required Object total}) => 'Set ${n}: ${missing} di ${total} ancora da registrare',
			'settings.radio.voiceWords.recordAllDone' => 'Ogni parola ha già cinque registrazioni per ogni ripetizione.',
			'settings.radio.voiceWords.reRecord' => 'Registra di nuovo (Backspace)',
			'settings.radio.voiceWords.acceptNext' => 'Avanti (Spazio)',
			'settings.radio.voiceWords.recordSpace' => 'Registra (Spazio)',
			'settings.radio.voiceWords.stopSpace' => 'Stop (Spazio)',
			'settings.radio.voiceWords.skip' => 'Salta',
			'settings.radio.voiceWords.splitWordCount' => 'Impossibile trovare tutte le parole nella lettura. Leggila di nuovo, un po\' più chiaramente.',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => 'Di\' “${word} ${word} ${word}”, poi premi Stop.',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => 'Di\' “${words}”, poi premi Stop.',
			'settings.radio.voiceWords.notRecorded' => 'Non registrata',
			'settings.radio.voiceWords.addPhrase' => 'Aggiungi Frase',
			'settings.radio.voiceWords.phraseField' => 'Frase, come la scrivi in un messaggio',
			'settings.radio.voiceWords.deletePhrase' => 'Elimina frase',
			'settings.radio.voiceWords.tryField' => 'Prova a dire',
			'settings.radio.voiceWords.pauseLetters' => 'Pausa tra le lettere',
			'settings.radio.voiceWords.pauseWords' => 'Pausa tra le parole',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => 'Velocità',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => 'Impostazioni Avanzate',
			'settings.radio.voiceWords.splitSilent' => 'La registrazione è muta.',
			'settings.radio.voiceWords.splitNotThreeTakes' => 'Impossibile trovare tre ripetizioni. Di\' la parola tre volte, di seguito, e riprova.',
			'settings.radio.voiceWords.splitLineCount' => 'Impossibile trovare tutte le parole nella lettura. Leggi ognuna tre volte, con una pausa di respiro tra una parola e l\'altra.',
			'settings.radio.voiceWords.splitLinesTooClose' => 'Impossibile distinguere le parole. Lascia una pausa più lunga tra una parola e l\'altra.',
			'settings.radio.avoidZeroBeat.title' => 'Evita lo Zero-Beat sugli Spots',
			'settings.radio.avoidZeroBeat.descriptionOn' => 'Con una radio connessa, sintonizza a qualche Hz di distanza da uno spot CW, così non tutti quelli che rispondono chiamano sulla stessa nota.',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'Sintonizza esattamente sulla frequenza dello spot.',
			'settings.radio.zeroBeatRange.title' => 'Zero-Beat: Intervallo di scostamento',
			'settings.radio.zeroBeatRange.description' => 'Di quanto scostarsi dalla frequenza dello spot, da una parte o dall\'altra. Lo scostamento non è mai vicino a zero — sarebbe di nuovo uno zero beat.',
			'settings.help.title' => 'Aiuto & Risorse',
			'settings.help.description' => 'Comunità e supporto',
			'settings.help.forums' => 'Forum Ham2K',
			'settings.help.forumsDescription' => 'Trova aiuto, dai feedback, discuti idee…',
			'settings.help.chat' => 'Chat di Ham2K',
			'settings.help.chatDescription' => 'Il server Discord per la nostra comunità online',
			'settings.help.youtube' => 'Ham2K YouTube',
			'settings.help.youtubeDescription' => 'Video e live stream',
			'settings.help.instagram' => 'Ham2K Instagram',
			'settings.help.instagramDescription' => 'Perché non puoi avere troppe foto…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => 'Seguici per notizie e aggiornamenti',
			'settings.help.contact' => 'Contattaci',
			'settings.help.contactDescription' => 'help@ham2k.com — ma prova prima i Forum o la Chat!',
			'settings.exports.title' => 'Esportazioni & Importazioni',
			'settings.exports.fileOptions' => 'Opzioni di Esportazione dei File',
			'settings.exports.services' => 'Servizi',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}: ${identity}',
			'settings.assistants.title' => 'Assistenti',
			'settings.assistants.on' => 'Osserva mentre un\'operazione è aperta',
			'settings.assistants.off' => 'Disattivati',
			'settings.assistants.connectedApps' => 'App Connesse',
			'settings.assistants.connectedAppsHint' => 'Le app agente su questo computer, come Claude o Gemini, possono connettersi a Ham2K Power Logger tramite il comando halo-mcp, con la tua approvazione.',
			'settings.assistants.setupCommand' => 'Il comando halo-mcp',
			'settings.assistants.setupClaudeCode' => 'Aggiungi a Claude Code',
			'settings.assistants.setupOtherApps' => 'Aggiungi a un\'altra app agente',
			'settings.assistants.setupOtherAppsDescription' => 'Copia la voce mcpServers che leggono Claude Desktop, Cursor, Gemini CLI e altri',
			'settings.assistants.setupCopied' => 'Copiato negli appunti',
			'settings.assistants.setupNoCommand' => 'Questa build di Ham2K Power Logger non include il comando halo-mcp.',
			'settings.assistants.setupMoveApp' => 'Ham2K Power Logger è in esecuzione da una posizione temporanea. Sposta l\'app nella cartella Applicazioni e aprila da lì per configurare un\'app agente.',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => 'Un altro programma occupa la porta ${port}, oppure il sistema la riserva, quindi le app agente non possono connettersi.',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'Ham2K Power Logger non riesce a mettersi in ascolto sulla porta ${port}, quindi le app agente non possono connettersi. Continua a riprovare.',
			'settings.assistants.appWatch' => 'Solo osservare',
			'settings.assistants.appChange' => 'Osservare e apportare modifiche',
			'settings.assistants.appRemove' => 'Rimuovi',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · connessa ora',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}, avviata da ${launcher}',
			'settings.agentLink.title' => ({required Object name}) => 'Consentire l\'accesso a ${name}?',
			'settings.agentLink.body' => ({required Object name}) => '${name} chiede di usare Ham2K Power Logger.',
			'settings.agentLink.bodyLauncher' => ({required Object name, required Object launcher}) => '${name}, avviata da ${launcher}, chiede di usare Ham2K Power Logger.',
			'settings.agentLink.watch' => 'Osservare',
			'settings.agentLink.watchDetail' => 'Leggere le tue operazioni e i loro QSO, gli spots, la radio e i tuoi apparati, osservare quello che fai mentre metti a log e mostrare messaggi.',
			'settings.agentLink.change' => 'Apportare modifiche',
			'settings.agentLink.changeDetail' => 'Compilare il QSO, contrassegnare gli spots, controllare la radio e gli apparati, e modificare impostazioni e layout.',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name} ha smesso di attendere. Se lo consenti, entrerà alla prossima connessione.',
			'settings.agentLink.warning' => 'Consenti solo un\'app che hai avviato tu. Il nome è quello dichiarato dall\'app stessa, e puoi cambiare o rimuovere ciò che può fare in Impostazioni, sotto App Connesse.',
			'settings.agentLink.deny' => 'Non Consentire',
			'settings.agentLink.allow' => 'Consenti',
			'settings.extensionSections.activities' => 'Attività',
			'settings.extensionSections.hunting' => 'Caccia',
			'settings.extensionSections.contests' => 'Contest',
			'settings.extensionSections.lookups' => 'Ricerche',
			'settings.extensionSections.dashboard' => 'Dashboard',
			'settings.map.title' => 'Mappe',
			'settings.map.style.title' => 'Stile della Mappa',
			'settings.map.showCallsigns.title' => 'Mostra i Nominativi',
			'settings.map.showCallsigns.description' => 'Ogni contatto è un\'etichetta con il suo nominativo, nel colore della sua banda',
			'settings.map.showGrayline.title' => 'Mostra la Grayline',
			'settings.map.showGrayline.description' => 'Ombreggia il lato notturno della Terra, con il crepuscolo in sfumatura',
			'settings.map.movement.title' => 'Movimenti della Mappa',
			'settings.map.movement.zoomLine' => 'Zoom sulla linea del QSO attuale',
			'settings.map.movement.zoomLocation' => 'Zoom sulla posizione del QSO attuale',
			'settings.map.movement.centerLine' => 'Centra sulla linea del QSO attuale',
			'settings.map.movement.centerLocation' => 'Centra sulla posizione del QSO attuale',
			'settings.map.movement.none' => 'Non cambiare la vista della mappa',
			'settings.map.framing.title' => 'Inquadratura della Mappa',
			'settings.map.framing.allQsos' => 'Inquadra tutti i QSO',
			'settings.map.framing.country' => 'Inquadra il nostro paese',
			'settings.map.framing.continent' => 'Inquadra il nostro continente',
			'settings.map.framing.world' => 'Inquadra il mondo intero',
			'settings.map.framing.none' => 'Non cambiare la vista della mappa',
			'settings.map.styleOpts.automatic' => 'Automatico',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => 'Integrazioni',
			'settings.linkSenders.title' => 'Link da Altre App',
			'settings.linkSenders.unknownSender' => 'Qualsiasi altra app',
			'settings.linkSenders.allowed' => 'Consentito',
			'settings.linkSenders.denied' => 'Negato',
			'settings.linkSenders.remove' => 'Rimuovi',
			'settings.privacy.title' => 'Privacy',
			'settings.privacy.shareAppData.title' => 'Condividi i dati di utilizzo dell\'app',
			'settings.privacy.shareAppData.descriptionOn' => 'Condivide i dati di utilizzo, configurazione, arresti anomali e prestazioni per aiutarci a migliorare l\'app',
			'settings.privacy.shareAppData.descriptionOff' => 'Mantiene privati i dati sull\'utilizzo dell\'app.\nIl team Ham2K non sarà in grado di rilevare arresti anomali o altri problemi.',
			'settings.privacy.shareOpData.title' => 'Condividi i dati dell\'operazione',
			'settings.privacy.shareOpData.descriptionOn' => 'Condivide alcuni dati dell\'operazione pubblicamente e con altri utenti',
			'settings.privacy.shareOpData.descriptionOff' => 'Mantiene privati i dati dell\'operazione',
			'settings.privacy.privacyPolicy' => 'Informativa sulla Privacy',
			'settings.privacy.termsOfService' => 'Termini di Servizio',
			'settings.operatorCall' => 'Nominativo Operatore',
			'settings.sync.title' => 'Sincronizzazione Cloud',
			'settings.sync.moreSettings' => 'Altre impostazioni di sincronizzazione',
			'settings.sync.enable' => 'Abilita la Sincronizzazione',
			'settings.sync.deviceKey' => 'Chiave del Dispositivo',
			'settings.peers.title' => 'Altri Dispositivi',
			'settings.peers.enable' => 'Connetti ad altri dispositivi',
			'settings.peers.enableDescription' => 'Consente di condividere operazioni, logging, CAT e GPS con altri dispositivi sulla rete locale',
			'settings.peers.bleEnable' => 'Connetti via Bluetooth',
			'settings.peers.bleDescription' => 'Usa il Bluetooth LE per connettersi anche senza rete locale',
			'settings.peers.thisDevice' => 'Questo Dispositivo',
			'settings.peers.deviceName' => 'Nome',
			'settings.peers.deviceNameHint' => 'Come gli altri dispositivi vedono questo dispositivo',
			'settings.peers.pairedDevices' => 'Dispositivi Collegati',
			'settings.peers.noPairedDevices' => 'Ancora nessun dispositivo collegato. Attiva questa opzione su un altro dispositivo di questa rete per collegarli.',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'Impossibile leggere i tuoi dispositivi collegati: ${error}',
			'settings.peers.nearby' => 'Nei dintorni',
			'settings.peers.connected' => 'Connesso',
			'settings.peers.viaBluetooth' => 'via Bluetooth',
			'settings.peers.connecting' => 'Connessione in corso…',
			'settings.peers.syncing' => 'Sincronizzazione…',
			'settings.peers.waitingForThem' => 'In attesa dell\'altro dispositivo',
			'settings.peers.notConnected' => 'Non connesso',
			'settings.peers.wantsToPair' => 'vuole condividere questa operazione',
			'settings.peers.allow' => 'Consenti',
			'settings.peers.link' => 'Collega',
			'settings.peers.reject' => 'Rifiuta',
			'settings.peers.forget' => 'Dimentica',
			'settings.peers.forgetTitle' => ({required Object name}) => 'Dimenticare ${name}?',
			'settings.peers.forgetBody' => 'Smetterà di sincronizzarsi con questo dispositivo. Potrai consentirlo di nuovo più tardi, e i contatti già a log vengono mantenuti.',
			'settings.peers.pairTitle' => ({required Object name}) => 'Collegamento con ${name}',
			'settings.peers.pairBody' => 'Questo dispositivo è sulla tua rete locale e vuole connettersi.',
			'settings.peers.pairBodyBle' => 'Questo dispositivo è nei dintorni e vuole connettersi via Bluetooth LE.',
			'settings.peers.pairIdLabel' => 'ID del Dispositivo',
			'settings.peers.pairWarning' => 'Collega solo dispositivi che riconosci. Qualsiasi dispositivo su questa rete può inviare una richiesta.',
			'settings.peers.pairWarningBle' => 'Collega solo dispositivi che riconosci. Qualsiasi dispositivo nei dintorni può inviare una richiesta.',
			'settings.peers.problem' => ({required Object error}) => 'Impossibile raggiungere la rete locale: ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth: ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => 'Connesso a ${device}',
			'settings.peers.statusLost' => ({required Object device}) => 'Connessione persa con ${device}',
			'settings.peers.statusLeft' => ({required Object device}) => '${device} è uscito',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Impossibile salvare qui 1 contatto da ${device}. È stato saltato per consentire la sincronizzazione del resto del log.', other: 'Impossibile salvare qui ${formatted} contatti da ${device}. Sono stati saltati per consentire la sincronizzazione del resto del log.', ), 
			'settings.peers.statusPerma' => ({required Object connected, required Object linked}) => 'Altri Dispositivi: ${connected} di ${linked} connessi',
			'settings.peers.screenEnable' => 'Condividi schermi e finestre',
			'settings.peers.screenDescription' => 'Consente ad altri dispositivi di mostrare schermi o finestre di questo computer',
			'settings.peers.screenSources' => 'Schermi e Finestre',
			'settings.peers.screenRefresh' => 'Aggiorna l\'elenco',
			'settings.peers.screenUnsupportedPlatform' => 'Questo dispositivo non può condividere il suo schermo. macOS può farlo; ogni dispositivo può mostrare uno schermo condiviso da un altro.',
			'settings.peers.screenUnsupportedVersion' => 'Per condividere uno schermo serve macOS 12.3 o successivo. Questo dispositivo può comunque mostrare uno schermo condiviso da un altro.',
			'settings.peers.screenNeedsPermission' => 'macOS richiede la tua autorizzazione a registrare lo schermo prima che questa app possa condividerne uno.',
			'settings.peers.screenGrantPermission' => 'Chiedi l\'autorizzazione',
			'settings.peers.screenRelaunchAfterGranting' => 'Consentilo in Impostazioni di Sistema, sotto Privacy e sicurezza → Registrazione schermo, poi esci e riapri questa app — macOS comunica la modifica a un\'app solo al suo avvio successivo.',
			'settings.peers.screenProblem' => ({required Object error}) => 'Condivisione schermo: ${error}',
			'settings.peers.screenChooseTitle' => 'Scegli Cosa Condividere',
			'settings.peers.screenChooseButton' => 'Scegli cosa condividere…',
			'settings.peers.screenTabScreens' => 'Schermi',
			'settings.peers.screenTabApps' => 'App',
			'settings.peers.screenTabWindows' => 'Finestre',
			'settings.peers.screenTabEmpty' => 'Non è stato trovato nulla di questo tipo.',
			'settings.peers.screenSharedSummaryNone' => 'Non hai ancora scelto nulla.',
			'settings.peers.screenThisDevice' => 'Questo dispositivo',
			'settings.peers.screenSharedTo' => ({required Object devices}) => 'Mostrato su ${devices}',
			'settings.peers.screenSharedToNobody' => 'Non mostrato',
			'settings.peers.screenStopSharing' => ({required Object name}) => 'Smetti di condividere ${name}',
			'settings.developerMode' => 'Modalità Sviluppatore',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} è un Sostenitore di Ham2K',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} potrebbe essere un Sostenitore di Ham2K',
			'settings.supporter.contribute' => 'Contribuisci',
			'settings.supporter.badge' => ({required Object year}) => 'Badge Sostenitore ${year}',
			'settings.syncPanel.subscription' => 'Abbonamento',
			'settings.syncPanel.subscribe' => 'Abbonati',
			'settings.syncPanel.subscribeDescription' => 'Il piano gratuito sincronizza i tuoi ultimi 7 giorni tra due dispositivi a velocità limitata. Un abbonamento sincronizza tutte le tue operazioni tra tutti i tuoi dispositivi alla massima velocità.',
			'settings.syncPanel.subscribed' => 'Abbonato',
			'settings.syncPanel.subscribedDescription' => 'Grazie per esserti abbonato! Tutto si sincronizza alla massima velocità tra tutti i tuoi dispositivi. Tocca per gestire.',
			'settings.syncPanel.purchasePending' => 'Completa l\'acquisto nel tuo browser. Comparirà qui una volta concluso.',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => 'Il server di sincronizzazione non ha accettato l\'abbonamento: ${error}',
			'settings.syncPanel.purchaseUnavailable' => 'Gli acquisti vanno sul tuo account di sincronizzazione, che non è stato possibile raggiungere. Riprova quando sarai di nuovo in rete.',
			'settings.syncPanel.manageUnavailable' => 'La pagina di gestione del tuo abbonamento non può essere aperta in questo momento. Un abbonamento acquistato su un telefono si gestisce nell\'app store di quel telefono.',
			'settings.syncPanel.configuration' => 'Configurazione della Sincronizzazione',
			'settings.syncPanel.enableTitle' => 'Sincronizza con Ham2K Log Filer',
			'settings.syncPanel.enabledDescription' => 'Fa il backup e sincronizza il tuo log tra i dispositivi',
			'settings.syncPanel.disabledDescription' => 'Disattivata — resta solo su questo dispositivo',
			'settings.syncPanel.syncing' => 'Sincronizzazione in corso',
			'settings.syncPanel.account' => 'Account',
			'settings.syncPanel.refresh' => 'Aggiorna',
			'settings.syncPanel.switchAccounts' => 'Cambia Account',
			'settings.syncPanel.switchAccountsDescription' => 'Collega questo dispositivo a un altro account con un codice QR o via email',
			'settings.syncPanel.connectionRequests' => 'Richieste di collegamento',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Un dispositivo è in attesa di unirsi a questo account', other: '${n} dispositivi sono in attesa di unirsi a questo account', ), 
			'settings.syncPanel.accountEmailTitle' => 'Email dell\'account',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => 'Conferma inviata a ${email}. Apri il link ricevuto per completare la modifica.',
			'settings.syncPanel.resendConfirmation' => 'Reinvia l\'Email di Conferma',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => 'In attesa di ${email}',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => 'Inviata di nuovo a ${email}.',
			'settings.syncPanel.deviceLinked' => 'Quel dispositivo è ora collegato a questo account.',
			'settings.syncPanel.checking' => 'Controllo…',
			'settings.syncPanel.notLinked' => 'Non ancora collegato',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => 'Sostituire i dati locali?',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} operazione', other: '${n} operazioni', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} QSO', other: '${n} QSO', ), 
			'settings.syncPanel.counts' => 'Dati Sincronizzati',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'Questo dispositivo: ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'In attesa di caricamento: ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'Questo dispositivo: controllo…',
			'settings.syncPanel.countsServerChecking' => 'Server: controllo…',
			'settings.syncPanel.countsServerUnavailable' => 'Server: non disponibile',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'Fa il backup di ${operations} e ${qsos} e li cancella da questo dispositivo, poi scarica al loro posto i dati dell\'account. Il backup resta nel database di questo dispositivo.',
			'settings.syncPanel.replace' => 'Sostituisci',
			'settings.syncPanel.pendingBannerTitle' => 'Rilevato un nuovo account Ham2K Log Filer',
			'settings.syncPanel.pendingBannerBody' => 'Mantieni le operazioni e i QSO esistenti su questo dispositivo e uniscili all\'account, oppure sostituiscili con i dati dell\'account (in entrambi i casi un backup resta su questo dispositivo).',
			'settings.syncPanel.combine' => 'Combina',
			'settings.syncPanel.authIssueTitle' => 'La sincronizzazione non riesce a connettersi',
			'settings.syncPanel.authIssueText' => 'Ham2K Log Filer continua a rifiutare questo dispositivo. Controlla il tuo nominativo nelle impostazioni di Sincronizzazione.',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => 'Log senza backup da ${time}',
			'settings.syncPanel.stuckText' => 'La sincronizzazione continua a fallire. Ciò che metti a log resta su questo dispositivo finché non riesce.',
			'settings.syncPanel.openSettings' => 'Apri le impostazioni di Sincronizzazione',
			'settings.accounts.title' => 'Account, Servizi & Fonti di Dati',
			'settings.accounts.none' => 'Nessuna estensione attiva con account',
			'settings.accounts.notConfigured' => 'Non configurato',
			'settings.accounts.connected' => 'Connesso',
			'settings.accounts.cancelLogin' => 'Annulla l\'accesso',
			'settings.accounts.openInBrowser' => 'Apri nel Browser',
			'settings.accounts.loggedInAs' => ({required Object identity}) => 'Accesso effettuato come ${identity}',
			'settings.accounts.pressSaveToKeep' => 'Premi Salva per mantenere connesso questo account.',
			'settings.accounts.connectedTo' => ({required Object label}) => 'Connesso a ${label}',
			'settings.accounts.connect' => 'Connetti',
			'settings.accounts.signsInAt' => ({required Object host, required Object extension}) => 'Accede su ${host}, per ${extension}',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'Questo accesso è registrato a nome di ${owner}, quindi ${extension} non può usarlo',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => 'Un altro servizio ha risposto all\'accesso di ${extension}, che è stato quindi interrotto',
			'settings.accounts.disconnect' => 'Disconnetti',
			'settings.accounts.connectedAs' => 'Connesso come',
			'settings.accounts.test' => 'Prova',
			'settings.accounts.chooseFile' => 'Scegli File…',
			'settings.accounts.removeFile' => 'Rimuovi',
			'settings.accounts.noFileChosen' => 'Nessun file scelto',
			'settings.accounts.fileChosen' => 'File scelto',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name} è troppo grande: questo account accetta un file fino a ${size} KB',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name} è troppo grande: questo account accetta un file fino a ${size} byte',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'Impossibile leggere quel file: ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name} è vuoto',
			'settings.accounts.certificatePassword' => 'Password di questo file di certificato',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'La password non apre ${name}',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name} non contiene una chiave privata, quindi non può firmare. Salva di nuovo il certificato, con la sua chiave',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} non è un file di certificato (.p12)',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name} contiene un certificato con cui questa app non può firmare',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'Questo dispositivo non ha la chiave per ${name}. Scegli di nuovo il file per firmare da qui',
			'settings.accounts.saveFailed' => ({required Object error}) => 'Salvataggio fallito: ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'Accesso fallito: ${error}',
			'settings.accounts.lookupFailed' => 'Gli account non sono disponibili in questo momento — riprova tra poco',
			'settings.accounts.browserLoginTitle' => 'Completa l\'accesso con il tuo browser web',
			'settings.accounts.relayLoginWaiting' => 'In attesa che tu completi l\'accesso — proseguirà automaticamente quando avrai finito.',
			'settings.accounts.loginNoResponse' => 'Questo dispositivo non ha ancora ricevuto risposta dall\'accesso. Se hai già completato nel browser, annulla e prova a connetterti di nuovo.',
			'settings.accounts.relayLoginNotOpened' => 'Ham2K Power Logger non è riuscito ad aprire automaticamente il tuo browser. Usa il pulsante qui sotto per aprire tu stesso la pagina di accesso.',
			'settings.accounts.relayLoginUnavailable' => 'Impossibile raggiungere il server di sincronizzazione necessario per completare l\'accesso. Controlla la connessione e riprova.',
			'settings.accounts.loginIncompleteResponse' => 'Quel tentativo di accesso non è stato completato correttamente. Per favore prova a connetterti di nuovo.',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'il servizio di accesso ha rifiutato di scambiare il codice (HTTP ${status})',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'il servizio di accesso ha rifiutato di scambiare il codice (HTTP ${status}: ${code})',
			'settings.accounts.tokenReplyUnreadable' => 'il servizio di accesso ha risposto senza i token',
			'settings.accounts.noKeyringTitle' => 'Impossibile salvare gli accessi agli account',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'Ham2K Power Logger non riesce a raggiungere un servizio portachiavi su questo computer, quindi gli accessi agli account non possono essere salvati né letti — la connessione di un account fallirà finché il problema non sarà risolto. Installa e avvia **gnome-keyring**, **KWallet** o **KeePassXC**, oppure sblocca il portachiavi che hai già, poi riavvia. Logging, esportazioni e file di dati non ne risentono; la sincronizzazione del log resta disattivata nel frattempo.',
			'settings.accounts.noKeyringInline' => 'Impossibile salvare gli accessi: il portachiavi di questo computer non è raggiungibile. Installa e avvia gnome-keyring, KWallet o KeePassXC, oppure sblocca quello che hai.',
			'settings.accounts.noSecureStorageInline' => 'Impossibile salvare gli accessi: l\'archiviazione sicura di questo computer non è raggiungibile.',
			'settings.station.title' => 'Configurazione Stazione & Controllo CAT',
			'settings.station.none' => 'Nessun apparato configurato',
			'settings.station.add' => 'Aggiungi',
			'settings.station.addTitle' => 'Aggiungi apparato',
			'settings.station.searchHint' => 'Cerca apparati',
			'settings.station.noMatches' => 'Nessun apparato corrispondente',
			'settings.station.detectedEquipment' => 'Apparati Rilevati',
			'settings.station.discoveryUnavailable' => ({required Object error}) => 'Impossibile mettersi in ascolto delle radio: ${error}',
			'settings.station.edit' => 'Modifica apparato',
			'settings.station.name' => 'Nome',
			'settings.station.nameDescription' => 'Come lo chiami tu — "Radio Sinistra". Opzionale.',
			'settings.station.transport' => 'Connessione',
			'settings.station.transportOther' => 'Altro…',
			'settings.station.speExpertNotes' => '- **Chiudi prima il programma Term di SPE.** La porta dell\'amplificatore accetta un solo programma alla volta, e le sue porte USB e RS-232 non possono essere usate contemporaneamente.\n- **Il comando Accendi tiene acceso l\'amplificatore.** Alza la linea DTR della porta e la mantiene alta, come fa il programma di SPE, e questo amplificatore lo ricorda, quindi a ogni connessione viene alzata di nuovo. Finché è alta, l\'interruttore di accensione dell\'amplificatore non può spegnerlo. Il comando Spegni la abbassa e spegne l\'amplificatore. Anche chiudere l\'app o scollegare il cavo può spegnerlo.\n- **L\'amplificatore sceglie da solo la banda** in base al CAT o ai dati di banda della radio, come fa senza l\'app. Banda Giù e Banda Su servono solo a cambiarla a mano.',
			'settings.station.serialTcpNotes' => 'Un bridge seriale di rete (ser2net, un server di porte seriali, socat) espone la porta seriale dell\'apparato su un socket TCP, e l\'app gli parla attraverso il bridge come attraverso un cavo. Inserisci l\'indirizzo e la porta del bridge, non quelli dell\'apparato.\n\n- **Solo modalità raw.** Un bridge in modalità telnet o RFC 2217 aggiunge i propri byte al flusso, che l\'apparato legge come dati senza senso. In ser2net, imposta l\'accepter della connessione su `tcp` semplice, senza `telnet`.\n- **È il bridge a impostare la velocità**, che deve corrispondere a quella dell\'apparato, come con un cavo. Imposta Velocità in Impostazioni Avanzate sullo stesso valore, così l\'app regola il proprio ritmo su quella linea. Anche una linea che l\'apparato richiede di mantenere alta, come RTS su un Kenwood o DTR su un amplificatore SPE, deve mantenerla il bridge: l\'app non può muoverla.\n- **Un client alla volta.** La maggior parte dei bridge accetta una sola connessione per porta e chiude subito qualsiasi altra. La connessione allora fallisce con il motivo indicato dal bridge oppure, quando non ne dà alcuno, dice che qualcos\'altro potrebbe avere la porta, come un logger, WSJT-X o rigctld in stazione.\n- **L\'app attende mezzo secondo dopo la connessione** prima di inviare qualcosa, mentre il bridge apre la porta seriale: un bridge scarta ciò che arriva prima.',
			'settings.station.serialTcpBaudRateDescription' => 'La velocità a cui il bridge fa funzionare la porta seriale della radio: la velocità CAT della radio. È l\'impostazione del bridge a determinarla; questa dice all\'app quanto è veloce quella linea.',
			'settings.station.moreBand' => 'Altro',
			'settings.station.host' => 'Indirizzo',
			'settings.station.hostDescription' => 'L\'hostname o l\'indirizzo IP della radio sulla tua rete.',
			'settings.station.port' => 'Porta',
			'settings.station.hostRequired' => 'L\'indirizzo è obbligatorio',
			'settings.station.portInvalid' => 'La porta deve essere tra 1 e 65535',
			'settings.station.listenPort' => 'Porta di Ascolto',
			'settings.station.listenPortDescription' => 'La porta verso cui invia l\'app che condivide il GPS.',
			'settings.station.listeningOn' => ({required Object port}) => 'In ascolto sulla porta ${port}',
			'settings.station.connect' => 'Connetti',
			'settings.station.disconnect' => 'Disconnetti',
			'settings.station.stopConnecting' => 'Interrompi il tentativo',
			'settings.station.remove' => 'Rimuovi',
			'settings.station.removeTitle' => ({required Object name}) => 'Rimuovere ${name}?',
			'settings.station.removeMessage' => 'Lo rimuove solo dall\'app. Le impostazioni dell\'apparato restano invariate.',
			'settings.station.unknownType' => ({required Object typeKey}) => 'Tipo di apparato non riconosciuto "${typeKey}"',
			'settings.station.report' => 'Segnala',
			'settings.station.reportTitle' => 'Segnala questa radio',
			'settings.station.reportIntro' => 'Dicci quale radio è davvero e com\'è andata. La tua segnalazione diventa una scheda letta dal team Ham2K, e ciò che scrivi su come l\'hai fatta funzionare potrebbe aiutare il prossimo operatore con lo stesso apparato.',
			'settings.station.reportManufacturer' => 'Produttore',
			'settings.station.reportManufacturerDescription' => 'Chi la produce — Icom, Yaesu, Kenwood, Elecraft…',
			'settings.station.reportManufacturerRequired' => 'Il produttore è obbligatorio',
			'settings.station.reportModel' => 'Modello',
			'settings.station.reportModelDescription' => 'Il modello, come lo chiama la radio stessa — "IC-7300", "FT-991A".',
			'settings.station.reportModelRequired' => 'Il modello è obbligatorio',
			'settings.station.reportOutcome' => 'Com\'è andata?',
			'settings.station.reportOutcomeWorks' => 'Ha funzionato bene',
			'settings.station.reportOutcomeIssues' => 'Ha funzionato, con problemi',
			'settings.station.reportOutcomeFails' => 'Non ha funzionato per niente',
			'settings.station.reportOutcomeRequired' => 'Per favore dicci com\'è andata',
			'settings.station.reportComments' => 'Commenti',
			'settings.station.reportCommentsPlaceholder' => 'Cosa ha funzionato, cosa no, qualsiasi cosa ti abbia sorpreso.',
			'settings.station.reportHints' => 'Suggerimenti per la risoluzione dei problemi',
			'settings.station.reportHintsPlaceholder' => 'Vuoi suggerire qualche consiglio per la risoluzione dei problemi ad altri utenti?',
			'settings.station.reportSend' => 'Invia segnalazione',
			'settings.station.reportSending' => 'Invio della segnalazione…',
			'settings.station.reportSent' => ({required Object ref}) => 'Grazie — la tua segnalazione è stata registrata come ${ref}.',
			'settings.station.reportSentNoRef' => 'Grazie — la tua segnalazione è stata inviata.',
			'settings.station.reportFailed' => ({required Object error}) => 'La segnalazione non è stata inviata: ${error}',
			'settings.station.troubleshootingNotes' => 'Note per la Risoluzione dei Problemi',
			'settings.station.mainVfo' => 'VFO Principale',
			'settings.station.serialPort' => 'Porta seriale',
			'settings.station.serialPortDescription' => 'La porta su cui appare l\'interfaccia CAT della radio.',
			'settings.station.serialPortRequired' => 'Scegli una porta seriale',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => 'porta ${n} di ${total}',
			'settings.station.serialPortSuggested' => 'suggerita',
			'settings.station.serialPortJustNow' => 'Connessa di recente',
			'settings.station.serialPortNoDriver' => 'nessun driver',
			'settings.station.serialDeviceRequest' => 'Aggiungi un dispositivo USB…',
			'settings.station.bleDevice' => 'Dispositivo Bluetooth LE',
			'settings.station.bleDeviceDescription' => 'Il bridge seriale attraverso cui è collegata la radio, come un LiNK500MP in Mode 4 o un adattatore seriale BLE.',
			'settings.station.bleScan' => 'Cerca dispositivi Bluetooth LE…',
			'settings.station.bleScanNoneFound' => 'Nessun dispositivo Bluetooth LE trovato. Controlla che il bridge sia acceso, vicino e nella sua modalità Bluetooth LE (Mode 4 su un LiNK500MP).',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'Impossibile eseguire la scansione Bluetooth LE: ${reason}',
			'settings.station.bleOff' => 'Il Bluetooth è disattivato.',
			'settings.station.bleDenied' => 'L\'autorizzazione Bluetooth non è stata concessa. Consentila nelle impostazioni di sistema, poi riprova.',
			'settings.station.bleUnsupported' => 'Questo dispositivo non ha il Bluetooth LE.',
			'settings.station.bleStarting' => 'Il Bluetooth si sta ancora avviando. Riprova tra un momento.',
			'settings.station.bleConnectFailed' => 'Impossibile raggiungere il dispositivo Bluetooth LE. Controlla che sia acceso, vicino e non connesso a un\'altra app.',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'Questo dispositivo Bluetooth LE non ha un servizio seriale che l\'app riconosca. Per favore segnalalo indicando i suoi servizi: ${services}',
			'settings.station.baudRate' => 'Velocità (baud)',
			'settings.station.baudRateDescription' => 'Deve corrispondere al menu CAT della radio. Se non corrisponde, la radio restituisce dati senza senso e nessun errore.',
			'settings.station.serialRtsHigh' => 'Mantieni RTS alto',
			'settings.station.serialRtsHighDescription' => 'Solo per una radio che attende RTS prima di rispondere, come una Yaesu con CAT RTS attivato. Su Digirig, SignaLink e la maggior parte dei cavi autocostruiti RTS è il PTT, e mantenerlo alto manda in trasmissione.',
			'settings.station.serialDtrHigh' => 'Mantieni DTR alto',
			'settings.station.serialDtrHighDescription' => 'Solo per un\'interfaccia CAT alimentata dal DTR, come alcuni cavi RS-232 per l\'FT-817. Su molti cavi DTR manipola il CW o attiva il PTT, e mantenerlo alto manda in trasmissione.',
			'settings.station.serialUsbDriver' => 'Driver del chip USB',
			'settings.station.serialUsbDriverDescription' => 'Automatico riconosce la maggior parte degli adattatori. Scegli il chip solo per un adattatore che l\'elenco delle porte indica senza driver — il nome è sulla confezione o in un elenco dei dispositivi USB.',
			'settings.station.serialUsbDriverAuto' => 'Automatico',
			'settings.station.civAddress' => 'Indirizzo CI-V della radio',
			'settings.station.civAddressDescription' => 'Esadecimale, come mostrato nel menu CI-V della radio. L\'IC-705 esce di fabbrica con A4.',
			'settings.station.civAddressInvalid' => 'Un indirizzo CI-V è di due cifre esadecimali, da 01 a FF',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'Slice ${letter} su questa app',
			'settings.station.flexSliceOnApp' => ({required Object letter, required Object app}) => 'Slice ${letter} su ${app}',
			'settings.station.flexSliceOnAppAt' => ({required Object letter, required Object app, required Object station}) => 'Slice ${letter} su ${app} presso ${station}',
			'settings.station.flexSliceAt' => ({required Object letter, required Object station}) => 'Slice ${letter} presso ${station}',
			'settings.station.flexNewSlice' => 'Nuova Slice',
			'settings.station.flexNewSliceRefused' => 'La radio non ha aperto una nuova slice',
			'settings.station.flexCloseSliceRefused' => 'La radio non ha chiuso la slice',
			'settings.station.flexStationRefused' => 'La radio ha rifiutato questa app come stazione',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'Trasmissione non avviata: si sta ancora cercando di raggiungere ${station}, che controlla la slice',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'Impossibile ascoltare qui: l\'uscita ${name} non è connessa',
			'settings.station.audioProblemOutputOpen' => 'Impossibile ascoltare qui: l\'uscita audio non si è aperta',
			'settings.station.audioProblemRoute' => 'Impossibile ascoltare qui: questa app non è riuscita a instradare il proprio audio',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'Impossibile ascoltare qui: la scheda audio ${name} non è connessa',
			'settings.station.audioProblemReceiveCardOpen' => 'Impossibile ascoltare qui: la sua scheda audio non si è aperta',
			'settings.station.audioProblemDaxChannels' => 'Impossibile ascoltare qui: tutti i canali DAX della radio sono occupati',
			'settings.station.audioProblemStream' => 'Impossibile ascoltare qui: la radio ha rifiutato il suo flusso audio',
			'settings.station.audioProblemStreamUnanswered' => 'Impossibile ascoltare qui: la radio non ha risposto alla richiesta del suo audio',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'Impossibile parlare qui: il microfono ${name} non è connesso',
			'settings.station.audioProblemMicrophoneOpen' => 'Impossibile parlare qui: il microfono non si è aperto',
			'settings.station.audioProblemTalkStream' => 'Impossibile parlare qui: la radio ha rifiutato il flusso del microfono',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'Impossibile parlare qui: la scheda audio ${name} non è connessa',
			'settings.station.audioProblemTalkCardOpen' => 'Impossibile parlare qui: la sua scheda audio non si è aperta',
			'settings.station.audioProblemTalkCardRefused' => 'Impossibile trasmettere: la radio non ha accettato l\'audio del computer',
			'settings.station.audioProblemTalkNotReady' => 'Impossibile parlare qui per ora: la radio non ha ancora accettato il flusso del microfono',
			'settings.station.audioProblemIpv4' => 'L\'audio non può passare da questo computer: raggiungi la radio tramite un indirizzo IPv4',
			'settings.station.audioProblemEngine' => 'L\'audio non può passare da questo computer: il motore audio di questa app non si è avviato',
			'settings.station.flexStationNameComputer' => 'Nome SmartSDR di questo computer',
			'settings.station.flexStationNameDevice' => 'Nome SmartSDR di questo dispositivo',
			'settings.station.flexStationNameDescription' => 'Il nome sotto cui SmartSDR e le altre stazioni della radio elencano le slice di questa app. Se lasciato vuoto, è il nome di questo sistema.',
			'settings.station.flexCloseSlice' => 'Chiudi Slice',
			'settings.station.flexSliceInvalid' => 'Scegli una delle slice della radio, da A a H',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'La slice ${letter} non è in uso su questa radio — scegli un\'altra slice, o creala in SmartSDR',
			'settings.station.listenToAudio' => 'Ascolta l\'Audio',
			'settings.station.fullDuplex' => 'Full Duplex',
			'settings.station.fullDuplexOn' => 'Le altre slice della radio continuano a ricevere mentre trasmette',
			'settings.station.fullDuplexOff' => 'Le altre slice della radio vengono silenziate mentre trasmette',
			'settings.station.fullDuplexRefused' => 'La radio ha rifiutato di cambiare il Full Duplex',
			'settings.station.audioMixing' => 'Mixaggio Audio',
			'settings.station.audioVolume' => 'Volume',
			'settings.station.audioOutput' => 'Uscita',
			'settings.station.audioOutputDefault' => 'L\'uscita predefinita del sistema',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name} (impossibile elencare i dispositivi)',
			'settings.station.audioOnThisComputer' => 'Su Questo Computer',
			'settings.station.audioOnThisDevice' => 'Su Questo Dispositivo',
			'settings.station.audioOnTheRadio' => 'Sulla Radio',
			'settings.station.audioThroughCard' => ({required Object name}) => 'Tramite ${name}',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}: ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'S',
			'settings.station.audioBalanceRightShort' => 'D',
			'settings.station.audioBalanceOf' => ({required Object name}) => 'Bilanciamento di ${name}',
			'settings.station.audioBalanceCentered' => 'Centrato',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '${percent}% a sinistra',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '${percent}% a destra',
			'settings.station.audioMute' => ({required Object name}) => 'Silenzia ${name}',
			'settings.station.audioUnmute' => ({required Object name}) => 'Riattiva l\'audio di ${name}',
			'settings.station.audioMixAllMuted' => 'Silenziato',
			'settings.station.audioMixMuted' => ({required Object names}) => 'Silenziati: ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name} (non connesso)',
			'settings.station.receiveAudioDelay' => 'Buffer massimo dell\'audio in ricezione',
			'settings.station.receiveAudioDelayDescription' => 'Di quanto l\'audio può restare indietro rispetto alla radio per assorbire i rallentamenti di una rete trafficata. Più corto è più immediato, ma si interrompe più spesso, soprattutto in Wi-Fi.',
			'settings.station.receiveAudioDelay40' => 'Corto, fino a 40 ms (rete cablata)',
			'settings.station.receiveAudioDelay100' => 'Medio, fino a 100 ms',
			'settings.station.receiveAudioDelay250' => 'Lungo, fino a 250 ms (Wi-Fi)',
			'settings.station.receiveAudioDelay500' => 'Lunghissimo, fino a 500 ms',
			'settings.station.microphone' => 'Microfono',
			'settings.station.microphoneDefault' => 'L\'ingresso predefinito del sistema',
			'settings.station.channelNotInUse' => 'non in uso',
			'settings.station.channelHeldByUnknown' => 'in uso da parte di un altro programma',
			'settings.station.flexNoSlices' => 'Questa radio non ha comunicato alcuna slice — controlla che SmartSDR sia in esecuzione e che questo client possa iscriversi',
			'settings.station.spectrumUnsupported' => 'Questa radio non invia lo spettro via CAT',
			'settings.station.spectrumRequiresBaud' => 'Richiede il CAT a 115200 bps',
			'settings.station.spectrumNoRadio' => 'Nessuna radio connessa',
			'settings.station.spectrumWaiting' => 'In attesa dello spettro della radio…',
			'settings.station.spectrumUnavailable' => 'La visualizzazione dello spettro non è disponibile',
			'settings.station.spectrumScopeUnavailable' => 'Questo SDR non è disponibile',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'Questo SDR sta seguendo ${radio}',
			'settings.station.spectrumFlexNoSlice' => 'Il Flex non ha una slice libera per mostrare la banda di questa radio',
			'settings.station.spectrumFlexNotConnected' => 'Il Flex non è connesso',
			'settings.station.spectrumFlexRefused' => 'Il Flex ha rifiutato di aprire una slice per mostrare la banda di questa radio',
			'settings.station.spectrumFlexSliceDisconnected' => 'Una delle slice del Flex è disconnessa',
			'settings.station.spectrumFlexOwnSlice' => 'Questa radio è una delle slice del Flex, con un proprio scope',
			'settings.station.spectrumNoDaxChannel' => 'Tutti i canali DAX IQ di questa radio sono in uso',
			'settings.station.spectrumNoPanadapter' => 'Questa slice non ha un panadapter sulla radio',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => 'La radio ha rifiutato un flusso DAX IQ (errore ${code})',
			'settings.station.spectrumNoUdp' => 'I dati dello spettro della radio non raggiungono questo dispositivo',
			'settings.station.spectrumTciNoIq' => 'Nessun IQ in arrivo dal server TCI. Thetis lo invia dalla versione 2.10.3.13 in poi.',
			'settings.station.spectrumK4Unavailable' => 'Impossibile ricevere lo spettro LAN del K4. Nuovo tentativo…',
			'settings.station.spectrumK4RemoteUnavailable' => 'Impossibile ricevere lo spettro remoto del K4',
			'settings.station.spectrumScopeRefused' => 'La radio ha rifiutato i comandi dello scope',
			'settings.station.spectrumOutOfRange' => 'Lo scope della radio è impostato fuori dall\'intervallo che può mostrare',
			'settings.station.spectrumBandUnsupported' => 'Lo scope della radio non può essere mostrato su questa banda',
			'settings.station.spectrumCropped' => ({required Object why}) => 'Ritagliato da una scansione più ampia. ${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => '${max} scansioni più strette di questa radio sono già in esecuzione',
			'settings.station.spectrumNoSweepToSpare' => 'La radio non ha altre scansioni disponibili',
			'settings.station.spectrumSweepFailed' => 'Questa scansione più stretta ha smesso di funzionare',
			'settings.station.civScopeAdjust' => 'Regola automaticamente il bandscope',
			'settings.station.civScopeAdjustApp' => 'Lascia che sia questa app a regolare il bandscope',
			'settings.station.civScopeAdjustRadio' => 'Usa le impostazioni del bandscope della radio così come sono',
			'settings.station.spectrumSdrNoRadio' => 'In attesa della frequenza della radio collegata…',
			'settings.station.spectrumSdrNotConnected' => 'L\'SDR non è connesso',
			'settings.station.spectrumSdrNoIf' => 'Imposta la frequenza IF della radio nelle impostazioni di questo SDR',
			'settings.station.spectrumSdrUnreachable' => 'L\'SDR non può sintonizzarsi dove si trova la radio, oppure un altro programma lo tiene sintonizzato altrove',
			'settings.station.spectrumSdrServerClosed' => 'La connessione al server SDR è terminata. Potrebbe essere occupato, non avere un ricevitore collegato o essere irraggiungibile',
			'settings.station.sdrTuning' => 'Ingresso antenna',
			'settings.station.sdrTuningDescription' => 'Da dove arriva il segnale del ricevitore. Con la propria antenna si sintonizza da solo per seguire la radio; sull\'uscita IF della radio resta sulla IF.',
			'settings.station.sdrTuningIndependent' => 'La propria antenna',
			'settings.station.sdrTuningIfTap' => 'L\'uscita IF della radio',
			'settings.station.sdrIfHz' => 'Frequenza IF (Hz)',
			'settings.station.sdrIfHzDescription' => 'Solo per un\'uscita IF: la frequenza a cui la sintonia della radio si trova sulla sua IF, ad esempio 68330000 su un FT-817.',
			'settings.station.sdrIfInverted' => 'IF invertita',
			'settings.station.sdrGainDb' => 'Guadagno (dB)',
			'settings.station.sdrGainDbDescription' => 'Lascia vuoto per il guadagno automatico del ricevitore.',
			'settings.station.sdrOffsetHz' => 'Offset di frequenza (Hz)',
			'settings.station.sdrOffsetHzDescription' => 'Aggiunto a ogni frequenza inviata al ricevitore, per un upconverter: 125000000 per un Ham It Up.',
			'settings.station.sdrPpm' => 'Correzione di frequenza (ppm)',
			'settings.station.rtlDirectSampling' => 'Campionamento diretto',
			'settings.station.rtlDirectSamplingDescription' => 'Per le HF con un RTL-SDR V3 senza upconverter. Un RTL-SDR V4 arriva alle HF anche senza.',
			'settings.station.rtlDirectSamplingOff' => 'Disattivato',
			'settings.station.rtlDirectSamplingI' => 'Ramo I',
			'settings.station.rtlDirectSamplingQ' => 'Ramo Q',
			'settings.station.rtlTcpNotAServer' => 'Questo non è un server rtl_tcp',
			'settings.station.rtlTcpNotes' => 'Si connette a un **server rtl_tcp che esegui tu stesso** sul computer a cui è collegata la chiavetta.\n\n- **Avvialo** con `rtl_tcp -a 0.0.0.0` così che le altre macchine possano raggiungerlo; sulla stessa macchina basta `rtl_tcp` da solo.\n- **La porta** è 1234 a meno che tu non l\'abbia avviato con `-p`.\n- **Un programma alla volta:** rtl_tcp serve un solo client. L\'app si connette solo mentre è aperta una visualizzazione dello spettro, e si scollega qualche secondo dopo la sua chiusura.\n- **Su Android**, l\'app *SDR driver* esegue lo stesso server sul telefono.',
			'settings.station.rspTcpNotes' => 'Si connette a un **server rsp_tcp che esegui tu stesso** sul computer a cui è collegato l\'RSP, con l\'API di SDRplay installata lì.\n\n- **Avvialo** con `rsp_tcp -a 0.0.0.0`.\n- **La porta** è 1234 a meno che tu non l\'abbia avviato con `-p`.\n- **Un programma alla volta:** il server accetta un solo client. L\'app si connette solo mentre è aperta una visualizzazione dello spettro.',
			'settings.station.spyServerNoDevice' => 'Lo SpyServer non ha un ricevitore collegato',
			'settings.station.spyServerNotAServer' => 'Questo non è uno SpyServer, o non è una versione con cui questa app può comunicare',
			'settings.station.spyServerGarbled' => 'Impossibile leggere il flusso dello SpyServer',
			'settings.station.spyServerNoSpectrum' => 'Lo SpyServer non sta inviando uno spettro',
			'settings.station.spyServerGain' => 'Passo di guadagno',
			'settings.station.spyServerGainDescription' => 'Da 0 fino al passo più alto del ricevitore. Lascia vuoto per mantenere il guadagno impostato sul server. Solo il primo programma connesso al server può cambiarlo.',
			'settings.station.sdrUsbSerial' => 'Numero di serie',
			'settings.station.sdrUsbSerialDescription' => 'Quale ricevitore, quando ne è collegato più di uno. Lascia vuoto per usare il primo trovato.',
			'settings.station.sdrUsbGain' => 'Passo di guadagno',
			'settings.station.sdrUsbGainDescription' => 'Da 0 a 21. Lascia vuoto per il guadagno automatico del ricevitore.',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => 'Impossibile aprire il ricevitore: ${why}',
			'settings.station.sdrUsbUnavailable' => 'Questa build dell\'app non può usare ricevitori via USB',
			'settings.station.sdrUsbSdrplayMissing' => 'L\'API di SDRplay non è installata. Installa il software di SDRplay per questo computer, poi riprova',
			'settings.station.sdrUsbSdrplayOnMac' => 'Su un Mac, un ricevitore SDRplay si connette tramite rsp_tcp: aggiungilo come SDRplay in rete',
			'settings.station.sdrUsbLost' => 'Il ricevitore si è fermato. È ancora collegato?',
			'settings.station.sdrUsbNotes' => 'Apre il ricevitore sulla USB di questo computer, senza altro software in esecuzione.\n\n- **Può usarlo un solo programma alla volta.** Chiudi prima SDR#, SDR++ o SpyServer.\n- **Su Windows**, se non viene trovato, il ricevitore ha bisogno del driver WinUSB: installalo con Zadig, o con l\'installer dei driver fornito con SDR#.\n- **Su Linux**, il ricevitore ha bisogno di una regola udev per essere aperto senza root, ad esempio in `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` per un Airspy R2 o Mini, e `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` per un Airspy HF+. Poi scollegalo e ricollegalo.',
			'settings.station.sdrUsbSdrplayNotes' => 'Apre un ricevitore SDRplay tramite l\'**API di SDRplay**, fornita con il software di SDRplay per Windows e Linux: installa prima quello.\n\n- **Può usarlo un solo programma alla volta.** Chiudi prima SDRuno, SDRconnect o SDR++.\n- **Su un Mac**, connetti invece il ricevitore tramite `rsp_tcp`, e aggiungilo come SDRplay in rete.\n- Un RSPduo viene usato come un solo ricevitore, sul suo primo tuner.',
			'settings.station.spyServerNotes' => 'Si connette allo **SpyServer di Airspy**, in esecuzione sul computer a cui è collegato il ricevitore, oppure a uno pubblico.\n\n- **La porta** è 5555 a meno che lo `spyserver.config` del server non dica altrimenti.\n- **Il server calcola lo spettro** e invia poche decine di kilobyte al secondo, quindi funziona anche via internet.\n- **Solo il primo programma connesso può risintonizzare il ricevitore.** Mentre ne è connesso un altro, la visualizzazione mostra solo ciò su cui il ricevitore è già sintonizzato.\n- **Se si connette e cade subito,** il server è pieno o non ha un ricevitore collegato.',
			'settings.station.n3fjpNoRig' => 'N3FJP non ha un\'interfaccia radio configurata, quindi segue ciò che viene digitato in N3FJP, non una radio',
			'settings.station.winkeyerKeyPort' => 'Uscita di manipolazione',
			'settings.station.winkeyerKeyPortDescription' => 'A quale dei due jack di uscita del keyer è collegata la tua radio.',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'Porta ${n}',
			'settings.station.winkeyerPtt' => 'Usa il PTT del keyer',
			'settings.station.winkeyerPttDescription' => 'Attiva la linea PTT sullo stesso jack, per un amplificatore o una radio che lo richiede. Lascia disattivato per una radio manipolata dal suo jack del tasto.',
			'settings.station.winkeyerNoAnswer' => 'Nessun WinKeyer ha risposto su questa porta',
			'settings.station.winkeyerStoppedAnswering' => 'Il WinKeyer ha smesso di rispondere durante l\'invio; il messaggio è stato scartato',
			'settings.station.icomControlPort' => 'Porta di controllo (UDP)',
			'settings.station.icomControlPortDescription' => 'La Control Port (UDP) della radio — 50001 a meno che non sia stata cambiata nelle sue impostazioni di rete, o inoltrata su un\'altra.',
			'settings.station.icomSerialPort' => 'Porta seriale (UDP)',
			'settings.station.icomSerialPortDescription' => 'La Serial Port (UDP) della radio — 50002 a meno che non sia stata cambiata nelle sue impostazioni di rete, o inoltrata su un\'altra.',
			'settings.station.icomPortsDiffer' => 'Le porte di controllo e seriale devono essere diverse',
			'settings.station.radioUser' => 'Nome utente della radio',
			'settings.station.radioPass' => 'Password della radio',
			'settings.station.radioLoginDescription' => 'Le credenziali di Network → Remote della radio, non la password del tuo WiFi.',
			'settings.station.radioUserRequired' => 'Il nome utente per il controllo remoto della radio è obbligatorio',
			'settings.station.connectFailedBridgeClosed' => 'Il bridge ha chiuso subito la connessione. Un altro programma in stazione potrebbe occupare la porta della radio: un logger, WSJT-X o rigctld.',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'Il bridge ha chiuso subito la connessione, dicendo “${said}”.',
			'settings.station.connectFailedBusy' => 'Il dispositivo è in uso',
			'settings.station.connectFailedDenied' => 'Accesso negato',
			'settings.station.connectFailedDevice' => 'Dispositivo non trovato',
			'settings.station.connectFailedUnsupported' => 'Nessun driver riconosce il chip di questo adattatore USB. Se sai quale chip è, sceglilo in Driver del chip USB nelle Impostazioni Avanzate.',
			'settings.station.connectFailedLines' => 'Impossibile mantenere RTS/DTR come impostati, quindi la porta è stata chiusa. Un altro programma potrebbe aver lasciato attivo l\'handshake hardware — scollega e ricollega il cavo.',
			'settings.station.connectFailedNetwork' => 'Impossibile trovare la radio sulla rete. Controlla il suo indirizzo e che sia accesa e raggiungibile.',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'La porta ${port} su questo dispositivo è già in uso. Chiudi qualsiasi altra cosa in ascolto su quella porta, oppure cambia porta.',
			'settings.station.connectFailedListen' => ({required Object port}) => 'Impossibile mettersi in ascolto sulla porta ${port}. Scegli una porta da 1024 a 65535.',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => 'Impossibile mettersi in ascolto sulla porta ${port}: ${detail}',
			'settings.station.gpsdNoDevice' => 'gpsd non ha un ricevitore GPS',
			'settings.station.gpsdSaid' => ({required Object message}) => 'gpsd ha rifiutato: ${message}',
			'settings.station.gpsWaiting' => 'In attesa di dati NMEA',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'La porta ${port} su questo dispositivo è già in uso, e le risposte arrivano lì. Chiudi qualsiasi altra cosa in ascolto su quella porta — compreso un altro nodo PstRotator — oppure cambia porta.',
			'settings.station.connectFailedTimeout' => 'La radio non ha risposto in tempo. Controlla che sia accesa e raggiungibile.',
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
			'settings.station.models.yaesuGeneric' => 'Yaesu - Generica',
			'settings.station.models.icomGeneric' => 'Icom - Generica',
			'settings.station.models.kenwoodGeneric' => 'Kenwood - Generica',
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
			'settings.station.models.elecraftGeneric' => 'Elecraft - Generica',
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
			'settings.station.models.rigctld' => 'Radio controllata via rigctld',
			'settings.station.models.rigctldNodeName' => 'La Mia Radio (via rigctld)',
			'settings.station.models.flrig' => 'Radio controllata via flrig',
			'settings.station.models.flrigNodeName' => 'La Mia Radio (via flrig)',
			'settings.station.models.hrd' => 'Radio controllata via Ham Radio Deluxe®',
			'settings.station.models.hrdNodeName' => 'La Mia Radio (via HRD)',
			'settings.station.models.n3fjp' => 'Radio controllata via N3FJP',
			'settings.station.models.n3fjpNodeName' => 'La Mia Radio (via N3FJP)',
			'settings.station.models.commander' => 'Radio controllata via DXLab Commander',
			'settings.station.models.commanderNodeName' => 'La Mia Radio (via Commander)',
			'settings.station.models.antenna' => 'Antenna',
			'settings.station.models.key' => 'Tasto CW',
			'settings.station.models.midiController' => 'Controller MIDI',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'Ricevitore GPS',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'Radio Simulata',
			'settings.station.models.placeholderRadioNodeName' => 'Radio Simulata',
			'settings.station.models.simulatedRotator' => 'Rotore Simulato',
			'settings.station.models.simulatedSwitch' => 'Commutatore d\'Antenna Simulato',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Commutatore Coassiale Sierra Radio CX-1',
			'settings.station.models.gs232a' => 'Interfaccia Rotore Yaesu GS-232A',
			'settings.station.models.pstRotator' => 'PstRotator (Controllo UDP)',
			'settings.station.models.buddihex' => 'Rotore da Palo BuddiHex (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Server Green Heron Everyware',
			'settings.station.models.everywareRotor' => 'Rotore Green Heron Everyware',
			'settings.station.models.everywareSwitch' => 'Commutatore Green Heron Everyware',
			'settings.station.models.everywareDirectional' => 'Commutatore direzionale Green Heron Everyware',
			'settings.station.models.otrsp' => 'Commutatore SO2R (OTRSP)',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer (qualsiasi ricevitore)',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'Rete/WiFi',
			'settings.station.transports.networkListen' => 'Rete/WiFi (Entrante)',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'Rete/WiFi Sicura',
			'settings.station.transports.usbSerial' => 'Seriale USB',
			'settings.station.transports.wifi' => 'Rete/WiFi',
			'settings.station.transports.bluetoothSerial' => 'Seriale Bluetooth',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'Seriale su TCP',
			'settings.station.transports.placeholder' => 'Segnaposto',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'Tramite il suo server Everyware',
			'settings.station.troubleshootingTitle' => 'Se la radio si connette ma non mostra la frequenza',
			'settings.station.ft891Troubleshooting' => 'La radio riceve i comandi ma non risponde. Quasi sempre è uno di questi casi:\n\n- **CAT RTS disattivato sulla radio, oppure Mantieni RTS alto attivato.** Con **CAT RTS** attivo (menu **05-08** dell\'FT-891), la radio resta muta finché RTS è basso — può rispondere una volta all\'apertura della porta, poi più nulla. Scegliendo la porta USB della radio stessa si attiva **Mantieni RTS alto** nelle Impostazioni Avanzate. Su un Digirig, un SignaLink o la maggior parte dei cavi autocostruiti RTS è il PTT, e mantenerlo alto manda in trasmissione il tuo trasmettitore: in quel caso disattiva invece CAT RTS sulla radio.\n- **La velocità deve corrispondere** al CAT RATE della radio (menu **05-06**). Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.',
			'settings.station.yaesuBinaryTroubleshootingTitle' => 'Se la radio si connette ma non mostra la frequenza',
			'settings.station.yaesuBinaryTroubleshooting' => 'Questa radio usa il vecchio CAT Yaesu a cinque byte, e non risponde affatto quando qualcosa non va. Quasi sempre è uno di questi casi:\n\n- **Il cavo deve convertire i livelli.** Il jack CAT sul retro non è RS-232 né USB; serve un CT-62 o un adattatore equivalente. Un semplice cavo audio o dati non funziona per il CAT.\n- **La velocità deve corrispondere** al menu CAT RATE della radio (**#14** su un FT-817, **#19** su un FT-857 o FT-897). Se non corrisponde, la radio non restituisce nulla, e mai un errore.\n- **Non lasciare mai che qualcosa alzi RTS o DTR su questa porta.** Sulla maggior parte dei cavi per queste radio quelle linee sono PTT e manipolazione. L\'eccezione è una vecchia interfaccia alimentata dal DTR: per quella attiva **Mantieni DTR alto** nelle Impostazioni Avanzate.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n\nQuesto driver è stato scritto a partire dalla tabella CAT pubblicata da Yaesu e non è stato provato su nessuna di queste radio. Se funziona solo in parte, vale la pena segnalarlo.',
			'settings.station.tenTecTroubleshootingTitle' => 'Se la radio si connette ma non mostra la frequenza',
			'settings.station.tenTecEagleTroubleshooting' => '- **La porta USB-B sul retro è il collegamento CAT.** La radio appare come porta seriale USB; su Windows serve il driver USB to UART di Ten-Tec, che in Gestione dispositivi appare come "USB to UART (COMx)".\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta, e così anche il programma di aggiornamento firmware di Ten-Tec.\n- **Impostare la larghezza del filtro dall\'app la toglie alla manopola BW** finché la radio non viene spenta e riaccesa. La radio funziona così.\n\nQuesto driver è stato scritto a partire dalla guida di riferimento per programmatori di Ten-Tec. Se funziona solo in parte, vale la pena segnalarlo, indicando la versione del firmware dal menu della radio.',
			'settings.station.tenTecOrionTroubleshooting' => '- **Usa un cavo seriale DB-9 diritto** verso la porta SERIAL DATA, non un null-modem.\n- **Questa voce mantiene RTS alto**, perché l\'Orion usa RTS e CTS come handshake. Su un\'interfaccia che attiva il PTT da RTS, come un Digirig, disattiva Mantieni RTS alto nelle Impostazioni Avanzate, altrimenti la radio trasmette appena l\'app si connette.\n- **Il CW dall\'app richiede il keyer interno della radio attivo.** Se è disattivato, la radio ignora ciò che l\'app invia.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n\nQuesto driver è stato scritto a partire dalla guida di riferimento per programmatori di Ten-Tec e non è stato provato su un Orion. Se funziona solo in parte, vale la pena segnalarlo, indicando la versione del firmware dal menu della radio.',
			'settings.station.tenTecNoCw' => 'Il firmware di questa radio non accetta il CW dall\'app. Ten-Tec lo ha aggiunto nel firmware Orion 1.366.',
			'settings.station.tenTecKeyerOff' => 'Il keyer interno della radio è disattivato, quindi ignora il CW inviato dall\'app. Attiva il keyer nel menu della radio.',
			'settings.station.guohetecTroubleshootingTitle' => 'Se la radio si connette ma non mostra la frequenza',
			'settings.station.guohetecTroubleshooting' => 'Il Q900 ha due protocolli CAT, e questa voce usa quello nativo invece dell\'imitazione dell\'FT-817. Scegli qui **Guohetec Q900**, non un FT-817 — l\'imitazione supporta meno comandi, e la radio non dice quale sta usando.\n\n- **Il cavo USB-C è il collegamento CAT**, e collega anche la scheda audio. Su questo la velocità non conta; la porta ignora qualunque valore impostato.\n- **Non lasciare mai che qualcosa alzi RTS o DTR su questa porta.** Su un cavo seriale quelle linee sono PTT e manipolazione.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n- **Una radio di seconda generazione si comporta diversamente** da una di prima. Tieni premuto Menu, poi About: HW 2.0 è la seconda generazione.\n\nQuesto driver è stato scritto a partire dal protocollo pubblicato dal produttore e non è stato provato su nessuna di queste radio. Se funziona solo in parte, vale la pena segnalarlo.',
			'settings.station.thetisTroubleshootingTitle' => 'Se la radio non si connette, o si connette ma non segue',
			'settings.station.thetisTroubleshooting' => 'Si connette a **Thetis**, il programma che gestisce la radio, non alla radio stessa: un ANAN non ha un CAT proprio.\n\n- **Il server CAT di Thetis deve essere in esecuzione.** In Thetis, Setup → Serial/Network/Midi CAT → Network, spunta **Server Running**. Non è il server TCI, che è un\'altra cosa.\n- **La porta** è 13013 a meno che tu non l\'abbia cambiata lì.\n- **Da un altro computer**, il server di Thetis deve essere in ascolto sul suo indirizzo di rete anziché su 127.0.0.1, e il suo firewall deve lasciar passare la porta.\n- **La potenza nominale** è quella erogata a pieno pilotaggio: 100 W sulla maggior parte degli ANAN, 200 W sull\'8000DLE, 10 W sul 10E. L\'app imposta la potenza come frazione di questa.\n- **I messaggi CW escono tramite il keyer CWX di Thetis.** Se uno non esce, apri la finestra CWX in Thetis e riprova.\n\nQuesta voce è stata scritta a partire dal riferimento CAT pubblicato di Thetis e non è stata provata su una radio. Se funziona solo in parte, vale la pena segnalarlo.',
			'settings.station.tciTroubleshootingTitle' => 'Se la radio non si connette, o si connette ma non segue',
			'settings.station.thetisTciTroubleshooting' => 'Si connette a **Thetis**, il programma che gestisce la radio, tramite **TCI**, non alla radio stessa: un ANAN non ha un CAT proprio. Il **server TCI** di Thetis deve essere in esecuzione; si configura nel Setup di Thetis, separatamente dal suo server CAT TCP/IP. Il bandscope richiede Thetis 2.10.3.13 o successivo.',
			'settings.station.expertSdrTciTroubleshooting' => 'Si connette a **ExpertSDR3**, il programma che gestisce la radio, tramite **TCI**. Il **server TCI** di ExpertSDR3 deve essere attivato nelle sue impostazioni.',
			'settings.station.tciTroubleshooting' => '- **La porta** è 50001 a meno che tu non l\'abbia cambiata lì. ExpertSDR2 usava 40001.\n- **Da un altro computer**, il server deve essere in ascolto sul suo indirizzo di rete anziché su 127.0.0.1, e il suo firewall deve lasciar passare la porta.\n- **La potenza nominale** è quella erogata a pieno pilotaggio. L\'app imposta la potenza come frazione di questa.\n\nQuesta voce è stata scritta a partire dalla specifica TCI e non è stata provata su una radio. Se funziona solo in parte, vale la pena segnalarlo.',
			'settings.station.yaesuTroubleshootingTitle' => 'Se la radio si connette ma non mostra la frequenza',
			'settings.station.yaesuTroubleshooting' => 'La radio riceve i comandi ma non risponde. Quasi sempre è uno di questi casi:\n\n- **CAT RTS deve essere su OFF sulla radio.** Se è attivo, la radio attende una linea di handshake che l\'app mantiene bassa. Su un Digirig, un SignaLink o la maggior parte dei cavi autocostruiti quella stessa linea è il PTT, quindi alzarla manderebbe in trasmissione il tuo trasmettitore. Sulla porta USB della radio stessa, l\'alternativa è **Mantieni RTS alto** nelle Impostazioni Avanzate. Dove si trova questa impostazione dipende dal modello (menu **05-08** su un FT-891).\n- **La velocità deve corrispondere** al menu CAT RATE della radio. Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n- **I modi seguono la tabella dell\'FT-891.** La maggior parte della gamma Yaesu vi corrisponde, ma una radio che numera i modi in modo diverso mostrerà e imposterà quello sbagliato per quei modi. La frequenza non ne risente.',
			'settings.station.ftdx3000Troubleshooting' => '**Il menu 037 CAT SELECT deve essere su USB** per il CAT tramite la porta USB della radio; se è impostato su RS232C, il CAT è sul connettore posteriore.\n\nQuesta voce è stata scritta in base alla documentazione CAT pubblicata e non è stata provata su un FTDX3000. Se funziona solo in parte, vale la pena segnalarlo.',
			'settings.station.yaesuRs232Troubleshooting' => 'La radio riceve i comandi ma non risponde. Quasi sempre è uno di questi casi:\n\n- **Il connettore CAT è RS-232.** Servono un adattatore USB-seriale e un cavo DB-9 diritto — un cavo null-modem scambia le linee, e la radio non riceve mai nulla.\n- **CAT RTS deve essere su OFF sulla radio.** Se è attivo, la radio attende una linea di handshake che l\'app mantiene bassa, a meno che **Mantieni RTS alto** non sia attivo nelle Impostazioni Avanzate.\n- **La velocità deve corrispondere** al menu CAT RATE della radio. Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n\nQuesta voce è stata scritta in base alla documentazione CAT pubblicata e non è stata provata su nessuna di queste radio. Se funziona solo in parte, vale la pena segnalarlo.',
			'settings.station.yaesuUsbTroubleshooting' => 'La radio riceve i comandi ma non risponde. Quasi sempre è uno di questi casi:\n\n- **Usa la prima delle due porte USB della radio.** Il CAT è normalmente sulla prima (la porta COM **Enhanced** su Windows); la seconda (**Standard**) è per il PTT e la manipolazione. Il selettore indica la prima ogni volta che riesce a distinguerle.\n- **CAT RTS disattivato sulla radio, oppure Mantieni RTS alto attivato.** Con il menu **CAT RTS** della radio attivo, la radio resta muta finché RTS è basso — può rispondere una volta all\'apertura della porta, poi più nulla. Scegliendo la porta USB della radio stessa si attiva **Mantieni RTS alto** nelle Impostazioni Avanzate. Su un Digirig, un SignaLink o la maggior parte dei cavi autocostruiti RTS è il PTT, e mantenerlo alto manda in trasmissione il tuo trasmettitore: in quel caso disattiva invece CAT RTS sulla radio.\n- **La velocità deve corrispondere** al menu CAT RATE della radio. Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.',
			'settings.station.k4SerialNotes' => 'Collega la presa USB-B (PC) posteriore del K4. Per il CAT vanno bene sia USB-PC1 sia USB-PC2; scegli una porta libera e usa la stessa velocità della sua impostazione Serial USB-PCn: Baud Rate sulla radio. Questa app precompila 38400; cambiala se necessario. Un\'altra applicazione deve usare l\'altra porta o l\'Ethernet.\n\nQuesta connessione controlla la radio e i suoi keyer; non invia audio a questa app.',
			'settings.station.k4TcpNotes' => 'Collega la presa Ethernet del K4 alla tua rete locale. Inserisci il suo hostname o indirizzo IP e la porta CAT 9200. Questa app usa lo stesso host sulla porta fissa 9201 quando è visibile un panadapter o un waterfall; cambiare la porta CAT non cambia la porta dello spettro.\n\nLo spettro mostra il ricevitore principale. I controlli di zoom, regolazione del riferimento e velocità influiscono solo sulla visualizzazione in questa app. Lo streaming audio non è supportato.',
			'settings.station.k4PowerTimeout' => 'La potenza del K4 non è stata cambiata perché la radio non ha confermato il suo intervallo di potenza in uscita. Riprova.',
			'settings.station.k4RemoteNotes' => 'Abilita l\'accesso remoto sul tuo K4 e inserisci la sua password di rete. Main e Sub condividono un\'unica connessione cifrata per il controllo della radio e lo spettro. La porta predefinita è 9204; quando ti connetti da remoto, inserisci la porta che hai inoltrato.\n\nLa riproduzione audio e lo streaming del microfono non sono supportati.',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'Il ricevitore Sub del K4 è spento',
			'settings.station.k4RemotePasswordRequired' => 'Inserisci la password di rete del K4 per connetterti in modo sicuro.',
			'settings.station.k4RemoteHandshakeFailed' => 'Impossibile stabilire una connessione sicura con il K4. Controlla la sua password di rete e le impostazioni di accesso remoto.',
			'settings.station.k4RemoteUnreachable' => 'Impossibile raggiungere la connessione sicura del K4. Controlla il suo indirizzo, la porta e le impostazioni di accesso remoto.',
			'settings.station.k4PowerRange' => 'La potenza del K4 deve essere di 0,1–110 W, oppure di 0,0001–0,01 W quando è attiva l\'uscita in milliwatt del transverter.',
			'settings.station.k3CwVoxOff' => 'Il VOX è disattivato per il CW, quindi la radio emette solo il sidetone. Premi VOX sulla radio per andare in aria.',
			'settings.station.elecraftTroubleshootingTitle' => 'Se la radio si connette ma non mostra la frequenza',
			'settings.station.elecraftTroubleshooting' => 'Gli apparati Elecraft usano il CAT Kenwood, e sia un KX2 sia un KX3 sono stati provati così — VFO in entrambe le direzioni, cambio di modo e zero-beat in CW, tutto funzionante.\n\nSe la radio non risponde, quasi sempre è uno di questi casi:\n\n- **La velocità deve corrispondere** a quella impostata in **RS232** nel menu della radio. Escono di fabbrica a 38400. Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n\n**Se la frequenza è giusta ma il modo è sbagliato**, faccelo sapere. Le voci KX2 e KX3 leggono il modo da una posizione nella risposta di stato della radio che abbiamo fissato in base agli apparati visti finora, e un firmware che lo mette altrove lo scopriamo solo tramite una segnalazione.\n\nPer il K3 non abbiamo ancora segnalazioni, né positive né negative, quindi se ne usi uno per favore facci sapere cosa succede. Il K4 ha una voce propria.',
			'settings.station.lab599TroubleshootingTitle' => 'Se la radio si connette ma non mostra la frequenza',
			'settings.station.lab599Troubleshooting' => 'La serie TX-500 usa il CAT Kenwood. Frequenza e modo sono stati provati tramite un LiNK500MP; potenza e strumenti sono scritti in base alla documentazione CAT di Lab599, quindi per favore segnala cosa succede, che funzioni o no.\n\n- **La velocità deve corrispondere** all\'impostazione CAT della radio, 9600 se non l\'hai cambiata. Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Scegli il protocollo CAT sulla radio.** TS-2000 copre frequenza, modo e potenza. LAB599 permette inoltre all\'app di mettere la radio in DIG, di vedere quando trasmette in DIG e di leggere la sua tensione di alimentazione.\n- **Tramite un LiNK500MP**, tieni premuta la manopola del VFO per circa tre secondi per passare il controllo CAT all\'interfaccia.\n- **Imposta la modalità del LiNK500MP in base alla connessione**: Mode 3 per il Bluetooth, Mode 4 per il Bluetooth LE. In qualsiasi altra modalità una scansione Bluetooth LE non lo trova.\n- **Via Bluetooth**, il LiNK500MP si associa come due porte seriali e il CAT passa solo su una. Se la radio resta muta, scegli l\'altra.',
			'settings.station.lab599TroubleshootingIos' => 'La serie TX-500 usa il CAT Kenwood. Frequenza e modo sono stati provati tramite un LiNK500MP; potenza e strumenti sono scritti in base alla documentazione CAT di Lab599, quindi per favore segnala cosa succede, che funzioni o no.\n\n- **Imposta il LiNK500MP su Mode 4**, la sua modalità Bluetooth LE, prima di cercarlo. In qualsiasi altra modalità un iPhone o un iPad non riesce a trovarlo.\n- **Passa il controllo CAT al LiNK500MP**: tieni premuta la manopola del VFO della radio per circa tre secondi.\n- **Scegli il protocollo CAT sulla radio.** TS-2000 copre frequenza, modo e potenza. LAB599 permette inoltre all\'app di mettere la radio in DIG, di vedere quando trasmette in DIG e di leggere la sua tensione di alimentazione.',
			'settings.station.rgoTroubleshootingTitle' => 'Se la radio si connette ma non mostra la frequenza',
			'settings.station.rgoTroubleshooting' => 'L\'RGO ONE usa il CAT Kenwood sulla sua porta USB, con firmware 1.11 o successivo (il menu 37 mostra il tuo). Frequenza, modo, trasmissione, potenza, S-meter e manipolazione CW sono stati tutti provati sulla radio.\n\n- **Usa la porta USB.** Compare come porta seriale e risponde a qualsiasi velocità: il menu 22 imposta solo la velocità della porta CAT TTL posteriore.\n- **Lascia disattivati Mantieni RTS alto e Mantieni DTR alto** (nelle Impostazioni Avanzate). Con i menu 32 e 33 attivi, la radio manipola il CW da DTR e trasmette su RTS.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.',
			'settings.station.kenwoodTroubleshootingTitle' => 'Se la radio si connette ma non mostra la frequenza',
			'settings.station.kenwoodTroubleshooting' => 'Questo driver è collaudato con i Kenwood TS-590SG e TS-480, i QRP Labs QMX e QCX-mini e gli Elecraft KX2 e KX3. Il resto della gamma è scritto in base alla documentazione CAT pubblicata, quindi per favore segnala cosa succede, che funzioni o no.\n\nSe la radio non risponde, quasi sempre è uno di questi casi:\n\n- **La velocità deve corrispondere** al menu CAT della radio. Se non corrisponde, la radio risponde con dati senza senso o con niente, e mai con un errore.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.\n- **Alcuni apparati richiedono che il CAT sia abilitato** nel menu prima di rispondere.\n- **Le radio Kenwood attendono RTS**: la loro porta CAT lo usa come handshake, quindi Mantieni RTS alto (nelle Impostazioni Avanzate) deve essere attivo. Una connessione configurata prima che fosse attivo per impostazione predefinita potrebbe averlo disattivato. Su un Digirig o un altro cavo che attiva il PTT da RTS, disattivalo, altrimenti la radio trasmette.\n\n**Diversi front-end SDR usano questo stesso protocollo**, quindi vale la pena provare questa voce anche per quelli; gli apparati Elecraft sono elencati a parte, sotto Elecraft. Se la frequenza è giusta ma il modo è sbagliato o manca, è l\'unica parte che varia all\'interno della gamma — l\'app lo ricava dalla radio e, se non ci riesce, lo chiede direttamente, quindi il modo potrebbe semplicemente arrivare in ritardo.',
			'settings.station.statusConnected' => 'Connesso',
			'settings.station.statusLost' => 'Disconnesso',
			'settings.station.notConfigured' => 'Non configurato',
			'settings.station.currentConfiguration' => 'Configurazione Attuale',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => 'Messaggi in coda invece di interrompere',
			'settings.station.so2rQueueMessagesDescription' => 'Con due radio, un messaggio per una attende mentre l\'altra sta trasmettendo, invece di interromperla.',
			'settings.station.so2rSwitch' => 'Commutatore SO2R',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => 'Integrato in ${radio}',
			'settings.station.so2rSwitchComputer' => 'Questo Computer',
			'settings.station.so2rSwitchSettings' => 'Impostazioni del commutatore SO2R',
			'settings.station.so2rStereo' => 'Stereo: Radio A a sinistra, Radio B a destra',
			'settings.station.so2rListenWhileTransmitting' => 'Ascolta l\'altra radio durante la trasmissione',
			'settings.station.noRadioBSelected' => 'Nessuna Radio B selezionata',
			'settings.station.radioMode' => 'Modo della Radio',
			'settings.station.keyerNotSupported' => 'Non supportato dalla radio attuale',
			'settings.station.catControlPreferences' => 'Preferenze del Controllo CAT',
			'settings.station.chooseTransceiver' => 'Scegli il ricetrasmettitore',
			'settings.station.configurationSection' => 'Maggiori dettagli',
			'settings.station.noTransceiverSelected' => 'Nessun ricetrasmettitore selezionato',
			'settings.station.makeMainVfo' => ({required Object name}) => 'Usa ${name} per il VFO principale',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, zero: 'Nessun ricetrasmettitore', one: '${count} ricetrasmettitore', other: '${count} ricetrasmettitori', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} antenna', other: '${count} antenne', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} altro dispositivo', other: '${count} altri dispositivi', ), 
			'settings.station.equipmentInventory' => 'Inventario Apparati',
			'settings.station.equipmentInUse' => 'Controlli Radio',
			'settings.station.noTransceiver' => 'Nessuno',
			'settings.station.peerRadioNotAvailable' => 'Non disponibile',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => 'Su ${device}',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} è su un altro dispositivo',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'Questa radio è connessa a ${device}. La sua connessione e le sue impostazioni si configurano su quel dispositivo.',
			'settings.station.antennaInUse' => 'Antenna in Uso',
			'settings.station.loggedKey' => 'Tasto in Uso',
			'settings.station.chooseLocationSource' => 'Scegli da dove proviene la posizione',
			'settings.station.locationFromThis' => ({required Object name}) => 'Prendi la posizione da ${name}',
			'settings.station.systemLocation.windows' => 'Servizi di Posizione di Windows',
			'settings.station.systemLocation.macos' => 'Servizi di Localizzazione di macOS',
			'settings.station.systemLocation.linux' => 'Servizi di Posizione di Linux',
			'settings.station.systemLocation.browser' => 'Posizione del Browser',
			'settings.station.systemLocation.device' => 'Posizione del Dispositivo',
			'settings.station.scopeInUse' => 'Sorgente dello Spettro',
			'settings.station.scopeRadiosOwn' => 'Lo scope della radio stessa',
			'settings.station.split' => 'Split',
			'settings.station.splitSwap' => 'Scambia A/B',
			'settings.station.splitCopy' => 'Copia A in B',
			'settings.station.splitMode' => 'Modalità',
			'settings.station.splitNormal' => 'Normale',
			'settings.station.splitNormalDetail' => 'Normale (RX su A, TX e sintonia su B)',
			'settings.station.splitRunning' => 'Running',
			'settings.station.splitRunningDetail' => 'Running (RX e sintonia su A, TX su B)',
			'settings.station.secondReceiver' => 'Secondo Ricevitore',
			'settings.station.secondReceiverFollows' => 'Il Secondo Ricevitore Segue',
			'settings.station.secondReceiverFollowsNothing' => 'Niente, sintonia indipendente',
			'settings.station.secondReceiverFollowsReceive' => 'La frequenza di ricezione',
			'settings.station.secondReceiverFollowsTransmit' => 'La frequenza di trasmissione',
			'settings.station.keyInUse' => 'Manipolazione CW',
			'settings.station.phoneKeying' => 'Keyer in Fonia',
			'settings.station.phoneKeyingNone' => 'Nessuno',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => 'Memorie in ${radio}',
			'settings.station.phoneKeyingComputer' => 'Audio in questo computer',
			'settings.station.phoneKeyingComputerWords' => 'Audio e parole in questo computer',
			'settings.station.phoneKeyingOff' => 'Il keyer in fonia è disattivato',
			'settings.station.computerVoiceSettings' => 'Audio del Computer',
			'settings.station.cwKeyingOptions' => 'Opzioni di Manipolazione CW',
			'settings.station.noneSelected' => 'Nessuno',
			'settings.station.moreSettings' => 'Altre Impostazioni',
			'settings.station.icomCivTroubleshootingTitle' => 'Se appaiono due porte seriali per la stessa radio',
			'settings.station.icomCivTroubleshooting' => 'Diverse radio Icom, tra cui l\'IC-705, presentano **due** porte seriali USB contemporaneamente (Icom le chiama Port A e Port B), entrambe impostate su CI-V per impostazione predefinita. Né questa app né il tuo sistema operativo possono distinguerle in altro modo: lo stesso ID vendor/prodotto USB appare semplicemente due volte, a volte contrassegnato qui con il suffisso `#2`. **Port A di solito è quella giusta** — normalmente la prima elencata dal tuo sistema operativo o dal browser, e dove questa app riesce a distinguere le due porte la contrassegna come suggerita. Se i comandi partono e la radio non risponde mai, prova poi l\'altra porta.',
			'settings.station.civAddressTroubleshootingTitle' => 'Se la radio non risponde mai',
			'settings.station.civAddressTroubleshooting' => '- **L\'indirizzo CI-V deve corrispondere** al menu della radio. Questa voce precompila l\'indirizzo con cui il modello esce di fabbrica, ma un apparato che condivide un bus CI-V è proprio il caso in cui viene cambiato. Un frame inviato all\'indirizzo sbagliato viene ignorato in silenzio, e sembra in tutto e per tutto un cavo guasto.\n- **La velocità deve corrispondere** al CI-V BAUD RATE della radio (su USB, CI-V USB Baud Rate). Imposta sulla radio lo stesso valore mostrato qui, **non Auto**. Con Auto alcune radio, tra cui l\'IC-7300, si connettono e poi smettono di rispondere dopo un minuto circa.\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **L\'indirizzo CI-V deve corrispondere** al menu della radio. Questa voce precompila l\'indirizzo con cui il modello esce di fabbrica, ma un apparato che condivide un bus CI-V è proprio il caso in cui viene cambiato. Un frame inviato all\'indirizzo sbagliato viene ignorato in silenzio, e sembra in tutto e per tutto un cavo guasto.\n${speed}\n- **Un\'altra app potrebbe occupare la porta**: WSJT-X, fldigi e rigctld la tengono tutti aperta.',
			'settings.station.icomUsbSpeedFollows' => '- **Non c\'è alcuna velocità da impostare.** Via USB questa radio comunica alla velocità usata dal computer, qualunque sia, e questa voce usa sempre 115200, la velocità che serve allo scope.',
			'settings.station.ic7610UsbSpeed' => '- **Imposta CI-V USB Baud Rate su 115200**, la velocità che questa voce usa sempre perché serve allo scope — **non Auto**. Una radio impostata su qualsiasi altra velocità risponde con il silenzio.',
			'settings.station.civTransceiveTitle' => 'Se l\'app è lenta a seguire la radio',
			'settings.station.civTransceive' => 'Se l\'app impiega diversi secondi a mostrare un cambio di frequenza o di modo fatto sulla radio, attiva l\'impostazione **CI-V Transceive** della radio (sulla maggior parte dei modelli attuali, in SET > Connectors > CI-V). Quando è attiva, la radio comunica ogni cambiamento nel momento in cui avviene. Quando è disattivata, l\'app vede un cambiamento solo la volta successiva in cui lo chiede, ogni pochi secondi.',
			'settings.station.ic7300Mk2Note' => '\n- L\'**IC-7300 MK2** esce di fabbrica con l\'indirizzo `B6`, non il `94` precompilato qui — scegli invece la voce IC-7300 MK2.',
			'settings.station.ic705PortNote' => '\n- L\'**IC-705** presenta due porte seriali USB, entrambe con il nome della radio. Il CI-V è sulla **prima**, che il selettore indica ogni volta che riesce a distinguerle.',
			'settings.station.ic7760PortNote' => '\n- L\'**IC-7760** usa il CI-V sulla **Port A** delle due porte seriali USB che presenta.',
			'settings.station.x6100PortNote' => '\n- L\'**X6100** usa il CI-V sulla sua porta **DEV** — la seconda delle due porte seriali che presenta, e quella che il selettore indica.',
			'settings.station.rigctldTroubleshootingTitle' => 'Se l\'app non riesce a connettersi',
			'settings.station.rigctldTroubleshooting' => 'Questa voce si connette a un **demone rigctld che esegui tu**, non direttamente alla radio — è il backend di Hamlib a comunicare con la radio, e supporta centinaia di modelli.\n\n- **Il demone deve essere già in esecuzione**, ad es. `rigctld -m 1035 -r /dev/ttyUSB0`. Trova il numero di modello della tua radio con `rigctl -l`.\n- **Da un\'altra macchina**, avvialo con `-T 0.0.0.0`: per impostazione predefinita rigctld accetta connessioni solo dalla macchina su cui è in esecuzione.\n- **La porta** è 4532, a meno che tu non abbia avviato il demone con `-t`.\n- Una volta connesso, se manca la frequenza di solito è il demone stesso che non riesce a raggiungere la radio. Provalo con `rigctl -m 2 f` sulla macchina del demone.',
			'settings.station.flrigTroubleshootingTitle' => 'Se l\'app non riesce a connettersi',
			'settings.station.flrigTroubleshooting' => 'Questa voce si connette a un **programma flrig che esegui tu**, non direttamente alla radio — flrig comunica con la radio e supporta la maggior parte di marche e modelli.\n\n- **flrig deve essere già in esecuzione**, con il suo ricetrasmettitore configurato e connesso.\n- **La porta** è 12345 a meno che tu non l\'abbia cambiata nella configurazione di flrig (Config → Setup → Server).\n- **Da un\'altra macchina**, assicurati che il server di flrig sia raggiungibile. È in ascolto su tutte le interfacce, ma il tuo firewall potrebbe non essere d\'accordo.\n- Una volta connesso, se manca la frequenza di solito è flrig stesso che non riesce a raggiungere la radio. Controlla che il display di flrig segua la manopola di sintonia.',
			'settings.station.hrdTroubleshootingTitle' => 'Se l\'app non riesce a connettersi',
			'settings.station.hrdTroubleshooting' => 'Questa voce si connette a **Rig Control di Ham Radio Deluxe, in esecuzione sul tuo computer**, non direttamente alla radio — HRD comunica con la radio.\n\n- **Rig Control deve essere già in esecuzione** e connesso alla radio.\n- **Il suo IP server deve essere abilitato.** Rig Control comunica con gli altri programmi solo attraverso di esso.\n- **La porta** è 7809 a meno che tu non l\'abbia cambiata nelle impostazioni dell\'IP server.\n- **Da un\'altra macchina**, assicurati che il tuo firewall lasci passare la connessione.\n\nQuesta voce è stata scritta a partire dalle descrizioni pubblicate del protocollo di HRD e non è stata provata con HRD. Se funziona solo in parte, vale la pena segnalarlo.',
			'settings.station.n3fjpTroubleshootingTitle' => 'Se l\'app non riesce a connettersi',
			'settings.station.n3fjpTroubleshooting' => 'Questa voce si connette a **un programma di logging N3FJP in esecuzione sul tuo computer**, non direttamente alla radio — N3FJP comunica con la radio.\n\n- **L\'API del programma deve essere attiva**: Settings → Application Program Interface, spunta **TCP API Enabled**.\n- **La porta** è 1100 a meno che tu non l\'abbia cambiata lì.\n- **N3FJP deve avere un\'interfaccia radio configurata** per seguire o sintonizzare la radio. Senza, riporta solo ciò che viene digitato nella sua finestra di inserimento.\n- N3FJP riporta solo banda, modo e frequenza: niente potenza, niente stato di trasmissione.\n\nQuesta voce è stata scritta a partire dall\'API pubblicata di N3FJP e non è stata provata con N3FJP. Se funziona solo in parte, vale la pena segnalarlo.',
			'settings.station.commanderTroubleshootingTitle' => 'Se l\'app non riesce a connettersi',
			'settings.station.commanderTroubleshooting' => 'Questa voce si connette a **DXLab Commander, in esecuzione sul tuo computer**, non direttamente alla radio — Commander comunica con la radio.\n\n- **Commander deve essere già in esecuzione** e connesso alla radio.\n- **Il suo servizio di rete deve essere attivo**: il pulsante **Net Serv** nel pannello Radio della finestra Configuration di Commander.\n- **La porta** è 52002, la terza porta del blocco che inizia dalla **Base Port** di Net Serv (52000 a meno che tu non l\'abbia cambiata).\n- **Da un\'altra macchina**, assicurati che il tuo firewall lasci passare la connessione.\n\nQuesta voce è stata scritta a partire dai messaggi TCP pubblicati di Commander e non è stata provata con Commander. Se funziona solo in parte, vale la pena segnalarlo.',
			'settings.station.ic705TroubleshootingTitle' => 'Se la radio non risponde mai',
			'settings.station.ic705Troubleshooting' => 'La radio ha una **sola** sessione di controllo remoto. Quando l\'accesso viene ignorato, quasi sempre qualcos\'altro la sta usando.\n\n- **Chiudi qualsiasi altro client.** wfview o RS-BA1 connessi alla stessa radio occupano quell\'unica sessione, e nel frattempo l\'accesso da qui viene semplicemente ignorato.\n- **Controlla le impostazioni di rete della radio.** La WLAN deve essere attiva, la radio deve essere sulla stessa rete e la sua funzione di controllo remoto (Network) deve essere abilitata.\n- **Le porte devono corrispondere** alla Control Port e alla Serial Port (UDP) della radio, o alle porte inoltrate verso di esse. A una porta sbagliata risponde solo il silenzio, come con una radio spenta.\n- **Spegni e riaccendi la WLAN della radio** se resta bloccata. Così si libera in modo affidabile una sessione rimasta bloccata sulla radio.\n\nUna **password errata viene rifiutata esplicitamente**, non ignorata in silenzio. Se sei arrivato qui invece di vedere un messaggio di "rifiuto", il problema non è la password.',
			'settings.station.icomLanTroubleshooting' => 'La radio ha una **sola** sessione di controllo remoto. Quando l\'accesso viene ignorato, quasi sempre qualcos\'altro la sta usando.\n\n- **Chiudi qualsiasi altro client.** wfview, RS-BA1 o la Remote Utility di Icom connessi alla stessa radio occupano quell\'unica sessione, e nel frattempo l\'accesso da qui viene semplicemente ignorato.\n- **Controlla le impostazioni di rete della radio.** La sua porta LAN deve essere collegata alla stessa rete di questo dispositivo, il suo **Network Control** deve essere attivo, e nome utente e password devono essere configurati come utente di rete sulla radio.\n- **Le porte devono corrispondere** alla Control Port e alla Serial Port (UDP) della radio, o alle porte inoltrate verso di esse. A una porta sbagliata risponde solo il silenzio, come con una radio spenta.\n- **Se si connette ma non risponde mai**, l\'indirizzo CI-V qui deve corrispondere al menu CI-V ADDRESS della radio. Questa voce precompila l\'indirizzo di fabbrica del modello.\n- **Spegni e riaccendi la radio** se resta bloccata.',
			'settings.station.statusStale' => 'Non risponde',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => 'Non connesso',
			'settings.station.statusConnecting' => 'Connessione in corso…',
			'settings.station.statusDisconnecting' => 'Disconnessione in corso…',
			'settings.station.statusError' => 'Connessione fallita',
			'settings.station.currentRadioSettings' => 'Impostazioni attuali della radio',
			'settings.station.antennaBands' => 'Bande',
			'settings.station.antennaType' => 'Tipo di antenna',
			'settings.station.antennaTypeRequired' => 'Scegli un tipo di antenna',
			'settings.station.antennaTypes.dipole' => 'Dipolo',
			'settings.station.antennaTypes.vertical' => 'Verticale',
			'settings.station.antennaTypes.yagiBeam' => 'Yagi / Direttiva',
			'settings.station.antennaTypes.loop' => 'Loop',
			'settings.station.antennaTypes.longWire' => 'Filare / EFHW',
			'settings.station.antennaTypes.otherType' => 'Altro',
			'settings.station.keyType' => 'Tipo di tasto',
			'settings.station.keyTypeRequired' => 'Scegli un tipo di tasto',
			'settings.station.keyTypes.straight' => 'Tasto Verticale',
			'settings.station.keyTypes.sideswiper' => 'Sideswiper',
			'settings.station.keyTypes.bug' => 'Bug (semiautomatico meccanico)',
			'settings.station.keyTypes.fullyAutomatic' => 'Keyer completamente automatico',
			'settings.station.keyTypes.singlePaddle' => 'Paddle Singolo',
			'settings.station.keyTypes.dualPaddle' => 'Paddle Doppio',
			'settings.station.keyTypes.computerDriven' => 'Comandato da Computer',
			'settings.station.keyTypes.otherType' => 'Altro',
			'settings.station.softwareIntermediaries' => 'Software Intermediari',
			'settings.station.otherBrands' => 'Altre Marche',
			'settings.station.otherEquipment' => 'Altri Apparati (Antenne, Tasti, ecc.)',
			'settings.station.developmentTools' => 'Strumenti di Sviluppo',
			'settings.station.newAntenna' => 'Nuova Antenna',
			'settings.station.newKey' => 'Nuovo Tasto',
			'settings.station.newKeyer' => 'WinKeyer (K1EL o compatibile)',
			'settings.station.newMidiController' => 'Controller MIDI',
			'settings.station.newGpsReceiver' => 'Ricevitore GPS (USB, Seriale o Rete)',
			'settings.station.newGpsd' => 'gpsd (GPS Daemon)',
			'settings.station.midi.name' => 'Nome',
			'settings.station.midi.device' => 'Dispositivo',
			'settings.station.midi.deviceNone' => 'Scegli un dispositivo',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name} (non connesso)',
			'settings.station.midi.statusConnected' => 'Connesso',
			'settings.station.midi.statusWaiting' => 'Non connesso — collegalo o accendilo',
			'settings.station.midi.statusNoDevice' => 'Scegli a quale dispositivo corrisponde questo controller',
			'settings.station.midi.statusUnavailable' => 'Il MIDI non è disponibile su questo dispositivo',
			'settings.station.midi.statusFailed' => ({required Object message}) => 'Impossibile aprirlo: ${message}',
			'settings.station.midi.lastMessage' => 'Ultimo messaggio',
			'settings.station.midi.lastNone' => 'Muovi un controllo per vedere cosa invia',
			'settings.station.midi.notMapped' => 'non assegnato',
			'settings.station.midi.shortcut' => ({required Object command}) => 'scorciatoia ${command}',
			'settings.station.midi.sectionRadioA' => 'Radio A',
			'settings.station.midi.sectionRadioB' => 'Radio B',
			'settings.station.midi.radioBNeedsSo2r' => 'I controlli della Radio B agiscono solo quando SO2R è attivato.',
			'settings.station.midi.sectionKeying' => 'Messaggi',
			'settings.station.midi.learn' => 'Apprendi',
			'settings.station.midi.learning' => 'Muovi un controllo…',
			'settings.station.midi.clear' => 'Cancella',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'Serve un pulsante o un pad — provane un altro',
			'settings.station.midi.needsEncoder' => 'Serve una manopola che invii CC — provane un\'altra',
			'settings.station.midi.needsFader' => 'Serve una manopola o un cursore — provane un altro',
			'settings.station.midi.coding' => 'Codifica',
			'settings.station.midi.codings.relative' => 'Relativa (auto)',
			'settings.station.midi.codings.twos' => 'Relativa (complemento a due)',
			'settings.station.midi.codings.offset64' => 'Relativa (offset 64)',
			'settings.station.midi.codings.sign' => 'Relativa (bit di segno)',
			'settings.station.midi.codings.absolute' => 'Manopola assoluta',
			'settings.station.midi.step' => 'Passo',
			'settings.station.midi.stepCw' => 'Passo CW',
			'settings.station.midi.pttHold' => 'Tieni premuto',
			'settings.station.midi.pttToggle' => 'Alterna',
			'settings.station.midi.pttMode' => 'Modalità PTT',
			'settings.station.midi.settingsFor' => ({required Object target}) => 'Impostazioni ${target}',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · ch ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => 'Nota ${number} · ch ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => 'Pitch bend · ch ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO Grossolano',
			'settings.station.midi.targets.vfoFine' => 'VFO Fine',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => 'Potenza',
			'settings.station.midi.targets.wpm' => 'Velocità Keyer',
			'settings.station.midi.targets.bandUp' => 'Banda Su',
			'settings.station.midi.targets.bandDown' => 'Banda Giù',
			'settings.station.midi.targets.modeNext' => 'Modo Successivo',
			'settings.station.midi.targets.passbandLow' => 'Limite Inferiore Banda Passante',
			'settings.station.midi.targets.passbandHigh' => 'Limite Superiore Banda Passante',
			'settings.station.midi.targets.afGain' => 'Guadagno AF',
			'settings.station.midi.targets.rfGain' => 'Guadagno RF',
			'settings.station.midi.targets.mute' => 'Muto',
			'settings.station.midi.targets.message' => ({required Object n}) => 'Messaggio ${n}',
			'settings.station.midi.targets.stop' => 'Interrompi Trasmissione',
			'settings.station.midi.ignored.noRadio' => 'nessuna radio',
			'settings.station.midi.ignored.so2rOff' => 'SO2R è disattivato',
			'settings.station.midi.ignored.dataMode' => 'non sintonizzata in un modo Digitale',
			'settings.station.midi.ignored.noPtt' => 'questa radio non ha un PTT che l\'app possa attivare',
			'settings.station.midi.ignored.notPhone' => 'il PTT si attiva solo nei modi Fonia',
			'settings.station.midi.ignored.keyedElsewhere' => 'già in trasmissione da un\'altra fonte — lasciata com\'è',
			'settings.station.midi.ignored.unsupported' => 'la radio non lo riporta',
			'settings.station.midi.ignored.noMovement' => 'nessun movimento',
			'settings.station.midi.ignored.muteNeedsAf' => 'questa radio silenzia l\'audio con il guadagno AF — muovi prima una volta il controllo Guadagno AF',
			'settings.station.keyViaRadio' => ({required Object radio}) => 'Keyer CAT in ${radio}',
			'settings.station.keyOnDevice' => ({required Object device}) => 'Tasto su ${device}',
			'settings.station.trackStationInfo' => 'Tieni Traccia delle Info di Stazione per ogni QSO',
			'settings.station.includeStationInfoInAdif' => 'Includi nelle esportazioni ADIF',
			'settings.station.whatToTrack' => 'Di cosa tenere traccia?',
			'settings.station.trackFieldRig' => 'Ricetrasmettitore',
			'settings.station.trackFieldPower' => 'Potenza',
			'settings.station.watts' => 'Watt',
			'settings.station.trackFieldAntenna' => 'Antenna',
			'settings.station.trackFieldKey' => 'Tasto CW',
			'settings.station.placeholderConnectDelay' => 'Ritardo di connessione (ms)',
			'settings.station.placeholderConnectDelayDescription' => 'Quanto dura l\'handshake simulato. Con il campo vuoto o 0 si connette all\'istante.',
			'settings.station.placeholderDropAfter' => 'Disconnetti dopo (secondi)',
			'settings.station.placeholderDropAfterDescription' => 'Chiude la connessione da sola, per provare il percorso di riconnessione. Con il campo vuoto o 0 non si disconnette mai.',
			'settings.station.placeholderFailConnect' => 'Fai sempre fallire la connessione',
			'settings.station.placeholderConnectFailure' => 'Questo apparato è impostato per rifiutare la connessione',
			'settings.station.placeholderFreq' => 'Frequenza (kHz)',
			'settings.station.placeholderFreqDescription' => 'Da dove parte questa radio. In seguito riporta qualunque frequenza su cui l\'app la sintonizzi.',
			'settings.station.placeholderMode' => 'Modo',
			'settings.station.placeholderModeDescription' => 'Il modo con cui parte questa radio, ad es. USB, CW, FT8.',
			'settings.station.placeholderPower' => 'Potenza (watt)',
			'settings.station.placeholderPurpose' => 'Usa questa radio per tenere traccia di quale apparato stai usando, ai fini del log',
			'settings.station.placeholderReplyDelay' => 'Ritardo di risposta (ms)',
			'settings.station.placeholderReplyDelayDescription' => 'Quanto impiega questa radio a riportare una modifica. Con il campo vuoto o 0 risponde subito.',
			'settings.station.cwKeyerField' => 'Keyer CW via CAT',
			'settings.station.cwKeyerFieldDescription' => 'Se questa radio manipola il CW a partire da testo via CAT. Disattivato per un apparato che l\'app non conosce.',
			'settings.station.voiceMemories' => 'Memorie vocali',
			'settings.station.voiceMemoriesDescription' => 'Quante memorie vocali la radio riproduce via CAT. 0 per nessuna.',
			'settings.station.voiceMemoriesInvalid' => 'Un numero intero, 0 o più',
			'settings.station.provides' => 'Fornisce',
			'settings.station.providesScope' => 'Band Scope',
			'settings.station.providesKeyer' => 'Keyer CW',
			'settings.station.providesVoice' => 'Keyer Vocale',
			'settings.station.providesSwitch' => 'Commutatore d\'Antenna',
			'settings.station.providesRotator' => 'Rotore',
			'settings.station.providesAudioMixer' => 'Mixer Audio',
			'settings.station.providesSo2rController' => 'Controller SO2R',
			'settings.station.providesAntenna' => 'Antenna',
			'settings.station.providesKey' => 'Tasto CW',
			'settings.station.yaesuMeterCapture' => 'Cattura le letture degli strumenti',
			'settings.station.yaesuBinaryMeterCaptureDescription' => 'Legge lo strumento della potenza in uscita e l\'indicatore di ROS alto della radio durante la trasmissione e scrive i valori grezzi nel log. Serve a costruire la scala che Yaesu non pubblica — i valori non vengono mostrati come strumenti.',
			'settings.station.kenwoodMeterCaptureDescription' => 'Legge l\'S-meter della radio in ricezione e i suoi strumenti di potenza, ROS, COMP e ALC in trasmissione, e scrive i valori grezzi nel log. Serve a costruire le scale che Kenwood non pubblica.',
			'settings.station.yaesuMeterCaptureDescription' => 'Legge gli strumenti PO, SWR e ALC della radio durante la trasmissione e scrive i valori grezzi nel log. Serve a costruire la scala che Yaesu non pubblica — i valori non vengono mostrati come strumenti.',
			'settings.station.telemetryInterval' => 'Intervallo di lettura degli strumenti (ms)',
			'settings.station.telemetryIntervalDescription' => 'Ogni quanto leggere gli strumenti della radio mentre trasmette. Lascia vuoto per la massima velocità che questa connessione riesce a gestire, fino a 200 ms.',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => 'Un numero intero di millisecondi, da ${min} a ${max}',
			'settings.station.pollInterval' => 'Intervallo di interrogazione a riposo (ms)',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => 'Ogni quanto chiedere alla radio frequenza e modo quando nessuno dei due sta cambiando. Lascia vuoto per ${fallback} ms.',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => 'Un numero intero di millisecondi, da ${min} a ${max}',
			'settings.station.ratedPower' => 'Potenza nominale (W)',
			'settings.station.ratedPowerDescription' => 'Quanto eroga questa radio a pieno pilotaggio. Il suo programma SDR imposta la potenza come quota di questo valore. Lascia vuoto per 100 W.',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => 'Un numero intero di watt, da 1 a ${max}',
			'settings.station.advancedSettings' => 'Impostazioni Avanzate',
			'settings.station.placeholderSwr' => 'Lettura del ROS',
			'settings.station.placeholderSwrDescription' => 'Cosa riporta questa radio sul suo strumento del ROS durante la trasmissione. Sopra 1,8 il pannello avvisa.',
			'settings.station.placeholderSwrInvalid' => 'Un numero, 1 o più',
			'settings.station.keyerNone' => 'Nessuno',
			'settings.station.cwDialect' => 'Dialetto di manipolazione CW',
			'settings.station.cwDialectDescription' => 'Quale forma del comando KY accetta questa radio. Nessuno significa nessuna manipolazione CW via CAT.',
			'settings.station.cwDialectKenwood' => 'Kenwood (KY, riempito a 24)',
			'settings.station.cwDialectElecraft' => 'Elecraft (KY testo)',
			'settings.station.voiceDialect' => 'Dialetto del keyer vocale',
			'settings.station.voiceDialectDescription' => 'Come questa radio riproduce le sue memorie vocali via CAT. Nessuno significa nessuna memoria vocale via CAT. Con un dialetto e nessun numero, vale il numero predefinito del dialetto.',
			'settings.station.voiceDialectPb' => 'Kenwood (PB, stile TS-590)',
			'settings.station.voiceDialectK4' => 'Elecraft K4 (PB e DA)',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3 (pressioni di tasti)',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S con KDVR3 (pressioni di tasti)',
			'settings.station.placeholderDiagnostic' => 'Simulato',
			'settings.station.placeholderWholeNumberInvalid' => 'Deve essere un numero intero, 0 o più',
			'settings.station.placeholderFreqInvalid' => 'Deve essere una frequenza in kHz, maggiore di zero',
			'settings.station.placeholderModeInvalid' => 'Deve essere il nome di un modo, ad es. USB, CW, FT8',
			'settings.station.simulatedSwitchAntennas' => 'Antenne',
			'settings.station.simulatedSwitchRadios' => 'Porte radio',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => 'Un numero intero, da ${min} a ${max}',
			'settings.station.switchLayout' => 'Disposizione',
			'settings.station.switchLayoutDescription' => 'A quale lato del commutatore sono collegate le tue radio.',
			'settings.station.switchLayoutRequired' => 'Scegli come è cablato il commutatore',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => 'Il commutatore ha rifiutato "${command}" (errore ${code})',
			'settings.station.switchBusyTransmitting' => 'Quella porta è in trasmissione — antenna non cambiata',
			'settings.station.switchNoAntenna' => 'Nessuna',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => '${antennas} Antenne, ${radios} Radio',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => '${antennas} Antenne, 1 Radio',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 Antenna, ${radios} Radio',
			'settings.station.switchCommonPort' => 'Comune',
			'settings.station.dcnAddress' => 'Indirizzo del dispositivo',
			'settings.station.dcnAddressDescription' => 'L\'indirizzo impostato sui DIP switch del modulo. Un modulo relè coassiale esce di fabbrica impostato a 2.',
			'settings.station.dcnAddressRequired' => 'Deve essere un indirizzo di dispositivo da 1 a 99',
			'settings.station.switchPortLabel' => ({required Object port}) => 'Porta ${port}',
			'settings.station.switchPortAutoHint' => 'segue i dati di banda',
			'settings.station.switchPortTransmittingHint' => 'in trasmissione — impossibile cambiare ora',
			'settings.station.switchCurrentStateHeader' => 'Stato Attuale',
			'settings.station.switchCurrentStateDescription' => 'Su quale antenna si trova ogni porta radio in questo momento. Le modifiche hanno effetto immediato.',
			'settings.station.switchWiringHeader' => 'Cablaggio',
			'settings.station.switchWiringDescription' => 'Dai a ogni porta d\'antenna il nome con cui la conosci, e scegli quale delle tue antenne vi è collegata.',
			'settings.station.switchPortNamePlaceholder' => 'Il nome che le dai tu',
			'settings.station.switchPortAntenna' => 'Antenna',
			'settings.station.switchPortInhibitedHint' => 'trasmissione inibita',
			'settings.station.rotatorAxes' => 'Assi',
			'settings.station.rotatorAxesDescription' => 'Se il rotore gira solo in azimut, o anche in elevazione (un G-5500 o simile).',
			'settings.station.rotatorAxesAzimuth' => 'Solo azimut',
			'settings.station.rotatorAxesAzimuthElevation' => 'Azimut ed elevazione',
			'settings.station.rotatorAzimuthOffset' => 'Offset di azimut',
			'settings.station.rotatorAzimuthOffsetDescription' => 'Gradi da aggiungere a quanto legge il controller, quando il suo zero non è il nord geografico. Le rotazioni vengono corrette di conseguenza.',
			'settings.station.rotatorElevationOffset' => 'Offset di elevazione',
			'settings.station.rotatorAzimuthMin' => 'Azimut minimo',
			'settings.station.rotatorAzimuthMax' => 'Azimut massimo',
			'settings.station.rotatorAzimuthMaxDescription' => 'Nei gradi del controller stesso. Oltre 360 per un rotore con sovrapposizione, che così compie la rotazione più breve.',
			'settings.station.rotatorElevationMin' => 'Elevazione minima',
			'settings.station.rotatorElevationMax' => 'Elevazione massima',
			'settings.station.rotatorElevationMaxDescription' => 'Nei gradi del controller stesso. Oltre 90 per un rotore che si ribalta.',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => 'Gradi interi, da ${min} a ${max}',
			'settings.station.rotatorLimitsInvalid' => 'Il limite minimo deve essere inferiore a quello massimo',
			'settings.station.rotatorPollInterval' => 'Intervallo di interrogazione (ms)',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'Ogni quanto chiedere al rotore dove punta. Lascia vuoto per ${fallback} ms.',
			'settings.station.rotatorAxesRequired' => 'Scegli su quali assi gira il rotore',
			'settings.station.rotatorRefused' => 'Il controller ha rifiutato un comando. Controlla che sia impostato in modalità GS-232.',
			'settings.station.buddihexStuck' => 'Il palo si è fermato prima di arrivare dove era stato mandato l\'ultima volta. Controlla che non ci sia qualcosa che lo ostacola, poi ruotalo di più di 5° rispetto a dove si trova per far sparire questo avviso.',
			'settings.station.buddihexCompassMissing' => 'Il controller del rotore non trova la sua bussola. Controlla il cablaggio tra la bussola e la scheda del controller.',
			'settings.station.buddihexCompassNotReady' => 'La bussola del rotore non è ancora pronta. Spegni e riaccendi il controller se la situazione non si risolve.',
			'settings.station.buddihexCompassCalibration' => 'La bussola del rotore non ha superato il controllo di calibrazione all\'avvio del controller. Spegni e riaccendi il controller per ripetere il controllo.',
			'settings.station.buddihexFault' => 'Il controller del rotore segnala un guasto alla bussola.',
			'settings.station.buddihexTroubleshooting' => 'Il controller del rotore BuddiHex risponde via WiFi, sulla porta UDP 4210:\n\n- **Sulla sua rete WiFi**, quella che crea finché non viene configurato (chiamata ESP- seguito da sei lettere e cifre), il suo indirizzo è 192.168.4.1. Prima unisciti a quella rete con questo dispositivo.\n- **Sul tuo WiFi**, una volta che lo hai inserito nella pagina web del controller, usa l\'indirizzo che gli ha assegnato il tuo router: nel suo elenco dei dispositivi il controller compare come ESP- e le stesse sei lettere e cifre.\n- **Calibra il suo puntamento dopo ogni accensione**: punta l\'antenna verso il nord geografico, poi premi Calibrate North nella pagina web del controller. Dimentica la calibrazione quando viene spento, e fino alla calibrazione riporta il puntamento magnetico della bussola.\n- **Su un Mac, iPhone o iPad**, Ham2K Power Logger ha bisogno dell\'accesso alla Rete locale (Impostazioni → Privacy e sicurezza → Rete locale).',
			'settings.station.rotctldRefused' => ({required Object code}) => 'rotctld ha rifiutato il comando (errore Hamlib ${code}).',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'rotctld non è riuscito a leggere dove punta il rotore (errore Hamlib ${code}).',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'rotctld ha rifiutato quel puntamento perché oltre i limiti del rotore (errore Hamlib ${code}). Controlla i limiti con cui è stato avviato rotctld.',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'rotctld non ha ricevuto risposta dal rotore (errore Hamlib ${code}). Controlla il collegamento del rotore al computer su cui è in esecuzione rotctld.',
			'settings.station.rotctldUnreadable' => 'Qualcosa risponde su questa porta, ma non come fa rotctld. Controlla host e porta.',
			'settings.station.rotctldTroubleshooting' => 'Questa voce si connette a un **demone rotctld che esegui tu**, non direttamente al rotore — il backend di Hamlib comunica con il controller e supporta la maggior parte dei modelli.\n\n- **Il demone deve essere già in esecuzione**, ad es. `rotctld -m 601 -r /dev/ttyUSB0` per un GS-232A. Trova il numero di modello del tuo controller con `rotctl -l`.\n- **Da un\'altra macchina**, consenti la porta 4533 nel firewall di quella macchina. rotctld è in ascolto su tutti gli indirizzi a meno che non sia stato avviato con `-T`.\n- **La porta** è 4533 a meno che tu non abbia avviato il demone con `-t`.\n- Anche **PstRotator** risponde, con **Gpredict** selezionato come tracker e Tracking attivo.\n- Le rotazioni arrivano solo fino ai limiti imposti da rotctld, che li riporta lui stesso — impostali con `-C min_az=…,max_az=…` quando lo avvii. Gli offset qui servono per un controller il cui zero non è il nord geografico.',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} dispositivo', other: '${count} dispositivi', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => 'Ricerca dei satelliti',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => 'Ricerca · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} satellite', other: '${count} satelliti', ), 
			'settings.station.everywareUser' => 'Utente',
			'settings.station.everywareUserDescription' => 'Solo quando il server richiede l\'accesso. Altrimenti lascialo vuoto.',
			'settings.station.everywarePassword' => 'Password',
			'settings.station.everywareNeedsLogin' => 'Questo server richiede utente e password.',
			'settings.station.everywareLoginRefused' => 'Il server ha rifiutato questo utente e questa password.',
			'settings.station.everywareServerOffline' => 'Prima connetti il suo server Everyware.',
			'settings.station.everywareRotorUnreachable' => 'Il server non riesce a raggiungere il controller di questo rotore.',
			'settings.station.everywareDeviceGone' => 'Il server non ha più questo dispositivo.',
			'settings.station.everywareNoDirectionOpen' => 'Tutte le direzioni sono bloccate da un altro commutatore.',
			'settings.station.everywarePositionLocked' => ({required Object position}) => '${position} è bloccata da un altro commutatore.',
			'settings.station.everywareDevicesHeader' => 'Dispositivi',
			'settings.station.everywareDevicesDescription' => 'Ognuno di quelli attivati diventa un apparato a sé, in questo elenco e in ogni pannello. Disattivandone uno lo si rimuove.',
			'settings.station.everywareDevicesDisconnected' => 'Connettiti per vedere i rotori e i commutatori di questo server.',
			'settings.station.everywareDevicesLastSeen' => 'Non connesso: questi sono i dispositivi che il server aveva all\'ultima connessione.',
			'settings.station.everywareKindRotor' => 'Rotore',
			'settings.station.everywareKindSwitch' => 'Commutatore',
			'settings.station.everywareKindMap' => 'Commutatore direzionale',
			'settings.station.everywareKindBand' => 'Commutatore di banda',
			'settings.station.everywareKindBank' => 'Banco di interruttori on/off, non ancora supportato',
			'settings.station.everywareKindStack' => 'Stack, non ancora supportato',
			'settings.station.everywareFollowHeader' => 'Commutazione Automatica',
			'settings.station.everywareFollowRadio' => 'Segue',
			'settings.station.everywareFollowRadioA' => 'Radio A',
			'settings.station.everywareFollowRadioB' => 'Radio B (SO2R)',
			'settings.station.everywareFollowBand' => 'Segui la banda della radio',
			'settings.station.everywareFollowBandDescription' => 'Sceglie la posizione che copre la frequenza della radio principale ogni volta che cambia. Anche gli altri che condividono la stazione vedono la commutazione.',
			'settings.station.everywareFollowBearing' => 'Punta verso la stazione che stai lavorando',
			'settings.station.everywareFollowBearingDescription' => 'Sceglie la direzione più vicina alla stazione nel campo del nominativo ogni volta che cambia. Anche gli altri che condividono la stazione vedono la commutazione.',
			'settings.station.everywareTroubleshooting' => 'Si connette a un **server GH Everyware**, il programma che condivide in rete i rotori e i commutatori Green Heron di una stazione.\n\n- **La porta** è la 17220, a meno che il server non sia stato configurato su un\'altra. Dall\'esterno della rete della stazione, il router deve inoltrare quella porta al computer del server.\n- **Utente e password** solo quando il server ha l\'autenticazione degli utenti attivata. Altrimenti lasciali entrambi vuoti.\n- **Il server accetta un numero limitato di client**, quattro salvo diversa impostazione. Quando è pieno, chiudi un altro client e connettiti di nuovo.\n- Una volta connesso, spunta i rotori e i commutatori che vuoi sotto **Dispositivi**. Ognuno diventa un apparato a sé, in questo elenco e in ogni pannello.\n- **Altri operatori possono condividere la stazione.** Ruotare un rotore o commutare un\'antenna qui lo fa per tutti.',
			'settings.station.pstRotatorTroubleshooting' => 'PstRotator risponde solo dopo essere stato configurato per farlo, altrimenti non dice assolutamente nulla:\n\n- **Attiva UDP Control** nel menu Setup di PstRotator.\n- **Fai corrispondere la porta**: Communication → UDP Control Port, 12000 se non è stata cambiata. PstRotator risponde sulla porta successiva (12001), che deve essere libera su questo dispositivo.\n- **Connetti PstRotator al suo controller.** Finché non lo è, non risponde a nulla via UDP.\n- **Consentilo nel firewall** sul PC che esegue PstRotator, e su questo dispositivo, che resta in ascolto delle risposte.\n- **Su un Mac, iPhone o iPad**, Ham2K Power Logger ha bisogno dell\'accesso alla Rete locale (Impostazioni → Privacy e sicurezza → Rete locale).',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => 'Stato Attuale: ${position}',
			'settings.station.rotatorDisconnected' => 'disconnesso',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '${degrees}° azimut',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '${degrees}° az',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '${degrees}° elevazione',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '${degrees}° el',
			'settings.station.rotatorNoReading' => 'In attesa che il controller comunichi la sua posizione…',
			'settings.station.rotatorNotResponding' => 'non risponde',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => 'Rotazione verso ${heading}, fin dove lo consentono i limiti di questo rotore',
			'settings.station.rotatorTargetAzimuth' => 'Ruota all\'azimut',
			'settings.station.rotatorTargetAzimuthShort' => 'Ruota ad az',
			'settings.station.rotatorTargetElevation' => 'Ruota all\'elevazione',
			'settings.station.rotatorTargetElevationShort' => 'Ruota a el',
			'settings.station.rotatorAzimuthInvalid' => 'Deve essere tra 0 e 360',
			'settings.station.rotatorElevationInvalid' => 'Deve essere tra 0 e 180',
			'settings.station.rotatorTurn' => 'Ruota',
			'settings.station.rotatorStop' => 'Stop',
			'settings.station.amplifierDisconnected' => 'Disconnesso',
			'settings.station.amplifierOperate' => 'Operate',
			'settings.station.amplifierStandby' => 'Standby',
			'settings.station.amplifierAntenna' => ({required Object port}) => 'Ant ${port}',
			'settings.station.amplifierLevelLow' => 'Basso',
			'settings.station.amplifierLevelMid' => 'Medio',
			'settings.station.amplifierLevelHigh' => 'Alto',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W, ROS ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => 'nessuna banda',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => 'Allarme: ${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model}: ${reading}',
			'settings.station.amplifierOff' => 'Spento, o non risponde',
			'settings.station.amplifierWaiting' => 'In attesa che l\'amplificatore comunichi il suo stato…',
			'settings.station.amplifierHeldOn' => 'Tenuto acceso da questo computer. Finché dura, il suo interruttore non può spegnerlo: usa Spegni.',
			'settings.station.amplifierKeyOperate' => 'Operate',
			'settings.station.amplifierKeyStandby' => 'Standby',
			'settings.station.amplifierKeyTune' => 'Accorda',
			'settings.station.amplifierKeyAntenna' => 'Antenna',
			'settings.station.amplifierKeyInput' => 'Ingresso',
			'settings.station.amplifierKeyLevel' => 'Livello di Potenza',
			'settings.station.amplifierKeyBandDown' => 'Banda Giù',
			'settings.station.amplifierKeyBandUp' => 'Banda Su',
			'settings.station.amplifierPowerOn' => 'Accendi',
			'settings.station.amplifierPowerOff' => 'Spegni',
			'settings.station.amplifierPowerUnsupported' => 'Questa connessione non può accendere l\'amplificatore. Serve la linea DTR della porta dell\'amplificatore stesso, su un computer.',
			'settings.station.amplifierPowerFailed' => 'La porta non ha cambiato la sua linea DTR.',
			'settings.station.amplifierPowerDisconnected' => 'Non connesso, quindi non è stato inviato nulla all\'amplificatore.',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'Allarme amplificatore',
			'settings.station.amplifierWarnings.noAntenna' => 'Nessuna antenna selezionata',
			'settings.station.amplifierWarnings.antennaSwr' => 'ROS d\'antenna alto',
			'settings.station.amplifierWarnings.noBand' => 'Nessuna banda valida',
			'settings.station.amplifierWarnings.powerLimit' => 'Limite di potenza superato',
			'settings.station.amplifierWarnings.overheating' => 'Surriscaldamento',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'Accordatore non disponibile',
			'settings.station.amplifierWarnings.tuningWithoutPower' => 'Accordo senza potenza',
			'settings.station.amplifierWarnings.tunerBypassed' => 'Accordatore in bypass',
			'settings.station.amplifierWarnings.heldByRemote' => 'Tenuto acceso da remoto',
			'settings.station.amplifierWarnings.combinerOverheating' => 'Surriscaldamento del combinatore',
			'settings.station.amplifierWarnings.combinerFault' => 'Guasto del combinatore',
			'settings.station.amplifierWarnings.generic' => 'Avviso',
			'settings.station.amplifierAlarms.swr' => 'ROS oltre il limite',
			'settings.station.amplifierAlarms.protection' => 'Protezione intervenuta',
			'settings.station.amplifierAlarms.overdrive' => 'Ingresso sovrapilotato',
			'settings.station.amplifierAlarms.overheating' => 'Surriscaldamento',
			'settings.station.amplifierAlarms.combinerFault' => 'Guasto del combinatore',
			'settings.station.amplifierAlarms.generic' => 'In protezione',
			'settings.station.configUnreadable' => 'Impossibile leggere le impostazioni salvate di questa radio. Apri le sue impostazioni e inseriscile di nuovo, oppure rimuovila e aggiungila di nuovo.',
			'settings.station.serialUnavailableHere' => 'Le porte seriali non sono disponibili su iPhone o iPad. Connetti questa radio via Bluetooth o tramite la rete.',
			'settings.station.transportUnavailableHere' => 'La connessione di questa radio non è disponibile su questo dispositivo.',
			'settings.station.autoConnectHeld' => 'Questa app ha smesso di rispondere l\'ultima volta che si è connessa a questa radio, quindi questa volta non si è connessa da sola. Premi Connetti per riprovare.',
			'settings.offlineData.title' => 'Dati Fuori Rete',
			'settings.offlineData.noFiles' => 'Nessun file di dati',
			'settings.offlineData.noFilesDescription' => 'Abilita le estensioni di attività o di ricerca per scaricare qui i loro dati fuori rete.',
			'settings.offlineData.refresh' => 'Aggiorna',
			'settings.offlineData.refreshing' => 'Aggiornamento…',
			'settings.offlineData.updateAll' => 'Aggiorna Tutto',
			'settings.offlineData.updatingAll' => 'Aggiornamento di tutti i file di dati…',
			'settings.offlineData.neverDownloaded' => 'Mai scaricato',
			'settings.offlineData.updatedJustNow' => 'Aggiornato adesso',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => 'Aggiornato ${days}g fa',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => 'Aggiornato ${days}g ${hours}h fa',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => 'Aggiornato ${hours}h fa',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => 'Aggiornato ${hours}h ${minutes}m fa',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => 'Aggiornato ${minutes}m fa',
			'settings.offlineData.lastDownloadRefused' => ({required Object imported, required Object existing}) => 'L\'ultimo scaricamento conteneva solo ${imported} di ${existing} record e non è stato usato. Aggiorna per accettarlo.',
			'settings.offlineData.extensionsSection' => 'Estensioni',
			'settings.profiles.notSet' => 'Non impostato',
			'settings.profiles.personalInfo' => 'Informazioni Personali',
			'settings.profiles.personalInfoNote' => 'Queste informazioni potrebbero essere incluse nei log generati quando rilevanti per l\'invio',
			'settings.profiles.name' => 'Nome',
			'settings.profiles.email' => 'Email',
			'settings.profiles.club' => 'Club',
			'settings.profiles.arrlSection' => 'Sezione ARRL',
			'settings.profiles.racSection' => 'Sezione RAC',
			'settings.profiles.section' => 'Sezione',
			'settings.search.clear' => 'Cancella',
			'settings.search.hint' => 'Cerca nelle preferenze',
			'settings.developer.developerModeDescription' => 'Abilita avvisi per sviluppatori, log di debug e strumenti.',
			'settings.developer.experiments' => 'Esperimenti',
			'settings.developer.showIdleMetrics' => 'Mostra metriche di inattività',
			'settings.developer.showIdleMetricsDescription' => 'Mostra nella barra di stato quanto è rimasto inattivo il motore delle estensioni nell\'ultimo secondo. Toccalo per le medie a 10 e 60 secondi.',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '${percent}% inattivo',
			'settings.developer.idleMetricsAverages' => 'Media inattività:',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}s ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} abilitato', other: '${count} abilitati', ), 
			'settings.developer.patchTrack' => 'Canale Code Push',
			'settings.developer.patchTrackDescription' => 'Quale canale di code push over-the-air segue questo dispositivo. I canali più avventurosi ricevono le correzioni prima, ma meno testate. I code push si applicano al riavvio successivo.',
			'settings.developer.trackStable' => 'Stabile',
			'settings.developer.trackUnstable' => 'Instabile',
			'settings.developer.trackBleeding' => 'Bleeding',
			'settings.developer.checkingTrack' => ({required Object track}) => 'Controllo di un code push su "${track}"…',
			'settings.developer.patchDownloaded' => 'Code push scaricato — riavvia l\'app per applicarlo.',
			'settings.developer.noNewPatch' => ({required Object track}) => 'Nessun nuovo code push su "${track}".',
			'settings.developer.noPatchInstalled' => 'Nessun code push installato — in esecuzione il binario della release.',
			'settings.developer.runningPatch' => ({required Object patch}) => 'In esecuzione il code push #${patch}.',
			'settings.developer.deepLinks' => 'Deep link',
			'settings.developer.registerUrlSchemes' => 'Registra gli schemi URL',
			'settings.developer.registerUrlSchemesDescription' => 'Consenti ai link com.ham2k:// di aprire questa copia dell\'app',
			'settings.developer.registerUrlSchemesDone' => 'Questa copia ora apre i link com.ham2k://',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => 'Impossibile registrare: ${error}',
			'settings.developer.diagnostics' => 'Diagnostica',
			'settings.developer.importExport' => 'Importazione / Esportazione',
			'settings.developer.systemInformation' => 'Informazioni di Sistema',
			'settings.developer.appVersion' => 'Versione dell\'App',
			'settings.developer.dataFolder' => 'Cartella dei Dati',
			'settings.developer.worktree' => 'Worktree',
			'settings.developer.launchedAt' => 'Avviata',
			'settings.developer.loading' => '(caricamento…)',
			'settings.developer.panelLoadFailed' => 'Impossibile caricare questo pannello delle impostazioni.',
			'settings.developer.extDevServer' => 'Server di Sviluppo Estensioni',
			'settings.developer.extensionSettings' => 'Impostazioni Estensioni',
			'settings.developer.extDevServerDescription' => 'Carica le estensioni da un server di sviluppo sulla tua rete, e ricaricale quando salvi.',
			'settings.developer.extDevServerAddress' => 'Indirizzo del server',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => 'Connetti',
			'settings.developer.extDevServerDisconnect' => 'Disconnetti',
			'settings.developer.extDevServerConnecting' => 'Connessione in corso…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Fornisce ${count} estensione: ${keys}', other: 'Fornisce ${count} estensioni: ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => 'Non connesso',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => 'Ultimo ricaricamento: ${key} alle ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} estensione con errori di build', other: '${count} estensioni con errori di build', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'Non caricate dal server: ${reasons}',
			'settings.developer.extDevLink' => 'Strumenti di sviluppo su questo computer',
			'settings.developer.extDevLinkListening' => ({required Object port}) => 'h2kext-dev, eseguito nella cartella di un\'estensione, chiede qui di caricarla (porta ${port}).',
			'settings.developer.extDevLinkStarting' => 'Preparazione all\'ascolto degli strumenti di sviluppo…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => 'Gli strumenti di sviluppo non possono raggiungere questa app: le porte ${ports} sono tutte occupate.',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => 'Gli strumenti di sviluppo non possono raggiungere questa app: la porta ${port} è occupata.',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => 'Gli strumenti di sviluppo non possono raggiungere questa app: ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => 'Eseguire un\'estensione da ${tool}?',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object keys, required Object dir}) => '${tool} chiede di caricare ${keys} da ${dir}, e di ricaricarla quando salvi.',
			'settings.developer.extDevLinkWarning' => 'Resta in esecuzione finché l\'app non viene chiusa, con tutto ciò che può fare un\'estensione installata. Consentilo solo se l\'hai avviato tu.',
			'settings.developer.extDevLinkAllow' => 'Consenti',
			'settings.developer.extDevLinkDeny' => 'Non Consentire',
			'settings.developer.catalog' => 'Catalogo Estensioni',
			'settings.developer.catalogSearchTracks' => 'Canali di Ricerca del Catalogo',
			'settings.developer.catalogSearchStable' => 'Solo Stabile',
			'settings.developer.catalogSearchUnstable' => 'Instabile o migliore',
			'settings.developer.catalogSearchBleeding' => 'Bleeding o migliore',
			'settings.about.notices' => 'Avvisi & Messaggi',
			'settings.about.noticesDescription' => 'Annunci e messaggi di stato',
			'settings.about.releaseNotes' => 'Note di Rilascio',
			'settings.about.copiedVersion' => 'Dettagli della versione copiati negli appunti',
			'settings.about.credits' => 'Crediti',
			'settings.about.creditsDescription' => 'Le persone che realizzano questa app',
			'settings.credits.title' => 'Crediti',
			'settings.credits.createdBy' => ({required Object callsign}) => 'Creato da ${callsign}',
			'settings.credits.openSource' => ({required Object app}) => '${app} è Open Source',
			'settings.credits.checkOutCode' => 'Dai un\'occhiata al codice e contribuisci su GitHub!',
			'settings.credits.teamPoLo' => 'Team PoLo',
			'settings.credits.creator' => 'Creatore e sviluppatore principale',
			'settings.credits.developer' => 'Sviluppatore',
			'settings.credits.leadSupport' => 'Supporto Principale & Documentazione',
			'settings.credits.moreContributors' => 'Altri contributori',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'Contributore del Codice: ${contributions}',
			'settings.credits.documentation' => 'Documentazione',
			'settings.panels.settings' => 'Preferenze dell\'Applicazione',
			'settings.panels.settingsDescription' => 'Fai funzionare l\'app come vuoi tu',
			'settings.panels.commonSettings' => 'Preferenze Comuni',
			'settings.panels.syncDescription' => 'Backup e sincronizzazione dei tuoi log tra i dispositivi',
			'settings.panels.accountsDescription' => 'Credenziali dei servizi, dati fuori rete e altro',
			'settings.panels.extensions' => 'Estensioni & Funzionalità',
			'settings.panels.extensionsDescription' => 'Attività, Contest, Pannelli della Dashboard e altre funzionalità',
			'settings.panels.profilesDescription' => 'Nominativo dell\'operatore e profilo di stazione',
			'settings.panels.stationProfiles' => 'Profili di Stazione',
			'settings.panels.developerSettings' => 'Impostazioni Sviluppatore',
			'settings.panels.developerSettingsDescription' => 'Strumenti di debug e sviluppo',
			'settings.panels.about' => 'Informazioni',
			'settings.panels.aboutDescription' => 'Versione, crediti e informazioni legali',
			'settings.panels.unavailableTitle' => 'Alcune impostazioni non sono disponibili',
			'settings.panels.unavailableText' => 'L\'ambiente di esecuzione delle estensioni non si è avviato, quindi mancano le impostazioni fornite dalle estensioni.',
			'settings.panels.station' => 'Configurazione Stazione',
			'settings.panels.stationDescription' => 'Controllo CAT e altre opzioni',
			'settings.panels.peers' => 'Altri Dispositivi',
			'settings.panels.peersDescription' => 'Connettiti ad altri dispositivi nei dintorni',
			'settings.showMoreSettings' => 'Mostra altre impostazioni',
			'settings.gridPrecision' => 'Precisione del Locatore',
			'settings.gridPrecisionOpts.six' => '6 caratteri (FN31pr)',
			'settings.gridPrecisionOpts.eight' => '8 caratteri (FN31pr55)',
			'settings.gridPrecisionDescription.six' => '6 caratteri',
			'settings.gridPrecisionDescription.eight' => '8 caratteri',
			'settings.systemLists.currentRadio' => 'Radio Attuale',
			'settings.systemLists.radioForPosition' => ({required Object position}) => 'Radio per la Posizione ${position}',
			'settings.systemLists.currentRadioPhrase' => 'la radio principale configurata',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => 'la radio selezionata per la posizione ${position}',
			'commands.enableSyncFirst' => 'Prima abilita la sincronizzazione nelle Impostazioni.',
			'commands.fullResyncStarted' => 'Risincronizzazione completa avviata — prima è stato fatto un backup dei dati locali.',
			'commands.noDataFilesMatched' => ({required Object target}) => 'Nessun file di dati corrisponde a "${target}".',
			'commands.reloadFailed' => ({required Object error}) => 'Ricaricamento fallito: ${error}',
			'commands.reloadingAll' => 'Ricaricamento di tutti i file di dati…',
			'commands.reloadingTarget' => ({required Object target}) => 'Ricaricamento dei file di dati ${target}…',
			'commands.updatingAllDataFiles' => 'Controllo aggiornamenti per tutti i file di dati…',
			'commands.updatingDataFiles' => ({required Object names}) => 'Controllo aggiornamenti per ${names}…',
			'commands.updateDataFilesFailed' => ({required Object error}) => 'Aggiornamento fallito: ${error}',
			'commands.appUpdatesNotChecked' => 'Questa build non controlla gli aggiornamenti',
			'commands.appUpToDate' => 'L\'app è aggiornata',
			'commands.appUpdateCheckFailed' => 'Impossibile controllare gli aggiornamenti dell\'app',
			'commands.appUpdateNotOpened' => 'È disponibile un aggiornamento, ma la sua pagina dello store non si è aperta',
			'commands.noCatalogExtensions' => 'Nessuna estensione installata dal catalogo',
			'commands.extensionCheckFailed' => 'Impossibile raggiungere il catalogo delle estensioni',
			'commands.extensionCheckUnderWay' => 'Controllo del catalogo delle estensioni già in corso — riprova tra un momento',
			'commands.extensionsUpToDate' => 'Le estensioni sono aggiornate',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Un\'estensione installata è stata sostituita — vedi il suo avviso', other: '${count} estensioni installate sono state sostituite — vedi i loro avvisi', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} aggiornamento di estensioni trovato', other: '${count} aggiornamenti di estensioni trovati', ), 
			'commands.unknownExperiment' => ({required Object token}) => 'Esperimento sconosciuto "${token}"',
			'commands.experimentEnabled' => ({required Object name}) => '${name} abilitato',
			'commands.experimentDisabled' => ({required Object name}) => '${name} disabilitato',
			'commands.sentryTestSent' => 'Segnalazione di errore di prova inviata a Sentry',
			'commands.idleMetricsEnabled' => 'Metriche di inattività abilitate nella barra di stato',
			'commands.idleMetricsDisabled' => 'Metriche di inattività disabilitate',
			'commands.sentryTestLocalOnly' => 'Sentry è disabilitato in questa build — errore di prova scritto solo nel log locale',
			'commands.noOperationOpen' => 'Quel comando richiede un\'operazione aperta',
			'commands.notInChasing' => 'Caccia registra al di fuori di qualsiasi operazione, quindi quel comando non ha nulla da cambiare',
			'commands.operatorNotInChasing' => 'Caccia registra al di fuori di qualsiasi operazione: imposta il suo operatore in Stazione di Caccia',
			'commands.unknownSegmentKind' => ({required Object kind}) => 'Non so come marcare un \'${kind}\'',
			'commands.goUnavailable' => ({required Object place}) => '${place} non è attivo in questa app',
			'commands.goUnknown' => ({required Object to}) => 'Non so come andare a \'${to}\'',
			'commands.goBlocked' => 'Prima chiudi la finestra di dialogo aperta',
			'commands.operationAlreadyStarted' => 'Questa operazione ha già un marcatore di inizio',
			'commands.couldNotOpenLocation' => 'Pausa aggiunta, ma impossibile aprire la schermata della posizione',
			'commands.noTestOperations' => 'Nessuna Operazione di Test da eliminare',
			'commands.purgeTestsUnavailable' => 'PURGETESTS deve mostrare una finestra di dialogo di conferma, che qui non è disponibile',
			'commands.syncAllUnavailable' => 'SYNCALL deve mostrare una finestra di dialogo di conferma, che qui non è disponibile',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Eliminata ${count} Operazione di Test', other: 'Eliminate ${count} Operazioni di Test', ), 
			'commands.purgeTestsSomeFailed' => ({required Object purged, required Object total}) => 'Eliminate ${purged} di ${total} Operazioni di Test — le altre sono fallite; riprova PURGETESTS',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Eliminato ${count} contatto di test senza operazione', other: 'Eliminati ${count} contatti di test senza operazione', ), 
			'commands.purgeTestsContactsFailed' => 'Operazioni di Test eliminate, ma l\'eliminazione dei contatti di test senza operazione è fallita; riprova PURGETESTS',
			'commands.purgeTestsNothingToDo' => 'Non è stato eliminato nulla',
			'commands.receivedPurgesSomeFailed' => ({required Object removed, required Object total}) => 'Rimosse ${removed} di ${total} Operazioni di Test — le altre sono fallite; riprova con Rivedi',
			'commands.receivedPurgesFailed' => 'Impossibile rimuovere quelle Operazioni di Test — riprova con Rivedi',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} Operazione di Test è stata rimossa su un altro dispositivo', other: '${count} Operazioni di Test sono state rimosse su un altro dispositivo', ), 
			'commands.receivedPurgesReview' => 'Rivedi',
			'commands.settingOn' => 'On',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'Off',
			'commands.settingEmpty' => '(vuoto)',
			'commands.settingSecretSet' => '(impostato)',
			'commands.settingSecretUnset' => '(non impostato)',
			'commands.settingSelectedCount' => ({required Object count}) => '${count} selezionati',
			'commands.settingExpectsOnOff' => 'on o off',
			'commands.settingExpectsOneOf' => ({required Object choices}) => 'uno tra: ${choices}',
			'commands.settingExpectsNumber' => 'un numero',
			'commands.settingVanished' => ({required Object label}) => '“${label}” non è più disponibile',
			'commands.noCwKeyer' => 'Nessuna radio connessa può manipolare in CW',
			'commands.noKeyer' => 'Nessuna radio connessa può manipolare in CW o riprodurre memorie vocali',
			'commands.keyerNeedsOperation' => 'Apri un\'operazione per usare il keyer CW',
			'commands.esmExperimentOff' => 'Invio Trasmette i Messaggi è disattivato — attivalo con EXP ESM',
			'commands.cwSending' => ({required Object text}) => 'Trasmissione CW: ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'Messaggio CW F${n}: ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'Il messaggio CW F${n} non è stato trasmesso: le estensioni non sono pronte',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => 'Messaggio in fonia M${n}: ${error}',
			'commands.voiceMessageNotRendered' => 'le estensioni non sono pronte',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => 'Nulla trasmesso: la Radio ${radio} non può trasmetterlo',
			'commands.opStyleUnknown' => ({required Object opStyle}) => 'Non è uno stile operativo: ${opStyle}',
			'commands.opStyleTrackingOff' => 'Il tracciamento Run/S&P è disattivato — attivalo in Impostazioni › Logging',
			'commands.opStyleNeedsOperation' => 'Apri un\'operazione per impostare Run o S&P',
			'commands.so2rNoRadioB' => 'Nulla trasmesso: scegli una Radio B in Configurazione Stazione per trasmettere da questo set',
			'commands.swapExperimentOff' => 'SO2R è disattivato — attivalo con EXP SO2R',
			'commands.swapNeedsOperation' => 'Apri un\'operazione per scambiare le radio',
			'commands.swapNoRadioB' => 'Nulla scambiato: scegli una Radio B in Configurazione Stazione',
			'commands.swapEditing' => 'Nulla scambiato: prima finisci di modificare il contatto',
			'commands.swapOnAir' => ({required Object radio}) => 'Nulla scambiato: la Radio ${radio} è in aria',
			'commands.swapKeyerBusy' => ({required Object radio}) => 'Nulla scambiato: la Radio ${radio} ha messaggi in corso o in attesa',
			'commands.swapLocked' => 'Nulla scambiato: questa operazione non può accettare modifiche in questo momento',
			'commands.swapDone' => 'Radio A e B scambiate',
			'commands.swapNotConnected' => ({required Object radio}) => 'Scambiate, ma la Radio ${radio} non è connessa e non si è spostata',
			'commands.swapNoneConnected' => 'Scambiate, ma nessuna delle due radio è connessa, quindi nessuna si è spostata',
			'commands.swapSplitDone' => 'A e B scambiati',
			'commands.swapSplitOnAir' => 'Nulla scambiato: la radio è in aria',
			'commands.swapNothing' => 'Nulla da scambiare: lo split è disattivato',
			'commands.settingNotStored' => ({required Object label}) => '“${label}” non ha accettato quel valore',
			'commandDialog.hint' => 'Cerca nominativi o digita un comando',
			'commandDialog.noResults' => ({required Object text}) => 'Nessun risultato per “${text}”',
			'commandDialog.sectionCommands' => 'Comandi',
			'commandDialog.sectionGoTo' => 'Vai a',
			'commandDialog.sectionOperations' => 'Operazioni',
			'commandDialog.goHome' => 'Home',
			'commandDialog.goSettings' => 'Impostazioni',
			'commandDialog.goNewOperation' => 'Nuova operazione',
			'commandDialog.sectionSuggestions' => 'Prova',
			'commandDialog.lookingUp' => 'Ricerca del nominativo…',
			'commandDialog.blockedByPane' => 'Impossibile usare i comandi mentre è aperto un pannello o una finestra di dialogo',
			'sets.newFolder' => 'Nuova Cartella',
			'sets.deleteFolder' => 'Elimina Cartella',
			'sets.deleteFolderConfirm' => ({required Object name}) => 'Eliminare la cartella ${name}? Il suo contenuto sale di un livello.',
			'sets.rename' => 'Rinomina',
			'sets.duplicate' => 'Duplica',
			'sets.duplicateName' => ({required Object name}) => 'Copia di ${name}',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => 'Impossibile duplicare ${name}: ${error}',
			'sets.moveTo' => 'Sposta in…',
			'sets.moveTitle' => ({required Object name}) => 'Sposta ${name} in',
			'sets.topLevel' => 'Livello principale',
			'sets.export' => 'Esporta…',
			'sets.import' => 'Importa…',
			'sets.delete' => 'Elimina…',
			'sets.deleteSet' => 'Elimina Set',
			'sets.deleteConfirm' => ({required Object name}) => 'Eliminare ${name}? Questa azione non può essere annullata.',
			'sets.deleteFailed' => ({required Object name, required Object error}) => 'Impossibile eliminare ${name}: ${error}',
			'sets.inUse' => 'In uso',
			'sets.actions' => ({required Object name}) => 'Azioni per ${name}',
			'sets.empty' => 'Cartella vuota',
			'sets.exported' => ({required Object location}) => 'Salvato in ${location}',
			'sets.exportedNamed' => ({required Object names}) => 'Salvato: ${names}',
			'sets.exportFailed' => ({required Object error}) => 'Impossibile esportare: ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'Impossibile aprire il file: ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => 'Impossibile importare ${filename}: ${error}',
			'sets.imported' => ({required Object name}) => 'Importato ${name}',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} non è un set che questa app può leggere: ${problem}',
			'sets.problemUnreadable' => 'non è un file di set',
			'sets.problemWrongKind' => 'contiene un altro tipo di set',
			'sets.problemNewerVersion' => 'è stato scritto da una versione più recente dell\'app',
			'sets.problemMalformed' => 'alcune sue parti sono danneggiate',
			'sets.extensionsFolder' => 'Estensioni',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name} proviene dall\'estensione ${extension}.\nPer apportare modifiche, duplicalo in ${manage} e usa la copia.',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Importato ${name}, con ${n} problema', other: 'Importato ${name}, con ${n} problemi', ), 
			'sets.problems' => 'Problemi…',
			'sets.problemsTitle' => ({required Object name}) => 'Problemi in ${name}',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${n} problema', other: '${n} problemi', ), 
			'themes.label' => 'Tema Colori',
			'themes.title' => 'Temi',
			'themes.manage' => 'Gestisci Temi…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'Il Mio Tema',
			'themes.fileLabel' => 'Tema Ham2K',
			'themes.fileStem' => 'Tema',
			'themes.missing' => 'Questo tema non è su questo dispositivo',
			'themes.modeFixed.light' => 'Questo tema è sempre in Modalità Chiara',
			'themes.modeFixed.dark' => 'Questo tema è sempre in Modalità Scura',
			'themes.replaceTitle' => 'Sostituisci Tema',
			'themes.replaceText' => ({required Object name}) => 'Hai già ${name}. Sostituirlo con questo file, o tenerli entrambi?',
			'themes.replace' => 'Sostituisci',
			'themes.keepBoth' => 'Tieni Entrambi',
			'themes.allLayouts' => 'Tema Colori per Tutti i Layout',
			'themes.overrideOption' => 'Personalizza…',
			'themes.overrideEdit' => 'Modifica Personalizzazione…',
			'themes.overrideTitle' => ({required Object name}) => 'Personalizzazione del Tema di ${name}',
			'themes.overrideColors' => 'Colori',
			'themes.overrideColorsHelp' => 'Imposta i colori e regolali come fa un file di tema, in aggiunta al tema e alla modalità scelti sopra.',
			'themes.overrideUnreadable' => 'Da questo testo non è possibile leggere una personalizzazione.',
			'keyboardShortcuts.title' => 'Scorciatoie da Tastiera',
			'keyboardShortcuts.description' => 'Personalizza le assegnazioni dei tasti',
			'keyboardShortcuts.search' => 'Cerca comandi e tasti',
			'keyboardShortcuts.sets.label' => 'Set di Scorciatoie',
			'keyboardShortcuts.sets.title' => 'Set di Scorciatoie da Tastiera',
			'keyboardShortcuts.sets.manage' => 'Gestisci Set di Scorciatoie…',
			'keyboardShortcuts.sets.appDefaults' => 'Predefinite dell\'App',
			'keyboardShortcuts.sets.carriedName' => 'Le Mie Scorciatoie',
			'keyboardShortcuts.sets.appDefaultsLocked' => 'Predefinite dell\'App sono i tasti propri dell\'app. Per cambiarli, duplica Predefinite dell\'App in Gestisci Set di Scorciatoie… e usa la copia.',
			'keyboardShortcuts.sets.fileLabel' => 'Scorciatoie da tastiera Ham2K',
			'keyboardShortcuts.sets.fileStem' => 'Scorciatoie da Tastiera',
			'keyboardShortcuts.resetAll' => 'Ripristina Tutto',
			'keyboardShortcuts.resetAllTitle' => 'Ripristinare tutte le scorciatoie?',
			'keyboardShortcuts.resetAllBody' => 'Ogni comando torna ai suoi tasti predefiniti, e i tasti assegnati ai comandi digitati vengono rimossi.',
			'keyboardShortcuts.resetAllKeepsMidi' => 'I comandi mantengono i controlli MIDI a loro assegnati.',
			'keyboardShortcuts.reset' => 'Ripristina',
			'keyboardShortcuts.noKey' => 'Nessun tasto',
			'keyboardShortcuts.changed' => 'Modificata',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} è assegnato anche a ${commands}',
			'keyboardShortcuts.groupApp' => 'App',
			'keyboardShortcuts.groupKeying' => 'Manipolazione',
			'keyboardShortcuts.groupStation' => 'Stazione',
			'keyboardShortcuts.groupLogging' => 'Logging',
			'keyboardShortcuts.groupCommands' => 'Comandi',
			'keyboardShortcuts.groupFixed' => 'Tasti Fissi',
			'keyboardShortcuts.contextApp' => 'Ovunque',
			'keyboardShortcuts.contextLogView' => 'Viste Operazione, Caccia e Log',
			'keyboardShortcuts.contextOperation' => 'Vista Operazione, quando si manipola una radio CAT',
			'keyboardShortcuts.contextLogging' => 'Nel pannello di logging',
			'keyboardShortcuts.contextStation' => 'Viste Operazione e Caccia',
			'keyboardShortcuts.addCommand' => 'Aggiungi un Comando…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => 'Comando sconosciuto: ${command}',
			'keyboardShortcuts.command.commandDialog' => 'Apri la finestra dei comandi',
			'keyboardShortcuts.command.toggleTheme' => 'Alterna tra chiaro e scuro',
			'keyboardShortcuts.command.toggleLanguage' => 'Alterna tra inglese e spagnolo',
			'keyboardShortcuts.command.fontScaleUp' => 'Testo più grande',
			'keyboardShortcuts.command.fontScaleDown' => 'Testo più piccolo',
			'keyboardShortcuts.command.fontScaleReset' => 'Testo a dimensione normale',
			'keyboardShortcuts.command.densityLooser' => 'Layout più spazioso',
			'keyboardShortcuts.command.densityDenser' => 'Layout più compatto',
			'keyboardShortcuts.command.densityAuto' => 'Densità del layout automatica',
			'keyboardShortcuts.command.find' => 'Cerca nel log',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => 'Trasmetti il messaggio ${n}',
			'keyboardShortcuts.command.keyboardMode' => 'Attiva o disattiva la modalità tastiera',
			'keyboardShortcuts.command.stopKeying' => 'Ferma la trasmissione',
			'keyboardShortcuts.command.toggleStyle' => 'Alterna tra Run e S&P',
			'keyboardShortcuts.command.ptt' => 'Push to talk',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R: ascolta entrambe le radio, o solo quella con il focus',
			'keyboardShortcuts.command.wipe' => 'Cancella il contatto in inserimento',
			'keyboardShortcuts.command.nextSuggestion' => 'Nominativo suggerito successivo',
			'keyboardShortcuts.command.previousSuggestion' => 'Nominativo suggerito precedente',
			'keyboardShortcuts.command.vfoFineUp' => 'VFO su di un passo fine',
			'keyboardShortcuts.command.vfoFineDown' => 'VFO giù di un passo fine',
			'keyboardShortcuts.command.vfoCoarseUp' => 'VFO su di un passo ampio',
			'keyboardShortcuts.command.vfoCoarseDown' => 'VFO giù di un passo ampio',
			'keyboardShortcuts.command.spotsNext' => 'Prossimo spot salendo in banda',
			'keyboardShortcuts.command.spotsPrevious' => 'Prossimo spot scendendo in banda',
			'keyboardShortcuts.command.spotsNextMult' => 'Prossimo nuovo moltiplicatore salendo in banda',
			'keyboardShortcuts.command.spotsPreviousMult' => 'Prossimo nuovo moltiplicatore scendendo in banda',
			'keyboardShortcuts.fixed.callsign' => 'Digitazione dei nominativi',
			'keyboardShortcuts.fixed.escape' => 'Ferma la trasmissione, torna indietro di un passo o chiudi',
			'keyboardShortcuts.fixed.enter' => 'Metti a log il contatto',
			'keyboardShortcuts.fixed.space' => 'Campo successivo',
			'keyboardShortcuts.fixed.tab' => 'Campo successivo o precedente',
			'keyboardShortcuts.fixed.arrows' => 'Spostati tra campi, controlli e log',
			'keyboardShortcuts.fixed.walk' => 'Scorri il log a pagine, o vai all\'inizio o alla fine',
			'keyboardShortcuts.fixed.undo' => 'Annulla una cancellazione o un\'eliminazione',
			'keyboardShortcuts.editor.addShortcut' => 'Aggiungi Scorciatoia',
			'keyboardShortcuts.editor.listening' => 'Premi i tasti per la scorciatoia…',
			'keyboardShortcuts.editor.listeningHint' => 'Esc interrompe l\'ascolto',
			'keyboardShortcuts.editor.addMidi' => 'Aggiungi Controllo MIDI',
			'keyboardShortcuts.editor.listeningMidi' => 'Premi un pulsante sul tuo controller MIDI…',
			'keyboardShortcuts.editor.midiNoController' => 'Nessun controller MIDI è connesso. Aggiungine uno in Configurazione Stazione.',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'Quel controllo è assegnato nelle impostazioni proprie di ${controller}, che prevalgono su una scorciatoia.',
			'keyboardShortcuts.editor.midiAlready' => 'Quel controllo è già qui.',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => 'Era assegnato a ${command}; salvando viene spostato qui.',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => 'Aggiungi',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} appartiene ai campi di logging o a una finestra di dialogo, e non può essere cambiato.',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => '${keys} serve per digitare i nominativi. Tienilo premuto insieme a Cmd, Ctrl o Alt.',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => 'Il sistema potrebbe intercettare ${keys} prima che l\'app lo veda.',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys} si digita anche nel campo del nominativo, per i comandi dell\'ora e i tag di banda. Se assegnato, lì prevale la scorciatoia.',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} è già uno dei tasti di questo comando.',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => 'Togli ${keys} a “${command}”',
			'keyboardShortcuts.editor.resetDefault' => 'Ripristina Predefinito',
			'keyboardShortcuts.editor.remove' => 'Rimuovi',
			'keyboardShortcuts.editor.commandLabel' => 'Comando',
			'keyboardShortcuts.editor.commandHint' => 'Inserisci un comando valido, o più comandi separati da ";"',
			'keyboardShortcuts.editor.removeCommand' => 'Rimuovi Comando',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => 'Nessun comando corrisponde a “${text}”',
			'keyboardShortcuts.editor.noShortcuts' => 'Ancora nessun tasto',
			'keyboardShortcuts.file.importTitle' => 'Importa Scorciatoie',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => 'Scritto su ${platform}.',
			'keyboardShortcuts.file.writtenOnUnknown' => 'Il file non dice su quale tastiera è stato scritto.',
			'keyboardShortcuts.file.translate' => 'A cosa deve corrispondere ciascuno di questi tasti su questa tastiera?',
			'keyboardShortcuts.file.leaveOut' => 'Escludi quelle scorciatoie',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'Sconosciuti in questa versione, quindi esclusi: ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'Non sono scorciatoie, quindi escluse: ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'Tasti che l\'app riserva a sé, quindi esclusi: ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'Assegnati a più di un comando dopo l\'importazione: ${keys}',
			'keyboardShortcuts.file.importAction' => 'Importa',
			'keyboardShortcuts.modifier.cmd' => '⌘ Command',
			'keyboardShortcuts.modifier.ctrl' => 'Ctrl',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => 'Questa build è scaduta',
			'expiredBuild.body' => 'Per favore visita ham2k.com e scarica una versione più recente.',
			'expiredBuild.visit' => 'Visita ham2k.com',
			'expiredBuild.dismiss' => 'Continua comunque',
			'staleness.codePushFloorTitle' => 'Un aggiornamento importante è in attesa',
			'staleness.codePushFloorBody' => 'Questa versione ha una correzione che non hai ancora.',
			'staleness.restartToApply' => 'Riavvia l\'app per applicarlo.',
			'staleness.quitAndReopen' => 'Esci dall\'app e riaprila per applicarlo.',
			'staleness.reopenToApply' => 'Chiudi l\'app e riaprila per applicarlo.',
			'staleness.ignoreForNow' => 'Ignora per ora',
			'spotting.noQsoYet' => 'Ancora nessun QSO a log da spottare.',
			'spotting.setFrequencyFirst' => 'Prima imposta una frequenza.',
			'spotting.nothingToSpot' => 'Niente da spottare — nessuna estensione offre lo spotting qui.',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => 'Nessuna fonte spot corrisponde a "${source}" — installate: ${sources}.',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '"${source}" non fa spotting qui — disponibili: ${sources}.',
			'spotting.selfSpotTo' => ({required Object sources}) => 'Auto-spot su ${sources}?',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => 'Auto-spot su ${sources} con "${comment}"?',
			'spotting.selfSpottingTo' => ({required Object sources}) => 'Auto-spot su ${sources}…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => 'Auto-spot su ${sources}: ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => 'Spottare l\'ultimo QSO a log su ${sources}?',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => 'Spottare l\'ultimo QSO a log su ${sources} con "${comment}"?',
			'spotting.spottingLastTo' => ({required Object sources}) => 'Spot dell\'ultimo QSO su ${sources}…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => 'Spot dell\'ultimo QSO su ${sources}: ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => 'Spottare ${call} su ${sources}?',
			'spotting.spotCallToWithComment' => ({required Object call, required Object sources, required Object comment}) => 'Spottare ${call} su ${sources} con "${comment}"?',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => 'Spot di ${call} su ${sources}…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => 'Spot di ${call} su ${sources}: ${comment}',
			'spotting.incompleteCall' => 'Impossibile spottare un nominativo incompleto — prima completa il nominativo.',
			'spotting.notACall' => ({required Object call}) => 'Impossibile spottare ${call} — non è un nominativo.',
			'spotting.needsLiveTime' => 'Gli spots si pubblicano solo con l\'ora in tempo reale.',
			'spotting.spotFailed' => ({required Object source, required Object message}) => 'Spot su ${source} fallito: ${message}',
			'spotting.unknownError' => 'errore sconosciuto',
			'spotting.notSent' => 'Spot non inviato.',
			'spotting.allSkipped' => 'Spot non inviato: tutte le fonti spot lo hanno saltato.',
			'spotting.notRefreshedOffline' => 'Nessuna connessione — gli spots non sono stati aggiornati',
			'spotting.noDestination' => 'Spot non inviato: nessuna destinazione lo accetta — vedi Destinazioni nelle impostazioni dello Spotting.',
			'spotting.noAutoDestination' => 'Nessuna destinazione accetta i re-spot automatici — vedi Destinazioni nelle impostazioni dello Spotting.',
			'dataFiles.downloading' => 'Scaricamento…',
			'dataFiles.upToDate' => 'Già aggiornato',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => 'Impossibile scaricare ${name}',
			'dataFiles.downloadFailedWebHint' => 'Potrebbe essere un problema di rete, oppure l\'host di questo link potrebbe non consentire di scaricare direttamente da un browser web. Prova l\'app desktop o mobile, oppure un altro servizio di hosting.',
			'dataFiles.downloadTimedOut' => 'Il server ha impiegato troppo tempo a rispondere. Riprova più tardi.',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host} ha risposto con un errore (HTTP ${status}). Riprova più tardi.',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host} non ha potuto fornire questo file (HTTP ${status}). Controlla che il suo indirizzo sia ancora corretto.',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host} non è un indirizzo da cui questa estensione può scaricare.',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host} ha risposto con qualcosa di diverso dal file — spesso è la pagina di accesso di una rete Wi-Fi. Riprova quando sei in rete.',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'N1MM non ha un file di call history per ${stem}.',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => 'Lo scaricamento della call history di N1MM per ${stem} non ha funzionato. Riprova più tardi.',
			'dataFiles.processingFailedTitle' => ({required Object name}) => 'Impossibile elaborare ${name}',
			'dataFiles.importTooSmall' => ({required Object imported, required Object existing}) => 'Il file scaricato conteneva solo ${imported} dei ${existing} record presenti su questo dispositivo, quindi quelli che mancavano sono stati mantenuti. Se lo aggiorni da Impostazioni › Dati Fuori Rete viene accettato comunque.',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Importato ${count} record per ${label}.', other: 'Importati ${count} record per ${label}.', ), 
			'dataFiles.importedData' => ({required Object label}) => 'Dati importati per ${label}.',
			'dataFiles.cleanedUpTitle' => 'Dati delle estensioni ripuliti',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Rimossi i dati di ${count} file di dati di estensioni non più installate.', other: 'Rimossi i dati di ${count} file di dati di estensioni non più installate.', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} record',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} record', other: '${count} record', ), 
			'dataFiles.definitionUnavailable' => 'La fonte del file non ha fornito una definizione — la sua estensione potrebbe essere in fase di riavvio o mal configurata. Riprova tra un momento.',
			'updates.updateAvailable' => 'Aggiornamento disponibile',
			'updates.newVersionAvailable' => ({required Object version}) => 'È disponibile una nuova versione (${version}).',
			'updates.getIt' => 'Scaricala',
			'updates.ok' => 'OK',
			'updates.updateReady' => 'Aggiornamento pronto',
			'updates.restartToApply' => 'È stato scaricato un aggiornamento. Riavvia per applicarlo.',
			'updates.appliesNextLaunch' => 'È stato scaricato un aggiornamento. Verrà applicato la prossima volta che apri l\'app.',
			'updates.restartNow' => 'Riavvia ora',
			'updates.reloadToUpdate' => 'È disponibile una versione più recente di questa pagina. Ricarica per ottenerla.',
			'updates.reloadNow' => 'Ricarica ora',
			'updates.checkForUpdates' => 'Controllo degli aggiornamenti',
			'updates.checkingForUpdates' => 'Controllo aggiornamenti…',
			'updates.upToDate' => 'Tutto aggiornato',
			'updates.checkFailed' => 'Impossibile controllare gli aggiornamenti',
			'updates.automaticChecks' => 'Controlla automaticamente',
			'updates.automaticChecksDescription' => 'Cerca nuove versioni in background, dal prossimo avvio dell\'app',
			'extensionService.runtimeNotReady' => 'L\'ambiente di esecuzione delle estensioni non è pronto.',
			'extensionService.testFailed' => ({required Object error}) => 'Test fallito: ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => 'Connesso come ${identity}',
			'extensionService.invalidFieldConfiguration' => 'Configurazione del campo non valida',
			'extensionService.invalidValue' => 'Valore non valido',
			'extensionService.validationError' => ({required Object error}) => 'Errore di validazione: ${error}',
			'extensionService.actionFailed' => ({required Object error}) => 'Azione fallita: ${error}',
			'extensionService.commandFailed' => 'Esecuzione del comando fallita',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name} non può cambiare le impostazioni: non l\'ha chiesto all\'installazione',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name} non può controllare la radio: non l\'ha chiesto all\'installazione',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name} non può eseguirlo: è uno dei comandi da sviluppatore dell\'app stessa',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name} ha impostato ${setting} a ${value}',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name} ha attivato il layout ${layout}',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name} ha aggiunto il layout ${layout}',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name} ha modificato il layout ${layout}',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name} ha rimosso il layout ${layout}',
			'extensionService.changedTheme' => ({required Object name}) => '${name} ha cambiato i colori',
			'extensionService.restoredTheme' => ({required Object name}) => '${name} ha ripristinato i tuoi colori',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name} non ha potuto cambiare un\'impostazione',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name} non ha potuto modificare i layout',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name} non ha potuto cambiare i colori',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => 'Al momento non è possibile inviare segnalazioni',
			'extensionService.stashUnavailable' => 'L\'Archivio File di Ham2K non è raggiungibile al momento',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => 'Nessuna risposta da ${names} alla ricerca delle attività, quindi alcuni risultati potrebbero mancare.',
			'extensionService.activitySearchSomeSourcesFailed' => 'Alcune estensioni di attività non hanno risposto alla ricerca, quindi alcuni risultati potrebbero mancare.',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name} ha impiegato troppo tempo nei suoi timer. Sono fermi finché le estensioni non si riavviano.',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => 'I timer di ${name} continuavano a fallire. Sono fermi finché le estensioni non si riavviano.',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => 'Un timer di ${name} si è bloccato. I suoi timer sono fermi finché le estensioni non si riavviano.',
			'gpsFollower.noPermissionTitle' => 'Posizione GPS in tempo reale in pausa',
			'gpsFollower.noPermission' => 'Impossibile determinare la posizione di questo dispositivo. Consenti l\'accesso alla posizione per mantenere aggiornata in tempo reale la posizione dell\'operazione.',
			'operationLocationScreen.title' => 'Posizione dell\'Operazione',
			'operationLocationScreen.selectedLocation' => 'Posizione Selezionata',
			'operationLocationScreen.gridSquare' => 'Locatore del quadrato della griglia di Maidenhead',
			'operationLocationScreen.gridInvalid' => 'Servono 4, 6, 8 o 10 caratteri, come FN31pr',
			'operationLocationScreen.suggestedLocations' => 'Localizzazioni Suggerite',
			'operationLocationScreen.deviceGps' => 'GPS Dispositivo',
			'operationLocationScreen.peerGps' => ({required Object device}) => 'GPS da ${device}',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => 'GPS da ${receiver}',
			'operationLocationScreen.liveGps' => 'Posizione GPS in tempo reale',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => '${grid} adesso — si aggiorna ogni 5 minuti',
			'operationLocationScreen.locating' => 'Localizzazione…',
			'operationLocationScreen.gpsUnavailable' => 'Posizione non disponibile',
			'operationLocationScreen.permissionDenied' => 'Autorizzazione alla posizione negata',
			'operationLocationScreen.permissionBlocked' => 'Autorizzazione alla posizione bloccata',
			'operationLocationScreen.moreDetails' => 'Altri Dettagli',
			'operationLocationScreen.stateOrProvince' => 'Stato o Provincia (opzionale)',
			'operationLocationScreen.controlsUnavailableTitle' => 'Controlli delle attività non disponibili',
			'operationLocationScreen.controlsUnavailableReason' => 'Queste referenze sono ancora utilizzabili; semplicemente non è stato possibile raggiungere le loro attività.',
			'operationLocationScreen.controlsUnavailableRetry' => 'Riprova',
			'operationLocationScreen.county' => 'Contea (opzionale)',
			'versionLabel.version' => ({required Object version}) => 'Versione ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'Patch ${patch}',
			'versionLabel.build' => ({required Object build}) => 'build ${build}',
			'notices.emptyHistory' => 'Ancora nessun avviso',
			'notices.webStorageInMemory' => 'Questo browser non ha potuto fornire uno spazio di archiviazione persistente — il log risiede solo in memoria e andrà PERSO alla chiusura di questa scheda. Usa una versione recente di Chrome, Firefox, Safari o Edge.',
			'notices.webStorageUnreliable' => 'Questo browser sta usando un\'archiviazione di riserva che non è sicura con più schede — tieni aperta una sola scheda e lascia attiva la sincronizzazione.',
			'notices.logFromNewerBuildTitle' => 'Questo log richiede una versione più recente',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'Il tuo log è stato scritto da una versione più recente di questa app (versione di archiviazione ${storage}; questa comprende la ${understood}), quindi non può essere aperto e i nuovi contatti non verranno salvati. Installa di nuovo la versione più recente — oppure, se volevi proprio usare questa build, indicale una cartella dei dati diversa. Il log si trova in ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'Il tuo log è stato scritto da una versione più recente di questa app (versione di archiviazione ${storage}; questa comprende la ${understood}), quindi non può essere aperto e i nuovi contatti non verranno salvati. Apri invece questo log con quella versione più recente.',
			'notices.uncleanQuit' => 'L\'ultima volta questa app si è chiusa prima di finire di salvare, quindi le tue modifiche più recenti potrebbero mancare.',
			'notices.unfinishedImportTitle' => 'Un\'importazione non è terminata',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => 'Questa app si è chiusa prima di finire di importare ${filename}, quindi alcuni dei suoi ${total} contatti potrebbero mancare. Importa di nuovo il file per aggiungere gli altri: i contatti già presenti nel log vengono riconosciuti, non aggiunti due volte.',
			'notices.quitDuringImportTitle' => 'Un\'importazione è ancora in corso',
			'notices.quitDuringImport' => ({required Object filename, required Object written, required Object total}) => 'L\'importazione di ${filename} è ancora in corso (${written} di ${total} contatti). Se esci ora, si ferma lì.',
			'notices.quitDuringImportKeep' => 'Continua a importare',
			'notices.quitDuringImportQuit' => 'Esci comunque',
			'notices.preferencesRestoredTitle' => 'Impostazioni ripristinate da un backup',
			'notices.preferencesRestored' => 'Non è stato possibile leggere il file delle impostazioni, quindi l\'app ne ha ripristinato l\'ultima copia valida. Ciò che hai cambiato nella sessione precedente potrebbe dover essere impostato di nuovo. Il file illeggibile è conservato accanto, con il nome shared_preferences.corrupt-….json.',
			'notices.preferencesResetTitle' => 'Impostazioni riportate ai valori predefiniti',
			'notices.preferencesReset' => 'Non è stato possibile leggere il file delle impostazioni e non c\'era un backup a cui ricorrere, quindi l\'app è partita con i valori predefiniti. Il file illeggibile è conservato nella cartella dei dati dell\'app, con il nome shared_preferences.corrupt-….json.',
			'notices.autoConnectHeldTitle' => ({required Object name}) => '${name} non è stata connessa automaticamente',
			'notices.autoConnectHeld' => ({required Object name}) => 'L\'ultima volta che ha iniziato a connettersi a ${name} questa app ha smesso di rispondere, quindi stavolta l\'ha lasciata stare per non rischiare che succeda di nuovo. Controlla che la radio sia accesa e che il cavo sia collegato, poi premi Connetti per quella radio nelle Impostazioni.',
			'notices.keychainMoveTitle' => 'Impossibile spostare alcune password',
			'notices.keychainMove' => 'Ham2K Power Logger ora conserva le sue password e i suoi accessi nel portachiavi sotto il proprio nome, ma non è ancora stato possibile spostarvi alcuni dei tuoi. Finché non scegli, continua a usarli dove si trovano. Scegli Riprova per ritentare — macOS potrebbe chiederti la password del portachiavi di login — oppure continua senza e inseriscili di nuovo dove serve.',
			'notices.keychainMoveRetry' => 'Riprova',
			'notices.keychainMoveContinue' => 'Continua senza',
			'notices.syncAccountReplacedTitle' => 'Questo Mac si sincronizza con un nuovo account',
			'notices.so2rSplit' => ({required Object radio}) => 'La radio ${radio} sta lavorando in split in SO2R.',
			'notices.so2rSplitEnd' => 'Termina split',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'L\'app non ha potuto portare con sé l\'identità di sincronizzazione di questo Mac quando ha spostato le sue password nel portachiavi, quindi il server di sincronizzazione lo ha assegnato a un nuovo account (#${account}) e ora il tuo log si sincronizza lì. Per sincronizzare invece con il tuo account precedente (#${previous}), collega di nuovo questo Mac a quell\'account nelle impostazioni di Sincronizzazione.',
			'syncAccount.anonymous' => ({required Object id}) => 'Account Anonimo (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email} (conferma in sospeso)',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email} (conferma in sospeso - #${id})',
			'deepLink.needsAnOperation' => 'Prima inizia un\'operazione, poi invia di nuovo quel contatto',
			'deepLink.waitingInOperation' => 'Quel contatto è in attesa nell\'operazione dietro questa schermata',
			'deepLink.waitingInChasing' => 'Quel contatto è in attesa in Caccia, dietro questa schermata',
			'deepLink.unknownActivities' => ({required Object refs}) => 'Questo dispositivo non ha alcuna attività per ${refs}, quindi quelle referenze sono state omesse',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'Impossibile raggiungere le tue attività, quindi ${refs} è stata omessa — riprova con quel link',
			'deepLink.askTitle' => ({required Object sender}) => 'Link da ${sender}',
			'deepLink.askTitleUnknown' => 'Link da un\'altra app',
			'deepLink.askTune' => ({required Object where}) => 'Sintonizzare la radio su ${where}?',
			'deepLink.askQso' => ({required Object calls}) => 'Compilare un contatto con ${calls}?',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => 'Compilare un contatto con ${calls} e sintonizzare la radio su ${where}?',
			'deepLink.askOperation' => ({required Object refs}) => 'Aprire l\'operazione per ${refs}, iniziandone una se serve?',
			'deepLink.askJoin' => 'Chiedere di unirsi all\'operazione condivisa a cui si riferisce questo link?',
			'deepLink.askRemember' => ({required Object sender}) => 'Non chiedere più per i link da ${sender}',
			'deepLink.askRememberUnknown' => 'Non chiedere più per i link da qualsiasi altra app',
			'deepLink.allow' => 'Consenti',
			'deepLink.deny' => 'Nega',
			'confirmDevice.title' => 'Conferma un Dispositivo',
			'confirmDevice.codePrompt' => 'Inserisci il codice mostrato sul dispositivo che vuole unirsi a questo account.',
			'confirmDevice.code' => 'Codice',
			'confirmDevice.lookUp' => 'Cerca',
			'confirmDevice.codeNotFound' => 'Nessuna richiesta corrisponde a quel codice. I codici scadono dopo 10 minuti — chiedine uno nuovo all\'altro dispositivo.',
			'confirmDevice.linkExpired' => 'Quel link è scaduto. Chiedi all\'altro dispositivo di mostrare un nuovo codice QR.',
			'confirmDevice.areYouSure' => ({required Object device}) => 'Collegare ${device} a questo account?',
			'confirmDevice.unnamedDevice' => 'un dispositivo senza nome',
			'confirmDevice.grantWarning' => 'Potrà leggere e modificare ogni operazione e QSO di questo account.',
			'confirmDevice.needsSyncTitle' => 'Questo dispositivo non si sincronizza ancora',
			'confirmDevice.needsSyncText' => 'Attiva la sincronizzazione con Ham2K Log Filer e collega questo dispositivo a un account prima che possa ammetterne un altro.',
			'confirmDevice.malformedRequest' => 'Il server di sincronizzazione ha inviato una richiesta che questa app non è riuscita a leggere. Chiedi all\'altro dispositivo di riprovare.',
			'confirmDevice.linkIt' => 'Collega Dispositivo',
			'switchAccounts.noAccountDetails' => 'Ancora nessun dettaglio dell\'account',
			'switchAccounts.currentAccount' => 'Account attuale',
			'switchAccounts.otherAccounts' => 'Altri account',
			'switchAccounts.linkToAnother' => 'Collega a un altro account',
			'switchAccounts.linkWithSibling' => 'Collega con un\'altra app Ham2K',
			'switchAccounts.linkWithPolo' => 'Collega con l\'account della versione precedente',
			'switchAccounts.linkWithSiblingDescription' => 'Hai installato un\'altra app Ham2K. Collegati con l\'account usato lì.',
			'switchAccounts.siblingPrompt' => ({required Object app}) => 'Approva la richiesta in ${app}, poi torna qui.',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => 'Apri di nuovo ${app}',
			'switchAccounts.siblingNoGrant' => 'Non ha funzionato? Aprila di nuovo, o torna indietro e collegati in un altro modo.',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => 'Impossibile aprire ${app}.',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'Il link è scaduto e ne è pronto uno nuovo — apri di nuovo ${app}.',
			'switchAccounts.tryAgain' => 'Riprova',
			'switchAccounts.linkWithQr' => 'Collega con un codice QR',
			'switchAccounts.linkWithQrDescription' => 'Scansionalo da un dispositivo che usa già l\'account',
			'switchAccounts.linkWithEmail' => 'Collega con un indirizzo email',
			'switchAccounts.linkWithEmailDescription' => 'Conferma con un codice o un link via email',
			'switchAccounts.enterEmailPrompt' => 'Inserisci l\'indirizzo email dell\'account che vuoi far usare a questo dispositivo.',
			'switchAccounts.emailAddress' => 'Indirizzo email',
			'switchAccounts.linkAccount' => 'Collega account',
			'switchAccounts.copiedCode' => 'Codice copiato negli appunti',
			'switchAccounts.copyCode' => 'Copia codice',
			'switchAccounts.codePrompt' => ({required Object email}) => 'Apri l\'app Ham2K su un dispositivo già collegato con ${email} e inserisci questo codice per approvare la richiesta:',
			'switchAccounts.waitingForConfirmation' => 'In attesa di conferma…',
			'switchAccounts.sendEmailInstead' => 'Invia invece un\'email di conferma',
			'switchAccounts.emailSent' => ({required Object email}) => 'È stata inviata un\'email a ${email}. Aprila e conferma la richiesta per collegare questo dispositivo.',
			'switchAccounts.resendEmail' => 'Invia di nuovo l\'email',
			'switchAccounts.qrPrompt' => 'Scansiona questo codice QR da un dispositivo già collegato all\'account che vuoi — ad esempio con un\'app Ham2K sul tuo telefono.',
			'switchAccounts.serverUnreachable' => 'Impossibile raggiungere il server di sincronizzazione. Riprova più tardi.',
			'switchAccounts.emailRequired' => 'Inserisci un indirizzo email da collegare.',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => 'Nessun account trovato per ${email}.',
			'switchAccounts.serverRejected' => ({required Object error}) => 'Il server di sincronizzazione ha rifiutato la richiesta: ${error}',
			'switchAccounts.noLinkCode' => 'Il server di sincronizzazione non ha restituito un codice di collegamento. Riprova più tardi.',
			'switchAccounts.noConfirmationCode' => 'Il server di sincronizzazione non ha inviato un codice di conferma. Riprova più tardi.',
			'switchAccounts.switchNotAccepted' => 'Quell\'account non ha accettato il cambio. Prova invece a collegarlo con un indirizzo email.',
			'switchAccounts.requestFailed' => 'Qualcosa è andato storto nella comunicazione con il server di sincronizzazione. Riprova più tardi.',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} QSO', other: '${count} QSO', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} operazione', other: '${count} operazioni', ), 
			'qsonImport.title' => 'Importa Operazione QSON',
			'qsonImport.description' => 'Crea una nuova operazione da un file QSON, come quelli che la Modalità Sviluppatore esporta qui o in PoLo.',
			'qsonImport.importing' => ({required Object filename}) => 'Importazione di ${filename}…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => 'Impossibile importare ${filename}: ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'Impossibile aprire un file da importare: ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} non è testo UTF-8, quindi non è un file QSON',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} non è un file JSON, quindi non è un file QSON',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} non contiene un\'operazione QSON',
			'qsonImport.busy' => 'È già in corso un\'importazione. Attendi che finisca prima di avviarne un\'altra.',
			'adifImport.title' => 'Importa QSO da ADIF',
			'adifImport.reading' => ({required Object filename}) => 'Lettura di ${filename}…',
			'adifImport.comparing' => ({required Object filename}) => 'Confronto di ${filename} con le importazioni precedenti…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} record', other: '${formatted} record', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${total} record, ${unique} QSO unico', other: '${total} record, ${unique} QSO unici', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} già nel tuo log', other: '${formatted} già nel tuo log', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'Questo file è già stato importato il ${date}',
			'adifImport.downloadCopy' => 'Scaricalo',
			'adifImport.copyUnavailable' => ({required Object filename}) => 'Impossibile scaricare la copia di ${filename}.',
			'adifImport.noCopyKept' => ({required Object filename}) => 'Non è conservata alcuna copia di ${filename}.',
			'adifImport.copySaved' => ({required Object location}) => 'Salvato in ${location}',
			'adifImport.copySavedNamed' => ({required Object names}) => 'Salvato: ${names}',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} eliminato dal tuo log, quindi non importato di nuovo', other: '${formatted} eliminati dal tuo log, quindi non importati di nuovo', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} QSO non indica con quale nominativo è stato fatto', other: '${formatted} QSO non indicano con quale nominativo sono stati fatti', ), 
			'adifImport.stationCallLabel' => 'Importali come',
			'adifImport.stationCallConfirm' => 'Continua',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} verrà importato', other: '${formatted} verranno importati', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} nuovo contatto', other: '${formatted} nuovi contatti', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} verrà unito a un contatto esistente', other: '${formatted} verranno uniti a contatti esistenti', ), 
			'adifImport.showChanges' => 'Mostra modifiche',
			'adifImport.hideChanges' => 'Nascondi modifiche',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}',
			'adifImport.emptyValue' => '(vuoto)',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} campo vuoto compilato', other: '${formatted} campi vuoti compilati', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'e ${count} altro contatto', other: 'e ${formatted} altri contatti', ), 
			'adifImport.noReplacements' => 'Nel tuo log non viene sostituito nulla',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} non può essere importato (nessun nominativo)', other: '${formatted} non possono essere importati (nessun nominativo)', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} richiede un controllo più attento', other: '${formatted} richiedono un controllo più attento', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Impossibile leggere referenze e conferme per ${count} contatto', other: 'Impossibile leggere referenze e conferme per ${formatted} contatti', ), 
			'adifImport.partialRefs' => ({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Le referenze o le conferme di ${programs} potrebbero essere incomplete per ${count} contatto', other: 'Le referenze o le conferme di ${programs} potrebbero essere incomplete per ${formatted} contatti', ), 
			'adifImport.stackingTypesUnknown' => 'I contatti uniti potrebbero perdere una referenza — le attività non hanno saputo indicare quali tipi possono coesistere. Annulla e riprova per evitarlo.',
			'adifImport.nothingToImport' => 'In questo file non c\'è niente che si possa importare',
			'adifImport.confirm' => 'Importa',
			'adifImport.importing' => ({required Object filename}) => 'Importazione di ${filename}…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Importato ${count} contatto da ${filename}', other: 'Importati ${formatted} contatti da ${filename}', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => 'Impossibile importare ${filename}: ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} non sembra un file ADIF',
			'adifImport.needsManage' => 'Solo il proprietario o un gestore di questa operazione condivisa può importarvi dei file',
			'adifImport.needsAccountManage' => 'Solo il proprietario o un gestore di questo account può importarvi dei file',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => 'Attenzione: questo ADIF contiene QSO di ${calls}, ma se continui verranno importati come ${station}.',
			'adifImport.stationCallJoin' => ' e ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} non ha data e non può essere importato', other: '${formatted} non hanno data e non possono essere importati', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'Questo file contiene un\'attivazione di ${refs}.',
			'adifImport.addActivation' => 'Aggiungila a questa operazione',
			'adifImport.recordFailed' => ({required Object filename}) => 'Impossibile salvare la traccia dell\'importazione di ${filename}, quindi importandolo di nuovo non verrà indicato che era già stato importato.',
			'adifImport.shortfall' => ({required Object written, required Object planned}) => 'È stato possibile applicarne solo ${written} di ${planned} — il log è cambiato mentre decidevi.',
			'adifImport.busy' => 'È già in corso un\'importazione. Attendi che finisca prima di avviarne un\'altra.',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename} ha più di ${limit} QSO, il massimo che un\'operazione può importare in una sola volta.',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename} ha più di ${limit} QSO. L\'importazione di un ADIF in un\'operazione serve ad aggiungere pochi QSO, non a portare dentro un log di grandi dimensioni — per quello usa la vista Log. La modalità sviluppatore ti permette comunque di importarlo, se sei sicuro.',
			'adifImport.importAnyway' => 'Importa comunque',
			'offline.statusOffline' => 'Internet: FUORI RETE',
			'offline.statusOnline' => 'Internet: connesso',
			'offline.noRoute' => 'Nessuna connessione di rete.',
			'offline.unreachable' => 'La rete è attiva, ma nessun server risponde — spesso è segno di una pagina di accesso in attesa in un browser.',
			'offline.reachable' => 'Tutti i servizi rispondono come previsto.',
			'offline.whatStops' => 'Ricerche, spots e file di dati sono in pausa. Il logging e la sincronizzazione nei dintorni no.',
			'offline.servicesTitle' => 'Servizi',
			'offline.noServices' => 'Nessun servizio ha ancora risposto.',
			'offline.lastSuccess' => ({required Object when}) => 'Ultima risposta ${when} fa',
			'offline.neverSucceeded' => 'Non ha ancora risposto',
			'offline.nextAttempt' => ({required Object when}) => 'Prossimo tentativo tra ${when}',
			'offline.nextAttemptNow' => 'Prossimo tentativo imminente',
			'offline.retry' => 'Riprova ora',
			'offline.retrying' => 'Tentativo…',
			'offline.retryReached' => 'Di nuovo in rete.',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'Ancora nessuna risposta.',
			'offline.retryNotAttempted' => 'Niente da inviare al momento.',
			'offline.retryThrottled' => 'Appena tentato — attendi un momento.',
			'offline.retryDisabled' => 'La sincronizzazione è disattivata, quindi non c\'è nulla con cui fare una prova.',
			'offline.syncService' => 'Ham2K LoFi Sync',
			'offline.retryInFlight' => 'Tentativo già in corso — attendi.',
			'exportSettings.defaultsDescription' => 'Impostazioni di base per tutte le esportazioni, con modelli separati di nome file e titolo per le attività con referenze e per le altre attività. Ogni tipo di esportazione può fornire i propri valori predefiniti o le proprie impostazioni personalizzate.',
			'exportSettings.referenceActivities' => 'Attività con Referenze',
			'exportSettings.otherActivities' => 'Altre Attività',
			'exportSettings.adifFields' => 'Campi ADIF',
			'exportSettings.loadFailed' => 'Impossibile caricare le impostazioni di esportazione.',
			'exportSettings.retry' => 'Riprova',
			'exportSettings.compactFileNamesDescriptionOn' => 'Nomi file compatti, come N0CALL@US-1234-20260715.adi.',
			'exportSettings.compactFileNamesDescriptionOff' => 'Nomi file descrittivi, come 2026-07-15 N0CALL at US-1234.adi.',
			'exportSettings.includePrivateDataDescriptionOn' => 'Include nomi, indirizzi, email, note e posizioni precise nei file ADIF.',
			'exportSettings.includePrivateDataDescriptionOff' => 'Omette nomi, indirizzi, email e note; limita le posizioni a locatori di sei caratteri.',
			'exportSettings.includeLookupDataDescriptionOn' => 'Include le informazioni dei servizi di ricerca dei nominativi.',
			'exportSettings.includeLookupDataDescriptionOff' => 'Omette le informazioni dei servizi di ricerca dei nominativi; mantiene i valori inseriti manualmente.',
			'exportSettings.customTemplatesDescriptionOn' => 'I tuoi modelli personalizzati sono attivi e possono essere modificati qui sotto.',
			'exportSettings.customTemplatesDescriptionOff' => 'Sono attivi i modelli predefiniti. I tuoi modelli personalizzati vengono conservati per dopo.',
			'exportSettings.type' => 'Tipo di esportazione',
			'exportSettings.defaults' => 'Predefiniti',
			'exportSettings.includeLookupData' => 'Includi dati di ricerca',
			'exportSettings.customTemplates' => 'Modelli personalizzati',
			'exportSettings.filenameTemplate' => 'Nome file del modello',
			'exportSettings.compactFilenameTemplate' => 'Nome file compatto del modello',
			'exportSettings.titleTemplate' => 'Titolo del modello',
			'exportSettings.adifNotesTemplate' => 'Note ADIF QSO',
			'exportSettings.adifCommentTemplate' => 'Commenti ADIF QSO',
			'exportSettings.adifQslMessageTemplate' => 'Messaggio QSL ADIF',
			'exportSettings.shared' => 'Le impostazioni si applicano a ogni estensione che usa questo tipo di esportazione.',
			'templateEditor.previewLabel' => 'Anteprima:',
			'templateEditor.reset' => 'Ripristina',
			'templateEditor.docs' => 'Documentazione dei Modelli',
			'templateEditor.preview' => 'Anteprima di esempio',
			'templateEditor.reference' => 'Guida ai modelli',
			'templateEditor.attributes' => 'Attributi Disponibili',
			'templateEditor.filters' => 'Filtri',
			'templateEditor.flowControl' => 'Controllo di Flusso',
			'templateEditor.unavailable' => 'L\'anteprima non è disponibile finché le estensioni non sono pronte.',
			'templateEditor.empty' => '(output vuoto)',
			'fileOpen.dropHint' => 'Rilascia qui il tuo file',
			'fileOpen.chooseTitle' => ({required Object filename}) => 'Apri ${filename}',
			'fileOpen.cannotOpen' => ({required Object filename}) => 'Impossibile aprire ${filename}',
			'fileOpen.cannotOpenDetail' => 'Non riconosciamo il contenuto di questo file',
			'fileOpen.installExtension' => 'Installa l\'estensione',
			'fileOpen.importKeyboardShortcuts' => 'Importa come set di scorciatoie da tastiera',
			'fileOpen.importCwMessages' => 'Importa come set di messaggi CW',
			'fileOpen.importVoiceMessages' => 'Importa come set di messaggi vocali',
			'fileOpen.importTheme' => 'Importa come tema',
			'fileOpen.importIntoLogs' => 'Importa nei Log',
			'fileOpen.importInto' => ({required Object name}) => 'Importa in ${name}',
			'fileOpen.importAsOperation' => 'Importa come nuova operazione',
			'fileOpen.importLayoutInto' => ({required Object view}) => 'Importa come layout di ${view}',
			'fileOpen.importChaseClaims' => 'Importa in Caccia',
			'sharedOperations.joined' => 'Ti sei unito a un\'operazione condivisa',
			'sharedOperations.joinedFor' => ({required Object owner}) => 'Ti sei unito a un\'operazione condivisa di ${owner}',
			'sharedOperations.asked' => 'Hai chiesto di unirti. Deciderà il proprietario o un gestore',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => 'Hai chiesto di unirti a ${title}. Deciderà ${owner} o un gestore',
			'sharedOperations.unknownCode' => 'Nessuna operazione condivisa ha quel codice di invito',
			'sharedOperations.removed' => 'Questo dispositivo è stato rimosso da quell\'operazione',
			'sharedOperations.rateLimited' => 'Troppi tentativi. Riprova più tardi',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Troppi tentativi. Riprova tra ${count} minuto', other: 'Troppi tentativi. Riprova tra ${count} minuti', ), 
			'sharedOperations.ownOperation' => 'Quella è una delle tue operazioni',
			'sharedOperations.unexpected' => 'Impossibile unirsi: la risposta non è stata compresa',
			'sharedOperations.noAccount' => 'Attiva la sincronizzazione nelle Impostazioni per unirti a un\'operazione condivisa',
			'sharedOperations.failed' => ({required Object error}) => 'Impossibile unirsi: ${error}',
			'sharedOperations.unavailable' => 'Impossibile raggiungere il server di sincronizzazione per unirsi',
			'sharedOperations.noNearby' => 'Nessun dispositivo nei dintorni ha quel codice di invito, e il server di sincronizzazione non è raggiungibile',
			'sharedOperations.request' => ({required Object call}) => '${call} chiede di unirsi',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call} chiede di unirsi a ${title}',
			'sharedOperations.requestOpen' => 'Apri',
			'sharedOperations.joinedTo' => ({required Object title}) => 'Ti sei unito a ${title}',
			'sharedOperations.declinedFor' => ({required Object owner}) => 'La tua richiesta di unirti all\'operazione condivisa di ${owner} è stata rifiutata',
			'sharedOperations.declined' => 'La tua richiesta di unirti a un\'operazione condivisa è stata rifiutata',
			'sharedOperations.recoverFrom' => ({required Object title, required Object device}) => 'Recuperare ${title} da ${device}?',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => 'Recuperare la tua operazione condivisa da ${device}?',
			'sharedOperations.recover' => 'Recupera',
			'sharedOperations.recoverLater' => 'Non ora',
			'sharedOperations.proposed.kept' => ({required Object title}) => 'I membri hanno conservato ${title} mentre i tuoi dispositivi erano assenti',
			'sharedOperations.proposed.keptAny' => 'I membri hanno conservato una delle tue operazioni condivise mentre i tuoi dispositivi erano assenti',
			'sharedOperations.proposed.review' => 'Rivedi',
			'sharedOperations.proposed.title' => 'Cosa hanno conservato i membri',
			'sharedOperations.proposed.body' => 'Mentre i tuoi dispositivi erano assenti, i dispositivi dei membri hanno conservato questa operazione condivisa. Accetta per aggiungerla ai tuoi log con tutto ciò che hanno conservato.',
			'sharedOperations.proposed.station' => ({required Object call}) => 'Stazione: ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${count} contatto', other: '${count} contatti', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => 'Conservata da ${calls}',
			'sharedOperations.proposed.accept' => 'Accetta',
			'sharedOperations.proposed.unreadable' => 'Impossibile leggere cosa hanno conservato i membri. Riprova più tardi',
			'sharedOperations.proposed.gone' => 'Non c\'è più nulla in attesa per questa operazione',
			'sharedOperations.proposed.notTaken' => 'Impossibile aggiungere questa operazione ai tuoi log',
			'sharedOperations.proposed.noRecord' => 'I membri hanno conservato i contatti ma non l\'operazione stessa. Riprova quando avranno sincronizzato',
			'sharedOperations.ended.offer' => ({required Object title}) => '${title} è terminata. Conservare una copia nei tuoi log?',
			'sharedOperations.ended.offerAny' => 'Un\'operazione condivisa è terminata. Conservare una copia nei tuoi log?',
			'sharedOperations.ended.keep' => 'Conserva una copia',
			'sharedOperations.ended.noThanks' => 'No, grazie',
			'sharedOperations.ended.notKept' => ({required Object title}) => 'Impossibile conservare una copia di ${title}. Riprovare?',
			'sharedOperations.ended.untitled' => 'un\'operazione condivisa',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => 'Rimossa ${title} da questo dispositivo: la condivisione è terminata',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => 'Rimossa ${title} da questo dispositivo: ne sei stato rimosso',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => 'Rimossa ${title} da questo dispositivo: ne sei uscito',
			'sharedOperations.noAnswer' => 'Il dispositivo nei dintorni con quel codice di invito non ha risposto. Riprova',
			'sharedOperations.refused.title' => 'Modifica non salvata',
			'sharedOperations.refused.sharingEnded' => 'Questa operazione condivisa è terminata. Puoi ancora leggerla, ma non modificarla',
			'sharedOperations.refused.notAdmitted' => 'Questo dispositivo al momento non partecipa a questa operazione condivisa, quindi non può modificarla',
			'sharedOperations.refused.noMaker' => 'La sincronizzazione deve essere attiva e connessa al tuo account per mettere contatti a log in questa operazione condivisa',
			'sharedOperations.refused.viewOnly' => 'Puoi vedere questa operazione condivisa, ma non metterci contatti a log',
			'sharedOperations.refused.notOwnContact' => 'In questa operazione condivisa puoi modificare solo i contatti messi a log da questo dispositivo',
			'sharedOperations.refused.needsManage' => 'Solo il proprietario o un gestore di questa operazione condivisa può fare questa modifica',
			'sharedOperations.refused.needsOwner' => 'Solo il proprietario di questa operazione condivisa può fare questa modifica',
			'diagInfo.title' => 'Informazioni Diagnostiche',
			'diagInfo.gathering' => 'Raccolta delle informazioni diagnostiche…',
			'diagInfo.copy' => 'Copia',
			'diagInfo.copied' => 'Informazioni diagnostiche copiate negli appunti',
			'diagInfo.send' => 'Invia al server',
			'diagInfo.sent' => 'Inviato. Grazie!',
			'diagInfo.notSent' => 'Questa build non può inviare segnalazioni. Copia invece il testo e inviacelo',
			'diagInfo.sendFailed' => 'Impossibile inviare. Copia invece il testo e inviacelo',
			'diagInfo.offline' => 'Sei fuori rete. Copia invece il testo e inviacelo',
			'diagInfo.copyFailed' => 'Impossibile copiare. Seleziona invece il testo e copialo',
			'wrapped.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.close' => 'Chiudi Wrapped',
			'wrapped.previous' => 'Slide precedente',
			'wrapped.next' => 'Slide successiva',
			'wrapped.shareMessage' => ({required Object year}) => 'Il mio ${year} in aria, con Ham2K Power Logger #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'Impossibile condividere la slide. Riprova.',
			'wrapped.saveFailed' => ({required Object error}) => 'Impossibile salvare la slide: ${error}',
			'wrapped.copyFailed' => 'Gli appunti non hanno accettato l\'immagine. Riprova.',
			'wrapped.footer.whose' => ({required Object call}) => '${call}',
			'wrapped.intro.kicker' => 'Il tuo',
			'wrapped.intro.onTheAir' => 'in aria',
			'wrapped.intro.counting' => ({required Object percent}) => 'Sintonia… ${percent}%',
			'wrapped.intro.error' => 'Impossibile leggere il tuo log',
			'wrapped.intro.notEnough' => ({required Object count, required Object year}) => 'Per Wrapped servono ${count} QSO nel ${year}',
			'wrapped.intro.swipe' => 'Scorri verso l\'alto per scoprire il tuo anno!',
			'wrapped.intro.swipeDesktop' => 'Scorri verso il basso per scoprire il tuo anno!',
			'wrapped.totals.kicker' => 'Quest\'anno hai messo a log',
			'wrapped.totals.qsos' => 'QSO',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'in ${fmtCount} operazione', other: 'in ${fmtCount} operazioni', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'in ${fmtCount} giorno', other: 'in ${fmtCount} giorni diversi', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'nell\'arco di un\'ora in aria', other: 'nell\'arco di ${fmtCount} ore in aria', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'nell\'arco di un minuto in aria', other: 'nell\'arco di ${fmtCount} minuti in aria', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${fmtCount} minuto', other: '${fmtCount} minuti', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${fmtCount} ora', other: '${fmtCount} ore', ), 
			'wrapped.totals.every' => ({required Object every}) => 'Cioè un QSO ogni ${every},',
			'wrapped.totals.allYear' => 'per tutto l\'anno.',
			'wrapped.bandsModes.kicker' => 'La tua casa sulla sintonia era',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${freq} · ${fmtCount} QSO', other: '${freq} · ${fmtCount} QSO', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${fmtCount} QSO in CW fa di te', other: '${fmtCount} QSO in CW fanno di te', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${fmtCount} QSO in fonia fa di te', other: '${fmtCount} QSO in fonia fanno di te', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${fmtCount} QSO in digitale fa di te', other: '${fmtCount} QSO in digitale fanno di te', ), 
			'wrapped.bandsModes.cwPersona' => 'un intenditore di CW',
			'wrapped.bandsModes.phonePersona' => 'una voce dell\'etere',
			'wrapped.bandsModes.dataPersona' => 'un sussurratore digitale',
			'wrapped.activations.kicker' => 'Sei uscito e hai attivato',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'in ${fmtCount} attivazione ${program} completa', other: 'in ${fmtCount} attivazioni ${program} complete', ), 
			'wrapped.activations.favorite' => 'Il tuo posto preferito',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${fmtCount} attivazione', other: '${fmtCount} attivazioni', ), 
			'wrapped.hunting.kicker' => 'Dall\'altra parte, hai cacciato',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'in ${fmtCount} QSO ${program}', other: 'in ${fmtCount} QSO ${program}', ), 
			'wrapped.hunting.favorite' => 'La referenza a cui tornavi sempre',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSO', ), 
			'wrapped.programRefs' => ({required Object unit, required Object program}) => '${unit} ${program}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'parco', other: 'parchi', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'vetta', other: 'vette', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'riserva naturale', other: 'riserve naturali', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'vetta', other: 'vette', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'bunker', other: 'bunker', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'faro', other: 'fari', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'faro', other: 'fari', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'castello', other: 'castelli', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'castello', other: 'castelli', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'castello', other: 'castelli', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'lago', other: 'laghi', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'silo', other: 'silos', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'torre', other: 'torri', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'mulino', other: 'mulini', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'luogo', other: 'luoghi', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'gmina', other: 'gmina', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'referenza', other: 'referenze', ), 
			'wrapped.people.kicker' => 'Hai lavorato',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'stazione diversa', other: 'stazioni diverse', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => '${fmtCount} di queste una sola volta',
			'wrapped.people.bestie' => 'Il tuo amico del cuore in aria',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${fmtCount} QSO insieme', other: '${fmtCount} QSO insieme', ), 
			'wrapped.people.regulars' => 'Anche tra le tue chiamate rapide',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSO', ), 
			'wrapped.dxcc.kicker' => 'I tuoi segnali hanno raggiunto',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'entità DXCC', other: 'entità DXCC', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'in ${fmtCount} continente', other: 'in ${fmtCount} continenti', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => '${fmtCount} nuove nel tuo log',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 'e ${fmtCount} altre',
			'wrapped.dxcc.mostWorked' => 'Le più lavorate',
			'wrapped.map.kicker' => 'Dove sono atterrati i tuoi QSO',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'locatore', other: 'locatori', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'in ${fmtCount} campo Maidenhead', other: 'in ${fmtCount} campi Maidenhead', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'e hai operato da ${fmtCount} locatore', other: 'e hai operato da ${fmtCount} locatori', ), 
			'wrapped.distance.kicker' => 'I tuoi segnali hanno percorso',
			'wrapped.distance.km' => 'chilometri',
			'wrapped.distance.miles' => 'miglia',
			'wrapped.distance.moon' => ({required Object fmtCount}) => 'Cioè ${fmtCount} viaggi fino alla Luna',
			'wrapped.distance.laps' => ({required Object fmtCount}) => 'Cioè ${fmtCount} giri intorno alla Terra',
			'wrapped.distance.partLap' => ({required Object percent}) => 'Cioè il ${percent}% del giro della Terra',
			'wrapped.distance.longest' => 'Il tuo QSO più lontano ha raggiunto',
			'wrapped.time.kicker' => 'I tuoi orari in radio dicono',
			'wrapped.time.nightOwl' => 'Nottambulo',
			'wrapped.time.nightOwlLine' => 'Dopo il tramonto le bande sono migliori',
			'wrapped.time.earlyBird' => 'Pattuglia dell\'Alba',
			'wrapped.time.earlyBirdLine' => 'In aria prima di colazione',
			'wrapped.time.lunchBreak' => 'Operatore da Pausa Pranzo',
			'wrapped.time.lunchBreakLine' => 'Panino in una mano, microfono nell\'altra',
			'wrapped.time.weekendWarrior' => 'Guerriero del Weekend',
			'wrapped.time.weekendWarriorLine' => 'Il sabato e la domenica sono della radio',
			'wrapped.time.anytime' => 'Operatore a Tutte le Ore',
			'wrapped.time.anytimeLine' => 'Ogni ora è buona per la radio',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Ora migliore: ${fmtCount} QSO, ${date} alle ${time}', other: 'Ora migliore: ${fmtCount} QSO, ${date} alle ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(count, one: 'Giorno più intenso: ${date}, ${fmtCount} QSO', other: 'Giorno più intenso: ${date}, ${fmtCount} QSO', ), 
			'wrapped.endings.kicker' => 'Hai lavorato nominativi che terminano con',
			'wrapped.endings.kickerAll' => 'Nominativi che terminano con ogni lettera,',
			'wrapped.endings.aToZ' => 'dalla A alla Z',
			'wrapped.endings.ofLetters' => ({required Object total}) => 'delle ${total} lettere',
			'wrapped.endings.all' => 'Proprio tutte.',
			'wrapped.endings.missing' => ({required Object letters}) => 'Mancano ancora: ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => '${fmtCount} lettere ancora da trovare',
			'wrapped.endings.nextYear' => 'Qualcosa da cacciare l\'anno prossimo',
			'wrapped.support.weWantTo' => 'Vogliamo dirti',
			'wrapped.support.thankYou' => 'Grazie',
			'wrapped.support.trusting' => 'per aver affidato a Ham2K tutti quei QSO!',
			'wrapped.support.isSupporter' => ({required Object year}) => 'e grazie per essere un sostenitore ${year}!',
			'wrapped.support.moreHelp' => 'Ma un aiuto in più ci fa sempre comodo per mandare avanti questo progetto.',
			'wrapped.support.isSubscriber' => 'e grazie per essere un abbonato!',
			'wrapped.support.badgeToo' => ({required Object year}) => 'Vuoi anche il badge ${year}?',
			'wrapped.support.lastChance' => ({required Object year}) => 'Questa è la tua ultima occasione per ottenere il badge ${year}',
			'wrapped.support.openSource' => 'Questa app è gratuita e open source.',
			'wrapped.support.relyOnYou' => 'Contiamo sul sostegno di utenti come te per mandare avanti questo progetto!',
			'wrapped.support.sharingHelps' => 'Non oggi? Anche condividere il tuo Wrapped aiuta.',
			'wrapped.support.become' => ({required Object year}) => 'Diventa Sostenitore ${year}',
			'wrapped.support.contributeMore' => 'Contribuisci di più',
			'wrapped.notice.title' => 'È tempo di riflettere',
			'wrapped.notice.text' => ({required Object year}) => 'sul tuo ${year}',
			'wrapped.notice.go' => 'Andiamo!',
			'wrapped.settingsRow.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.settingsRow.description' => 'Il tuo anno da radioamatore!',
			_ => null,
		};
	}
}
