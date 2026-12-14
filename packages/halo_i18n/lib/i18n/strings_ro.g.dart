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
class TranslationsRo extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsRo({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ro,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ro>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsRo _root = this; // ignore: unused_field

	@override 
	TranslationsRo $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsRo(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ro common = _Translations$common$ro._(_root);
	@override late final _Translations$onboarding$ro onboarding = _Translations$onboarding$ro._(_root);
	@override late final _Translations$startScreen$ro startScreen = _Translations$startScreen$ro._(_root);
	@override late final _Translations$testerOverlay$ro testerOverlay = _Translations$testerOverlay$ro._(_root);
	@override late final _Translations$extensionsPanel$ro extensionsPanel = _Translations$extensionsPanel$ro._(_root);
	@override late final _Translations$home$ro home = _Translations$home$ro._(_root);
	@override late final _Translations$chase$ro chase = _Translations$chase$ro._(_root);
	@override late final _Translations$dialogs$ro dialogs = _Translations$dialogs$ro._(_root);
	@override late final _Translations$operation$ro operation = _Translations$operation$ro._(_root);
	@override late final _Translations$map$ro map = _Translations$map$ro._(_root);
	@override late final _Translations$mapsView$ro mapsView = _Translations$mapsView$ro._(_root);
	@override late final _Translations$activitiesView$ro activitiesView = _Translations$activitiesView$ro._(_root);
	@override late final _Translations$loggingControls$ro loggingControls = _Translations$loggingControls$ro._(_root);
	@override late final _Translations$formChrome$ro formChrome = _Translations$formChrome$ro._(_root);
	@override late final _Translations$qsoEditForm$ro qsoEditForm = _Translations$qsoEditForm$ro._(_root);
	@override late final _Translations$qsoList$ro qsoList = _Translations$qsoList$ro._(_root);
	@override late final _Translations$loggingPanel$ro loggingPanel = _Translations$loggingPanel$ro._(_root);
	@override late final _Translations$fyi$ro fyi = _Translations$fyi$ro._(_root);
	@override late final _Translations$callInfo$ro callInfo = _Translations$callInfo$ro._(_root);
	@override late final _Translations$settings$ro settings = _Translations$settings$ro._(_root);
	@override late final _Translations$commands$ro commands = _Translations$commands$ro._(_root);
	@override late final _Translations$commandDialog$ro commandDialog = _Translations$commandDialog$ro._(_root);
	@override late final _Translations$sets$ro sets = _Translations$sets$ro._(_root);
	@override late final _Translations$themes$ro themes = _Translations$themes$ro._(_root);
	@override late final _Translations$keyboardShortcuts$ro keyboardShortcuts = _Translations$keyboardShortcuts$ro._(_root);
	@override late final _Translations$expiredBuild$ro expiredBuild = _Translations$expiredBuild$ro._(_root);
	@override late final _Translations$staleness$ro staleness = _Translations$staleness$ro._(_root);
	@override late final _Translations$spotting$ro spotting = _Translations$spotting$ro._(_root);
	@override late final _Translations$dataFiles$ro dataFiles = _Translations$dataFiles$ro._(_root);
	@override late final _Translations$updates$ro updates = _Translations$updates$ro._(_root);
	@override late final _Translations$extensionService$ro extensionService = _Translations$extensionService$ro._(_root);
	@override late final _Translations$gpsFollower$ro gpsFollower = _Translations$gpsFollower$ro._(_root);
	@override late final _Translations$operationLocationScreen$ro operationLocationScreen = _Translations$operationLocationScreen$ro._(_root);
	@override late final _Translations$versionLabel$ro versionLabel = _Translations$versionLabel$ro._(_root);
	@override late final _Translations$notices$ro notices = _Translations$notices$ro._(_root);
	@override late final _Translations$syncAccount$ro syncAccount = _Translations$syncAccount$ro._(_root);
	@override late final _Translations$deepLink$ro deepLink = _Translations$deepLink$ro._(_root);
	@override late final _Translations$confirmDevice$ro confirmDevice = _Translations$confirmDevice$ro._(_root);
	@override late final _Translations$switchAccounts$ro switchAccounts = _Translations$switchAccounts$ro._(_root);
	@override late final _Translations$qsonImport$ro qsonImport = _Translations$qsonImport$ro._(_root);
	@override late final _Translations$adifImport$ro adifImport = _Translations$adifImport$ro._(_root);
	@override late final _Translations$offline$ro offline = _Translations$offline$ro._(_root);
	@override late final _Translations$exportSettings$ro exportSettings = _Translations$exportSettings$ro._(_root);
	@override late final _Translations$templateEditor$ro templateEditor = _Translations$templateEditor$ro._(_root);
	@override late final _Translations$fileOpen$ro fileOpen = _Translations$fileOpen$ro._(_root);
	@override late final _Translations$sharedOperations$ro sharedOperations = _Translations$sharedOperations$ro._(_root);
	@override late final _Translations$diagInfo$ro diagInfo = _Translations$diagInfo$ro._(_root);
	@override late final _Translations$wrapped$ro wrapped = _Translations$wrapped$ro._(_root);
}

// Path: common
class _Translations$common$ro extends Translations$common$en {
	_Translations$common$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get save => 'Salvează';
	@override String get ok => 'OK';
	@override String get cancel => 'Anulare';
	@override String get delete => 'Șterge';
	@override String get create => 'Creează';
	@override String get error => 'Eroare';
	@override String get close => 'Închide';
	@override String get done => 'Finalizat';
	@override String get revert => 'Anulează';
	@override String get callsign => 'Indicativ';
	@override String get clear => 'Șterge';
	@override String get dismiss => 'Închide';
	@override String get copyDetails => 'Copiază detaliile';
	@override String get expand => 'Extinde';
	@override String get collapse => 'Restrânge';
	@override late final _Translations$common$list$ro list = _Translations$common$list$ro._(_root);
}

// Path: onboarding
class _Translations$onboarding$ro extends Translations$onboarding$en {
	_Translations$onboarding$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => 'Bine ai venit în Ham2K Power Logger!';
	@override String get welcomeBody => 'Avem câteva întrebări care ne ajută să ne adaptăm mai bine nevoilor tale.';
	@override String get skip => 'Omite';
	@override String get kContinue => 'Continuă';
	@override String get back => 'Înapoi';
	@override String get next => 'Următorul';
	@override String get done => 'Finalizat';
	@override String get callsignTitle => 'Care este indicativul tău?';
	@override String get callsignBody => 'Ai nevoie de o licență de radioamator pentru ca această aplicație să-ți fie utilă';
	@override String get callsignLabel => 'Indicativul Operatorului';
	@override String get alreadyHaveAccount => 'Ai deja un cont?';
	@override String get foundSiblingTitle => 'Asociezi un cont existent?';
	@override String foundSiblingBody({required Object app}) => 'Am găsit ${app} pe acest dispozitiv. Asociază această aplicație cu același cont, iar indicativul și jurnalele tale vor fi preluate.';
	@override String get foundPoloBody => 'Am găsit o versiune mai veche de Ham2K Portable Logger pe acest dispozitiv. Asociază această aplicație cu același cont, iar indicativul și jurnalele tale vor fi preluate.';
	@override String get foundSiblingsBody => 'Am găsit alte aplicații Ham2K pe acest dispozitiv. Asociază această aplicație cu unul dintre conturile lor, iar indicativul și jurnalele tale vor fi preluate.';
	@override String linkWithApp({required Object app}) => 'Asociază cu ${app}';
	@override String get linkWithPolo => 'Asociază cu contul din versiunea veche';
	@override String get setUpFresh => 'Configurează de la zero';
	@override String get activitiesTitle => 'Activități Preferate';
	@override String get activitiesBody => 'Te interesează vreunul dintre aceste programe de activare populare?';
	@override String get activitiesFooter => '(Găsești mai multe opțiuni în Setări)';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'Sincronizare în Cloud';
	@override String get syncBody => 'Ham2K Log Filer păstrează un backup al jurnalelor tale în cloud și le sincronizează pe toate dispozitivele pe care folosești aplicații Ham2K.';
	@override String get syncPricing => 'Este gratuit! Dar un abonament plătit îl face mai rapid.';
	@override String get syncLabel => 'Activează Sincronizarea în Cloud';
	@override String get syncOffWarning => 'ATENȚIE: astfel cresc șansele să pierzi datele operațiunilor, de exemplu dacă dispozitivul se blochează sau se pierde.';
	@override String get notNow => 'Nu acum';
	@override String get consentTitle => 'Date și Confidențialitate';
	@override String get consentUsageBody => 'Pentru a ne ajuta să îmbunătățim aplicația, am dori să colectăm date despre performanță, blocări și utilizarea aplicației.';
	@override String get consentUsageLabel => 'Partajează datele de utilizare a aplicației';
	@override String get consentOperationBody => 'Unele funcții pot implica partajarea datelor operațiunilor tale cu alți utilizatori. Poți renunța oricând.';
	@override String get consentOperationLabel => 'Partajează Date despre Operațiuni';
	@override String get finishingSetupTitle => 'Se finalizează configurarea…';
	@override String get finishingSetup => 'Se descarcă datele de referință…';
}

// Path: startScreen
class _Translations$startScreen$ro extends Translations$startScreen$en {
	_Translations$startScreen$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get credits => 'de către KI2D și prietenii';
}

// Path: testerOverlay
class _Translations$testerOverlay$ro extends Translations$testerOverlay$en {
	_Translations$testerOverlay$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get tape => 'ATENȚIE: ÎN CONSTRUCȚIE';
	@override String get warningTitle => 'Această aplicație este în lucru';
	@override String get warningBody => 'Majoritatea funcțiilor au suprafețe denivelate și peste tot sunt pericole de împiedicare. Te rugăm să verifici regulat dacă există actualizări.';
	@override String whatsNew({required Object build}) => 'Ce este nou în build-ul ${build}';
	@override String get thanks => 'Îți mulțumim că îți pui jurnalul în pericol pentru a ne ajuta să îmbunătățim această aplicație!';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$ro extends Translations$extensionsPanel$en {
	_Translations$extensionsPanel$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'Activități';
	@override String get categoryAward => 'Diplome';
	@override String get categoryContest => 'Concursuri';
	@override String get categoryLookup => 'Căutări de Indicative';
	@override String get categorySpots => 'Surse de Spoturi';
	@override String get categoryDashboard => 'Panouri de Bord';
	@override String get categoryIntegration => 'Integrări';
	@override String get categoryOther => 'Alte Extensii';
	@override String get searchHint => 'Caută extensii';
	@override String get applying => 'Se activează modificările extensiilor, poate dura un moment…';
	@override String get noMatches => 'Nicio extensie nu corespunde căutării tale';
	@override String get installFromFile => 'Instalează din fișier…';
	@override String installVersion({required Object version}) => 'Versiunea ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => 'Captura de ecran ${n} din ${count}';
	@override String get aboutSection => 'Despre această extensie';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => 'Captura anterioară';
	@override String get nextScreenshot => 'Captura următoare';
	@override String get screenshotUnavailable => 'Captură indisponibilă';
	@override String get canReach => 'Această extensie poate contacta';
	@override String canHoldConnection({required Object host}) => '${host}, printr-o conexiune activă';
	@override String get canHoldLocalConnection => 'Dispozitive din rețeaua ta locală, printr-o conexiune activă';
	@override String canHearProgram({required Object program}) => '${program} din rețeaua ta locală, pentru a asculta ce trimite';
	@override String canSendProgram({required Object program}) => '${program} din rețeaua ta locală, pentru a-i trimite mesaje';
	@override String canHearAndSendProgram({required Object program}) => '${program} din rețeaua ta locală, pentru a asculta ce trimite și a-i trimite mesaje';
	@override String get canUseLocation => 'Locația ta';
	@override String get canReadRadio => 'Radioul tău, comutatoarele de antenă și rotoarele, pentru a le citi setările';
	@override String get canControlRadio => 'Radioul tău, comutatoarele de antenă și rotoarele, pentru a le controla și a emite — acord, putere, CW, memorii vocale, PTT, antene și azimuturi';
	@override String get canCommandRadioRaw => 'Radioul tău, pentru a-i trimite orice comandă în propriul lui protocol — inclusiv comenzi care emit sau îi schimbă setările';
	@override String get canReadCluster => 'Clusterul DX, autentificat ca tine, pentru a citi ce trimite';
	@override String get canSpotCluster => 'Clusterul DX, autentificat ca tine, pentru a posta spoturi în numele tău';
	@override String get canCommandCluster => 'Clusterul DX, autentificat ca tine, pentru a-i trimite orice comandă în numele tău';
	@override String get canSetUserAgent => 'Să se identifice față de servere cu propriul nume';
	@override String get canChangeSettings => 'Setările tale, pentru a schimba oricare dintre ele, prin comenzile sale sau din proprie inițiativă; prin comenzile sale, și modul dezvoltator și experimentele';
	@override String get canControlLayouts => 'Aspectele tale, pentru a comuta între ele, a aduce un panou în față și a adăuga aspecte proprii';
	@override String get canControlTheme => 'Culorile aplicației, pentru a le schimba peste ale tale într-o vizualizare, un aspect sau un panou, cât timp rulează';
	@override String get canDownloadAnyUrl => 'Fișiere de date de la orice adresă web, cum ar fi una pe care i-o dai tu';
	@override String get canChangeDraft => 'Contactul pe care îl logezi, pentru a-i schimba oricare câmp, inclusiv indicativul, în timp ce tastezi';
	@override String get canCapture => 'QSO-urile tale capturate, pentru a adăuga contacte logate de alte programe, care intră în operațiunea care le primește, și pentru a le modifica sau șterge așa cum fac acele programe';
	@override String get noCapabilities => 'Nu solicită nimic în afara aplicației.';
	@override String get sandboxNote => 'Extensiile rulează izolat: fără acces la fișierele tale și fără rețea dincolo de ce este enumerat aici.';
	@override String get installAction => 'Instalează';
	@override String get updateAction => 'Actualizează';
	@override String get installFailed => 'Extensia nu a putut fi instalată';
	@override String get uninstallAction => 'Elimină';
	@override String uninstallTitle({required Object name}) => 'Elimini ${name}?';
	@override String get uninstallBody => 'Această extensie și setările ei vor fi eliminate. Jurnalele tale rămân neatinse.';
	@override String installedMessage({required Object name}) => '${name} a fost instalată';
	@override String get installDownloading => 'Se descarcă…';
	@override String get installWaiting => 'Se așteaptă instalarea…';
	@override String get installInstalling => 'Se instalează…';
	@override String get installAwaitingApproval => 'Se așteaptă aprobarea ta…';
	@override String installAlreadyRunning({required Object name}) => '${name} se instalează deja.';
	@override String updatedTo({required Object version}) => 'Actualizată la ${version}';
	@override String installIncomplete({required Object name}) => 'Instalarea extensiei ${name} nu s-a finalizat. Poate trebuie instalată din nou.';
	@override String uninstallFailed({required Object name}) => 'Nu s-a putut elimina ${name}';
	@override String installedFrom({required Object source}) => 'Descărcată de la ${source}';
	@override String secretsTitle({required Object name}) => 'Date de acces salvate pentru ${name}';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => 'Instalezi ${name} din ${source}, dar versiunea pe care o ai provine din ${installedSource}. Vrei să-i dai acces la datele de acces și parolele salvate pentru acea versiune?';
	@override String get secretsAllow => 'Permite';
	@override String get secretsRemove => 'Elimină-le';
	@override String get sourceHam2k => 'catalogul Ham2K';
	@override String get sourceFile => 'un fișier';
	@override String secretsNotRemoved({required Object name}) => 'Datele de acces salvate pentru ${name} nu au putut fi eliminate toate, așa că nu a fost instalată. Versiunea pe care o ai a rămas neschimbată.';
	@override String secretsNotCarried({required Object name}) => 'Datele de acces salvate nu au putut fi copiate toate în ${name}, așa că nu a fost instalată. Extensia pe care o înlocuiește a rămas neschimbată.';
	@override String installSourceUnknown({required Object name}) => 'Nu s-a putut stabili de unde provine ${name} instalată, așa că nu a fost actualizată.';
	@override String downloadFailed({required Object source, required Object status}) => '${source} a returnat ${status} pentru această extensie.';
	@override String get downloadTooLarge => 'Descărcarea este mult prea mare pentru a fi o extensie.';
	@override String get downloadNotSecure => 'Descărcarea a fost redirecționată către o adresă nesigură.';
	@override String get catalogLoading => 'Se încarcă catalogul…';
	@override String get catalogUnreachable => 'Catalogul nu poate fi accesat';
	@override String get builtIn => 'Integrată';
	@override String get updateAvailableBadge => 'Actualizare disponibilă';
	@override String get updatesAvailableTitle => 'Actualizări de extensii';
	@override String updateAvailableFor({required Object name}) => 'Este disponibilă o actualizare pentru ${name}.';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} și încă ${count} trebuie actualizate.';
	@override String updatesAvailableFor({required Object names}) => '${names} trebuie actualizate.';
	@override String get pendingUpdatesSection => 'Actualizări în Așteptare';
	@override String get updateAllAction => 'Actualizează tot';
	@override String get updatesUnderWay => 'Aceste actualizări sunt deja în curs.';
	@override String get updatesNothingLeft => 'Extensiile tale sunt la zi.';
	@override String get updatesNoticeAction => 'Mai multe informații';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Actualizezi ${count} extensie?',
		few: 'Actualizezi ${count} extensii?',
		other: 'Actualizezi ${count} de extensii?',
	);
	@override String get upgradeDoneTitle => 'Extensiile tale sunt pregătite';
	@override String get upgradeDoneBody => 'Acum provin din catalogul de extensii Ham2K, deci pot fi actualizate fără a aștepta o nouă versiune a aplicației.';
	@override String upgradeDoneUnserved({required Object names}) => 'Neactualizate: ${names}.';
	@override String upgradeDoneRefused({required Object names}) => 'Nu au pornit: ${names}.';
	@override String get upgradeDoneRefusedHint => 'Sunt încă instalate și marcate în Setări › Extensii — dacă le actualizezi acolo, revin.';
	@override String get upgradeDoneUnservedHint => 'Catalogul nu are înlocuitori direcți pentru acestea, așa că caută acolo extensii care acoperă ce foloseai.';
	@override String get retiredQp => 'QSO Parties';
	@override String get retiredStateparks => 'Evenimente în Parcuri de Stat';
	@override String upgradeDoneMissing({required Object count}) => '${count} dintre extensiile tale nu au sosit încă. Vor fi descărcate data viitoare când catalogul de extensii este accesibil.';
	@override String get runtimeDeadBody => 'Extensiile tale nu au pornit. Repornirea aplicației ar trebui să le readucă.';
	@override String get refusedTitle => 'Unele extensii nu au pornit';
	@override String get upgradeBusyTitle => 'Încă se configurează';
	@override String get upgradeRuntimeDeadTitle => 'Extensiile tale nu rulează';
	@override String get restoreTitle => 'Unele dintre extensiile tale lipsesc';
	@override String get restoreBody => 'Aceste extensii instalate de tine nu se află pe acest dispozitiv. Le putem descărca din nou din catalogul de extensii Ham2K:';
	@override String get restoreFromFile => 'Instalate dintr-un fișier. Instalează-le din nou din fișierele lor sau uită-le:';
	@override String get restoreOtherCatalog => 'Instalate dintr-un alt catalog de extensii, deci nu sunt disponibile aici:';
	@override String get restoreForget => 'Uită';
	@override String get restoreInstall => 'Instalează';
	@override String get restoreLater => 'Mai târziu';
	@override String get restoreInstalling => 'Se instalează extensiile tale…';
	@override String get restoreDoneTitle => 'Extensiile tale au revenit';
	@override String restoreDoneBody({required Object names}) => 'Reinstalate: ${names}.';
	@override String get restorePartialTitle => 'Unele extensii nu au putut fi instalate';
	@override String restoreFailed({required Object names}) => 'Nu s-au putut instala: ${names}. Ți le vom oferi din nou data viitoare când deschizi aplicația.';
	@override String get restoreBusyBody => 'Aplicația încă îți configurează extensiile. Ți le vom oferi din nou data viitoare când deschizi aplicația.';
	@override String get restoreRuntimeDeadBody => 'Le-am reinstalat, dar extensiile tale nu au pornit. Repornirea aplicației ar trebui să le readucă.';
	@override String revokedTitle({required Object name}) => '${name} a fost retrasă';
	@override String get revokedBody => 'Catalogul a retras această versiune, așa că a fost dezactivată.';
	@override String forceDisabledTitle({required Object name}) => '${name} a fost dezactivată';
	@override String get forceDisabledBody => 'Ham2K a dezactivat deocamdată această extensie.';
	@override String replacedTitle({required Object name}) => '${name} a fost înlocuită';
	@override String replacedBody({required Object replacement}) => '${replacement} îi ia locul. Poți trece la ea din Extensii.';
	@override String replacedBy({required Object name}) => 'Înlocuită de ${name}';
	@override String replacedByInstalled({required Object name}) => 'Înlocuită de ${name}, pe care o ai deja';
	@override String get replaceAction => 'Înlocuiește';
	@override String replaceInstalledBody({required Object replacement}) => 'Setările ei trec la ${replacement}, pe care o ai deja. Jurnalele tale rămân neatinse.';
	@override String get downloadHashMismatch => 'Descărcarea nu este extensia descrisă de catalog.';
	@override String catalogVersionUnknown({required Object version, required Object key}) => 'Catalogul nu are versiunea ${version} a extensiei ${key}.';
	@override String get catalogLinkUnknown => 'Linkul de catalog nu indică o versiune de extensie.';
	@override String catalogNoRelease({required Object key}) => 'Catalogul nu are nicio lansare a extensiei ${key} pe acest track.';
	@override String get installFromLink => 'Instalează din link';
	@override String get unstableReleaseWarning => 'Aceasta este o versiune instabilă, pe care editorul ei nu a declarat-o finalizată. Poate funcționa greșit și va primi în continuare actualizări instabile.';
	@override String get assistantWarning => 'Acesta este un asistent: urmărește tot ce faci în timp ce operezi și acționează fără să i se ceară. Asistenții au acces direct la setările aplicației, îți pot controla aspectele și te pot întrerupe în timpul unei operațiuni. Instalează unul doar dintr-o sursă în care ai cu adevărat încredere.';
	@override String get bleedingReleaseWarning => 'Aceasta este o versiune în dezvoltare: lucru în curs care se poate strica sau își poate pierde setările. Va primi în continuare actualizări în dezvoltare.';
	@override String get channelUnstable => 'Instabil';
	@override String get channelBleeding => 'În dezvoltare';
	@override String get followsUnstable => 'Primește versiuni instabile și stabile';
	@override String get followsBleeding => 'Primește versiuni în dezvoltare, instabile și stabile';
	@override String get followStableAction => 'Urmărește doar versiunile stabile';
	@override String get revokedBadge => 'Retrasă';
	@override String get forceDisabledBadge => 'Dezactivată de Ham2K';
	@override String get refusedBadge => 'Nu s-a încărcat';
	@override String get downloadNotHttps => 'Descărcarea nu se face printr-o conexiune securizată.';
	@override String downloadUnreachable({required Object source}) => '${source} nu a putut fi accesat pentru această extensie.';
	@override String get detailsAction => 'Detalii';
	@override String get installedFromFile => 'Instalată dintr-un fișier';
	@override String get detailsWhatItDoes => 'Oferă suport pentru';
	@override String get installedPreloaded => 'Preinstalată';
	@override String get hookAccount => 'Autentificare în cont';
	@override String get hookCallNotes => 'Note de indicativ';
	@override String get hookDataFile => 'Date offline';
	@override String get hookExport => 'Export';
	@override String get hookLookup => 'Căutări de indicative';
	@override String get hookScoring => 'Punctaj';
	@override String get hookSpots => 'Spoturi';
	@override String hookHunting({required Object program}) => 'Vânătoare ${program}';
	@override String hookActivating({required Object program}) => 'Activare ${program}';
	@override String get suggestedSection => 'Sugerate';
	@override String moreAvailableSection({required Object count}) => 'Mai multe disponibile (${count})';
}

// Path: home
class _Translations$home$ro extends Translations$home$en {
	_Translations$home$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get newOperation => 'Operațiune nouă';
	@override String get stationCallsign => 'Indicativul stației';
	@override String get titleOptional => 'Titlu (opțional)';
	@override String get emptyList => 'Nicio operațiune încă. Creează una pentru a începe logarea.';
	@override String get quickLookup => 'Căutare Rapidă';
	@override late final _Translations$home$nav$ro nav = _Translations$home$nav$ro._(_root);
	@override late final _Translations$home$panels$ro panels = _Translations$home$panels$ro._(_root);
	@override String get toggleNav => 'Afișează sau ascunde etichetele de navigare';
	@override late final _Translations$home$logs$ro logs = _Translations$home$logs$ro._(_root);
}

// Path: chase
class _Translations$chase$ro extends Translations$chase$en {
	_Translations$chase$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'vânătoare';
	@override String goalsTwo({required Object first, required Object second}) => '${first} și ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}, ${second} și altele';
	@override late final _Translations$chase$station$ro station = _Translations$chase$station$ro._(_root);
	@override late final _Translations$chase$periodInline$ro periodInline = _Translations$chase$periodInline$ro._(_root);
	@override late final _Translations$chase$periodStats$ro periodStats = _Translations$chase$periodStats$ro._(_root);
	@override late final _Translations$chase$period$ro period = _Translations$chase$period$ro._(_root);
	@override late final _Translations$chase$goals$ro goals = _Translations$chase$goals$ro._(_root);
	@override late final _Translations$chase$panels$ro panels = _Translations$chase$panels$ro._(_root);
	@override late final _Translations$chase$claims$ro claims = _Translations$chase$claims$ro._(_root);
	@override late final _Translations$chase$notice$ro notice = _Translations$chase$notice$ro._(_root);
	@override late final _Translations$chase$alerts$ro alerts = _Translations$chase$alerts$ro._(_root);
	@override String get checklists => 'Progres de Vânătoare';
	@override late final _Translations$chase$imports$ro imports = _Translations$chase$imports$ro._(_root);
}

// Path: dialogs
class _Translations$dialogs$ro extends Translations$dialogs$en {
	_Translations$dialogs$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'Detalii operațiune';
	@override String get activities => 'Activități';
	@override String get stationCallsign => 'Indicativul Stației';
	@override String get advanced => 'Avansat';
	@override String get operatingPosition => 'Poziție de Operare (multi-stație)';
	@override String get stationOwnerCall => 'Indicativul Proprietarului Stației';
	@override String get assistance => 'Asistență';
	@override String get assistanceDescription => 'Folosește servicii de spotare și alte surse de informații';
	@override String get selfSpotting => 'Auto-spotare';
	@override String get selfSpottingDescription => 'Permite funcțiile care raportează informații despre propria ta frecvență';
	@override String disabledByRules({required Object rules}) => 'Dezactivat pentru a respecta regulile ${rules}';
	@override late final _Translations$dialogs$lookupDespiteAssistance$ro lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$ro._(_root);
	@override String get notes => 'Notițe';
	@override String get deleteOperationTitle => 'Șterge Operațiune';
	@override String get purgeTestsTitle => 'Curăță Operațiunile de Test';
	@override String get purgeTestsBody => 'Aceasta șterge definitiv aceste Operațiuni de Test și QSO-urile lor. Acțiunea nu poate fi anulată.';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Plus ${count} contact de test care nu aparține niciunei operațiuni.',
		few: 'Plus ${count} contacte de test care nu aparțin niciunei operațiuni.',
		other: 'Plus ${count} de contacte de test care nu aparțin niciunei operațiuni.',
	);
	@override String get purgeTestsAction => 'Curăță';
	@override String get syncAllTitle => 'Înlocuiești jurnalul acestui dispozitiv?';
	@override String syncAllBody({required Object qsos}) => 'SYNCALL face backup și șterge ${qsos} de pe acest dispozitiv, apoi descarcă din nou jurnalul contului de pe server. Backup-ul rămâne în baza de date a acestui dispozitiv.';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO nu a fost încă sincronizat — serverul nu l-a primit niciodată și NU va mai reveni.',
		few: '${n} QSO-uri nu au fost încă sincronizate — serverul nu le-a primit niciodată și NU vor mai reveni.',
		other: '${n} de QSO-uri nu au fost încă sincronizate — serverul nu le-a primit niciodată și NU vor mai reveni.',
	);
	@override String get syncAllAction => 'Șterge și Resincronizează';
	@override String get receivedPurgesTitle => 'Operațiuni de Test Eliminate în Altă Parte';
	@override String get receivedPurgesBody => 'Acestea au fost șterse ca Operațiuni de Test pe alt dispozitiv. Le elimini și aici? Astfel le ștergi definitiv, împreună cu QSO-urile lor, iar acțiunea nu poate fi anulată.';
	@override String get receivedPurgesAction => 'Elimină';
	@override late final _Translations$dialogs$callChange$ro callChange = _Translations$dialogs$callChange$ro._(_root);
}

// Path: operation
class _Translations$operation$ro extends Translations$operation$en {
	_Translations$operation$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'Această operațiune este ștearsă. Restaureaz-o pentru a loga sau a face modificări.';
	@override late final _Translations$operation$tabs$ro tabs = _Translations$operation$tabs$ro._(_root);
	@override late final _Translations$operation$positions$ro positions = _Translations$operation$positions$ro._(_root);
	@override String get deleteOperation => 'Șterge operațiunea';
	@override String get loggingControlsStale => 'Câmpurile activităților pot fi neactualizate — redeschide operațiunea pentru a le actualiza';
	@override String get scoringQsos => 'QSO-uri punctate';
	@override String get vfoKeysNoFrequency => 'Nicio frecvență de la care să acordezi — introdu una sau conectează un radio';
	@override String get spotKeysNoneUp => 'Nu mai sunt spoturi mai sus în bandă';
	@override String get spotKeysNoneDown => 'Nu mai sunt spoturi mai jos în bandă';
	@override String get spotKeysNoMultUp => 'Nu mai sunt multiplicatori noi mai sus în bandă';
	@override String get spotKeysNoMultDown => 'Nu mai sunt multiplicatori noi mai jos în bandă';
	@override String get spotKeysWrappedUp => 'S-a reluat de la capătul de jos al benzii';
	@override String get spotKeysWrappedDown => 'S-a reluat de la capătul de sus al benzii';
	@override String get generalOperation => 'Operațiune Generală';
	@override late final _Translations$operation$lifecycle$ro lifecycle = _Translations$operation$lifecycle$ro._(_root);
	@override String titleFor({required Object value}) => 'pentru ${value}';
	@override String titleAt({required Object value}) => 'la ${value}';
	@override String segmentNow({required Object description}) => 'Acum ${description}';
	@override String get testOperationSuffix => 'Test';
	@override late final _Translations$operation$menu$ro menu = _Translations$operation$menu$ro._(_root);
	@override late final _Translations$operation$layout$ro layout = _Translations$operation$layout$ro._(_root);
	@override late final _Translations$operation$export$ro export = _Translations$operation$export$ro._(_root);
	@override late final _Translations$operation$spots$ro spots = _Translations$operation$spots$ro._(_root);
	@override late final _Translations$operation$import$ro import = _Translations$operation$import$ro._(_root);
}

// Path: map
class _Translations$map$ro extends Translations$map$en {
	_Translations$map$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$ro outlineIssue = _Translations$map$outlineIssue$ro._(_root);
	@override String get outlinesDisclaimer => 'Contururile sunt doar orientative. Verifică și singur!';
	@override String outlinesCredit({required Object sources}) => 'Contururi: ${sources}';
	@override String boundariesCredit({required Object sources}) => 'Limite: ${sources}';
	@override String facilitiesCredit({required Object sources}) => 'Facilități: ${sources}';
	@override String get fullCredits => 'Toate sursele datelor';
	@override String get fewerCredits => 'Mai puține surse';
	@override String get emptyState => 'Nicio locație de QSO încă.\nQSO-urile cu grilă, stat sau țară vor apărea aici.';
	@override String get unavailable => 'Harta nu este disponibilă acum.';
	@override String qthPopupTitle({required Object grid}) => 'QTH: ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => 'Plană';
	@override String get globe => 'Glob';
	@override String get zoomIn => 'Mărește';
	@override String get zoomOut => 'Micșorează';
	@override String get resetNorth => 'Orientează cu nordul în sus';
	@override late final _Translations$map$postcard$ro postcard = _Translations$map$postcard$ro._(_root);
}

// Path: mapsView
class _Translations$mapsView$ro extends Translations$mapsView$en {
	_Translations$mapsView$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hărți';
	@override String get searchHint => 'Caută parcuri, vârfuri și altele';
	@override String get activities => 'Activități';
	@override String get layers => 'Straturi';
	@override String get baseMap => 'Hartă de bază';
	@override String get satellite => 'Satelit (Esri)';
	@override String get facilities => 'Facilitățile parcurilor';
	@override String get boundaries => 'Limite';
	@override String get currentLocation => 'Locația actuală';
	@override String noMatches({required Object text}) => 'Nimic nu se potrivește cu „${text}”';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} referință la ${where}',
		few: '${count} referințe la ${where}',
		other: '${count} de referințe la ${where}',
	);
	@override String get startOperation => 'Începe o operațiune cu aceste referințe';
}

// Path: activitiesView
class _Translations$activitiesView$ro extends Translations$activitiesView$en {
	_Translations$activitiesView$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Activități';
	@override String get activitiesCountZero => 'Nicio Activitate Selectată';
	@override String get activitiesCountOne => '1 activitate';
	@override String activitiesCountOther({required Object count}) => '${count} activități';
	@override String get empty => 'Nicio activitate încă — folosește Sugestii și Căutare de mai jos pentru a adăuga una';
	@override String get removeActivity => 'Elimină';
	@override String openReferenceLink({required Object name}) => 'Deschide ${name}';
	@override String get editActivity => 'Editează activitatea';
	@override String get chooseLocation => 'Alege în care dintre locațiile sale te afli';
	@override String changeLocation({required Object location}) => 'În ${location}. Schimbă locația';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${location} (din ${count} locație)',
		few: '${location} (din ${count} locații)',
		other: '${location} (din ${count} de locații)',
	);
	@override String get manageExtensions => 'Gestionează Extensiile';
	@override String get manage => 'Gestionează';
	@override String activitiesTitle1({required Object first}) => 'Tipuri de Activitate: ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'Tipuri de Activitate: ${first} și ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'Tipuri de Activitate: ${first}, ${second} și încă ${more}';
	@override String get reference => 'Referință';
	@override String get invalidReference => 'Invalidă';
	@override String get duplicateReference => 'Deja adăugată';
	@override late final _Translations$activitiesView$gpsOrReference$ro gpsOrReference = _Translations$activitiesView$gpsOrReference$ro._(_root);
	@override String get searchHint => 'Caută după nume, referință sau orice altceva…';
	@override String get noSuggestions => 'Nicio potrivire';
	@override String get noSuggestionsHint => 'Caută mai sus după numele sau numărul referinței';
	@override String get noSuggestionsExample => '(de exemplu „trail” sau „4556”)';
	@override String get allOptions => 'Tipuri de Activitate';
	@override String get determiningLocation => 'Se determină locația curentă…\nSe așteaptă semnalul GPS pentru a găsi referințe din apropiere';
	@override String get locationUnavailableTitle => 'Datele de locație nu sunt disponibile';
	@override String get locationDeniedTitle => 'Permisiunea de locație a fost refuzată';
	@override String get locationBlockedTitle => 'Permisiunea de locație este blocată';
	@override String get noNearbyReason => 'Nu se pot determina referințele din apropiere';
	@override String locationManualHint({required Object icon}) => 'Atinge ${icon} pentru a introduce manual locația,\nsau caută referințe după nume';
	@override String get locationGrantAction => 'Permite accesul la locație';
	@override String get locationSettingsAction => 'Deschide Setările';
	@override String get locationSettingsUnavailable => 'Permite accesul la locație din setările sistemului';
	@override String get locationGrantRefused => 'Tot nicio locație — sistemul a refuzat din nou';
	@override String get searchUnavailableTitle => 'Căutarea de activități nu este disponibilă';
	@override String get searchUnavailableReason => 'O extensie de activitate nu a putut răspunde la căutare. Încearcă din nou peste un moment.';
	@override String get emptySheet => 'Folosește sugestiile și căutarea de mai jos pentru a adăuga una';
	@override String get exports => 'Exporturi';
	@override String get exportLogs => 'Exportă Jurnalele';
	@override String get tools => 'Instrumente';
	@override String get toolsTitle => 'Instrumente Operațiune';
	@override String get operationDetails => 'Detalii Operațiune';
	@override String get share => 'Partajează';
	@override String get shareOperation => 'Partajează Operațiunea…';
	@override String get sharingOperation => 'Se partajează…';
	@override String get sharedOperation => 'Operațiune Partajată';
	@override String get operatorTitle => 'Operator';
	@override String get joinCode => 'Cod de Alăturare';
	@override String get joinCodeHint => 'Alții se pot alătura acestei operațiuni folosind acest cod';
	@override String get joinCodeNotSynced => 'Nesincronizat încă';
	@override String get joinCodeWaiting => 'Codul apare după ce acest dispozitiv se sincronizează.';
	@override String get newJoinCode => 'Cod Nou';
	@override String get copyJoinCode => 'Copiază codul';
	@override String get copiedJoinCode => 'Codul de alăturare a fost copiat';
	@override String get sharingAutoAdmit => 'Acceptă toate cererile noi ca „observator”';
	@override String get sharingAutoAdmitOn => 'Oricine are codul de alăturare este adăugat ca „observator”, fără confirmare';
	@override String get sharingAutoAdmitOff => 'Fiecare membru trebuie aprobat manual';
	@override String get shareFailed => 'Nu s-a putut partaja această operațiune';
	@override String get sharingRequests => 'Cereri';
	@override String get sharingMembers => 'Membri';
	@override String get sharingRemoved => 'Eliminați';
	@override String sharingDevice({required Object id}) => 'Dispozitivul #${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'Dispozitivul #${id} - ${name}';
	@override String get sharingViewer => 'Observator';
	@override String get sharingLogger => 'Logger';
	@override String get sharingEditor => 'Editor';
	@override String get sharingManager => 'Manager';
	@override String get sharingDecline => 'Refuză';
	@override String get sharingRemove => 'Elimină';
	@override String get sharingLetBackIn => 'Primește înapoi';
	@override String get sharingRefusedTitle => 'Membru neschimbat';
	@override String get sharingRefusedText => 'O altă decizie despre acest membru a fost luată înainte.';
	@override String get archive => 'Arhivează';
	@override String get deleteOperation => 'Șterge Operațiune';
	@override String get undeleteOperation => 'Restaurează Operațiune';
	@override String get alreadySelected => 'Deja selectată';
	@override String get selected => 'Selectată';
	@override String pickPosition({required Object index, required Object count}) => '${index} din ${count}';
	@override String get previousPick => 'Potrivirea anterioară';
	@override String get nextPick => 'Potrivirea următoare';
	@override String get retiredReference => 'Retrasă';
	@override String enableExtension({required Object name}) => 'Activează ${name}';
	@override String get enableExtensionHint => 'Această extensie se potrivește căutării tale, dar nu este activată acum';
	@override String get enableExtensionForRefHint => 'Această extensie gestionează una dintre referințele acestei operațiuni, dar nu este activată acum';
	@override String extensionNotRunning({required Object name}) => '${name} nu rulează';
	@override String get extensionNotRunningHint => 'Această extensie a fost dezactivată, deschide Setări Extensii pentru mai multe informații';
	@override String installExtension({required Object name}) => 'Instalează ${name}';
	@override String get installExtensionHint => 'Această extensie se potrivește căutării tale, dar nu este instalată';
	@override String get onlyCatalogMatches => 'Nicio potrivire\nUnele extensii din catalog ar putea avea rezultate.\nInstalează-le din Tipuri de Activitate de mai jos.';
	@override String get setupUnavailable => 'Nu s-a putut încărca configurarea acestei activități — încearcă din nou din Gestionează';
	@override String get controlsUnavailableTitle => 'Controalele activității nu sunt disponibile';
	@override String get controlsUnavailableReason => 'Referințele tale sunt în siguranță, dar editarea lor nu este disponibilă acum.';
	@override String get controlsUnavailableRetry => 'Reîncearcă';
	@override String get onlyDisabledMatches => 'Nicio potrivire\nUnele extensii disponibile ar putea avea rezultate.\nActivează-le din Tipuri de Activitate de mai jos.';
	@override String get onlyNotRunningMatches => 'Nicio potrivire\nUnele extensii care ar putea avea rezultate nu rulează.\nVezi Tipuri de Activitate mai jos.';
	@override String get mapToggle => 'Hartă';
	@override String get searchToggle => 'Căutare';
	@override String get addToOperation => 'Adaugă la Operațiune';
	@override String get addToOperationShort => 'Adaugă la Op.';
	@override String get mapEmptyState => 'Niciun rezultat de afișat pe hartă';
	@override String get mapEmptyStateHint => 'Revino la listă sau caută altceva';
	@override String get integrations => 'Integrări';
}

// Path: loggingControls
class _Translations$loggingControls$ro extends Translations$loggingControls$en {
	_Translations$loggingControls$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => 'Ora (UTC)';
	@override String get timeInvalid => 'Nu este o oră: scrie-o ca 0802 sau 08:02';
	@override String get dateInvalid => 'Nu este o dată: scrie-o ca 2026-12-12 sau 20261212';
	@override String get date => 'Dată';
	@override String get now => 'Acum';
	@override String get manualTimeSettings => 'Oră Manuală';
	@override String get manualTimeIncrement => 'Increment per QSO';
	@override String get manualTimeIncrementNone => 'Niciunul';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} minut',
		few: '${count} minute',
		other: '${count} de minute',
	);
	@override String get frequency => 'Frecvență';
	@override String get mode => 'Mod';
	@override String get theirCall => 'Interlocutor';
	@override String get noteField => 'Notiță';
	@override String get todoField => 'De făcut';
	@override String get sent => 'Trimis';
	@override String get rcvd => 'Primit';
	@override String get more => 'Mai multe';
	@override String get revert => 'Anulează';
	@override String get undoDelete => 'Anulează ștergerea';
	@override String get restore => 'Restaurează';
	@override String get wipe => 'Șterge';
	@override String get undo => 'Undo';
	@override String get pendingDeleteTapWarning => 'Atinge coșul încă o dată pentru a șterge acest QSO';
	@override String get pendingDeleteClickWarning => 'Dă clic pe coș încă o dată pentru a șterge acest QSO';
	@override String get deletedQsoWarning => 'QSO-ul a fost șters';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'Atinge coșul încă o dată pentru a șterge acest ${kind}';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'Dă clic pe coș încă o dată pentru a șterge acest ${kind}';
	@override String deletedEventWarning({required Object kind}) => '${kind} șters';
	@override String get timeControl => 'Ora';
	@override String get radioControl => 'Radio';
	@override String get powerControl => 'Putere';
	@override String get notesControl => 'Notițe';
	@override String get operatorControl => 'Operator';
	@override String get operatorField => 'Operator';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} indicativ',
		few: '${count} indicative',
		other: '${count} de indicative',
	);
	@override String get editStationCalls => 'Editează lista';
	@override String get stationCallsTitle => 'Indicativele Stației';
	@override String get stationCallsHint => 'Indicativele adăugate aici contează de la următorul contact. Un indicativ eliminat de aici păstrează contactele deja logate sub el.';
	@override String get stationCallsAdd => 'Adaugă un indicativ';
	@override String get stationCallsAddButton => 'Adaugă';
	@override String stationCallsRemove({required Object call}) => 'Elimină ${call}';
	@override String stationSaveFailed({required Object error}) => 'Nu s-au putut schimba indicativele operatorului sau ale stației: ${error}';
	@override String get power => 'Putere';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'Controale de Logare';
	@override String get spottingControl => 'Spotare';
	@override String get spottingSelfControl => 'Auto-spotare';
	@override String spotSelfAt({required Object freq}) => 'Auto-spotare la ${freq}';
	@override String spotOtherAt({required Object call, required Object freq}) => 'Spot ${call} la ${freq}';
	@override String spotTooLate({required Object call}) => 'Prea târziu pentru a spota ${call}';
	@override String get spotNoFreq => 'Mai întâi setează o frecvență pentru spotare';
	@override String get selfSpotDisabled => 'Auto-spotare dezactivată';
	@override String get spotComment => 'Comentariu';
	@override String get spottingAutoControl => 'Auto-respotare';
	@override String spotAutoEvery({required Object minutes}) => 'Respotare la fiecare ${minutes} min';
	@override String spotAutoNext({required Object time}) => 'Auto în ${time}. Oprești?';
	@override String spotAutoInMinutes({required Object minutes}) => 'Auto în ${minutes}m';
	@override String spotAutoInSeconds({required Object seconds}) => 'Auto în ${seconds}s';
	@override String spotAutoInCount({required Object seconds}) => 'Auto în ${seconds}';
	@override String get spotAutoNotStarted => 'Auto-respotarea nu a pornit: spotul nu a trecut';
	@override String get spotAutoMoved => 'Auto-respotarea nu a pornit: frecvența s-a schimbat în timpul spotării';
	@override String get spotAutoStopped => 'Auto-respotare oprită';
	@override String get spotAutoLeftFreq => 'Auto-respotare oprită: frecvența s-a schimbat';
	@override String get spotAutoNoFreq => 'Auto-respotare oprită: radioul nu raportează nicio frecvență';
	@override String get spotBusy => 'Un alt spot este încă în curs de trimitere';
	@override String get bandOrFreqRequired => 'Setează o frecvență sau o bandă înainte de logare';
	@override String get modeRequired => 'Alege un mod înainte de logare';
	@override String get localSpotNeedsFrequency => 'Un spot local are nevoie de o frecvență';
	@override String get localSpotNeedsLiveTime => 'Spoturile locale se fac doar la ora curentă';
	@override String get localSpotsOff => 'Spoturile locale sunt dezactivate în Setări › Spotare';
	@override String incompleteExchange({required Object fields}) => 'Completează ${fields} sau pune un ? unde n-ai recepționat';
	@override String incompleteExchangeShift({required Object fields}) => 'Completează ${fields} sau pune un ? unde n-ai recepționat. Shift+Enter îl loghează așa cum este';
	@override String get missingBand => 'Fără Bandă';
	@override String get missingMode => 'Fără Mod';
	@override String saveFailed({required Object error}) => 'Nu s-a putut salva: ${error}';
	@override String deleteFailed({required Object error}) => 'Nu s-a putut șterge: ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call} nelogat. ${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call} nelogat';
	@override String get slideNoCall => 'Spot nelogat: nu are indicativ';
	@override String get slideEditOpen => 'Un contact este deschis pentru editare';
	@override String get slideEntryInProgress => 'Panoul de logare are o introducere în curs';
	@override late final _Translations$loggingControls$info$ro info = _Translations$loggingControls$info$ro._(_root);
}

// Path: formChrome
class _Translations$formChrome$ro extends Translations$formChrome$en {
	_Translations$formChrome$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get untitled => '(fără titlu)';
	@override String get showMore => 'Afișează mai multe';
	@override String get showAll => 'Afișează tot';
	@override String get showFewer => 'Afișează mai puține';
	@override String get defaults => 'Setări implicite';
	@override String get search => 'Căutare';
	@override String get clear => 'Șterge';
	@override String get openPage => 'Deschide pagina';
	@override String get connected => 'Conectat';
	@override String get notConnected => 'Neconectat';
	@override String get manage => 'Gestionează';
	@override String get connect => 'Conectează';
	@override String get formTitle => 'Formular';
	@override String addItem({required Object label}) => 'Adaugă ${label}';
	@override String editItem({required Object label}) => 'Editează ${label}';
	@override String multiselectStatus({required Object shown, required Object total, required Object selected}) => 'Se afișează ${shown} din ${total} (${selected} selectate)';
	@override String validationError({required Object error}) => 'Eroare de validare: ${error}';
	@override String transformationError({required Object error}) => 'Eroare de transformare: ${error}';
	@override String get notANumber => 'Nu este un număr';
	@override String actionError({required Object error}) => 'Eroare: ${error}';
	@override String get removeItem => 'Șterge';
	@override String deleteItemTitle({required Object name}) => 'Ștergi ${name}?';
	@override String get storageUnavailable => 'Date de acces indisponibile';
	@override String get notSaved => 'Nesalvat: această modificare nu a putut fi stocată';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$ro extends Translations$qsoEditForm$en {
	_Translations$qsoEditForm$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Editează QSO';
	@override String get operatorCall => 'Operator';
	@override String get position => 'Poziție';
	@override String get ourGrid => 'Grila noastră';
	@override String get theirName => 'Nume';
	@override String get theirGrid => 'Grilă';
	@override String get theirState => 'Stat';
	@override String get band => 'Bandă';
	@override String get notes => 'Notițe';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => 'Informațiile interlocutorului';
	@override String get sectionOur => 'Informațiile noastre';
	@override String get sectionNotes => 'Notițe';
	@override String get theirCity => 'Oraș';
	@override String get theirCounty => 'Județ';
	@override String get theirEntity => 'Entitate';
	@override String get theirCqZone => 'Zona CQ';
	@override String get theirItuZone => 'Zona ITU';
	@override String get theirArrlSection => 'Secțiune ARRL';
	@override String get theirLat => 'Latitudine';
	@override String get theirLon => 'Longitudine';
	@override String get theirPower => 'Puterea lor';
}

// Path: qsoList
class _Translations$qsoList$ro extends Translations$qsoList$en {
	_Translations$qsoList$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Niciun QSO încă — lucrează pe cineva!';
	@override String get bandOrModeWarning => 'Te rugăm să verifici dacă banda și modul sunt corecte';
	@override String get today => 'Astăzi';
	@override String get yesterday => 'Ieri';
	@override String get tomorrow => 'Mâine';
	@override late final _Translations$qsoList$find$ro find = _Translations$qsoList$find$ro._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$ro extends Translations$loggingPanel$en {
	_Translations$loggingPanel$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get stats => 'Statistici Operațiune';
	@override String get scoring => 'Punctaj';
	@override String get duplicates => 'Duplicate';
}

// Path: fyi
class _Translations$fyi$ro extends Translations$fyi$en {
	_Translations$fyi$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'SWR mare ${swr}';
	@override String swrWarning({required Object swr}) => 'SWR ${swr}';
	@override String respotIn({required Object seconds}) => 'Respotare în ${seconds} s';
	@override String spottedBy({required Object spotter}) => 'Spotat de ${spotter}';
	@override String spottedByOn({required Object spotter, required Object freq}) => 'Spotat de ${spotter} pe ${freq}';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$ro extends Translations$callInfo$en {
	_Translations$callInfo$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => 'Arată Imaginea';
	@override String loadPhotoFrom({required Object host}) => 'Încarcă fotografia de pe ${host}';
	@override String get imageUnavailable => 'Fotografie indisponibilă';
	@override String get photo => 'Fotografie';
	@override String get notes => 'Notițe';
	@override String distanceTo({required Object distance}) => '${distance} până la';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) până la';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) până la';
	@override String distanceAway({required Object distance}) => 'la ${distance} depărtare';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => 'la ${distance} (${bearing}°) depărtare';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => 'la ${distance} (${bearing}° / ${reverse}°) depărtare';
	@override String get awayPortable => 'Portabil';
	@override String get awayMobile => 'Mobil';
	@override String get awayMaritimeMobile => 'Mobil Maritim';
	@override String get awayAeronauticalMobile => 'Mobil Aeronautic';
	@override String get awayParachuteMobile => 'Mobil pe Parașută';
	@override String withAway({required Object place, required Object away}) => '${place} (${away})';
	@override String get thisOpCountOne => '1 QSO în această operațiune';
	@override String thisOpCountOther({required Object count}) => '${count} QSO-uri în această operațiune';
	@override String get otherOpsCountOne => '1 QSO în alte operațiuni';
	@override String otherOpsCountOther({required Object count}) => '${count} QSO-uri în alte operațiuni';
	@override String andMore({required Object count}) => '… și încă ${count}';
	@override String withCall({required Object call}) => 'cu ${call}';
	@override String fromOperation({required Object where}) => 'din ${where}';
	@override late final _Translations$callInfo$history$ro history = _Translations$callInfo$history$ro._(_root);
}

// Path: settings
class _Translations$settings$ro extends Translations$settings$en {
	_Translations$settings$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Setări';
	@override String get language => 'Limbă';
	@override String languageSystem({required Object language}) => 'Urmează setările sistemului (${language})';
	@override late final _Translations$settings$theme$ro theme = _Translations$settings$theme$ro._(_root);
	@override late final _Translations$settings$themeDescription$ro themeDescription = _Translations$settings$themeDescription$ro._(_root);
	@override String get fontScale => 'Scară Fonturi';
	@override late final _Translations$settings$fontScaleOpts$ro fontScaleOpts = _Translations$settings$fontScaleOpts$ro._(_root);
	@override late final _Translations$settings$keepDeviceAwake$ro keepDeviceAwake = _Translations$settings$keepDeviceAwake$ro._(_root);
	@override String get layoutDensity => 'Densitatea Aspectului';
	@override late final _Translations$settings$layoutDensityOpts$ro layoutDensityOpts = _Translations$settings$layoutDensityOpts$ro._(_root);
	@override String layoutDensityClamped({required Object effective}) => 'fereastra este prea joasă, se folosește ${effective}';
	@override String get layoutDensityAtLimit => 'la limită';
	@override String get distanceUnits => 'Unități de Distanță';
	@override late final _Translations$settings$distanceUnitsOpts$ro distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$ro._(_root);
	@override String get userInterface => 'Interfață Utilizator';
	@override late final _Translations$settings$logging$ro logging = _Translations$settings$logging$ro._(_root);
	@override late final _Translations$settings$catServer$ro catServer = _Translations$settings$catServer$ro._(_root);
	@override late final _Translations$settings$cluster$ro cluster = _Translations$settings$cluster$ro._(_root);
	@override late final _Translations$settings$spotting$ro spotting = _Translations$settings$spotting$ro._(_root);
	@override late final _Translations$settings$radio$ro radio = _Translations$settings$radio$ro._(_root);
	@override late final _Translations$settings$help$ro help = _Translations$settings$help$ro._(_root);
	@override late final _Translations$settings$exports$ro exports = _Translations$settings$exports$ro._(_root);
	@override late final _Translations$settings$assistants$ro assistants = _Translations$settings$assistants$ro._(_root);
	@override late final _Translations$settings$agentLink$ro agentLink = _Translations$settings$agentLink$ro._(_root);
	@override late final _Translations$settings$extensionSections$ro extensionSections = _Translations$settings$extensionSections$ro._(_root);
	@override late final _Translations$settings$map$ro map = _Translations$settings$map$ro._(_root);
	@override late final _Translations$settings$integrations$ro integrations = _Translations$settings$integrations$ro._(_root);
	@override late final _Translations$settings$linkSenders$ro linkSenders = _Translations$settings$linkSenders$ro._(_root);
	@override late final _Translations$settings$privacy$ro privacy = _Translations$settings$privacy$ro._(_root);
	@override String get operatorCall => 'Indicativul Operatorului';
	@override late final _Translations$settings$sync$ro sync = _Translations$settings$sync$ro._(_root);
	@override late final _Translations$settings$peers$ro peers = _Translations$settings$peers$ro._(_root);
	@override String get developerMode => 'Mod Dezvoltator';
	@override late final _Translations$settings$supporter$ro supporter = _Translations$settings$supporter$ro._(_root);
	@override late final _Translations$settings$syncPanel$ro syncPanel = _Translations$settings$syncPanel$ro._(_root);
	@override late final _Translations$settings$accounts$ro accounts = _Translations$settings$accounts$ro._(_root);
	@override late final _Translations$settings$station$ro station = _Translations$settings$station$ro._(_root);
	@override late final _Translations$settings$offlineData$ro offlineData = _Translations$settings$offlineData$ro._(_root);
	@override late final _Translations$settings$profiles$ro profiles = _Translations$settings$profiles$ro._(_root);
	@override late final _Translations$settings$search$ro search = _Translations$settings$search$ro._(_root);
	@override late final _Translations$settings$developer$ro developer = _Translations$settings$developer$ro._(_root);
	@override late final _Translations$settings$about$ro about = _Translations$settings$about$ro._(_root);
	@override late final _Translations$settings$credits$ro credits = _Translations$settings$credits$ro._(_root);
	@override late final _Translations$settings$panels$ro panels = _Translations$settings$panels$ro._(_root);
	@override String get showMoreSettings => 'Afișează mai multe setări';
	@override String get gridPrecision => 'Precizia Grilei';
	@override late final _Translations$settings$gridPrecisionOpts$ro gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$ro._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$ro gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$ro._(_root);
	@override late final _Translations$settings$systemLists$ro systemLists = _Translations$settings$systemLists$ro._(_root);
}

// Path: commands
class _Translations$commands$ro extends Translations$commands$en {
	_Translations$commands$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => 'Activează mai întâi sincronizarea în Setări.';
	@override String get fullResyncStarted => 'Resincronizarea completă a început — mai întâi s-a făcut un backup al datelor locale.';
	@override String noDataFilesMatched({required Object target}) => 'Niciun fișier de date nu corespunde cu „${target}”.';
	@override String reloadFailed({required Object error}) => 'Reîncărcarea a eșuat: ${error}';
	@override String get reloadingAll => 'Se reîncarcă toate fișierele de date…';
	@override String reloadingTarget({required Object target}) => 'Se reîncarcă fișierele de date ${target}…';
	@override String get updatingAllDataFiles => 'Se caută actualizări pentru fiecare fișier de date…';
	@override String updatingDataFiles({required Object names}) => 'Se caută actualizări pentru ${names}…';
	@override String updateDataFilesFailed({required Object error}) => 'Actualizarea a eșuat: ${error}';
	@override String get appUpdatesNotChecked => 'Acest build nu caută actualizări';
	@override String get appUpToDate => 'Aplicația este la zi';
	@override String get appUpdateCheckFailed => 'Nu s-a putut verifica dacă există actualizări ale aplicației';
	@override String get appUpdateNotOpened => 'Există o actualizare, dar pagina ei din magazin nu s-a deschis';
	@override String get noCatalogExtensions => 'Nicio extensie instalată din catalog';
	@override String get extensionCheckFailed => 'Nu s-a putut accesa catalogul de extensii';
	@override String get extensionCheckUnderWay => 'Catalogul de extensii se verifică deja — încearcă din nou peste câteva clipe';
	@override String get extensionsUpToDate => 'Extensiile sunt la zi';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'O extensie instalată a fost înlocuită — vezi notificarea ei',
		few: '${count} extensii instalate au fost înlocuite — vezi notificările lor',
		other: '${count} de extensii instalate au fost înlocuite — vezi notificările lor',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} actualizare de extensie găsită',
		few: '${count} actualizări de extensii găsite',
		other: '${count} de actualizări de extensii găsite',
	);
	@override String unknownExperiment({required Object token}) => 'Experiment necunoscut „${token}”';
	@override String experimentEnabled({required Object name}) => '${name} activat';
	@override String experimentDisabled({required Object name}) => '${name} dezactivat';
	@override String get sentryTestSent => 'Raportul de eroare de test a fost trimis la Sentry';
	@override String get idleMetricsEnabled => 'Metricile de inactivitate sunt activate în bara de stare';
	@override String get idleMetricsDisabled => 'Metricile de inactivitate sunt dezactivate';
	@override String get sentryTestLocalOnly => 'Sentry este dezactivat în acest build — eroarea de test a fost înregistrată doar local';
	@override String get noOperationOpen => 'Această comandă necesită o operațiune deschisă';
	@override String get notInChasing => 'Vânătoarea înregistrează în afara oricărei operațiuni, deci comanda nu are nimic de schimbat';
	@override String get operatorNotInChasing => 'Vânătoarea înregistrează în afara oricărei operațiuni: setează-i operatorul în Stația de Vânătoare';
	@override String unknownSegmentKind({required Object kind}) => 'Nu știu cum să marchez „${kind}”';
	@override String goUnavailable({required Object place}) => '${place} nu este activat în această aplicație';
	@override String goUnknown({required Object to}) => 'Nu știu cum să ajung la „${to}”';
	@override String get goBlocked => 'Închide mai întâi dialogul deschis';
	@override String get operationAlreadyStarted => 'Această operațiune are deja un marcaj de început';
	@override String get couldNotOpenLocation => 'Pauza a fost adăugată, dar ecranul de locație nu a putut fi deschis';
	@override String get noTestOperations => 'Nicio operațiune de test de eliminat';
	@override String get purgeTestsUnavailable => 'PURGETESTS trebuie să afișeze un dialog de confirmare, care nu este disponibil aici';
	@override String get syncAllUnavailable => 'SYNCALL trebuie să afișeze un dialog de confirmare, care nu este disponibil aici';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'A fost eliminată ${count} operațiune de test',
		few: 'Au fost eliminate ${count} operațiuni de test',
		other: 'Au fost eliminate ${count} de operațiuni de test',
	);
	@override String purgeTestsSomeFailed({required Object purged, required Object total}) => 'Au fost eliminate ${purged} din ${total} operațiuni de test — restul au eșuat; încearcă din nou PURGETESTS';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'A fost eliminat ${count} contact de test fără operațiune',
		few: 'Au fost eliminate ${count} contacte de test fără operațiune',
		other: 'Au fost eliminate ${count} de contacte de test fără operațiune',
	);
	@override String get purgeTestsContactsFailed => 'Operațiunile de test au fost eliminate, dar eliminarea contactelor de test fără operațiune a eșuat; încearcă din nou PURGETESTS';
	@override String get purgeTestsNothingToDo => 'Nu a fost eliminat nimic';
	@override String receivedPurgesSomeFailed({required Object removed, required Object total}) => 'Au fost eliminate ${removed} din ${total} operațiuni de test — restul au eșuat; încearcă din nou Revizuiește';
	@override String get receivedPurgesFailed => 'Nu s-au putut elimina acele operațiuni de test — încearcă din nou Revizuiește';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} operațiune de test a fost eliminată pe alt dispozitiv',
		few: '${count} operațiuni de test au fost eliminate pe alt dispozitiv',
		other: '${count} de operațiuni de test au fost eliminate pe alt dispozitiv',
	);
	@override String get receivedPurgesReview => 'Revizuiește';
	@override String get settingOn => 'Pornit';
	@override String get settingOff => 'Oprit';
	@override String get settingEmpty => '(gol)';
	@override String get settingSecretSet => '(setat)';
	@override String get settingSecretUnset => '(nesetat)';
	@override String settingSelectedCount({required Object count}) => '${count} selectate';
	@override String get settingExpectsOnOff => 'on sau off';
	@override String settingExpectsOneOf({required Object choices}) => 'una dintre: ${choices}';
	@override String get settingExpectsNumber => 'un număr';
	@override String settingVanished({required Object label}) => '„${label}” nu mai este disponibil';
	@override String get noCwKeyer => 'Niciun radio conectat nu poate manipula CW';
	@override String get noKeyer => 'Niciun radio conectat nu poate manipula CW sau reda memorii vocale';
	@override String get keyerNeedsOperation => 'Deschide o operațiune pentru a folosi keyer-ul CW';
	@override String get esmExperimentOff => '„Enter trimite mesaje” este oprit — activează-l cu EXP ESM';
	@override String cwSending({required Object text}) => 'Se trimite CW: ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'Mesaj CW F${n}: ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'Mesajul CW F${n} nu a fost trimis: extensiile nu sunt pregătite';
	@override String voiceMessageError({required Object n, required Object error}) => 'Mesaj fonie M${n}: ${error}';
	@override String get voiceMessageNotRendered => 'extensiile nu sunt pregătite';
	@override String so2rRadioCannotKey({required Object radio}) => 'Nu s-a trimis nimic: Radio ${radio} nu poate emite asta';
	@override String opStyleUnknown({required Object opStyle}) => 'Nu este un stil de operare: ${opStyle}';
	@override String get opStyleTrackingOff => 'Urmărirea Run/S&P este dezactivată — activeaz-o în Setări › Logare';
	@override String get opStyleNeedsOperation => 'Deschide o operațiune pentru a seta Run sau S&P';
	@override String get so2rNoRadioB => 'Nu s-a trimis nimic: alege un Radio B în Configurația Stației pentru a trimite din acest set';
	@override String get swapExperimentOff => 'SO2R este oprit — activează-l cu EXP SO2R';
	@override String get swapNeedsOperation => 'Deschide o operațiune pentru a inversa radiourile';
	@override String get swapNoRadioB => 'Nimic inversat: alege un Radio B în Configurația Stației';
	@override String get swapEditing => 'Nimic inversat: termină mai întâi editarea contactului';
	@override String swapOnAir({required Object radio}) => 'Nimic inversat: Radio ${radio} este în emisie';
	@override String swapKeyerBusy({required Object radio}) => 'Nimic inversat: Radio ${radio} are mesaje în curs sau în așteptare';
	@override String get swapLocked => 'Nimic inversat: această operațiune nu poate primi modificări acum';
	@override String get swapDone => 'Radiourile A și B au fost inversate';
	@override String swapNotConnected({required Object radio}) => 'Inversate, dar Radio ${radio} nu este conectat și nu s-a mutat';
	@override String get swapNoneConnected => 'Inversate, dar niciun radio nu este conectat, așa că niciunul nu s-a mutat';
	@override String get swapSplitDone => 'A și B inversate';
	@override String get swapSplitOnAir => 'Nimic inversat: radioul este în emisie';
	@override String get swapNothing => 'Nimic de inversat: split-ul este oprit';
	@override String settingNotStored({required Object label}) => '„${label}” nu a acceptat această valoare';
}

// Path: commandDialog
class _Translations$commandDialog$ro extends Translations$commandDialog$en {
	_Translations$commandDialog$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Caută indicative sau tastează o comandă';
	@override String noResults({required Object text}) => 'Nimic nu se potrivește cu „${text}”';
	@override String get sectionCommands => 'Comenzi';
	@override String get sectionGoTo => 'Mergi la';
	@override String get sectionOperations => 'Operațiuni';
	@override String get goHome => 'Acasă';
	@override String get goSettings => 'Setări';
	@override String get goNewOperation => 'Operațiune nouă';
	@override String get sectionSuggestions => 'Încearcă';
	@override String get lookingUp => 'Se caută indicativul…';
	@override String get blockedByPane => 'Nu se pot folosi comenzi cât timp un panou sau un dialog este deschis';
}

// Path: sets
class _Translations$sets$ro extends Translations$sets$en {
	_Translations$sets$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Dosar Nou';
	@override String get deleteFolder => 'Șterge Dosarul';
	@override String deleteFolderConfirm({required Object name}) => 'Ștergi dosarul ${name}? Conținutul lui se mută cu un nivel mai sus.';
	@override String get rename => 'Redenumește';
	@override String get duplicate => 'Duplică';
	@override String duplicateName({required Object name}) => '${name} (copie)';
	@override String duplicateFailed({required Object name, required Object error}) => 'Nu s-a putut duplica ${name}: ${error}';
	@override String get moveTo => 'Mută în…';
	@override String moveTitle({required Object name}) => 'Mută ${name} în';
	@override String get topLevel => 'Nivelul de sus';
	@override String get export => 'Exportă…';
	@override String get import => 'Importă…';
	@override String get delete => 'Șterge…';
	@override String get deleteSet => 'Șterge Setul';
	@override String deleteConfirm({required Object name}) => 'Ștergi ${name}? Această acțiune nu poate fi anulată.';
	@override String deleteFailed({required Object name, required Object error}) => 'Nu s-a putut șterge ${name}: ${error}';
	@override String get inUse => 'În uz';
	@override String actions({required Object name}) => 'Acțiuni pentru ${name}';
	@override String get empty => 'Dosar gol';
	@override String exported({required Object location}) => 'Salvat în ${location}';
	@override String exportedNamed({required Object names}) => 'S-au salvat ${names}';
	@override String exportFailed({required Object error}) => 'Nu s-a putut exporta: ${error}';
	@override String importPickerFailed({required Object error}) => 'Nu s-a putut deschide fișierul: ${error}';
	@override String importFailed({required Object filename, required Object error}) => 'Nu s-a putut importa ${filename}: ${error}';
	@override String imported({required Object name}) => 'S-a importat ${name}';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} nu este un set pe care această aplicație îl poate citi: ${problem}';
	@override String get problemUnreadable => 'nu este un fișier de set';
	@override String get problemWrongKind => 'conține un alt tip de set';
	@override String get problemNewerVersion => 'a fost scris de o versiune mai nouă a aplicației';
	@override String get problemMalformed => 'părți din el sunt deteriorate';
	@override String get extensionsFolder => 'Extensii';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name} vine din extensia ${extension}.\nPentru a face modificări, duplică-l în ${manage} și folosește copia.';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'S-a importat ${name}, cu ${n} problemă',
		few: 'S-a importat ${name}, cu ${n} probleme',
		other: 'S-a importat ${name}, cu ${n} de probleme',
	);
	@override String get problems => 'Probleme…';
	@override String problemsTitle({required Object name}) => 'Probleme în ${name}';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} problemă',
		few: '${n} probleme',
		other: '${n} de probleme',
	);
}

// Path: themes
class _Translations$themes$ro extends Translations$themes$en {
	_Translations$themes$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => 'Temă de Culori';
	@override String get title => 'Teme';
	@override String get manage => 'Gestionează Temele…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'Tema Mea';
	@override String get fileLabel => 'Temă Ham2K';
	@override String get fileStem => 'Temă';
	@override String get missing => 'Această temă nu este pe acest dispozitiv';
	@override late final _Translations$themes$modeFixed$ro modeFixed = _Translations$themes$modeFixed$ro._(_root);
	@override String get replaceTitle => 'Înlocuiește Tema';
	@override String replaceText({required Object name}) => 'Ai deja ${name}. O înlocuiești cu acest fișier sau le păstrezi pe amândouă?';
	@override String get replace => 'Înlocuiește';
	@override String get keepBoth => 'Păstrează Ambele';
	@override String get allLayouts => 'Temă de Culori pentru Toate Aspectele';
	@override String get overrideOption => 'Suprascrie…';
	@override String get overrideEdit => 'Editează Suprascrierea…';
	@override String overrideTitle({required Object name}) => 'Suprascrierea Temei ${name}';
	@override String get overrideColors => 'Culori';
	@override String get overrideColorsHelp => 'Setează culori și ajustează-le cum face un fișier de temă, peste tema și modul alese mai sus.';
	@override String get overrideUnreadable => 'Din acest text nu se poate citi o suprascriere.';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$ro extends Translations$keyboardShortcuts$en {
	_Translations$keyboardShortcuts$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Scurtături de Tastatură';
	@override String get description => 'Personalizează asocierile tastelor';
	@override String get search => 'Caută comenzi și taste';
	@override late final _Translations$keyboardShortcuts$sets$ro sets = _Translations$keyboardShortcuts$sets$ro._(_root);
	@override String get resetAll => 'Resetează Tot';
	@override String get resetAllTitle => 'Resetezi toate scurtăturile?';
	@override String get resetAllBody => 'Fiecare comandă revine la tastele ei implicite, iar tastele asociate comenzilor tastate sunt eliminate.';
	@override String get resetAllKeepsMidi => 'Comenzile își păstrează controalele MIDI asociate.';
	@override String get reset => 'Resetează';
	@override String get noKey => 'Nicio tastă';
	@override String get changed => 'Modificat';
	@override String conflict({required Object keys, required Object commands}) => '${keys} este asociată și cu ${commands}';
	@override String get groupApp => 'Aplicație';
	@override String get groupKeying => 'Manipulare';
	@override String get groupStation => 'Stație';
	@override String get groupLogging => 'Logare';
	@override String get groupCommands => 'Comenzi';
	@override String get groupFixed => 'Taste Fixe';
	@override String get contextApp => 'Oriunde';
	@override String get contextLogView => 'Vizualizările Operațiune, Vânătoare și Jurnale';
	@override String get contextOperation => 'Vizualizarea Operațiune, la manipularea unui radio prin CAT';
	@override String get contextLogging => 'În panoul de logare';
	@override String get contextStation => 'Vizualizările Operațiune și Vânătoare';
	@override String get addCommand => 'Adaugă o Comandă…';
	@override String unknownCommand({required Object command}) => 'Comandă necunoscută: ${command}';
	@override late final _Translations$keyboardShortcuts$command$ro command = _Translations$keyboardShortcuts$command$ro._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$ro fixed = _Translations$keyboardShortcuts$fixed$ro._(_root);
	@override late final _Translations$keyboardShortcuts$editor$ro editor = _Translations$keyboardShortcuts$editor$ro._(_root);
	@override late final _Translations$keyboardShortcuts$file$ro file = _Translations$keyboardShortcuts$file$ro._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$ro modifier = _Translations$keyboardShortcuts$modifier$ro._(_root);
	@override late final _Translations$keyboardShortcuts$platform$ro platform = _Translations$keyboardShortcuts$platform$ro._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$ro extends Translations$expiredBuild$en {
	_Translations$expiredBuild$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Acest build a expirat';
	@override String get body => 'Te rugăm să vizitezi ham2k.com și să obții o versiune mai nouă.';
	@override String get visit => 'Vizitează ham2k.com';
	@override String get dismiss => 'Continuă oricum';
}

// Path: staleness
class _Translations$staleness$ro extends Translations$staleness$en {
	_Translations$staleness$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => 'Te așteaptă o actualizare importantă';
	@override String get codePushFloorBody => 'Această versiune conține o corecție pe care încă nu o ai.';
	@override String get restartToApply => 'Repornește aplicația pentru a o aplica.';
	@override String get quitAndReopen => 'Ieși din aplicație și deschide-o din nou pentru a o aplica.';
	@override String get reopenToApply => 'Închide aplicația și deschide-o din nou pentru a o aplica.';
	@override String get ignoreForNow => 'Ignoră deocamdată';
}

// Path: spotting
class _Translations$spotting$ro extends Translations$spotting$en {
	_Translations$spotting$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'Niciun QSO logat încă pentru spotare.';
	@override String get setFrequencyFirst => 'Setează mai întâi o frecvență.';
	@override String get nothingToSpot => 'Nimic de spotat — nicio extensie nu oferă spotare aici.';
	@override String noSuchSource({required Object source, required Object sources}) => 'Nicio sursă de spoturi nu se potrivește cu „${source}” — instalate: ${sources}.';
	@override String sourceNotOffered({required Object source, required Object sources}) => '„${source}” nu spotează aici — disponibile: ${sources}.';
	@override String selfSpotTo({required Object sources}) => 'Te auto-spotezi la ${sources}?';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => 'Te auto-spotezi la ${sources} cu „${comment}”?';
	@override String selfSpottingTo({required Object sources}) => 'Auto-spotare la ${sources}…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => 'Auto-spotare la ${sources}: ${comment}';
	@override String spotLastTo({required Object sources}) => 'Spotezi ultimul QSO logat la ${sources}?';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => 'Spotezi ultimul QSO logat la ${sources} cu „${comment}”?';
	@override String spottingLastTo({required Object sources}) => 'Se spotează ultimul QSO la ${sources}…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => 'Se spotează ultimul QSO la ${sources}: ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => 'Spotezi ${call} la ${sources}?';
	@override String spotCallToWithComment({required Object call, required Object sources, required Object comment}) => 'Spotezi ${call} la ${sources} cu „${comment}”?';
	@override String spottingCallTo({required Object call, required Object sources}) => 'Se spotează ${call} la ${sources}…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => 'Se spotează ${call} la ${sources}: ${comment}';
	@override String get incompleteCall => 'Nu se poate spota un indicativ incomplet — completează mai întâi indicativul.';
	@override String notACall({required Object call}) => 'Nu se poate spota ${call} — nu este un indicativ.';
	@override String get needsLiveTime => 'Spoturile se fac doar la ora curentă.';
	@override String spotFailed({required Object source, required Object message}) => '${source} a eșuat: ${message}';
	@override String get unknownError => 'eroare necunoscută';
	@override String get notSent => 'Spotul nu a fost trimis.';
	@override String get allSkipped => 'Spotul nu a fost trimis: toate sursele de spoturi l-au omis.';
	@override String get notRefreshedOffline => 'Fără conexiune — spoturile nu au fost actualizate';
	@override String get noDestination => 'Spotul nu a fost trimis: nicio destinație nu îl acceptă — vezi Destinații în setările de spotare.';
	@override String get noAutoDestination => 'Nicio destinație nu acceptă auto-respotări — vezi Destinații în setările de spotare.';
}

// Path: dataFiles
class _Translations$dataFiles$ro extends Translations$dataFiles$en {
	_Translations$dataFiles$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'Se descarcă…';
	@override String get upToDate => 'Deja la zi';
	@override String downloadFailedTitle({required Object name}) => 'Nu s-a putut descărca ${name}';
	@override String get downloadFailedWebHint => 'Poate fi o problemă de rețea sau gazda acestui link poate să nu permită descărcări directe dintr-un browser web. Încearcă aplicația pentru desktop sau mobil, ori o altă locație de găzduire.';
	@override String get downloadTimedOut => 'Serverul a întârziat prea mult cu răspunsul. Încearcă din nou mai târziu.';
	@override String downloadServerError({required Object host, required Object status}) => '${host} a răspuns cu o eroare (HTTP ${status}). Încearcă din nou mai târziu.';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host} nu a putut furniza acest fișier (HTTP ${status}). Verifică dacă adresa lui mai este corectă.';
	@override String downloadRefused({required Object host}) => '${host} nu este o adresă de la care această extensie are voie să descarce.';
	@override String downloadNotADatabase({required Object host}) => '${host} a răspuns cu altceva decât fișierul — adesea pagina de autentificare a unei rețele Wi-Fi. Încearcă din nou după ce ești online.';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'N1MM nu are niciun fișier Call History pentru ${stem}.';
	@override String n1mmHistoryUnavailable({required Object stem}) => 'Descărcarea fișierului Call History de la N1MM pentru ${stem} nu a reușit. Încearcă din nou mai târziu.';
	@override String processingFailedTitle({required Object name}) => 'Nu s-a putut procesa ${name}';
	@override String importTooSmall({required Object imported, required Object existing}) => 'Descărcarea avea doar ${imported} din cele ${existing} înregistrări de pe acest dispozitiv, așa că cele omise au fost păstrate. Dacă o actualizezi din Setări › Date Offline, va fi acceptată oricum.';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'S-a importat ${count} înregistrare pentru ${label}.',
		few: 'S-au importat ${count} înregistrări pentru ${label}.',
		other: 'S-au importat ${count} de înregistrări pentru ${label}.',
	);
	@override String importedData({required Object label}) => 'S-au importat date pentru ${label}.';
	@override String get cleanedUpTitle => 'Datele extensiilor au fost curățate';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'S-au eliminat datele pentru ${count} fișier de date de la extensii care nu mai sunt instalate.',
		few: 'S-au eliminat datele pentru ${count} fișiere de date de la extensii care nu mai sunt instalate.',
		other: 'S-au eliminat datele pentru ${count} de fișiere de date de la extensii care nu mai sunt instalate.',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} înregistrări';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} înregistrare',
		few: '${count} înregistrări',
		other: '${count} de înregistrări',
	);
	@override String get definitionUnavailable => 'Sursa fișierului nu a furnizat o definiție — extensia ei poate fi în curs de repornire sau configurată greșit. Încearcă din nou peste câteva momente.';
}

// Path: updates
class _Translations$updates$ro extends Translations$updates$en {
	_Translations$updates$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Actualizare disponibilă';
	@override String newVersionAvailable({required Object version}) => 'O versiune nouă (${version}) este disponibilă.';
	@override String get getIt => 'Obține-o';
	@override String get ok => 'OK';
	@override String get updateReady => 'Actualizare pregătită';
	@override String get restartToApply => 'O actualizare a fost descărcată. Repornește pentru a o aplica.';
	@override String get appliesNextLaunch => 'O actualizare a fost descărcată. Se va aplica la următoarea deschidere a aplicației.';
	@override String get restartNow => 'Repornește acum';
	@override String get reloadToUpdate => 'O versiune mai nouă a acestei pagini este disponibilă. Reîncarcă pentru a o obține.';
	@override String get reloadNow => 'Reîncarcă acum';
	@override String get checkForUpdates => 'Verifică Actualizările';
	@override String get checkingForUpdates => 'Se caută actualizări…';
	@override String get upToDate => 'La zi';
	@override String get checkFailed => 'Nu s-au putut verifica actualizările';
	@override String get automaticChecks => 'Verifică automat';
	@override String get automaticChecksDescription => 'Caută versiuni noi în fundal, începând cu următoarea pornire a aplicației';
}

// Path: extensionService
class _Translations$extensionService$ro extends Translations$extensionService$en {
	_Translations$extensionService$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => 'Mediul de rulare al extensiilor nu este pregătit.';
	@override String testFailed({required Object error}) => 'Testul a eșuat: ${error}';
	@override String connectedAs({required Object identity}) => 'Conectat ca ${identity}';
	@override String get invalidFieldConfiguration => 'Configurație de câmp invalidă';
	@override String get invalidValue => 'Valoare invalidă';
	@override String validationError({required Object error}) => 'Eroare de validare: ${error}';
	@override String actionFailed({required Object error}) => 'Acțiunea a eșuat: ${error}';
	@override String get commandFailed => 'Comanda nu a putut rula';
	@override String commandMayNotChangeSettings({required Object name}) => '${name} nu poate schimba setările: nu a cerut acest drept la instalare';
	@override String commandMayNotControlRadio({required Object name}) => '${name} nu poate controla radioul: nu a cerut acest drept la instalare';
	@override String commandDeveloperOnly({required Object name}) => '${name} nu poate rula asta: este una dintre comenzile pentru dezvoltatori ale aplicației';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name} a setat ${setting} la ${value}';
	@override String switchedLayout({required Object name, required Object layout}) => '${name} a trecut la aspectul ${layout}';
	@override String addedLayout({required Object name, required Object layout}) => '${name} a adăugat aspectul ${layout}';
	@override String changedLayout({required Object name, required Object layout}) => '${name} a schimbat aspectul ${layout}';
	@override String removedLayout({required Object name, required Object layout}) => '${name} a eliminat aspectul ${layout}';
	@override String changedTheme({required Object name}) => '${name} a schimbat culorile';
	@override String restoredTheme({required Object name}) => '${name} ți-a readus culorile';
	@override String settingChangeFailed({required Object name}) => '${name} nu a putut schimba o setare';
	@override String layoutChangeFailed({required Object name}) => '${name} nu a putut schimba aspectele';
	@override String themeChangeFailed({required Object name}) => '${name} nu a putut schimba culorile';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => 'Rapoartele nu pot fi trimise acum';
	@override String get stashUnavailable => 'Ham2K File Stash nu poate fi accesat acum';
	@override String activitySearchSourcesFailed({required Object names}) => 'Niciun răspuns la căutarea de activități de la ${names}, așa că unele rezultate pot lipsi.';
	@override String get activitySearchSomeSourcesFailed => 'Unele extensii de activități nu au răspuns la căutare, așa că unele rezultate pot lipsi.';
	@override String timersSuspendedBudget({required Object name}) => '${name} a petrecut prea mult timp în temporizatoarele sale. Acestea sunt oprite până la repornirea extensiilor.';
	@override String timersSuspendedFailures({required Object name}) => 'Temporizatoarele extensiei ${name} au eșuat în mod repetat. Sunt oprite până la repornirea extensiilor.';
	@override String timersSuspendedInterrupted({required Object name}) => '${name} s-a blocat într-un temporizator. Temporizatoarele sale sunt oprite până la repornirea extensiilor.';
}

// Path: gpsFollower
class _Translations$gpsFollower$ro extends Translations$gpsFollower$en {
	_Translations$gpsFollower$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'Locația GPS în timp real este în pauză';
	@override String get noPermission => 'Locația acestui dispozitiv nu poate fi determinată. Permite accesul la locație pentru ca locația operațiunii să rămână actualizată în timp real.';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$ro extends Translations$operationLocationScreen$en {
	_Translations$operationLocationScreen$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Locație Operațiune';
	@override String get selectedLocation => 'Locație selectată';
	@override String get gridSquare => 'Localizator al Grilei Maidenhead';
	@override String get gridInvalid => 'Necesită 4, 6, 8 sau 10 caractere, de ex. FN31pr';
	@override String get suggestedLocations => 'Locații sugerate';
	@override String get deviceGps => 'GPS al dispozitivului';
	@override String peerGps({required Object device}) => 'GPS de la ${device}';
	@override String receiverGps({required Object receiver}) => 'GPS de la ${receiver}';
	@override String get liveGps => 'Locație GPS în timp real';
	@override String liveGpsNow({required Object grid}) => '${grid} acum — actualizată la fiecare 5 minute';
	@override String get locating => 'Localizare…';
	@override String get gpsUnavailable => 'Locație indisponibilă';
	@override String get permissionDenied => 'Permisiunea de locație a fost refuzată';
	@override String get permissionBlocked => 'Permisiunea de locație este blocată';
	@override String get moreDetails => 'Mai Multe Detalii';
	@override String get stateOrProvince => 'Stat sau Provincie (opțional)';
	@override String get controlsUnavailableTitle => 'Controalele activității nu sunt disponibile';
	@override String get controlsUnavailableReason => 'Aceste referințe pot fi folosite în continuare; doar activitățile lor nu au putut fi accesate.';
	@override String get controlsUnavailableRetry => 'Reîncearcă';
	@override String get county => 'Județ (opțional)';
}

// Path: versionLabel
class _Translations$versionLabel$ro extends Translations$versionLabel$en {
	_Translations$versionLabel$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'Versiunea ${version}';
	@override String patch({required Object patch}) => 'Patch ${patch}';
	@override String build({required Object build}) => 'build ${build}';
}

// Path: notices
class _Translations$notices$ro extends Translations$notices$en {
	_Translations$notices$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'Nicio notificare încă';
	@override String get webStorageInMemory => 'Acest browser nu a putut oferi stocare persistentă — jurnalul există doar în memorie și va fi PIERDUT când se închide această filă. Folosește o versiune actuală de Chrome, Firefox, Safari sau Edge.';
	@override String get webStorageUnreliable => 'Acest browser folosește o stocare de rezervă care nu este sigură cu mai multe file — păstrează o singură filă deschisă și lasă sincronizarea activată.';
	@override String get logFromNewerBuildTitle => 'Acest jurnal necesită o versiune mai nouă';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'Jurnalul tău a fost scris de o versiune mai nouă a acestei aplicații (versiunea de stocare ${storage}; aceasta o înțelege pe ${understood}), deci nu poate fi deschis, iar contactele noi nu vor fi salvate. Instalează din nou versiunea mai nouă — sau, dacă voiai să rulezi acest build, indică-i un alt dosar de date. Jurnalul se află în ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'Jurnalul tău a fost scris de o versiune mai nouă a acestei aplicații (versiunea de stocare ${storage}; aceasta o înțelege pe ${understood}), deci nu poate fi deschis, iar contactele noi nu vor fi salvate. Deschide acest jurnal cu acea versiune mai nouă.';
	@override String get uncleanQuit => 'Data trecută, această aplicație s-a închis înainte să termine salvarea, așa că cele mai recente modificări ale tale pot lipsi.';
	@override String get unfinishedImportTitle => 'Un import nu s-a terminat';
	@override String unfinishedImport({required Object filename, required Object total}) => 'Această aplicație s-a închis înainte să termine importul ${filename}, așa că unele dintre contactele sale (${total} în total) pot lipsi. Importă din nou fișierul pentru a adăuga restul: contactele aflate deja în jurnal sunt recunoscute, nu adăugate de două ori.';
	@override String get quitDuringImportTitle => 'Un import este încă în curs';
	@override String quitDuringImport({required Object filename, required Object written, required Object total}) => '${filename} se importă încă (contacte: ${written} din ${total}). Dacă ieși acum, importul se oprește acolo.';
	@override String get quitDuringImportKeep => 'Continuă importul';
	@override String get quitDuringImportQuit => 'Ieși oricum';
	@override String get preferencesRestoredTitle => 'Setările au fost restaurate dintr-un backup';
	@override String get preferencesRestored => 'Fișierul de setări nu a putut fi citit, așa că aplicația a restaurat ultima copie bună a acestuia. Este posibil să trebuiască să setezi din nou ce ai schimbat în sesiunea anterioară. Fișierul ilizibil este păstrat alături, cu numele shared_preferences.corrupt-….json.';
	@override String get preferencesResetTitle => 'Setările au fost resetate';
	@override String get preferencesReset => 'Fișierul de setări nu a putut fi citit și nu exista niciun backup de folosit, așa că aplicația a pornit cu valorile implicite. Fișierul ilizibil este păstrat în dosarul de date al aplicației, cu numele shared_preferences.corrupt-….json.';
	@override String autoConnectHeldTitle({required Object name}) => '${name} nu a fost conectat automat';
	@override String autoConnectHeld({required Object name}) => 'Această aplicație a încetat să răspundă ultima dată când a început să se conecteze la ${name}, așa că de data aceasta nu a mai încercat, ca să nu riște să se repete. Verifică dacă radioul este pornit și cablul este conectat, apoi apasă Conectează pentru el în Setări.';
	@override String get keychainMoveTitle => 'Unele parole nu au putut fi mutate';
	@override String get keychainMove => 'Ham2K Power Logger își păstrează acum parolele și autentificările în portchei, sub propriul nume, dar unele dintre ale tale nu au putut fi mutate încă acolo. Până alegi, le folosește în continuare de unde sunt. Apasă Reîncearcă pentru a încerca din nou — macOS îți poate cere parola portcheiului de login — sau continuă fără ele și introdu-le din nou unde este nevoie.';
	@override String get keychainMoveRetry => 'Reîncearcă';
	@override String get keychainMoveContinue => 'Continuă fără ele';
	@override String get syncAccountReplacedTitle => 'Acest Mac se sincronizează cu un cont nou';
	@override String so2rSplit({required Object radio}) => 'Radioul ${radio} lucrează în split în SO2R.';
	@override String get so2rSplitEnd => 'Oprește split';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'Aplicația nu a putut păstra identitatea de sincronizare a acestui Mac când și-a mutat parolele în portchei, așa că serverul de sincronizare l-a trecut pe un cont nou (#${account}), iar jurnalul tău se sincronizează acum acolo. Ca să sincronizezi în schimb cu contul anterior (#${previous}), asociază din nou acest Mac cu el în setările de Sincronizare.';
}

// Path: syncAccount
class _Translations$syncAccount$ro extends Translations$syncAccount$en {
	_Translations$syncAccount$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => 'Cont Anonim (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email} (confirmare în așteptare)';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email} (confirmare în așteptare - #${id})';
}

// Path: deepLink
class _Translations$deepLink$ro extends Translations$deepLink$en {
	_Translations$deepLink$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => 'Începe mai întâi o operațiune, apoi trimite din nou acel contact';
	@override String get waitingInOperation => 'Acel contact așteaptă în operațiunea din spatele acestui ecran';
	@override String get waitingInChasing => 'Acel contact așteaptă în Vânătoare, în spatele acestui ecran';
	@override String unknownActivities({required Object refs}) => 'Acest dispozitiv nu are nicio activitate pentru ${refs}, așa că acele referințe au fost omise';
	@override String activitiesUnavailable({required Object refs}) => 'Activitățile tale nu au putut fi accesate, așa că ${refs} a fost omis — încearcă din nou acel link';
	@override String askTitle({required Object sender}) => 'Link de la ${sender}';
	@override String get askTitleUnknown => 'Link de la altă aplicație';
	@override String askTune({required Object where}) => 'Acordezi radioul pe ${where}?';
	@override String askQso({required Object calls}) => 'Completezi un contact cu ${calls}?';
	@override String askQsoTuned({required Object calls, required Object where}) => 'Completezi un contact cu ${calls} și acordezi radioul pe ${where}?';
	@override String askOperation({required Object refs}) => 'Deschizi operațiunea pentru ${refs} și o începi, dacă e nevoie?';
	@override String get askJoin => 'Ceri să te alături operațiunii partajate din acest link?';
	@override String askRemember({required Object sender}) => 'Nu mai întreba pentru linkuri de la ${sender}';
	@override String get askRememberUnknown => 'Nu mai întreba pentru linkuri de la alte aplicații';
	@override String get allow => 'Permite';
	@override String get deny => 'Refuză';
}

// Path: confirmDevice
class _Translations$confirmDevice$ro extends Translations$confirmDevice$en {
	_Translations$confirmDevice$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Confirmă un Dispozitiv';
	@override String get codePrompt => 'Introdu codul afișat pe dispozitivul care vrea să se alăture acestui cont.';
	@override String get code => 'Cod';
	@override String get lookUp => 'Caută';
	@override String get codeNotFound => 'Nicio cerere nu corespunde acestui cod. Codurile expiră după 10 minute — cere celuilalt dispozitiv unul nou.';
	@override String get linkExpired => 'Linkul a expirat. Cere celuilalt dispozitiv să afișeze un cod QR nou.';
	@override String areYouSure({required Object device}) => 'Asociezi ${device} cu acest cont?';
	@override String get unnamedDevice => 'un dispozitiv fără nume';
	@override String get grantWarning => 'Va putea citi și modifica fiecare operațiune și QSO din acest cont.';
	@override String get needsSyncTitle => 'Acest dispozitiv nu se sincronizează încă';
	@override String get needsSyncText => 'Activează sincronizarea Ham2K Log Filer și asociază acest dispozitiv cu un cont înainte să poată admite un altul.';
	@override String get malformedRequest => 'Serverul de sincronizare a trimis o cerere pe care această aplicație nu a putut-o citi. Cere celuilalt dispozitiv să încerce din nou.';
	@override String get linkIt => 'Asociază Dispozitivul';
}

// Path: switchAccounts
class _Translations$switchAccounts$ro extends Translations$switchAccounts$en {
	_Translations$switchAccounts$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'Încă nu există detalii despre cont';
	@override String get currentAccount => 'Contul curent';
	@override String get otherAccounts => 'Alte conturi';
	@override String get linkToAnother => 'Asociază cu alt cont';
	@override String get linkWithSibling => 'Asociază cu altă aplicație Ham2K';
	@override String get linkWithPolo => 'Asociază cu contul din versiunea veche';
	@override String get linkWithSiblingDescription => 'Ai instalată o altă aplicație Ham2K. Asociază cu contul folosit acolo.';
	@override String siblingPrompt({required Object app}) => 'Aprobă cererea în ${app}, apoi revino aici.';
	@override String openSiblingAgain({required Object app}) => 'Deschide din nou ${app}';
	@override String get siblingNoGrant => 'Nu a funcționat? Deschide-o din nou sau întoarce-te și asociază în alt mod.';
	@override String siblingOpenFailed({required Object app}) => 'Nu s-a putut deschide ${app}.';
	@override String siblingLinkRenewed({required Object app}) => 'Linkul a expirat și unul nou este pregătit — deschide din nou ${app}.';
	@override String get tryAgain => 'Încearcă din nou';
	@override String get linkWithQr => 'Asociază cu un cod QR';
	@override String get linkWithQrDescription => 'Scanează-l de pe un dispozitiv care folosește deja contul';
	@override String get linkWithEmail => 'Asociază cu o adresă de e-mail';
	@override String get linkWithEmailDescription => 'Confirmă cu un cod sau cu un link din e-mail';
	@override String get enterEmailPrompt => 'Introdu adresa de e-mail a contului pe care vrei să-l folosească acest dispozitiv.';
	@override String get emailAddress => 'Adresă de e-mail';
	@override String get linkAccount => 'Asociază contul';
	@override String get copiedCode => 'Codul a fost copiat în clipboard';
	@override String get copyCode => 'Copiază codul';
	@override String codePrompt({required Object email}) => 'Deschide aplicația Ham2K pe un dispozitiv deja asociat cu ${email} și introdu acest cod pentru a aproba cererea:';
	@override String get waitingForConfirmation => 'Se așteaptă confirmarea…';
	@override String get sendEmailInstead => 'Trimite în schimb un e-mail de confirmare';
	@override String emailSent({required Object email}) => 'A fost trimis un e-mail la ${email}. Deschide-l și confirmă cererea pentru a asocia acest dispozitiv.';
	@override String get resendEmail => 'Retrimite e-mailul';
	@override String get qrPrompt => 'Scanează acest cod QR de pe un dispozitiv deja asociat cu contul dorit — de exemplu, cu o aplicație Ham2K de pe telefon.';
	@override String get serverUnreachable => 'Serverul de sincronizare nu a putut fi accesat. Încearcă din nou mai târziu.';
	@override String get emailRequired => 'Introdu o adresă de e-mail pentru asociere.';
	@override String noAccountForEmail({required Object email}) => 'Nu s-a găsit niciun cont pentru ${email}.';
	@override String serverRejected({required Object error}) => 'Serverul de sincronizare a respins cererea: ${error}';
	@override String get noLinkCode => 'Serverul de sincronizare nu a returnat un cod de asociere. Încearcă din nou mai târziu.';
	@override String get noConfirmationCode => 'Serverul de sincronizare nu a trimis un cod de confirmare. Încearcă din nou mai târziu.';
	@override String get switchNotAccepted => 'Acel cont nu a acceptat schimbarea. Încearcă în schimb să-l asociezi cu o adresă de e-mail.';
	@override String get requestFailed => 'Ceva n-a mers bine în comunicarea cu serverul de sincronizare. Încearcă din nou mai târziu.';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} QSO',
		few: '${count} QSO-uri',
		other: '${count} de QSO-uri',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} operațiune',
		few: '${count} operațiuni',
		other: '${count} de operațiuni',
	);
}

// Path: qsonImport
class _Translations$qsonImport$ro extends Translations$qsonImport$en {
	_Translations$qsonImport$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importă Operațiune QSON';
	@override String get description => 'Creează o operațiune nouă dintr-un fișier QSON, așa cum îl exportă Modul Dezvoltator aici sau în PoLo.';
	@override String importing({required Object filename}) => 'Se importă ${filename}…';
	@override String failed({required Object filename, required Object error}) => 'Nu s-a putut importa ${filename}: ${error}';
	@override String pickerFailed({required Object error}) => 'Nu s-a putut deschide un fișier pentru import: ${error}';
	@override String notUtf8({required Object filename}) => '${filename} nu este text UTF-8, deci nu este un fișier QSON';
	@override String notJson({required Object filename}) => '${filename} nu este un fișier JSON, deci nu este un fișier QSON';
	@override String notOperation({required Object filename}) => '${filename} nu conține o operațiune QSON';
	@override String get busy => 'Un import rulează deja. Așteaptă să se termine înainte de a porni altul.';
}

// Path: adifImport
class _Translations$adifImport$ro extends Translations$adifImport$en {
	_Translations$adifImport$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importă QSO-uri din ADIF';
	@override String reading({required Object filename}) => 'Se citește ${filename}…';
	@override String comparing({required Object filename}) => 'Se compară ${filename} cu importurile anterioare…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} înregistrare',
		few: '${formatted} înregistrări',
		other: '${formatted} de înregistrări',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${total} înregistrări, ${unique} QSO unic',
		few: '${total} înregistrări, ${unique} QSO-uri unice',
		other: '${total} înregistrări, ${unique} de QSO-uri unice',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} se află deja în jurnalul tău',
		few: '${formatted} se află deja în jurnalul tău',
		other: '${formatted} se află deja în jurnalul tău',
	);
	@override String importedBefore({required Object date}) => 'Acest fișier a fost deja importat pe ${date}';
	@override String get downloadCopy => 'Descarcă-l';
	@override String copyUnavailable({required Object filename}) => 'Copia fișierului ${filename} nu a putut fi descărcată.';
	@override String noCopyKept({required Object filename}) => 'Nu se păstrează nicio copie a fișierului ${filename}.';
	@override String copySaved({required Object location}) => 'Salvat în ${location}';
	@override String copySavedNamed({required Object names}) => 'Salvat: ${names}';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} șters din jurnalul tău, deci nu va fi importat din nou',
		few: '${formatted} șterse din jurnalul tău, deci nu vor fi importate din nou',
		other: '${formatted} șterse din jurnalul tău, deci nu vor fi importate din nou',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} QSO nu indică indicativul cu care a fost făcut',
		few: '${formatted} QSO-uri nu indică indicativul cu care au fost făcute',
		other: '${formatted} de QSO-uri nu indică indicativul cu care au fost făcute',
	);
	@override String get stationCallLabel => 'Importă-le ca';
	@override String get stationCallConfirm => 'Continuă';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} va fi importat',
		few: '${formatted} vor fi importate',
		other: '${formatted} vor fi importate',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} contact nou',
		few: '${formatted} contacte noi',
		other: '${formatted} de contacte noi',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} va fi combinat cu un contact existent',
		few: '${formatted} vor fi combinate cu contacte existente',
		other: '${formatted} vor fi combinate cu contacte existente',
	);
	@override String get showChanges => 'Afișează modificările';
	@override String get hideChanges => 'Ascunde modificările';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}';
	@override String get emptyValue => '(gol)';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} câmp gol completat',
		few: '${formatted} câmpuri goale completate',
		other: '${formatted} de câmpuri goale completate',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'și încă ${count} contact',
		few: 'și încă ${formatted} contacte',
		other: 'și încă ${formatted} de contacte',
	);
	@override String get noReplacements => 'Nimic din jurnalul tău nu este înlocuit';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} nu poate fi importat (fără indicativ)',
		few: '${formatted} nu pot fi importate (fără indicativ)',
		other: '${formatted} nu pot fi importate (fără indicativ)',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} necesită o verificare atentă',
		few: '${formatted} necesită o verificare atentă',
		other: '${formatted} necesită o verificare atentă',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Referințele și confirmările nu au putut fi citite pentru ${count} contact',
		few: 'Referințele și confirmările nu au putut fi citite pentru ${formatted} contacte',
		other: 'Referințele și confirmările nu au putut fi citite pentru ${formatted} de contacte',
	);
	@override String partialRefs({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Referințele sau confirmările din ${programs} pot fi incomplete pentru ${count} contact',
		few: 'Referințele sau confirmările din ${programs} pot fi incomplete pentru ${formatted} contacte',
		other: 'Referințele sau confirmările din ${programs} pot fi incomplete pentru ${formatted} de contacte',
	);
	@override String get stackingTypesUnknown => 'Contactele combinate pot pierde o referință — activitățile nu au putut indica ce tipuri se cumulează. Anulează și reîncearcă pentru a evita asta.';
	@override String get nothingToImport => 'Nimic din acest fișier nu poate fi importat';
	@override String get confirm => 'Importă';
	@override String importing({required Object filename}) => 'Se importă ${filename}…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'S-a importat ${count} contact din ${filename}',
		few: 'S-au importat ${formatted} contacte din ${filename}',
		other: 'S-au importat ${formatted} de contacte din ${filename}',
	);
	@override String failed({required Object filename, required Object error}) => 'Nu s-a putut importa ${filename}: ${error}';
	@override String notAdif({required Object filename}) => '${filename} nu pare a fi un fișier ADIF';
	@override String get needsManage => 'Doar proprietarul sau un manager al acestei operațiuni partajate poate importa fișiere în ea';
	@override String get needsAccountManage => 'Doar proprietarul sau un manager al acestui cont poate importa fișiere în el';
	@override String stationWarning({required Object calls, required Object station}) => 'Atenție: acest ADIF are QSO-uri de la ${calls}, dar vor fi importate ca ${station} dacă continui.';
	@override String get stationCallJoin => ' și ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} nu are dată și nu poate fi importat',
		few: '${formatted} nu au dată și nu pot fi importate',
		other: '${formatted} nu au dată și nu pot fi importate',
	);
	@override String activationFound({required Object refs}) => 'Acest fișier conține o activare pentru ${refs}.';
	@override String get addActivation => 'Adaug-o la această operațiune';
	@override String recordFailed({required Object filename}) => 'Evidența importului fișierului ${filename} nu a putut fi salvată, așa că un nou import nu va semnala că a mai fost importat.';
	@override String shortfall({required Object written, required Object planned}) => 'Doar ${written} din ${planned} au putut fi aplicate — jurnalul s-a schimbat cât timp decideai.';
	@override String get busy => 'Un import rulează deja. Așteaptă să se termine înainte de a porni altul.';
	@override String tooMany({required Object filename, required Object limit}) => '${filename} are mai mult de ${limit} QSO-uri, maximul pe care o operațiune îl poate importa deodată.';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename} are mai mult de ${limit} QSO-uri. Importul unui ADIF într-o operațiune servește la adăugarea câtorva QSO-uri, nu la aducerea unui jurnal mare — pentru asta folosește ecranul Jurnale. Modul dezvoltator îți permite totuși să îl imporți, dacă ești sigur.';
	@override String get importAnyway => 'Importă oricum';
}

// Path: offline
class _Translations$offline$ro extends Translations$offline$en {
	_Translations$offline$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'Internet: OFFLINE';
	@override String get statusOnline => 'Internet: conectat';
	@override String get noRoute => 'Nu există nicio conexiune la rețea.';
	@override String get unreachable => 'Rețeaua funcționează, dar niciun server nu răspunde — adesea semn că o pagină de autentificare așteaptă într-un browser.';
	@override String get reachable => 'Toate serviciile răspund normal.';
	@override String get whatStops => 'Căutările, spoturile și fișierele de date sunt în pauză. Logarea și sincronizarea din apropiere continuă.';
	@override String get servicesTitle => 'Servicii';
	@override String get noServices => 'Niciun serviciu nu a raportat încă.';
	@override String lastSuccess({required Object when}) => 'A răspuns ultima dată cu ${when} în urmă';
	@override String get neverSucceeded => 'Nu a răspuns încă';
	@override String nextAttempt({required Object when}) => 'Următoarea încercare peste ${when}';
	@override String get nextAttemptNow => 'Urmează o nouă încercare';
	@override String get retry => 'Reîncearcă acum';
	@override String get retrying => 'Se încearcă…';
	@override String get retryReached => 'Din nou online.';
	@override String get retryUnreachable => 'Încă niciun răspuns.';
	@override String get retryNotAttempted => 'Nimic de trimis acum.';
	@override String get retryThrottled => 'Tocmai s-a încercat — mai așteaptă puțin.';
	@override String get retryDisabled => 'Sincronizarea este dezactivată, așa că nu există nimic cu care să se testeze conexiunea.';
	@override String get syncService => 'Sincronizare Ham2K LoFi';
	@override String get retryInFlight => 'Se încearcă deja — mai așteaptă puțin.';
}

// Path: exportSettings
class _Translations$exportSettings$ro extends Translations$exportSettings$en {
	_Translations$exportSettings$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'Setări de bază pentru toate exporturile, cu șabloane separate de nume de fișier și titlu pentru activitățile de referință și pentru alte activități. Fiecare tip de export poate avea propriile valori implicite sau setări personalizate.';
	@override String get referenceActivities => 'Activități de Referință';
	@override String get otherActivities => 'Alte Activități';
	@override String get adifFields => 'Câmpuri ADIF';
	@override String get loadFailed => 'Setările de export nu au putut fi încărcate.';
	@override String get retry => 'Reîncearcă';
	@override String get compactFileNamesDescriptionOn => 'Se folosesc nume de fișiere compacte, precum N0CALL@US-1234-20260715.adi.';
	@override String get compactFileNamesDescriptionOff => 'Se folosesc nume de fișiere descriptive, precum 2026-07-15 N0CALL at US-1234.adi.';
	@override String get includePrivateDataDescriptionOn => 'Se includ nume, adrese, e-mailuri, notițe și locații precise în fișierele ADIF.';
	@override String get includePrivateDataDescriptionOff => 'Se omit nume, adrese, e-mailuri și notițe; locațiile se limitează la grile de șase caractere.';
	@override String get includeLookupDataDescriptionOn => 'Se includ informații de la serviciile de căutare a indicativelor.';
	@override String get includeLookupDataDescriptionOff => 'Se omit informațiile de la serviciile de căutare a indicativelor; se păstrează valorile introduse manual.';
	@override String get customTemplatesDescriptionOn => 'Șabloanele tale personalizate sunt active și pot fi editate mai jos.';
	@override String get customTemplatesDescriptionOff => 'Șabloanele implicite sunt active. Șabloanele tale personalizate sunt păstrate pentru mai târziu.';
	@override String get type => 'Tip de export';
	@override String get defaults => 'Setări implicite';
	@override String get includeLookupData => 'Include datele de căutare';
	@override String get customTemplates => 'Șabloane personalizate';
	@override String get filenameTemplate => 'Șablon nume fișier';
	@override String get compactFilenameTemplate => 'Șablon nume fișier compact';
	@override String get titleTemplate => 'Șablon titlu';
	@override String get adifNotesTemplate => 'Notițe ADIF QSO';
	@override String get adifCommentTemplate => 'Comentarii ADIF QSO';
	@override String get adifQslMessageTemplate => 'Mesaj ADIF QSL';
	@override String get shared => 'Setările se aplică fiecărei extensii care folosește acest tip de export.';
}

// Path: templateEditor
class _Translations$templateEditor$ro extends Translations$templateEditor$en {
	_Translations$templateEditor$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'Previzualizare:';
	@override String get reset => 'Resetează';
	@override String get docs => 'Documentație Șabloane';
	@override String get preview => 'Previzualizare exemplu';
	@override String get reference => 'Referință șabloane';
	@override String get attributes => 'Atribute Disponibile';
	@override String get filters => 'Filtre';
	@override String get flowControl => 'Controlul Fluxului';
	@override String get unavailable => 'Previzualizarea nu este disponibilă până când extensiile nu sunt pregătite.';
	@override String get empty => '(rezultat gol)';
}

// Path: fileOpen
class _Translations$fileOpen$ro extends Translations$fileOpen$en {
	_Translations$fileOpen$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'Plasează fișierul aici';
	@override String chooseTitle({required Object filename}) => 'Deschide ${filename}';
	@override String cannotOpen({required Object filename}) => 'Nu se poate deschide ${filename}';
	@override String get cannotOpenDetail => 'Nu recunoaștem conținutul acestui fișier';
	@override String get installExtension => 'Instalează extensia';
	@override String get importKeyboardShortcuts => 'Importă ca set de scurtături de tastatură';
	@override String get importCwMessages => 'Importă ca set de mesaje CW';
	@override String get importVoiceMessages => 'Importă ca set de mesaje vocale';
	@override String get importTheme => 'Importă ca temă';
	@override String get importIntoLogs => 'Importă în Jurnale';
	@override String importInto({required Object name}) => 'Importă în ${name}';
	@override String get importAsOperation => 'Importă ca operațiune nouă';
	@override String importLayoutInto({required Object view}) => 'Importă ca aspect pentru ${view}';
	@override String get importChaseClaims => 'Importă în Vânătoare';
}

// Path: sharedOperations
class _Translations$sharedOperations$ro extends Translations$sharedOperations$en {
	_Translations$sharedOperations$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Te-ai alăturat unei operațiuni partajate';
	@override String joinedFor({required Object owner}) => 'Te-ai alăturat unei operațiuni partajate pentru ${owner}';
	@override String get asked => 'Ai cerut să te alături. Proprietarul sau un manager va decide';
	@override String askedTo({required Object title, required Object owner}) => 'Ai cerut să te alături operațiunii ${title}. ${owner} sau un manager va decide';
	@override String get unknownCode => 'Nicio operațiune partajată nu are acest cod de alăturare';
	@override String get removed => 'Acest dispozitiv a fost eliminat din acea operațiune';
	@override String get rateLimited => 'Prea multe încercări. Încearcă din nou mai târziu';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Prea multe încercări. Încearcă din nou peste ${count} minut',
		few: 'Prea multe încercări. Încearcă din nou peste ${count} minute',
		other: 'Prea multe încercări. Încearcă din nou peste ${count} de minute',
	);
	@override String get ownOperation => 'Aceasta este una dintre operațiunile tale';
	@override String get unexpected => 'Nu te-ai putut alătura: răspunsul nu a fost înțeles';
	@override String get noAccount => 'Activează sincronizarea în Setări pentru a te alătura unei operațiuni partajate';
	@override String failed({required Object error}) => 'Nu te-ai putut alătura: ${error}';
	@override String get unavailable => 'Nu s-a putut contacta serverul de sincronizare pentru alăturare';
	@override String get noNearby => 'Niciun dispozitiv din apropiere nu are acest cod de alăturare, iar serverul de sincronizare nu poate fi contactat';
	@override String request({required Object call}) => '${call} cere să se alăture';
	@override String requestTo({required Object call, required Object title}) => '${call} cere să se alăture operațiunii ${title}';
	@override String get requestOpen => 'Deschide';
	@override String joinedTo({required Object title}) => 'Te-ai alăturat operațiunii ${title}';
	@override String declinedFor({required Object owner}) => 'Cererea ta de a te alătura operațiunii partajate a lui ${owner} a fost refuzată';
	@override String get declined => 'Cererea ta de a te alătura unei operațiuni partajate a fost refuzată';
	@override String recoverFrom({required Object title, required Object device}) => 'Recuperezi ${title} de pe ${device}?';
	@override String recoverAnyFrom({required Object device}) => 'Recuperezi operațiunea ta partajată de pe ${device}?';
	@override String get recover => 'Recuperează';
	@override String get recoverLater => 'Nu acum';
	@override late final _Translations$sharedOperations$proposed$ro proposed = _Translations$sharedOperations$proposed$ro._(_root);
	@override late final _Translations$sharedOperations$ended$ro ended = _Translations$sharedOperations$ended$ro._(_root);
	@override String get noAnswer => 'Dispozitivul din apropiere cu acest cod de alăturare nu a răspuns. Încearcă din nou';
	@override late final _Translations$sharedOperations$refused$ro refused = _Translations$sharedOperations$refused$ro._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$ro extends Translations$diagInfo$en {
	_Translations$diagInfo$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Informații de Diagnosticare';
	@override String get gathering => 'Se colectează informațiile de diagnosticare…';
	@override String get copy => 'Copiază';
	@override String get copied => 'Informațiile de diagnosticare au fost copiate în clipboard';
	@override String get send => 'Trimite la server';
	@override String get sent => 'Trimis. Mulțumim!';
	@override String get notSent => 'Acest build nu poate trimite rapoarte. Copiază textul și trimite-ni-l pe altă cale';
	@override String get sendFailed => 'Nu s-a putut trimite. Copiază textul și trimite-ni-l pe altă cale';
	@override String get offline => 'Ești offline. Copiază textul și trimite-ni-l pe altă cale';
	@override String get copyFailed => 'Nu s-a putut copia. Selectează textul și copiază-l manual';
}

// Path: wrapped
class _Translations$wrapped$ro extends Translations$wrapped$en {
	_Translations$wrapped$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get close => 'Închide Wrapped';
	@override String get previous => 'Slide-ul anterior';
	@override String get next => 'Slide-ul următor';
	@override String shareMessage({required Object year}) => 'Anul meu ${year} în eter, cu Ham2K Power Logger #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'Nu s-a putut partaja slide-ul. Încearcă din nou.';
	@override String saveFailed({required Object error}) => 'Nu s-a putut salva slide-ul: ${error}';
	@override String get copyFailed => 'Clipboard-ul nu a acceptat imaginea. Încearcă din nou.';
	@override late final _Translations$wrapped$footer$ro footer = _Translations$wrapped$footer$ro._(_root);
	@override late final _Translations$wrapped$intro$ro intro = _Translations$wrapped$intro$ro._(_root);
	@override late final _Translations$wrapped$totals$ro totals = _Translations$wrapped$totals$ro._(_root);
	@override late final _Translations$wrapped$bandsModes$ro bandsModes = _Translations$wrapped$bandsModes$ro._(_root);
	@override late final _Translations$wrapped$activations$ro activations = _Translations$wrapped$activations$ro._(_root);
	@override late final _Translations$wrapped$hunting$ro hunting = _Translations$wrapped$hunting$ro._(_root);
	@override String programRefs({required Object unit, required Object program}) => '${unit} ${program}';
	@override late final _Translations$wrapped$programs$ro programs = _Translations$wrapped$programs$ro._(_root);
	@override late final _Translations$wrapped$people$ro people = _Translations$wrapped$people$ro._(_root);
	@override late final _Translations$wrapped$dxcc$ro dxcc = _Translations$wrapped$dxcc$ro._(_root);
	@override late final _Translations$wrapped$map$ro map = _Translations$wrapped$map$ro._(_root);
	@override late final _Translations$wrapped$distance$ro distance = _Translations$wrapped$distance$ro._(_root);
	@override late final _Translations$wrapped$time$ro time = _Translations$wrapped$time$ro._(_root);
	@override late final _Translations$wrapped$endings$ro endings = _Translations$wrapped$endings$ro._(_root);
	@override late final _Translations$wrapped$support$ro support = _Translations$wrapped$support$ro._(_root);
	@override late final _Translations$wrapped$notice$ro notice = _Translations$wrapped$notice$ro._(_root);
	@override late final _Translations$wrapped$settingsRow$ro settingsRow = _Translations$wrapped$settingsRow$ro._(_root);
}

// Path: common.list
class _Translations$common$list$ro extends Translations$common$list$en {
	_Translations$common$list$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} și ${second}';
	@override String more({required Object first, required Object rest}) => '${first}, ${rest}';
}

// Path: home.nav
class _Translations$home$nav$ro extends Translations$home$nav$en {
	_Translations$home$nav$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Operațiuni';
	@override String get chase => 'Vânătoare';
	@override String get logs => 'Jurnale';
	@override String get maps => 'Hărți';
	@override String get settings => 'Setări';
}

// Path: home.panels
class _Translations$home$panels$ro extends Translations$home$panels$en {
	_Translations$home$panels$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Listă de Operațiuni';
	@override String get operationsDescription => 'Operațiunile tale, cele mai recente primele.';
	@override String get version => 'Versiunea Curentă';
	@override String get versionDescription => 'Sigla Ham2K, numele acestei aplicații și build-ul pe care îl rulezi.';
}

// Path: home.logs
class _Translations$home$logs$ro extends Translations$home$logs$en {
	_Translations$home$logs$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jurnale';
	@override String get titleFor => 'Jurnale pentru';
	@override String get emptyCallsigns => 'Niciun QSO logat încă';
	@override String emptyQsos({required Object call}) => 'Niciun QSO pentru ${call}';
	@override String get mapNoSelection => 'Selectează un QSO pentru a-l vedea pe hartă';
	@override String get searchHint => 'Caută indicativ sau nume';
	@override String get noSearchMatches => 'Niciun QSO nu corespunde căutării tale';
	@override String get readFailed => 'Acest jurnal nu a putut fi citit';
	@override String get refreshFailed => 'Acest jurnal nu a putut fi actualizat, așa că apare așa cum a fost citit ultima dată';
	@override String get exportStale => 'Acest jurnal nu a putut fi actualizat, iar un export ar omite ce s-a schimbat de atunci';
	@override late final _Translations$home$logs$unreadable$ro unreadable = _Translations$home$logs$unreadable$ro._(_root);
	@override String get titleAll => 'Toate Jurnalele';
	@override String get allCallsigns => 'Toate indicativele';
	@override String get noOperation => 'Nu face parte dintr-o operațiune';
	@override String get unsavedTitle => 'Modificări nesalvate';
	@override String get unsavedBody => 'Acest QSO are modificări pe care nu le-ai salvat.';
	@override String get pendingDeleteBody => 'Acest QSO este marcat pentru ștergere.';
	@override String get editGone => 'Nesalvat: acest QSO nu mai este în acest jurnal.';
	@override String get discard => 'Renunță';
	@override late final _Translations$home$logs$sheet$ro sheet = _Translations$home$logs$sheet$ro._(_root);
	@override late final _Translations$home$logs$groupBy$ro groupBy = _Translations$home$logs$groupBy$ro._(_root);
	@override late final _Translations$home$logs$period$ro period = _Translations$home$logs$period$ro._(_root);
	@override late final _Translations$home$logs$periodTitle$ro periodTitle = _Translations$home$logs$periodTitle$ro._(_root);
	@override late final _Translations$home$logs$columns$ro columns = _Translations$home$logs$columns$ro._(_root);
	@override late final _Translations$home$logs$imports$ro imports = _Translations$home$logs$imports$ro._(_root);
	@override late final _Translations$home$logs$qsl$ro qsl = _Translations$home$logs$qsl$ro._(_root);
	@override late final _Translations$home$logs$panels$ro panels = _Translations$home$logs$panels$ro._(_root);
	@override late final _Translations$home$logs$import$ro import = _Translations$home$logs$import$ro._(_root);
	@override late final _Translations$home$logs$review$ro review = _Translations$home$logs$review$ro._(_root);
}

// Path: chase.station
class _Translations$chase$station$ro extends Translations$chase$station$en {
	_Translations$chase$station$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stația de Vânătoare';
	@override String get stationLabel => 'Stație: ';
	@override String get operatorLabel => 'Op: ';
	@override String get noLocation => 'Fără locație';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$ro extends Translations$chase$periodInline$en {
	_Translations$chase$periodInline$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get today => 'astăzi';
	@override String get thisWeek => 'săptămâna aceasta';
	@override String get last14Days => 'în ultimele 14 zile';
	@override String get thisMonth => 'luna aceasta';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$ro extends Translations$chase$periodStats$en {
	_Translations$chase$periodStats$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get today => 'Statistici pentru astăzi';
	@override String get thisWeek => 'Statistici pentru săptămâna aceasta';
	@override String get last14Days => 'Statistici pentru ultimele 14 zile';
	@override String get thisMonth => 'Statistici pentru luna aceasta';
}

// Path: chase.period
class _Translations$chase$period$ro extends Translations$chase$period$en {
	_Translations$chase$period$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get today => 'Astăzi';
	@override String get thisWeek => 'Săptămâna Aceasta';
	@override String get last14Days => 'Ultimele 14 Zile';
	@override String get thisMonth => 'Luna Aceasta';
}

// Path: chase.goals
class _Translations$chase$goals$ro extends Translations$chase$goals$en {
	_Translations$chase$goals$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Obiective de Vânătoare';
	@override String remove({required Object name}) => 'Nu mai vâna ${name}';
	@override String get extensionsTitle => 'Mai multe programe de vânătoare';
	@override String setSetting({required Object label}) => 'Setează ${label}';
	@override String settingTitle({required Object program, required Object label}) => '${program} ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} nu este o grilă validă';
}

// Path: chase.panels
class _Translations$chase$panels$ro extends Translations$chase$panels$en {
	_Translations$chase$panels$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSO-uri';
	@override String get loggingDescription => 'Controalele de logare deasupra QSO-urilor vânate în perioada respectivă.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Indicativul care se logează sau statisticile perioadei.';
	@override String get spots => 'Spoturi';
	@override String get spotsDescription => 'Stații spotate în eter, gata de vânat.';
	@override String get map => 'Hartă';
	@override String get mapDescription => 'QSO-urile perioadei și stația care se logează.';
}

// Path: chase.claims
class _Translations$chase$claims$ro extends Translations$chase$claims$en {
	_Translations$chase$claims$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get checking => 'Se verifică QSO-urile pentru vânătoare';
	@override String rebuilding({required Object program}) => 'Se verifică jurnalul pentru ${program}';
	@override String progress({required Object done, required Object total}) => '${done} din ${total} QSO-uri';
}

// Path: chase.notice
class _Translations$chase$notice$ro extends Translations$chase$notice$en {
	_Translations$chase$notice$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => '${program} nou';
	@override String newRefGuess({required Object program}) => 'Probabil ${program} nou';
	@override String newBand({required Object program}) => 'Bandă nouă ${program}';
	@override String newBandGuess({required Object program}) => 'Probabil bandă nouă ${program}';
	@override String newMode({required Object program}) => 'Mod nou ${program}';
	@override String newModeGuess({required Object program}) => 'Probabil mod nou ${program}';
	@override String unconfirmed({required Object program}) => '${program} neconfirmat';
	@override String programGuess({required Object notice}) => 'Probabil ${notice}';
}

// Path: chase.alerts
class _Translations$chase$alerts$ro extends Translations$chase$alerts$en {
	_Translations$chase$alerts$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alerte';
	@override String get newRef => 'Referință nouă';
	@override String get newBand => 'Bandă nouă';
	@override String get newMode => 'Mod nou';
	@override String get unconfirmed => 'Neconfirmat';
}

// Path: chase.imports
class _Translations$chase$imports$ro extends Translations$chase$imports$en {
	_Translations$chase$imports$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => 'Importă ${label}';
	@override String pickTitle({required Object file}) => 'Importă ${file} ca';
	@override String done({required Object count, required Object program, required Object file}) => 'S-au importat ${count} intrări ${program} din ${file}';
	@override String doneSkipped({required Object count, required Object program, required Object file, required Object skipped}) => 'S-au importat ${count} intrări ${program} din ${file}, s-au omis ${skipped} care nu au putut fi citite';
	@override String nothing({required Object file, required Object program}) => '${file} nu conține nimic ce ${program} poate importa';
	@override String failed({required Object program, required Object file}) => '${program} nu a putut citi ${file}';
	@override String unreadable({required Object program, required Object skipped, required Object file}) => '${program} nu a putut citi niciuna dintre cele ${skipped} înregistrări din ${file}';
	@override String noProgram({required Object file}) => 'Niciun program de vânătoare nu importă ${file}';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$ro extends Translations$dialogs$lookupDespiteAssistance$en {
	_Translations$dialogs$lookupDespiteAssistance$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cauți online?';
	@override String get body => 'Asistența este dezactivată pentru această operațiune. Căutarea tuturor QSO-urilor va folosi servicii online precum QRZ doar de această dată.';
	@override String bodyRules({required Object rules}) => 'Asistența este dezactivată pentru această operațiune, pentru a respecta regulile ${rules}. Căutarea tuturor QSO-urilor va folosi servicii online precum QRZ doar de această dată.';
	@override String get action => 'Caută Online';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$ro extends Translations$dialogs$callChange$en {
	_Translations$dialogs$callChange$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => 'Indicativ invalid: ${call}';
	@override String invalidCallsigns({required Object calls}) => 'Indicative invalide: ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => 'Până acum a operat ${previous}. ${typed} va fi înregistrat pentru contactele noi.';
	@override String operatorNoneSoFar({required Object typed}) => 'Niciun operator înregistrat până acum. ${typed} va fi înregistrat pentru contactele noi.';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'Această operațiune are deja contacte făcute de ${calls}. ${typed} va fi înregistrat doar pentru cele noi.';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Înregistrează ${typed} și ca operator al contactului deja logat',
		few: 'Înregistrează ${typed} și ca operator al tuturor celor ${count} contacte deja logate',
		other: 'Înregistrează ${typed} și ca operator al tuturor celor ${count} de contacte deja logate',
	);
	@override String get operatorSeveralStations => 'Când folosești mai multe stații în eter, operatorii separați nu sunt suportați';
	@override String get contactsUnreadable => 'Contactele acestei operațiuni nu au putut fi citite, așa că schimbarea unui indicativ aici nu va oferi actualizarea lor';
	@override String restampFailed({required Object error}) => 'Contactele deja logate nu au putut fi actualizate, așa că nu s-a făcut nicio modificare: ${error}';
	@override String restampShortfall({required Object written, required Object planned}) => '${written} din ${planned} contacte au fost actualizate — restul nu mai sunt în această operațiune';
}

// Path: operation.tabs
class _Translations$operation$tabs$ro extends Translations$operation$tabs$en {
	_Translations$operation$tabs$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSO-uri';
	@override String get info => 'INFO';
	@override String get spots => 'SPOTURI';
	@override String get map => 'HARTĂ';
	@override String get qsosPlain => 'QSO-uri';
	@override String get clock => 'Ceas';
	@override String get weather => 'Vreme';
	@override String get website => 'Site Web';
	@override String get remoteScreen => 'Ecran la Distanță';
	@override String get solar => 'Solar';
	@override String get radio => 'Radio';
	@override String get summaries => 'Rezumate Operațiune';
}

// Path: operation.positions
class _Translations$operation$positions$ro extends Translations$operation$positions$en {
	_Translations$operation$positions$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'Nicio altă poziție de operare nu partajează încă această operațiune.';
	@override String positionLabel({required Object number}) => 'Poz: ${number}';
	@override String operatorLabel({required Object call}) => 'Op: ${call}';
	@override String get unnamedPosition => 'Altă poziție';
	@override String get thisDevice => 'Poziția noastră de operare';
	@override String get nameIn => ' în ';
	@override String get panelTitle => 'Poziții';
	@override String get panelDescription => 'Ce logează chiar acum fiecare poziție de operare care partajează această operațiune.';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$ro extends Translations$operation$lifecycle$en {
	_Translations$operation$lifecycle$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get paused => 'În pauză';
	@override String pausedFor({required Object time}) => 'În pauză de ${time}';
	@override String get completed => 'Operațiune Încheiată';
	@override String get start => 'Marchează începutul';
	@override String get pause => 'Pauză';
	@override String get continueOperation => 'Continuă';
	@override String get restart => 'Reîncepe';
	@override String get exports => 'Exporturi';
	@override String get end => 'Încheie operațiunea';
	@override String get moveFailed => 'Nu s-a putut schimba starea operațiunii';
	@override String get started => 'Începută';
	@override String get restarted => 'Reîncepută';
	@override String restartedAfter({required Object name, required Object time}) => '${name} după ${time}';
	@override String get finished => 'Încheiată';
	@override String finishedWith({required Object name, required Object qsos, required Object time}) => '${name}, cu ${qsos} în ${time}';
	@override String lastExportAgo({required Object time}) => 'Ultimul export\n${time}';
	@override String lastExportOn({required Object date}) => 'Ultimul export pe\n${date}';
	@override String get justNow => 'chiar acum';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} minut în urmă',
		few: '${count} minute în urmă',
		other: '${count} de minute în urmă',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} oră în urmă',
		few: '${count} ore în urmă',
		other: '${count} de ore în urmă',
	);
}

// Path: operation.menu
class _Translations$operation$menu$ro extends Translations$operation$menu$en {
	_Translations$operation$menu$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'Afișează câmpurile RST';
	@override String get showStateField => 'Afișează câmpul Stat';
	@override String get showGridField => 'Afișează câmpul Grilă';
	@override String get showOptionalFields => 'Afișează câmpurile de logare opționale';
	@override String get includeOurExchange => 'Include schimbul nostru în câmpurile de logare';
	@override String get showDeletedQsos => 'Afișează QSO-uri șterse';
	@override String get showDeletedOps => 'Afișează operațiuni șterse';
	@override String get showQsoNumbers => 'Afișează Numerele QSO';
	@override String get lookupAllQsos => 'Căutare în toate QSO-urile';
	@override String get loggingSettingsTitle => 'Setări de Logare';
	@override String get actionsSection => 'Acțiuni';
}

// Path: operation.layout
class _Translations$operation$layout$ro extends Translations$operation$layout$en {
	_Translations$operation$layout$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Adaugă un Panou';
	@override String get availableSection => 'Panouri disponibile';
	@override String panelSettings({required Object panel}) => 'Setări ${panel}';
	@override String get panelSettingsAction => 'Setări Panou';
	@override String get panelImportFile => 'Importă din Fișier…';
	@override String get panelExportFile => 'Exportă în Fișier…';
	@override String panelFileSaved({required Object location}) => 'Salvat în ${location}';
	@override String panelFileFailed({required Object error}) => 'Nu s-a putut salva fișierul: ${error}';
	@override String panelFileUnreadable({required Object error}) => 'Nu s-a putut citi fișierul: ${error}';
	@override String panelImportFailed({required Object panel}) => '${panel} nu a putut prelua fișierul';
	@override String panelMenuFailed({required Object panel, required Object entry}) => '${panel} nu a putut executa ${entry}';
	@override String panelSettingsFailed({required Object panel}) => '${panel} nu și-a putut păstra setările';
	@override String get viewName => 'Vizualizare Operațiune';
	@override String get viewOptions => 'Opțiuni de aspect ale vizualizării';
	@override String get viewTitleBuiltIn => 'Această vizualizare este integrată în aplicație, la fel și numele ei';
	@override String get resetOptions => 'Restabilește Valorile Implicite';
	@override String get removePane => 'Elimină';
	@override String resetPaneConfirm({required Object panel}) => 'Restabilești ${panel} la valorile implicite?';
	@override String get resetPaneConfirmBody => 'Titlul, antetul și dimensiunea revin la valorile implicite. Restul aspectului rămâne neschimbat.';
	@override String get resetViewConfirm => 'Restabilești aspectul implicit al acestei vizualizări?';
	@override String get resetViewConfirmBody => 'Panourile revin la aranjamentul implicit, iar opțiunile vizualizării și ale fiecărui panou revin la valorile implicite.';
	@override String paneOptionsTitle({required Object panel}) => 'Setări de Aspect ${panel}';
	@override String get paneTitle => 'Titlu';
	@override String get paneShowHeader => 'Afișează antetul';
	@override String get paneShowHeaderTabset => 'Afișat mereu cât timp acest panou face parte dintr-un grup — antetul este calea către celelalte';
	@override String get paneInherit => 'La fel ca aplicația';
	@override String get searchHint => 'Caută panouri';
	@override String get noPanelsMatch => 'Niciun panou nu corespunde căutării.';
	@override String get nothingToAdd => 'Această vizualizare are deja toate panourile posibile';
	@override String addPanel({required Object panel}) => 'Adaugă ${panel}';
	@override String showPreview({required Object panel}) => 'Previzualizează ${panel}';
	@override String missingExtension({required Object name}) => 'Extensia „${name}” lipsește';
	@override String get missingExtensionEnable => 'Activează';
	@override String get missingExtensionInstall => 'Instalează…';
	@override String get missingExtensionWontRun => 'Această versiune nu va rula. Actualizeaz-o în Setări › Extensii.';
	@override String get missingExtensionUnavailable => 'Nu este disponibilă în această aplicație';
	@override String get missingExtensionNotInCatalog => 'Nu este în catalog';
	@override String get missingExtensionCatalogUnreachable => 'Nu s-a putut accesa catalogul. Încearcă din nou';
	@override String get missingExtensionFailed => 'N-a mers. Încearcă din nou';
	@override String get previewUnavailable => 'Imaginea de previzualizare a acestui panou nu a putut fi afișată.';
	@override String get nestedPaneTitle => 'Mai multe';
	@override late final _Translations$operation$layout$layouts$ro layouts = _Translations$operation$layout$layouts$ro._(_root);
	@override String get editLayout => 'Editează Aspectul';
	@override String get editingLayout => 'Editare Aspect';
	@override String get editingLayoutShort => 'Editare';
	@override String get revertLayout => 'Renunță la modificările de aspect';
	@override String get done => 'Finalizat';
	@override String get layoutUnreadableTitle => 'Aspectul nu a putut fi citit';
	@override String get layoutUnreadableBody => 'Aspectul salvat nu a putut fi citit, așa că se afișează aranjamentul implicit. Originalul nu va fi suprascris până nu alegi să-l păstrezi pe acesta.';
	@override String get layoutUnreadableAction => 'Folosește acest aspect';
	@override String panelRenderFailed({required Object panel}) => '${panel} nu a putut fi afișat';
	@override String panelOverCharacters({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: a trimis mai mult de ${max} caractere';
	@override String panelOverElements({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: grafica lui are mai mult de ${max} elemente';
	@override String panelOverDepth({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: grafica lui are mai mult de ${max} niveluri de imbricare';
	@override String panelNotArtwork({required Object panel}) => '${panel} nu a putut fi afișat: grafica lui nu este de sine stătătoare';
	@override String panelOverLayers({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: scena lui are mai mult de ${max} straturi';
	@override String panelOverControls({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: scena lui are mai mult de ${max} controale';
	@override String panelOverItems({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: o parte a scenei lui are mai mult de ${max} intrări';
	@override String panelOverStringLength({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: un text din scenă depășește ${max} caractere';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: aspectul lui are mai mult de ${max} niveluri de imbricare';
	@override String get panelRenderRetry => 'Încearcă din nou';
	@override String get panelActionFailed => 'Acțiunea panoului a eșuat. Încearcă din nou.';
	@override late final _Translations$operation$layout$panels$ro panels = _Translations$operation$layout$panels$ro._(_root);
	@override String get htmlPanelUnsupported => 'Acest panou necesită o vizualizare web, pe care această platformă nu o oferă';
	@override String get htmlPanelUnsupportedOnWeb => 'Acest panou necesită un mediu izolat pe care versiunea web nu îl poate oferi';
}

// Path: operation.export
class _Translations$operation$export$ro extends Translations$operation$export$en {
	_Translations$operation$export$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exporturi Operațiune';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Exporturi Operațiune: ${n} QSO',
		few: 'Exporturi Operațiune: ${n} QSO-uri',
		other: 'Exporturi Operațiune: ${n} de QSO-uri',
	);
	@override String get logTitle => 'Exporturi Jurnal';
	@override String get chaseTitle => 'Exporturi Vânătoare';
	@override String get filesTitle => 'Exporturi Fișiere';
	@override String get cloudSync => 'Sincronizare Ham2K Cloud';
	@override String get syncNow => 'Sincronizează Acum';
	@override String get syncOff => 'Sincronizarea este dezactivată';
	@override String syncFailed({required Object error}) => 'Sincronizarea a eșuat: ${error}';
	@override String get syncNotRun => 'Sincronizarea nu a rulat. Verifică Sincronizare Ham2K Cloud în Setări.';
	@override String get syncedOperation => 'Operațiunea este sincronizată';
	@override String get unsyncedOperation => 'Operațiunea are modificări nesincronizate';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO în această operațiune',
		few: '${n} QSO-uri în această operațiune',
		other: '${n} de QSO-uri în această operațiune',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO de exportat',
		few: '${n} QSO-uri de exportat',
		other: '${n} de QSO-uri de exportat',
	);
	@override String get progressTitle => 'Se exportă';
	@override String progressCount({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${done} din ${n} QSO',
		few: '${done} din ${n} QSO-uri',
		other: '${done} din ${n} de QSO-uri',
	);
	@override String qsosSynced({required Object total}) => 'Toate cele ${total} QSO-uri sunt sincronizate';
	@override String qsosPending({required Object pending, required Object total}) => '${pending} din ${total} QSO-uri așteaptă sincronizarea';
	@override String eventsSynced({required Object total}) => '${total} marcaje de eveniment sincronizate';
	@override String eventsPending({required Object pending, required Object total}) => '${pending} din ${total} marcaje de eveniment în așteptare';
	@override String get loading => 'Se încarcă opțiunile de export…';
	@override String get noOptions => 'Niciun format de export disponibil (mediul de rulare al extensiilor încă pornește?)';
	@override String get nothingLogged => 'Nimic de exportat încă — această operațiune nu are QSO-uri.';
	@override String get share => 'Partajează';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Salvează ${n} fișier',
		few: 'Salvează ${n} fișiere',
		other: 'Salvează ${n} de fișiere',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Partajează ${n} fișier',
		few: 'Partajează ${n} fișiere',
		other: 'Partajează ${n} de fișiere',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Exportă ${n} fișier',
		few: 'Exportă ${n} fișiere',
		other: 'Exportă ${n} de fișiere',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Descarcă ${n} fișier',
		few: 'Descarcă ${n} fișiere',
		other: 'Descarcă ${n} de fișiere',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Salvează ${n} fișier combinat',
		few: 'Salvează ${n} fișiere combinate',
		other: 'Salvează ${n} de fișiere combinate',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Salvează ${n} fișier',
		few: 'Salvează toate cele ${n} fișiere',
		other: 'Salvează toate cele ${n} de fișiere',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Partajează ${n} fișier combinat',
		few: 'Partajează ${n} fișiere combinate',
		other: 'Partajează ${n} de fișiere combinate',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Partajează ${n} fișier',
		few: 'Partajează toate cele ${n} fișiere',
		other: 'Partajează toate cele ${n} de fișiere',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Exportă ${n} fișier combinat',
		few: 'Exportă ${n} fișiere combinate',
		other: 'Exportă ${n} de fișiere combinate',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Exportă ${n} fișier',
		few: 'Exportă toate cele ${n} fișiere',
		other: 'Exportă toate cele ${n} de fișiere',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Descarcă ${n} fișier combinat',
		few: 'Descarcă ${n} fișiere combinate',
		other: 'Descarcă ${n} de fișiere combinate',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Descarcă ${n} fișier',
		few: 'Descarcă toate cele ${n} fișiere',
		other: 'Descarcă toate cele ${n} de fișiere',
	);
	@override String saveOne({required Object name}) => 'Salvează ${name}';
	@override String shareOne({required Object name}) => 'Partajează ${name}';
	@override String exportOne({required Object name}) => 'Exportă ${name}';
	@override String downloadOne({required Object name}) => 'Descarcă ${name}';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Trimite ${n} fișier în Stash',
		few: 'Trimite ${n} fișiere în Stash',
		other: 'Trimite ${n} de fișiere în Stash',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Trimite ${n} fișier combinat în Stash',
		few: 'Trimite ${n} fișiere combinate în Stash',
		other: 'Trimite ${n} de fișiere combinate în Stash',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Trimite ${n} fișier în Stash',
		few: 'Trimite toate cele ${n} fișiere în Stash',
		other: 'Trimite toate cele ${n} de fișiere în Stash',
	);
	@override String get settingsButton => 'Setări de export';
	@override String get settingsTitle => 'Setări de Export';
	@override late final _Translations$operation$export$compactFileNames$ro compactFileNames = _Translations$operation$export$compactFileNames$ro._(_root);
	@override late final _Translations$operation$export$includePrivateData$ro includePrivateData = _Translations$operation$export$includePrivateData$ro._(_root);
	@override String get resultTitle => 'Export finalizat';
	@override String get resultFailedTitle => 'Exportul a eșuat';
	@override String get resultPartialTitle => 'Export incomplet';
	@override String get replaceTitle => 'Înlocuiești fișierele existente?';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${names} există deja în acest dosar. Îl înlocuiești?',
		few: '${count} dintre aceste fișiere există deja în acest dosar: ${names}. Le înlocuiești?',
		other: '${count} dintre aceste fișiere există deja în acest dosar: ${names}. Le înlocuiești?',
	);
	@override String get replaceConfirm => 'Înlocuiește';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Acest fișier nu a putut fi creat:',
		few: 'Aceste fișiere nu au putut fi create:',
		other: 'Aceste fișiere nu au putut fi create:',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} fișier exportat în ${path}',
		few: '${n} fișiere exportate în ${path}',
		other: '${n} de fișiere exportate în ${path}',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} fișier exportat: ${path}',
		few: '${n} fișiere exportate: ${path}',
		other: '${n} de fișiere exportate: ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} fișier partajat',
		few: '${n} fișiere partajate',
		other: '${n} de fișiere partajate',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} fișier descărcat',
		few: '${n} fișiere descărcate',
		other: '${n} de fișiere descărcate',
	);
	@override String exportFailed({required Object error}) => 'Exportul a eșuat: ${error}';
	@override late final _Translations$operation$export$stash$ro stash = _Translations$operation$export$stash$ro._(_root);
	@override late final _Translations$operation$export$push$ro push = _Translations$operation$export$push$ro._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$ro extends Translations$operation$spots$en {
	_Translations$operation$spots$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Niciun spot nu corespunde filtrelor tale';
	@override String get disabledNoLocal => 'Spoturi dezactivate pentru această operațiune, fără intrări manuale';
	@override String get disabledLocalOff => 'Spoturi dezactivate pentru această operațiune, activează spoturile locale în Setări › Spotare';
	@override String error({required Object error}) => 'Nu s-au putut încărca spoturile: ${error}';
	@override String get unknownBand => 'Altele';
	@override String get auto => 'Automat';
	@override String autoValue({required Object value}) => 'Automat (acum ${value})';
	@override String valueAuto({required Object value}) => '${value} (Auto)';
	@override String get any => 'Oricare';
	@override String get allBands => 'Toate Benzile';
	@override String get allModes => 'Toate Modurile';
	@override String get phoneAndCw => 'Fonie și CW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} spot',
		few: '${count} spoturi',
		other: '${count} de spoturi',
	);
	@override String spotsCountFiltered({required Object count, required Object total}) => 'Se afișează ${count} din ${total} spoturi';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Actualizează pentru a vedea ${count} modificare',
		few: 'Actualizează pentru a vedea ${count} modificări',
		other: 'Actualizează pentru a vedea ${count} de modificări',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} minute';
	@override String get callsOfNote => 'Indicative Notabile';
	@override String get yourSpots => 'Spoturile Tale';
	@override String get picks => 'Recomandările Asistenților';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} spot ascuns de ${names}',
		few: '${count} spoturi ascunse de ${names}',
		other: '${count} de spoturi ascunse de ${names}',
	);
	@override String get showHidden => 'Afișează';
	@override String get hideHidden => 'Ascunde';
	@override String get allSpots => 'Toate Spoturile';
	@override late final _Translations$operation$spots$continents$ro continents = _Translations$operation$spots$continents$ro._(_root);
	@override late final _Translations$operation$spots$filters$ro filters = _Translations$operation$spots$filters$ro._(_root);
	@override String get unavailableTitle => 'Spoturi indisponibile';
	@override String unavailableText({required Object sources}) => '${sources} nu a răspuns.';
	@override String get failedTitle => 'Eroare la sursa de spoturi';
	@override String failedText({required Object sources}) => '${sources} a returnat o eroare.';
	@override String get slideLogIt => 'Loghează';
	@override String get slideIgnore => 'Ignoră';
	@override String get slideRestore => 'Restaurează';
	@override late final _Translations$operation$spots$logConflict$ro logConflict = _Translations$operation$spots$logConflict$ro._(_root);
}

// Path: operation.import
class _Translations$operation$import$ro extends Translations$operation$import$en {
	_Translations$operation$import$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => 'Integrări';
	@override String integrationSettingsButton({required Object title}) => 'Setări ${title}';
	@override String get manageIntegrationExtensions => 'Gestionează extensiile tale de integrare…';
	@override String get importAdifAction => 'Importă QSO-uri din ADIF';
	@override String get protocolStatusReceiving => 'Se primesc date';
	@override String get protocolStatusNoData => 'Nu s-au primit date recent';
	@override String protocolBindError({required Object error}) => 'Nu s-a putut porni ascultarea: ${error}';
	@override String get protocolPortShared => 'Port folosit de altă aplicație';
	@override String captureFailed({required Object error}) => 'QSO-urile primite nu au putut fi salvate și se reîncearcă: ${error}';
	@override String listenFor({required Object program}) => 'Ascultă ${program}';
	@override String listenerOffer({required Object program}) => 'Instalează extensia sa pentru a captura QSO-urile pe care le loghează ${program}';
	@override String get heardSectionTitle => 'Se ascultă QSO-uri';
	@override String get senderThisComputer => 'Acest calculator';
	@override String get senderNetwork => 'Rețeaua';
	@override String get senderNothingHeard => 'Nimic încă';
	@override String senderComputer({required Object name, required Object address}) => '${name} (${address})';
	@override String get thisDeviceNoAddress => '(acest calculator nu este în nicio rețea)';
	@override String senderApps({required Object apps, required Object address}) => '${apps} pe ${address}';
	@override String senderAppsThisComputer({required Object apps}) => '${apps} pe acest calculator';
	@override String senderAppsNetwork({required Object apps}) => '${apps} în rețea';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} QSO adăugat',
		few: '${count} QSO-uri adăugate',
		other: '${count} de QSO-uri adăugate',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} QSO în așteptare',
		few: '${count} QSO-uri în așteptare',
		other: '${count} de QSO-uri în așteptare',
	);
	@override String get senderAddToOperation => 'Adaugă la operațiune';
	@override String get senderAddToChasing => 'Adaugă la Vânătoare';
	@override String get senderStopAdding => 'Nu mai adăuga';
	@override String stationMismatch({required Object call}) => 'Logat ca ${call}, nu ca stația acestei operațiuni';
	@override String stationMismatchChasing({required Object call}) => 'Logat ca ${call}, nu ca stația de vânătoare';
	@override String get discardAction => 'Renunță';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} QSO nou de la ${programs}',
		few: '${count} QSO-uri noi de la ${programs}',
		other: '${count} de QSO-uri noi de la ${programs}',
	);
	@override String get gapDialogTitle => 'Incluzi capturile anterioare?';
	@override String gapDialogBody({required Object count}) => 'Încă ${count} QSO-uri au fost capturate mai devreme, înaintea unei întreruperi în date. Le incluzi și pe ele?';
	@override String get gapDialogRecentOnly => 'Doar cele recente';
	@override String gapDialogIncludeAll({required Object count}) => 'Include toate cele ${count}';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$ro extends Translations$map$outlineIssue$en {
	_Translations$map$outlineIssue$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get link => 'Probleme?';
	@override String get title => 'Raportează o problemă de contur';
	@override String get reference => 'Ce contur';
	@override String get severity => 'Cât de grav este?';
	@override String get minor => 'Detaliu minor';
	@override String get major => 'Problemă serioasă';
	@override String get explanation => 'Ce este greșit?';
	@override String get explanationHint => 'Ce greșește conturul și unde';
	@override String get send => 'Trimite';
	@override String get sending => 'Se trimite raportul — mulțumim';
	@override String get copy => 'Copiază raportul';
	@override String get notSent => 'Nu s-a putut trimite raportul';
	@override String get copied => 'Raport copiat';
	@override String get notCopied => 'Nu s-a putut copia raportul';
}

// Path: map.postcard
class _Translations$map$postcard$ro extends Translations$map$postcard$en {
	_Translations$map$postcard$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get button => 'Carte Poștală a Operațiunii';
	@override String title({required Object title}) => 'Carte poștală pentru ${title}';
	@override String get portrait => 'Portret';
	@override String get landscape => 'Peisaj';
	@override String get square => 'Pătrat';
	@override String get save => 'Salvează…';
	@override String get download => 'Descarcă';
	@override String get share => 'Partajează';
	@override String get copy => 'Copiază';
	@override String get copied => 'Copiat în clipboard';
	@override String saved({required Object path}) => 'Salvat în ${path}';
	@override String downloaded({required Object name}) => '${name} descărcat';
	@override String savedMany({required Object count, required Object path}) => '${count} imagini salvate în ${path}';
	@override String savedFiles({required Object names}) => 'Salvat: ${names}';
	@override String savePartial({required Object error, required Object names}) => '${error} — ${names} fuseseră deja salvate';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${error} — prima pagină fusese deja salvată',
		few: '${error} — primele ${count} pagini fuseseră deja salvate',
		other: '${error} — primele ${count} de pagini fuseseră deja salvate',
	);
	@override String get saveToPhotos => 'Salvează în Poze';
	@override String get saveToGallery => 'Salvează în Galerie';
	@override String get saveToFiles => 'Salvează în Fișiere…';
	@override String get savedToPhotos => 'Salvat în Poze';
	@override String savedManyToPhotos({required Object count}) => '${count} imagini salvate în Poze';
	@override String get savedToGallery => 'Salvat în galerie';
	@override String savedManyToGallery({required Object count}) => '${count} imagini salvate în galerie';
	@override String get photosDenied => 'Accesul la Poze este dezactivat pentru această aplicație — permite „Doar adăugare poze” în Setări';
	@override String get photosRestricted => 'Adăugarea în Poze este restricționată pe acest dispozitiv, de Timp de utilizare sau de un profil de dispozitiv';
	@override String downloadedMany({required Object count}) => 'Se descarcă ${count} imagini — permite-le dacă browserul întreabă';
	@override String get mapLeftOut => 'Harta nu s-a încărcat, așa că a fost omisă';
	@override String withMapLeftOut({required Object outcome}) => '${outcome} — harta nu s-a încărcat, așa că a fost omisă';
	@override String continued({required Object title}) => '${title} (continuare)';
	@override String get previousPage => 'Pagina anterioară';
	@override String get nextPage => 'Pagina următoare';
	@override String pageOf({required Object page, required Object count}) => 'Pagina ${page} din ${count}';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} Q',
		few: '${count} Q-uri',
		other: '${count} de Q-uri',
	);
	@override String get options => 'Opțiuni Carte Poștală';
	@override String get bandLegend => 'Afișează legenda benzilor';
	@override String get grayline => 'Afișează linia gri';
	@override String get sectionsAndOrder => 'Secțiuni de Rezumat și Ordine';
	@override String get sectionDays => 'Fiecare zi';
	@override String get reset => 'Resetează';
	@override String failed({required Object error}) => 'Nu s-a putut crea cartea poștală: ${error}';
	@override String get mapNotReady => 'Harta nu s-a încărcat complet. Verifică conexiunea și încearcă din nou.';
	@override String saveFailed({required Object error}) => 'Nu s-a putut salva cartea poștală: ${error}';
	@override String get copyFailed => 'Clipboard-ul nu a acceptat imaginea. Încearcă din nou.';
	@override String get shareFailed => 'Nu s-a putut partaja cartea poștală. Încearcă din nou.';
	@override String get fileName => 'carte-postala';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$ro extends Translations$activitiesView$gpsOrReference$en {
	_Translations$activitiesView$gpsOrReference$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ce locație să folosim?';
	@override String body({required Object distance, required Object ref}) => 'Locația ta GPS este la ${distance} de ${ref}';
	@override String refBody({required Object ref, required Object distance, required Object other}) => '${ref} este la ${distance} de ${other}';
	@override String get gps => 'Locație GPS';
	@override String get currentGps => 'Locația GPS actuală';
	@override String get liveGps => 'Locație GPS în timp real';
	@override String liveGpsNow({required Object grid}) => '${grid} acum — actualizată la fiecare 5 minute';
	@override String get liveGpsFailed => 'Locația GPS în timp real nu a putut fi schimbată';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$ro extends Translations$loggingControls$info$en {
	_Translations$loggingControls$info$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'Niciun QSO încă… hai să operăm!';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSO-uri';
	@override String qsosInTime({required Object count, required Object time}) => '${count} în ${time}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/h';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} în pauză, ${active} activ)';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/zi';
	@override String sinceLast({required Object time}) => '${time} de la ultimul';
	@override String ratePer10({required Object rate}) => '${rate} Q/h pentru ultimele 10';
	@override String ratePer100({required Object rate}) => '${rate} Q/h pentru ultimele 100';
	@override String distanceTo({required Object distance}) => '${distance} până la';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) până la';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) până la';
	@override String distanceAway({required Object distance}) => 'la ${distance} depărtare';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => 'la ${distance} (${bearing}°) depărtare';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => 'la ${distance} (${bearing}° / ${reverse}°) depărtare';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer}: ${notice}';
	@override String get noticeDupe => 'Duplicat!';
	@override String get noticeNewBand => 'Bandă Nouă';
	@override String get noticeNewMode => 'Mod Nou';
	@override String get noticeNewDXCC => 'DXCC Nou';
	@override String get noticeNewState => 'Stat Nou';
	@override String get noticeNewProvince => 'Provincie Nouă';
	@override String get noticeNewDay => 'Zi Nouă';
	@override String get noticeNewRef => 'Ref. Nouă';
	@override String get noticeNewMult => 'Mult Nou';
	@override String get noticeNewZone => 'Zonă Nouă';
	@override String get noticeInvalidMode => 'Mod Greșit';
	@override String get noticeInvalidBand => 'Bandă Greșită';
	@override String get noticeInvalidCategory => 'Nu se Poate Lucra';
	@override String get noticeOverTime => 'Timp Expirat';
	@override String get noticeWorkedBefore => 'Lucrat Anterior';
	@override String get noticeNewPark => 'Parc Nou';
	@override String get noticeNewSection => 'Secțiune Nouă';
	@override String get noticeBonusStation => 'Stație Bonus!';
	@override String get noticeMissingExchange => 'Fără Schimb';
	@override String get noticeInvalidExchange => 'Schimb Greșit';
	@override String get noticeUnknownEvent => 'Eveniment Necunoscut';
	@override String get noticeIncompleteCall => 'Indicativ Incomplet — Nepunctat';
	@override String get noticeOurGrid => 'Setează Grila Noastră';
	@override String get noticeRareCounty => 'Județ Rar!';
	@override String get noticeOurLocation => 'Setează Județul Nostru';
	@override String get noticeShortGrid => 'Grila este prea scurtă';
}

// Path: qsoList.find
class _Translations$qsoList$find$ro extends Translations$qsoList$find$en {
	_Translations$qsoList$find$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'Caută în Jurnal (${shortcut})';
	@override String get menuItemNoShortcut => 'Caută în Jurnal';
	@override String get hint => 'Număr QSO sau indicativ';
	@override String get noMatches => 'Nicio potrivire';
	@override String get noOperationQsos => 'Niciun QSO în această operațiune';
	@override String get noPeriodQsos => 'Niciun QSO în această perioadă';
	@override String get outsideQsosOne => '1 QSO în afara acestei operațiuni';
	@override String outsideQsosOther({required Object count}) => '${count} QSO-uri în afara acestei operațiuni';
	@override String get pastQsosOne => '1 QSO anterior';
	@override String pastQsosOther({required Object count}) => '${count} QSO-uri anterioare';
}

// Path: callInfo.history
class _Translations$callInfo$history$ro extends Translations$callInfo$history$en {
	_Translations$callInfo$history$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '${n} în ultimele 7 zile';
	@override String today({required Object n}) => '${n} astăzi';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO',
		few: '${n} QSO-uri',
		other: '${n} de QSO-uri',
	);
}

// Path: settings.theme
class _Translations$settings$theme$ro extends Translations$settings$theme$en {
	_Translations$settings$theme$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mod Temă';
	@override String get system => 'Urmează setările sistemului';
	@override String get light => 'Luminos';
	@override String get dark => 'Întunecat';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$ro extends Translations$settings$themeDescription$en {
	_Translations$settings$themeDescription$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get system => 'Se urmează setările sistemului';
	@override String get light => 'Întotdeauna în Mod Luminos';
	@override String get dark => 'Întotdeauna în Mod Întunecat';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$ro extends Translations$settings$fontScaleOpts$en {
	_Translations$settings$fontScaleOpts$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => 'Cele mai mici--';
	@override String get smallestMinus => 'Cele mai mici-';
	@override String get smallest => 'Cele mai mici';
	@override String get smaller => 'Mai mici';
	@override String get normal => 'Normale';
	@override String get larger => 'Mai mari';
	@override String get largest => 'Cele mai mari';
	@override String get largestPlus => 'Cele mai mari+';
	@override String get largestPlusPlus => 'Cele mai mari++';
}

// Path: settings.keepDeviceAwake
class _Translations$settings$keepDeviceAwake$ro extends Translations$settings$keepDeviceAwake$en {
	_Translations$settings$keepDeviceAwake$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Păstrează Dispozitivul Treaz';
	@override String get descriptionOn => 'Dispozitivul rămâne treaz cât timp ești în ecranul de logare sau rulează o sincronizare';
	@override String get descriptionOff => 'Dispozitivul intră în repaus ca de obicei';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$ro extends Translations$settings$layoutDensityOpts$en {
	_Translations$settings$layoutDensityOpts$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Automat';
	@override String get densest => 'Cel mai dens';
	@override String get dense => 'Dens';
	@override String get normal => 'Normal';
	@override String get sparse => 'Aerisit';
	@override String get sparsest => 'Cel mai aerisit';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$ro extends Translations$settings$distanceUnitsOpts$en {
	_Translations$settings$distanceUnitsOpts$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'Kilometri';
	@override String get miles => 'Mile';
}

// Path: settings.logging
class _Translations$settings$logging$ro extends Translations$settings$logging$en {
	_Translations$settings$logging$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logare';
	@override late final _Translations$settings$logging$leftieMode$ro leftieMode = _Translations$settings$logging$leftieMode$ro._(_root);
	@override late final _Translations$settings$logging$countryFlags$ro countryFlags = _Translations$settings$logging$countryFlags$ro._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$ro countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$ro._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$ro suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$ro._(_root);
	@override late final _Translations$settings$logging$showBearing$ro showBearing = _Translations$settings$logging$showBearing$ro._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$ro showReverseBearing = _Translations$settings$logging$showReverseBearing$ro._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$ro swapLoggingFields = _Translations$settings$logging$swapLoggingFields$ro._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$ro swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$ro._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$ro trackOpStyle = _Translations$settings$logging$trackOpStyle$ro._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$ro trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$ro._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$ro alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$ro._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$ro autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$ro._(_root);
	@override late final _Translations$settings$logging$defaultReport$ro defaultReport = _Translations$settings$logging$defaultReport$ro._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$ro defaultReportCW = _Translations$settings$logging$defaultReportCW$ro._(_root);
	@override String invalidReport({required Object example}) => 'Raport incomplet: introdu-l în cifre, de ex. ${example}';
	@override late final _Translations$settings$logging$defaultReportFT8$ro defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$ro._(_root);
	@override late final _Translations$settings$logging$numbersRow$ro numbersRow = _Translations$settings$logging$numbersRow$ro._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$ro numbersRowExtra = _Translations$settings$logging$numbersRowExtra$ro._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$ro numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$ro._(_root);
	@override String get bands => 'Benzi Preferate';
	@override String get modes => 'Moduri Preferate';
}

// Path: settings.catServer
class _Translations$settings$catServer$ro extends Translations$settings$catServer$en {
	_Translations$settings$catServer$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Server CAT';
	@override String get description => 'Permite altor aplicații (WSJT-X, programe de logare etc.) să controleze radioul prin Ham2K Power Logger.';
	@override String get protocol => 'Protocol';
	@override late final _Translations$settings$catServer$protocolOpts$ro protocolOpts = _Translations$settings$catServer$protocolOpts$ro._(_root);
	@override String get port => 'Port';
	@override String get openAccess => 'Acces deschis';
	@override String get openAccessOn => 'Orice calculator din rețeaua locală se poate conecta.';
	@override String get openAccessOff => 'Doar aplicațiile de pe acest calculator se pot conecta.';
	@override String get allowTransmit => 'Permite aplicațiilor să emită';
	@override String allowTransmitOn({required Object minutes}) => 'Aplicațiile pot trece radioul în emisie prin PTT, cel mult ${minutes} minute odată.';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'Aplicațiile de pe orice calculator din rețeaua locală pot trece radioul în emisie prin PTT, cel mult ${minutes} minute odată.';
	@override String get allowTransmitOff => 'Aplicațiile nu pot trece radioul în emisie. Folosește VOX sau propria lor configurare PTT.';
	@override String get allowTransmitUnsupported => 'Radioul de pe VFO-ul principal nu poate fi trecut în emisie din Ham2K Power Logger, deci aplicațiile nu pot emite prin el.';
	@override String get off => 'Oprit.';
	@override String starting({required Object protocol}) => '${protocol}, se pornește…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol} pe portul ${port}. Clienți conectați: ${clients}.';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol} pe portul ${port}, dar niciun radio nu este conectat pe VFO-ul principal.';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol} nu poate asculta pe portul ${port}: ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol} nu poate asculta pe portul ${port}: un alt program îl folosește, adesea chiar ${protocol}. Închide acel program sau alege alt port.';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol} nu poate asculta pe portul ${port}: acest calculator nu permite. Alege un port peste 1024.';
	@override String stopped({required Object protocol, required Object port}) => '${protocol} a oprit ascultarea pe portul ${port}. Se reîncearcă…';
}

// Path: settings.cluster
class _Translations$settings$cluster$ro extends Translations$settings$cluster$en {
	_Translations$settings$cluster$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'DX Cluster';
	@override String get description => 'Serverul către care extensiile trimit spoturi și de la care le citesc, autentificate ca operator.';
	@override String get connect => 'Conectează-te la cluster';
	@override String get connectOn => 'Extensiile se conectează la cluster când au nevoie';
	@override String get connectOff => 'Nimic nu se conectează la cluster';
	@override String get nodeFilters => 'Setează filtre pe cluster';
	@override String get nodeFiltersOn => 'Extensiile restrâng ce îți trimite clusterul, și pentru celelalte programe de cluster ale tale';
	@override String get nodeFiltersOff => 'Clusterul trimite tot ce lasă să treacă filtrele sale pentru indicativul tău';
	@override String get console => 'Afișează Consola';
	@override String get consoleDescription => 'Ce trimite clusterul și un loc unde poți tasta comenzi';
	@override String get consoleTitle => 'Consolă Cluster';
	@override String get consoleConnect => 'Conectează';
	@override String get consoleDisconnect => 'Deconectează';
	@override String get consoleCommand => 'Comandă';
	@override String get consoleEmpty => 'Nimic încă. Conectează-te sau așteaptă ca o extensie să folosească clusterul.';
	@override String consoleRetry({required Object command}) => 'Se trimite din nou: ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => 'Netrimis: ${command} (${reason})';
	@override String get server => 'Server Cluster';
	@override String get selectServer => 'Selectează Serverul';
	@override String get serverOther => 'Altul';
	@override String serverOtherIncomplete({required Object node}) => 'Niciun server introdus încă, așa că spoturile merg la ${node}';
	@override String get customHost => 'Server';
	@override String get customPort => 'Port';
	@override String get password => 'Parolă';
	@override String get passwordDescription => 'Doar dacă este necesară';
	@override String passwordStored({required Object node}) => 'Parolă salvată pentru ${node}';
	@override String get scrollback => 'Linii păstrate';
	@override String scrollbackOpt({required Object count}) => '${count} linii';
	@override String get connection => 'Conexiune';
	@override String get statusIdle => 'Neconectat. Se conectează când o extensie are nevoie. Atinge pentru a testa.';
	@override String statusConnecting({required Object node}) => 'Se conectează la ${node}…';
	@override String statusConnected({required Object node, required Object call}) => 'Conectat la ${node} ca ${call}.';
	@override String statusFailed({required Object node, required Object reason}) => 'Nu s-a putut conecta la ${node}: ${reason}';
	@override String get statusUnsupported => 'Nu este disponibil în versiunea web.';
	@override String get statusOff => 'Oprit. Activează „Conectează-te la cluster” pentru a-l folosi.';
	@override late final _Translations$settings$cluster$errors$ro errors = _Translations$settings$cluster$errors$ro._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$ro extends Translations$settings$spotting$en {
	_Translations$settings$spotting$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotare';
	@override String get respotInterval => 'Auto-respotare la fiecare';
	@override String minutes({required Object minutes}) => '${minutes} min';
	@override String get autoRespotByDefault => 'Auto-respotare implicită';
	@override String get autoRespotByDefaultOn => 'Se activează auto-respotarea după postarea oricărui spot';
	@override String get autoRespotByDefaultOff => 'Auto-respotarea se activează doar manual';
	@override String get pulseBeforeRespot => 'Pulsează înaintea fiecărei auto-respotări';
	@override String pulseBeforeRespotOn({required Object seconds}) => 'Butonul Spotare pulsează albastru în cele ${seconds} secunde dinaintea fiecărei respotări';
	@override String get pulseBeforeRespotOff => 'Butonul nu pulsează înaintea unei auto-respotări';
	@override String get localSpots => 'Activează spoturile locale';
	@override String get localSpotsDescription => 'Indicativele pe care le auzi se salvează în lista de spoturi';
	@override String get destinations => 'Destinații';
	@override String get destinationAll => 'Toate spoturile';
	@override String get destinationQrvQrt => 'Doar QRV și QRT';
	@override String get destinationExceptAuto => 'Toate, cu excepția auto-respotărilor';
	@override String get destinationNone => 'Nu trimite spoturi';
}

// Path: settings.radio
class _Translations$settings$radio$ro extends Translations$settings$radio$en {
	_Translations$settings$radio$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Control CAT';
	@override String get loggingAndCat => 'Logare și CAT';
	@override String get tuningSection => 'Acord';
	@override String get keyerSection => 'Keyer';
	@override String get servicesSection => 'Servicii';
	@override String get stationConfigurationSection => 'Configurația Stației';
	@override String get moreSettings => 'Mai multe setări de configurare a stației';
	@override late final _Translations$settings$radio$units$ro units = _Translations$settings$radio$units$ro._(_root);
	@override late final _Translations$settings$radio$pttKey$ro pttKey = _Translations$settings$radio$pttKey$ro._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$ro smartVfoSnap = _Translations$settings$radio$smartVfoSnap$ro._(_root);
	@override late final _Translations$settings$radio$snapDebounce$ro snapDebounce = _Translations$settings$radio$snapDebounce$ro._(_root);
	@override late final _Translations$settings$radio$snapLongMove$ro snapLongMove = _Translations$settings$radio$snapLongMove$ro._(_root);
	@override late final _Translations$settings$radio$snapMinMove$ro snapMinMove = _Translations$settings$radio$snapMinMove$ro._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$ro snapMinSpeed = _Translations$settings$radio$snapMinSpeed$ro._(_root);
	@override late final _Translations$settings$radio$enterSends$ro enterSends = _Translations$settings$radio$enterSends$ro._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$ro keyerSpeed = _Translations$settings$radio$keyerSpeed$ro._(_root);
	@override late final _Translations$settings$radio$cwMessages$ro cwMessages = _Translations$settings$radio$cwMessages$ro._(_root);
	@override late final _Translations$settings$radio$keyerControl$ro keyerControl = _Translations$settings$radio$keyerControl$ro._(_root);
	@override late final _Translations$settings$radio$voiceMessages$ro voiceMessages = _Translations$settings$radio$voiceMessages$ro._(_root);
	@override late final _Translations$settings$radio$voiceWords$ro voiceWords = _Translations$settings$radio$voiceWords$ro._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$ro avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$ro._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$ro zeroBeatRange = _Translations$settings$radio$zeroBeatRange$ro._(_root);
}

// Path: settings.help
class _Translations$settings$help$ro extends Translations$settings$help$en {
	_Translations$settings$help$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajutor și Resurse';
	@override String get description => 'Comunitate și suport';
	@override String get forums => 'Forumurile Ham2K';
	@override String get forumsDescription => 'Găsește ajutor, oferă feedback, discută idei…';
	@override String get chat => 'Chat Ham2K';
	@override String get chatDescription => 'Serverul Discord pentru comunitatea noastră online';
	@override String get youtube => 'Ham2K YouTube';
	@override String get youtubeDescription => 'Videoclipuri și transmisii live';
	@override String get instagram => 'Ham2K Instagram';
	@override String get instagramDescription => 'Pentru că nu poți avea prea multe fotografii…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => 'Urmărește-ne pentru noutăți și actualizări';
	@override String get contact => 'Contactează-ne';
	@override String get contactDescription => 'help@ham2k.com — dar încearcă mai întâi Forumurile sau Chat-ul!';
}

// Path: settings.exports
class _Translations$settings$exports$ro extends Translations$settings$exports$en {
	_Translations$settings$exports$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exporturi și Importuri';
	@override String get fileOptions => 'Opțiuni de Export în Fișier';
	@override String get services => 'Servicii';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}: ${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$ro extends Translations$settings$assistants$en {
	_Translations$settings$assistants$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Asistenți';
	@override String get on => 'Se urmărește cât timp o operațiune este deschisă';
	@override String get off => 'Oprit';
	@override String get connectedApps => 'Aplicații Conectate';
	@override String get connectedAppsHint => 'Aplicațiile agent de pe acest calculator, precum Claude sau Gemini, se pot conecta la Ham2K Power Logger prin comanda halo-mcp, cu aprobarea ta.';
	@override String get setupCommand => 'Comanda halo-mcp';
	@override String get setupClaudeCode => 'Adaugă în Claude Code';
	@override String get setupOtherApps => 'Adaugă într-o altă aplicație agent';
	@override String get setupOtherAppsDescription => 'Copiază intrarea mcpServers pe care o citesc Claude Desktop, Cursor, Gemini CLI și altele';
	@override String get setupCopied => 'Copiat în clipboard';
	@override String get setupNoCommand => 'Acest build al Ham2K Power Logger nu include comanda halo-mcp.';
	@override String get setupMoveApp => 'Ham2K Power Logger rulează dintr-o locație temporară. Mută-l în dosarul Aplicații și deschide-l de acolo pentru a configura o aplicație agent.';
	@override String connectedAppsPortInUse({required Object port}) => 'Alt program ocupă portul ${port} sau sistemul îl rezervă, așa că aplicațiile agent nu se pot conecta.';
	@override String connectedAppsCannotListen({required Object port}) => 'Ham2K Power Logger nu a putut asculta pe portul ${port}, așa că aplicațiile agent nu se pot conecta. Încearcă în continuare.';
	@override String get appWatch => 'Doar urmărire';
	@override String get appChange => 'Urmărire și modificări';
	@override String get appRemove => 'Elimină';
	@override String appConnected({required Object access}) => '${access} · conectată acum';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}, pornit de ${launcher}';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$ro extends Translations$settings$agentLink$en {
	_Translations$settings$agentLink$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => 'Permiți accesul pentru ${name}?';
	@override String body({required Object name}) => '${name} cere să folosească Ham2K Power Logger.';
	@override String bodyLauncher({required Object name, required Object launcher}) => '${name}, pornit de ${launcher}, cere să folosească Ham2K Power Logger.';
	@override String get watch => 'Urmărire';
	@override String get watchDetail => 'Citește operațiunile tale și QSO-urile lor, spoturile, radioul și echipamentul tău, observă ce faci în timp ce loghezi și afișează mesaje.';
	@override String get change => 'Modificări';
	@override String get changeDetail => 'Completează QSO-ul, marchează spoturi, controlează radioul și echipamentul și modifică setări și aspecte.';
	@override String stoppedWaiting({required Object name}) => '${name} nu mai așteaptă. Dacă îi permiți, intră data viitoare când se conectează.';
	@override String get warning => 'Permite doar o aplicație pe care ai pornit-o tu. Numele este cel declarat de aplicație, iar ce are voie să facă poți schimba sau elimina în Setări, la Aplicații Conectate.';
	@override String get deny => 'Nu Permite';
	@override String get allow => 'Permite';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$ro extends Translations$settings$extensionSections$en {
	_Translations$settings$extensionSections$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get activities => 'Activități';
	@override String get hunting => 'Vânătoare';
	@override String get contests => 'Concursuri';
	@override String get lookups => 'Căutări';
	@override String get dashboard => 'Tablou de Bord';
}

// Path: settings.map
class _Translations$settings$map$ro extends Translations$settings$map$en {
	_Translations$settings$map$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hărți';
	@override late final _Translations$settings$map$style$ro style = _Translations$settings$map$style$ro._(_root);
	@override late final _Translations$settings$map$showCallsigns$ro showCallsigns = _Translations$settings$map$showCallsigns$ro._(_root);
	@override late final _Translations$settings$map$showGrayline$ro showGrayline = _Translations$settings$map$showGrayline$ro._(_root);
	@override late final _Translations$settings$map$movement$ro movement = _Translations$settings$map$movement$ro._(_root);
	@override late final _Translations$settings$map$framing$ro framing = _Translations$settings$map$framing$ro._(_root);
	@override late final _Translations$settings$map$styleOpts$ro styleOpts = _Translations$settings$map$styleOpts$ro._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$ro extends Translations$settings$integrations$en {
	_Translations$settings$integrations$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Integrări';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$ro extends Translations$settings$linkSenders$en {
	_Translations$settings$linkSenders$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Link-uri din Alte Aplicații';
	@override String get unknownSender => 'Orice alte aplicații';
	@override String get allowed => 'Permis';
	@override String get denied => 'Refuzat';
	@override String get remove => 'Elimină';
}

// Path: settings.privacy
class _Translations$settings$privacy$ro extends Translations$settings$privacy$en {
	_Translations$settings$privacy$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Confidențialitate';
	@override late final _Translations$settings$privacy$shareAppData$ro shareAppData = _Translations$settings$privacy$shareAppData$ro._(_root);
	@override late final _Translations$settings$privacy$shareOpData$ro shareOpData = _Translations$settings$privacy$shareOpData$ro._(_root);
	@override String get privacyPolicy => 'Politica de Confidențialitate';
	@override String get termsOfService => 'Termeni și Condiții';
}

// Path: settings.sync
class _Translations$settings$sync$ro extends Translations$settings$sync$en {
	_Translations$settings$sync$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sincronizare în Cloud';
	@override String get moreSettings => 'Mai multe setări de sincronizare';
	@override String get enable => 'Activează Sincronizarea';
	@override String get deviceKey => 'Cheia Dispozitivului';
}

// Path: settings.peers
class _Translations$settings$peers$ro extends Translations$settings$peers$en {
	_Translations$settings$peers$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alte Dispozitive';
	@override String get enable => 'Conectează-te la alte dispozitive';
	@override String get enableDescription => 'Permite partajarea operațiunilor, logării, CAT și GPS cu alte dispozitive prin rețeaua locală';
	@override String get bleEnable => 'Conectează-te prin Bluetooth';
	@override String get bleDescription => 'Folosește Bluetooth LE pentru conectare chiar dacă nu există rețea locală';
	@override String get thisDevice => 'Acest Dispozitiv';
	@override String get deviceName => 'Nume';
	@override String get deviceNameHint => 'Cum este văzut acest dispozitiv de celelalte dispozitive';
	@override String get pairedDevices => 'Dispozitive Asociate';
	@override String get noPairedDevices => 'Niciun dispozitiv asociat încă. Activează această opțiune pe un alt dispozitiv din această rețea pentru a le asocia.';
	@override String deviceListProblem({required Object error}) => 'Nu se pot citi dispozitivele asociate: ${error}';
	@override String get nearby => 'În apropiere';
	@override String get connected => 'Conectat';
	@override String get viaBluetooth => 'prin Bluetooth';
	@override String get connecting => 'Se conectează…';
	@override String get syncing => 'Se sincronizează…';
	@override String get waitingForThem => 'Se așteaptă celălalt dispozitiv';
	@override String get notConnected => 'Neconectat';
	@override String get wantsToPair => 'vrea să partajeze această operațiune';
	@override String get allow => 'Permite';
	@override String get link => 'Asociază';
	@override String get reject => 'Respinge';
	@override String get forget => 'Uită';
	@override String forgetTitle({required Object name}) => 'Uiți ${name}?';
	@override String get forgetBody => 'Nu se va mai sincroniza cu acest dispozitiv. Îl poți permite din nou mai târziu, iar contactele deja logate se păstrează.';
	@override String pairTitle({required Object name}) => 'Asociere cu ${name}';
	@override String get pairBody => 'Acest dispozitiv este în rețeaua ta locală și vrea să se conecteze.';
	@override String get pairBodyBle => 'Acest dispozitiv este în apropiere și vrea să se conecteze prin Bluetooth LE.';
	@override String get pairIdLabel => 'ID Dispozitiv';
	@override String get pairWarning => 'Asociază doar dispozitive pe care le recunoști. Orice dispozitiv din această rețea poate trimite o cerere.';
	@override String get pairWarningBle => 'Asociază doar dispozitive pe care le recunoști. Orice dispozitiv din apropiere poate trimite o cerere.';
	@override String problem({required Object error}) => 'Nu se poate accesa rețeaua locală: ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth: ${error}';
	@override String statusConnected({required Object device}) => 'Conectat la ${device}';
	@override String statusLost({required Object device}) => 'S-a pierdut conexiunea cu ${device}';
	@override String statusLeft({required Object device}) => '${device} a ieșit';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '1 contact de la ${device} nu a putut fi salvat aici. A fost omis ca restul jurnalului să se poată sincroniza.',
		few: '${formatted} contacte de la ${device} nu au putut fi salvate aici. Au fost omise ca restul jurnalului să se poată sincroniza.',
		other: '${formatted} de contacte de la ${device} nu au putut fi salvate aici. Au fost omise ca restul jurnalului să se poată sincroniza.',
	);
	@override String statusPerma({required Object connected, required Object linked}) => 'Alte Dispozitive: ${connected} din ${linked} conectate';
	@override String get screenEnable => 'Partajează ecrane și ferestre';
	@override String get screenDescription => 'Permite altor dispozitive să afișeze ecrane sau ferestre de pe acest calculator';
	@override String get screenSources => 'Ecrane și Ferestre';
	@override String get screenRefresh => 'Actualizează lista';
	@override String get screenUnsupportedPlatform => 'Acest dispozitiv nu își poate partaja ecranul. macOS poate; orice dispozitiv poate afișa un ecran partajat de altul.';
	@override String get screenUnsupportedVersion => 'Partajarea ecranului necesită macOS 12.3 sau mai nou. Acest dispozitiv poate totuși afișa un ecran partajat de altul.';
	@override String get screenNeedsPermission => 'macOS are nevoie de permisiunea ta de înregistrare a ecranului înainte ca această aplicație să poată partaja unul.';
	@override String get screenGrantPermission => 'Cere permisiunea';
	@override String get screenRelaunchAfterGranting => 'Permite-o în System Settings, la Privacy & Security → Screen Recording, apoi închide și redeschide această aplicație — macOS îi comunică unei aplicații schimbarea abia la următoarea pornire.';
	@override String screenProblem({required Object error}) => 'Partajare ecran: ${error}';
	@override String get screenChooseTitle => 'Alege Ce Partajezi';
	@override String get screenChooseButton => 'Alege ce partajezi…';
	@override String get screenTabScreens => 'Ecrane';
	@override String get screenTabApps => 'Aplicații';
	@override String get screenTabWindows => 'Ferestre';
	@override String get screenTabEmpty => 'Nu s-a găsit nimic de acest tip.';
	@override String get screenSharedSummaryNone => 'Nimic ales încă.';
	@override String get screenThisDevice => 'Acest dispozitiv';
	@override String screenSharedTo({required Object devices}) => 'Afișat pe ${devices}';
	@override String get screenSharedToNobody => 'Nu este afișat';
	@override String screenStopSharing({required Object name}) => 'Oprește partajarea ${name}';
}

// Path: settings.supporter
class _Translations$settings$supporter$ro extends Translations$settings$supporter$en {
	_Translations$settings$supporter$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} sponsorizează Ham2K';
	@override String couldBeSupporter({required Object call}) => '${call} ar putea fi sponsor Ham2K';
	@override String get contribute => 'Contribuie';
	@override String badge({required Object year}) => 'Insignă de sponsor ${year}';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$ro extends Translations$settings$syncPanel$en {
	_Translations$settings$syncPanel$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'Abonament';
	@override String get subscribe => 'Abonează-te';
	@override String get subscribeDescription => 'Planul gratuit sincronizează ultimele tale 7 zile între două dispozitive, la viteză limitată. Un abonament sincronizează toate operațiunile tale pe toate dispozitivele, la viteză maximă.';
	@override String get subscribed => 'Abonat';
	@override String get subscribedDescription => 'Mulțumim pentru abonament! Totul se sincronizează la viteză maximă între toate dispozitivele tale. Atinge pentru a gestiona.';
	@override String get purchasePending => 'Finalizează achiziția în browser. Va apărea aici după ce se încheie.';
	@override String subscriptionRefused({required Object error}) => 'Serverul de sincronizare nu a acceptat abonamentul: ${error}';
	@override String get purchaseUnavailable => 'Achizițiile se fac în contul tău de sincronizare, iar acesta nu a putut fi contactat. Încearcă din nou când ești online.';
	@override String get manageUnavailable => 'Pagina de gestionare a abonamentului nu poate fi deschisă acum. Un abonament cumpărat pe telefon se gestionează din magazinul de aplicații al acelui telefon.';
	@override String get configuration => 'Configurare Sincronizare';
	@override String get enableTitle => 'Sincronizare cu Ham2K Log Filer';
	@override String get enabledDescription => 'Se face backup și se sincronizează jurnalul între dispozitive';
	@override String get disabledDescription => 'Oprit — datele rămân doar pe acest dispozitiv';
	@override String get syncing => 'Se sincronizează';
	@override String get account => 'Cont';
	@override String get refresh => 'Actualizează';
	@override String get switchAccounts => 'Schimbă Contul';
	@override String get switchAccountsDescription => 'Asociază acest dispozitiv cu alt cont, printr-un cod QR sau prin e-mail';
	@override String get connectionRequests => 'Cereri de Conexiune';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Un dispozitiv așteaptă să se alăture acestui cont',
		few: '${n} dispozitive așteaptă să se alăture acestui cont',
		other: '${n} de dispozitive așteaptă să se alăture acestui cont',
	);
	@override String get accountEmailTitle => 'E-mailul contului';
	@override String accountEmailSent({required Object email}) => 'Confirmarea a fost trimisă la ${email}. Deschide linkul de acolo pentru a finaliza schimbarea.';
	@override String get resendConfirmation => 'Retrimite E-mailul de Confirmare';
	@override String resendConfirmationDescription({required Object email}) => 'Se așteaptă confirmarea pentru ${email}';
	@override String accountEmailResent({required Object email}) => 'Retrimis la ${email}.';
	@override String get deviceLinked => 'Acel dispozitiv este acum asociat cu acest cont.';
	@override String get checking => 'Se verifică…';
	@override String get notLinked => 'Neasociat încă';
	@override String linkedAccount({required Object account, required Object id}) => '${account} (#${id})';
	@override String get replaceDialogTitle => 'Înlocuiești datele locale?';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} operațiune',
		few: '${n} operațiuni',
		other: '${n} de operațiuni',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO',
		few: '${n} QSO-uri',
		other: '${n} de QSO-uri',
	);
	@override String get counts => 'Date Sincronizate';
	@override String countsLocal({required Object qsos, required Object operations}) => 'Acest dispozitiv: ${qsos} · ${operations}';
	@override String countsPending({required Object items}) => 'Așteaptă încărcarea: ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'Acest dispozitiv: se verifică…';
	@override String get countsServerChecking => 'Server: se verifică…';
	@override String get countsServerUnavailable => 'Server: indisponibil';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'Se face un backup pentru ${operations} și ${qsos} de pe acest dispozitiv, care sunt apoi șterse, iar în locul lor se descarcă datele contului. Backup-ul rămâne în baza de date a acestui dispozitiv.';
	@override String get replace => 'Înlocuiește';
	@override String get pendingBannerTitle => 'A fost detectat un cont Ham2K Log Filer nou';
	@override String get pendingBannerBody => 'Păstrează operațiunile și QSO-urile existente pe acest dispozitiv și combină-le în cont sau înlocuiește-le cu datele contului (în ambele cazuri rămâne un backup pe acest dispozitiv).';
	@override String get combine => 'Combină';
	@override String get authIssueTitle => 'Sincronizarea nu se poate conecta';
	@override String get authIssueText => 'Ham2K Log Filer respinge în continuare acest dispozitiv. Verifică indicativul în setările de sincronizare.';
	@override String stuckTitle({required Object time}) => 'Niciun backup al jurnalului din ${time}';
	@override String get stuckText => 'Sincronizarea eșuează în continuare. Ce loghezi rămâne pe acest dispozitiv până când reușește.';
	@override String get openSettings => 'Deschide setările de sincronizare';
}

// Path: settings.accounts
class _Translations$settings$accounts$ro extends Translations$settings$accounts$en {
	_Translations$settings$accounts$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Conturi, Servicii și Surse de Date';
	@override String get none => 'Nicio extensie activă cu conturi';
	@override String get notConfigured => 'Neconfigurat';
	@override String get connected => 'Conectat';
	@override String get cancelLogin => 'Anulează autentificarea';
	@override String get openInBrowser => 'Deschide în Browser';
	@override String loggedInAs({required Object identity}) => 'Autentificat ca ${identity}';
	@override String get pressSaveToKeep => 'Apasă Salvează pentru a păstra acest cont conectat.';
	@override String connectedTo({required Object label}) => 'Conectat la ${label}';
	@override String get connect => 'Conectează';
	@override String signsInAt({required Object host, required Object extension}) => 'Autentificarea se face la ${host}, pentru ${extension}';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'Această autentificare este înregistrată pentru ${owner}, așa că ${extension} nu o poate folosi';
	@override String oauthAnsweredByAnother({required Object extension}) => 'Alt serviciu a răspuns la autentificarea pentru ${extension}, așa că a fost oprită';
	@override String get disconnect => 'Deconectează';
	@override String get connectedAs => 'Conectat ca';
	@override String get test => 'Testează';
	@override String get chooseFile => 'Alege Fișierul…';
	@override String get removeFile => 'Elimină';
	@override String get noFileChosen => 'Niciun fișier ales';
	@override String get fileChosen => 'Fișier ales';
	@override String fileTooLarge({required Object name, required Object size}) => '${name} este prea mare: acest cont acceptă un fișier de cel mult ${size} KB';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name} este prea mare: acest cont acceptă un fișier de cel mult ${size} octeți';
	@override String fileUnreadable({required Object error}) => 'Nu s-a putut citi fișierul: ${error}';
	@override String fileEmpty({required Object name}) => '${name} este gol';
	@override String get certificatePassword => 'Parola pentru acest fișier de certificat';
	@override String certificateWrongPassword({required Object name}) => 'Parola nu deschide ${name}';
	@override String certificateNoKey({required Object name}) => '${name} nu conține nicio cheie privată, deci nu poate semna. Salvează certificatul din nou, împreună cu cheia sa';
	@override String certificateNotPkcs12({required Object name}) => '${name} nu este un fișier de certificat (.p12)';
	@override String certificateUnsupported({required Object name}) => '${name} conține un certificat cu care această aplicație nu poate semna';
	@override String certificateNotOnDevice({required Object name}) => 'Acest dispozitiv nu are nicio cheie pentru ${name}. Alege fișierul din nou pentru a semna de aici';
	@override String saveFailed({required Object error}) => 'Salvarea a eșuat: ${error}';
	@override String loginFailed({required Object error}) => 'Autentificarea a eșuat: ${error}';
	@override String get lookupFailed => 'Conturile nu sunt disponibile acum — încearcă din nou peste câteva momente';
	@override String get browserLoginTitle => 'Finalizează autentificarea în browser';
	@override String get relayLoginWaiting => 'Se așteaptă să finalizezi autentificarea — procesul continuă automat după aceea.';
	@override String get loginNoResponse => 'Acest dispozitiv nu a primit încă răspuns de la autentificare. Dacă ai terminat deja în browser, anulează și încearcă din nou să te conectezi.';
	@override String get relayLoginNotOpened => 'Ham2K Power Logger nu a putut deschide automat browserul. Folosește butonul de mai jos pentru a deschide singur pagina de autentificare.';
	@override String get relayLoginUnavailable => 'Serverul de sincronizare necesar pentru această autentificare nu a putut fi contactat. Verifică conexiunea și încearcă din nou.';
	@override String get loginIncompleteResponse => 'Încercarea de autentificare nu s-a finalizat corect. Te rugăm să încerci din nou să te conectezi.';
	@override String tokenExchangeFailed({required Object status}) => 'serviciul de autentificare a refuzat schimbul codului (HTTP ${status})';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'serviciul de autentificare a refuzat schimbul codului (HTTP ${status}: ${code})';
	@override String get tokenReplyUnreadable => 'serviciul de autentificare a răspuns fără token-uri';
	@override String get noKeyringTitle => 'Autentificările conturilor nu pot fi salvate';
	@override String get noKeyringText => 'Ham2K Power Logger nu poate accesa un serviciu keyring pe acest calculator, deci autentificările conturilor nu pot fi stocate sau citite — conectarea unui cont va eșua până la rezolvare. Instalează și pornește **gnome-keyring**, **KWallet** sau **KeePassXC** ori deblochează keyring-ul pe care îl ai deja, apoi repornește. Logarea, exporturile și fișierele de date nu sunt afectate; sincronizarea jurnalului rămâne oprită cât timp durează această situație.';
	@override String get noKeyringInline => 'Autentificările nu pot fi salvate: keyring-ul acestui calculator nu poate fi accesat. Instalează și pornește gnome-keyring, KWallet sau KeePassXC ori deblochează-l pe cel pe care îl ai.';
	@override String get noSecureStorageInline => 'Autentificările nu pot fi salvate: stocarea securizată a acestui calculator nu poate fi accesată.';
}

// Path: settings.station
class _Translations$settings$station$ro extends Translations$settings$station$en {
	_Translations$settings$station$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configurația Stației și Control CAT';
	@override String get none => 'Niciun echipament configurat';
	@override String get add => 'Adaugă';
	@override String get addTitle => 'Adaugă echipament';
	@override String get searchHint => 'Caută echipament';
	@override String get noMatches => 'Niciun echipament nu se potrivește';
	@override String get detectedEquipment => 'Echipament Detectat';
	@override String discoveryUnavailable({required Object error}) => 'Nu se pot detecta radiourile: ${error}';
	@override String get edit => 'Editează echipamentul';
	@override String get name => 'Nume';
	@override String get nameDescription => 'Cum îi spui — „Radioul din stânga”. Opțional.';
	@override String get transport => 'Conexiune';
	@override String get transportOther => 'Altele…';
	@override String get speExpertNotes => '- **Închide mai întâi programul Term de la SPE.** Portul amplificatorului acceptă un singur program odată, iar porturile sale USB și RS-232 nu pot fi folosite simultan.\n- **„Pornește” ține amplificatorul pornit.** Ridică linia DTR a portului și o menține ridicată, așa cum face programul SPE, iar acest amplificator reține starea, așa că fiecare conectare o ridică din nou. Cât timp linia este ridicată, comutatorul de alimentare al amplificatorului nu îl poate opri. „Oprește” coboară linia și oprește amplificatorul. Închiderea aplicației sau deconectarea cablului îl pot opri și ele.\n- **Amplificatorul își alege singur banda** din datele CAT sau de bandă ale radioului, la fel ca fără aplicație. „Bandă în Jos” și „Bandă în Sus” doar îl comută manual, câte un pas.';
	@override String get serialTcpNotes => 'O punte serială de rețea (ser2net, un server de dispozitive seriale, socat) transferă portul serial al echipamentului pe un socket TCP, iar aplicația comunică prin punte la fel ca printr-un cablu. Introdu adresa și portul punții, nu ale echipamentului.\n\n- **Doar modul raw.** O punte în modul telnet sau RFC 2217 adaugă propriii octeți în flux, pe care echipamentul îi citește ca date fără sens. În ser2net, setează acceptorul conexiunii pe `tcp` simplu, fără `telnet`.\n- **Puntea setează viteza**, care trebuie să corespundă vitezei echipamentului, ca la un cablu. Setează Viteza din Setări Avansate la aceeași valoare, ca aplicația să se adapteze acelei legături. O linie pe care echipamentul o cere menținută activă, cum ar fi RTS la un Kenwood sau DTR la un amplificator SPE, trebuie menținută tot de punte: aplicația nu o poate controla.\n- **Un singur client odată.** Majoritatea punților acceptă o singură conexiune pe port și închid imediat orice altă conexiune. Conexiunea eșuează atunci cu motivul dat de punte sau, dacă aceasta nu dă niciunul, arată că altceva ar putea ocupa portul, cum ar fi un program de logare, WSJT-X sau rigctld din stație.\n- **Aplicația așteaptă jumătate de secundă după conectare** înainte să trimită ceva, cât timp puntea deschide portul serial: o punte aruncă tot ce ajunge înainte de asta.';
	@override String get serialTcpBaudRateDescription => 'Viteza la care puntea rulează portul serial al radioului: viteza CAT a radioului. O stabilește setarea punții; aceasta îi spune aplicației cât de rapidă este acea legătură.';
	@override String get moreBand => 'Mai multe';
	@override String get host => 'Adresă';
	@override String get hostDescription => 'Numele de gazdă sau adresa IP a radioului în rețeaua ta.';
	@override String get port => 'Port';
	@override String get hostRequired => 'Adresa este obligatorie';
	@override String get portInvalid => 'Portul trebuie să fie între 1 și 65535';
	@override String get listenPort => 'Port de Ascultare';
	@override String get listenPortDescription => 'Portul către care este setată să trimită aplicația care partajează GPS-ul.';
	@override String listeningOn({required Object port}) => 'Se ascultă pe portul ${port}';
	@override String get connect => 'Conectează';
	@override String get disconnect => 'Deconectează';
	@override String get stopConnecting => 'Oprește conectarea';
	@override String get remove => 'Elimină';
	@override String removeTitle({required Object name}) => 'Elimini ${name}?';
	@override String get removeMessage => 'Astfel este eliminat doar din aplicație. Setările echipamentului rămân neschimbate.';
	@override String unknownType({required Object typeKey}) => 'Tip de echipament nerecunoscut „${typeKey}”';
	@override String get report => 'Raportează';
	@override String get reportTitle => 'Raportează acest radio';
	@override String get reportIntro => 'Spune-ne ce radio este de fapt și cum a mers. Raportul tău devine un card citit de echipa Ham2K, iar ce scrii despre cum l-ai pus în funcțiune poate ajuta următorul operator cu același aparat.';
	@override String get reportManufacturer => 'Producător';
	@override String get reportManufacturerDescription => 'Cine îl produce — Icom, Yaesu, Kenwood, Elecraft…';
	@override String get reportManufacturerRequired => 'Producătorul este obligatoriu';
	@override String get reportModel => 'Model';
	@override String get reportModelDescription => 'Modelul, așa cum îl numește radioul însuși — „IC-7300”, „FT-991A”.';
	@override String get reportModelRequired => 'Modelul este obligatoriu';
	@override String get reportOutcome => 'Cum a mers?';
	@override String get reportOutcomeWorks => 'A funcționat bine';
	@override String get reportOutcomeIssues => 'A funcționat, cu probleme';
	@override String get reportOutcomeFails => 'Nu a funcționat deloc';
	@override String get reportOutcomeRequired => 'Te rugăm să ne spui cum a mers';
	@override String get reportComments => 'Comentarii';
	@override String get reportCommentsPlaceholder => 'Ce a mers, ce nu, orice te-a surprins.';
	@override String get reportHints => 'Sfaturi de depanare';
	@override String get reportHintsPlaceholder => 'Vrei să sugerezi câteva sfaturi de depanare pentru alți utilizatori?';
	@override String get reportSend => 'Trimite raportul';
	@override String get reportSending => 'Se trimite raportul…';
	@override String reportSent({required Object ref}) => 'Mulțumim — raportul tău a fost înregistrat ca ${ref}.';
	@override String get reportSentNoRef => 'Mulțumim — raportul tău a fost trimis.';
	@override String reportFailed({required Object error}) => 'Raportul nu a fost trimis: ${error}';
	@override String get troubleshootingNotes => 'Note de Depanare';
	@override String get mainVfo => 'VFO Principal';
	@override String get serialPort => 'Port serial';
	@override String get serialPortDescription => 'Portul pe care apare interfața CAT a radioului.';
	@override String get serialPortRequired => 'Alege un port serial';
	@override String serialPortOrdinal({required Object n, required Object total}) => 'portul ${n} din ${total}';
	@override String get serialPortSuggested => 'sugerat';
	@override String get serialPortJustNow => 'Conectat recent';
	@override String get serialPortNoDriver => 'fără driver';
	@override String get serialDeviceRequest => 'Adaugă un dispozitiv USB…';
	@override String get bleDevice => 'Dispozitiv Bluetooth LE';
	@override String get bleDeviceDescription => 'Puntea serială prin care este conectat radioul, cum ar fi un LiNK500MP în Mode 4 sau un adaptor serial BLE.';
	@override String get bleScan => 'Caută dispozitive Bluetooth LE…';
	@override String get bleScanNoneFound => 'Nu a fost găsit niciun dispozitiv Bluetooth LE. Verifică dacă puntea este pornită, în apropiere și în modul Bluetooth LE (Mode 4 pe un LiNK500MP).';
	@override String bleScanFailed({required Object reason}) => 'Scanarea Bluetooth LE nu a putut rula: ${reason}';
	@override String get bleOff => 'Bluetooth este oprit.';
	@override String get bleDenied => 'Permisiunea Bluetooth nu a fost acordată. Permite-o în setările sistemului, apoi încearcă din nou.';
	@override String get bleUnsupported => 'Acest dispozitiv nu are Bluetooth LE.';
	@override String get bleStarting => 'Bluetooth încă pornește. Încearcă din nou peste câteva momente.';
	@override String get bleConnectFailed => 'Dispozitivul Bluetooth LE nu poate fi accesat. Verifică dacă este pornit, în apropiere și neconectat la altă aplicație.';
	@override String bleNoSerialService({required Object services}) => 'Acest dispozitiv Bluetooth LE nu are niciun serviciu serial pe care aplicația să-l recunoască. Te rugăm să-l raportezi împreună cu serviciile lui: ${services}';
	@override String get baudRate => 'Viteză (baud)';
	@override String get baudRateDescription => 'Trebuie să corespundă meniului CAT al radioului. La nepotrivire, radioul trimite înapoi date fără sens, fără nicio eroare.';
	@override String get serialRtsHigh => 'Menține RTS activ';
	@override String get serialRtsHighDescription => 'Doar pentru un radio care așteaptă RTS înainte să răspundă, cum ar fi un Yaesu cu CAT RTS activat. Pe un Digirig, SignaLink și majoritatea cablurilor făcute acasă, RTS este PTT, iar menținerea lui activă trece radioul în emisie.';
	@override String get serialDtrHigh => 'Menține DTR activ';
	@override String get serialDtrHighDescription => 'Doar pentru o interfață CAT alimentată din DTR, cum ar fi unele cabluri RS-232 pentru FT-817. Pe multe cabluri DTR manipulează CW sau PTT, iar menținerea lui activă trece radioul în emisie.';
	@override String get serialUsbDriver => 'Driver cip USB';
	@override String get serialUsbDriverDescription => 'Opțiunea Automat recunoaște majoritatea adaptoarelor. Alege cipul doar pentru un adaptor despre care lista de porturi spune că nu are driver — îl indică ambalajul sau o listă de dispozitive USB.';
	@override String get serialUsbDriverAuto => 'Automat';
	@override String get civAddress => 'Adresa CI-V a radioului';
	@override String get civAddressDescription => 'Hex, așa cum apare în meniul CI-V al radioului. IC-705 vine din fabrică cu A4.';
	@override String get civAddressInvalid => 'O adresă CI-V are două cifre hex, de la 01 la FF';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'Slice ${letter} în această aplicație';
	@override String flexSliceOnApp({required Object letter, required Object app}) => 'Slice ${letter} în ${app}';
	@override String flexSliceOnAppAt({required Object letter, required Object app, required Object station}) => 'Slice ${letter} în ${app} la ${station}';
	@override String flexSliceAt({required Object letter, required Object station}) => 'Slice ${letter} la ${station}';
	@override String get flexNewSlice => 'Slice Nou';
	@override String get flexNewSliceRefused => 'Radioul nu a deschis un slice nou';
	@override String get flexCloseSliceRefused => 'Radioul nu a închis slice-ul';
	@override String get flexStationRefused => 'Radioul a refuzat această aplicație ca stație';
	@override String flexSliceOtherStation({required Object station}) => 'Nu s-a trecut în emisie: se încearcă în continuare contactarea stației ${station}, care controlează slice-ul';
	@override String audioProblemOutput({required Object name}) => 'Nu se poate asculta aici: ieșirea ${name} nu este conectată';
	@override String get audioProblemOutputOpen => 'Nu se poate asculta aici: ieșirea audio nu a putut fi deschisă';
	@override String get audioProblemRoute => 'Nu se poate asculta aici: această aplicație nu a putut direcționa semnalul audio';
	@override String audioProblemReceiveCard({required Object name}) => 'Nu se poate asculta aici: placa de sunet ${name} nu este conectată';
	@override String get audioProblemReceiveCardOpen => 'Nu se poate asculta aici: placa sa de sunet nu a putut fi deschisă';
	@override String get audioProblemDaxChannels => 'Nu se poate asculta aici: toate canalele DAX ale radioului sunt ocupate';
	@override String get audioProblemStream => 'Nu se poate asculta aici: radioul a refuzat fluxul audio';
	@override String get audioProblemStreamUnanswered => 'Nu se poate asculta aici: radioul nu a răspuns când i s-a cerut semnalul audio';
	@override String audioProblemMicrophone({required Object name}) => 'Nu se poate vorbi aici: microfonul ${name} nu este conectat';
	@override String get audioProblemMicrophoneOpen => 'Nu se poate vorbi aici: microfonul nu a putut fi deschis';
	@override String get audioProblemTalkStream => 'Nu se poate vorbi aici: radioul a refuzat fluxul de microfon';
	@override String audioProblemTalkCard({required Object name}) => 'Nu se poate vorbi aici: placa de sunet ${name} nu este conectată';
	@override String get audioProblemTalkCardOpen => 'Nu se poate vorbi aici: placa sa de sunet nu a putut fi deschisă';
	@override String get audioProblemTalkCardRefused => 'Nu se poate emite: radioul nu a acceptat semnalul audio de la calculator';
	@override String get audioProblemTalkNotReady => 'Nu se poate vorbi încă aici: radioul nu a preluat fluxul de microfon';
	@override String get audioProblemIpv4 => 'Sunetul nu poate trece prin acest calculator: conectează-te la radio printr-o adresă IPv4';
	@override String get audioProblemEngine => 'Sunetul nu poate trece prin acest calculator: motorul audio al acestei aplicații nu a pornit';
	@override String get flexStationNameComputer => 'Nume SmartSDR pentru acest calculator';
	@override String get flexStationNameDevice => 'Nume SmartSDR pentru acest dispozitiv';
	@override String get flexStationNameDescription => 'Numele sub care SmartSDR și celelalte stații ale radioului listează slice-urile acestei aplicații. Dacă rămâne gol, este numele sub care este cunoscut acest sistem.';
	@override String get flexCloseSlice => 'Închide Slice-ul';
	@override String get flexSliceInvalid => 'Alege unul dintre slice-urile radioului, de la A la H';
	@override String flexSliceMissing({required Object letter}) => 'Slice ${letter} nu este folosit pe acest radio — alege alt slice sau creează-l în SmartSDR';
	@override String get listenToAudio => 'Ascultă Audio';
	@override String get fullDuplex => 'Full Duplex';
	@override String get fullDuplexOn => 'Celelalte slice-uri ale radioului continuă să recepționeze în timpul emisiei';
	@override String get fullDuplexOff => 'Celelalte slice-uri ale radioului sunt amuțite în timpul emisiei';
	@override String get fullDuplexRefused => 'Radioul nu a acceptat schimbarea Full Duplex';
	@override String get audioMixing => 'Mixare Audio';
	@override String get audioVolume => 'Volum';
	@override String get audioOutput => 'Ieșire';
	@override String get audioOutputDefault => 'Ieșirea implicită a sistemului';
	@override String audioDevicesUnlisted({required Object name}) => '${name} (dispozitivele nu au putut fi listate)';
	@override String get audioOnThisComputer => 'Pe Acest Calculator';
	@override String get audioOnThisDevice => 'Pe Acest Dispozitiv';
	@override String get audioOnTheRadio => 'Pe Radio';
	@override String audioThroughCard({required Object name}) => 'Prin ${name}';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}: ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'S';
	@override String get audioBalanceRightShort => 'D';
	@override String audioBalanceOf({required Object name}) => 'Balans pentru ${name}';
	@override String get audioBalanceCentered => 'Centrat';
	@override String audioBalanceLeft({required Object percent}) => '${percent}% stânga';
	@override String audioBalanceRight({required Object percent}) => '${percent}% dreapta';
	@override String audioMute({required Object name}) => 'Dezactivează sunetul pentru ${name}';
	@override String audioUnmute({required Object name}) => 'Activează sunetul pentru ${name}';
	@override String get audioMixAllMuted => 'Sunet dezactivat';
	@override String audioMixMuted({required Object names}) => 'Sunet dezactivat: ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name} (neconectat)';
	@override String get receiveAudioDelay => 'Buffer maxim pentru audio la recepție';
	@override String get receiveAudioDelayDescription => 'Cât de mult poate rămâne în urmă sunetul față de radio pentru a trece peste o rețea aglomerată. Mai scurt înseamnă mai imediat, dar cu întreruperi mai dese, mai ales prin Wi-Fi.';
	@override String get receiveAudioDelay40 => 'Scurt, până la 40 ms (rețea prin cablu)';
	@override String get receiveAudioDelay100 => 'Mediu, până la 100 ms';
	@override String get receiveAudioDelay250 => 'Lung, până la 250 ms (Wi-Fi)';
	@override String get receiveAudioDelay500 => 'Cel mai lung, până la 500 ms';
	@override String get microphone => 'Microfon';
	@override String get microphoneDefault => 'Intrarea implicită a sistemului';
	@override String get channelNotInUse => 'nefolosit';
	@override String get channelHeldByUnknown => 'folosit de alt program';
	@override String get flexNoSlices => 'Acest radio nu a raportat niciun slice — verifică dacă SmartSDR rulează și dacă acest client se poate abona';
	@override String get spectrumUnsupported => 'Acest radio nu trimite spectru prin CAT';
	@override String get spectrumRequiresBaud => 'Necesită CAT la 115200 bps';
	@override String get spectrumNoRadio => 'Niciun radio conectat';
	@override String get spectrumWaiting => 'Se așteaptă spectrul radioului…';
	@override String get spectrumUnavailable => 'Afișarea spectrului nu este disponibilă';
	@override String get spectrumScopeUnavailable => 'Acest SDR nu este disponibil';
	@override String spectrumScopeFollows({required Object radio}) => 'Acest SDR urmărește ${radio}';
	@override String get spectrumFlexNoSlice => 'Flex-ul nu are niciun slice liber pentru a afișa banda acestui radio';
	@override String get spectrumFlexNotConnected => 'Flex-ul nu este conectat';
	@override String get spectrumFlexRefused => 'Flex-ul a refuzat să deschidă un slice pentru a afișa banda acestui radio';
	@override String get spectrumFlexSliceDisconnected => 'Unul dintre slice-urile de pe Flex este deconectat';
	@override String get spectrumFlexOwnSlice => 'Acest radio este unul dintre slice-urile Flex-ului, cu propriul scope';
	@override String get spectrumNoDaxChannel => 'Toate canalele DAX IQ ale acestui radio sunt ocupate';
	@override String get spectrumNoPanadapter => 'Acest slice nu are panadapter pe radio';
	@override String spectrumStreamRefused({required Object code}) => 'Radioul a refuzat un flux DAX IQ (eroare ${code})';
	@override String get spectrumNoUdp => 'Datele de spectru ale radioului nu pot ajunge la acest dispozitiv';
	@override String get spectrumTciNoIq => 'Nu vine niciun semnal IQ de la serverul TCI. Thetis îl trimite începând cu versiunea 2.10.3.13.';
	@override String get spectrumK4Unavailable => 'Spectrul LAN al K4 nu poate fi recepționat. Se reîncearcă…';
	@override String get spectrumK4RemoteUnavailable => 'Spectrul la distanță al K4 nu poate fi recepționat';
	@override String get spectrumScopeRefused => 'Radioul a refuzat comenzile de scope';
	@override String get spectrumOutOfRange => 'Scope-ul radioului este setat în afara intervalului pe care îl poate afișa';
	@override String get spectrumBandUnsupported => 'Scope-ul radioului nu poate fi afișat pe această bandă';
	@override String spectrumCropped({required Object why}) => 'Decupat dintr-un baleiaj mai larg. ${why}';
	@override String spectrumCroppedCap({required Object max}) => '${max} baleiaje mai înguste ale acestui radio rulează deja';
	@override String get spectrumNoSweepToSpare => 'Radioul nu mai are niciun baleiaj disponibil';
	@override String get spectrumSweepFailed => 'Acest baleiaj mai îngust nu mai funcționează';
	@override String get civScopeAdjust => 'Ajustează automat bandscope-ul';
	@override String get civScopeAdjustApp => 'Lasă această aplicație să ajusteze bandscope-ul';
	@override String get civScopeAdjustRadio => 'Folosește setările de bandscope ale radioului așa cum sunt';
	@override String get spectrumSdrNoRadio => 'Se așteaptă frecvența radioului asociat…';
	@override String get spectrumSdrNotConnected => 'SDR-ul nu este conectat';
	@override String get spectrumSdrNoIf => 'Setează frecvența IF a radioului în setările acestui SDR';
	@override String get spectrumSdrUnreachable => 'SDR-ul nu se poate acorda unde este radioul sau alt program l-a acordat în altă parte';
	@override String get spectrumSdrServerClosed => 'Conexiunea cu serverul SDR s-a încheiat. Poate fi ocupat, fără niciun receptor atașat sau inaccesibil';
	@override String get sdrTuning => 'Intrare de antenă';
	@override String get sdrTuningDescription => 'De unde vine semnalul receptorului. Pe propria antenă se acordă singur ca să urmărească radioul; pe ieșirea IF a radioului rămâne pe IF.';
	@override String get sdrTuningIndependent => 'Propria antenă';
	@override String get sdrTuningIfTap => 'Ieșirea IF a radioului';
	@override String get sdrIfHz => 'Frecvența IF (Hz)';
	@override String get sdrIfHzDescription => 'Doar pentru o ieșire IF: frecvența pe care o arată scala radioului pe IF-ul său, cum ar fi 68330000 pe un FT-817.';
	@override String get sdrIfInverted => 'IF inversat';
	@override String get sdrGainDb => 'Amplificare (dB)';
	@override String get sdrGainDbDescription => 'Lasă gol pentru amplificarea automată a receptorului.';
	@override String get sdrOffsetHz => 'Decalaj de frecvență (Hz)';
	@override String get sdrOffsetHzDescription => 'Se adaugă la fiecare frecvență trimisă receptorului, pentru un upconverter: 125000000 pentru un Ham It Up.';
	@override String get sdrPpm => 'Corecție de frecvență (ppm)';
	@override String get rtlDirectSampling => 'Eșantionare directă';
	@override String get rtlDirectSamplingDescription => 'Pentru HF pe un RTL-SDR V3 fără upconverter. Un RTL-SDR V4 ajunge în HF fără ea.';
	@override String get rtlDirectSamplingOff => 'Oprit';
	@override String get rtlDirectSamplingI => 'Ramura I';
	@override String get rtlDirectSamplingQ => 'Ramura Q';
	@override String get rtlTcpNotAServer => 'Acesta nu este un server rtl_tcp';
	@override String get rtlTcpNotes => 'Aceasta se conectează la un **server rtl_tcp pe care îl rulezi tu** pe calculatorul în care este conectat dongle-ul.\n\n- **Pornește-l** cu `rtl_tcp -a 0.0.0.0` ca să-l poată accesa alte calculatoare; pe același calculator ajunge simplu `rtl_tcp`.\n- **Portul** este 1234, dacă nu l-ai pornit cu `-p`.\n- **Un singur program odată:** rtl_tcp servește un singur client. Aplicația se conectează doar cât timp este afișat un spectru și eliberează conexiunea la câteva secunde după ce acesta se închide.\n- **Pe Android**, aplicația *SDR driver* rulează același server pe telefon.';
	@override String get rspTcpNotes => 'Aceasta se conectează la un **server rsp_tcp pe care îl rulezi tu** pe calculatorul în care este conectat RSP-ul, cu API-ul SDRplay instalat acolo.\n\n- **Pornește-l** cu `rsp_tcp -a 0.0.0.0`.\n- **Portul** este 1234, dacă nu l-ai pornit cu `-p`.\n- **Un singur program odată:** serverul acceptă un singur client. Aplicația se conectează doar cât timp este afișat un spectru.';
	@override String get spyServerNoDevice => 'SpyServer-ul nu are niciun receptor atașat';
	@override String get spyServerNotAServer => 'Acesta nu este un SpyServer sau nu este o versiune cu care această aplicație poate comunica';
	@override String get spyServerGarbled => 'Nu s-a putut citi fluxul SpyServer-ului';
	@override String get spyServerNoSpectrum => 'SpyServer-ul nu trimite niciun spectru';
	@override String get spyServerGain => 'Treaptă de amplificare';
	@override String get spyServerGainDescription => 'De la 0 până la cea mai mare treaptă a receptorului. Lasă gol pentru a păstra amplificarea setată pe server. Doar primul program conectat la server o poate schimba.';
	@override String get sdrUsbSerial => 'Număr de serie';
	@override String get sdrUsbSerialDescription => 'Ce receptor să fie folosit, când sunt conectate mai multe. Lasă gol pentru a-l folosi pe primul găsit.';
	@override String get sdrUsbGain => 'Treaptă de amplificare';
	@override String get sdrUsbGainDescription => 'De la 0 la 21. Lasă gol pentru amplificarea automată a receptorului.';
	@override String sdrUsbOpenFailed({required Object why}) => 'Nu s-a putut deschide receptorul: ${why}';
	@override String get sdrUsbUnavailable => 'Acest build al aplicației nu poate folosi receptoare pe USB';
	@override String get sdrUsbSdrplayMissing => 'API-ul SDRplay nu este instalat. Instalează software-ul SDRplay pentru acest calculator, apoi încearcă din nou';
	@override String get sdrUsbSdrplayOnMac => 'Pe un Mac, un receptor SDRplay se conectează prin rsp_tcp: adaugă-l ca SDRplay prin rețea';
	@override String get sdrUsbLost => 'Receptorul s-a oprit. Mai este conectat?';
	@override String get sdrUsbNotes => 'Aceasta deschide receptorul pe USB-ul acestui calculator, fără să mai ruleze alt software.\n\n- **Un singur program îl poate folosi odată.** Închide mai întâi SDR#, SDR++ sau SpyServer.\n- **Pe Windows**, dacă nu este găsit, receptorul are nevoie de driverul WinUSB: instalează-l cu Zadig sau cu programul de instalare a driverului care vine cu SDR#.\n- **Pe Linux**, receptorul are nevoie de o regulă udev ca să poată fi deschis fără root, de exemplu în `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` pentru un Airspy R2 sau Mini și `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` pentru un Airspy HF+. Apoi deconectează-l și conectează-l din nou.';
	@override String get sdrUsbSdrplayNotes => 'Aceasta deschide un receptor SDRplay prin **API-ul SDRplay**, care vine cu software-ul SDRplay pentru Windows și Linux: instalează-l mai întâi.\n\n- **Un singur program îl poate folosi odată.** Închide mai întâi SDRuno, SDRconnect sau SDR++.\n- **Pe un Mac**, conectează în schimb receptorul prin `rsp_tcp` și adaugă-l ca SDRplay prin rețea.\n- Un RSPduo este folosit ca un singur receptor, pe primul său tuner.';
	@override String get spyServerNotes => 'Aceasta se conectează la **SpyServer de la Airspy**, care rulează pe calculatorul în care este conectat receptorul, sau la unul public.\n\n- **Portul** este 5555, dacă `spyserver.config` al serverului nu spune altceva.\n- **Serverul calculează spectrul** și trimite câteva zeci de kiloocteți pe secundă, așa că merge și prin internet.\n- **Doar primul program conectat poate reacorda receptorul.** Cât timp este conectat altul, afișajul arată doar ce este deja acordat pe receptor.\n- **Dacă se conectează și se deconectează imediat,** serverul este plin sau nu are niciun receptor atașat.';
	@override String get n3fjpNoRig => 'N3FJP nu are configurată nicio interfață radio, așa că aceasta urmează ce se tastează în N3FJP, nu un radio';
	@override String get winkeyerKeyPort => 'Ieșire de manipulare';
	@override String get winkeyerKeyPortDescription => 'În care dintre cele două mufe de ieșire ale keyer-ului este conectat radioul.';
	@override String winkeyerKeyPortLabel({required Object n}) => 'Port ${n}';
	@override String get winkeyerPtt => 'Folosește PTT-ul keyer-ului';
	@override String get winkeyerPttDescription => 'Activează linia PTT pe aceeași mufă, pentru un amplificator sau un radio care are nevoie de ea. Lasă dezactivat pentru un radio manipulat prin mufa de manipulator.';
	@override String get winkeyerNoAnswer => 'Niciun WinKeyer nu a răspuns pe acest port';
	@override String get winkeyerStoppedAnswering => 'WinKeyer-ul a încetat să răspundă în timpul transmiterii; mesajul a fost abandonat';
	@override String get icomControlPort => 'Port de control (UDP)';
	@override String get icomControlPortDescription => 'Portul de control (UDP) al radioului — 50001, dacă nu a fost schimbat în setările sale de rețea sau redirecționat către altul.';
	@override String get icomSerialPort => 'Port serial (UDP)';
	@override String get icomSerialPortDescription => 'Portul serial (UDP) al radioului — 50002, dacă nu a fost schimbat în setările sale de rețea sau redirecționat către altul.';
	@override String get icomPortsDiffer => 'Portul de control și cel serial trebuie să difere';
	@override String get radioUser => 'Nume de utilizator radio';
	@override String get radioPass => 'Parolă radio';
	@override String get radioLoginDescription => 'Autentificarea din Network → Remote a radioului, nu parola ta de WiFi.';
	@override String get radioUserRequired => 'Numele de utilizator pentru controlul de la distanță al radioului este obligatoriu';
	@override String get connectFailedBridgeClosed => 'Puntea a închis imediat legătura. Poate alt program de la stație ține portul radioului: un program de logare, WSJT-X sau rigctld.';
	@override String connectFailedBridgeSaid({required Object said}) => 'Puntea a închis imediat legătura, cu mesajul „${said}”.';
	@override String get connectFailedBusy => 'Dispozitivul este ocupat';
	@override String get connectFailedDenied => 'Acces refuzat';
	@override String get connectFailedDevice => 'Dispozitivul nu a fost găsit';
	@override String get connectFailedUnsupported => 'Niciun driver nu recunoaște cipul acestui adaptor USB. Dacă știi ce cip este, alege-l la „Driver cip USB” din Setări Avansate.';
	@override String get connectFailedLines => 'RTS/DTR nu au putut fi menținute cum au fost setate, așa că portul a fost închis. Poate alt program a lăsat activat handshaking-ul hardware — deconectează cablul și conectează-l din nou.';
	@override String get connectFailedNetwork => 'Nu se poate găsi radioul în rețea. Verifică adresa și dacă este pornit și accesibil.';
	@override String connectFailedListenPort({required Object port}) => 'Portul ${port} de pe acest dispozitiv este deja folosit. Închide orice altceva ascultă pe el sau schimbă portul.';
	@override String connectFailedListen({required Object port}) => 'Nu s-a putut asculta pe portul ${port}. Alege un port între 1024 și 65535.';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => 'Nu s-a putut asculta pe portul ${port}: ${detail}';
	@override String get gpsdNoDevice => 'gpsd nu are niciun receptor GPS';
	@override String gpsdSaid({required Object message}) => 'gpsd a refuzat: ${message}';
	@override String get gpsWaiting => 'Se așteaptă date NMEA';
	@override String connectFailedReplyPort({required Object port}) => 'Portul ${port} de pe acest dispozitiv este deja folosit, iar răspunsurile sosesc acolo. Închide orice altceva ascultă pe el — inclusiv alt nod PstRotator — sau schimbă portul.';
	@override String get connectFailedTimeout => 'Radioul nu a răspuns la timp. Verifică dacă este pornit și accesibil.';
	@override late final _Translations$settings$station$models$ro models = _Translations$settings$station$models$ro._(_root);
	@override late final _Translations$settings$station$transports$ro transports = _Translations$settings$station$transports$ro._(_root);
	@override String get troubleshootingTitle => 'Dacă radioul se conectează, dar nu afișează nicio frecvență';
	@override String get ft891Troubleshooting => 'Radioul primește comenzi, dar nu răspunde. Aproape întotdeauna este una dintre următoarele:\n\n- **CAT RTS dezactivat pe radio sau „Menține RTS activ” pornit.** Cu **CAT RTS** activat (meniul FT-891 **05-08**), radioul tace cât timp RTS este pe nivel jos — poate răspunde o dată la deschiderea portului, apoi nimic. Alegerea portului USB propriu al radioului pornește **Menține RTS activ** din Setări Avansate. Pe un Digirig, SignaLink sau pe majoritatea cablurilor făcute în casă, RTS este PTT, iar menținerea lui activă îți trece emițătorul în emisie: dezactivează în schimb CAT RTS pe radio.\n- **Viteza trebuie să corespundă** cu CAT RATE al radioului (meniul **05-06**). La nepotrivire, radioul trimite înapoi date fără sens sau nimic, fără să semnaleze vreo eroare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.';
	@override String get yaesuBinaryTroubleshootingTitle => 'Dacă radioul se conectează, dar nu afișează nicio frecvență';
	@override String get yaesuBinaryTroubleshooting => 'Acest radio folosește vechiul CAT Yaesu de cinci octeți și nu răspunde deloc când ceva nu e în regulă. Aproape întotdeauna este una dintre următoarele:\n\n- **Cablul trebuie să convertească nivelurile.** Mufa CAT din spate nu este nici RS-232, nici USB; are nevoie de un CT-62 sau de un adaptor echivalent. Un simplu cablu audio sau de date nu merge pentru CAT.\n- **Viteza trebuie să corespundă** cu meniul CAT RATE al radioului (**#14** pe un FT-817, **#19** pe un FT-857 sau FT-897). La nepotrivire, radioul nu trimite nimic înapoi și nu semnalează nicio eroare.\n- **Nu lăsa nimic să ridice RTS sau DTR pe acest port.** Pe majoritatea cablurilor pentru aceste radiouri, acele linii sunt PTT și manipulare. Excepția este o interfață mai veche alimentată din DTR: pentru ea activează **Menține DTR activ** din Setări Avansate.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n\nAcest driver a fost scris după tabelul CAT publicat de Yaesu și nu a fost testat pe niciunul dintre aceste radiouri. Dacă funcționează pe jumătate, merită raportat.';
	@override String get tenTecTroubleshootingTitle => 'Dacă radioul se conectează, dar nu afișează nicio frecvență';
	@override String get tenTecEagleTroubleshooting => '- **Portul USB-B din spate este legătura CAT.** Radioul apare ca port serial USB; pe Windows are nevoie de driverul USB to UART de la Ten-Tec, care apare în Device Manager ca „USB to UART (COMx)”.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis, la fel și programul Ten-Tec de actualizare a firmware-ului.\n- **Dacă setezi lățimea filtrului din aplicație, butonul BW nu o mai controlează** până când radioul este oprit și pornit din nou. Așa funcționează radioul.\n\nAcest driver a fost scris după ghidul de referință pentru programatori de la Ten-Tec. Dacă funcționează pe jumătate, merită raportat, împreună cu versiunea de firmware din meniul radioului.';
	@override String get tenTecOrionTroubleshooting => '- **Folosește un cablu serial DB-9 direct** la portul SERIAL DATA, nu unul null-modem.\n- **Această intrare menține RTS activ**, deoarece Orion folosește RTS și CTS pentru handshake. Pe o interfață care comandă PTT din RTS, cum ar fi un Digirig, dezactivează „Menține RTS activ” din Setări Avansate, altfel radioul emite imediat ce aplicația se conectează.\n- **CW din aplicație necesită keyer-ul intern al radioului pornit.** Cu el oprit, radioul ignoră ce trimite aplicația.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n\nAcest driver a fost scris după ghidul de referință pentru programatori de la Ten-Tec și nu a fost testat pe un Orion. Dacă funcționează pe jumătate, merită raportat, împreună cu versiunea de firmware din meniul radioului.';
	@override String get tenTecNoCw => 'Firmware-ul acestui radio nu acceptă CW din aplicație. Ten-Tec l-a adăugat în firmware-ul Orion 1.366.';
	@override String get tenTecKeyerOff => 'Keyer-ul intern al radioului este oprit, așa că ignoră CW-ul trimis din aplicație. Pornește keyer-ul din meniul radioului.';
	@override String get guohetecTroubleshootingTitle => 'Dacă radioul se conectează, dar nu afișează nicio frecvență';
	@override String get guohetecTroubleshooting => 'Q900 are două protocoale CAT, iar această intrare îl folosește pe cel nativ, nu imitația de FT-817. Alege aici **Guohetec Q900**, nu un FT-817 — imitația acceptă mai puține comenzi, iar radioul nu spune pe care îl folosește.\n\n- **Cablul USB-C este legătura CAT** și conectează și placa de sunet. Viteza nu contează pe el; portul ignoră orice valoare are setată.\n- **Nu lăsa nimic să ridice RTS sau DTR pe acest port.** Pe un cablu serial, acele linii sunt PTT și manipulare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n- **Un radio din a doua generație se comportă diferit** față de unul din prima. Apasă lung Menu, apoi About: HW 2.0 înseamnă a doua generație.\n\nAcest driver a fost scris după protocolul publicat de producător și nu a fost testat pe niciunul dintre aceste radiouri. Dacă funcționează pe jumătate, merită raportat.';
	@override String get thetisTroubleshootingTitle => 'Dacă radioul nu se conectează sau se conectează, dar nu urmărește';
	@override String get thetisTroubleshooting => 'Aceasta se conectează la **Thetis**, programul care controlează radioul, nu la radioul însuși: un ANAN nu are CAT propriu.\n\n- **Serverul CAT din Thetis trebuie să ruleze.** În Thetis, la Setup → Serial/Network/Midi CAT → Network, bifează **Server Running**. Nu este serverul TCI, care e altceva.\n- **Portul** este 13013, dacă nu l-ai schimbat acolo.\n- **De pe alt calculator**, serverul din Thetis trebuie să asculte pe adresa sa de rețea, nu pe 127.0.0.1, iar firewall-ul trebuie să lase portul să treacă.\n- **Puterea nominală** este cea scoasă la excitație maximă: 100 W pe majoritatea ANAN-urilor, 200 W pe 8000DLE, 10 W pe 10E. Aplicația setează puterea ca procent din ea.\n- **Mesajele CW pleacă prin keyer-ul CWX din Thetis.** Dacă unul nu pleacă, deschide fereastra CWX din Thetis și încearcă din nou.\n\nAceastă intrare a fost scrisă după referința CAT publicată pentru Thetis și nu a fost testată pe un radio. Dacă funcționează pe jumătate, merită raportat.';
	@override String get tciTroubleshootingTitle => 'Dacă radioul nu se conectează sau se conectează, dar nu urmărește';
	@override String get thetisTciTroubleshooting => 'Aceasta se conectează la **Thetis**, programul care controlează radioul, prin **TCI**, nu la radioul însuși: un ANAN nu are CAT propriu. **Serverul TCI** din Thetis trebuie să ruleze; se configurează în Setup-ul din Thetis, separat de serverul său CAT TCP/IP. Spectrul benzii necesită Thetis 2.10.3.13 sau mai nou.';
	@override String get expertSdrTciTroubleshooting => 'Aceasta se conectează la **ExpertSDR3**, programul care controlează radioul, prin **TCI**. **Serverul TCI** din ExpertSDR3 trebuie activat în setările sale.';
	@override String get tciTroubleshooting => '- **Portul** este 50001, dacă nu l-ai schimbat acolo. ExpertSDR2 folosea 40001.\n- **De pe alt calculator**, serverul trebuie să asculte pe adresa sa de rețea, nu pe 127.0.0.1, iar firewall-ul trebuie să lase portul să treacă.\n- **Puterea nominală** este cea scoasă la excitație maximă. Aplicația setează puterea ca procent din ea.\n\nAceastă intrare a fost scrisă după specificația TCI și nu a fost testată pe un radio. Dacă funcționează pe jumătate, merită raportat.';
	@override String get yaesuTroubleshootingTitle => 'Dacă radioul se conectează, dar nu afișează nicio frecvență';
	@override String get yaesuTroubleshooting => 'Radioul primește comenzi, dar nu răspunde. Aproape întotdeauna este una dintre următoarele:\n\n- **CAT RTS trebuie să fie OFF pe radio.** Când e activat, radioul așteaptă o linie de handshake pe care aplicația o ține jos. Pe un Digirig, SignaLink sau pe majoritatea cablurilor făcute în casă, aceeași linie este PTT, așa că ridicarea ei ți-ar trece emițătorul în emisie. Pe portul USB propriu al radioului, alternativa este **Menține RTS activ** din Setări Avansate. Locul acestei setări diferă de la model la model (meniul **05-08** pe un FT-891).\n- **Viteza trebuie să corespundă** cu meniul CAT RATE al radioului. La nepotrivire, radioul trimite înapoi date fără sens sau nimic, dar niciodată o eroare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n- **Modurile urmează tabelul FT-891.** Cea mai mare parte a gamei Yaesu îl respectă, dar un radio care își numerotează modurile altfel va afișa și va seta modul greșit pentru acestea. Frecvența nu este afectată.';
	@override String get ftdx3000Troubleshooting => '**Meniul 037 CAT SELECT trebuie să fie pe USB** pentru CAT prin portul USB al radioului; dacă e setat pe RS232C, CAT este pe mufa din spate.\n\nAceastă intrare a fost scrisă după documentația CAT publicată și nu a fost încercată pe un FTDX3000. Dacă funcționează doar pe jumătate, merită să ne raportezi.';
	@override String get yaesuRs232Troubleshooting => 'Radioul primește comenzi, dar nu răspunde. Aproape întotdeauna este una dintre următoarele:\n\n- **Mufa CAT este RS-232.** Are nevoie de un adaptor USB-serial și de un cablu DB-9 direct — un cablu null-modem inversează liniile, iar radioul nu primește absolut nimic.\n- **CAT RTS trebuie să fie OFF pe radio.** Când e activat, radioul așteaptă o linie de handshake pe care aplicația o ține jos, dacă nu este pornită opțiunea **Menține RTS activ** din Setări Avansate.\n- **Viteza trebuie să corespundă** cu meniul CAT RATE al radioului. La nepotrivire, radioul trimite înapoi date fără sens sau nimic, dar niciodată o eroare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n\nAceastă intrare a fost scrisă după documentația CAT publicată și nu a fost încercată pe niciunul dintre aceste radiouri. Dacă funcționează doar pe jumătate, merită să ne raportezi.';
	@override String get yaesuUsbTroubleshooting => 'Radioul primește comenzi, dar nu răspunde. Aproape întotdeauna este una dintre următoarele:\n\n- **Folosește primul dintre cele două porturi USB ale radioului.** CAT este de obicei pe primul (portul COM **Enhanced** pe Windows); al doilea (**Standard**) este pentru PTT și manipulare. Selectorul indică primul port ori de câte ori le poate deosebi.\n- **CAT RTS oprit pe radio sau Menține RTS activ pornit.** Cu meniul **CAT RTS** al radioului activat, acesta tace cât timp RTS este jos — poate răspunde o dată la deschiderea portului, apoi nimic. Alegerea portului USB propriu al radioului pornește **Menține RTS activ** din Setări Avansate. Pe un Digirig, SignaLink sau pe majoritatea cablurilor făcute în casă, RTS este PTT, iar ținerea lui sus îți trece emițătorul în emisie: dezactivează în schimb CAT RTS pe radio.\n- **Viteza trebuie să corespundă** cu meniul CAT RATE al radioului. La nepotrivire, radioul trimite înapoi date fără sens sau nimic, dar niciodată o eroare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.';
	@override String get k4SerialNotes => 'Conectează mufa USB-B (PC) din spatele K4. Atât USB-PC1, cât și USB-PC2 funcționează pentru CAT; alege un port nefolosit și potrivește-i setarea Serial USB-PCn: Baud Rate de pe radio. Această aplicație completează 38400; schimb-o dacă e nevoie. O altă aplicație trebuie să folosească celălalt port sau Ethernet.\n\nAceastă conexiune controlează radioul și keyer-ele lui; nu trimite audio către această aplicație.';
	@override String get k4TcpNotes => 'Conectează mufa Ethernet a K4 la rețeaua locală. Introdu numele de gazdă sau adresa IP și portul CAT 9200. Această aplicație folosește aceeași gazdă pe portul fix 9201 când este vizibil un panadapter sau un waterfall; schimbarea portului CAT nu schimbă portul de spectru.\n\nSpectrul arată receptorul principal. Controalele lui de zoom, de ajustare a referinței și de viteză afectează doar afișarea din această aplicație. Streamingul audio nu este suportat.';
	@override String get k4PowerTimeout => 'Puterea K4 nu a fost schimbată, deoarece radioul nu a confirmat intervalul de ieșire. Încearcă din nou.';
	@override String get k4RemoteNotes => 'Activează accesul la distanță pe K4 și introdu parola lui de rețea. Main și Sub împart o singură conexiune criptată pentru controlul radio și spectru. Portul implicit este 9204; introdu portul redirecționat când te conectezi de la distanță.\n\nRedarea audio și streamingul de microfon nu sunt suportate.';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'Receptorul Sub al K4 este oprit';
	@override String get k4RemotePasswordRequired => 'Introdu parola de rețea a K4 pentru o conexiune securizată.';
	@override String get k4RemoteHandshakeFailed => 'K4 nu a putut stabili o conexiune securizată. Verifică parola de rețea și setările de acces la distanță.';
	@override String get k4RemoteUnreachable => 'Conexiunea securizată a K4 nu a putut fi accesată. Verifică adresa, portul și setările de acces la distanță.';
	@override String get k4PowerRange => 'Puterea K4 trebuie să fie 0,1–110 W sau 0,0001–0,01 W când ieșirea de miliwați a transverterului este activă.';
	@override String get k3CwVoxOff => 'VOX este oprit pentru CW, așa că radioul generează doar sidetone. Apasă scurt VOX pe radio pentru a intra în eter.';
	@override String get elecraftTroubleshootingTitle => 'Dacă radioul se conectează, dar nu afișează nicio frecvență';
	@override String get elecraftTroubleshooting => 'Radiourile Elecraft vorbesc CAT Kenwood, iar un KX2 și un KX3 au fost ambele încercate astfel — VFO în ambele direcții, schimbarea modului și zero-beat CW, toate funcționează.\n\nDacă radioul nu răspunde, aproape întotdeauna este una dintre următoarele:\n\n- **Viteza trebuie să corespundă** cu rata setată la **RS232** în meniul radioului. Acestea vin din fabrică pe 38400. La nepotrivire, radioul trimite înapoi date fără sens sau nimic, dar niciodată o eroare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n\n**Dacă frecvența este corectă, dar modul este greșit**, spune-ne. Intrările KX2 și KX3 citesc modul dintr-o poziție din răspunsul de stare al radioului, pe care am stabilit-o după radiourile văzute de noi, iar un firmware care îl pune în altă parte poate ajunge la noi doar printr-un raport.\n\nK3 nu a fost raportat încă nici într-un sens, nici în altul, așa că te rugăm să ne spui ce se întâmplă dacă folosești unul. K4 are propria intrare.';
	@override String get lab599TroubleshootingTitle => 'Dacă radioul se conectează, dar nu afișează nicio frecvență';
	@override String get lab599Troubleshooting => 'Gama TX-500 vorbește CAT Kenwood. Frecvența și modul au fost încercate printr-un LiNK500MP; puterea și instrumentele de măsură sunt scrise după referința CAT a Lab599, așa că te rugăm să raportezi ce se întâmplă, oricum ar fi.\n\n- **Viteza trebuie să corespundă** cu setarea CAT a radioului, 9600 dacă nu ai schimbat-o. La nepotrivire, radioul trimite înapoi date fără sens sau nimic, dar niciodată o eroare.\n- **Alege protocolul CAT pe radio.** TS-2000 acoperă frecvența, modul și puterea. LAB599 permite în plus aplicației să treacă radioul pe DIG, să vadă când emite în DIG și să citească tensiunea de alimentare.\n- **Printr-un LiNK500MP**, ține apăsat butonul VFO cam trei secunde pentru a preda controlul CAT interfeței.\n- **Setează modul LiNK500MP potrivit conexiunii**: Mode 3 pentru Bluetooth, Mode 4 pentru Bluetooth LE. În orice alt mod, o scanare Bluetooth LE nu îl găsește.\n- **Prin Bluetooth**, LiNK500MP se împerechează ca două porturi seriale și doar unul transportă CAT. Dacă radioul tace, alege-l pe celălalt.';
	@override String get lab599TroubleshootingIos => 'Gama TX-500 vorbește CAT Kenwood. Frecvența și modul au fost încercate printr-un LiNK500MP; puterea și instrumentele de măsură sunt scrise după referința CAT a Lab599, așa că te rugăm să raportezi ce se întâmplă, oricum ar fi.\n\n- **Setează LiNK500MP pe Mode 4**, modul lui Bluetooth LE, înainte de a-l căuta. În orice alt mod, un iPhone sau un iPad nu îl poate găsi.\n- **Predă controlul CAT către LiNK500MP**: ține apăsat butonul VFO al radioului cam trei secunde.\n- **Alege protocolul CAT pe radio.** TS-2000 acoperă frecvența, modul și puterea. LAB599 permite în plus aplicației să treacă radioul pe DIG, să vadă când emite în DIG și să citească tensiunea de alimentare.';
	@override String get rgoTroubleshootingTitle => 'Dacă radioul se conectează, dar nu afișează nicio frecvență';
	@override String get rgoTroubleshooting => 'RGO ONE vorbește CAT Kenwood prin portul USB, cu firmware 1.11 sau mai nou (meniul 37 îți arată versiunea). Frecvența, modul, emisia, puterea, S-metrul și manipularea CW au fost toate încercate pe radio.\n\n- **Folosește portul USB.** Apare ca port serial și răspunde la orice viteză: meniul 22 setează doar viteza portului CAT TTL din spate.\n- **Lasă oprite Menține RTS activ și Menține DTR activ** (din Setări Avansate). Cu meniurile 32 și 33 pornite, radioul manipulează CW prin DTR și emite pe RTS.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.';
	@override String get kenwoodTroubleshootingTitle => 'Dacă radioul se conectează, dar nu afișează nicio frecvență';
	@override String get kenwoodTroubleshooting => 'Acest driver este verificat pe TS-590SG și TS-480 de la Kenwood, QMX și QCX-mini de la QRP Labs și KX2 și KX3 de la Elecraft. Restul gamei este scris după referințe CAT publicate, așa că te rugăm să raportezi ce se întâmplă, oricum ar fi.\n\nDacă radioul nu răspunde, aproape întotdeauna este una dintre următoarele:\n\n- **Viteza trebuie să corespundă** cu meniul CAT al radioului. La nepotrivire, radioul trimite înapoi date fără sens sau nimic, dar niciodată o eroare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n- **Unele radiouri au nevoie de CAT activat** în meniu înainte să răspundă în vreun fel.\n- **Radiourile Kenwood așteaptă RTS**: portul lor CAT îl folosește ca handshake, așa că Menține RTS activ (din Setări Avansate) trebuie să fie pornit. O conexiune configurată înainte ca opțiunea să fie pornită implicit o poate avea oprită. Pe un Digirig sau pe alt cablu care comandă PTT din RTS, oprește-o, altfel radioul emite.\n\n**Mai multe front-end-uri SDR vorbesc același protocol**, așa că merită să încerci această intrare și pentru ele; radiourile Elecraft sunt listate separat, la Elecraft. Dacă frecvența este corectă, dar modul este greșit sau lipsește, aceasta este singura parte care diferă în cadrul gamei — aplicația îl deduce din radio și, la nevoie, îl întreabă direct, așa că modul poate doar să apară cu întârziere.';
	@override String get statusConnected => 'Conectat';
	@override String get statusLost => 'Deconectat';
	@override String get notConfigured => 'Neconfigurat';
	@override String get currentConfiguration => 'Configurația Curentă';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => 'Mesajele așteaptă în coadă în loc să întrerupă';
	@override String get so2rQueueMessagesDescription => 'Cu două radiouri, un mesaj pentru unul dintre ele așteaptă cât timp celălalt emite, în loc să-l oprească.';
	@override String get so2rSwitch => 'Comutator SO2R';
	@override String so2rSwitchBuiltIn({required Object radio}) => 'Integrat în ${radio}';
	@override String get so2rSwitchComputer => 'Acest Calculator';
	@override String get so2rSwitchSettings => 'Setări comutator SO2R';
	@override String get so2rStereo => 'Stereo: Radio A în stânga, Radio B în dreapta';
	@override String get so2rListenWhileTransmitting => 'Ascultă celălalt radio în timpul emisiei';
	@override String get noRadioBSelected => 'Niciun Radio B selectat';
	@override String get radioMode => 'Mod Radio';
	@override String get keyerNotSupported => 'Nu este suportat de radioul curent';
	@override String get catControlPreferences => 'Preferințe Control CAT';
	@override String get chooseTransceiver => 'Alege transceiverul';
	@override String get configurationSection => 'Mai multe detalii';
	@override String get noTransceiverSelected => 'Niciun transceiver selectat';
	@override String makeMainVfo({required Object name}) => 'Folosește ${name} pentru VFO-ul principal';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		zero: 'Niciun transceiver',
		one: '${count} transceiver',
		few: '${count} transceivere',
		other: '${count} de transceivere',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} antenă',
		few: '${count} antene',
		other: '${count} de antene',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} alt dispozitiv',
		few: '${count} alte dispozitive',
		other: '${count} de alte dispozitive',
	);
	@override String get equipmentInventory => 'Inventar Echipamente';
	@override String get equipmentInUse => 'Controale Radio';
	@override String get noTransceiver => 'Niciunul';
	@override String get peerRadioNotAvailable => 'Indisponibil';
	@override String peerRadioOnDevice({required Object device}) => 'Pe ${device}';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} este pe alt dispozitiv';
	@override String peerRadioElsewhereMessage({required Object device}) => 'Acest radio este conectat la ${device}. Conexiunea și setările lui se configurează pe acel dispozitiv.';
	@override String get antennaInUse => 'Antena Folosită';
	@override String get loggedKey => 'Manipulatorul Folosit';
	@override String get chooseLocationSource => 'Alege de unde vine locația';
	@override String locationFromThis({required Object name}) => 'Ia locația de la ${name}';
	@override late final _Translations$settings$station$systemLocation$ro systemLocation = _Translations$settings$station$systemLocation$ro._(_root);
	@override String get scopeInUse => 'Spectru de la';
	@override String get scopeRadiosOwn => 'Scope-ul propriu al radioului';
	@override String get split => 'Split';
	@override String get splitSwap => 'Inversează A/B';
	@override String get splitCopy => 'Copiază A în B';
	@override String get splitMode => 'Mod';
	@override String get splitNormal => 'Normal';
	@override String get splitNormalDetail => 'Normal (RX pe A, TX și acord pe B)';
	@override String get splitRunning => 'Running';
	@override String get splitRunningDetail => 'Running (RX și acord pe A, TX pe B)';
	@override String get secondReceiver => 'Al Doilea Receptor';
	@override String get secondReceiverFollows => 'Al Doilea Receptor Urmează';
	@override String get secondReceiverFollowsNothing => 'Nimic, se acordă independent';
	@override String get secondReceiverFollowsReceive => 'Frecvența de recepție';
	@override String get secondReceiverFollowsTransmit => 'Frecvența de emisie';
	@override String get keyInUse => 'Manipulare CW';
	@override String get phoneKeying => 'Keyer de Fonie';
	@override String get phoneKeyingNone => 'Niciunul';
	@override String phoneKeyingRadio({required Object radio}) => 'Memoriile din ${radio}';
	@override String get phoneKeyingComputer => 'Audio din acest calculator';
	@override String get phoneKeyingComputerWords => 'Audio și cuvinte din acest calculator';
	@override String get phoneKeyingOff => 'Keyer-ul de fonie este oprit';
	@override String get computerVoiceSettings => 'Audio Calculator';
	@override String get cwKeyingOptions => 'Opțiuni Manipulare CW';
	@override String get noneSelected => 'Niciunul';
	@override String get moreSettings => 'Mai Multe Setări';
	@override String get icomCivTroubleshootingTitle => 'Dacă apar două porturi seriale pentru același radio';
	@override String get icomCivTroubleshooting => 'Mai multe radiouri Icom, printre care IC-705, prezintă **două** porturi seriale USB simultan (Icom le numește Port A și Port B), ambele setate implicit pe CI-V. Nici această aplicație, nici sistemul tău de operare nu le pot deosebi dincolo de atât: același ID USB de producător/produs apare pur și simplu de două ori, uneori marcat aici cu sufixul `#2`. **Port A este de obicei cel corect** — în mod normal, primul listat de sistemul de operare sau de browser, iar acolo unde această aplicație poate deosebi cele două porturi, îl marchează ca sugerat. Dacă comenzile pleacă și radioul nu răspunde niciodată, încearcă apoi celălalt port.';
	@override String get civAddressTroubleshootingTitle => 'Dacă radioul nu răspunde deloc';
	@override String get civAddressTroubleshooting => '- **Adresa CI-V trebuie să corespundă** cu meniul radioului. Această intrare completează adresa cu care vine modelul din fabrică, dar un radio care împarte o magistrală CI-V este exact cazul în care aceasta se schimbă. Un cadru trimis la adresa greșită este ignorat în tăcere, ceea ce arată exact ca un cablu defect.\n- **Viteza trebuie să corespundă** cu CI-V BAUD RATE al radioului (pe USB, CI-V USB Baud Rate). Setează radioul la același număr afișat aici, **nu pe Auto**. Pe Auto, unele radiouri, printre care IC-7300, se conectează și apoi nu mai răspund după aproximativ un minut.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **Adresa CI-V trebuie să corespundă** cu meniul radioului. Această intrare completează adresa cu care vine modelul din fabrică, dar un radio care împarte o magistrală CI-V este exact cazul în care aceasta se schimbă. Un cadru trimis la adresa greșită este ignorat în tăcere, ceea ce arată exact ca un cablu defect.\n${speed}\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.';
	@override String get icomUsbSpeedFollows => '- **Nu există nicio viteză de setat.** Prin USB, acest radio comunică la orice viteză folosește calculatorul, iar această intrare folosește întotdeauna 115200, viteza de care are nevoie scope-ul.';
	@override String get ic7610UsbSpeed => '- **Setează CI-V USB Baud Rate la 115200**, viteza pe care această intrare o folosește întotdeauna, deoarece scope-ul are nevoie de ea — **nu pe Auto**. Un radio setat pe orice altă viteză răspunde cu tăcere.';
	@override String get civTransceiveTitle => 'Dacă aplicația urmărește radioul cu întârziere';
	@override String get civTransceive => 'Dacă aplicației îi trebuie câteva secunde să afișeze o schimbare de frecvență sau de mod făcută pe radio, pornește setarea **CI-V Transceive** a radioului (pe majoritatea modelelor actuale, la SET > Connectors > CI-V). Cu ea pornită, radioul raportează fiecare schimbare în momentul în care are loc. Cu ea oprită, aplicația vede o schimbare doar la următoarea interogare, la fiecare câteva secunde.';
	@override String get ic7300Mk2Note => '\n- **IC-7300 MK2** vine din fabrică cu adresa `B6`, nu cu `94`, cea completată aici — alege în schimb intrarea IC-7300 MK2.';
	@override String get ic705PortNote => '\n- **IC-705** prezintă două porturi seriale USB, ambele numite după radio. CI-V este pe **primul** dintre ele, pe care selectorul îl indică ori de câte ori le poate deosebi.';
	@override String get ic7760PortNote => '\n- **IC-7760** vorbește CI-V pe **Port A** dintre cele două porturi seriale USB pe care le prezintă.';
	@override String get x6100PortNote => '\n- **X6100** vorbește CI-V pe portul **DEV** — al doilea dintre cele două porturi seriale pe care le prezintă și cel indicat de selector.';
	@override String get rigctldTroubleshootingTitle => 'Dacă aplicația nu se poate conecta';
	@override String get rigctldTroubleshooting => 'Aceasta se conectează la un **daemon rigctld pe care îl rulezi tu**, nu direct la radio — backend-ul Hamlib comunică cu radioul și suportă sute de modele.\n\n- **Daemonul trebuie să ruleze deja**, de ex. `rigctld -m 1035 -r /dev/ttyUSB0`. Află numărul de model al radioului tău cu `rigctl -l`.\n- **De pe alt calculator**, pornește-l cu `-T 0.0.0.0`: implicit, rigctld acceptă conexiuni doar de pe calculatorul pe care rulează.\n- **Portul** este 4532, dacă nu ai pornit daemonul cu `-t`.\n- După conectare, o frecvență lipsă înseamnă de obicei că daemonul însuși nu poate ajunge la radio. Testează-l cu `rigctl -m 2 f` pe calculatorul daemonului.';
	@override String get flrigTroubleshootingTitle => 'Dacă aplicația nu se poate conecta';
	@override String get flrigTroubleshooting => 'Aceasta se conectează la un **program flrig pe care îl rulezi tu**, nu direct la radio — flrig comunică cu radioul și suportă majoritatea mărcilor și modelelor.\n\n- **flrig trebuie să ruleze deja**, cu transceiverul configurat și conectat.\n- **Portul** este 12345, dacă nu l-ai schimbat în configurația flrig (Config → Setup → Server).\n- **De pe alt calculator**, asigură-te că serverul flrig este accesibil. Ascultă pe toate interfețele, dar firewall-ul tău s-ar putea să nu fie de acord.\n- După conectare, o frecvență lipsă înseamnă de obicei că flrig însuși nu poate accesa radioul. Verifică dacă afișajul flrig urmărește butonul de acord.';
	@override String get hrdTroubleshootingTitle => 'Dacă aplicația nu se poate conecta';
	@override String get hrdTroubleshooting => 'Aceasta se conectează la **Rig Control din Ham Radio Deluxe, care rulează pe calculatorul tău**, nu direct la radio — HRD comunică cu radioul.\n\n- **Rig Control trebuie să ruleze deja** și să fie conectat la radio.\n- **Serverul său IP trebuie să fie activat.** Rig Control comunică cu alte programe doar prin el.\n- **Portul** este 7809, dacă nu l-ai schimbat în setările serverului IP.\n- **De pe alt calculator**, asigură-te că firewall-ul permite conexiunea.\n\nAceastă intrare a fost scrisă după descrierile publicate ale protocolului HRD și nu a fost testată cu HRD. Dacă funcționează doar pe jumătate, merită să ne spui.';
	@override String get n3fjpTroubleshootingTitle => 'Dacă aplicația nu se poate conecta';
	@override String get n3fjpTroubleshooting => 'Aceasta se conectează la **un program de logare N3FJP care rulează pe calculatorul tău**, nu direct la radio — N3FJP comunică cu radioul.\n\n- **API-ul programului trebuie să fie activat**: Settings → Application Program Interface, bifează **TCP API Enabled**.\n- **Portul** este 1100, dacă nu l-ai schimbat acolo.\n- **N3FJP trebuie să aibă configurată o interfață radio** pentru a urmări sau acorda radioul. Fără ea, raportează doar ce se tastează în fereastra sa de introducere.\n- N3FJP raportează doar banda, modul și frecvența: fără putere, fără starea de emisie.\n\nAceastă intrare a fost scrisă după API-ul publicat de N3FJP și nu a fost testată cu N3FJP. Dacă funcționează doar pe jumătate, merită să ne spui.';
	@override String get commanderTroubleshootingTitle => 'Dacă aplicația nu se poate conecta';
	@override String get commanderTroubleshooting => 'Aceasta se conectează la **DXLab Commander, care rulează pe calculatorul tău**, nu direct la radio — Commander comunică cu radioul.\n\n- **Commander trebuie să ruleze deja** și să fie conectat la radio.\n- **Serviciul său de rețea trebuie să fie activat**: butonul **Net Serv** din panoul Radio al ferestrei Configuration din Commander.\n- **Portul** este 52002, al treilea port din blocul care începe la **Base Port** din Net Serv (52000, dacă nu l-ai schimbat).\n- **De pe alt calculator**, asigură-te că firewall-ul permite conexiunea.\n\nAceastă intrare a fost scrisă după mesajele TCP publicate de Commander și nu a fost testată cu Commander. Dacă funcționează doar pe jumătate, merită să ne spui.';
	@override String get ic705TroubleshootingTitle => 'Dacă radioul nu răspunde deloc';
	@override String get ic705Troubleshooting => 'Radioul are o **singură** sesiune de control la distanță. Când autentificarea este ignorată, aproape întotdeauna altceva o folosește.\n\n- **Închide orice alt client.** wfview sau RS-BA1 conectat la același radio ocupă acea sesiune, iar autentificarea de aici este pur și simplu ignorată cât timp o ocupă.\n- **Verifică setările de rețea ale radioului.** WLAN trebuie să fie activ, radioul trebuie să fie în aceeași rețea, iar funcția lui de control la distanță (Network) trebuie să fie activată.\n- **Porturile trebuie să corespundă** cu Control Port și Serial Port (UDP) ale radioului sau cu porturile redirecționate către ele. Un port greșit primește doar tăcere, la fel ca un radio oprit.\n- **Oprește și repornește WLAN-ul radioului** dacă rămâne blocat. Asta eliberează sigur o sesiune blocată pe radio.\n\nO **parolă greșită este refuzată explicit**, nu primește tăcere. Dacă ai ajuns aici în loc de un mesaj „respins”, parola nu este problema.';
	@override String get icomLanTroubleshooting => 'Radioul are o **singură** sesiune de control la distanță. Când autentificarea este ignorată, aproape întotdeauna altceva o folosește.\n\n- **Închide orice alt client.** wfview, RS-BA1 sau Remote Utility de la Icom conectat la același radio ocupă acea sesiune, iar autentificarea de aici este pur și simplu ignorată cât timp o ocupă.\n- **Verifică setările de rețea ale radioului.** Portul său LAN trebuie să fie conectat la aceeași rețea ca acest dispozitiv, **Network Control** trebuie să fie activat, iar numele de utilizator și parola trebuie să fie configurate pe radio ca utilizator de rețea.\n- **Porturile trebuie să corespundă** cu Control Port și Serial Port (UDP) ale radioului sau cu porturile redirecționate către ele. Un port greșit primește doar tăcere, la fel ca un radio oprit.\n- **Dacă se conectează, dar nu răspunde niciodată**, adresa CI-V de aici trebuie să corespundă cu meniul CI-V ADDRESS al radioului. Această intrare completează adresa cu care vine modelul din fabrică.\n- **Oprește și pornește radioul** dacă rămâne blocat.';
	@override String get statusStale => 'Nu răspunde';
	@override String get statusDisconnected => 'Neconectat';
	@override String get statusConnecting => 'Se conectează…';
	@override String get statusDisconnecting => 'Se deconectează…';
	@override String get statusError => 'Conectarea a eșuat';
	@override String get currentRadioSettings => 'Setările curente ale radioului';
	@override String get antennaBands => 'Benzi';
	@override String get antennaType => 'Tip de antenă';
	@override String get antennaTypeRequired => 'Alege un tip de antenă';
	@override late final _Translations$settings$station$antennaTypes$ro antennaTypes = _Translations$settings$station$antennaTypes$ro._(_root);
	@override String get keyType => 'Tip de manipulator';
	@override String get keyTypeRequired => 'Alege un tip de manipulator';
	@override late final _Translations$settings$station$keyTypes$ro keyTypes = _Translations$settings$station$keyTypes$ro._(_root);
	@override String get softwareIntermediaries => 'Intermediari Software';
	@override String get otherBrands => 'Alte Mărci';
	@override String get otherEquipment => 'Alte Echipamente (Antene, Manipulatoare etc.)';
	@override String get developmentTools => 'Instrumente de Dezvoltare';
	@override String get newAntenna => 'Antenă Nouă';
	@override String get newKey => 'Manipulator Nou';
	@override String get newKeyer => 'WinKeyer (K1EL sau compatibil)';
	@override String get newMidiController => 'Controler MIDI';
	@override String get newGpsReceiver => 'Receptor GPS (USB, Serial sau Rețea)';
	@override String get newGpsd => 'gpsd (Daemon GPS)';
	@override late final _Translations$settings$station$midi$ro midi = _Translations$settings$station$midi$ro._(_root);
	@override String keyViaRadio({required Object radio}) => 'Keyer CAT în ${radio}';
	@override String keyOnDevice({required Object device}) => 'Manipulator pe ${device}';
	@override String get trackStationInfo => 'Înregistrează Informațiile Stației la Fiecare QSO';
	@override String get includeStationInfoInAdif => 'Include în exporturile ADIF';
	@override String get whatToTrack => 'Ce se înregistrează?';
	@override String get trackFieldRig => 'Transceiver';
	@override String get trackFieldPower => 'Putere';
	@override String get watts => 'Wați';
	@override String get trackFieldAntenna => 'Antenă';
	@override String get trackFieldKey => 'Manipulator CW';
	@override String get placeholderConnectDelay => 'Întârziere la conectare (ms)';
	@override String get placeholderConnectDelayDescription => 'Cât durează handshake-ul simulat. Gol sau 0 înseamnă conectare instantanee.';
	@override String get placeholderDropAfter => 'Deconectare după (secunde)';
	@override String get placeholderDropAfterDescription => 'Închide singur conexiunea, pentru a testa reconectarea. Gol sau 0 nu deconectează niciodată.';
	@override String get placeholderFailConnect => 'Eșuează mereu la conectare';
	@override String get placeholderConnectFailure => 'Acest echipament a fost setat să refuze conexiunea';
	@override String get placeholderFreq => 'Frecvență (kHz)';
	@override String get placeholderFreqDescription => 'Frecvența de pornire a acestui radio. Apoi raportează orice frecvență pe care i-o setează aplicația.';
	@override String get placeholderMode => 'Mod';
	@override String get placeholderModeDescription => 'Modul în care pornește acest radio, de ex. USB, CW, FT8.';
	@override String get placeholderPower => 'Putere (wați)';
	@override String get placeholderPurpose => 'Folosește acest radio ca să ții evidența transceiverului pe care îl folosești, pentru jurnal';
	@override String get placeholderReplyDelay => 'Întârziere la răspuns (ms)';
	@override String get placeholderReplyDelayDescription => 'Cât îi ia acestui radio să raporteze o schimbare. Gol sau 0 înseamnă răspuns imediat.';
	@override String get cwKeyerField => 'Keyer CW prin CAT';
	@override String get cwKeyerFieldDescription => 'Dacă acest radio manipulează CW din text prin CAT. Dezactivat pentru un radio pe care aplicația nu îl cunoaște.';
	@override String get voiceMemories => 'Memorii vocale';
	@override String get voiceMemoriesDescription => 'Câte memorii vocale redă radioul prin CAT. 0 pentru niciuna.';
	@override String get voiceMemoriesInvalid => 'Un număr întreg, 0 sau mai mare';
	@override String get provides => 'Oferă';
	@override String get providesScope => 'Spectru de Bandă';
	@override String get providesKeyer => 'Keyer CW';
	@override String get providesVoice => 'Keyer Vocal';
	@override String get providesSwitch => 'Comutator de Antenă';
	@override String get providesRotator => 'Rotor';
	@override String get providesAudioMixer => 'Mixer Audio';
	@override String get providesSo2rController => 'Controler SO2R';
	@override String get providesAntenna => 'Antenă';
	@override String get providesKey => 'Manipulator CW';
	@override String get yaesuMeterCapture => 'Capturează citirile instrumentelor';
	@override String get yaesuBinaryMeterCaptureDescription => 'Citește instrumentul de putere de ieșire și indicatorul de SWR ridicat ale radioului în timpul emisiei și scrie valorile brute în jurnalul de diagnostic. Pentru construirea scalei pe care Yaesu nu o publică — valorile nu sunt afișate ca instrumente.';
	@override String get kenwoodMeterCaptureDescription => 'Citește S-metrul radioului în timpul recepției și instrumentele de putere, SWR, COMP și ALC în timpul emisiei și scrie valorile brute în jurnalul de diagnostic. Pentru construirea scalelor pe care Kenwood nu le publică.';
	@override String get yaesuMeterCaptureDescription => 'Citește instrumentele PO, SWR și ALC ale radioului în timpul emisiei și scrie valorile brute în jurnalul de diagnostic. Pentru construirea scalei pe care Yaesu nu o publică — valorile nu sunt afișate ca instrumente.';
	@override String get telemetryInterval => 'Interval de citire a instrumentelor (ms)';
	@override String get telemetryIntervalDescription => 'Cât de des se citesc instrumentele radioului în timpul emisiei. Lasă gol pentru cea mai mare viteză pe care o suportă această conexiune, până la 200 ms.';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => 'Un număr întreg de milisecunde, de la ${min} la ${max}';
	@override String get pollInterval => 'Interval de interogare în repaus (ms)';
	@override String pollIntervalDescription({required Object fallback}) => 'Cât de des se cer radioului frecvența și modul cât timp niciunul nu se schimbă. Lasă gol pentru ${fallback} ms.';
	@override String pollIntervalInvalid({required Object min, required Object max}) => 'Un număr întreg de milisecunde, de la ${min} la ${max}';
	@override String get ratedPower => 'Putere nominală (W)';
	@override String get ratedPowerDescription => 'Puterea pe care o scoate acest radio la excitație maximă. Programul său SDR setează puterea ca procent din aceasta. Lasă gol pentru 100 W.';
	@override String ratedPowerInvalid({required Object max}) => 'Un număr întreg de wați, de la 1 la ${max}';
	@override String get advancedSettings => 'Setări Avansate';
	@override String get placeholderSwr => 'Valoare SWR';
	@override String get placeholderSwrDescription => 'Ce raportează acest radio pe instrumentul SWR în timpul emisiei. Peste 1,8 panoul avertizează.';
	@override String get placeholderSwrInvalid => 'Un număr, 1 sau mai mare';
	@override String get keyerNone => 'Niciunul';
	@override String get cwDialect => 'Dialect de manipulare CW';
	@override String get cwDialectDescription => 'Ce formă a comenzii KY acceptă acest radio. Niciunul înseamnă fără manipulare CW prin CAT.';
	@override String get cwDialectKenwood => 'Kenwood (KY, completat la 24)';
	@override String get cwDialectElecraft => 'Elecraft (text KY)';
	@override String get voiceDialect => 'Dialect de keyer vocal';
	@override String get voiceDialectDescription => 'Cum redă acest radio memoriile vocale prin CAT. Niciunul înseamnă fără memorii vocale prin CAT. Cu un dialect și fără număr, se aplică numărul implicit al dialectului.';
	@override String get voiceDialectPb => 'Kenwood (PB, stil TS-590)';
	@override String get voiceDialectK4 => 'Elecraft K4 (PB și DA)';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3 (apăsări de butoane)';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S cu KDVR3 (apăsări de butoane)';
	@override String get placeholderDiagnostic => 'Simulat';
	@override String get placeholderWholeNumberInvalid => 'Trebuie să fie un număr întreg, 0 sau mai mare';
	@override String get placeholderFreqInvalid => 'Trebuie să fie o frecvență în kHz, mai mare decât zero';
	@override String get placeholderModeInvalid => 'Trebuie să fie un nume de mod, de ex. USB, CW, FT8';
	@override String get simulatedSwitchAntennas => 'Antene';
	@override String get simulatedSwitchRadios => 'Porturi radio';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => 'Un număr întreg, de la ${min} la ${max}';
	@override String get switchLayout => 'Configurație';
	@override String get switchLayoutDescription => 'Pe ce parte a comutatorului sunt conectate radiourile tale.';
	@override String get switchLayoutRequired => 'Alege cum este cablat comutatorul';
	@override String switchCommandRefused({required Object command, required Object code}) => 'Comutatorul a refuzat „${command}” (eroare ${code})';
	@override String get switchBusyTransmitting => 'Acel port este în emisie — antena nu a fost schimbată';
	@override String get switchNoAntenna => 'Niciuna';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => '${antennas} antene, ${radios} radiouri';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => '${antennas} antene, 1 radio';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 antenă, ${radios} radiouri';
	@override String get switchCommonPort => 'Comun';
	@override String get dcnAddress => 'Adresa dispozitivului';
	@override String get dcnAddressDescription => 'Adresa setată din comutatoarele DIP ale modulului. Un modul cu relee coaxiale iese din fabrică cu adresa 2.';
	@override String get dcnAddressRequired => 'Trebuie să fie o adresă de dispozitiv de la 1 la 99';
	@override String switchPortLabel({required Object port}) => 'Port ${port}';
	@override String get switchPortAutoHint => 'urmează datele de bandă';
	@override String get switchPortTransmittingHint => 'în emisie — nu se poate schimba acum';
	@override String get switchCurrentStateHeader => 'Starea Curentă';
	@override String get switchCurrentStateDescription => 'Pe ce antenă este acum fiecare port radio. Modificările se aplică imediat.';
	@override String get switchWiringHeader => 'Cablare';
	@override String get switchWiringDescription => 'Denumește fiecare port de antenă așa cum îl știi și alege care dintre antenele tale este conectată la el.';
	@override String get switchPortNamePlaceholder => 'Numele dat de tine';
	@override String get switchPortAntenna => 'Antenă';
	@override String get switchPortInhibitedHint => 'emisie blocată';
	@override String get rotatorAxes => 'Axe';
	@override String get rotatorAxesDescription => 'Dacă rotorul se rotește doar în azimut sau și în elevație (un G-5500 sau similar).';
	@override String get rotatorAxesAzimuth => 'Doar azimut';
	@override String get rotatorAxesAzimuthElevation => 'Azimut și elevație';
	@override String get rotatorAzimuthOffset => 'Decalaj de azimut';
	@override String get rotatorAzimuthOffsetDescription => 'Grade de adăugat la ce citește controlerul, când zeroul lui nu este nordul adevărat. Rotirile sunt corectate corespunzător.';
	@override String get rotatorElevationOffset => 'Decalaj de elevație';
	@override String get rotatorAzimuthMin => 'Azimut minim';
	@override String get rotatorAzimuthMax => 'Azimut maxim';
	@override String get rotatorAzimuthMaxDescription => 'În gradele proprii ale controlerului. Peste 360 pentru un rotor cu suprapunere, care alege apoi rotirea mai scurtă.';
	@override String get rotatorElevationMin => 'Elevație minimă';
	@override String get rotatorElevationMax => 'Elevație maximă';
	@override String get rotatorElevationMaxDescription => 'În gradele proprii ale controlerului. Peste 90 pentru un rotor care poate trece peste zenit.';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => 'Grade întregi, de la ${min} la ${max}';
	@override String get rotatorLimitsInvalid => 'Limita minimă trebuie să fie sub cea maximă';
	@override String get rotatorPollInterval => 'Interval de interogare (ms)';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'Cât de des este întrebat rotorul încotro este orientat. Lasă gol pentru ${fallback} ms.';
	@override String get rotatorAxesRequired => 'Alege pe ce axe se rotește rotorul';
	@override String get rotatorRefused => 'Controlerul a refuzat o comandă. Verifică dacă este setat în modul GS-232.';
	@override String get buddihexStuck => 'Catargul s-a oprit înainte de poziția trimisă ultima dată. Verifică dacă îl blochează ceva, apoi rotește-l cu mai mult de 5° față de poziția curentă pentru a șterge acest mesaj.';
	@override String get buddihexCompassMissing => 'Controlerul rotorului nu își găsește busola. Verifică legăturile busolei la placa controlerului.';
	@override String get buddihexCompassNotReady => 'Busola rotorului nu este încă pregătită. Oprește și pornește controlerul dacă mesajul nu dispare.';
	@override String get buddihexCompassCalibration => 'Busola rotorului nu a trecut verificarea calibrării la pornirea controlerului. Oprește și pornește controlerul pentru a o verifica din nou.';
	@override String get buddihexFault => 'Controlerul rotorului raportează o defecțiune a busolei.';
	@override String get buddihexTroubleshooting => 'Controlerul rotorului BuddiHex răspunde prin WiFi, pe portul UDP 4210:\n\n- **Pe propria lui rețea WiFi**, cea pe care o creează până când este configurat (numită ESP- urmat de șase litere și cifre), adresa lui este 192.168.4.1. Conectează mai întâi acest dispozitiv la acea rețea.\n- **Pe rețeaua ta WiFi**, după ce ai introdus-o în pagina web a controlerului, folosește adresa pe care i-a dat-o routerul: în lista lui de dispozitive, controlerul apare ca ESP- urmat de aceleași șase litere și cifre.\n- **Calibrează-i direcția după fiecare pornire**: îndreaptă antena spre nordul adevărat, apoi apasă Calibrate North în pagina web a controlerului. Uită calibrarea când este oprit și până atunci raportează direcția magnetică a busolei.\n- **Pe Mac, iPhone sau iPad**, Ham2K Power Logger are nevoie de acces la Rețeaua locală (Settings → Privacy & Security → Local Network).';
	@override String rotctldRefused({required Object code}) => 'rotctld a refuzat comanda (eroare Hamlib ${code}).';
	@override String rotctldReadFailed({required Object code}) => 'rotctld nu a putut citi încotro este orientat rotorul (eroare Hamlib ${code}).';
	@override String rotctldPastLimits({required Object code}) => 'rotctld a refuzat acea direcție, fiind dincolo de limitele rotorului (eroare Hamlib ${code}). Verifică limitele cu care a fost pornit rotctld.';
	@override String rotctldTimedOut({required Object code}) => 'rotctld nu a primit niciun răspuns de la rotor (eroare Hamlib ${code}). Verifică legătura rotorului cu calculatorul pe care rulează rotctld.';
	@override String get rotctldUnreadable => 'Ceva răspunde pe acest port, dar nu așa cum răspunde rotctld. Verifică gazda și portul.';
	@override String get rotctldTroubleshooting => 'Aceasta se conectează la un **daemon rotctld pe care îl rulezi tu**, nu direct la rotor — backend-ul Hamlib comunică cu controlerul și suportă majoritatea controlerelor.\n\n- **Daemonul trebuie să ruleze deja**, de ex. `rotctld -m 601 -r /dev/ttyUSB0` pentru un GS-232A. Găsește numărul de model al controlerului tău cu `rotctl -l`.\n- **De pe alt calculator**, permite portul 4533 prin firewall-ul acelui calculator. rotctld ascultă pe toate adresele, dacă nu este pornit cu `-T`.\n- **Portul** este 4533, dacă nu ai pornit daemonul cu `-t`.\n- Răspunde și **PstRotator**, cu **Gpredict** selectat ca tracker și Tracking activat.\n- Rotirile merg doar până la limitele impuse de rotctld, pe care le raportează singur — setează-le cu `-C min_az=…,max_az=…` când îl pornești. Decalajele de aici sunt pentru un controler al cărui zero nu este nordul adevărat.';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} dispozitiv',
		few: '${count} dispozitive',
		other: '${count} de dispozitive',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => 'Se caută sateliți';
	@override String gpsSearchingWith({required Object satellites}) => 'Se caută · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} satelit',
		few: '${count} sateliți',
		other: '${count} de sateliți',
	);
	@override String get everywareUser => 'Utilizator';
	@override String get everywareUserDescription => 'Doar când serverul cere autentificare. Altfel, lasă câmpul gol.';
	@override String get everywarePassword => 'Parolă';
	@override String get everywareNeedsLogin => 'Acest server cere un utilizator și o parolă.';
	@override String get everywareLoginRefused => 'Serverul a refuzat acest utilizator și această parolă.';
	@override String get everywareServerOffline => 'Conectează mai întâi serverul său Everyware.';
	@override String get everywareRotorUnreachable => 'Serverul nu poate accesa controlerul acestui rotor.';
	@override String get everywareDeviceGone => 'Serverul nu mai are acest dispozitiv.';
	@override String get everywareNoDirectionOpen => 'Toate direcțiile sunt blocate de un alt comutator.';
	@override String everywarePositionLocked({required Object position}) => 'Poziția ${position} este blocată de un alt comutator.';
	@override String get everywareDevicesHeader => 'Dispozitive';
	@override String get everywareDevicesDescription => 'Fiecare dispozitiv activat devine un echipament separat, în această listă și în fiecare panou. Dezactivarea lui îl elimină.';
	@override String get everywareDevicesDisconnected => 'Conectează-te pentru a vedea rotoarele și comutatoarele acestui server.';
	@override String get everywareDevicesLastSeen => 'Neconectat: acestea sunt dispozitivele pe care le avea serverul la ultima conectare.';
	@override String get everywareKindRotor => 'Rotor';
	@override String get everywareKindSwitch => 'Comutator';
	@override String get everywareKindMap => 'Comutator direcțional';
	@override String get everywareKindBand => 'Comutator de bandă';
	@override String get everywareKindBank => 'Grup de comutatoare pornit/oprit, încă nesuportat';
	@override String get everywareKindStack => 'Stack, încă nesuportat';
	@override String get everywareFollowHeader => 'Comutare Automată';
	@override String get everywareFollowRadio => 'Urmărește';
	@override String get everywareFollowRadioA => 'Radio A';
	@override String get everywareFollowRadioB => 'Radio B (SO2R)';
	@override String get everywareFollowBand => 'Urmează banda radioului';
	@override String get everywareFollowBandDescription => 'Alege poziția care acoperă frecvența radioului principal ori de câte ori aceasta se schimbă. Și ceilalți care partajează stația văd comutarea.';
	@override String get everywareFollowBearing => 'Îndreaptă spre stația lucrată';
	@override String get everywareFollowBearingDescription => 'Alege direcția cea mai apropiată de stația din câmpul de indicativ ori de câte ori aceasta se schimbă. Și ceilalți care partajează stația văd comutarea.';
	@override String get everywareTroubleshooting => 'Aceasta se conectează la un **server GH Everyware**, programul care partajează în rețea rotoarele și comutatoarele Green Heron ale unei stații.\n\n- **Portul** este 17220, dacă serverul nu a fost configurat pe altul. Din afara rețelei stației, routerul trebuie să redirecționeze acel port către calculatorul serverului.\n- **Utilizator și parolă** doar când serverul are autentificarea utilizatorilor activată. Altfel lasă-le pe amândouă goale.\n- **Serverul acceptă un număr limitat de clienți**, patru dacă nu s-a setat altfel. Când este plin, închide alt client și conectează-te din nou.\n- După conectare, bifează sub **Dispozitive** rotoarele și comutatoarele pe care le vrei. Fiecare devine un echipament separat, în această listă și în fiecare panou.\n- **Alți operatori pot partaja stația.** Când rotești un rotor sau comuți o antenă aici, se schimbă pentru toată lumea.';
	@override String get pstRotatorTroubleshooting => 'PstRotator răspunde doar după ce este configurat pentru asta și altfel nu spune absolut nimic:\n\n- **Activează UDP Control** din meniul Setup al PstRotator.\n- **Potrivește portul**: Communication → UDP Control Port, 12000 dacă nu a fost schimbat. PstRotator răspunde pe portul imediat următor (12001), care trebuie să fie liber pe acest dispozitiv.\n- **Conectează PstRotator la controlerul lui.** Până atunci, nu răspunde nimic prin UDP.\n- **Permite-l prin firewall** pe PC-ul care rulează PstRotator și pe acest dispozitiv, care ascultă răspunsurile.\n- **Pe un Mac, iPhone sau iPad**, Ham2K Power Logger are nevoie de acces la rețeaua locală (Settings → Privacy & Security → Local Network).';
	@override String rotatorCurrentStateHeader({required Object position}) => 'Starea Curentă: ${position}';
	@override String get rotatorDisconnected => 'deconectat';
	@override String rotatorAzimuthReading({required Object degrees}) => '${degrees}° azimut';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '${degrees}° az';
	@override String rotatorElevationReading({required Object degrees}) => '${degrees}° elevație';
	@override String rotatorElevationReadingShort({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNoReading => 'Se așteaptă ca controlerul să-și raporteze poziția…';
	@override String get rotatorNotResponding => 'nu răspunde';
	@override String rotatorHeldAtLimit({required Object heading}) => 'Se rotește spre ${heading}, cât permit limitele acestui rotor';
	@override String get rotatorTargetAzimuth => 'Rotește la azimutul';
	@override String get rotatorTargetAzimuthShort => 'Rotește la az';
	@override String get rotatorTargetElevation => 'Rotește la elevația';
	@override String get rotatorTargetElevationShort => 'Rotește la el';
	@override String get rotatorAzimuthInvalid => 'Trebuie să fie între 0 și 360';
	@override String get rotatorElevationInvalid => 'Trebuie să fie între 0 și 180';
	@override String get rotatorTurn => 'Rotește';
	@override String get rotatorStop => 'Stop';
	@override String get amplifierDisconnected => 'Deconectat';
	@override String get amplifierOperate => 'Operare';
	@override String get amplifierStandby => 'Standby';
	@override String amplifierAntenna({required Object port}) => 'Ant ${port}';
	@override String get amplifierLevelLow => 'Mică';
	@override String get amplifierLevelMid => 'Medie';
	@override String get amplifierLevelHigh => 'Mare';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W, SWR ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => 'fără bandă';
	@override String amplifierAlarmLine({required Object alarm}) => 'Alarmă: ${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model}: ${reading}';
	@override String get amplifierOff => 'Oprit sau nu răspunde';
	@override String get amplifierWaiting => 'Se așteaptă ca amplificatorul să raporteze…';
	@override String get amplifierHeldOn => 'Ținut pornit de acest calculator. Cât timp durează asta, propriul lui comutator de alimentare nu îl poate opri: folosește butonul Oprește.';
	@override String get amplifierKeyOperate => 'Operare';
	@override String get amplifierKeyStandby => 'Standby';
	@override String get amplifierKeyTune => 'Acord';
	@override String get amplifierKeyAntenna => 'Antenă';
	@override String get amplifierKeyInput => 'Intrare';
	@override String get amplifierKeyLevel => 'Nivel de Putere';
	@override String get amplifierKeyBandDown => 'Bandă în Jos';
	@override String get amplifierKeyBandUp => 'Bandă în Sus';
	@override String get amplifierPowerOn => 'Pornește';
	@override String get amplifierPowerOff => 'Oprește';
	@override String get amplifierPowerUnsupported => 'Această conexiune nu poate porni amplificatorul. Pentru asta e nevoie de linia DTR a portului propriu al amplificatorului, pe un calculator.';
	@override String get amplifierPowerFailed => 'Portul nu și-a schimbat linia DTR.';
	@override String get amplifierPowerDisconnected => 'Neconectat, așa că nu s-a trimis nimic la amplificator.';
	@override late final _Translations$settings$station$amplifierWarnings$ro amplifierWarnings = _Translations$settings$station$amplifierWarnings$ro._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$ro amplifierAlarms = _Translations$settings$station$amplifierAlarms$ro._(_root);
	@override String get configUnreadable => 'Setările salvate ale acestui radio nu au putut fi citite. Deschide-i setările și introdu-le din nou sau elimină-l și adaugă-l din nou.';
	@override String get serialUnavailableHere => 'Porturile seriale nu sunt disponibile pe iPhone sau iPad. Conectează acest radio prin Bluetooth sau prin rețea.';
	@override String get transportUnavailableHere => 'Conexiunea acestui radio nu este disponibilă pe acest dispozitiv.';
	@override String get autoConnectHeld => 'Această aplicație a încetat să răspundă ultima dată când s-a conectat la acest radio, așa că de data aceasta nu s-a conectat singură. Apasă Conectează pentru a încerca din nou.';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$ro extends Translations$settings$offlineData$en {
	_Translations$settings$offlineData$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Date Offline';
	@override String get noFiles => 'Niciun fișier de date';
	@override String get noFilesDescription => 'Activează extensii de activitate sau de căutare pentru a le descărca aici datele offline.';
	@override String get refresh => 'Actualizează';
	@override String get refreshing => 'Se actualizează…';
	@override String get updateAll => 'Actualizează Tot';
	@override String get updatingAll => 'Se actualizează toate fișierele de date…';
	@override String get neverDownloaded => 'Nedescărcat niciodată';
	@override String get updatedJustNow => 'Actualizat chiar acum';
	@override String updatedDaysAgo({required Object days}) => 'Actualizat cu ${days}z în urmă';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => 'Actualizat cu ${days}z ${hours}h în urmă';
	@override String updatedHoursAgo({required Object hours}) => 'Actualizat cu ${hours}h în urmă';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => 'Actualizat cu ${hours}h ${minutes}min în urmă';
	@override String updatedMinutesAgo({required Object minutes}) => 'Actualizat cu ${minutes}min în urmă';
	@override String lastDownloadRefused({required Object imported, required Object existing}) => 'Ultima descărcare avea doar ${imported} din ${existing} înregistrări și nu a fost folosită. Actualizează pentru a o accepta.';
	@override String get extensionsSection => 'Extensii';
}

// Path: settings.profiles
class _Translations$settings$profiles$ro extends Translations$settings$profiles$en {
	_Translations$settings$profiles$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get notSet => 'Nesetat';
	@override String get personalInfo => 'Informații Personale';
	@override String get personalInfoNote => 'Acestea pot fi incluse în jurnalele generate când sunt relevante pentru trimiteri';
	@override String get name => 'Nume';
	@override String get email => 'E-mail';
	@override String get club => 'Club';
	@override String get arrlSection => 'Secțiune ARRL';
	@override String get racSection => 'Secțiune RAC';
	@override String get section => 'Secțiune';
}

// Path: settings.search
class _Translations$settings$search$ro extends Translations$settings$search$en {
	_Translations$settings$search$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get clear => 'Șterge';
	@override String get hint => 'Caută în preferințe';
}

// Path: settings.developer
class _Translations$settings$developer$ro extends Translations$settings$developer$en {
	_Translations$settings$developer$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => 'Activează avertismentele pentru dezvoltatori, jurnalele de depanare și instrumentele.';
	@override String get experiments => 'Experimente';
	@override String get showIdleMetrics => 'Afișează metricile de inactivitate';
	@override String get showIdleMetricsDescription => 'Afișează în bara de stare cât de inactiv a fost motorul de extensii în ultima secundă. Atinge-l pentru mediile pe 10 și 60 de secunde.';
	@override String idleMetricsReadout({required Object percent}) => '${percent}% inactiv';
	@override String get idleMetricsAverages => 'Medie inactivitate:';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}s ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} activat',
		few: '${count} activate',
		other: '${count} activate',
	);
	@override String get patchTrack => 'Track de Code Push';
	@override String get patchTrackDescription => 'Ce track de actualizări de cod over-the-air urmează acest dispozitiv. Track-urile mai îndrăznețe primesc remedierile mai devreme, mai puțin testate. Actualizările de cod se aplică la următoarea repornire.';
	@override String get trackStable => 'Stabil';
	@override String get trackUnstable => 'Instabil';
	@override String get trackBleeding => 'În dezvoltare';
	@override String checkingTrack({required Object track}) => 'Se caută o actualizare de cod pe „${track}”…';
	@override String get patchDownloaded => 'Actualizarea de cod a fost descărcată — repornește aplicația pentru a o aplica.';
	@override String noNewPatch({required Object track}) => 'Nicio actualizare de cod nouă pe „${track}”.';
	@override String get noPatchInstalled => 'Nicio actualizare de cod instalată — rulează binarul versiunii lansate.';
	@override String runningPatch({required Object patch}) => 'Rulează actualizarea de cod #${patch}.';
	@override String get deepLinks => 'Linkuri directe';
	@override String get registerUrlSchemes => 'Înregistrează schemele URL';
	@override String get registerUrlSchemesDescription => 'Permite linkurilor com.ham2k:// să deschidă această copie a aplicației';
	@override String get registerUrlSchemesDone => 'Această copie deschide acum linkurile com.ham2k://';
	@override String registerUrlSchemesFailed({required Object error}) => 'Nu s-a putut înregistra: ${error}';
	@override String get diagnostics => 'Diagnosticare';
	@override String get importExport => 'Import / Export';
	@override String get systemInformation => 'Informații Sistem';
	@override String get appVersion => 'Versiunea Aplicației';
	@override String get dataFolder => 'Dosarul de Date';
	@override String get worktree => 'Worktree';
	@override String get launchedAt => 'Pornire';
	@override String get loading => '(se încarcă…)';
	@override String get panelLoadFailed => 'Nu s-a putut încărca acest panou de setări.';
	@override String get extDevServer => 'Server de Dezvoltare Extensii';
	@override String get extensionSettings => 'Setări Extensii';
	@override String get extDevServerDescription => 'Încarcă extensii de pe un server de dezvoltare din rețeaua ta și le reîncarcă la fiecare salvare.';
	@override String get extDevServerAddress => 'Adresa serverului';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => 'Conectează';
	@override String get extDevServerDisconnect => 'Deconectează';
	@override String get extDevServerConnecting => 'Se conectează…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Se servește ${count} extensie: ${keys}',
		few: 'Se servesc ${count} extensii: ${keys}',
		other: 'Se servesc ${count} de extensii: ${keys}',
	);
	@override String get extDevServerDisconnected => 'Neconectat';
	@override String extDevServerLastReload({required Object key, required Object time}) => 'Ultima reîncărcare: ${key} la ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} extensie nu se compilează',
		few: '${count} extensii nu se compilează',
		other: '${count} de extensii nu se compilează',
	);
	@override String extDevServerRefused({required Object reasons}) => 'Neîncărcate de pe server: ${reasons}';
	@override String get extDevLink => 'Instrumente de dezvoltare pe acest calculator';
	@override String extDevLinkListening({required Object port}) => 'h2kext-dev, rulat în dosarul unei extensii, cere aici încărcarea ei (portul ${port}).';
	@override String get extDevLinkStarting => 'Se pregătește ascultarea instrumentelor de dezvoltare…';
	@override String extDevLinkUnavailable({required Object ports}) => 'Instrumentele de dezvoltare nu pot ajunge la această aplicație: porturile ${ports} sunt toate ocupate.';
	@override String extDevLinkPortTaken({required Object port}) => 'Instrumentele de dezvoltare nu pot ajunge la această aplicație: portul ${port} este ocupat.';
	@override String extDevLinkFailed({required Object error}) => 'Instrumentele de dezvoltare nu pot ajunge la această aplicație: ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => 'Rulezi o extensie din ${tool}?';
	@override String extDevLinkBody({required Object tool, required Object keys, required Object dir}) => '${tool} cere să încarce ${keys} din ${dir} și să o reîncarce la fiecare salvare.';
	@override String get extDevLinkWarning => 'Rulează până la închiderea aplicației, cu tot ce poate face o extensie instalată. Permite-o doar dacă ai pornit-o chiar tu.';
	@override String get extDevLinkAllow => 'Permite';
	@override String get extDevLinkDeny => 'Nu Permite';
	@override String get catalog => 'Catalog de Extensii';
	@override String get catalogSearchTracks => 'Track-uri de Căutare în Catalog';
	@override String get catalogSearchStable => 'Doar Stabile';
	@override String get catalogSearchUnstable => 'Instabile sau mai bune';
	@override String get catalogSearchBleeding => 'În dezvoltare sau mai bune';
}

// Path: settings.about
class _Translations$settings$about$ro extends Translations$settings$about$en {
	_Translations$settings$about$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get notices => 'Notificări și Mesaje';
	@override String get noticesDescription => 'Anunțuri și mesaje de stare';
	@override String get releaseNotes => 'Note de Versiune';
	@override String get copiedVersion => 'Detaliile versiunii au fost copiate în clipboard';
	@override String get credits => 'Credite';
	@override String get creditsDescription => 'Oamenii care fac această aplicație';
}

// Path: settings.credits
class _Translations$settings$credits$ro extends Translations$settings$credits$en {
	_Translations$settings$credits$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Credite';
	@override String createdBy({required Object callsign}) => 'Creat de ${callsign}';
	@override String openSource({required Object app}) => '${app} este Open Source';
	@override String get checkOutCode => 'Consultă codul și contribuie pe GitHub!';
	@override String get teamPoLo => 'Echipa PoLo';
	@override String get creator => 'Creator și Dezvoltator Principal';
	@override String get developer => 'Dezvoltator';
	@override String get leadSupport => 'Suport principal și Documentație';
	@override String get moreContributors => 'Mai mulți colaboratori';
	@override String codeContributor({required Object contributions}) => 'Contribuitor Cod: ${contributions}';
	@override String get documentation => 'Documentație';
}

// Path: settings.panels
class _Translations$settings$panels$ro extends Translations$settings$panels$en {
	_Translations$settings$panels$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Preferințele Aplicației';
	@override String get settingsDescription => 'Fă aplicația să funcționeze cum vrei';
	@override String get commonSettings => 'Preferințe Comune';
	@override String get syncDescription => 'Fă backup și sincronizează-ți jurnalele între dispozitive';
	@override String get accountsDescription => 'Date de acces la servicii, date offline și altele';
	@override String get extensions => 'Extensii și Funcții';
	@override String get extensionsDescription => 'Activități, concursuri, panouri de bord și alte funcții';
	@override String get profilesDescription => 'Indicativul operatorului și profilul stației';
	@override String get stationProfiles => 'Profiluri de Stație';
	@override String get developerSettings => 'Setări pentru Mod Dezvoltator';
	@override String get developerSettingsDescription => 'Instrumente de depanare și dezvoltare';
	@override String get about => 'Despre';
	@override String get aboutDescription => 'Versiune, credite și informații legale';
	@override String get unavailableTitle => 'Unele setări nu sunt disponibile';
	@override String get unavailableText => 'Mediul de rulare a extensiilor nu a pornit, așa că lipsesc setările oferite de extensii.';
	@override String get station => 'Configurația Stației';
	@override String get stationDescription => 'Control CAT și alte opțiuni';
	@override String get peers => 'Alte Dispozitive';
	@override String get peersDescription => 'Conectează-te la alte dispozitive din apropiere';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$ro extends Translations$settings$gridPrecisionOpts$en {
	_Translations$settings$gridPrecisionOpts$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get six => '6 cifre (FN31pr)';
	@override String get eight => '8 cifre (FN31pr55)';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$ro extends Translations$settings$gridPrecisionDescription$en {
	_Translations$settings$gridPrecisionDescription$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get six => '6 cifre';
	@override String get eight => '8 cifre';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$ro extends Translations$settings$systemLists$en {
	_Translations$settings$systemLists$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => 'Radioul Curent';
	@override String radioForPosition({required Object position}) => 'Radio pentru Poziția ${position}';
	@override String get currentRadioPhrase => 'radioul principal configurat';
	@override String radioForPositionPhrase({required Object position}) => 'radioul selectat pentru poziția ${position}';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$ro extends Translations$themes$modeFixed$en {
	_Translations$themes$modeFixed$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get light => 'Această temă este întotdeauna în Mod Luminos';
	@override String get dark => 'Această temă este întotdeauna în Mod Întunecat';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$ro extends Translations$keyboardShortcuts$sets$en {
	_Translations$keyboardShortcuts$sets$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => 'Set de Scurtături';
	@override String get title => 'Seturi de Scurtături de Tastatură';
	@override String get manage => 'Gestionează Seturile de Scurtături…';
	@override String get appDefaults => 'Implicitele Aplicației';
	@override String get carriedName => 'Scurtăturile Mele';
	@override String get appDefaultsLocked => 'Implicitele Aplicației sunt tastele proprii ale aplicației. Pentru a le schimba, duplică Implicitele Aplicației în Gestionează Seturile de Scurtături… și folosește copia.';
	@override String get fileLabel => 'Scurtături de tastatură Ham2K';
	@override String get fileStem => 'Scurtături de Tastatură';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$ro extends Translations$keyboardShortcuts$command$en {
	_Translations$keyboardShortcuts$command$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'Deschide dialogul de comenzi';
	@override String get toggleTheme => 'Comută între luminos și întunecat';
	@override String get toggleLanguage => 'Comută între engleză și spaniolă';
	@override String get fontScaleUp => 'Text mai mare';
	@override String get fontScaleDown => 'Text mai mic';
	@override String get fontScaleReset => 'Dimensiune normală a textului';
	@override String get densityLooser => 'Aspect mai aerisit';
	@override String get densityDenser => 'Aspect mai dens';
	@override String get densityAuto => 'Densitate automată a aspectului';
	@override String get find => 'Caută în jurnal';
	@override String keyerMessage({required Object n}) => 'Trimite mesajul ${n}';
	@override String get keyboardMode => 'Modul tastatură pornit sau oprit';
	@override String get stopKeying => 'Oprește trimiterea';
	@override String get toggleStyle => 'Comută între Run și S&P';
	@override String get ptt => 'PTT (apasă pentru a vorbi)';
	@override String get so2rStereo => 'SO2R: ascultă ambele radiouri sau doar pe cel activ';
	@override String get wipe => 'Golește contactul în curs de logare';
	@override String get nextSuggestion => 'Următorul indicativ sugerat';
	@override String get previousSuggestion => 'Indicativul sugerat anterior';
	@override String get vfoFineUp => 'VFO în sus cu un pas fin';
	@override String get vfoFineDown => 'VFO în jos cu un pas fin';
	@override String get vfoCoarseUp => 'VFO în sus cu un pas mare';
	@override String get vfoCoarseDown => 'VFO în jos cu un pas mare';
	@override String get spotsNext => 'Următorul spot în sus pe bandă';
	@override String get spotsPrevious => 'Următorul spot în jos pe bandă';
	@override String get spotsNextMult => 'Următorul multiplicator nou în sus pe bandă';
	@override String get spotsPreviousMult => 'Următorul multiplicator nou în jos pe bandă';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$ro extends Translations$keyboardShortcuts$fixed$en {
	_Translations$keyboardShortcuts$fixed$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'Tastarea indicativelor';
	@override String get escape => 'Oprește trimiterea, revino un pas sau închide';
	@override String get enter => 'Loghează contactul';
	@override String get space => 'Câmpul următor';
	@override String get tab => 'Câmpul următor sau anterior';
	@override String get arrows => 'Deplasare între câmpuri, controale și jurnal';
	@override String get walk => 'Parcurge jurnalul pagină cu pagină sau sari la capetele lui';
	@override String get undo => 'Anulează o golire sau o ștergere';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$ro extends Translations$keyboardShortcuts$editor$en {
	_Translations$keyboardShortcuts$editor$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'Adaugă Scurtătură';
	@override String get listening => 'Apasă tastele pentru scurtătură…';
	@override String get listeningHint => 'Esc oprește ascultarea';
	@override String get addMidi => 'Adaugă Control MIDI';
	@override String get listeningMidi => 'Apasă un buton pe controlerul tău MIDI…';
	@override String get midiNoController => 'Niciun controler MIDI nu este conectat. Adaugă unul în Configurația Stației.';
	@override String midiMappedInController({required Object controller}) => 'Acest control este asociat în setările proprii ale lui ${controller}, care au prioritate față de o scurtătură.';
	@override String get midiAlready => 'Acest control este deja aici.';
	@override String midiMoves({required Object command}) => 'Acționa ${command}; la salvare se mută aici.';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => 'Adaugă';
	@override String refusedFixed({required Object keys}) => '${keys} aparține câmpurilor de logare sau unui dialog și nu poate fi schimbată.';
	@override String refusedCallsign({required Object keys}) => 'Cu ${keys} se tastează indicativele. Ține apăsat Cmd, Ctrl sau Alt împreună cu ea.';
	@override String reserved({required Object keys}) => 'Sistemul poate prelua ${keys} înainte ca aplicația să o vadă.';
	@override String callField({required Object keys}) => '${keys} se tastează și în câmpul de indicativ, pentru comenzile de timp și etichetele de bandă. Dacă e asociată, scurtătura are prioritate acolo.';
	@override String already({required Object keys}) => '${keys} este deja una dintre tastele acestei comenzi.';
	@override String takeIt({required Object keys, required Object command}) => 'Ia ${keys} de la „${command}”';
	@override String get resetDefault => 'Resetează la Implicit';
	@override String get remove => 'Elimină';
	@override String get commandLabel => 'Comandă';
	@override String get commandHint => 'Introdu orice comandă validă sau mai multe comenzi separate prin „;”';
	@override String get removeCommand => 'Elimină Comanda';
	@override String commandUnknown({required Object text}) => 'Nicio comandă nu corespunde cu „${text}”';
	@override String get noShortcuts => 'Nicio tastă încă';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$ro extends Translations$keyboardShortcuts$file$en {
	_Translations$keyboardShortcuts$file$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'Importă Scurtături';
	@override String writtenOn({required Object platform}) => 'Scris pe ${platform}.';
	@override String get writtenOnUnknown => 'Fișierul nu spune pe ce tastatură a fost scris.';
	@override String get translate => 'Ce tastă corespunde fiecăreia dintre acestea pe această tastatură?';
	@override String get leaveOut => 'Omite acele scurtături';
	@override String unknown({required Object commands}) => 'Necunoscute în această versiune, deci omise: ${commands}';
	@override String unreadableChords({required Object chords}) => 'Nu sunt scurtături, deci omise: ${chords}';
	@override String refusedChords({required Object chords}) => 'Taste rezervate de aplicație, deci omise: ${chords}';
	@override String conflicts({required Object keys}) => 'Atribuite mai multor comenzi după import: ${keys}';
	@override String get importAction => 'Importă';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$ro extends Translations$keyboardShortcuts$modifier$en {
	_Translations$keyboardShortcuts$modifier$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Command';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$ro extends Translations$keyboardShortcuts$platform$en {
	_Translations$keyboardShortcuts$platform$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$ro extends Translations$sharedOperations$proposed$en {
	_Translations$sharedOperations$proposed$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => 'Membrii au păstrat ${title} cât timp dispozitivele tale au lipsit';
	@override String get keptAny => 'Membrii au păstrat una dintre operațiunile tale partajate cât timp dispozitivele tale au lipsit';
	@override String get review => 'Revizuiește';
	@override String get title => 'Ce au păstrat membrii';
	@override String get body => 'Cât timp dispozitivele tale au lipsit, dispozitivele membrilor au păstrat această operațiune partajată. Acceptă pentru a o adăuga în jurnalele tale, cu tot ce au păstrat ei.';
	@override String station({required Object call}) => 'Stație: ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} contact',
		few: '${count} contacte',
		other: '${count} de contacte',
	);
	@override String members({required Object calls}) => 'Păstrată de ${calls}';
	@override String get accept => 'Acceptă';
	@override String get unreadable => 'Nu s-a putut citi ce au păstrat membrii. Încearcă din nou mai târziu';
	@override String get gone => 'Nu mai așteaptă nimic pentru această operațiune';
	@override String get notTaken => 'Nu s-a putut adăuga această operațiune în jurnalele tale';
	@override String get noRecord => 'Membrii au păstrat contactele, dar nu și operațiunea în sine. Încearcă din nou după ce s-au sincronizat';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$ro extends Translations$sharedOperations$ended$en {
	_Translations$sharedOperations$ended$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => '${title} s-a încheiat. Păstrezi o copie în jurnalele tale?';
	@override String get offerAny => 'O operațiune partajată s-a încheiat. Păstrezi o copie în jurnalele tale?';
	@override String get keep => 'Păstrează o copie';
	@override String get noThanks => 'Nu, mulțumesc';
	@override String notKept({required Object title}) => 'Nu s-a putut păstra o copie pentru ${title}. Încerci din nou?';
	@override String get untitled => 'o operațiune partajată';
	@override String purgedEnded({required Object title}) => 'Am eliminat ${title} de pe acest dispozitiv: partajarea ei s-a încheiat';
	@override String purgedRemoved({required Object title}) => 'Am eliminat ${title} de pe acest dispozitiv: ai fost eliminat din ea';
	@override String purgedLeft({required Object title}) => 'Am eliminat ${title} de pe acest dispozitiv: ai părăsit-o';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$ro extends Translations$sharedOperations$refused$en {
	_Translations$sharedOperations$refused$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modificarea nu a fost salvată';
	@override String get sharingEnded => 'Această operațiune partajată s-a încheiat. O poți citi în continuare, dar nu o poți modifica';
	@override String get notAdmitted => 'Acest dispozitiv nu participă acum la această operațiune partajată, deci nu o poate modifica';
	@override String get noMaker => 'Sincronizarea trebuie să fie activată și conectată la contul tău pentru a loga în această operațiune partajată';
	@override String get viewOnly => 'Poți vizualiza această operațiune partajată, dar nu poți loga în ea';
	@override String get notOwnContact => 'În această operațiune partajată poți modifica doar contactele logate de acest dispozitiv';
	@override String get needsManage => 'Doar proprietarul sau un manager al acestei operațiuni partajate poate modifica asta';
	@override String get needsOwner => 'Doar proprietarul acestei operațiuni partajate poate modifica asta';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$ro extends Translations$wrapped$footer$en {
	_Translations$wrapped$footer$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call}';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$ro extends Translations$wrapped$intro$en {
	_Translations$wrapped$intro$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Anul tău';
	@override String get onTheAir => 'în eter';
	@override String counting({required Object percent}) => 'Se acordă… ${percent}%';
	@override String get error => 'Jurnalul tău nu a putut fi citit';
	@override String notEnough({required Object count, required Object year}) => 'Pentru Wrapped ai nevoie de ${count} QSO-uri în ${year}';
	@override String get swipe => 'Glisează în sus ca să-ți despachetezi anul!';
	@override String get swipeDesktop => 'Derulează în jos ca să-ți despachetezi anul!';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$ro extends Translations$wrapped$totals$en {
	_Translations$wrapped$totals$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Anul acesta ai logat';
	@override String get qsos => 'QSO-uri';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'în ${fmtCount} operațiune',
		few: 'în ${fmtCount} operațiuni',
		other: 'în ${fmtCount} de operațiuni',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'în ${fmtCount} zi',
		few: 'în ${fmtCount} zile diferite',
		other: 'în ${fmtCount} de zile diferite',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'peste o oră în eter',
		few: 'peste ${fmtCount} ore în eter',
		other: 'peste ${fmtCount} de ore în eter',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'peste un minut în eter',
		few: 'peste ${fmtCount} minute în eter',
		other: 'peste ${fmtCount} de minute în eter',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${fmtCount} minut',
		few: '${fmtCount} minute',
		other: '${fmtCount} de minute',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${fmtCount} oră',
		few: '${fmtCount} ore',
		other: '${fmtCount} de ore',
	);
	@override String every({required Object every}) => 'Asta înseamnă un QSO la fiecare ${every},';
	@override String get allYear => 'tot anul.';
}

// Path: wrapped.bandsModes
class _Translations$wrapped$bandsModes$ro extends Translations$wrapped$bandsModes$en {
	_Translations$wrapped$bandsModes$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Locul tău preferat pe scală a fost';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${freq} · ${fmtCount} QSO',
		few: '${freq} · ${fmtCount} QSO-uri',
		other: '${freq} · ${fmtCount} de QSO-uri',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${fmtCount} QSO CW te face',
		few: '${fmtCount} QSO-uri CW te fac',
		other: '${fmtCount} de QSO-uri CW te fac',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${fmtCount} QSO în fonie te face',
		few: '${fmtCount} QSO-uri în fonie te fac',
		other: '${fmtCount} de QSO-uri în fonie te fac',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${fmtCount} QSO digital te face',
		few: '${fmtCount} QSO-uri digitale te fac',
		other: '${fmtCount} de QSO-uri digitale te fac',
	);
	@override String get cwPersona => 'un fin cunoscător de CW';
	@override String get phonePersona => 'o voce a undelor';
	@override String get dataPersona => 'un șoptitor al modurilor digitale';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$ro extends Translations$wrapped$activations$en {
	_Translations$wrapped$activations$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Ai ieșit în teren și ai activat';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'în ${fmtCount} activare ${program} completă',
		few: 'în ${fmtCount} activări ${program} complete',
		other: 'în ${fmtCount} de activări ${program} complete',
	);
	@override String get favorite => 'Locul tău preferat';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${fmtCount} activare',
		few: '${fmtCount} activări',
		other: '${fmtCount} de activări',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$ro extends Translations$wrapped$hunting$en {
	_Translations$wrapped$hunting$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'De la celălalt capăt, ai vânat';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'în ${fmtCount} QSO ${program}',
		few: 'în ${fmtCount} QSO-uri ${program}',
		other: 'în ${fmtCount} de QSO-uri ${program}',
	);
	@override String get favorite => 'Cel la care ai revenit mereu';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${fmtCount} QSO',
		few: '${fmtCount} QSO-uri',
		other: '${fmtCount} de QSO-uri',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$ro extends Translations$wrapped$programs$en {
	_Translations$wrapped$programs$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'parc',
		few: 'parcuri',
		other: 'parcuri',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'vârf',
		few: 'vârfuri',
		other: 'vârfuri',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'rezervație naturală',
		few: 'rezervații naturale',
		other: 'rezervații naturale',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'vârf',
		few: 'vârfuri',
		other: 'vârfuri',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'buncăr',
		few: 'buncăre',
		other: 'buncăre',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'far',
		few: 'faruri',
		other: 'faruri',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'far',
		few: 'faruri',
		other: 'faruri',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'castel',
		few: 'castele',
		other: 'castele',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'castel',
		few: 'castele',
		other: 'castele',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'castel',
		few: 'castele',
		other: 'castele',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'lac',
		few: 'lacuri',
		other: 'lacuri',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'siloz',
		few: 'silozuri',
		other: 'silozuri',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'turn',
		few: 'turnuri',
		other: 'turnuri',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'moară',
		few: 'mori',
		other: 'mori',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'loc',
		few: 'locuri',
		other: 'locuri',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'gmina',
		few: 'gmine',
		other: 'gmine',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'referință',
		few: 'referințe',
		other: 'referințe',
	);
}

// Path: wrapped.people
class _Translations$wrapped$people$ro extends Translations$wrapped$people$en {
	_Translations$wrapped$people$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Ai lucrat';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'stație diferită',
		few: 'stații diferite',
		other: 'stații diferite',
	);
	@override String once({required Object fmtCount}) => '${fmtCount} dintre ele o singură dată';
	@override String get bestie => 'Cel mai bun prieten al tău în eter';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${fmtCount} QSO împreună',
		few: '${fmtCount} QSO-uri împreună',
		other: '${fmtCount} de QSO-uri împreună',
	);
	@override String get regulars => 'Tot pe lista ta de apelare rapidă';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${fmtCount} QSO',
		few: '${fmtCount} QSO-uri',
		other: '${fmtCount} de QSO-uri',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$ro extends Translations$wrapped$dxcc$en {
	_Translations$wrapped$dxcc$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Semnalele tale au ajuns în';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'entitate DXCC',
		few: 'entități DXCC',
		other: 'entități DXCC',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'pe ${fmtCount} continent',
		few: 'pe ${fmtCount} continente',
		other: 'pe ${fmtCount} de continente',
	);
	@override String newToLog({required Object fmtCount}) => 'Noi în jurnalul tău: ${fmtCount}';
	@override String andMore({required Object fmtCount}) => 'și încă ${fmtCount}';
	@override String get mostWorked => 'Cele mai lucrate';
}

// Path: wrapped.map
class _Translations$wrapped$map$ro extends Translations$wrapped$map$en {
	_Translations$wrapped$map$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Unde au ajuns QSO-urile tale';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'grilă',
		few: 'grile',
		other: 'grile',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'în ${fmtCount} câmp Maidenhead',
		few: 'în ${fmtCount} câmpuri Maidenhead',
		other: 'în ${fmtCount} de câmpuri Maidenhead',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'și ai operat din ${fmtCount} grilă',
		few: 'și ai operat din ${fmtCount} grile',
		other: 'și ai operat din ${fmtCount} de grile',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$ro extends Translations$wrapped$distance$en {
	_Translations$wrapped$distance$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Semnalele tale au parcurs';
	@override String get km => 'kilometri';
	@override String get miles => 'mile';
	@override String moon({required Object fmtCount}) => 'Adică ${fmtCount} călătorii până la Lună';
	@override String laps({required Object fmtCount}) => 'Adică ${fmtCount} ture în jurul Pământului';
	@override String partLap({required Object percent}) => 'Adică ${percent}% din drumul în jurul Pământului';
	@override String get longest => 'Cel mai lung QSO al tău a ajuns la';
}

// Path: wrapped.time
class _Translations$wrapped$time$ro extends Translations$wrapped$time$en {
	_Translations$wrapped$time$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Orele tale de operare spun';
	@override String get nightOwl => 'Bufniță de Noapte';
	@override String get nightOwlLine => 'Benzile sunt mai bune după lăsarea întunericului';
	@override String get earlyBird => 'Patrula Zorilor';
	@override String get earlyBirdLine => 'În eter înainte de micul dejun';
	@override String get lunchBreak => 'Operator în Pauza de Prânz';
	@override String get lunchBreakLine => 'Sandvișul într-o mână, microfonul în cealaltă';
	@override String get weekendWarrior => 'Războinic de Weekend';
	@override String get weekendWarriorLine => 'Sâmbetele și duminicile sunt ale radioului';
	@override String get anytime => 'Operator la Orice Oră';
	@override String get anytimeLine => 'Orice oră e bună pentru radio';
	@override String bestHour({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Cea mai bună oră: ${fmtCount} QSO, ${date} la ${time}',
		few: 'Cea mai bună oră: ${fmtCount} QSO-uri, ${date} la ${time}',
		other: 'Cea mai bună oră: ${fmtCount} de QSO-uri, ${date} la ${time}',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Cea mai aglomerată zi: ${date}, ${fmtCount} QSO',
		few: 'Cea mai aglomerată zi: ${date}, ${fmtCount} QSO-uri',
		other: 'Cea mai aglomerată zi: ${date}, ${fmtCount} de QSO-uri',
	);
}

// Path: wrapped.endings
class _Translations$wrapped$endings$ro extends Translations$wrapped$endings$en {
	_Translations$wrapped$endings$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Ai lucrat indicative terminate în';
	@override String get kickerAll => 'Indicative terminate în fiecare literă,';
	@override String get aToZ => 'de la A la Z';
	@override String ofLetters({required Object total}) => 'din ${total} de litere';
	@override String get all => 'Absolut toate.';
	@override String missing({required Object letters}) => 'Încă lipsesc: ${letters}';
	@override String missingCount({required Object fmtCount}) => 'Litere rămase de găsit: ${fmtCount}';
	@override String get nextYear => 'Ceva de vânat anul viitor';
}

// Path: wrapped.support
class _Translations$wrapped$support$ro extends Translations$wrapped$support$en {
	_Translations$wrapped$support$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => 'Vrem să-ți';
	@override String get thankYou => 'Mulțumim';
	@override String get trusting => 'că ai încredințat lui Ham2K toate aceste QSO-uri!';
	@override String isSupporter({required Object year}) => 'și îți mulțumim că ești sponsor în ${year}!';
	@override String get moreHelp => 'Dar orice ajutor în plus ne ajută să ducem proiectul mai departe.';
	@override String get isSubscriber => 'și îți mulțumim că ești abonat!';
	@override String badgeToo({required Object year}) => 'Vrei și insigna ${year}?';
	@override String lastChance({required Object year}) => 'Aceasta este ultima ta șansă de a obține insigna ${year}';
	@override String get openSource => 'Această aplicație este gratuită și Open Source.';
	@override String get relyOnYou => 'Ne bazăm pe sprijinul utilizatorilor ca tine pentru a duce acest proiect mai departe!';
	@override String get sharingHelps => 'Nu azi? Și partajarea Wrapped-ului tău ajută.';
	@override String become({required Object year}) => 'Devino Sponsor ${year}';
	@override String get contributeMore => 'Contribuie mai mult';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$ro extends Translations$wrapped$notice$en {
	_Translations$wrapped$notice$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'E timpul să privești înapoi';
	@override String text({required Object year}) => 'la anul tău ${year}';
	@override String get go => 'Hai să începem!';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$ro extends Translations$wrapped$settingsRow$en {
	_Translations$wrapped$settingsRow$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get description => 'Anul tău în radioamatorism!';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$ro extends Translations$home$logs$unreadable$en {
	_Translations$home$logs$unreadable$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO din acest jurnal nu a putut fi citit',
		few: '${n} QSO-uri din acest jurnal nu au putut fi citite',
		other: '${n} de QSO-uri din acest jurnal nu au putut fi citite',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO din acest jurnal nu a putut fi citit, iar un export l-ar omite',
		few: '${n} QSO-uri din acest jurnal nu au putut fi citite, iar un export le-ar omite',
		other: '${n} de QSO-uri din acest jurnal nu au putut fi citite, iar un export le-ar omite',
	);
	@override String get details => 'Detalii…';
	@override String get title => 'QSO-uri care nu au putut fi citite';
	@override String get intro => 'Aceste QSO-uri sunt stocate pe acest dispozitiv, dar datele lor sunt deteriorate, așa că jurnalul le omite. Copiază detaliile pentru a le trimite cu o cerere de asistență.';
	@override String notJson({required Object detail}) => 'JSON invalid: ${detail}';
	@override String notAnObject({required Object detail}) => 'Nu este o înregistrare QSO: datele sunt JSON ${detail}';
	@override String operation({required Object title}) => 'Operațiune: ${title}';
	@override String get unknownOperation => 'Operațiunea nu a fost găsită pe acest dispozitiv';
	@override String get operationLookupFailed => 'Operațiunea nu a putut fi căutată';
	@override String storedData({required Object count}) => 'Date stocate (${count} caractere)';
	@override String get copied => 'Detalii copiate în clipboard';
	@override String get notCopied => 'Nu s-au putut copia detaliile';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$ro extends Translations$home$logs$sheet$en {
	_Translations$home$logs$sheet$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'Indicativele Stației';
	@override String get groupBy => 'Grupează după';
	@override String get period => 'Perioadă';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$ro extends Translations$home$logs$groupBy$en {
	_Translations$home$logs$groupBy$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get none => 'Negrupat';
	@override String get date => 'Dată';
	@override String get dx => 'DX';
	@override String get unknownContinent => 'Continent necunoscut';
	@override String get unknownEntity => 'Entitate necunoscută';
	@override String get unknownDate => 'Fără dată';
}

// Path: home.logs.period
class _Translations$home$logs$period$ro extends Translations$home$logs$period$en {
	_Translations$home$logs$period$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => 'Luna aceasta';
	@override String get last3Months => 'Ultimele 3 luni';
	@override String get thisYear => 'Anul acesta';
	@override String get lastYear => 'Anul trecut';
	@override String get allTime => 'Dintotdeauna';
	@override String get custom => 'Interval personalizat';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$ro extends Translations$home$logs$periodTitle$en {
	_Translations$home$logs$periodTitle$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => 'în ${span}';
	@override String get custom => 'Interval Personalizat';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$ro extends Translations$home$logs$columns$en {
	_Translations$home$logs$columns$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get date => 'Dată';
	@override String get time => 'Ora';
	@override String get freq => 'Frecvență';
	@override String get mode => 'Mod';
	@override String get call => 'Indicativ';
	@override String get name => 'Nume';
	@override String get station => 'Stație';
	@override String get band => 'Bandă';
	@override String get sent => 'Trimis';
	@override String get rcvd => 'Primit';
	@override String get grid => 'Grilă';
	@override String get state => 'Stat';
	@override String get country => 'Țară';
	@override String get refs => 'Ref.';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class _Translations$home$logs$imports$ro extends Translations$home$logs$imports$en {
	_Translations$home$logs$imports$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importuri';
	@override String get adif => 'Importă ADIF…';
	@override String get adifDescription => 'Adaugă în jurnalele tale contactele dintr-un fișier ADIF';
	@override String get pullSection => 'Preia din Servicii';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => 'Preluat ultima dată ${date}';
	@override String get neverPulled => 'Nepreluat niciodată: prima preluare aduce tot';
	@override String get pullEverything => 'Preia tot';
	@override String pulling({required Object service}) => 'Se preia din ${service}…';
	@override String pullFailed({required Object service, required Object error}) => 'Nu s-a putut prelua din ${service}: ${error}';
	@override String get pullsUnavailable => 'Serviciile nu sunt disponibile acum';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$ro extends Translations$home$logs$qsl$en {
	_Translations$home$logs$qsl$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'Card QSL';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$ro extends Translations$home$logs$panels$en {
	_Translations$home$logs$panels$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'Jurnal QSO';
	@override String get qsosDescription => 'QSO-urile indicativului selectat, din toate operațiunile.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Numărul total de QSO-uri sau căutarea indicativului QSO-ului selectat.';
	@override String get map => 'Hartă';
	@override String get mapDescription => 'Locația QSO-ului selectat.';
}

// Path: home.logs.import
class _Translations$home$logs$import$ro extends Translations$home$logs$import$en {
	_Translations$home$logs$import$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Indicativ: ${calls}',
		few: 'Indicative: ${calls}',
		other: 'Indicative: ${calls}',
	);
	@override String get noStationCall => 'Fără Indicativ de Stație';
	@override String date({required Object date}) => 'Dată: ${date}';
	@override String dateRange({required Object range}) => 'Interval de date: ${range}';
	@override String get skippedOne => '1 înregistrare nu a putut fi citită';
	@override String skippedOther({required Object count}) => '${count} înregistrări nu au putut fi citite';
	@override String get readingTitle => 'Se citește fișierul ADIF…';
	@override String get parsingTitle => 'Se analizează înregistrările…';
	@override String get comparingTitle => 'Se compară cu importurile anterioare…';
	@override String get checkingTitle => 'Se verifică duplicatele…';
	@override String get importingTitle => 'Se importă QSO-urile…';
	@override String readingDetail({required Object kb}) => '${kb} Kb';
	@override String checkingDetail({required Object done, required Object total}) => '${done} din ${total} verificate';
	@override String parsingDetail({required Object done, required Object total}) => '${done} din ${total} Kb';
	@override String comparingDetail({required Object done, required Object total}) => '${done} din ${total} comparate';
	@override String importingDetail({required Object imported, required Object total}) => '${imported} importate, din ${total}';
}

// Path: home.logs.review
class _Translations$home$logs$review$ro extends Translations$home$logs$review$en {
	_Translations$home$logs$review$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'Seturi de Revizuire';
	@override String get title => 'Revizuire';
	@override String get column => 'Problemă';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO de revizuit',
		few: '${n} QSO-uri de revizuit',
		other: '${n} de QSO-uri de revizuit',
	);
	@override String get pin => 'Păstrează pentru mai târziu';
	@override String get unpin => 'Nu mai păstra';
	@override String get dismissAll => 'Ignoră tot';
	@override String get close => 'Înapoi la jurnal';
	@override String get dismiss => 'Ignoră';
	@override String get restore => 'Restaurează';
	@override String get edited => 'Editat de atunci';
	@override String get empty => 'Nu a mai rămas nimic de revizuit aici';
	@override String get gone => 'Acel set de revizuire nu mai există';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$ro extends Translations$operation$layout$layouts$en {
	_Translations$operation$layout$layouts$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Implicit';
	@override String untitledName({required Object number}) => 'Aspect ${number}';
	@override String switcherLabel({required Object name}) => 'Aspect: ${name}';
	@override String get menuNew => 'Nou…';
	@override String get menuExport => 'Exportă…';
	@override String get menuImport => 'Importă…';
	@override String get menuTitle => 'Aspecte';
	@override String get newTitle => 'Aspect Nou';
	@override String get editTitle => 'Editează Aspectul';
	@override String get edit => 'Editează';
	@override String get duplicateCurrent => 'Duplică aspectul curent';
	@override String get startFromDefault => 'Pornește de la aspectul implicit';
	@override String get nameLabel => 'Nume';
	@override String get descriptionLabel => 'Descriere';
	@override String get create => 'Creează';
	@override String leaveEditTitle({required Object name}) => 'Salvezi modificările din „${name}”?';
	@override String get leaveEditBody => 'Acest aspect are modificări pe care nu le-ai salvat.';
	@override String get discard => 'Renunță';
	@override String get deleteTitle => 'Ștergi acest aspect?';
	@override String deleteBody({required Object name}) => 'Ești sigur că vrei să ștergi aspectul „${name}”?';
	@override String get exportTitle => 'Exportă Aspectul';
	@override String get exportPick => 'Panouri de exportat';
	@override String get tabSet => 'Grup de Taburi';
	@override String get exportAction => 'Exportă';
	@override String exported({required Object location}) => 'Aspect salvat în ${location}';
	@override String exportFailed({required Object error}) => 'Nu s-a putut exporta aspectul: ${error}';
	@override String get importTitle => 'Importă un Aspect';
	@override String importFromOtherView({required Object view}) => 'Creat pentru vizualizarea ${view}: panourile pe care le are doar acea vizualizare sunt omise.';
	@override String get viewHome => 'Acasă';
	@override String get viewOperation => 'Operațiune';
	@override String get viewLogs => 'Jurnale';
	@override String get viewChase => 'Vânătoare';
	@override String get importAsNew => 'Ca aspect nou';
	@override String get importReplace => 'În locul acestui aspect';
	@override String get importAdd => 'Adăugate la acest aspect';
	@override String get importAddHint => 'Panourile apar într-o coloană nouă, în dreapta.';
	@override String get importPick => 'Panouri de importat';
	@override String get importReplaceSettings => 'Înlocuiește setările panourilor deja configurate aici';
	@override String get importAction => 'Importă';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} nu este un aspect pe care această aplicație îl poate citi: ${problem}';
	@override String problemNotYaml({required Object line}) => 'textul nu este YAML valid (linia ${line})';
	@override String get problemNotLayoutFile => 'nu este un fișier de aspect Ham2K';
	@override String get problemNewerVersion => 'a fost scris de o versiune mai nouă a aplicației';
	@override String get problemNoArrangement => 'nu conține niciun aranjament';
	@override String get problemMalformed => 'o parte din el nu respectă formatul de aspect';
	@override String get problemTooLarge => 'este prea mare';
	@override String importPickerFailed({required Object error}) => 'Nu s-a putut deschide fișierul: ${error}';
	@override String importFailed({required Object error}) => 'Nu s-a putut importa aspectul: ${error}';
	@override String duplicateFailed({required Object error}) => 'Nu s-a putut copia aspectul: ${error}';
	@override String get importNothing => 'Niciun panou ales, așa că nu s-a importat nimic.';
	@override String importSkipped({required Object panels}) => 'Omise: ${panels}';
	@override String importKeptPinned({required Object panels}) => 'Păstrat ${panels}: aranjamentul pentru ecrane mici nu se poate lipsi de el.';
	@override String get notOffered => 'Nu este disponibil în această vizualizare';
	@override String get alreadyPlaced => 'Deja în acest aspect';
	@override String needsExtension({required Object name}) => 'Necesită ${name}';
	@override String get listRecoveredTitle => 'Numele aspectelor nu au putut fi citite';
	@override String get listRecoveredBody => 'Lista de aspecte a acestei vizualizări nu a putut fi citită. Toate aspectele sunt încă aici, numerotate în locul numelui.';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$ro extends Translations$operation$layout$panels$en {
	_Translations$operation$layout$panels$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'Jurnalul și câmpurile de introducere';
	@override String get infoDescription => 'Ce știm despre stația lucrată';
	@override String get infoTheme => 'Temă';
	@override String get infoThemeApp => 'Automat';
	@override String get infoThemeGray => 'Gri';
	@override String get infoThemeMuted => 'Estompat';
	@override String get infoThemeContrast => 'Contrast';
	@override String get infoThemeTeal => 'Verde-petrol';
	@override String get infoChecklistStyle => 'Stil Listă de Verificare';
	@override String get infoHighlightPending => 'Evidențiază ce e în așteptare';
	@override String get infoHighlightWorked => 'Evidențiază ce e lucrat';
	@override String get spotsDescription => 'Spoturi din clustere și din programele de activitate';
	@override String get mapDescription => 'Unde se află contactele';
	@override String get summariesDescription => 'Statisticile și punctajele operațiunii, în secțiunile și ordinea pe care le alegi';
	@override String get summariesSections => 'Secțiuni și Ordine';
	@override String get summariesDays => 'Fiecare zi';
	@override String get summariesReset => 'Resetează lista';
	@override String get summariesAllHidden => 'Toate secțiunile sunt ascunse. Alege-le pe cele de afișat în setările acestui panou.';
	@override String get clockDescription => 'Un cadran de ceas, în orice fus orar';
	@override String get clockFace => 'Cadran';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'Analogic';
	@override String get clockZone => 'Fus Orar';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'Acest dispozitiv';
	@override String get clockShowSeconds => 'Afișează secundele';
	@override String get weatherDescription => 'Condițiile actuale și pentru următoarele opt ore, acolo unde operezi';
	@override String get weatherUseOperationLocation => 'Folosește locația operațiunii';
	@override String get weatherLocation => 'Locație';
	@override String get weatherLocationDescription => 'O grilă (FN31pr) sau lat,lon. Ignorată cât timp „Folosește locația operațiunii” este bifat.';
	@override String get weatherNoLocation => 'Nicio locație setată. Dă acestui panou o locație în setările lui sau plasează-l într-o operațiune care are una.';
	@override String weatherBadLocation({required Object location}) => 'Nu s-a putut citi locația ${location}. Folosește o grilă precum FN31pr sau 42.36,-71.06.';
	@override String get weatherUnreachable => 'Nu s-a putut accesa Open-Meteo — fără rețea? Se va reîncerca în curând.';
	@override String get weatherUnreadable => 'Open-Meteo a răspuns, dar nu cu ceva lizibil. Se va reîncerca în curând.';
	@override String weatherGusts({required Object speed}) => 'rafale ${speed}';
	@override String get panelAgeNow => 'chiar acum';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} min în urmă',
		few: '${count} min în urmă',
		other: '${count} min în urmă',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${count} h în urmă',
		few: '${count} h în urmă',
		other: '${count} h în urmă',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$ro weatherConditions = _Translations$operation$layout$panels$weatherConditions$ro._(_root);
	@override String get websiteDescription => 'O pagină web aleasă de tine, într-un panou';
	@override String get websiteUrl => 'Adresă';
	@override String get websiteRefresh => 'Actualizare';
	@override String get websiteRefreshNever => 'Niciodată';
	@override String get websiteRefresh1 => 'La fiecare minut';
	@override String get websiteRefresh5 => 'La fiecare 5 minute';
	@override String get websiteRefresh15 => 'La fiecare 15 minute';
	@override String get websiteTitle => 'Numele Panoului';
	@override String get websiteRefreshNow => 'Actualizează acum';
	@override String get websiteNoUrl => 'Nicio adresă încă. Deschide setările acestui panou pentru a alege o pagină.';
	@override String get websiteBadUrl => 'Nu pare a fi o adresă web. Trebuie să înceapă cu https://';
	@override String get websiteNotHttps => 'Doar adresele https:// pot fi afișate aici.';
	@override String get websiteUnsupported => 'Paginile web nu pot fi afișate într-un panou pe acest sistem.';
	@override String get websiteOpenExternally => 'Deschide în Browser';
	@override String websiteLoadFailed({required Object reason}) => 'Nu s-a putut încărca pagina: ${reason}';
	@override String websiteBack({required Object site}) => 'Înapoi la ${site}';
	@override String get remoteScreenDescription => 'Un ecran, o aplicație sau o fereastră partajată de un alt dispozitiv al tău.';
	@override String get remoteScreenTarget => 'Ecran';
	@override String get remoteScreenChoose => 'Alege un ecran…';
	@override String get remoteScreenPickerTitle => 'Ecrane Partajate';
	@override String get remoteScreenPickerEmpty => 'Niciunul dintre dispozitivele tale nu partajează un ecran. Activează Partajează ecrane și ferestre în Setări → Alte Dispozitive, pe dispozitivul pe care vrei să-l vezi.';
	@override String get remoteScreenUnset => 'Niciun ecran ales. Deschide setările acestui panou pentru a alege unul pe care îl partajează celelalte dispozitive ale tale.';
	@override String get remoteScreenConnecting => 'Se conectează…';
	@override String get remoteScreenPeerAway => 'Acel dispozitiv nu este conectat acum.';
	@override String get remoteScreenNotOffered => 'Acel dispozitiv a oprit partajarea acestui ecran.';
	@override String get remoteScreenNoListener => 'Acel dispozitiv nu poate accepta conexiuni — verifică-i firewall-ul.';
	@override String get remoteScreenNoLan => 'Ecranele se partajează doar prin rețeaua locală, nu prin Bluetooth.';
	@override String get remoteScreenRefused => 'Acel dispozitiv a refuzat să partajeze acest ecran.';
	@override String get remoteScreenAdjust => 'Ajustează Vizualizarea';
	@override String get remoteScreenDetail => 'Detaliu';
	@override String get remoteScreenDetailStandard => 'Standard';
	@override String get remoteScreenDetailHigh => 'Ridicat';
	@override String get remoteScreenDetailMaximum => 'Maxim';
	@override String get remoteScreenAdjustDone => 'OK';
	@override String get remoteScreenZoomIn => 'Mărește';
	@override String get remoteScreenZoomOut => 'Micșorează';
	@override String get remoteScreenStopped => 'Ecranul sau fereastra respectivă nu mai este afișată.';
	@override String get remoteScreenCaptureFailed => 'Acel dispozitiv nu a putut captura ecranul — poate are nevoie de permisiunea de înregistrare a ecranului.';
	@override String get remoteScreenNoAnswer => 'Acel dispozitiv nu a răspuns. Poate nu are partajarea ecranului activată.';
	@override String get remoteScreenNoMedia => 'Nu s-a putut deschide o conexiune pentru imagine. Verifică firewall-ul acestui dispozitiv.';
	@override String get remoteScreenWrongAddress => 'Acel dispozitiv a refuzat conexiunea pentru imagine, pentru că a venit de la altă adresă de rețea. Dacă acest dispozitiv este în mai multe rețele, folosește doar una.';
	@override String get solarDescription => 'Condiții solare și geomagnetice, cu propagarea pe fiecare bandă';
	@override String get solarUnreachable => 'Nu s-a putut accesa hamqsl.com — fără rețea? Se va reîncerca în curând.';
	@override String get solarUnreadable => 'hamqsl.com a răspuns, dar nu cu date pe care să le putem folosi. Se va reîncerca în curând.';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => 'Zi';
	@override String get solarBandNight => 'Noapte';
	@override String get solarBandGood => 'Bună';
	@override String get solarBandFair => 'Medie';
	@override String get solarBandPoor => 'Slabă';
	@override String solarSources({required Object primary, required Object secondary}) => 'Surse: ${primary}, ${secondary}';
	@override String get remoteScreenDegraded => 'Conexiunea are dificultăți — se omit cadre.';
	@override String get remoteScreenStalled => 'Cadrele nu mai ajung — conexiunea poate fi prea lentă.';
	@override String get radioDescription => 'Panoul frontal al unui radio — frecvență, mod și putere, sub control CAT';
	@override String get radioStyle => 'Stil';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'Modern';
	@override String get radioRadio => 'Radio';
	@override String radioAutoNamed({required Object name}) => 'VFO A — ${name}';
	@override String get radioAutoNone => 'VFO A — niciun radio desemnat';
	@override String get radioNoRadio => 'Niciun radio de afișat. Alege unul în setările acestui panou sau adaugă unul în Configurația Stației.';
	@override String get radioNotConfigured => 'Acest radio nu este încă configurat. Alege-i portul sau adresa în Configurația Stației.';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => 'Radio neconectat';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'Conectează acest radio';
	@override String get radioDisconnect => 'Deconectează acest radio';
	@override String get radioStopConnecting => 'Oprește conectarea acestui radio';
	@override String get radioStale => 'FĂRĂ DATE';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'SWR';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'SWR ridicat';
	@override String get rotatorNoRotator => 'Niciun rotor de afișat. Alege unul în setările acestui panou sau adaugă unul în Configurația Stației.';
	@override String get rotatorNoLocation => 'Nicio locație pe care să se centreze harta. Setează una în setările acestui panou.';
	@override String get rotatorDisconnected => 'deconectat';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => 'nu răspunde';
	@override String get rotatorResetView => 'Afișează din nou toată harta';
	@override String get mapResetView => 'Înapoi la vizualizarea proprie a panoului';
	@override String rotatorElevation({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNorth => 'N';
	@override String get rotatorEast => 'E';
	@override String get rotatorSouth => 'S';
	@override String get rotatorWest => 'V';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$ro extends Translations$operation$export$compactFileNames$en {
	_Translations$operation$export$compactFileNames$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Folosește nume de fișiere compacte';
	@override String get descriptionOn => 'Se folosesc nume scurte, potrivite pentru încărcare, ca N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => 'Se folosesc nume lizibile, ca 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$ro extends Translations$operation$export$includePrivateData$en {
	_Translations$operation$export$includePrivateData$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Include informațiile private';
	@override String get descriptionOn => 'Numele, adresele, e-mailurile, grilele și notițele sunt incluse';
	@override String get descriptionOff => 'Numele, adresele, e-mailurile, grilele și notițele sunt omise';
	@override String get note => 'Exportul ADIF Complet include întotdeauna tot';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$ro extends Translations$operation$export$stash$en {
	_Translations$operation$export$stash$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => 'Adaugă mai întâi o adresă de e-mail';
	@override String get needsEmailBody => 'Ham2K File Stash trimite fișierele tale la adresa de e-mail a contului tău LoFi, iar cu ea te autentifici la stash.ham2k.net. Contul tău nu are încă una confirmată — adaug-o în Setări › Sincronizare în Cloud.';
	@override String get openSyncSettings => 'Deschide Sincronizare în Cloud';
	@override String get replaceTitle => 'Stash-ul recent va fi înlocuit';
	@override String replaceBody({required Object name}) => 'Ai trimis „${name}” cu mai puțin de 6 ore în urmă și încă nu a fost descărcat. Conturile gratuite păstrează un singur stash o dată, așa că dacă trimiți acum, îl înlocuiești.';
	@override String get replaceConfirm => 'Trimite oricum';
	@override String get failedTitle => 'Nu s-a putut trimite la Ham2K File Stash';
	@override String get sentTitle => 'Trimis la Ham2K File Stash';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Poți recupera acest fișier vizitând **[stash.ham2k.net](https://stash.ham2k.net)** în orice browser.',
		few: 'Poți recupera aceste fișiere vizitând **[stash.ham2k.net](https://stash.ham2k.net)** în orice browser.',
		other: 'Poți recupera aceste fișiere vizitând **[stash.ham2k.net](https://stash.ham2k.net)** în orice browser.',
	);
	@override String get mayHaveArrived => 'Niciun răspuns de la stash — fișierul poate să fi ajuns totuși. Verifică stash.ham2k.net înainte de a trimite din nou';
	@override String get notSent => 'netrimis';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: 'Acest fișier nu a ajuns:',
		few: 'Aceste ${n} fișiere nu au ajuns:',
		other: 'Aceste ${n} de fișiere nu au ajuns:',
	);
	@override String get emailOffer => 'Sau, pentru confortul tău, îți putem trimite un e-mail cu un link direct.';
	@override String get emailMe => 'Trimite-mi un link prin e-mail';
	@override String get emailSent => 'Ți-am trimis prin e-mail un link de descărcare.';
	@override String emailFailed({required Object error}) => 'Nu s-a putut trimite e-mailul: ${error}';
	@override String get freeTier => 'Conturile gratuite pot păstra un singur stash o dată. Abonații pot păstra câte doresc.';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} fișier trimis la Ham2K File Stash (stash.ham2k.net)',
		few: '${n} fișiere trimise la Ham2K File Stash (stash.ham2k.net)',
		other: '${n} de fișiere trimise la Ham2K File Stash (stash.ham2k.net)',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$ro extends Translations$operation$export$push$en {
	_Translations$operation$export$push$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sincronizare și Trimitere la Servicii';
	@override String get pushOnlyTitle => 'Trimitere la Servicii';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO de trimis',
		few: '${n} QSO-uri de trimis',
		other: '${n} de QSO-uri de trimis',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} de eliminat',
		few: '${n} de eliminat',
		other: '${n} de eliminat',
	);
	@override String toSendTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO de trimis la ${destination}',
		few: '${n} QSO-uri de trimis la ${destination}',
		other: '${n} de QSO-uri de trimis la ${destination}',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO trimis',
		few: 'Toate cele ${n} QSO-uri trimise',
		other: 'Toate cele ${n} de QSO-uri trimise',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO trimis la ${destination}',
		few: 'Toate cele ${n} QSO-uri trimise la ${destination}',
		other: 'Toate cele ${n} de QSO-uri trimise la ${destination}',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} QSO trimis',
		few: '${n} QSO-uri trimise',
		other: '${n} de QSO-uri trimise',
	);
	@override String get nothingToSend => 'Nimic de trimis';
	@override String get done => 'Finalizat';
	@override String pending({required Object count}) => '${count} în așteptare';
	@override String completed({required Object count}) => '${count} finalizate';
	@override String get button => 'Trimite';
	@override String buttonFor({required Object name}) => 'Trimite: ${name}';
	@override String progress({required Object done, required Object total}) => 'Se trimit ${done} din ${total}…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count,
		one: '${n} a eșuat: ${error}',
		few: '${n} au eșuat, primul: ${error}',
		other: '${n} au eșuat, primul: ${error}',
	);
	@override String pushFailed({required Object error}) => 'Trimiterea a eșuat: ${error}';
	@override String get timedOut => 'Serviciul a răspuns prea greu, așa că trimiterea s-a oprit. Trimite din nou pentru a termina.';
	@override String loadFailed({required Object error}) => 'Nu s-au putut verifica serviciile: ${error}';
	@override String get checkFailed => 'Nu s-a putut verifica';
	@override String get review => 'Revizuiește';
	@override String reviewFor({required Object name}) => 'Revizuiește QSO-urile pe care ${name} nu le-a acceptat';
	@override String get reviewNotKept => 'Din motive neașteptate, lista de revizuire cu erori și alte probleme nu a putut fi pregătită. Trimite din nou pentru a mai încerca o dată.';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$ro extends Translations$operation$spots$continents$en {
	_Translations$operation$spots$continents$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get af => 'Africa';
	@override String get as => 'Asia';
	@override String get eu => 'Europa';
	@override String get na => 'America de Nord';
	@override String get oc => 'Oceania';
	@override String get sa => 'America de Sud';
	@override String get an => 'Antarctica';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$ro extends Translations$operation$spots$filters$en {
	_Translations$operation$spots$filters$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtrează Spoturile';
	@override String get band => 'Bandă';
	@override String get mode => 'Mod';
	@override String get age => 'Vechime';
	@override String get sources => 'Surse';
	@override String get continent => 'Continent';
	@override String get sorting => 'Sortare';
	@override String get sortByTime => 'După Ora Spotului';
	@override String get sortByFrequency => 'După Frecvență';
	@override String get sortByWanted => 'Cele Mai Căutate';
	@override String get groupByBand => 'Grupare după Bandă';
	@override String get groupCallsWithNotes => 'Grupare întâi indicative cu notițe';
	@override String get alertingOnly => 'Doar Spoturi cu Alerte';
	@override String get sourceNoReply => 'Fără răspuns';
	@override String get sourceError => 'Eroare';
	@override String get sourceLocal => 'Introduse aici';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$ro extends Translations$operation$spots$logConflict$en {
	_Translations$operation$spots$logConflict$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Panoul de logare este ocupat';
	@override String get editingBody => 'Editezi un contact logat. Loghezi acest spot în schimb sau te întorci să termini editarea?';
	@override String get composingBody => 'Ai început să introduci un contact. Loghezi acest spot în schimb sau te întorci să termini ce scriai?';
	@override String get goBack => 'Înapoi';
	@override String get clearAndLog => 'Golește și loghează spotul';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$ro extends Translations$settings$logging$leftieMode$en {
	_Translations$settings$logging$leftieMode$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mod pentru stângaci';
	@override String get descriptionOn => 'Se folosește aspectul pentru stângaci';
	@override String get descriptionOff => 'Se folosește aspectul pentru dreptaci';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$ro extends Translations$settings$logging$countryFlags$en {
	_Translations$settings$logging$countryFlags$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Steaguri Țări';
	@override String get dx => 'Afișează doar pentru contactele DX';
	@override String get all => 'Afișează steaguri pentru toate contactele';
	@override String get none => 'Nu afișa niciun steag';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$ro extends Translations$settings$logging$countryFlagsDescription$en {
	_Translations$settings$logging$countryFlagsDescription$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get dx => 'Se afișează steaguri doar pentru contactele DX';
	@override String get all => 'Se afișează steaguri pentru toate contactele';
	@override String get none => 'Nu se afișează niciun steag';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$ro extends Translations$settings$logging$suggestDefaultOperator$en {
	_Translations$settings$logging$suggestDefaultOperator$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sugerează Operatorul';
	@override String get descriptionOn => 'Se oferă indicativul tău ca operator când o operațiune rulează sub alt indicativ de stație';
	@override String get descriptionOff => 'Operatorul rămâne gol dacă nu îl completezi';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$ro extends Translations$settings$logging$showBearing$en {
	_Translations$settings$logging$showBearing$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Afișează Azimutul';
	@override String get descriptionOn => 'Se afișează azimutul estimat către stație';
	@override String get descriptionOff => 'Nu se afișează informații despre azimut';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$ro extends Translations$settings$logging$showReverseBearing$en {
	_Translations$settings$logging$showReverseBearing$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Afișează și azimutul invers';
	@override String get descriptionOn => 'Se afișează și azimutul de la stație, ca „45° / 225°”';
	@override String get descriptionOff => 'Se afișează doar azimutul către stație';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$ro extends Translations$settings$logging$swapLoggingFields$en {
	_Translations$settings$logging$swapLoggingFields$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Inversează câmpurile de logare';
	@override String get oursFirst => 'Ale noastre întâi';
	@override String get theirsFirst => 'Ale lor întâi';
	@override String get byStyle => 'După Run / S&P';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$ro extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	_Translations$settings$logging$swapLoggingFieldsDescription$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => 'Se afișează mereu întâi câmpurile noastre';
	@override String get theirsFirst => 'Se afișează mereu întâi câmpurile lor';
	@override String get byStyle => 'Se afișează întâi câmpurile lor cât timp faci S&P';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$ro extends Translations$settings$logging$trackOpStyle$en {
	_Translations$settings$logging$trackOpStyle$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Urmărește stilurile de operare run / S&P';
	@override String get never => 'Niciodată';
	@override String get keyer => 'Când folosești un keyer';
	@override String get always => 'Întotdeauna';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$ro extends Translations$settings$logging$trackOpStyleDescription$en {
	_Translations$settings$logging$trackOpStyleDescription$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get never => 'Nu se urmărește dacă faci run sau S&P';
	@override String get keyer => 'Se urmărește după ce transmiți un mesaj sau alegi singur Run ori S&P, într-o operațiune';
	@override String get always => 'Se urmărește dacă faci run sau S&P și se înregistrează la fiecare contact';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$ro extends Translations$settings$logging$alwaysShowStyle$en {
	_Translations$settings$logging$alwaysShowStyle$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Afișează mereu indicatorul Run/S&P';
	@override String get descriptionOn => 'Se afișează în run sau S&P';
	@override String get descriptionOff => 'Se afișează doar în run';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$ro extends Translations$settings$logging$autoAdvanceFields$en {
	_Translations$settings$logging$autoAdvanceFields$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Avans Automat între Câmpuri';
	@override String get description => 'Trece automat mai departe când valoarea completă e introdusă, doar la unele câmpuri (marcate cu *)';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$ro extends Translations$settings$logging$defaultReport$en {
	_Translations$settings$logging$defaultReport$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Raport implicit — Fonie';
	@override String get description => 'Folosit când Trimis sau Primit rămâne gol în SSB, FM sau AM';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$ro extends Translations$settings$logging$defaultReportCW$en {
	_Translations$settings$logging$defaultReportCW$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Raport implicit — CW și moduri digitale';
	@override String get description => 'Folosit când Trimis sau Primit rămâne gol în CW, RTTY și alte moduri digitale';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$ro extends Translations$settings$logging$defaultReportFT8$en {
	_Translations$settings$logging$defaultReportFT8$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Raport implicit — FT8 și moduri pentru semnale slabe';
	@override String get description => 'Folosit când Trimis sau Primit rămâne gol în FT8, FT4, JS8, Q65 și modurile JT';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$ro extends Translations$settings$logging$numbersRow$en {
	_Translations$settings$logging$numbersRow$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rând Numere';
	@override String get description => 'Afișează un rând de taste numerice deasupra tastaturii în timpul logării';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$ro extends Translations$settings$logging$numbersRowExtra$en {
	_Translations$settings$logging$numbersRowExtra$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tasta bară oblică și punct';
	@override String get description => 'Adaugă o tastă contextuală: „/” pentru indicative, „.” pentru numere';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$ro extends Translations$settings$logging$numbersRowVibrate$en {
	_Translations$settings$logging$numbersRowVibrate$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vibrează la apăsarea tastelor';
	@override String get description => 'Răspuns haptic când atingi o tastă numerică';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$ro extends Translations$settings$catServer$protocolOpts$en {
	_Translations$settings$catServer$protocolOpts$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get off => 'Dezactivat';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$ro extends Translations$settings$cluster$errors$en {
	_Translations$settings$cluster$errors$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'niciun indicativ de operator pentru autentificare';
	@override String get connectFailed => 'nodul nu a putut fi accesat';
	@override String get needsPassword => 'nodul cere o parolă și niciuna nu este salvată';
	@override String get loginFailed => 'nodul nu a acceptat autentificarea';
	@override String get disconnected => 'nodul a închis conexiunea';
	@override String get timeout => 'nodul nu a răspuns';
	@override String get off => 'Setarea „Conectează-te la cluster” este dezactivată';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$ro extends Translations$settings$radio$units$en {
	_Translations$settings$radio$units$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$ro extends Translations$settings$radio$pttKey$en {
	_Translations$settings$radio$pttKey$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Controlează PTT-ul cu Tastatura';
	@override late final _Translations$settings$radio$pttKey$modes$ro modes = _Translations$settings$radio$pttKey$modes$ro._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$ro descriptions = _Translations$settings$radio$pttKey$descriptions$ro._(_root);
	@override String get key => 'Tasta PTT';
	@override String get pill => 'TX';
	@override String get transmitting => 'În emisie';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$ro extends Translations$settings$radio$smartVfoSnap$en {
	_Translations$settings$radio$smartVfoSnap$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rotunjire Inteligentă VFO';
	@override String get descriptionOn => 'După ce oprești rotirea butonului, frecvența se rotunjește la un pas rezonabil. Doar în modurile de fonie.';
	@override String get descriptionOff => 'Frecvența rămâne exact unde ai acordat-o.';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$ro extends Translations$settings$radio$snapDebounce$en {
	_Translations$settings$radio$snapDebounce$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rotunjire Inteligentă: Întârziere de stabilizare';
	@override String get description => 'Cât timp trebuie să stea butonul nemișcat înainte ca frecvența să fie rotunjită. Mai scurt pare imediat; mai lung lasă loc unei mișcări lente.';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$ro extends Translations$settings$radio$snapLongMove$en {
	_Translations$settings$radio$snapLongMove$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rotunjire Inteligentă: Mișcare lungă';
	@override String get description => 'La o mișcare de cel puțin atât, frecvența se rotunjește la un kHz întreg, oricât de încet ai terminat.';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$ro extends Translations$settings$radio$snapMinMove$en {
	_Translations$settings$radio$snapMinMove$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rotunjire Inteligentă: Cea mai mică mișcare';
	@override String get description => 'La o mișcare mai mică decât atât, frecvența nu se rotunjește, așa că acordul fin rămâne neatins.';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$ro extends Translations$settings$radio$snapMinSpeed$en {
	_Translations$settings$radio$snapMinSpeed$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rotunjire Inteligentă: Cea mai lentă mișcare';
	@override String get description => 'Dacă rotești butonul mai încet decât atât, frecvența nu se rotunjește, decât dacă a fost o mișcare lungă.';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$ro extends Translations$settings$radio$enterSends$en {
	_Translations$settings$radio$enterSends$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESM Oprit';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Enter trimite mesaje';
	@override String get off => 'Oprit';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Enter trimite mesaje: ${state}. Atinge pentru a schimba.';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$ro extends Translations$settings$radio$keyerSpeed$en {
	_Translations$settings$radio$keyerSpeed$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Viteza Keyer-ului';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$ro extends Translations$settings$radio$cwMessages$en {
	_Translations$settings$radio$cwMessages$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mesaje Keyer CW';
	@override String get notSupported => 'Radioul curent nu suportă manipularea CW';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'Mesaj ${n}';
	@override String get labelField => 'Etichetă';
	@override String labelKey({required Object n}) => 'Eticheta F${n}';
	@override String get details => 'Detalii';
	@override String get empty => '(gol)';
	@override String get sets => 'Set de Mesaje';
	@override String get setDefault => 'Implicit';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'Mesaje ESM';
	@override String get setSaved => 'Mesajele Mele';
	@override String get setsTitle => 'Seturi de Mesaje CW';
	@override String get manageSets => 'Gestionează Seturile CW…';
	@override String get fileLabel => 'Set de mesaje CW Ham2K';
	@override String get fileStem => 'Mesaje CW';
	@override String get repeat => 'Repetă Mesajul 1';
	@override String get repeatShort => 'Repetă M1';
	@override String get cooldown => 'Pauză înainte de repetare';
	@override String cooldownSeconds({required Object n}) => '${n} secunde';
	@override String get repeatWait => 'Se repetă';
	@override String get keyboard => 'Tastează pentru a trimite';
	@override String get keyboardField => 'Tastează pentru a trimite';
	@override String get help => 'Ajutor';
	@override String get helpTitle => 'Scrierea Mesajelor CW';
	@override String get helpIntro => 'Mesajele pot folosi șabloane cu următoarele valori:';
	@override String get helpOpCall => 'Indicativul tău';
	@override String get helpQsoCall => 'Indicativul lor — într-o stivă //, indicativul care va fi logat';
	@override String get helpQsoFullCall => 'Indicativul lor, dacă este un indicativ valid; gol pentru unul parțial';
	@override String get helpQsoPartial => 'Un indicativ parțial; gol dacă există un indicativ complet valid';
	@override String get helpQsoNextCall => 'Într-o stivă //, indicativul care va fi selectat următorul pentru logare, dacă este un indicativ complet valid';
	@override String get helpQsoNextPartial => 'Într-o stivă //, următorul parțial după logarea contactului curent';
	@override String get helpQsoName => 'Prenumele lor, așa cum a fost tastat sau, altfel, din căutare';
	@override String get helpQsoState => 'Statul lor, așa cum a fost tastat sau, altfel, din căutare';
	@override String get helpKeyerMsg => 'Mesajul 1 așa cum ar fi trimis, în interiorul altui mesaj. Valabil pentru mesajele de la 1 la 8';
	@override String get helpQsoRst => 'Raportul pe care îl trimiți';
	@override String get helpQsoSerial => 'Numărul tău de serie, într-un concurs care trimite unul';
	@override String get helpPad => 'Completează cu zerouri până la atâtea cifre: 7 se trimite ca 007';
	@override String get helpCut => 'Cifre prescurtate, T pentru 0 și N pentru 9: 599 se trimite ca 5NN';
	@override String get helpCutDigits => 'Alege cifrele de prescurtat, între ghilimele — 0 este T, 1 este A, 5 este E, 9 este N';
	@override String get helpFullExample => 'Exemplu complet:';
	@override String get helpExample => 'Trimite W1AW 5NN TT7';
	@override String get helpEsmIntro => 'Cu Enter trimite mesaje activat, Enter transmite mesajele după tasta lor de funcție, ca în N1MM. Setul Mesaje ESM începe cu acestea:';
	@override String get helpEsmCq => 'În Run, Enter cu câmpul de indicativ gol cheamă CQ';
	@override String get helpEsmExchange => 'Schimbul tău: după indicativul lor în Run, după ce îți răspund în S&P';
	@override String get helpEsmThanks => 'Mulțumiri, după ce contactul a fost logat: qso este contactul așa cum a fost logat, next cel care urmează';
	@override String get helpEsmMyCall => 'În S&P, indicativul tău către stația căreia îi răspunzi';
	@override String get helpEsmHisCall => 'În Run, indicativul lor înaintea schimbului tău';
	@override String get helpEsmAgain => 'Cere din nou când nu s-a recepționat nimic din schimbul lor';
	@override String get helpEsmStackThanks => 'F3 sugerat pentru stive //: mulțumește, apoi cheamă următoarea stație din stivă și trimite schimbul tău sau cere înapoi un parțial (TU KR?); dacă nu mai rămâne nimic, doar TU';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$ro extends Translations$settings$radio$keyerControl$en {
	_Translations$settings$radio$keyerControl$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => 'Keyer';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'Voce';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$ro extends Translations$settings$radio$voiceMessages$en {
	_Translations$settings$radio$voiceMessages$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mesaje Keyer de Fonie';
	@override String get notSupported => 'Radioul curent nu suportă mesaje de fonie';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'Mesaj ${n}';
	@override String messageTitle({required Object n}) => 'Memorie vocală ${n}';
	@override String get labelField => 'Etichetă';
	@override String labelKey({required Object n}) => 'Eticheta memoriei vocale ${n}';
	@override String durationSeconds({required Object n}) => '${n} s';
	@override String get emptyOnRadio => 'Goală';
	@override String get notMeasured => 'Durată necunoscută';
	@override String get recordButton => 'Înregistrează';
	@override String get stopButton => 'Stop';
	@override String get repeat => 'Repetă Mesajul 1';
	@override String recordHelpTitle({required Object model}) => 'Note pentru ${model}:';
	@override String namedOnDevice({required Object device}) => 'Aceste memorii sunt în radioul de la ${device}. Numele și duratele lor aparțin acelui dispozitiv.';
	@override String get namedOnRadio => 'Salvat în radio, unde îl văd și ceilalți clienți ai săi.';
	@override String get recordHelpYaesuDvs => 'Așteaptă indicatorul [REC] pe radio, apoi ține apăsat butonul PTT și înregistrează mesajul. Încheie-l apăsând butonul STOP aici în aplicație înainte de a elibera PTT-ul, pentru a evita clicurile nedorite.';
	@override String get recordHelpFt891 => 'Așteaptă ca indicatorul [REC] să clipească de cel puțin patru ori, apoi ține apăsat butonul PTT și înregistrează mesajul. Încheie-l apăsând butonul STOP aici în aplicație înainte de a elibera PTT-ul, pentru a evita clicurile nedorite.';
	@override String get recordHelpK3 => 'Setează câștigul MIC pentru 5 bare ALC pe vârfurile vocii. Apasă REC (niciodată PTT), apoi M1–M4, vorbește și apasă REC pentru a opri. Ține apăsat REC pentru a comuta între cele două bănci ale radioului.';
	@override String get pill => 'Voce';
	@override String play({required Object n}) => 'Redă memoria ${n}';
	@override String get stop => 'Stop';
	@override String record({required Object n}) => 'Înregistrează memoria ${n}';
	@override String get stopRecording => 'Oprește înregistrarea';
	@override String get playing => 'Se redă…';
	@override String get recording => 'Se înregistrează…';
	@override String recordingMemory({required Object label}) => 'Se înregistrează ${label}';
	@override String get doubtful => 'A redat radioul mesajul? A raportat imediat că este inactiv.';
	@override String get recordOnRadio => 'Memoriile trebuie înregistrate direct pe radio.';
	@override String get sets => 'Set de Mesaje';
	@override String get soundFilesSet => 'Fișiere audio de pe acest calculator';
	@override String get openFileButton => 'Deschide Fișier';
	@override String deleteSetConfirm({required Object name}) => 'Ștergi ${name} și înregistrările sale? Această acțiune nu poate fi anulată.';
	@override String get setsTitle => 'Seturi de Mesaje Vocale';
	@override String get manageSets => 'Gestionează Seturile Vocale…';
	@override String get fileLabel => 'Set de mesaje vocale Ham2K';
	@override String get fileStem => 'Mesaje Vocale';
	@override String get output => 'Trimite audio către';
	@override String outputFor({required Object radio}) => 'Trimite audio pentru Radioul ${radio} către';
	@override String get input => 'Înregistrează de la';
	@override String get outputRadio => 'Trimite către radio prin rețea';
	@override String get inputDefault => 'Implicitul sistemului';
	@override String get pickDevice => 'Alege un dispozitiv audio';
	@override String deviceMissing({required Object name}) => '${name} (neconectat)';
	@override String get lead => 'Întârziere la trecerea în emisie';
	@override String get tail => 'Întârziere la revenirea pe recepție';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => 'Ascultă';
	@override String get notRecorded => 'Neînregistrat';
	@override String get unplayable => 'Nu se poate reda acest fișier';
	@override String get problemNoOutput => 'Alege dispozitivul audio care alimentează radioul înainte de a reda un mesaj.';
	@override String get problemOutputMissing => 'Dispozitivul audio care alimentează radioul nu este conectat.';
	@override String get problemInputMissing => 'Dispozitivul de înregistrare nu este conectat.';
	@override String get problemDeviceFailed => 'Dispozitivul audio nu a putut fi deschis.';
	@override String get problemNotRecorded => 'Acel mesaj nu are încă nicio înregistrare.';
	@override String get problemRecordingSilent => 'Dispozitivul de înregistrare nu a captat niciun sunet, așa că mesajul a rămas neschimbat. Verifică intrarea și dacă aplicația are permisiunea de a folosi microfonul.';
	@override String get problemRadioAudioUnavailable => 'Radioul nu preia acum audio de la aplicație. Are nevoie de o conexiune prin rețea la radio.';
	@override String get problemSourceRefused => 'Radioul nu a comutat audio-ul de emisie pe aplicație, așa că mesajul s-a oprit. Setează radioul să emită audio-ul aplicației.';
	@override String get problemCannotKey => 'Acest radio nu poate fi trecut în emisie prin CAT, deci calculatorul nu poate reda mesaje prin el.';
	@override String get problemUnplayable => 'Fișierul acelui mesaj nu este un fișier audio pe care aplicația îl poate reda. Folosește un fișier WAV, FLAC sau MP3 sau înregistrează-l din nou.';
	@override String get problemRecordingFailed => 'Înregistrarea s-a întrerupt, așa că mesajul a rămas neschimbat. Verifică dacă dispozitivul de înregistrare este încă conectat și dacă există spațiu pe disc.';
	@override String get problemFileFailed => 'Înregistrarea nu a putut fi salvată în locul mesajului, așa că mesajul a rămas neschimbat.';
	@override String problemWordsMissing({required Object words}) => 'Acel mesaj are nevoie de cuvinte pe care nu le-ai înregistrat: ${words}.';
	@override String problemTemplateFailed({required Object error}) => 'Șablonul acelui mesaj are o problemă: ${error}';
	@override String get problemNoOperation => 'Mesajele spuse cu cuvintele tale se redau într-o operațiune sau în Vânătoare, unde există un contact pentru care să fie spuse.';
	@override String get problemNothingSaid => 'Acel mesaj nu spune nimic pentru acest contact.';
	@override String get templateField => 'Spune cu cuvintele mele';
	@override String get templateHelp => 'Lasă gol pentru a reda înregistrarea. Altfel, mesajul este spus cu cuvintele înregistrate de tine, completate pentru fiecare contact, folosind aceste valori:';
	@override String get help => 'Ajutor';
	@override String get helpTitle => 'Mesaje Spuse cu Cuvintele Tale';
	@override String get helpFullExample => 'Un mesaj întreg:';
	@override String get helpExample => 'Indicativul lor, raportul lor și înregistrarea ta cu „QSL?”';
	@override String get playOnRadio => 'Redă pe Radio';
	@override String get templateHelpCall => 'Indicativul lor';
	@override String get templateHelpReport => 'Raportul pe care i-l dai';
	@override String get templateHelpMessage => 'Înregistrarea mesajului 2, redată ca atare';
	@override String get voiced => 'Spus cu cuvintele tale';
	@override String willSay({required Object words}) => 'Spune: ${words}';
	@override String willSayMissing({required Object words}) => 'Neînregistrate încă: ${words}';
	@override String get previewNoOperation => 'Deschide o operațiune pentru a vedea ce va spune.';
	@override String get wordsDescription => 'Folosește propria voce pentru indicative, numere și altele.';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$ro extends Translations$settings$radio$voiceWords$en {
	_Translations$settings$radio$voiceWords$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Înregistrări de Cuvinte';
	@override String get callField => 'Cuvinte pentru operator';
	@override String get intro => 'Înregistrează fiecare cuvânt sau număr de trei ori, legat și repede, așa cum îl spui într-un indicativ. Frazele mai lungi se înregistrează o singură dată. Înregistrează încă o citire, până la cinci, iar mesajele le combină, ca să nu sune niciodată la fel de două ori.';
	@override String get recordAnother => 'Înregistrează Încă Una';
	@override String reading({required Object n}) => 'Înregistrarea ${n}';
	@override String takeOpening({required Object n}) => 'Prima repetare ${n}';
	@override String takeMiddle({required Object n}) => 'Repetarea din mijloc ${n}';
	@override String takeClosing({required Object n}) => 'Ultima repetare ${n}';
	@override String get deleteReading => 'Șterge înregistrarea';
	@override String deleteReadingTitle({required Object word}) => 'Ștergi această înregistrare a cuvântului „${word}”?';
	@override String get recordAll => 'Înregistrează Tot';
	@override String get deleteAll => 'Șterge Tot';
	@override String deleteAllTitle({required Object call}) => 'Ștergi toate înregistrările pentru ${call}?';
	@override String get recordAllIntro => 'Citește fiecare cum ai face-o în eter, apoi oprește. Fiecare cuvânt spus se redă separat: păstrează-l și treci la următorul sau înregistrează-l din nou.';
	@override String recordAllSet({required Object n, required Object missing, required Object total}) => 'Setul ${n}: ${missing} din ${total} încă de înregistrat';
	@override String get recordAllDone => 'Fiecare cuvânt are toate cele cinci înregistrări pentru fiecare repetare.';
	@override String get reRecord => 'Reînregistrează (Backspace)';
	@override String get acceptNext => 'Următorul (Spațiu)';
	@override String get recordSpace => 'Înregistrează (Spațiu)';
	@override String get stopSpace => 'Stop (Spațiu)';
	@override String get skip => 'Omite';
	@override String get splitWordCount => 'Nu s-au găsit toate cuvintele. Citește din nou, puțin mai clar.';
	@override String recordingOne({required Object word}) => 'Spune „${word} ${word} ${word}”, apoi apasă Stop.';
	@override String recordingOnce({required Object words}) => 'Spune „${words}”, apoi apasă Stop.';
	@override String get notRecorded => 'Neînregistrat';
	@override String get addPhrase => 'Adaugă Frază';
	@override String get phraseField => 'Fraza, așa cum o scrii într-un mesaj';
	@override String get deletePhrase => 'Șterge fraza';
	@override String get tryField => 'Încearcă să spui';
	@override String get pauseLetters => 'Pauză între litere';
	@override String get pauseWords => 'Pauză între cuvinte';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => 'Viteză';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => 'Setări Avansate';
	@override String get splitSilent => 'Nu s-a auzit nimic în înregistrare.';
	@override String get splitNotThreeTakes => 'Nu s-au găsit trei repetări. Spune cuvântul de trei ori, legat, și încearcă din nou.';
	@override String get splitLineCount => 'Nu s-au găsit toate cuvintele în citire. Citește fiecare cuvânt de trei ori, cu o respirație între cuvinte.';
	@override String get splitLinesTooClose => 'Cuvintele nu au putut fi deosebite. Lasă o respirație mai lungă între cuvinte.';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$ro extends Translations$settings$radio$avoidZeroBeat$en {
	_Translations$settings$radio$avoidZeroBeat$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Evită Bătăile Zero pe Spoturi';
	@override String get descriptionOn => 'Cu un radio conectat, se acordă la câțiva Hz de un spot CW, ca nu toți cei care îi răspund să cheme pe aceeași notă.';
	@override String get descriptionOff => 'Se acordă exact pe frecvența spotului.';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$ro extends Translations$settings$radio$zeroBeatRange$en {
	_Translations$settings$radio$zeroBeatRange$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bătăi Zero: Interval de evitare';
	@override String get description => 'Cât de departe de frecvența spotului, de o parte sau de alta. Decalajul nu este niciodată aproape de zero — ar fi din nou bătăi zero.';
}

// Path: settings.map.style
class _Translations$settings$map$style$ro extends Translations$settings$map$style$en {
	_Translations$settings$map$style$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stilul Hărții';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$ro extends Translations$settings$map$showCallsigns$en {
	_Translations$settings$map$showCallsigns$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Afișează Indicativele';
	@override String get description => 'Fiecare contact este o etichetă cu indicativul său, în culoarea benzii';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$ro extends Translations$settings$map$showGrayline$en {
	_Translations$settings$map$showGrayline$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Afișează Linia Gri';
	@override String get description => 'Umbrește partea de noapte a Pământului, cu crepusculul ca gradient';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$ro extends Translations$settings$map$movement$en {
	_Translations$settings$map$movement$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mișcările Hărții';
	@override String get zoomLine => 'Zoom pe linia QSO-ului curent';
	@override String get zoomLocation => 'Zoom pe locația QSO-ului curent';
	@override String get centerLine => 'Centrează pe linia QSO-ului curent';
	@override String get centerLocation => 'Centrează pe locația QSO-ului curent';
	@override String get none => 'Nu schimba vederea hărții';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$ro extends Translations$settings$map$framing$en {
	_Translations$settings$map$framing$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Încadrarea Hărții';
	@override String get allQsos => 'Încadrează toate QSO-urile';
	@override String get country => 'Încadrează țara noastră';
	@override String get continent => 'Încadrează continentul nostru';
	@override String get world => 'Încadrează întreaga lume';
	@override String get none => 'Nu schimba vederea hărții';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$ro extends Translations$settings$map$styleOpts$en {
	_Translations$settings$map$styleOpts$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get automatic => 'Automat';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$ro extends Translations$settings$privacy$shareAppData$en {
	_Translations$settings$privacy$shareAppData$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Partajează datele de utilizare a aplicației';
	@override String get descriptionOn => 'Se partajează date despre utilizare, configurare, blocări și performanță pentru a ne ajuta să îmbunătățim aplicația';
	@override String get descriptionOff => 'Datele de utilizare ale aplicației rămân private.\nEchipa Ham2K nu va putea detecta blocări sau alte probleme.';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$ro extends Translations$settings$privacy$shareOpData$en {
	_Translations$settings$privacy$shareOpData$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Partajează date despre operațiuni';
	@override String get descriptionOn => 'Se partajează public și cu alți utilizatori unele date despre operațiuni';
	@override String get descriptionOff => 'Datele despre operațiuni rămân private';
}

// Path: settings.station.models
class _Translations$settings$station$models$ro extends Translations$settings$station$models$en {
	_Translations$settings$station$models$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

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
	@override String get yaesuGeneric => 'Yaesu - Generic';
	@override String get icomGeneric => 'Icom - Generic';
	@override String get kenwoodGeneric => 'Kenwood - Generic';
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
	@override String get elecraftGeneric => 'Elecraft - Generic';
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
	@override String get rigctld => 'Radio controlat prin rigctld';
	@override String get rigctldNodeName => 'Radioul Meu (prin rigctld)';
	@override String get flrig => 'Radio controlat prin flrig';
	@override String get flrigNodeName => 'Radioul Meu (prin flrig)';
	@override String get hrd => 'Radio controlat prin Ham Radio Deluxe®';
	@override String get hrdNodeName => 'Radioul Meu (prin HRD)';
	@override String get n3fjp => 'Radio controlat prin N3FJP';
	@override String get n3fjpNodeName => 'Radioul Meu (prin N3FJP)';
	@override String get commander => 'Radio controlat prin DXLab Commander';
	@override String get commanderNodeName => 'Radioul Meu (prin Commander)';
	@override String get antenna => 'Antenă';
	@override String get key => 'Manipulator CW';
	@override String get midiController => 'Controler MIDI';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'Receptor GPS';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'Radio Simulat';
	@override String get placeholderRadioNodeName => 'Radio Simulat';
	@override String get simulatedRotator => 'Rotor Simulat';
	@override String get simulatedSwitch => 'Comutator de Antenă Simulat';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Sierra Radio CX-1 Coax Switch';
	@override String get gs232a => 'Interfață de Rotor Yaesu GS-232A';
	@override String get pstRotator => 'PstRotator (Control UDP)';
	@override String get buddihex => 'Rotor de Catarg BuddiHex (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Server Green Heron Everyware';
	@override String get everywareRotor => 'Rotor Green Heron Everyware';
	@override String get everywareSwitch => 'Comutator Green Heron Everyware';
	@override String get everywareDirectional => 'Comutator direcțional Green Heron Everyware';
	@override String get otrsp => 'Comutator SO2R (OTRSP)';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer (orice receptor)';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$ro extends Translations$settings$station$transports$en {
	_Translations$settings$station$transports$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get network => 'Rețea/WiFi';
	@override String get networkListen => 'Rețea/WiFi (Conexiuni Primite)';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'Rețea/WiFi Securizată';
	@override String get usbSerial => 'Serial USB';
	@override String get wifi => 'Rețea/WiFi';
	@override String get bluetoothSerial => 'Serial Bluetooth';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'Serial prin TCP';
	@override String get placeholder => 'Substituent';
	@override String get usb => 'USB';
	@override String get everywareServer => 'Prin serverul său Everyware';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$ro extends Translations$settings$station$systemLocation$en {
	_Translations$settings$station$systemLocation$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Servicii de Localizare Windows';
	@override String get macos => 'Servicii de Localizare macOS';
	@override String get linux => 'Servicii de Localizare Linux';
	@override String get browser => 'Locația Browserului';
	@override String get device => 'Locația Dispozitivului';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$ro extends Translations$settings$station$antennaTypes$en {
	_Translations$settings$station$antennaTypes$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'Dipol';
	@override String get vertical => 'Verticală';
	@override String get yagiBeam => 'Yagi / Beam';
	@override String get loop => 'Buclă';
	@override String get longWire => 'Long Wire / EFHW';
	@override String get otherType => 'Alta';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$ro extends Translations$settings$station$keyTypes$en {
	_Translations$settings$station$keyTypes$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get straight => 'Manipulator Clasic';
	@override String get sideswiper => 'Sideswiper';
	@override String get bug => 'Bug (semiautomat mecanic)';
	@override String get fullyAutomatic => 'Keyer complet automat';
	@override String get singlePaddle => 'Paletă Simplă';
	@override String get dualPaddle => 'Paletă Dublă';
	@override String get computerDriven => 'Comandat de Calculator';
	@override String get otherType => 'Altul';
}

// Path: settings.station.midi
class _Translations$settings$station$midi$ro extends Translations$settings$station$midi$en {
	_Translations$settings$station$midi$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get name => 'Nume';
	@override String get device => 'Dispozitiv';
	@override String get deviceNone => 'Alege un dispozitiv';
	@override String deviceMissing({required Object name}) => '${name} (neconectat)';
	@override String get statusConnected => 'Conectat';
	@override String get statusWaiting => 'Neconectat — conectează-l sau pornește-l';
	@override String get statusNoDevice => 'Alege dispozitivul care corespunde acestui controler';
	@override String get statusUnavailable => 'MIDI nu este disponibil pe acest dispozitiv';
	@override String statusFailed({required Object message}) => 'Nu s-a putut deschide: ${message}';
	@override String get lastMessage => 'Ultimul mesaj';
	@override String get lastNone => 'Mișcă un control pentru a vedea ce trimite';
	@override String get notMapped => 'neasignat';
	@override String shortcut({required Object command}) => 'scurtătura ${command}';
	@override String get sectionRadioA => 'Radio A';
	@override String get sectionRadioB => 'Radio B';
	@override String get radioBNeedsSo2r => 'Controalele pentru Radio B funcționează doar cât timp SO2R este activat.';
	@override String get sectionKeying => 'Mesaje';
	@override String get learn => 'Învață';
	@override String get learning => 'Mișcă un control…';
	@override String get clear => 'Șterge';
	@override String get unmapped => '—';
	@override String get needsButton => 'Necesită un buton sau un pad — încearcă altul';
	@override String get needsEncoder => 'Necesită un buton rotativ care trimite CC — încearcă altul';
	@override String get needsFader => 'Necesită un buton rotativ sau un fader — încearcă altul';
	@override String get coding => 'Codificare';
	@override late final _Translations$settings$station$midi$codings$ro codings = _Translations$settings$station$midi$codings$ro._(_root);
	@override String get step => 'Pas';
	@override String get stepCw => 'Pas CW';
	@override String get pttHold => 'Ține apăsat';
	@override String get pttToggle => 'Comutare';
	@override String get pttMode => 'Mod PTT';
	@override String settingsFor({required Object target}) => 'Setări ${target}';
	@override late final _Translations$settings$station$midi$control$ro control = _Translations$settings$station$midi$control$ro._(_root);
	@override late final _Translations$settings$station$midi$targets$ro targets = _Translations$settings$station$midi$targets$ro._(_root);
	@override late final _Translations$settings$station$midi$ignored$ro ignored = _Translations$settings$station$midi$ignored$ro._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$ro extends Translations$settings$station$amplifierWarnings$en {
	_Translations$settings$station$amplifierWarnings$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'Alarmă amplificator';
	@override String get noAntenna => 'Nicio antenă selectată';
	@override String get antennaSwr => 'SWR mare la antenă';
	@override String get noBand => 'Nicio bandă validă';
	@override String get powerLimit => 'Limită de putere depășită';
	@override String get overheating => 'Supraîncălzire';
	@override String get tunerUnavailable => 'Tuner indisponibil';
	@override String get tuningWithoutPower => 'Acord fără putere';
	@override String get tunerBypassed => 'Tuner în bypass';
	@override String get heldByRemote => 'Ținut pornit de la distanță';
	@override String get combinerOverheating => 'Supraîncălzire combinator';
	@override String get combinerFault => 'Defect combinator';
	@override String get generic => 'Avertisment';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$ro extends Translations$settings$station$amplifierAlarms$en {
	_Translations$settings$station$amplifierAlarms$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get swr => 'SWR peste limită';
	@override String get protection => 'Protecție declanșată';
	@override String get overdrive => 'Intrare supraexcitată';
	@override String get overheating => 'Supraîncălzire';
	@override String get combinerFault => 'Defect combinator';
	@override String get generic => 'Declanșat';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$ro extends Translations$operation$layout$panels$weatherConditions$en {
	_Translations$operation$layout$panels$weatherConditions$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Necunoscut';
	@override String get sunny => 'Însorit';
	@override String get clear => 'Senin';
	@override String get mainlySunny => 'Predominant Însorit';
	@override String get mainlyClear => 'Predominant Senin';
	@override String get partlyCloudy => 'Parțial Noros';
	@override String get cloudy => 'Noros';
	@override String get foggy => 'Ceață';
	@override String get rimeFog => 'Ceață cu Chiciură';
	@override String get lightDrizzle => 'Burniță Slabă';
	@override String get drizzle => 'Burniță';
	@override String get heavyDrizzle => 'Burniță Puternică';
	@override String get lightFreezingDrizzle => 'Burniță Slabă care Îngheață';
	@override String get freezingDrizzle => 'Burniță care Îngheață';
	@override String get lightRain => 'Ploaie Slabă';
	@override String get rain => 'Ploaie';
	@override String get heavyRain => 'Ploaie Puternică';
	@override String get lightFreezingRain => 'Ploaie Slabă care Îngheață';
	@override String get freezingRain => 'Ploaie care Îngheață';
	@override String get lightSnow => 'Ninsoare Slabă';
	@override String get snow => 'Ninsoare';
	@override String get heavySnow => 'Ninsoare Puternică';
	@override String get snowGrains => 'Grăunțe de Zăpadă';
	@override String get lightShowers => 'Averse Slabe';
	@override String get showers => 'Averse';
	@override String get heavyShowers => 'Averse Puternice';
	@override String get lightSnowShowers => 'Averse Slabe de Ninsoare';
	@override String get snowShowers => 'Averse de Ninsoare';
	@override String get thunderstorm => 'Furtună';
	@override String get lightThunderstormsWithHail => 'Furtuni Slabe cu Grindină';
	@override String get thunderstormWithHail => 'Furtună cu Grindină';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$ro extends Translations$settings$radio$pttKey$modes$en {
	_Translations$settings$radio$pttKey$modes$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get off => 'Nu';
	@override String get toggle => 'Comutare';
	@override String get hold => 'Ține apăsat';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$ro extends Translations$settings$radio$pttKey$descriptions$en {
	_Translations$settings$radio$pttKey$descriptions$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get off => 'Tastatura nu trece radioul în emisie.';
	@override String get toggle => 'În modurile de fonie, tasta PTT trece radioul în emisie, iar o nouă apăsare îl readuce pe recepție. Revine singur pe recepție după un minut.';
	@override String get hold => 'În modurile de fonie, radioul emite cât timp tasta PTT este ținută apăsată, cel mult un minut.';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$ro extends Translations$settings$station$midi$codings$en {
	_Translations$settings$station$midi$codings$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get relative => 'Relativ (auto)';
	@override String get twos => 'Relativ (complement față de doi)';
	@override String get offset64 => 'Relativ (decalaj 64)';
	@override String get sign => 'Relativ (bit de semn)';
	@override String get absolute => 'Buton rotativ absolut';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$ro extends Translations$settings$station$midi$control$en {
	_Translations$settings$station$midi$control$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · can. ${channel}';
	@override String note({required Object number, required Object channel}) => 'Nota ${number} · can. ${channel}';
	@override String pb({required Object channel}) => 'Pitch bend · can. ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$ro extends Translations$settings$station$midi$targets$en {
	_Translations$settings$station$midi$targets$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO Grosier';
	@override String get vfoFine => 'VFO Fin';
	@override String get ptt => 'PTT';
	@override String get power => 'Putere';
	@override String get wpm => 'Viteza Keyer-ului';
	@override String get bandUp => 'Bandă în Sus';
	@override String get bandDown => 'Bandă în Jos';
	@override String get modeNext => 'Modul Următor';
	@override String get passbandLow => 'Marginea Inferioară a Benzii de Trecere';
	@override String get passbandHigh => 'Marginea Superioară a Benzii de Trecere';
	@override String get afGain => 'Amplificare AF';
	@override String get rfGain => 'Amplificare RF';
	@override String get mute => 'Fără Sunet';
	@override String message({required Object n}) => 'Mesajul ${n}';
	@override String get stop => 'Oprește Emisia';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$ro extends Translations$settings$station$midi$ignored$en {
	_Translations$settings$station$midi$ignored$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get noRadio => 'niciun radio';
	@override String get so2rOff => 'SO2R este dezactivat';
	@override String get dataMode => 'nu este acordat pe un mod Digital';
	@override String get noPtt => 'acest radio nu are un PTT prin care aplicația să-l treacă în emisie';
	@override String get notPhone => 'PTT trece în emisie doar în modurile Fonie';
	@override String get keyedElsewhere => 'deja în emisie din altă parte — lăsat neatins';
	@override String get unsupported => 'radioul nu raportează asta';
	@override String get noMovement => 'nicio mișcare';
	@override String get muteNeedsAf => 'acest radio oprește sunetul prin amplificarea AF — mișcă mai întâi o dată controlul Amplificare AF';
}

/// The flat map containing all translations for locale <ro>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsRo {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => 'Salvează',
			'common.ok' => 'OK',
			'common.cancel' => 'Anulare',
			'common.delete' => 'Șterge',
			'common.create' => 'Creează',
			'common.error' => 'Eroare',
			'common.close' => 'Închide',
			'common.done' => 'Finalizat',
			'common.revert' => 'Anulează',
			'common.callsign' => 'Indicativ',
			'common.clear' => 'Șterge',
			'common.dismiss' => 'Închide',
			'common.copyDetails' => 'Copiază detaliile',
			'common.expand' => 'Extinde',
			'common.collapse' => 'Restrânge',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} și ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}, ${rest}',
			'onboarding.welcomeHeading' => 'Bine ai venit în Ham2K Power Logger!',
			'onboarding.welcomeBody' => 'Avem câteva întrebări care ne ajută să ne adaptăm mai bine nevoilor tale.',
			'onboarding.skip' => 'Omite',
			'onboarding.kContinue' => 'Continuă',
			'onboarding.back' => 'Înapoi',
			'onboarding.next' => 'Următorul',
			'onboarding.done' => 'Finalizat',
			'onboarding.callsignTitle' => 'Care este indicativul tău?',
			'onboarding.callsignBody' => 'Ai nevoie de o licență de radioamator pentru ca această aplicație să-ți fie utilă',
			'onboarding.callsignLabel' => 'Indicativul Operatorului',
			'onboarding.alreadyHaveAccount' => 'Ai deja un cont?',
			'onboarding.foundSiblingTitle' => 'Asociezi un cont existent?',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'Am găsit ${app} pe acest dispozitiv. Asociază această aplicație cu același cont, iar indicativul și jurnalele tale vor fi preluate.',
			'onboarding.foundPoloBody' => 'Am găsit o versiune mai veche de Ham2K Portable Logger pe acest dispozitiv. Asociază această aplicație cu același cont, iar indicativul și jurnalele tale vor fi preluate.',
			'onboarding.foundSiblingsBody' => 'Am găsit alte aplicații Ham2K pe acest dispozitiv. Asociază această aplicație cu unul dintre conturile lor, iar indicativul și jurnalele tale vor fi preluate.',
			'onboarding.linkWithApp' => ({required Object app}) => 'Asociază cu ${app}',
			'onboarding.linkWithPolo' => 'Asociază cu contul din versiunea veche',
			'onboarding.setUpFresh' => 'Configurează de la zero',
			'onboarding.activitiesTitle' => 'Activități Preferate',
			'onboarding.activitiesBody' => 'Te interesează vreunul dintre aceste programe de activare populare?',
			'onboarding.activitiesFooter' => '(Găsești mai multe opțiuni în Setări)',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'Sincronizare în Cloud',
			'onboarding.syncBody' => 'Ham2K Log Filer păstrează un backup al jurnalelor tale în cloud și le sincronizează pe toate dispozitivele pe care folosești aplicații Ham2K.',
			'onboarding.syncPricing' => 'Este gratuit! Dar un abonament plătit îl face mai rapid.',
			'onboarding.syncLabel' => 'Activează Sincronizarea în Cloud',
			'onboarding.syncOffWarning' => 'ATENȚIE: astfel cresc șansele să pierzi datele operațiunilor, de exemplu dacă dispozitivul se blochează sau se pierde.',
			'onboarding.notNow' => 'Nu acum',
			'onboarding.consentTitle' => 'Date și Confidențialitate',
			'onboarding.consentUsageBody' => 'Pentru a ne ajuta să îmbunătățim aplicația, am dori să colectăm date despre performanță, blocări și utilizarea aplicației.',
			'onboarding.consentUsageLabel' => 'Partajează datele de utilizare a aplicației',
			'onboarding.consentOperationBody' => 'Unele funcții pot implica partajarea datelor operațiunilor tale cu alți utilizatori. Poți renunța oricând.',
			'onboarding.consentOperationLabel' => 'Partajează Date despre Operațiuni',
			'onboarding.finishingSetupTitle' => 'Se finalizează configurarea…',
			'onboarding.finishingSetup' => 'Se descarcă datele de referință…',
			'startScreen.credits' => 'de către KI2D și prietenii',
			'testerOverlay.tape' => 'ATENȚIE: ÎN CONSTRUCȚIE',
			'testerOverlay.warningTitle' => 'Această aplicație este în lucru',
			'testerOverlay.warningBody' => 'Majoritatea funcțiilor au suprafețe denivelate și peste tot sunt pericole de împiedicare. Te rugăm să verifici regulat dacă există actualizări.',
			'testerOverlay.whatsNew' => ({required Object build}) => 'Ce este nou în build-ul ${build}',
			'testerOverlay.thanks' => 'Îți mulțumim că îți pui jurnalul în pericol pentru a ne ajuta să îmbunătățim această aplicație!',
			'extensionsPanel.categoryActivity' => 'Activități',
			'extensionsPanel.categoryAward' => 'Diplome',
			'extensionsPanel.categoryContest' => 'Concursuri',
			'extensionsPanel.categoryLookup' => 'Căutări de Indicative',
			'extensionsPanel.categorySpots' => 'Surse de Spoturi',
			'extensionsPanel.categoryDashboard' => 'Panouri de Bord',
			'extensionsPanel.categoryIntegration' => 'Integrări',
			'extensionsPanel.categoryOther' => 'Alte Extensii',
			'extensionsPanel.searchHint' => 'Caută extensii',
			'extensionsPanel.applying' => 'Se activează modificările extensiilor, poate dura un moment…',
			'extensionsPanel.noMatches' => 'Nicio extensie nu corespunde căutării tale',
			'extensionsPanel.installFromFile' => 'Instalează din fișier…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'Versiunea ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => 'Captura de ecran ${n} din ${count}',
			'extensionsPanel.aboutSection' => 'Despre această extensie',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => 'Captura anterioară',
			'extensionsPanel.nextScreenshot' => 'Captura următoare',
			'extensionsPanel.screenshotUnavailable' => 'Captură indisponibilă',
			'extensionsPanel.canReach' => 'Această extensie poate contacta',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}, printr-o conexiune activă',
			'extensionsPanel.canHoldLocalConnection' => 'Dispozitive din rețeaua ta locală, printr-o conexiune activă',
			'extensionsPanel.canHearProgram' => ({required Object program}) => '${program} din rețeaua ta locală, pentru a asculta ce trimite',
			'extensionsPanel.canSendProgram' => ({required Object program}) => '${program} din rețeaua ta locală, pentru a-i trimite mesaje',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => '${program} din rețeaua ta locală, pentru a asculta ce trimite și a-i trimite mesaje',
			'extensionsPanel.canUseLocation' => 'Locația ta',
			'extensionsPanel.canReadRadio' => 'Radioul tău, comutatoarele de antenă și rotoarele, pentru a le citi setările',
			'extensionsPanel.canControlRadio' => 'Radioul tău, comutatoarele de antenă și rotoarele, pentru a le controla și a emite — acord, putere, CW, memorii vocale, PTT, antene și azimuturi',
			'extensionsPanel.canCommandRadioRaw' => 'Radioul tău, pentru a-i trimite orice comandă în propriul lui protocol — inclusiv comenzi care emit sau îi schimbă setările',
			'extensionsPanel.canReadCluster' => 'Clusterul DX, autentificat ca tine, pentru a citi ce trimite',
			'extensionsPanel.canSpotCluster' => 'Clusterul DX, autentificat ca tine, pentru a posta spoturi în numele tău',
			'extensionsPanel.canCommandCluster' => 'Clusterul DX, autentificat ca tine, pentru a-i trimite orice comandă în numele tău',
			'extensionsPanel.canSetUserAgent' => 'Să se identifice față de servere cu propriul nume',
			'extensionsPanel.canChangeSettings' => 'Setările tale, pentru a schimba oricare dintre ele, prin comenzile sale sau din proprie inițiativă; prin comenzile sale, și modul dezvoltator și experimentele',
			'extensionsPanel.canControlLayouts' => 'Aspectele tale, pentru a comuta între ele, a aduce un panou în față și a adăuga aspecte proprii',
			'extensionsPanel.canControlTheme' => 'Culorile aplicației, pentru a le schimba peste ale tale într-o vizualizare, un aspect sau un panou, cât timp rulează',
			'extensionsPanel.canDownloadAnyUrl' => 'Fișiere de date de la orice adresă web, cum ar fi una pe care i-o dai tu',
			'extensionsPanel.canChangeDraft' => 'Contactul pe care îl logezi, pentru a-i schimba oricare câmp, inclusiv indicativul, în timp ce tastezi',
			'extensionsPanel.canCapture' => 'QSO-urile tale capturate, pentru a adăuga contacte logate de alte programe, care intră în operațiunea care le primește, și pentru a le modifica sau șterge așa cum fac acele programe',
			'extensionsPanel.noCapabilities' => 'Nu solicită nimic în afara aplicației.',
			'extensionsPanel.sandboxNote' => 'Extensiile rulează izolat: fără acces la fișierele tale și fără rețea dincolo de ce este enumerat aici.',
			'extensionsPanel.installAction' => 'Instalează',
			'extensionsPanel.updateAction' => 'Actualizează',
			'extensionsPanel.installFailed' => 'Extensia nu a putut fi instalată',
			'extensionsPanel.uninstallAction' => 'Elimină',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => 'Elimini ${name}?',
			'extensionsPanel.uninstallBody' => 'Această extensie și setările ei vor fi eliminate. Jurnalele tale rămân neatinse.',
			'extensionsPanel.installedMessage' => ({required Object name}) => '${name} a fost instalată',
			'extensionsPanel.installDownloading' => 'Se descarcă…',
			'extensionsPanel.installWaiting' => 'Se așteaptă instalarea…',
			'extensionsPanel.installInstalling' => 'Se instalează…',
			'extensionsPanel.installAwaitingApproval' => 'Se așteaptă aprobarea ta…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => '${name} se instalează deja.',
			'extensionsPanel.updatedTo' => ({required Object version}) => 'Actualizată la ${version}',
			'extensionsPanel.installIncomplete' => ({required Object name}) => 'Instalarea extensiei ${name} nu s-a finalizat. Poate trebuie instalată din nou.',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => 'Nu s-a putut elimina ${name}',
			'extensionsPanel.installedFrom' => ({required Object source}) => 'Descărcată de la ${source}',
			'extensionsPanel.secretsTitle' => ({required Object name}) => 'Date de acces salvate pentru ${name}',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => 'Instalezi ${name} din ${source}, dar versiunea pe care o ai provine din ${installedSource}. Vrei să-i dai acces la datele de acces și parolele salvate pentru acea versiune?',
			'extensionsPanel.secretsAllow' => 'Permite',
			'extensionsPanel.secretsRemove' => 'Elimină-le',
			'extensionsPanel.sourceHam2k' => 'catalogul Ham2K',
			'extensionsPanel.sourceFile' => 'un fișier',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => 'Datele de acces salvate pentru ${name} nu au putut fi eliminate toate, așa că nu a fost instalată. Versiunea pe care o ai a rămas neschimbată.',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => 'Datele de acces salvate nu au putut fi copiate toate în ${name}, așa că nu a fost instalată. Extensia pe care o înlocuiește a rămas neschimbată.',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'Nu s-a putut stabili de unde provine ${name} instalată, așa că nu a fost actualizată.',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => '${source} a returnat ${status} pentru această extensie.',
			'extensionsPanel.downloadTooLarge' => 'Descărcarea este mult prea mare pentru a fi o extensie.',
			'extensionsPanel.downloadNotSecure' => 'Descărcarea a fost redirecționată către o adresă nesigură.',
			'extensionsPanel.catalogLoading' => 'Se încarcă catalogul…',
			'extensionsPanel.catalogUnreachable' => 'Catalogul nu poate fi accesat',
			'extensionsPanel.builtIn' => 'Integrată',
			'extensionsPanel.updateAvailableBadge' => 'Actualizare disponibilă',
			'extensionsPanel.updatesAvailableTitle' => 'Actualizări de extensii',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => 'Este disponibilă o actualizare pentru ${name}.',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} și încă ${count} trebuie actualizate.',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} trebuie actualizate.',
			'extensionsPanel.pendingUpdatesSection' => 'Actualizări în Așteptare',
			'extensionsPanel.updateAllAction' => 'Actualizează tot',
			'extensionsPanel.updatesUnderWay' => 'Aceste actualizări sunt deja în curs.',
			'extensionsPanel.updatesNothingLeft' => 'Extensiile tale sunt la zi.',
			'extensionsPanel.updatesNoticeAction' => 'Mai multe informații',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Actualizezi ${count} extensie?', few: 'Actualizezi ${count} extensii?', other: 'Actualizezi ${count} de extensii?', ), 
			'extensionsPanel.upgradeDoneTitle' => 'Extensiile tale sunt pregătite',
			'extensionsPanel.upgradeDoneBody' => 'Acum provin din catalogul de extensii Ham2K, deci pot fi actualizate fără a aștepta o nouă versiune a aplicației.',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'Neactualizate: ${names}.',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => 'Nu au pornit: ${names}.',
			'extensionsPanel.upgradeDoneRefusedHint' => 'Sunt încă instalate și marcate în Setări › Extensii — dacă le actualizezi acolo, revin.',
			'extensionsPanel.upgradeDoneUnservedHint' => 'Catalogul nu are înlocuitori direcți pentru acestea, așa că caută acolo extensii care acoperă ce foloseai.',
			'extensionsPanel.retiredQp' => 'QSO Parties',
			'extensionsPanel.retiredStateparks' => 'Evenimente în Parcuri de Stat',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => '${count} dintre extensiile tale nu au sosit încă. Vor fi descărcate data viitoare când catalogul de extensii este accesibil.',
			'extensionsPanel.runtimeDeadBody' => 'Extensiile tale nu au pornit. Repornirea aplicației ar trebui să le readucă.',
			'extensionsPanel.refusedTitle' => 'Unele extensii nu au pornit',
			'extensionsPanel.upgradeBusyTitle' => 'Încă se configurează',
			'extensionsPanel.upgradeRuntimeDeadTitle' => 'Extensiile tale nu rulează',
			'extensionsPanel.restoreTitle' => 'Unele dintre extensiile tale lipsesc',
			'extensionsPanel.restoreBody' => 'Aceste extensii instalate de tine nu se află pe acest dispozitiv. Le putem descărca din nou din catalogul de extensii Ham2K:',
			'extensionsPanel.restoreFromFile' => 'Instalate dintr-un fișier. Instalează-le din nou din fișierele lor sau uită-le:',
			'extensionsPanel.restoreOtherCatalog' => 'Instalate dintr-un alt catalog de extensii, deci nu sunt disponibile aici:',
			'extensionsPanel.restoreForget' => 'Uită',
			'extensionsPanel.restoreInstall' => 'Instalează',
			'extensionsPanel.restoreLater' => 'Mai târziu',
			'extensionsPanel.restoreInstalling' => 'Se instalează extensiile tale…',
			'extensionsPanel.restoreDoneTitle' => 'Extensiile tale au revenit',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => 'Reinstalate: ${names}.',
			'extensionsPanel.restorePartialTitle' => 'Unele extensii nu au putut fi instalate',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'Nu s-au putut instala: ${names}. Ți le vom oferi din nou data viitoare când deschizi aplicația.',
			'extensionsPanel.restoreBusyBody' => 'Aplicația încă îți configurează extensiile. Ți le vom oferi din nou data viitoare când deschizi aplicația.',
			'extensionsPanel.restoreRuntimeDeadBody' => 'Le-am reinstalat, dar extensiile tale nu au pornit. Repornirea aplicației ar trebui să le readucă.',
			'extensionsPanel.revokedTitle' => ({required Object name}) => '${name} a fost retrasă',
			'extensionsPanel.revokedBody' => 'Catalogul a retras această versiune, așa că a fost dezactivată.',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => '${name} a fost dezactivată',
			'extensionsPanel.forceDisabledBody' => 'Ham2K a dezactivat deocamdată această extensie.',
			'extensionsPanel.replacedTitle' => ({required Object name}) => '${name} a fost înlocuită',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => '${replacement} îi ia locul. Poți trece la ea din Extensii.',
			'extensionsPanel.replacedBy' => ({required Object name}) => 'Înlocuită de ${name}',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'Înlocuită de ${name}, pe care o ai deja',
			'extensionsPanel.replaceAction' => 'Înlocuiește',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => 'Setările ei trec la ${replacement}, pe care o ai deja. Jurnalele tale rămân neatinse.',
			'extensionsPanel.downloadHashMismatch' => 'Descărcarea nu este extensia descrisă de catalog.',
			'extensionsPanel.catalogVersionUnknown' => ({required Object version, required Object key}) => 'Catalogul nu are versiunea ${version} a extensiei ${key}.',
			'extensionsPanel.catalogLinkUnknown' => 'Linkul de catalog nu indică o versiune de extensie.',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'Catalogul nu are nicio lansare a extensiei ${key} pe acest track.',
			'extensionsPanel.installFromLink' => 'Instalează din link',
			'extensionsPanel.unstableReleaseWarning' => 'Aceasta este o versiune instabilă, pe care editorul ei nu a declarat-o finalizată. Poate funcționa greșit și va primi în continuare actualizări instabile.',
			'extensionsPanel.assistantWarning' => 'Acesta este un asistent: urmărește tot ce faci în timp ce operezi și acționează fără să i se ceară. Asistenții au acces direct la setările aplicației, îți pot controla aspectele și te pot întrerupe în timpul unei operațiuni. Instalează unul doar dintr-o sursă în care ai cu adevărat încredere.',
			'extensionsPanel.bleedingReleaseWarning' => 'Aceasta este o versiune în dezvoltare: lucru în curs care se poate strica sau își poate pierde setările. Va primi în continuare actualizări în dezvoltare.',
			'extensionsPanel.channelUnstable' => 'Instabil',
			'extensionsPanel.channelBleeding' => 'În dezvoltare',
			'extensionsPanel.followsUnstable' => 'Primește versiuni instabile și stabile',
			'extensionsPanel.followsBleeding' => 'Primește versiuni în dezvoltare, instabile și stabile',
			'extensionsPanel.followStableAction' => 'Urmărește doar versiunile stabile',
			'extensionsPanel.revokedBadge' => 'Retrasă',
			'extensionsPanel.forceDisabledBadge' => 'Dezactivată de Ham2K',
			'extensionsPanel.refusedBadge' => 'Nu s-a încărcat',
			'extensionsPanel.downloadNotHttps' => 'Descărcarea nu se face printr-o conexiune securizată.',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => '${source} nu a putut fi accesat pentru această extensie.',
			'extensionsPanel.detailsAction' => 'Detalii',
			'extensionsPanel.installedFromFile' => 'Instalată dintr-un fișier',
			'extensionsPanel.detailsWhatItDoes' => 'Oferă suport pentru',
			'extensionsPanel.installedPreloaded' => 'Preinstalată',
			'extensionsPanel.hookAccount' => 'Autentificare în cont',
			'extensionsPanel.hookCallNotes' => 'Note de indicativ',
			'extensionsPanel.hookDataFile' => 'Date offline',
			'extensionsPanel.hookExport' => 'Export',
			'extensionsPanel.hookLookup' => 'Căutări de indicative',
			'extensionsPanel.hookScoring' => 'Punctaj',
			'extensionsPanel.hookSpots' => 'Spoturi',
			'extensionsPanel.hookHunting' => ({required Object program}) => 'Vânătoare ${program}',
			'extensionsPanel.hookActivating' => ({required Object program}) => 'Activare ${program}',
			'extensionsPanel.suggestedSection' => 'Sugerate',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => 'Mai multe disponibile (${count})',
			'home.newOperation' => 'Operațiune nouă',
			'home.stationCallsign' => 'Indicativul stației',
			'home.titleOptional' => 'Titlu (opțional)',
			'home.emptyList' => 'Nicio operațiune încă. Creează una pentru a începe logarea.',
			'home.quickLookup' => 'Căutare Rapidă',
			'home.nav.operations' => 'Operațiuni',
			'home.nav.chase' => 'Vânătoare',
			'home.nav.logs' => 'Jurnale',
			'home.nav.maps' => 'Hărți',
			'home.nav.settings' => 'Setări',
			'home.panels.operations' => 'Listă de Operațiuni',
			'home.panels.operationsDescription' => 'Operațiunile tale, cele mai recente primele.',
			'home.panels.version' => 'Versiunea Curentă',
			'home.panels.versionDescription' => 'Sigla Ham2K, numele acestei aplicații și build-ul pe care îl rulezi.',
			'home.toggleNav' => 'Afișează sau ascunde etichetele de navigare',
			'home.logs.title' => 'Jurnale',
			'home.logs.titleFor' => 'Jurnale pentru',
			'home.logs.emptyCallsigns' => 'Niciun QSO logat încă',
			'home.logs.emptyQsos' => ({required Object call}) => 'Niciun QSO pentru ${call}',
			'home.logs.mapNoSelection' => 'Selectează un QSO pentru a-l vedea pe hartă',
			'home.logs.searchHint' => 'Caută indicativ sau nume',
			'home.logs.noSearchMatches' => 'Niciun QSO nu corespunde căutării tale',
			'home.logs.readFailed' => 'Acest jurnal nu a putut fi citit',
			'home.logs.refreshFailed' => 'Acest jurnal nu a putut fi actualizat, așa că apare așa cum a fost citit ultima dată',
			'home.logs.exportStale' => 'Acest jurnal nu a putut fi actualizat, iar un export ar omite ce s-a schimbat de atunci',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO din acest jurnal nu a putut fi citit', few: '${n} QSO-uri din acest jurnal nu au putut fi citite', other: '${n} de QSO-uri din acest jurnal nu au putut fi citite', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO din acest jurnal nu a putut fi citit, iar un export l-ar omite', few: '${n} QSO-uri din acest jurnal nu au putut fi citite, iar un export le-ar omite', other: '${n} de QSO-uri din acest jurnal nu au putut fi citite, iar un export le-ar omite', ), 
			'home.logs.unreadable.details' => 'Detalii…',
			'home.logs.unreadable.title' => 'QSO-uri care nu au putut fi citite',
			'home.logs.unreadable.intro' => 'Aceste QSO-uri sunt stocate pe acest dispozitiv, dar datele lor sunt deteriorate, așa că jurnalul le omite. Copiază detaliile pentru a le trimite cu o cerere de asistență.',
			'home.logs.unreadable.notJson' => ({required Object detail}) => 'JSON invalid: ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'Nu este o înregistrare QSO: datele sunt JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => 'Operațiune: ${title}',
			'home.logs.unreadable.unknownOperation' => 'Operațiunea nu a fost găsită pe acest dispozitiv',
			'home.logs.unreadable.operationLookupFailed' => 'Operațiunea nu a putut fi căutată',
			'home.logs.unreadable.storedData' => ({required Object count}) => 'Date stocate (${count} caractere)',
			'home.logs.unreadable.copied' => 'Detalii copiate în clipboard',
			'home.logs.unreadable.notCopied' => 'Nu s-au putut copia detaliile',
			'home.logs.titleAll' => 'Toate Jurnalele',
			'home.logs.allCallsigns' => 'Toate indicativele',
			'home.logs.noOperation' => 'Nu face parte dintr-o operațiune',
			'home.logs.unsavedTitle' => 'Modificări nesalvate',
			'home.logs.unsavedBody' => 'Acest QSO are modificări pe care nu le-ai salvat.',
			'home.logs.pendingDeleteBody' => 'Acest QSO este marcat pentru ștergere.',
			'home.logs.editGone' => 'Nesalvat: acest QSO nu mai este în acest jurnal.',
			'home.logs.discard' => 'Renunță',
			'home.logs.sheet.callsigns' => 'Indicativele Stației',
			'home.logs.sheet.groupBy' => 'Grupează după',
			'home.logs.sheet.period' => 'Perioadă',
			'home.logs.groupBy.none' => 'Negrupat',
			'home.logs.groupBy.date' => 'Dată',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => 'Continent necunoscut',
			'home.logs.groupBy.unknownEntity' => 'Entitate necunoscută',
			'home.logs.groupBy.unknownDate' => 'Fără dată',
			'home.logs.period.thisMonth' => 'Luna aceasta',
			'home.logs.period.last3Months' => 'Ultimele 3 luni',
			'home.logs.period.thisYear' => 'Anul acesta',
			'home.logs.period.lastYear' => 'Anul trecut',
			'home.logs.period.allTime' => 'Dintotdeauna',
			'home.logs.period.custom' => 'Interval personalizat',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => 'în ${span}',
			'home.logs.periodTitle.custom' => 'Interval Personalizat',
			'home.logs.columns.date' => 'Dată',
			'home.logs.columns.time' => 'Ora',
			'home.logs.columns.freq' => 'Frecvență',
			'home.logs.columns.mode' => 'Mod',
			'home.logs.columns.call' => 'Indicativ',
			'home.logs.columns.name' => 'Nume',
			'home.logs.columns.station' => 'Stație',
			'home.logs.columns.band' => 'Bandă',
			'home.logs.columns.sent' => 'Trimis',
			'home.logs.columns.rcvd' => 'Primit',
			'home.logs.columns.grid' => 'Grilă',
			'home.logs.columns.state' => 'Stat',
			'home.logs.columns.country' => 'Țară',
			'home.logs.columns.refs' => 'Ref.',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => 'Importuri',
			'home.logs.imports.adif' => 'Importă ADIF…',
			'home.logs.imports.adifDescription' => 'Adaugă în jurnalele tale contactele dintr-un fișier ADIF',
			'home.logs.imports.pullSection' => 'Preia din Servicii',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => 'Preluat ultima dată ${date}',
			'home.logs.imports.neverPulled' => 'Nepreluat niciodată: prima preluare aduce tot',
			'home.logs.imports.pullEverything' => 'Preia tot',
			'home.logs.imports.pulling' => ({required Object service}) => 'Se preia din ${service}…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => 'Nu s-a putut prelua din ${service}: ${error}',
			'home.logs.imports.pullsUnavailable' => 'Serviciile nu sunt disponibile acum',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'Card QSL',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'Jurnal QSO',
			'home.logs.panels.qsosDescription' => 'QSO-urile indicativului selectat, din toate operațiunile.',
			'home.logs.panels.info' => 'Info',
			'home.logs.panels.infoDescription' => 'Numărul total de QSO-uri sau căutarea indicativului QSO-ului selectat.',
			'home.logs.panels.map' => 'Hartă',
			'home.logs.panels.mapDescription' => 'Locația QSO-ului selectat.',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Indicativ: ${calls}', few: 'Indicative: ${calls}', other: 'Indicative: ${calls}', ), 
			'home.logs.import.noStationCall' => 'Fără Indicativ de Stație',
			'home.logs.import.date' => ({required Object date}) => 'Dată: ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => 'Interval de date: ${range}',
			'home.logs.import.skippedOne' => '1 înregistrare nu a putut fi citită',
			'home.logs.import.skippedOther' => ({required Object count}) => '${count} înregistrări nu au putut fi citite',
			'home.logs.import.readingTitle' => 'Se citește fișierul ADIF…',
			'home.logs.import.parsingTitle' => 'Se analizează înregistrările…',
			'home.logs.import.comparingTitle' => 'Se compară cu importurile anterioare…',
			'home.logs.import.checkingTitle' => 'Se verifică duplicatele…',
			'home.logs.import.importingTitle' => 'Se importă QSO-urile…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Kb',
			'home.logs.import.checkingDetail' => ({required Object done, required Object total}) => '${done} din ${total} verificate',
			'home.logs.import.parsingDetail' => ({required Object done, required Object total}) => '${done} din ${total} Kb',
			'home.logs.import.comparingDetail' => ({required Object done, required Object total}) => '${done} din ${total} comparate',
			'home.logs.import.importingDetail' => ({required Object imported, required Object total}) => '${imported} importate, din ${total}',
			'home.logs.review.sheet' => 'Seturi de Revizuire',
			'home.logs.review.title' => 'Revizuire',
			'home.logs.review.column' => 'Problemă',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO de revizuit', few: '${n} QSO-uri de revizuit', other: '${n} de QSO-uri de revizuit', ), 
			'home.logs.review.pin' => 'Păstrează pentru mai târziu',
			'home.logs.review.unpin' => 'Nu mai păstra',
			'home.logs.review.dismissAll' => 'Ignoră tot',
			'home.logs.review.close' => 'Înapoi la jurnal',
			'home.logs.review.dismiss' => 'Ignoră',
			'home.logs.review.restore' => 'Restaurează',
			'home.logs.review.edited' => 'Editat de atunci',
			'home.logs.review.empty' => 'Nu a mai rămas nimic de revizuit aici',
			'home.logs.review.gone' => 'Acel set de revizuire nu mai există',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'vânătoare',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} și ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}, ${second} și altele',
			'chase.station.title' => 'Stația de Vânătoare',
			'chase.station.stationLabel' => 'Stație: ',
			'chase.station.operatorLabel' => 'Op: ',
			'chase.station.noLocation' => 'Fără locație',
			'chase.periodInline.today' => 'astăzi',
			'chase.periodInline.thisWeek' => 'săptămâna aceasta',
			'chase.periodInline.last14Days' => 'în ultimele 14 zile',
			'chase.periodInline.thisMonth' => 'luna aceasta',
			'chase.periodStats.today' => 'Statistici pentru astăzi',
			'chase.periodStats.thisWeek' => 'Statistici pentru săptămâna aceasta',
			'chase.periodStats.last14Days' => 'Statistici pentru ultimele 14 zile',
			'chase.periodStats.thisMonth' => 'Statistici pentru luna aceasta',
			'chase.period.today' => 'Astăzi',
			'chase.period.thisWeek' => 'Săptămâna Aceasta',
			'chase.period.last14Days' => 'Ultimele 14 Zile',
			'chase.period.thisMonth' => 'Luna Aceasta',
			'chase.goals.title' => 'Obiective de Vânătoare',
			'chase.goals.remove' => ({required Object name}) => 'Nu mai vâna ${name}',
			'chase.goals.extensionsTitle' => 'Mai multe programe de vânătoare',
			'chase.goals.setSetting' => ({required Object label}) => 'Setează ${label}',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} nu este o grilă validă',
			'chase.panels.logging' => 'QSO-uri',
			'chase.panels.loggingDescription' => 'Controalele de logare deasupra QSO-urilor vânate în perioada respectivă.',
			'chase.panels.info' => 'Info',
			'chase.panels.infoDescription' => 'Indicativul care se logează sau statisticile perioadei.',
			'chase.panels.spots' => 'Spoturi',
			'chase.panels.spotsDescription' => 'Stații spotate în eter, gata de vânat.',
			'chase.panels.map' => 'Hartă',
			'chase.panels.mapDescription' => 'QSO-urile perioadei și stația care se logează.',
			'chase.claims.checking' => 'Se verifică QSO-urile pentru vânătoare',
			'chase.claims.rebuilding' => ({required Object program}) => 'Se verifică jurnalul pentru ${program}',
			'chase.claims.progress' => ({required Object done, required Object total}) => '${done} din ${total} QSO-uri',
			'chase.notice.newRef' => ({required Object program}) => '${program} nou',
			'chase.notice.newRefGuess' => ({required Object program}) => 'Probabil ${program} nou',
			'chase.notice.newBand' => ({required Object program}) => 'Bandă nouă ${program}',
			'chase.notice.newBandGuess' => ({required Object program}) => 'Probabil bandă nouă ${program}',
			'chase.notice.newMode' => ({required Object program}) => 'Mod nou ${program}',
			'chase.notice.newModeGuess' => ({required Object program}) => 'Probabil mod nou ${program}',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program} neconfirmat',
			'chase.notice.programGuess' => ({required Object notice}) => 'Probabil ${notice}',
			'chase.alerts.title' => 'Alerte',
			'chase.alerts.newRef' => 'Referință nouă',
			'chase.alerts.newBand' => 'Bandă nouă',
			'chase.alerts.newMode' => 'Mod nou',
			'chase.alerts.unconfirmed' => 'Neconfirmat',
			'chase.checklists' => 'Progres de Vânătoare',
			'chase.imports.importFrom' => ({required Object label}) => 'Importă ${label}',
			'chase.imports.pickTitle' => ({required Object file}) => 'Importă ${file} ca',
			'chase.imports.done' => ({required Object count, required Object program, required Object file}) => 'S-au importat ${count} intrări ${program} din ${file}',
			'chase.imports.doneSkipped' => ({required Object count, required Object program, required Object file, required Object skipped}) => 'S-au importat ${count} intrări ${program} din ${file}, s-au omis ${skipped} care nu au putut fi citite',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file} nu conține nimic ce ${program} poate importa',
			'chase.imports.failed' => ({required Object program, required Object file}) => '${program} nu a putut citi ${file}',
			'chase.imports.unreadable' => ({required Object program, required Object skipped, required Object file}) => '${program} nu a putut citi niciuna dintre cele ${skipped} înregistrări din ${file}',
			'chase.imports.noProgram' => ({required Object file}) => 'Niciun program de vânătoare nu importă ${file}',
			'dialogs.operationDetails' => 'Detalii operațiune',
			'dialogs.activities' => 'Activități',
			'dialogs.stationCallsign' => 'Indicativul Stației',
			'dialogs.advanced' => 'Avansat',
			'dialogs.operatingPosition' => 'Poziție de Operare (multi-stație)',
			'dialogs.stationOwnerCall' => 'Indicativul Proprietarului Stației',
			'dialogs.assistance' => 'Asistență',
			'dialogs.assistanceDescription' => 'Folosește servicii de spotare și alte surse de informații',
			'dialogs.selfSpotting' => 'Auto-spotare',
			'dialogs.selfSpottingDescription' => 'Permite funcțiile care raportează informații despre propria ta frecvență',
			'dialogs.disabledByRules' => ({required Object rules}) => 'Dezactivat pentru a respecta regulile ${rules}',
			'dialogs.lookupDespiteAssistance.title' => 'Cauți online?',
			'dialogs.lookupDespiteAssistance.body' => 'Asistența este dezactivată pentru această operațiune. Căutarea tuturor QSO-urilor va folosi servicii online precum QRZ doar de această dată.',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'Asistența este dezactivată pentru această operațiune, pentru a respecta regulile ${rules}. Căutarea tuturor QSO-urilor va folosi servicii online precum QRZ doar de această dată.',
			'dialogs.lookupDespiteAssistance.action' => 'Caută Online',
			'dialogs.notes' => 'Notițe',
			'dialogs.deleteOperationTitle' => 'Șterge Operațiune',
			'dialogs.purgeTestsTitle' => 'Curăță Operațiunile de Test',
			'dialogs.purgeTestsBody' => 'Aceasta șterge definitiv aceste Operațiuni de Test și QSO-urile lor. Acțiunea nu poate fi anulată.',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Plus ${count} contact de test care nu aparține niciunei operațiuni.', few: 'Plus ${count} contacte de test care nu aparțin niciunei operațiuni.', other: 'Plus ${count} de contacte de test care nu aparțin niciunei operațiuni.', ), 
			'dialogs.purgeTestsAction' => 'Curăță',
			'dialogs.syncAllTitle' => 'Înlocuiești jurnalul acestui dispozitiv?',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALL face backup și șterge ${qsos} de pe acest dispozitiv, apoi descarcă din nou jurnalul contului de pe server. Backup-ul rămâne în baza de date a acestui dispozitiv.',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO nu a fost încă sincronizat — serverul nu l-a primit niciodată și NU va mai reveni.', few: '${n} QSO-uri nu au fost încă sincronizate — serverul nu le-a primit niciodată și NU vor mai reveni.', other: '${n} de QSO-uri nu au fost încă sincronizate — serverul nu le-a primit niciodată și NU vor mai reveni.', ), 
			'dialogs.syncAllAction' => 'Șterge și Resincronizează',
			'dialogs.receivedPurgesTitle' => 'Operațiuni de Test Eliminate în Altă Parte',
			'dialogs.receivedPurgesBody' => 'Acestea au fost șterse ca Operațiuni de Test pe alt dispozitiv. Le elimini și aici? Astfel le ștergi definitiv, împreună cu QSO-urile lor, iar acțiunea nu poate fi anulată.',
			'dialogs.receivedPurgesAction' => 'Elimină',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => 'Indicativ invalid: ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => 'Indicative invalide: ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => 'Până acum a operat ${previous}. ${typed} va fi înregistrat pentru contactele noi.',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'Niciun operator înregistrat până acum. ${typed} va fi înregistrat pentru contactele noi.',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'Această operațiune are deja contacte făcute de ${calls}. ${typed} va fi înregistrat doar pentru cele noi.',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Înregistrează ${typed} și ca operator al contactului deja logat', few: 'Înregistrează ${typed} și ca operator al tuturor celor ${count} contacte deja logate', other: 'Înregistrează ${typed} și ca operator al tuturor celor ${count} de contacte deja logate', ), 
			'dialogs.callChange.operatorSeveralStations' => 'Când folosești mai multe stații în eter, operatorii separați nu sunt suportați',
			'dialogs.callChange.contactsUnreadable' => 'Contactele acestei operațiuni nu au putut fi citite, așa că schimbarea unui indicativ aici nu va oferi actualizarea lor',
			'dialogs.callChange.restampFailed' => ({required Object error}) => 'Contactele deja logate nu au putut fi actualizate, așa că nu s-a făcut nicio modificare: ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object written, required Object planned}) => '${written} din ${planned} contacte au fost actualizate — restul nu mai sunt în această operațiune',
			'operation.deletedReadOnly' => 'Această operațiune este ștearsă. Restaureaz-o pentru a loga sau a face modificări.',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSO-uri',
			'operation.tabs.info' => 'INFO',
			'operation.tabs.spots' => 'SPOTURI',
			'operation.tabs.map' => 'HARTĂ',
			'operation.tabs.qsosPlain' => 'QSO-uri',
			'operation.tabs.clock' => 'Ceas',
			'operation.tabs.weather' => 'Vreme',
			'operation.tabs.website' => 'Site Web',
			'operation.tabs.remoteScreen' => 'Ecran la Distanță',
			'operation.tabs.solar' => 'Solar',
			'operation.tabs.radio' => 'Radio',
			'operation.tabs.summaries' => 'Rezumate Operațiune',
			'operation.positions.nobodyYet' => 'Nicio altă poziție de operare nu partajează încă această operațiune.',
			'operation.positions.positionLabel' => ({required Object number}) => 'Poz: ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op: ${call}',
			'operation.positions.unnamedPosition' => 'Altă poziție',
			'operation.positions.thisDevice' => 'Poziția noastră de operare',
			'operation.positions.nameIn' => ' în ',
			'operation.positions.panelTitle' => 'Poziții',
			'operation.positions.panelDescription' => 'Ce logează chiar acum fiecare poziție de operare care partajează această operațiune.',
			'operation.deleteOperation' => 'Șterge operațiunea',
			'operation.loggingControlsStale' => 'Câmpurile activităților pot fi neactualizate — redeschide operațiunea pentru a le actualiza',
			'operation.scoringQsos' => 'QSO-uri punctate',
			'operation.vfoKeysNoFrequency' => 'Nicio frecvență de la care să acordezi — introdu una sau conectează un radio',
			'operation.spotKeysNoneUp' => 'Nu mai sunt spoturi mai sus în bandă',
			'operation.spotKeysNoneDown' => 'Nu mai sunt spoturi mai jos în bandă',
			'operation.spotKeysNoMultUp' => 'Nu mai sunt multiplicatori noi mai sus în bandă',
			'operation.spotKeysNoMultDown' => 'Nu mai sunt multiplicatori noi mai jos în bandă',
			'operation.spotKeysWrappedUp' => 'S-a reluat de la capătul de jos al benzii',
			'operation.spotKeysWrappedDown' => 'S-a reluat de la capătul de sus al benzii',
			'operation.generalOperation' => 'Operațiune Generală',
			'operation.lifecycle.paused' => 'În pauză',
			'operation.lifecycle.pausedFor' => ({required Object time}) => 'În pauză de ${time}',
			'operation.lifecycle.completed' => 'Operațiune Încheiată',
			'operation.lifecycle.start' => 'Marchează începutul',
			'operation.lifecycle.pause' => 'Pauză',
			'operation.lifecycle.continueOperation' => 'Continuă',
			'operation.lifecycle.restart' => 'Reîncepe',
			'operation.lifecycle.exports' => 'Exporturi',
			'operation.lifecycle.end' => 'Încheie operațiunea',
			'operation.lifecycle.moveFailed' => 'Nu s-a putut schimba starea operațiunii',
			'operation.lifecycle.started' => 'Începută',
			'operation.lifecycle.restarted' => 'Reîncepută',
			'operation.lifecycle.restartedAfter' => ({required Object name, required Object time}) => '${name} după ${time}',
			'operation.lifecycle.finished' => 'Încheiată',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object qsos, required Object time}) => '${name}, cu ${qsos} în ${time}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => 'Ultimul export\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => 'Ultimul export pe\n${date}',
			'operation.lifecycle.justNow' => 'chiar acum',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} minut în urmă', few: '${count} minute în urmă', other: '${count} de minute în urmă', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} oră în urmă', few: '${count} ore în urmă', other: '${count} de ore în urmă', ), 
			'operation.titleFor' => ({required Object value}) => 'pentru ${value}',
			'operation.titleAt' => ({required Object value}) => 'la ${value}',
			'operation.segmentNow' => ({required Object description}) => 'Acum ${description}',
			'operation.testOperationSuffix' => 'Test',
			'operation.menu.showRstFields' => 'Afișează câmpurile RST',
			'operation.menu.showStateField' => 'Afișează câmpul Stat',
			'operation.menu.showGridField' => 'Afișează câmpul Grilă',
			'operation.menu.showOptionalFields' => 'Afișează câmpurile de logare opționale',
			'operation.menu.includeOurExchange' => 'Include schimbul nostru în câmpurile de logare',
			'operation.menu.showDeletedQsos' => 'Afișează QSO-uri șterse',
			'operation.menu.showDeletedOps' => 'Afișează operațiuni șterse',
			'operation.menu.showQsoNumbers' => 'Afișează Numerele QSO',
			'operation.menu.lookupAllQsos' => 'Căutare în toate QSO-urile',
			'operation.menu.loggingSettingsTitle' => 'Setări de Logare',
			'operation.menu.actionsSection' => 'Acțiuni',
			'operation.layout.title' => 'Adaugă un Panou',
			'operation.layout.availableSection' => 'Panouri disponibile',
			'operation.layout.panelSettings' => ({required Object panel}) => 'Setări ${panel}',
			'operation.layout.panelSettingsAction' => 'Setări Panou',
			'operation.layout.panelImportFile' => 'Importă din Fișier…',
			'operation.layout.panelExportFile' => 'Exportă în Fișier…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => 'Salvat în ${location}',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'Nu s-a putut salva fișierul: ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'Nu s-a putut citi fișierul: ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => '${panel} nu a putut prelua fișierul',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => '${panel} nu a putut executa ${entry}',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => '${panel} nu și-a putut păstra setările',
			'operation.layout.viewName' => 'Vizualizare Operațiune',
			'operation.layout.viewOptions' => 'Opțiuni de aspect ale vizualizării',
			'operation.layout.viewTitleBuiltIn' => 'Această vizualizare este integrată în aplicație, la fel și numele ei',
			'operation.layout.resetOptions' => 'Restabilește Valorile Implicite',
			'operation.layout.removePane' => 'Elimină',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => 'Restabilești ${panel} la valorile implicite?',
			'operation.layout.resetPaneConfirmBody' => 'Titlul, antetul și dimensiunea revin la valorile implicite. Restul aspectului rămâne neschimbat.',
			'operation.layout.resetViewConfirm' => 'Restabilești aspectul implicit al acestei vizualizări?',
			'operation.layout.resetViewConfirmBody' => 'Panourile revin la aranjamentul implicit, iar opțiunile vizualizării și ale fiecărui panou revin la valorile implicite.',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => 'Setări de Aspect ${panel}',
			'operation.layout.paneTitle' => 'Titlu',
			'operation.layout.paneShowHeader' => 'Afișează antetul',
			'operation.layout.paneShowHeaderTabset' => 'Afișat mereu cât timp acest panou face parte dintr-un grup — antetul este calea către celelalte',
			'operation.layout.paneInherit' => 'La fel ca aplicația',
			'operation.layout.searchHint' => 'Caută panouri',
			'operation.layout.noPanelsMatch' => 'Niciun panou nu corespunde căutării.',
			'operation.layout.nothingToAdd' => 'Această vizualizare are deja toate panourile posibile',
			'operation.layout.addPanel' => ({required Object panel}) => 'Adaugă ${panel}',
			'operation.layout.showPreview' => ({required Object panel}) => 'Previzualizează ${panel}',
			'operation.layout.missingExtension' => ({required Object name}) => 'Extensia „${name}” lipsește',
			'operation.layout.missingExtensionEnable' => 'Activează',
			'operation.layout.missingExtensionInstall' => 'Instalează…',
			'operation.layout.missingExtensionWontRun' => 'Această versiune nu va rula. Actualizeaz-o în Setări › Extensii.',
			'operation.layout.missingExtensionUnavailable' => 'Nu este disponibilă în această aplicație',
			'operation.layout.missingExtensionNotInCatalog' => 'Nu este în catalog',
			'operation.layout.missingExtensionCatalogUnreachable' => 'Nu s-a putut accesa catalogul. Încearcă din nou',
			'operation.layout.missingExtensionFailed' => 'N-a mers. Încearcă din nou',
			'operation.layout.previewUnavailable' => 'Imaginea de previzualizare a acestui panou nu a putut fi afișată.',
			'operation.layout.nestedPaneTitle' => 'Mai multe',
			'operation.layout.layouts.defaultName' => 'Implicit',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'Aspect ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'Aspect: ${name}',
			'operation.layout.layouts.menuNew' => 'Nou…',
			'operation.layout.layouts.menuExport' => 'Exportă…',
			'operation.layout.layouts.menuImport' => 'Importă…',
			'operation.layout.layouts.menuTitle' => 'Aspecte',
			'operation.layout.layouts.newTitle' => 'Aspect Nou',
			'operation.layout.layouts.editTitle' => 'Editează Aspectul',
			'operation.layout.layouts.edit' => 'Editează',
			'operation.layout.layouts.duplicateCurrent' => 'Duplică aspectul curent',
			'operation.layout.layouts.startFromDefault' => 'Pornește de la aspectul implicit',
			'operation.layout.layouts.nameLabel' => 'Nume',
			'operation.layout.layouts.descriptionLabel' => 'Descriere',
			'operation.layout.layouts.create' => 'Creează',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => 'Salvezi modificările din „${name}”?',
			'operation.layout.layouts.leaveEditBody' => 'Acest aspect are modificări pe care nu le-ai salvat.',
			'operation.layout.layouts.discard' => 'Renunță',
			'operation.layout.layouts.deleteTitle' => 'Ștergi acest aspect?',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => 'Ești sigur că vrei să ștergi aspectul „${name}”?',
			'operation.layout.layouts.exportTitle' => 'Exportă Aspectul',
			'operation.layout.layouts.exportPick' => 'Panouri de exportat',
			'operation.layout.layouts.tabSet' => 'Grup de Taburi',
			'operation.layout.layouts.exportAction' => 'Exportă',
			'operation.layout.layouts.exported' => ({required Object location}) => 'Aspect salvat în ${location}',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'Nu s-a putut exporta aspectul: ${error}',
			'operation.layout.layouts.importTitle' => 'Importă un Aspect',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => 'Creat pentru vizualizarea ${view}: panourile pe care le are doar acea vizualizare sunt omise.',
			'operation.layout.layouts.viewHome' => 'Acasă',
			'operation.layout.layouts.viewOperation' => 'Operațiune',
			'operation.layout.layouts.viewLogs' => 'Jurnale',
			'operation.layout.layouts.viewChase' => 'Vânătoare',
			'operation.layout.layouts.importAsNew' => 'Ca aspect nou',
			'operation.layout.layouts.importReplace' => 'În locul acestui aspect',
			'operation.layout.layouts.importAdd' => 'Adăugate la acest aspect',
			'operation.layout.layouts.importAddHint' => 'Panourile apar într-o coloană nouă, în dreapta.',
			'operation.layout.layouts.importPick' => 'Panouri de importat',
			'operation.layout.layouts.importReplaceSettings' => 'Înlocuiește setările panourilor deja configurate aici',
			'operation.layout.layouts.importAction' => 'Importă',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} nu este un aspect pe care această aplicație îl poate citi: ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'textul nu este YAML valid (linia ${line})',
			'operation.layout.layouts.problemNotLayoutFile' => 'nu este un fișier de aspect Ham2K',
			'operation.layout.layouts.problemNewerVersion' => 'a fost scris de o versiune mai nouă a aplicației',
			'operation.layout.layouts.problemNoArrangement' => 'nu conține niciun aranjament',
			'operation.layout.layouts.problemMalformed' => 'o parte din el nu respectă formatul de aspect',
			'operation.layout.layouts.problemTooLarge' => 'este prea mare',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'Nu s-a putut deschide fișierul: ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'Nu s-a putut importa aspectul: ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'Nu s-a putut copia aspectul: ${error}',
			'operation.layout.layouts.importNothing' => 'Niciun panou ales, așa că nu s-a importat nimic.',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => 'Omise: ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => 'Păstrat ${panels}: aranjamentul pentru ecrane mici nu se poate lipsi de el.',
			'operation.layout.layouts.notOffered' => 'Nu este disponibil în această vizualizare',
			'operation.layout.layouts.alreadyPlaced' => 'Deja în acest aspect',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => 'Necesită ${name}',
			'operation.layout.layouts.listRecoveredTitle' => 'Numele aspectelor nu au putut fi citite',
			'operation.layout.layouts.listRecoveredBody' => 'Lista de aspecte a acestei vizualizări nu a putut fi citită. Toate aspectele sunt încă aici, numerotate în locul numelui.',
			'operation.layout.editLayout' => 'Editează Aspectul',
			'operation.layout.editingLayout' => 'Editare Aspect',
			'operation.layout.editingLayoutShort' => 'Editare',
			'operation.layout.revertLayout' => 'Renunță la modificările de aspect',
			'operation.layout.done' => 'Finalizat',
			'operation.layout.layoutUnreadableTitle' => 'Aspectul nu a putut fi citit',
			'operation.layout.layoutUnreadableBody' => 'Aspectul salvat nu a putut fi citit, așa că se afișează aranjamentul implicit. Originalul nu va fi suprascris până nu alegi să-l păstrezi pe acesta.',
			'operation.layout.layoutUnreadableAction' => 'Folosește acest aspect',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => '${panel} nu a putut fi afișat',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: a trimis mai mult de ${max} caractere',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: grafica lui are mai mult de ${max} elemente',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: grafica lui are mai mult de ${max} niveluri de imbricare',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => '${panel} nu a putut fi afișat: grafica lui nu este de sine stătătoare',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: scena lui are mai mult de ${max} straturi',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: scena lui are mai mult de ${max} controale',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: o parte a scenei lui are mai mult de ${max} intrări',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: un text din scenă depășește ${max} caractere',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => '${panel} nu a putut fi afișat: aspectul lui are mai mult de ${max} niveluri de imbricare',
			'operation.layout.panelRenderRetry' => 'Încearcă din nou',
			'operation.layout.panelActionFailed' => 'Acțiunea panoului a eșuat. Încearcă din nou.',
			'operation.layout.panels.loggingDescription' => 'Jurnalul și câmpurile de introducere',
			'operation.layout.panels.infoDescription' => 'Ce știm despre stația lucrată',
			'operation.layout.panels.infoTheme' => 'Temă',
			'operation.layout.panels.infoThemeApp' => 'Automat',
			'operation.layout.panels.infoThemeGray' => 'Gri',
			'operation.layout.panels.infoThemeMuted' => 'Estompat',
			'operation.layout.panels.infoThemeContrast' => 'Contrast',
			'operation.layout.panels.infoThemeTeal' => 'Verde-petrol',
			'operation.layout.panels.infoChecklistStyle' => 'Stil Listă de Verificare',
			'operation.layout.panels.infoHighlightPending' => 'Evidențiază ce e în așteptare',
			'operation.layout.panels.infoHighlightWorked' => 'Evidențiază ce e lucrat',
			'operation.layout.panels.spotsDescription' => 'Spoturi din clustere și din programele de activitate',
			'operation.layout.panels.mapDescription' => 'Unde se află contactele',
			'operation.layout.panels.summariesDescription' => 'Statisticile și punctajele operațiunii, în secțiunile și ordinea pe care le alegi',
			'operation.layout.panels.summariesSections' => 'Secțiuni și Ordine',
			'operation.layout.panels.summariesDays' => 'Fiecare zi',
			'operation.layout.panels.summariesReset' => 'Resetează lista',
			'operation.layout.panels.summariesAllHidden' => 'Toate secțiunile sunt ascunse. Alege-le pe cele de afișat în setările acestui panou.',
			'operation.layout.panels.clockDescription' => 'Un cadran de ceas, în orice fus orar',
			'operation.layout.panels.clockFace' => 'Cadran',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'Analogic',
			'operation.layout.panels.clockZone' => 'Fus Orar',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'Acest dispozitiv',
			'operation.layout.panels.clockShowSeconds' => 'Afișează secundele',
			'operation.layout.panels.weatherDescription' => 'Condițiile actuale și pentru următoarele opt ore, acolo unde operezi',
			'operation.layout.panels.weatherUseOperationLocation' => 'Folosește locația operațiunii',
			'operation.layout.panels.weatherLocation' => 'Locație',
			'operation.layout.panels.weatherLocationDescription' => 'O grilă (FN31pr) sau lat,lon. Ignorată cât timp „Folosește locația operațiunii” este bifat.',
			'operation.layout.panels.weatherNoLocation' => 'Nicio locație setată. Dă acestui panou o locație în setările lui sau plasează-l într-o operațiune care are una.',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => 'Nu s-a putut citi locația ${location}. Folosește o grilă precum FN31pr sau 42.36,-71.06.',
			'operation.layout.panels.weatherUnreachable' => 'Nu s-a putut accesa Open-Meteo — fără rețea? Se va reîncerca în curând.',
			'operation.layout.panels.weatherUnreadable' => 'Open-Meteo a răspuns, dar nu cu ceva lizibil. Se va reîncerca în curând.',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => 'rafale ${speed}',
			'operation.layout.panels.panelAgeNow' => 'chiar acum',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} min în urmă', few: '${count} min în urmă', other: '${count} min în urmă', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} h în urmă', few: '${count} h în urmă', other: '${count} h în urmă', ), 
			'operation.layout.panels.weatherConditions.unknown' => 'Necunoscut',
			'operation.layout.panels.weatherConditions.sunny' => 'Însorit',
			'operation.layout.panels.weatherConditions.clear' => 'Senin',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'Predominant Însorit',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'Predominant Senin',
			'operation.layout.panels.weatherConditions.partlyCloudy' => 'Parțial Noros',
			'operation.layout.panels.weatherConditions.cloudy' => 'Noros',
			'operation.layout.panels.weatherConditions.foggy' => 'Ceață',
			'operation.layout.panels.weatherConditions.rimeFog' => 'Ceață cu Chiciură',
			'operation.layout.panels.weatherConditions.lightDrizzle' => 'Burniță Slabă',
			'operation.layout.panels.weatherConditions.drizzle' => 'Burniță',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => 'Burniță Puternică',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => 'Burniță Slabă care Îngheață',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => 'Burniță care Îngheață',
			'operation.layout.panels.weatherConditions.lightRain' => 'Ploaie Slabă',
			'operation.layout.panels.weatherConditions.rain' => 'Ploaie',
			'operation.layout.panels.weatherConditions.heavyRain' => 'Ploaie Puternică',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => 'Ploaie Slabă care Îngheață',
			'operation.layout.panels.weatherConditions.freezingRain' => 'Ploaie care Îngheață',
			'operation.layout.panels.weatherConditions.lightSnow' => 'Ninsoare Slabă',
			'operation.layout.panels.weatherConditions.snow' => 'Ninsoare',
			'operation.layout.panels.weatherConditions.heavySnow' => 'Ninsoare Puternică',
			'operation.layout.panels.weatherConditions.snowGrains' => 'Grăunțe de Zăpadă',
			'operation.layout.panels.weatherConditions.lightShowers' => 'Averse Slabe',
			'operation.layout.panels.weatherConditions.showers' => 'Averse',
			'operation.layout.panels.weatherConditions.heavyShowers' => 'Averse Puternice',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => 'Averse Slabe de Ninsoare',
			'operation.layout.panels.weatherConditions.snowShowers' => 'Averse de Ninsoare',
			'operation.layout.panels.weatherConditions.thunderstorm' => 'Furtună',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'Furtuni Slabe cu Grindină',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'Furtună cu Grindină',
			'operation.layout.panels.websiteDescription' => 'O pagină web aleasă de tine, într-un panou',
			'operation.layout.panels.websiteUrl' => 'Adresă',
			'operation.layout.panels.websiteRefresh' => 'Actualizare',
			'operation.layout.panels.websiteRefreshNever' => 'Niciodată',
			'operation.layout.panels.websiteRefresh1' => 'La fiecare minut',
			'operation.layout.panels.websiteRefresh5' => 'La fiecare 5 minute',
			'operation.layout.panels.websiteRefresh15' => 'La fiecare 15 minute',
			'operation.layout.panels.websiteTitle' => 'Numele Panoului',
			'operation.layout.panels.websiteRefreshNow' => 'Actualizează acum',
			'operation.layout.panels.websiteNoUrl' => 'Nicio adresă încă. Deschide setările acestui panou pentru a alege o pagină.',
			'operation.layout.panels.websiteBadUrl' => 'Nu pare a fi o adresă web. Trebuie să înceapă cu https://',
			'operation.layout.panels.websiteNotHttps' => 'Doar adresele https:// pot fi afișate aici.',
			'operation.layout.panels.websiteUnsupported' => 'Paginile web nu pot fi afișate într-un panou pe acest sistem.',
			'operation.layout.panels.websiteOpenExternally' => 'Deschide în Browser',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'Nu s-a putut încărca pagina: ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => 'Înapoi la ${site}',
			'operation.layout.panels.remoteScreenDescription' => 'Un ecran, o aplicație sau o fereastră partajată de un alt dispozitiv al tău.',
			'operation.layout.panels.remoteScreenTarget' => 'Ecran',
			'operation.layout.panels.remoteScreenChoose' => 'Alege un ecran…',
			'operation.layout.panels.remoteScreenPickerTitle' => 'Ecrane Partajate',
			'operation.layout.panels.remoteScreenPickerEmpty' => 'Niciunul dintre dispozitivele tale nu partajează un ecran. Activează Partajează ecrane și ferestre în Setări → Alte Dispozitive, pe dispozitivul pe care vrei să-l vezi.',
			'operation.layout.panels.remoteScreenUnset' => 'Niciun ecran ales. Deschide setările acestui panou pentru a alege unul pe care îl partajează celelalte dispozitive ale tale.',
			'operation.layout.panels.remoteScreenConnecting' => 'Se conectează…',
			'operation.layout.panels.remoteScreenPeerAway' => 'Acel dispozitiv nu este conectat acum.',
			'operation.layout.panels.remoteScreenNotOffered' => 'Acel dispozitiv a oprit partajarea acestui ecran.',
			'operation.layout.panels.remoteScreenNoListener' => 'Acel dispozitiv nu poate accepta conexiuni — verifică-i firewall-ul.',
			'operation.layout.panels.remoteScreenNoLan' => 'Ecranele se partajează doar prin rețeaua locală, nu prin Bluetooth.',
			'operation.layout.panels.remoteScreenRefused' => 'Acel dispozitiv a refuzat să partajeze acest ecran.',
			'operation.layout.panels.remoteScreenAdjust' => 'Ajustează Vizualizarea',
			'operation.layout.panels.remoteScreenDetail' => 'Detaliu',
			'operation.layout.panels.remoteScreenDetailStandard' => 'Standard',
			'operation.layout.panels.remoteScreenDetailHigh' => 'Ridicat',
			'operation.layout.panels.remoteScreenDetailMaximum' => 'Maxim',
			'operation.layout.panels.remoteScreenAdjustDone' => 'OK',
			'operation.layout.panels.remoteScreenZoomIn' => 'Mărește',
			'operation.layout.panels.remoteScreenZoomOut' => 'Micșorează',
			'operation.layout.panels.remoteScreenStopped' => 'Ecranul sau fereastra respectivă nu mai este afișată.',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'Acel dispozitiv nu a putut captura ecranul — poate are nevoie de permisiunea de înregistrare a ecranului.',
			'operation.layout.panels.remoteScreenNoAnswer' => 'Acel dispozitiv nu a răspuns. Poate nu are partajarea ecranului activată.',
			'operation.layout.panels.remoteScreenNoMedia' => 'Nu s-a putut deschide o conexiune pentru imagine. Verifică firewall-ul acestui dispozitiv.',
			'operation.layout.panels.remoteScreenWrongAddress' => 'Acel dispozitiv a refuzat conexiunea pentru imagine, pentru că a venit de la altă adresă de rețea. Dacă acest dispozitiv este în mai multe rețele, folosește doar una.',
			'operation.layout.panels.solarDescription' => 'Condiții solare și geomagnetice, cu propagarea pe fiecare bandă',
			'operation.layout.panels.solarUnreachable' => 'Nu s-a putut accesa hamqsl.com — fără rețea? Se va reîncerca în curând.',
			'operation.layout.panels.solarUnreadable' => 'hamqsl.com a răspuns, dar nu cu date pe care să le putem folosi. Se va reîncerca în curând.',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => 'Zi',
			'operation.layout.panels.solarBandNight' => 'Noapte',
			'operation.layout.panels.solarBandGood' => 'Bună',
			'operation.layout.panels.solarBandFair' => 'Medie',
			'operation.layout.panels.solarBandPoor' => 'Slabă',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => 'Surse: ${primary}, ${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => 'Conexiunea are dificultăți — se omit cadre.',
			'operation.layout.panels.remoteScreenStalled' => 'Cadrele nu mai ajung — conexiunea poate fi prea lentă.',
			'operation.layout.panels.radioDescription' => 'Panoul frontal al unui radio — frecvență, mod și putere, sub control CAT',
			'operation.layout.panels.radioStyle' => 'Stil',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'Modern',
			'operation.layout.panels.radioRadio' => 'Radio',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A — ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A — niciun radio desemnat',
			'operation.layout.panels.radioNoRadio' => 'Niciun radio de afișat. Alege unul în setările acestui panou sau adaugă unul în Configurația Stației.',
			'operation.layout.panels.radioNotConfigured' => 'Acest radio nu este încă configurat. Alege-i portul sau adresa în Configurația Stației.',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => 'Radio neconectat',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'Conectează acest radio',
			'operation.layout.panels.radioDisconnect' => 'Deconectează acest radio',
			'operation.layout.panels.radioStopConnecting' => 'Oprește conectarea acestui radio',
			'operation.layout.panels.radioStale' => 'FĂRĂ DATE',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'SWR',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'SWR ridicat',
			'operation.layout.panels.rotatorNoRotator' => 'Niciun rotor de afișat. Alege unul în setările acestui panou sau adaugă unul în Configurația Stației.',
			'operation.layout.panels.rotatorNoLocation' => 'Nicio locație pe care să se centreze harta. Setează una în setările acestui panou.',
			'operation.layout.panels.rotatorDisconnected' => 'deconectat',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => 'nu răspunde',
			'operation.layout.panels.rotatorResetView' => 'Afișează din nou toată harta',
			'operation.layout.panels.mapResetView' => 'Înapoi la vizualizarea proprie a panoului',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '${degrees}° el',
			'operation.layout.panels.rotatorNorth' => 'N',
			'operation.layout.panels.rotatorEast' => 'E',
			'operation.layout.panels.rotatorSouth' => 'S',
			'operation.layout.panels.rotatorWest' => 'V',
			'operation.layout.htmlPanelUnsupported' => 'Acest panou necesită o vizualizare web, pe care această platformă nu o oferă',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'Acest panou necesită un mediu izolat pe care versiunea web nu îl poate oferi',
			'operation.export.title' => 'Exporturi Operațiune',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Exporturi Operațiune: ${n} QSO', few: 'Exporturi Operațiune: ${n} QSO-uri', other: 'Exporturi Operațiune: ${n} de QSO-uri', ), 
			'operation.export.logTitle' => 'Exporturi Jurnal',
			'operation.export.chaseTitle' => 'Exporturi Vânătoare',
			'operation.export.filesTitle' => 'Exporturi Fișiere',
			'operation.export.cloudSync' => 'Sincronizare Ham2K Cloud',
			'operation.export.syncNow' => 'Sincronizează Acum',
			'operation.export.syncOff' => 'Sincronizarea este dezactivată',
			'operation.export.syncFailed' => ({required Object error}) => 'Sincronizarea a eșuat: ${error}',
			'operation.export.syncNotRun' => 'Sincronizarea nu a rulat. Verifică Sincronizare Ham2K Cloud în Setări.',
			'operation.export.syncedOperation' => 'Operațiunea este sincronizată',
			'operation.export.unsyncedOperation' => 'Operațiunea are modificări nesincronizate',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO în această operațiune', few: '${n} QSO-uri în această operațiune', other: '${n} de QSO-uri în această operațiune', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO de exportat', few: '${n} QSO-uri de exportat', other: '${n} de QSO-uri de exportat', ), 
			'operation.export.progressTitle' => 'Se exportă',
			'operation.export.progressCount' => ({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${done} din ${n} QSO', few: '${done} din ${n} QSO-uri', other: '${done} din ${n} de QSO-uri', ), 
			'operation.export.qsosSynced' => ({required Object total}) => 'Toate cele ${total} QSO-uri sunt sincronizate',
			'operation.export.qsosPending' => ({required Object pending, required Object total}) => '${pending} din ${total} QSO-uri așteaptă sincronizarea',
			'operation.export.eventsSynced' => ({required Object total}) => '${total} marcaje de eveniment sincronizate',
			'operation.export.eventsPending' => ({required Object pending, required Object total}) => '${pending} din ${total} marcaje de eveniment în așteptare',
			'operation.export.loading' => 'Se încarcă opțiunile de export…',
			'operation.export.noOptions' => 'Niciun format de export disponibil (mediul de rulare al extensiilor încă pornește?)',
			'operation.export.nothingLogged' => 'Nimic de exportat încă — această operațiune nu are QSO-uri.',
			'operation.export.share' => 'Partajează',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Salvează ${n} fișier', few: 'Salvează ${n} fișiere', other: 'Salvează ${n} de fișiere', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Partajează ${n} fișier', few: 'Partajează ${n} fișiere', other: 'Partajează ${n} de fișiere', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Exportă ${n} fișier', few: 'Exportă ${n} fișiere', other: 'Exportă ${n} de fișiere', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Descarcă ${n} fișier', few: 'Descarcă ${n} fișiere', other: 'Descarcă ${n} de fișiere', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Salvează ${n} fișier combinat', few: 'Salvează ${n} fișiere combinate', other: 'Salvează ${n} de fișiere combinate', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Salvează ${n} fișier', few: 'Salvează toate cele ${n} fișiere', other: 'Salvează toate cele ${n} de fișiere', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Partajează ${n} fișier combinat', few: 'Partajează ${n} fișiere combinate', other: 'Partajează ${n} de fișiere combinate', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Partajează ${n} fișier', few: 'Partajează toate cele ${n} fișiere', other: 'Partajează toate cele ${n} de fișiere', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Exportă ${n} fișier combinat', few: 'Exportă ${n} fișiere combinate', other: 'Exportă ${n} de fișiere combinate', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Exportă ${n} fișier', few: 'Exportă toate cele ${n} fișiere', other: 'Exportă toate cele ${n} de fișiere', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Descarcă ${n} fișier combinat', few: 'Descarcă ${n} fișiere combinate', other: 'Descarcă ${n} de fișiere combinate', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Descarcă ${n} fișier', few: 'Descarcă toate cele ${n} fișiere', other: 'Descarcă toate cele ${n} de fișiere', ), 
			'operation.export.saveOne' => ({required Object name}) => 'Salvează ${name}',
			'operation.export.shareOne' => ({required Object name}) => 'Partajează ${name}',
			'operation.export.exportOne' => ({required Object name}) => 'Exportă ${name}',
			'operation.export.downloadOne' => ({required Object name}) => 'Descarcă ${name}',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Trimite ${n} fișier în Stash', few: 'Trimite ${n} fișiere în Stash', other: 'Trimite ${n} de fișiere în Stash', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Trimite ${n} fișier combinat în Stash', few: 'Trimite ${n} fișiere combinate în Stash', other: 'Trimite ${n} de fișiere combinate în Stash', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Trimite ${n} fișier în Stash', few: 'Trimite toate cele ${n} fișiere în Stash', other: 'Trimite toate cele ${n} de fișiere în Stash', ), 
			'operation.export.settingsButton' => 'Setări de export',
			'operation.export.settingsTitle' => 'Setări de Export',
			'operation.export.compactFileNames.title' => 'Folosește nume de fișiere compacte',
			'operation.export.compactFileNames.descriptionOn' => 'Se folosesc nume scurte, potrivite pentru încărcare, ca N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => 'Se folosesc nume lizibile, ca 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => 'Include informațiile private',
			'operation.export.includePrivateData.descriptionOn' => 'Numele, adresele, e-mailurile, grilele și notițele sunt incluse',
			'operation.export.includePrivateData.descriptionOff' => 'Numele, adresele, e-mailurile, grilele și notițele sunt omise',
			'operation.export.includePrivateData.note' => 'Exportul ADIF Complet include întotdeauna tot',
			'operation.export.resultTitle' => 'Export finalizat',
			'operation.export.resultFailedTitle' => 'Exportul a eșuat',
			'operation.export.resultPartialTitle' => 'Export incomplet',
			'operation.export.replaceTitle' => 'Înlocuiești fișierele existente?',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${names} există deja în acest dosar. Îl înlocuiești?', few: '${count} dintre aceste fișiere există deja în acest dosar: ${names}. Le înlocuiești?', other: '${count} dintre aceste fișiere există deja în acest dosar: ${names}. Le înlocuiești?', ), 
			'operation.export.replaceConfirm' => 'Înlocuiește',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Acest fișier nu a putut fi creat:', few: 'Aceste fișiere nu au putut fi create:', other: 'Aceste fișiere nu au putut fi create:', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} fișier exportat în ${path}', few: '${n} fișiere exportate în ${path}', other: '${n} de fișiere exportate în ${path}', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} fișier exportat: ${path}', few: '${n} fișiere exportate: ${path}', other: '${n} de fișiere exportate: ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} fișier partajat', few: '${n} fișiere partajate', other: '${n} de fișiere partajate', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} fișier descărcat', few: '${n} fișiere descărcate', other: '${n} de fișiere descărcate', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'Exportul a eșuat: ${error}',
			'operation.export.stash.needsEmailTitle' => 'Adaugă mai întâi o adresă de e-mail',
			'operation.export.stash.needsEmailBody' => 'Ham2K File Stash trimite fișierele tale la adresa de e-mail a contului tău LoFi, iar cu ea te autentifici la stash.ham2k.net. Contul tău nu are încă una confirmată — adaug-o în Setări › Sincronizare în Cloud.',
			'operation.export.stash.openSyncSettings' => 'Deschide Sincronizare în Cloud',
			'operation.export.stash.replaceTitle' => 'Stash-ul recent va fi înlocuit',
			'operation.export.stash.replaceBody' => ({required Object name}) => 'Ai trimis „${name}” cu mai puțin de 6 ore în urmă și încă nu a fost descărcat. Conturile gratuite păstrează un singur stash o dată, așa că dacă trimiți acum, îl înlocuiești.',
			'operation.export.stash.replaceConfirm' => 'Trimite oricum',
			'operation.export.stash.failedTitle' => 'Nu s-a putut trimite la Ham2K File Stash',
			'operation.export.stash.sentTitle' => 'Trimis la Ham2K File Stash',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Poți recupera acest fișier vizitând **[stash.ham2k.net](https://stash.ham2k.net)** în orice browser.', few: 'Poți recupera aceste fișiere vizitând **[stash.ham2k.net](https://stash.ham2k.net)** în orice browser.', other: 'Poți recupera aceste fișiere vizitând **[stash.ham2k.net](https://stash.ham2k.net)** în orice browser.', ), 
			'operation.export.stash.mayHaveArrived' => 'Niciun răspuns de la stash — fișierul poate să fi ajuns totuși. Verifică stash.ham2k.net înainte de a trimite din nou',
			'operation.export.stash.notSent' => 'netrimis',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Acest fișier nu a ajuns:', few: 'Aceste ${n} fișiere nu au ajuns:', other: 'Aceste ${n} de fișiere nu au ajuns:', ), 
			'operation.export.stash.emailOffer' => 'Sau, pentru confortul tău, îți putem trimite un e-mail cu un link direct.',
			'operation.export.stash.emailMe' => 'Trimite-mi un link prin e-mail',
			'operation.export.stash.emailSent' => 'Ți-am trimis prin e-mail un link de descărcare.',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'Nu s-a putut trimite e-mailul: ${error}',
			'operation.export.stash.freeTier' => 'Conturile gratuite pot păstra un singur stash o dată. Abonații pot păstra câte doresc.',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} fișier trimis la Ham2K File Stash (stash.ham2k.net)', few: '${n} fișiere trimise la Ham2K File Stash (stash.ham2k.net)', other: '${n} de fișiere trimise la Ham2K File Stash (stash.ham2k.net)', ), 
			'operation.export.push.title' => 'Sincronizare și Trimitere la Servicii',
			'operation.export.push.pushOnlyTitle' => 'Trimitere la Servicii',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO de trimis', few: '${n} QSO-uri de trimis', other: '${n} de QSO-uri de trimis', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} de eliminat', few: '${n} de eliminat', other: '${n} de eliminat', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO de trimis la ${destination}', few: '${n} QSO-uri de trimis la ${destination}', other: '${n} de QSO-uri de trimis la ${destination}', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO trimis', few: 'Toate cele ${n} QSO-uri trimise', other: 'Toate cele ${n} de QSO-uri trimise', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO trimis la ${destination}', few: 'Toate cele ${n} QSO-uri trimise la ${destination}', other: 'Toate cele ${n} de QSO-uri trimise la ${destination}', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO trimis', few: '${n} QSO-uri trimise', other: '${n} de QSO-uri trimise', ), 
			'operation.export.push.nothingToSend' => 'Nimic de trimis',
			'operation.export.push.done' => 'Finalizat',
			'operation.export.push.pending' => ({required Object count}) => '${count} în așteptare',
			'operation.export.push.completed' => ({required Object count}) => '${count} finalizate',
			'operation.export.push.button' => 'Trimite',
			'operation.export.push.buttonFor' => ({required Object name}) => 'Trimite: ${name}',
			'operation.export.push.progress' => ({required Object done, required Object total}) => 'Se trimit ${done} din ${total}…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} a eșuat: ${error}', few: '${n} au eșuat, primul: ${error}', other: '${n} au eșuat, primul: ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => 'Trimiterea a eșuat: ${error}',
			'operation.export.push.timedOut' => 'Serviciul a răspuns prea greu, așa că trimiterea s-a oprit. Trimite din nou pentru a termina.',
			'operation.export.push.loadFailed' => ({required Object error}) => 'Nu s-au putut verifica serviciile: ${error}',
			'operation.export.push.checkFailed' => 'Nu s-a putut verifica',
			'operation.export.push.review' => 'Revizuiește',
			'operation.export.push.reviewFor' => ({required Object name}) => 'Revizuiește QSO-urile pe care ${name} nu le-a acceptat',
			'operation.export.push.reviewNotKept' => 'Din motive neașteptate, lista de revizuire cu erori și alte probleme nu a putut fi pregătită. Trimite din nou pentru a mai încerca o dată.',
			'operation.spots.empty' => 'Niciun spot nu corespunde filtrelor tale',
			'operation.spots.disabledNoLocal' => 'Spoturi dezactivate pentru această operațiune, fără intrări manuale',
			'operation.spots.disabledLocalOff' => 'Spoturi dezactivate pentru această operațiune, activează spoturile locale în Setări › Spotare',
			'operation.spots.error' => ({required Object error}) => 'Nu s-au putut încărca spoturile: ${error}',
			'operation.spots.unknownBand' => 'Altele',
			'operation.spots.auto' => 'Automat',
			'operation.spots.autoValue' => ({required Object value}) => 'Automat (acum ${value})',
			'operation.spots.valueAuto' => ({required Object value}) => '${value} (Auto)',
			'operation.spots.any' => 'Oricare',
			'operation.spots.allBands' => 'Toate Benzile',
			'operation.spots.allModes' => 'Toate Modurile',
			'operation.spots.phoneAndCw' => 'Fonie și CW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} spot', few: '${count} spoturi', other: '${count} de spoturi', ), 
			'operation.spots.spotsCountFiltered' => ({required Object count, required Object total}) => 'Se afișează ${count} din ${total} spoturi',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Actualizează pentru a vedea ${count} modificare', few: 'Actualizează pentru a vedea ${count} modificări', other: 'Actualizează pentru a vedea ${count} de modificări', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} minute',
			'operation.spots.callsOfNote' => 'Indicative Notabile',
			'operation.spots.yourSpots' => 'Spoturile Tale',
			'operation.spots.picks' => 'Recomandările Asistenților',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} spot ascuns de ${names}', few: '${count} spoturi ascunse de ${names}', other: '${count} de spoturi ascunse de ${names}', ), 
			'operation.spots.showHidden' => 'Afișează',
			'operation.spots.hideHidden' => 'Ascunde',
			'operation.spots.allSpots' => 'Toate Spoturile',
			'operation.spots.continents.af' => 'Africa',
			'operation.spots.continents.as' => 'Asia',
			'operation.spots.continents.eu' => 'Europa',
			'operation.spots.continents.na' => 'America de Nord',
			'operation.spots.continents.oc' => 'Oceania',
			'operation.spots.continents.sa' => 'America de Sud',
			'operation.spots.continents.an' => 'Antarctica',
			'operation.spots.filters.title' => 'Filtrează Spoturile',
			'operation.spots.filters.band' => 'Bandă',
			'operation.spots.filters.mode' => 'Mod',
			'operation.spots.filters.age' => 'Vechime',
			'operation.spots.filters.sources' => 'Surse',
			'operation.spots.filters.continent' => 'Continent',
			'operation.spots.filters.sorting' => 'Sortare',
			'operation.spots.filters.sortByTime' => 'După Ora Spotului',
			'operation.spots.filters.sortByFrequency' => 'După Frecvență',
			'operation.spots.filters.sortByWanted' => 'Cele Mai Căutate',
			'operation.spots.filters.groupByBand' => 'Grupare după Bandă',
			'operation.spots.filters.groupCallsWithNotes' => 'Grupare întâi indicative cu notițe',
			'operation.spots.filters.alertingOnly' => 'Doar Spoturi cu Alerte',
			'operation.spots.filters.sourceNoReply' => 'Fără răspuns',
			'operation.spots.filters.sourceError' => 'Eroare',
			'operation.spots.filters.sourceLocal' => 'Introduse aici',
			'operation.spots.unavailableTitle' => 'Spoturi indisponibile',
			'operation.spots.unavailableText' => ({required Object sources}) => '${sources} nu a răspuns.',
			'operation.spots.failedTitle' => 'Eroare la sursa de spoturi',
			'operation.spots.failedText' => ({required Object sources}) => '${sources} a returnat o eroare.',
			'operation.spots.slideLogIt' => 'Loghează',
			'operation.spots.slideIgnore' => 'Ignoră',
			'operation.spots.slideRestore' => 'Restaurează',
			'operation.spots.logConflict.title' => 'Panoul de logare este ocupat',
			'operation.spots.logConflict.editingBody' => 'Editezi un contact logat. Loghezi acest spot în schimb sau te întorci să termini editarea?',
			'operation.spots.logConflict.composingBody' => 'Ai început să introduci un contact. Loghezi acest spot în schimb sau te întorci să termini ce scriai?',
			'operation.spots.logConflict.goBack' => 'Înapoi',
			'operation.spots.logConflict.clearAndLog' => 'Golește și loghează spotul',
			'operation.import.integrationsTitle' => 'Integrări',
			'operation.import.integrationSettingsButton' => ({required Object title}) => 'Setări ${title}',
			'operation.import.manageIntegrationExtensions' => 'Gestionează extensiile tale de integrare…',
			'operation.import.importAdifAction' => 'Importă QSO-uri din ADIF',
			'operation.import.protocolStatusReceiving' => 'Se primesc date',
			'operation.import.protocolStatusNoData' => 'Nu s-au primit date recent',
			'operation.import.protocolBindError' => ({required Object error}) => 'Nu s-a putut porni ascultarea: ${error}',
			'operation.import.protocolPortShared' => 'Port folosit de altă aplicație',
			'operation.import.captureFailed' => ({required Object error}) => 'QSO-urile primite nu au putut fi salvate și se reîncearcă: ${error}',
			'operation.import.listenFor' => ({required Object program}) => 'Ascultă ${program}',
			'operation.import.listenerOffer' => ({required Object program}) => 'Instalează extensia sa pentru a captura QSO-urile pe care le loghează ${program}',
			'operation.import.heardSectionTitle' => 'Se ascultă QSO-uri',
			'operation.import.senderThisComputer' => 'Acest calculator',
			'operation.import.senderNetwork' => 'Rețeaua',
			'operation.import.senderNothingHeard' => 'Nimic încă',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name} (${address})',
			'operation.import.thisDeviceNoAddress' => '(acest calculator nu este în nicio rețea)',
			'operation.import.senderApps' => ({required Object apps, required Object address}) => '${apps} pe ${address}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => '${apps} pe acest calculator',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => '${apps} în rețea',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} QSO adăugat', few: '${count} QSO-uri adăugate', other: '${count} de QSO-uri adăugate', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} QSO în așteptare', few: '${count} QSO-uri în așteptare', other: '${count} de QSO-uri în așteptare', ), 
			'operation.import.senderAddToOperation' => 'Adaugă la operațiune',
			'operation.import.senderAddToChasing' => 'Adaugă la Vânătoare',
			'operation.import.senderStopAdding' => 'Nu mai adăuga',
			'operation.import.stationMismatch' => ({required Object call}) => 'Logat ca ${call}, nu ca stația acestei operațiuni',
			'operation.import.stationMismatchChasing' => ({required Object call}) => 'Logat ca ${call}, nu ca stația de vânătoare',
			'operation.import.discardAction' => 'Renunță',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} QSO nou de la ${programs}', few: '${count} QSO-uri noi de la ${programs}', other: '${count} de QSO-uri noi de la ${programs}', ), 
			'operation.import.gapDialogTitle' => 'Incluzi capturile anterioare?',
			'operation.import.gapDialogBody' => ({required Object count}) => 'Încă ${count} QSO-uri au fost capturate mai devreme, înaintea unei întreruperi în date. Le incluzi și pe ele?',
			'operation.import.gapDialogRecentOnly' => 'Doar cele recente',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => 'Include toate cele ${count}',
			'map.outlineIssue.link' => 'Probleme?',
			'map.outlineIssue.title' => 'Raportează o problemă de contur',
			'map.outlineIssue.reference' => 'Ce contur',
			'map.outlineIssue.severity' => 'Cât de grav este?',
			'map.outlineIssue.minor' => 'Detaliu minor',
			'map.outlineIssue.major' => 'Problemă serioasă',
			'map.outlineIssue.explanation' => 'Ce este greșit?',
			'map.outlineIssue.explanationHint' => 'Ce greșește conturul și unde',
			'map.outlineIssue.send' => 'Trimite',
			'map.outlineIssue.sending' => 'Se trimite raportul — mulțumim',
			'map.outlineIssue.copy' => 'Copiază raportul',
			'map.outlineIssue.notSent' => 'Nu s-a putut trimite raportul',
			'map.outlineIssue.copied' => 'Raport copiat',
			'map.outlineIssue.notCopied' => 'Nu s-a putut copia raportul',
			'map.outlinesDisclaimer' => 'Contururile sunt doar orientative. Verifică și singur!',
			'map.outlinesCredit' => ({required Object sources}) => 'Contururi: ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => 'Limite: ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => 'Facilități: ${sources}',
			'map.fullCredits' => 'Toate sursele datelor',
			'map.fewerCredits' => 'Mai puține surse',
			'map.emptyState' => 'Nicio locație de QSO încă.\nQSO-urile cu grilă, stat sau țară vor apărea aici.',
			'map.unavailable' => 'Harta nu este disponibilă acum.',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH: ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => 'Plană',
			'map.globe' => 'Glob',
			'map.zoomIn' => 'Mărește',
			'map.zoomOut' => 'Micșorează',
			'map.resetNorth' => 'Orientează cu nordul în sus',
			'map.postcard.button' => 'Carte Poștală a Operațiunii',
			'map.postcard.title' => ({required Object title}) => 'Carte poștală pentru ${title}',
			'map.postcard.portrait' => 'Portret',
			'map.postcard.landscape' => 'Peisaj',
			'map.postcard.square' => 'Pătrat',
			'map.postcard.save' => 'Salvează…',
			'map.postcard.download' => 'Descarcă',
			'map.postcard.share' => 'Partajează',
			'map.postcard.copy' => 'Copiază',
			'map.postcard.copied' => 'Copiat în clipboard',
			'map.postcard.saved' => ({required Object path}) => 'Salvat în ${path}',
			'map.postcard.downloaded' => ({required Object name}) => '${name} descărcat',
			'map.postcard.savedMany' => ({required Object count, required Object path}) => '${count} imagini salvate în ${path}',
			'map.postcard.savedFiles' => ({required Object names}) => 'Salvat: ${names}',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error} — ${names} fuseseră deja salvate',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${error} — prima pagină fusese deja salvată', few: '${error} — primele ${count} pagini fuseseră deja salvate', other: '${error} — primele ${count} de pagini fuseseră deja salvate', ), 
			'map.postcard.saveToPhotos' => 'Salvează în Poze',
			'map.postcard.saveToGallery' => 'Salvează în Galerie',
			'map.postcard.saveToFiles' => 'Salvează în Fișiere…',
			'map.postcard.savedToPhotos' => 'Salvat în Poze',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => '${count} imagini salvate în Poze',
			'map.postcard.savedToGallery' => 'Salvat în galerie',
			'map.postcard.savedManyToGallery' => ({required Object count}) => '${count} imagini salvate în galerie',
			'map.postcard.photosDenied' => 'Accesul la Poze este dezactivat pentru această aplicație — permite „Doar adăugare poze” în Setări',
			'map.postcard.photosRestricted' => 'Adăugarea în Poze este restricționată pe acest dispozitiv, de Timp de utilizare sau de un profil de dispozitiv',
			'map.postcard.downloadedMany' => ({required Object count}) => 'Se descarcă ${count} imagini — permite-le dacă browserul întreabă',
			'map.postcard.mapLeftOut' => 'Harta nu s-a încărcat, așa că a fost omisă',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome} — harta nu s-a încărcat, așa că a fost omisă',
			'map.postcard.continued' => ({required Object title}) => '${title} (continuare)',
			'map.postcard.previousPage' => 'Pagina anterioară',
			'map.postcard.nextPage' => 'Pagina următoare',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => 'Pagina ${page} din ${count}',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} Q', few: '${count} Q-uri', other: '${count} de Q-uri', ), 
			'map.postcard.options' => 'Opțiuni Carte Poștală',
			'map.postcard.bandLegend' => 'Afișează legenda benzilor',
			'map.postcard.grayline' => 'Afișează linia gri',
			'map.postcard.sectionsAndOrder' => 'Secțiuni de Rezumat și Ordine',
			'map.postcard.sectionDays' => 'Fiecare zi',
			'map.postcard.reset' => 'Resetează',
			'map.postcard.failed' => ({required Object error}) => 'Nu s-a putut crea cartea poștală: ${error}',
			'map.postcard.mapNotReady' => 'Harta nu s-a încărcat complet. Verifică conexiunea și încearcă din nou.',
			'map.postcard.saveFailed' => ({required Object error}) => 'Nu s-a putut salva cartea poștală: ${error}',
			'map.postcard.copyFailed' => 'Clipboard-ul nu a acceptat imaginea. Încearcă din nou.',
			'map.postcard.shareFailed' => 'Nu s-a putut partaja cartea poștală. Încearcă din nou.',
			'map.postcard.fileName' => 'carte-postala',
			'mapsView.title' => 'Hărți',
			'mapsView.searchHint' => 'Caută parcuri, vârfuri și altele',
			'mapsView.activities' => 'Activități',
			'mapsView.layers' => 'Straturi',
			'mapsView.baseMap' => 'Hartă de bază',
			'mapsView.satellite' => 'Satelit (Esri)',
			'mapsView.facilities' => 'Facilitățile parcurilor',
			'mapsView.boundaries' => 'Limite',
			'mapsView.currentLocation' => 'Locația actuală',
			'mapsView.noMatches' => ({required Object text}) => 'Nimic nu se potrivește cu „${text}”',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} referință la ${where}', few: '${count} referințe la ${where}', other: '${count} de referințe la ${where}', ), 
			'mapsView.startOperation' => 'Începe o operațiune cu aceste referințe',
			'activitiesView.title' => 'Activități',
			'activitiesView.activitiesCountZero' => 'Nicio Activitate Selectată',
			'activitiesView.activitiesCountOne' => '1 activitate',
			'activitiesView.activitiesCountOther' => ({required Object count}) => '${count} activități',
			'activitiesView.empty' => 'Nicio activitate încă — folosește Sugestii și Căutare de mai jos pentru a adăuga una',
			'activitiesView.removeActivity' => 'Elimină',
			'activitiesView.openReferenceLink' => ({required Object name}) => 'Deschide ${name}',
			'activitiesView.editActivity' => 'Editează activitatea',
			'activitiesView.chooseLocation' => 'Alege în care dintre locațiile sale te afli',
			'activitiesView.changeLocation' => ({required Object location}) => 'În ${location}. Schimbă locația',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${location} (din ${count} locație)', few: '${location} (din ${count} locații)', other: '${location} (din ${count} de locații)', ), 
			'activitiesView.manageExtensions' => 'Gestionează Extensiile',
			'activitiesView.manage' => 'Gestionează',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'Tipuri de Activitate: ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'Tipuri de Activitate: ${first} și ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'Tipuri de Activitate: ${first}, ${second} și încă ${more}',
			'activitiesView.reference' => 'Referință',
			'activitiesView.invalidReference' => 'Invalidă',
			'activitiesView.duplicateReference' => 'Deja adăugată',
			'activitiesView.gpsOrReference.title' => 'Ce locație să folosim?',
			'activitiesView.gpsOrReference.body' => ({required Object distance, required Object ref}) => 'Locația ta GPS este la ${distance} de ${ref}',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object distance, required Object other}) => '${ref} este la ${distance} de ${other}',
			'activitiesView.gpsOrReference.gps' => 'Locație GPS',
			'activitiesView.gpsOrReference.currentGps' => 'Locația GPS actuală',
			'activitiesView.gpsOrReference.liveGps' => 'Locație GPS în timp real',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => '${grid} acum — actualizată la fiecare 5 minute',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'Locația GPS în timp real nu a putut fi schimbată',
			'activitiesView.searchHint' => 'Caută după nume, referință sau orice altceva…',
			'activitiesView.noSuggestions' => 'Nicio potrivire',
			'activitiesView.noSuggestionsHint' => 'Caută mai sus după numele sau numărul referinței',
			'activitiesView.noSuggestionsExample' => '(de exemplu „trail” sau „4556”)',
			'activitiesView.allOptions' => 'Tipuri de Activitate',
			'activitiesView.determiningLocation' => 'Se determină locația curentă…\nSe așteaptă semnalul GPS pentru a găsi referințe din apropiere',
			'activitiesView.locationUnavailableTitle' => 'Datele de locație nu sunt disponibile',
			'activitiesView.locationDeniedTitle' => 'Permisiunea de locație a fost refuzată',
			'activitiesView.locationBlockedTitle' => 'Permisiunea de locație este blocată',
			'activitiesView.noNearbyReason' => 'Nu se pot determina referințele din apropiere',
			'activitiesView.locationManualHint' => ({required Object icon}) => 'Atinge ${icon} pentru a introduce manual locația,\nsau caută referințe după nume',
			'activitiesView.locationGrantAction' => 'Permite accesul la locație',
			'activitiesView.locationSettingsAction' => 'Deschide Setările',
			'activitiesView.locationSettingsUnavailable' => 'Permite accesul la locație din setările sistemului',
			'activitiesView.locationGrantRefused' => 'Tot nicio locație — sistemul a refuzat din nou',
			'activitiesView.searchUnavailableTitle' => 'Căutarea de activități nu este disponibilă',
			'activitiesView.searchUnavailableReason' => 'O extensie de activitate nu a putut răspunde la căutare. Încearcă din nou peste un moment.',
			'activitiesView.emptySheet' => 'Folosește sugestiile și căutarea de mai jos pentru a adăuga una',
			'activitiesView.exports' => 'Exporturi',
			'activitiesView.exportLogs' => 'Exportă Jurnalele',
			'activitiesView.tools' => 'Instrumente',
			'activitiesView.toolsTitle' => 'Instrumente Operațiune',
			'activitiesView.operationDetails' => 'Detalii Operațiune',
			'activitiesView.share' => 'Partajează',
			'activitiesView.shareOperation' => 'Partajează Operațiunea…',
			'activitiesView.sharingOperation' => 'Se partajează…',
			'activitiesView.sharedOperation' => 'Operațiune Partajată',
			'activitiesView.operatorTitle' => 'Operator',
			'activitiesView.joinCode' => 'Cod de Alăturare',
			'activitiesView.joinCodeHint' => 'Alții se pot alătura acestei operațiuni folosind acest cod',
			'activitiesView.joinCodeNotSynced' => 'Nesincronizat încă',
			'activitiesView.joinCodeWaiting' => 'Codul apare după ce acest dispozitiv se sincronizează.',
			'activitiesView.newJoinCode' => 'Cod Nou',
			'activitiesView.copyJoinCode' => 'Copiază codul',
			'activitiesView.copiedJoinCode' => 'Codul de alăturare a fost copiat',
			'activitiesView.sharingAutoAdmit' => 'Acceptă toate cererile noi ca „observator”',
			'activitiesView.sharingAutoAdmitOn' => 'Oricine are codul de alăturare este adăugat ca „observator”, fără confirmare',
			'activitiesView.sharingAutoAdmitOff' => 'Fiecare membru trebuie aprobat manual',
			'activitiesView.shareFailed' => 'Nu s-a putut partaja această operațiune',
			'activitiesView.sharingRequests' => 'Cereri',
			'activitiesView.sharingMembers' => 'Membri',
			'activitiesView.sharingRemoved' => 'Eliminați',
			'activitiesView.sharingDevice' => ({required Object id}) => 'Dispozitivul #${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'Dispozitivul #${id} - ${name}',
			'activitiesView.sharingViewer' => 'Observator',
			'activitiesView.sharingLogger' => 'Logger',
			'activitiesView.sharingEditor' => 'Editor',
			'activitiesView.sharingManager' => 'Manager',
			'activitiesView.sharingDecline' => 'Refuză',
			'activitiesView.sharingRemove' => 'Elimină',
			'activitiesView.sharingLetBackIn' => 'Primește înapoi',
			'activitiesView.sharingRefusedTitle' => 'Membru neschimbat',
			'activitiesView.sharingRefusedText' => 'O altă decizie despre acest membru a fost luată înainte.',
			'activitiesView.archive' => 'Arhivează',
			'activitiesView.deleteOperation' => 'Șterge Operațiune',
			'activitiesView.undeleteOperation' => 'Restaurează Operațiune',
			'activitiesView.alreadySelected' => 'Deja selectată',
			'activitiesView.selected' => 'Selectată',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} din ${count}',
			'activitiesView.previousPick' => 'Potrivirea anterioară',
			'activitiesView.nextPick' => 'Potrivirea următoare',
			'activitiesView.retiredReference' => 'Retrasă',
			'activitiesView.enableExtension' => ({required Object name}) => 'Activează ${name}',
			'activitiesView.enableExtensionHint' => 'Această extensie se potrivește căutării tale, dar nu este activată acum',
			'activitiesView.enableExtensionForRefHint' => 'Această extensie gestionează una dintre referințele acestei operațiuni, dar nu este activată acum',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} nu rulează',
			'activitiesView.extensionNotRunningHint' => 'Această extensie a fost dezactivată, deschide Setări Extensii pentru mai multe informații',
			'activitiesView.installExtension' => ({required Object name}) => 'Instalează ${name}',
			'activitiesView.installExtensionHint' => 'Această extensie se potrivește căutării tale, dar nu este instalată',
			'activitiesView.onlyCatalogMatches' => 'Nicio potrivire\nUnele extensii din catalog ar putea avea rezultate.\nInstalează-le din Tipuri de Activitate de mai jos.',
			'activitiesView.setupUnavailable' => 'Nu s-a putut încărca configurarea acestei activități — încearcă din nou din Gestionează',
			'activitiesView.controlsUnavailableTitle' => 'Controalele activității nu sunt disponibile',
			'activitiesView.controlsUnavailableReason' => 'Referințele tale sunt în siguranță, dar editarea lor nu este disponibilă acum.',
			'activitiesView.controlsUnavailableRetry' => 'Reîncearcă',
			'activitiesView.onlyDisabledMatches' => 'Nicio potrivire\nUnele extensii disponibile ar putea avea rezultate.\nActivează-le din Tipuri de Activitate de mai jos.',
			'activitiesView.onlyNotRunningMatches' => 'Nicio potrivire\nUnele extensii care ar putea avea rezultate nu rulează.\nVezi Tipuri de Activitate mai jos.',
			'activitiesView.mapToggle' => 'Hartă',
			'activitiesView.searchToggle' => 'Căutare',
			'activitiesView.addToOperation' => 'Adaugă la Operațiune',
			'activitiesView.addToOperationShort' => 'Adaugă la Op.',
			'activitiesView.mapEmptyState' => 'Niciun rezultat de afișat pe hartă',
			'activitiesView.mapEmptyStateHint' => 'Revino la listă sau caută altceva',
			'activitiesView.integrations' => 'Integrări',
			'loggingControls.timeUtc' => 'Ora (UTC)',
			'loggingControls.timeInvalid' => 'Nu este o oră: scrie-o ca 0802 sau 08:02',
			'loggingControls.dateInvalid' => 'Nu este o dată: scrie-o ca 2026-12-12 sau 20261212',
			'loggingControls.date' => 'Dată',
			'loggingControls.now' => 'Acum',
			'loggingControls.manualTimeSettings' => 'Oră Manuală',
			'loggingControls.manualTimeIncrement' => 'Increment per QSO',
			'loggingControls.manualTimeIncrementNone' => 'Niciunul',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} minut', few: '${count} minute', other: '${count} de minute', ), 
			'loggingControls.frequency' => 'Frecvență',
			'loggingControls.mode' => 'Mod',
			'loggingControls.theirCall' => 'Interlocutor',
			'loggingControls.noteField' => 'Notiță',
			'loggingControls.todoField' => 'De făcut',
			'loggingControls.sent' => 'Trimis',
			'loggingControls.rcvd' => 'Primit',
			'loggingControls.more' => 'Mai multe',
			'loggingControls.revert' => 'Anulează',
			'loggingControls.undoDelete' => 'Anulează ștergerea',
			'loggingControls.restore' => 'Restaurează',
			'loggingControls.wipe' => 'Șterge',
			'loggingControls.undo' => 'Undo',
			'loggingControls.pendingDeleteTapWarning' => 'Atinge coșul încă o dată pentru a șterge acest QSO',
			'loggingControls.pendingDeleteClickWarning' => 'Dă clic pe coș încă o dată pentru a șterge acest QSO',
			'loggingControls.deletedQsoWarning' => 'QSO-ul a fost șters',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'Atinge coșul încă o dată pentru a șterge acest ${kind}',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'Dă clic pe coș încă o dată pentru a șterge acest ${kind}',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => '${kind} șters',
			'loggingControls.timeControl' => 'Ora',
			'loggingControls.radioControl' => 'Radio',
			'loggingControls.powerControl' => 'Putere',
			'loggingControls.notesControl' => 'Notițe',
			'loggingControls.operatorControl' => 'Operator',
			'loggingControls.operatorField' => 'Operator',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} indicativ', few: '${count} indicative', other: '${count} de indicative', ), 
			'loggingControls.editStationCalls' => 'Editează lista',
			'loggingControls.stationCallsTitle' => 'Indicativele Stației',
			'loggingControls.stationCallsHint' => 'Indicativele adăugate aici contează de la următorul contact. Un indicativ eliminat de aici păstrează contactele deja logate sub el.',
			'loggingControls.stationCallsAdd' => 'Adaugă un indicativ',
			'loggingControls.stationCallsAddButton' => 'Adaugă',
			'loggingControls.stationCallsRemove' => ({required Object call}) => 'Elimină ${call}',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'Nu s-au putut schimba indicativele operatorului sau ale stației: ${error}',
			'loggingControls.power' => 'Putere',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'Controale de Logare',
			'loggingControls.spottingControl' => 'Spotare',
			'loggingControls.spottingSelfControl' => 'Auto-spotare',
			'loggingControls.spotSelfAt' => ({required Object freq}) => 'Auto-spotare la ${freq}',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => 'Spot ${call} la ${freq}',
			'loggingControls.spotTooLate' => ({required Object call}) => 'Prea târziu pentru a spota ${call}',
			'loggingControls.spotNoFreq' => 'Mai întâi setează o frecvență pentru spotare',
			'loggingControls.selfSpotDisabled' => 'Auto-spotare dezactivată',
			'loggingControls.spotComment' => 'Comentariu',
			'loggingControls.spottingAutoControl' => 'Auto-respotare',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => 'Respotare la fiecare ${minutes} min',
			'loggingControls.spotAutoNext' => ({required Object time}) => 'Auto în ${time}. Oprești?',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => 'Auto în ${minutes}m',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => 'Auto în ${seconds}s',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => 'Auto în ${seconds}',
			'loggingControls.spotAutoNotStarted' => 'Auto-respotarea nu a pornit: spotul nu a trecut',
			'loggingControls.spotAutoMoved' => 'Auto-respotarea nu a pornit: frecvența s-a schimbat în timpul spotării',
			'loggingControls.spotAutoStopped' => 'Auto-respotare oprită',
			'loggingControls.spotAutoLeftFreq' => 'Auto-respotare oprită: frecvența s-a schimbat',
			'loggingControls.spotAutoNoFreq' => 'Auto-respotare oprită: radioul nu raportează nicio frecvență',
			'loggingControls.spotBusy' => 'Un alt spot este încă în curs de trimitere',
			'loggingControls.bandOrFreqRequired' => 'Setează o frecvență sau o bandă înainte de logare',
			'loggingControls.modeRequired' => 'Alege un mod înainte de logare',
			'loggingControls.localSpotNeedsFrequency' => 'Un spot local are nevoie de o frecvență',
			'loggingControls.localSpotNeedsLiveTime' => 'Spoturile locale se fac doar la ora curentă',
			'loggingControls.localSpotsOff' => 'Spoturile locale sunt dezactivate în Setări › Spotare',
			'loggingControls.incompleteExchange' => ({required Object fields}) => 'Completează ${fields} sau pune un ? unde n-ai recepționat',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => 'Completează ${fields} sau pune un ? unde n-ai recepționat. Shift+Enter îl loghează așa cum este',
			'loggingControls.missingBand' => 'Fără Bandă',
			'loggingControls.missingMode' => 'Fără Mod',
			'loggingControls.saveFailed' => ({required Object error}) => 'Nu s-a putut salva: ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => 'Nu s-a putut șterge: ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call} nelogat. ${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call} nelogat',
			'loggingControls.slideNoCall' => 'Spot nelogat: nu are indicativ',
			'loggingControls.slideEditOpen' => 'Un contact este deschis pentru editare',
			'loggingControls.slideEntryInProgress' => 'Panoul de logare are o introducere în curs',
			'loggingControls.info.noQsos' => 'Niciun QSO încă… hai să operăm!',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSO-uri',
			'loggingControls.info.qsosInTime' => ({required Object count, required Object time}) => '${count} în ${time}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/h',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} în pauză, ${active} activ)',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/zi',
			'loggingControls.info.sinceLast' => ({required Object time}) => '${time} de la ultimul',
			'loggingControls.info.ratePer10' => ({required Object rate}) => '${rate} Q/h pentru ultimele 10',
			'loggingControls.info.ratePer100' => ({required Object rate}) => '${rate} Q/h pentru ultimele 100',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '${distance} până la',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) până la',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) până la',
			'loggingControls.info.distanceAway' => ({required Object distance}) => 'la ${distance} depărtare',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => 'la ${distance} (${bearing}°) depărtare',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => 'la ${distance} (${bearing}° / ${reverse}°) depărtare',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer}: ${notice}',
			'loggingControls.info.noticeDupe' => 'Duplicat!',
			'loggingControls.info.noticeNewBand' => 'Bandă Nouă',
			'loggingControls.info.noticeNewMode' => 'Mod Nou',
			'loggingControls.info.noticeNewDXCC' => 'DXCC Nou',
			'loggingControls.info.noticeNewState' => 'Stat Nou',
			'loggingControls.info.noticeNewProvince' => 'Provincie Nouă',
			'loggingControls.info.noticeNewDay' => 'Zi Nouă',
			'loggingControls.info.noticeNewRef' => 'Ref. Nouă',
			'loggingControls.info.noticeNewMult' => 'Mult Nou',
			'loggingControls.info.noticeNewZone' => 'Zonă Nouă',
			'loggingControls.info.noticeInvalidMode' => 'Mod Greșit',
			'loggingControls.info.noticeInvalidBand' => 'Bandă Greșită',
			'loggingControls.info.noticeInvalidCategory' => 'Nu se Poate Lucra',
			'loggingControls.info.noticeOverTime' => 'Timp Expirat',
			'loggingControls.info.noticeWorkedBefore' => 'Lucrat Anterior',
			'loggingControls.info.noticeNewPark' => 'Parc Nou',
			'loggingControls.info.noticeNewSection' => 'Secțiune Nouă',
			'loggingControls.info.noticeBonusStation' => 'Stație Bonus!',
			'loggingControls.info.noticeMissingExchange' => 'Fără Schimb',
			'loggingControls.info.noticeInvalidExchange' => 'Schimb Greșit',
			'loggingControls.info.noticeUnknownEvent' => 'Eveniment Necunoscut',
			'loggingControls.info.noticeIncompleteCall' => 'Indicativ Incomplet — Nepunctat',
			'loggingControls.info.noticeOurGrid' => 'Setează Grila Noastră',
			'loggingControls.info.noticeRareCounty' => 'Județ Rar!',
			'loggingControls.info.noticeOurLocation' => 'Setează Județul Nostru',
			'loggingControls.info.noticeShortGrid' => 'Grila este prea scurtă',
			'formChrome.untitled' => '(fără titlu)',
			'formChrome.showMore' => 'Afișează mai multe',
			'formChrome.showAll' => 'Afișează tot',
			'formChrome.showFewer' => 'Afișează mai puține',
			'formChrome.defaults' => 'Setări implicite',
			'formChrome.search' => 'Căutare',
			'formChrome.clear' => 'Șterge',
			'formChrome.openPage' => 'Deschide pagina',
			'formChrome.connected' => 'Conectat',
			'formChrome.notConnected' => 'Neconectat',
			'formChrome.manage' => 'Gestionează',
			'formChrome.connect' => 'Conectează',
			'formChrome.formTitle' => 'Formular',
			'formChrome.addItem' => ({required Object label}) => 'Adaugă ${label}',
			'formChrome.editItem' => ({required Object label}) => 'Editează ${label}',
			'formChrome.multiselectStatus' => ({required Object shown, required Object total, required Object selected}) => 'Se afișează ${shown} din ${total} (${selected} selectate)',
			'formChrome.validationError' => ({required Object error}) => 'Eroare de validare: ${error}',
			'formChrome.transformationError' => ({required Object error}) => 'Eroare de transformare: ${error}',
			'formChrome.notANumber' => 'Nu este un număr',
			'formChrome.actionError' => ({required Object error}) => 'Eroare: ${error}',
			'formChrome.removeItem' => 'Șterge',
			'formChrome.deleteItemTitle' => ({required Object name}) => 'Ștergi ${name}?',
			'formChrome.storageUnavailable' => 'Date de acces indisponibile',
			'formChrome.notSaved' => 'Nesalvat: această modificare nu a putut fi stocată',
			'qsoEditForm.title' => 'Editează QSO',
			'qsoEditForm.operatorCall' => 'Operator',
			'qsoEditForm.position' => 'Poziție',
			'qsoEditForm.ourGrid' => 'Grila noastră',
			'qsoEditForm.theirName' => 'Nume',
			'qsoEditForm.theirGrid' => 'Grilă',
			'qsoEditForm.theirState' => 'Stat',
			'qsoEditForm.band' => 'Bandă',
			'qsoEditForm.notes' => 'Notițe',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => 'Informațiile interlocutorului',
			'qsoEditForm.sectionOur' => 'Informațiile noastre',
			'qsoEditForm.sectionNotes' => 'Notițe',
			'qsoEditForm.theirCity' => 'Oraș',
			'qsoEditForm.theirCounty' => 'Județ',
			'qsoEditForm.theirEntity' => 'Entitate',
			'qsoEditForm.theirCqZone' => 'Zona CQ',
			'qsoEditForm.theirItuZone' => 'Zona ITU',
			'qsoEditForm.theirArrlSection' => 'Secțiune ARRL',
			'qsoEditForm.theirLat' => 'Latitudine',
			'qsoEditForm.theirLon' => 'Longitudine',
			'qsoEditForm.theirPower' => 'Puterea lor',
			'qsoList.empty' => 'Niciun QSO încă — lucrează pe cineva!',
			'qsoList.bandOrModeWarning' => 'Te rugăm să verifici dacă banda și modul sunt corecte',
			'qsoList.today' => 'Astăzi',
			'qsoList.yesterday' => 'Ieri',
			'qsoList.tomorrow' => 'Mâine',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'Caută în Jurnal (${shortcut})',
			'qsoList.find.menuItemNoShortcut' => 'Caută în Jurnal',
			'qsoList.find.hint' => 'Număr QSO sau indicativ',
			'qsoList.find.noMatches' => 'Nicio potrivire',
			'qsoList.find.noOperationQsos' => 'Niciun QSO în această operațiune',
			'qsoList.find.noPeriodQsos' => 'Niciun QSO în această perioadă',
			'qsoList.find.outsideQsosOne' => '1 QSO în afara acestei operațiuni',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => '${count} QSO-uri în afara acestei operațiuni',
			'qsoList.find.pastQsosOne' => '1 QSO anterior',
			'qsoList.find.pastQsosOther' => ({required Object count}) => '${count} QSO-uri anterioare',
			'loggingPanel.stats' => 'Statistici Operațiune',
			'loggingPanel.scoring' => 'Punctaj',
			'loggingPanel.duplicates' => 'Duplicate',
			'fyi.swrAlert' => ({required Object swr}) => 'SWR mare ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'SWR ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => 'Respotare în ${seconds} s',
			'fyi.spottedBy' => ({required Object spotter}) => 'Spotat de ${spotter}',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => 'Spotat de ${spotter} pe ${freq}',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => 'Arată Imaginea',
			'callInfo.loadPhotoFrom' => ({required Object host}) => 'Încarcă fotografia de pe ${host}',
			'callInfo.imageUnavailable' => 'Fotografie indisponibilă',
			'callInfo.photo' => 'Fotografie',
			'callInfo.notes' => 'Notițe',
			'callInfo.distanceTo' => ({required Object distance}) => '${distance} până la',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) până la',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) până la',
			'callInfo.distanceAway' => ({required Object distance}) => 'la ${distance} depărtare',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => 'la ${distance} (${bearing}°) depărtare',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => 'la ${distance} (${bearing}° / ${reverse}°) depărtare',
			'callInfo.awayPortable' => 'Portabil',
			'callInfo.awayMobile' => 'Mobil',
			'callInfo.awayMaritimeMobile' => 'Mobil Maritim',
			'callInfo.awayAeronauticalMobile' => 'Mobil Aeronautic',
			'callInfo.awayParachuteMobile' => 'Mobil pe Parașută',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place} (${away})',
			'callInfo.thisOpCountOne' => '1 QSO în această operațiune',
			'callInfo.thisOpCountOther' => ({required Object count}) => '${count} QSO-uri în această operațiune',
			'callInfo.otherOpsCountOne' => '1 QSO în alte operațiuni',
			'callInfo.otherOpsCountOther' => ({required Object count}) => '${count} QSO-uri în alte operațiuni',
			'callInfo.andMore' => ({required Object count}) => '… și încă ${count}',
			'callInfo.withCall' => ({required Object call}) => 'cu ${call}',
			'callInfo.fromOperation' => ({required Object where}) => 'din ${where}',
			'callInfo.history.last7days' => ({required Object n}) => '${n} în ultimele 7 zile',
			'callInfo.history.today' => ({required Object n}) => '${n} astăzi',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO', few: '${n} QSO-uri', other: '${n} de QSO-uri', ), 
			'settings.title' => 'Setări',
			'settings.language' => 'Limbă',
			'settings.languageSystem' => ({required Object language}) => 'Urmează setările sistemului (${language})',
			'settings.theme.title' => 'Mod Temă',
			'settings.theme.system' => 'Urmează setările sistemului',
			'settings.theme.light' => 'Luminos',
			'settings.theme.dark' => 'Întunecat',
			'settings.themeDescription.system' => 'Se urmează setările sistemului',
			'settings.themeDescription.light' => 'Întotdeauna în Mod Luminos',
			'settings.themeDescription.dark' => 'Întotdeauna în Mod Întunecat',
			'settings.fontScale' => 'Scară Fonturi',
			'settings.fontScaleOpts.smallestMinusMinus' => 'Cele mai mici--',
			'settings.fontScaleOpts.smallestMinus' => 'Cele mai mici-',
			'settings.fontScaleOpts.smallest' => 'Cele mai mici',
			'settings.fontScaleOpts.smaller' => 'Mai mici',
			'settings.fontScaleOpts.normal' => 'Normale',
			'settings.fontScaleOpts.larger' => 'Mai mari',
			'settings.fontScaleOpts.largest' => 'Cele mai mari',
			'settings.fontScaleOpts.largestPlus' => 'Cele mai mari+',
			'settings.fontScaleOpts.largestPlusPlus' => 'Cele mai mari++',
			'settings.keepDeviceAwake.title' => 'Păstrează Dispozitivul Treaz',
			'settings.keepDeviceAwake.descriptionOn' => 'Dispozitivul rămâne treaz cât timp ești în ecranul de logare sau rulează o sincronizare',
			'settings.keepDeviceAwake.descriptionOff' => 'Dispozitivul intră în repaus ca de obicei',
			'settings.layoutDensity' => 'Densitatea Aspectului',
			'settings.layoutDensityOpts.auto' => 'Automat',
			'settings.layoutDensityOpts.densest' => 'Cel mai dens',
			'settings.layoutDensityOpts.dense' => 'Dens',
			'settings.layoutDensityOpts.normal' => 'Normal',
			'settings.layoutDensityOpts.sparse' => 'Aerisit',
			'settings.layoutDensityOpts.sparsest' => 'Cel mai aerisit',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'fereastra este prea joasă, se folosește ${effective}',
			'settings.layoutDensityAtLimit' => 'la limită',
			'settings.distanceUnits' => 'Unități de Distanță',
			'settings.distanceUnitsOpts.kilometers' => 'Kilometri',
			'settings.distanceUnitsOpts.miles' => 'Mile',
			'settings.userInterface' => 'Interfață Utilizator',
			'settings.logging.title' => 'Logare',
			'settings.logging.leftieMode.title' => 'Mod pentru stângaci',
			'settings.logging.leftieMode.descriptionOn' => 'Se folosește aspectul pentru stângaci',
			'settings.logging.leftieMode.descriptionOff' => 'Se folosește aspectul pentru dreptaci',
			'settings.logging.countryFlags.title' => 'Steaguri Țări',
			'settings.logging.countryFlags.dx' => 'Afișează doar pentru contactele DX',
			'settings.logging.countryFlags.all' => 'Afișează steaguri pentru toate contactele',
			'settings.logging.countryFlags.none' => 'Nu afișa niciun steag',
			'settings.logging.countryFlagsDescription.dx' => 'Se afișează steaguri doar pentru contactele DX',
			'settings.logging.countryFlagsDescription.all' => 'Se afișează steaguri pentru toate contactele',
			'settings.logging.countryFlagsDescription.none' => 'Nu se afișează niciun steag',
			'settings.logging.suggestDefaultOperator.title' => 'Sugerează Operatorul',
			'settings.logging.suggestDefaultOperator.descriptionOn' => 'Se oferă indicativul tău ca operator când o operațiune rulează sub alt indicativ de stație',
			'settings.logging.suggestDefaultOperator.descriptionOff' => 'Operatorul rămâne gol dacă nu îl completezi',
			'settings.logging.showBearing.title' => 'Afișează Azimutul',
			'settings.logging.showBearing.descriptionOn' => 'Se afișează azimutul estimat către stație',
			'settings.logging.showBearing.descriptionOff' => 'Nu se afișează informații despre azimut',
			'settings.logging.showReverseBearing.title' => 'Afișează și azimutul invers',
			'settings.logging.showReverseBearing.descriptionOn' => 'Se afișează și azimutul de la stație, ca „45° / 225°”',
			'settings.logging.showReverseBearing.descriptionOff' => 'Se afișează doar azimutul către stație',
			'settings.logging.swapLoggingFields.title' => 'Inversează câmpurile de logare',
			'settings.logging.swapLoggingFields.oursFirst' => 'Ale noastre întâi',
			'settings.logging.swapLoggingFields.theirsFirst' => 'Ale lor întâi',
			'settings.logging.swapLoggingFields.byStyle' => 'După Run / S&P',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => 'Se afișează mereu întâi câmpurile noastre',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => 'Se afișează mereu întâi câmpurile lor',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => 'Se afișează întâi câmpurile lor cât timp faci S&P',
			'settings.logging.trackOpStyle.title' => 'Urmărește stilurile de operare run / S&P',
			'settings.logging.trackOpStyle.never' => 'Niciodată',
			'settings.logging.trackOpStyle.keyer' => 'Când folosești un keyer',
			'settings.logging.trackOpStyle.always' => 'Întotdeauna',
			'settings.logging.trackOpStyleDescription.never' => 'Nu se urmărește dacă faci run sau S&P',
			'settings.logging.trackOpStyleDescription.keyer' => 'Se urmărește după ce transmiți un mesaj sau alegi singur Run ori S&P, într-o operațiune',
			'settings.logging.trackOpStyleDescription.always' => 'Se urmărește dacă faci run sau S&P și se înregistrează la fiecare contact',
			'settings.logging.alwaysShowStyle.title' => 'Afișează mereu indicatorul Run/S&P',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'Se afișează în run sau S&P',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'Se afișează doar în run',
			'settings.logging.autoAdvanceFields.title' => 'Avans Automat între Câmpuri',
			'settings.logging.autoAdvanceFields.description' => 'Trece automat mai departe când valoarea completă e introdusă, doar la unele câmpuri (marcate cu *)',
			'settings.logging.defaultReport.title' => 'Raport implicit — Fonie',
			'settings.logging.defaultReport.description' => 'Folosit când Trimis sau Primit rămâne gol în SSB, FM sau AM',
			'settings.logging.defaultReportCW.title' => 'Raport implicit — CW și moduri digitale',
			'settings.logging.defaultReportCW.description' => 'Folosit când Trimis sau Primit rămâne gol în CW, RTTY și alte moduri digitale',
			'settings.logging.invalidReport' => ({required Object example}) => 'Raport incomplet: introdu-l în cifre, de ex. ${example}',
			'settings.logging.defaultReportFT8.title' => 'Raport implicit — FT8 și moduri pentru semnale slabe',
			'settings.logging.defaultReportFT8.description' => 'Folosit când Trimis sau Primit rămâne gol în FT8, FT4, JS8, Q65 și modurile JT',
			'settings.logging.numbersRow.title' => 'Rând Numere',
			'settings.logging.numbersRow.description' => 'Afișează un rând de taste numerice deasupra tastaturii în timpul logării',
			'settings.logging.numbersRowExtra.title' => 'Tasta bară oblică și punct',
			'settings.logging.numbersRowExtra.description' => 'Adaugă o tastă contextuală: „/” pentru indicative, „.” pentru numere',
			'settings.logging.numbersRowVibrate.title' => 'Vibrează la apăsarea tastelor',
			'settings.logging.numbersRowVibrate.description' => 'Răspuns haptic când atingi o tastă numerică',
			'settings.logging.bands' => 'Benzi Preferate',
			'settings.logging.modes' => 'Moduri Preferate',
			'settings.catServer.title' => 'Server CAT',
			'settings.catServer.description' => 'Permite altor aplicații (WSJT-X, programe de logare etc.) să controleze radioul prin Ham2K Power Logger.',
			'settings.catServer.protocol' => 'Protocol',
			'settings.catServer.protocolOpts.off' => 'Dezactivat',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'Port',
			'settings.catServer.openAccess' => 'Acces deschis',
			'settings.catServer.openAccessOn' => 'Orice calculator din rețeaua locală se poate conecta.',
			'settings.catServer.openAccessOff' => 'Doar aplicațiile de pe acest calculator se pot conecta.',
			'settings.catServer.allowTransmit' => 'Permite aplicațiilor să emită',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'Aplicațiile pot trece radioul în emisie prin PTT, cel mult ${minutes} minute odată.',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'Aplicațiile de pe orice calculator din rețeaua locală pot trece radioul în emisie prin PTT, cel mult ${minutes} minute odată.',
			'settings.catServer.allowTransmitOff' => 'Aplicațiile nu pot trece radioul în emisie. Folosește VOX sau propria lor configurare PTT.',
			'settings.catServer.allowTransmitUnsupported' => 'Radioul de pe VFO-ul principal nu poate fi trecut în emisie din Ham2K Power Logger, deci aplicațiile nu pot emite prin el.',
			'settings.catServer.off' => 'Oprit.',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}, se pornește…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol} pe portul ${port}. Clienți conectați: ${clients}.',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol} pe portul ${port}, dar niciun radio nu este conectat pe VFO-ul principal.',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol} nu poate asculta pe portul ${port}: ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol} nu poate asculta pe portul ${port}: un alt program îl folosește, adesea chiar ${protocol}. Închide acel program sau alege alt port.',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol} nu poate asculta pe portul ${port}: acest calculator nu permite. Alege un port peste 1024.',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol} a oprit ascultarea pe portul ${port}. Se reîncearcă…',
			'settings.cluster.title' => 'DX Cluster',
			'settings.cluster.description' => 'Serverul către care extensiile trimit spoturi și de la care le citesc, autentificate ca operator.',
			'settings.cluster.connect' => 'Conectează-te la cluster',
			'settings.cluster.connectOn' => 'Extensiile se conectează la cluster când au nevoie',
			'settings.cluster.connectOff' => 'Nimic nu se conectează la cluster',
			'settings.cluster.nodeFilters' => 'Setează filtre pe cluster',
			'settings.cluster.nodeFiltersOn' => 'Extensiile restrâng ce îți trimite clusterul, și pentru celelalte programe de cluster ale tale',
			'settings.cluster.nodeFiltersOff' => 'Clusterul trimite tot ce lasă să treacă filtrele sale pentru indicativul tău',
			'settings.cluster.console' => 'Afișează Consola',
			'settings.cluster.consoleDescription' => 'Ce trimite clusterul și un loc unde poți tasta comenzi',
			'settings.cluster.consoleTitle' => 'Consolă Cluster',
			'settings.cluster.consoleConnect' => 'Conectează',
			'settings.cluster.consoleDisconnect' => 'Deconectează',
			'settings.cluster.consoleCommand' => 'Comandă',
			'settings.cluster.consoleEmpty' => 'Nimic încă. Conectează-te sau așteaptă ca o extensie să folosească clusterul.',
			'settings.cluster.consoleRetry' => ({required Object command}) => 'Se trimite din nou: ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => 'Netrimis: ${command} (${reason})',
			'settings.cluster.server' => 'Server Cluster',
			'settings.cluster.selectServer' => 'Selectează Serverul',
			'settings.cluster.serverOther' => 'Altul',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'Niciun server introdus încă, așa că spoturile merg la ${node}',
			'settings.cluster.customHost' => 'Server',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'Port',
			'settings.cluster.password' => 'Parolă',
			'settings.cluster.passwordDescription' => 'Doar dacă este necesară',
			'settings.cluster.passwordStored' => ({required Object node}) => 'Parolă salvată pentru ${node}',
			'settings.cluster.scrollback' => 'Linii păstrate',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} linii',
			'settings.cluster.connection' => 'Conexiune',
			'settings.cluster.statusIdle' => 'Neconectat. Se conectează când o extensie are nevoie. Atinge pentru a testa.',
			'settings.cluster.statusConnecting' => ({required Object node}) => 'Se conectează la ${node}…',
			'settings.cluster.statusConnected' => ({required Object node, required Object call}) => 'Conectat la ${node} ca ${call}.',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => 'Nu s-a putut conecta la ${node}: ${reason}',
			'settings.cluster.statusUnsupported' => 'Nu este disponibil în versiunea web.',
			'settings.cluster.statusOff' => 'Oprit. Activează „Conectează-te la cluster” pentru a-l folosi.',
			'settings.cluster.errors.noCall' => 'niciun indicativ de operator pentru autentificare',
			'settings.cluster.errors.connectFailed' => 'nodul nu a putut fi accesat',
			'settings.cluster.errors.needsPassword' => 'nodul cere o parolă și niciuna nu este salvată',
			'settings.cluster.errors.loginFailed' => 'nodul nu a acceptat autentificarea',
			'settings.cluster.errors.disconnected' => 'nodul a închis conexiunea',
			'settings.cluster.errors.timeout' => 'nodul nu a răspuns',
			'settings.cluster.errors.off' => 'Setarea „Conectează-te la cluster” este dezactivată',
			'settings.spotting.title' => 'Spotare',
			'settings.spotting.respotInterval' => 'Auto-respotare la fiecare',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} min',
			'settings.spotting.autoRespotByDefault' => 'Auto-respotare implicită',
			'settings.spotting.autoRespotByDefaultOn' => 'Se activează auto-respotarea după postarea oricărui spot',
			'settings.spotting.autoRespotByDefaultOff' => 'Auto-respotarea se activează doar manual',
			'settings.spotting.pulseBeforeRespot' => 'Pulsează înaintea fiecărei auto-respotări',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => 'Butonul Spotare pulsează albastru în cele ${seconds} secunde dinaintea fiecărei respotări',
			'settings.spotting.pulseBeforeRespotOff' => 'Butonul nu pulsează înaintea unei auto-respotări',
			'settings.spotting.localSpots' => 'Activează spoturile locale',
			'settings.spotting.localSpotsDescription' => 'Indicativele pe care le auzi se salvează în lista de spoturi',
			'settings.spotting.destinations' => 'Destinații',
			'settings.spotting.destinationAll' => 'Toate spoturile',
			'settings.spotting.destinationQrvQrt' => 'Doar QRV și QRT',
			'settings.spotting.destinationExceptAuto' => 'Toate, cu excepția auto-respotărilor',
			'settings.spotting.destinationNone' => 'Nu trimite spoturi',
			'settings.radio.title' => 'Control CAT',
			'settings.radio.loggingAndCat' => 'Logare și CAT',
			'settings.radio.tuningSection' => 'Acord',
			'settings.radio.keyerSection' => 'Keyer',
			'settings.radio.servicesSection' => 'Servicii',
			'settings.radio.stationConfigurationSection' => 'Configurația Stației',
			'settings.radio.moreSettings' => 'Mai multe setări de configurare a stației',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'Controlează PTT-ul cu Tastatura',
			'settings.radio.pttKey.modes.off' => 'Nu',
			'settings.radio.pttKey.modes.toggle' => 'Comutare',
			'settings.radio.pttKey.modes.hold' => 'Ține apăsat',
			'settings.radio.pttKey.descriptions.off' => 'Tastatura nu trece radioul în emisie.',
			'settings.radio.pttKey.descriptions.toggle' => 'În modurile de fonie, tasta PTT trece radioul în emisie, iar o nouă apăsare îl readuce pe recepție. Revine singur pe recepție după un minut.',
			'settings.radio.pttKey.descriptions.hold' => 'În modurile de fonie, radioul emite cât timp tasta PTT este ținută apăsată, cel mult un minut.',
			'settings.radio.pttKey.key' => 'Tasta PTT',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => 'În emisie',
			'settings.radio.smartVfoSnap.title' => 'Rotunjire Inteligentă VFO',
			'settings.radio.smartVfoSnap.descriptionOn' => 'După ce oprești rotirea butonului, frecvența se rotunjește la un pas rezonabil. Doar în modurile de fonie.',
			'settings.radio.smartVfoSnap.descriptionOff' => 'Frecvența rămâne exact unde ai acordat-o.',
			'settings.radio.snapDebounce.title' => 'Rotunjire Inteligentă: Întârziere de stabilizare',
			'settings.radio.snapDebounce.description' => 'Cât timp trebuie să stea butonul nemișcat înainte ca frecvența să fie rotunjită. Mai scurt pare imediat; mai lung lasă loc unei mișcări lente.',
			'settings.radio.snapLongMove.title' => 'Rotunjire Inteligentă: Mișcare lungă',
			'settings.radio.snapLongMove.description' => 'La o mișcare de cel puțin atât, frecvența se rotunjește la un kHz întreg, oricât de încet ai terminat.',
			'settings.radio.snapMinMove.title' => 'Rotunjire Inteligentă: Cea mai mică mișcare',
			'settings.radio.snapMinMove.description' => 'La o mișcare mai mică decât atât, frecvența nu se rotunjește, așa că acordul fin rămâne neatins.',
			'settings.radio.snapMinSpeed.title' => 'Rotunjire Inteligentă: Cea mai lentă mișcare',
			'settings.radio.snapMinSpeed.description' => 'Dacă rotești butonul mai încet decât atât, frecvența nu se rotunjește, decât dacă a fost o mișcare lungă.',
			'settings.radio.enterSends.pillOff' => 'ESM Oprit',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Enter trimite mesaje',
			'settings.radio.enterSends.off' => 'Oprit',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Enter trimite mesaje: ${state}. Atinge pentru a schimba.',
			'settings.radio.keyerSpeed.title' => 'Viteza Keyer-ului',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'Mesaje Keyer CW',
			'settings.radio.cwMessages.notSupported' => 'Radioul curent nu suportă manipularea CW',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'Mesaj ${n}',
			'settings.radio.cwMessages.labelField' => 'Etichetă',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'Eticheta F${n}',
			'settings.radio.cwMessages.details' => 'Detalii',
			'settings.radio.cwMessages.empty' => '(gol)',
			'settings.radio.cwMessages.sets' => 'Set de Mesaje',
			'settings.radio.cwMessages.setDefault' => 'Implicit',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'Mesaje ESM',
			'settings.radio.cwMessages.setSaved' => 'Mesajele Mele',
			'settings.radio.cwMessages.setsTitle' => 'Seturi de Mesaje CW',
			'settings.radio.cwMessages.manageSets' => 'Gestionează Seturile CW…',
			'settings.radio.cwMessages.fileLabel' => 'Set de mesaje CW Ham2K',
			'settings.radio.cwMessages.fileStem' => 'Mesaje CW',
			'settings.radio.cwMessages.repeat' => 'Repetă Mesajul 1',
			'settings.radio.cwMessages.repeatShort' => 'Repetă M1',
			'settings.radio.cwMessages.cooldown' => 'Pauză înainte de repetare',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} secunde',
			'settings.radio.cwMessages.repeatWait' => 'Se repetă',
			'settings.radio.cwMessages.keyboard' => 'Tastează pentru a trimite',
			'settings.radio.cwMessages.keyboardField' => 'Tastează pentru a trimite',
			'settings.radio.cwMessages.help' => 'Ajutor',
			'settings.radio.cwMessages.helpTitle' => 'Scrierea Mesajelor CW',
			'settings.radio.cwMessages.helpIntro' => 'Mesajele pot folosi șabloane cu următoarele valori:',
			'settings.radio.cwMessages.helpOpCall' => 'Indicativul tău',
			'settings.radio.cwMessages.helpQsoCall' => 'Indicativul lor — într-o stivă //, indicativul care va fi logat',
			'settings.radio.cwMessages.helpQsoFullCall' => 'Indicativul lor, dacă este un indicativ valid; gol pentru unul parțial',
			'settings.radio.cwMessages.helpQsoPartial' => 'Un indicativ parțial; gol dacă există un indicativ complet valid',
			'settings.radio.cwMessages.helpQsoNextCall' => 'Într-o stivă //, indicativul care va fi selectat următorul pentru logare, dacă este un indicativ complet valid',
			'settings.radio.cwMessages.helpQsoNextPartial' => 'Într-o stivă //, următorul parțial după logarea contactului curent',
			'settings.radio.cwMessages.helpQsoName' => 'Prenumele lor, așa cum a fost tastat sau, altfel, din căutare',
			'settings.radio.cwMessages.helpQsoState' => 'Statul lor, așa cum a fost tastat sau, altfel, din căutare',
			'settings.radio.cwMessages.helpKeyerMsg' => 'Mesajul 1 așa cum ar fi trimis, în interiorul altui mesaj. Valabil pentru mesajele de la 1 la 8',
			'settings.radio.cwMessages.helpQsoRst' => 'Raportul pe care îl trimiți',
			'settings.radio.cwMessages.helpQsoSerial' => 'Numărul tău de serie, într-un concurs care trimite unul',
			'settings.radio.cwMessages.helpPad' => 'Completează cu zerouri până la atâtea cifre: 7 se trimite ca 007',
			'settings.radio.cwMessages.helpCut' => 'Cifre prescurtate, T pentru 0 și N pentru 9: 599 se trimite ca 5NN',
			'settings.radio.cwMessages.helpCutDigits' => 'Alege cifrele de prescurtat, între ghilimele — 0 este T, 1 este A, 5 este E, 9 este N',
			'settings.radio.cwMessages.helpFullExample' => 'Exemplu complet:',
			'settings.radio.cwMessages.helpExample' => 'Trimite W1AW 5NN TT7',
			'settings.radio.cwMessages.helpEsmIntro' => 'Cu Enter trimite mesaje activat, Enter transmite mesajele după tasta lor de funcție, ca în N1MM. Setul Mesaje ESM începe cu acestea:',
			'settings.radio.cwMessages.helpEsmCq' => 'În Run, Enter cu câmpul de indicativ gol cheamă CQ',
			'settings.radio.cwMessages.helpEsmExchange' => 'Schimbul tău: după indicativul lor în Run, după ce îți răspund în S&P',
			'settings.radio.cwMessages.helpEsmThanks' => 'Mulțumiri, după ce contactul a fost logat: qso este contactul așa cum a fost logat, next cel care urmează',
			'settings.radio.cwMessages.helpEsmMyCall' => 'În S&P, indicativul tău către stația căreia îi răspunzi',
			'settings.radio.cwMessages.helpEsmHisCall' => 'În Run, indicativul lor înaintea schimbului tău',
			'settings.radio.cwMessages.helpEsmAgain' => 'Cere din nou când nu s-a recepționat nimic din schimbul lor',
			'settings.radio.cwMessages.helpEsmStackThanks' => 'F3 sugerat pentru stive //: mulțumește, apoi cheamă următoarea stație din stivă și trimite schimbul tău sau cere înapoi un parțial (TU KR?); dacă nu mai rămâne nimic, doar TU',
			'settings.radio.keyerControl.label' => 'Keyer',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'Voce',
			'settings.radio.voiceMessages.title' => 'Mesaje Keyer de Fonie',
			'settings.radio.voiceMessages.notSupported' => 'Radioul curent nu suportă mesaje de fonie',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'Mesaj ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'Memorie vocală ${n}',
			'settings.radio.voiceMessages.labelField' => 'Etichetă',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'Eticheta memoriei vocale ${n}',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.voiceMessages.emptyOnRadio' => 'Goală',
			'settings.radio.voiceMessages.notMeasured' => 'Durată necunoscută',
			'settings.radio.voiceMessages.recordButton' => 'Înregistrează',
			'settings.radio.voiceMessages.stopButton' => 'Stop',
			'settings.radio.voiceMessages.repeat' => 'Repetă Mesajul 1',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => 'Note pentru ${model}:',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'Aceste memorii sunt în radioul de la ${device}. Numele și duratele lor aparțin acelui dispozitiv.',
			'settings.radio.voiceMessages.namedOnRadio' => 'Salvat în radio, unde îl văd și ceilalți clienți ai săi.',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => 'Așteaptă indicatorul [REC] pe radio, apoi ține apăsat butonul PTT și înregistrează mesajul. Încheie-l apăsând butonul STOP aici în aplicație înainte de a elibera PTT-ul, pentru a evita clicurile nedorite.',
			'settings.radio.voiceMessages.recordHelpFt891' => 'Așteaptă ca indicatorul [REC] să clipească de cel puțin patru ori, apoi ține apăsat butonul PTT și înregistrează mesajul. Încheie-l apăsând butonul STOP aici în aplicație înainte de a elibera PTT-ul, pentru a evita clicurile nedorite.',
			'settings.radio.voiceMessages.recordHelpK3' => 'Setează câștigul MIC pentru 5 bare ALC pe vârfurile vocii. Apasă REC (niciodată PTT), apoi M1–M4, vorbește și apasă REC pentru a opri. Ține apăsat REC pentru a comuta între cele două bănci ale radioului.',
			'settings.radio.voiceMessages.pill' => 'Voce',
			'settings.radio.voiceMessages.play' => ({required Object n}) => 'Redă memoria ${n}',
			'settings.radio.voiceMessages.stop' => 'Stop',
			'settings.radio.voiceMessages.record' => ({required Object n}) => 'Înregistrează memoria ${n}',
			'settings.radio.voiceMessages.stopRecording' => 'Oprește înregistrarea',
			'settings.radio.voiceMessages.playing' => 'Se redă…',
			'settings.radio.voiceMessages.recording' => 'Se înregistrează…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => 'Se înregistrează ${label}',
			'settings.radio.voiceMessages.doubtful' => 'A redat radioul mesajul? A raportat imediat că este inactiv.',
			'settings.radio.voiceMessages.recordOnRadio' => 'Memoriile trebuie înregistrate direct pe radio.',
			'settings.radio.voiceMessages.sets' => 'Set de Mesaje',
			'settings.radio.voiceMessages.soundFilesSet' => 'Fișiere audio de pe acest calculator',
			'settings.radio.voiceMessages.openFileButton' => 'Deschide Fișier',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => 'Ștergi ${name} și înregistrările sale? Această acțiune nu poate fi anulată.',
			'settings.radio.voiceMessages.setsTitle' => 'Seturi de Mesaje Vocale',
			'settings.radio.voiceMessages.manageSets' => 'Gestionează Seturile Vocale…',
			'settings.radio.voiceMessages.fileLabel' => 'Set de mesaje vocale Ham2K',
			'settings.radio.voiceMessages.fileStem' => 'Mesaje Vocale',
			'settings.radio.voiceMessages.output' => 'Trimite audio către',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => 'Trimite audio pentru Radioul ${radio} către',
			'settings.radio.voiceMessages.input' => 'Înregistrează de la',
			'settings.radio.voiceMessages.outputRadio' => 'Trimite către radio prin rețea',
			'settings.radio.voiceMessages.inputDefault' => 'Implicitul sistemului',
			'settings.radio.voiceMessages.pickDevice' => 'Alege un dispozitiv audio',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name} (neconectat)',
			'settings.radio.voiceMessages.lead' => 'Întârziere la trecerea în emisie',
			'settings.radio.voiceMessages.tail' => 'Întârziere la revenirea pe recepție',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => 'Ascultă',
			'settings.radio.voiceMessages.notRecorded' => 'Neînregistrat',
			'settings.radio.voiceMessages.unplayable' => 'Nu se poate reda acest fișier',
			'settings.radio.voiceMessages.problemNoOutput' => 'Alege dispozitivul audio care alimentează radioul înainte de a reda un mesaj.',
			'settings.radio.voiceMessages.problemOutputMissing' => 'Dispozitivul audio care alimentează radioul nu este conectat.',
			'settings.radio.voiceMessages.problemInputMissing' => 'Dispozitivul de înregistrare nu este conectat.',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'Dispozitivul audio nu a putut fi deschis.',
			'settings.radio.voiceMessages.problemNotRecorded' => 'Acel mesaj nu are încă nicio înregistrare.',
			'settings.radio.voiceMessages.problemRecordingSilent' => 'Dispozitivul de înregistrare nu a captat niciun sunet, așa că mesajul a rămas neschimbat. Verifică intrarea și dacă aplicația are permisiunea de a folosi microfonul.',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => 'Radioul nu preia acum audio de la aplicație. Are nevoie de o conexiune prin rețea la radio.',
			'settings.radio.voiceMessages.problemSourceRefused' => 'Radioul nu a comutat audio-ul de emisie pe aplicație, așa că mesajul s-a oprit. Setează radioul să emită audio-ul aplicației.',
			'settings.radio.voiceMessages.problemCannotKey' => 'Acest radio nu poate fi trecut în emisie prin CAT, deci calculatorul nu poate reda mesaje prin el.',
			'settings.radio.voiceMessages.problemUnplayable' => 'Fișierul acelui mesaj nu este un fișier audio pe care aplicația îl poate reda. Folosește un fișier WAV, FLAC sau MP3 sau înregistrează-l din nou.',
			'settings.radio.voiceMessages.problemRecordingFailed' => 'Înregistrarea s-a întrerupt, așa că mesajul a rămas neschimbat. Verifică dacă dispozitivul de înregistrare este încă conectat și dacă există spațiu pe disc.',
			'settings.radio.voiceMessages.problemFileFailed' => 'Înregistrarea nu a putut fi salvată în locul mesajului, așa că mesajul a rămas neschimbat.',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'Acel mesaj are nevoie de cuvinte pe care nu le-ai înregistrat: ${words}.',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'Șablonul acelui mesaj are o problemă: ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => 'Mesajele spuse cu cuvintele tale se redau într-o operațiune sau în Vânătoare, unde există un contact pentru care să fie spuse.',
			'settings.radio.voiceMessages.problemNothingSaid' => 'Acel mesaj nu spune nimic pentru acest contact.',
			'settings.radio.voiceMessages.templateField' => 'Spune cu cuvintele mele',
			'settings.radio.voiceMessages.templateHelp' => 'Lasă gol pentru a reda înregistrarea. Altfel, mesajul este spus cu cuvintele înregistrate de tine, completate pentru fiecare contact, folosind aceste valori:',
			'settings.radio.voiceMessages.help' => 'Ajutor',
			'settings.radio.voiceMessages.helpTitle' => 'Mesaje Spuse cu Cuvintele Tale',
			'settings.radio.voiceMessages.helpFullExample' => 'Un mesaj întreg:',
			'settings.radio.voiceMessages.helpExample' => 'Indicativul lor, raportul lor și înregistrarea ta cu „QSL?”',
			'settings.radio.voiceMessages.playOnRadio' => 'Redă pe Radio',
			'settings.radio.voiceMessages.templateHelpCall' => 'Indicativul lor',
			'settings.radio.voiceMessages.templateHelpReport' => 'Raportul pe care i-l dai',
			'settings.radio.voiceMessages.templateHelpMessage' => 'Înregistrarea mesajului 2, redată ca atare',
			'settings.radio.voiceMessages.voiced' => 'Spus cu cuvintele tale',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => 'Spune: ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => 'Neînregistrate încă: ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => 'Deschide o operațiune pentru a vedea ce va spune.',
			'settings.radio.voiceMessages.wordsDescription' => 'Folosește propria voce pentru indicative, numere și altele.',
			'settings.radio.voiceWords.title' => 'Înregistrări de Cuvinte',
			'settings.radio.voiceWords.callField' => 'Cuvinte pentru operator',
			'settings.radio.voiceWords.intro' => 'Înregistrează fiecare cuvânt sau număr de trei ori, legat și repede, așa cum îl spui într-un indicativ. Frazele mai lungi se înregistrează o singură dată. Înregistrează încă o citire, până la cinci, iar mesajele le combină, ca să nu sune niciodată la fel de două ori.',
			'settings.radio.voiceWords.recordAnother' => 'Înregistrează Încă Una',
			'settings.radio.voiceWords.reading' => ({required Object n}) => 'Înregistrarea ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => 'Prima repetare ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => 'Repetarea din mijloc ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => 'Ultima repetare ${n}',
			'settings.radio.voiceWords.deleteReading' => 'Șterge înregistrarea',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => 'Ștergi această înregistrare a cuvântului „${word}”?',
			'settings.radio.voiceWords.recordAll' => 'Înregistrează Tot',
			'settings.radio.voiceWords.deleteAll' => 'Șterge Tot',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => 'Ștergi toate înregistrările pentru ${call}?',
			'settings.radio.voiceWords.recordAllIntro' => 'Citește fiecare cum ai face-o în eter, apoi oprește. Fiecare cuvânt spus se redă separat: păstrează-l și treci la următorul sau înregistrează-l din nou.',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object missing, required Object total}) => 'Setul ${n}: ${missing} din ${total} încă de înregistrat',
			'settings.radio.voiceWords.recordAllDone' => 'Fiecare cuvânt are toate cele cinci înregistrări pentru fiecare repetare.',
			'settings.radio.voiceWords.reRecord' => 'Reînregistrează (Backspace)',
			'settings.radio.voiceWords.acceptNext' => 'Următorul (Spațiu)',
			'settings.radio.voiceWords.recordSpace' => 'Înregistrează (Spațiu)',
			'settings.radio.voiceWords.stopSpace' => 'Stop (Spațiu)',
			'settings.radio.voiceWords.skip' => 'Omite',
			'settings.radio.voiceWords.splitWordCount' => 'Nu s-au găsit toate cuvintele. Citește din nou, puțin mai clar.',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => 'Spune „${word} ${word} ${word}”, apoi apasă Stop.',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => 'Spune „${words}”, apoi apasă Stop.',
			'settings.radio.voiceWords.notRecorded' => 'Neînregistrat',
			'settings.radio.voiceWords.addPhrase' => 'Adaugă Frază',
			'settings.radio.voiceWords.phraseField' => 'Fraza, așa cum o scrii într-un mesaj',
			'settings.radio.voiceWords.deletePhrase' => 'Șterge fraza',
			'settings.radio.voiceWords.tryField' => 'Încearcă să spui',
			'settings.radio.voiceWords.pauseLetters' => 'Pauză între litere',
			'settings.radio.voiceWords.pauseWords' => 'Pauză între cuvinte',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => 'Viteză',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => 'Setări Avansate',
			'settings.radio.voiceWords.splitSilent' => 'Nu s-a auzit nimic în înregistrare.',
			'settings.radio.voiceWords.splitNotThreeTakes' => 'Nu s-au găsit trei repetări. Spune cuvântul de trei ori, legat, și încearcă din nou.',
			'settings.radio.voiceWords.splitLineCount' => 'Nu s-au găsit toate cuvintele în citire. Citește fiecare cuvânt de trei ori, cu o respirație între cuvinte.',
			'settings.radio.voiceWords.splitLinesTooClose' => 'Cuvintele nu au putut fi deosebite. Lasă o respirație mai lungă între cuvinte.',
			'settings.radio.avoidZeroBeat.title' => 'Evită Bătăile Zero pe Spoturi',
			'settings.radio.avoidZeroBeat.descriptionOn' => 'Cu un radio conectat, se acordă la câțiva Hz de un spot CW, ca nu toți cei care îi răspund să cheme pe aceeași notă.',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'Se acordă exact pe frecvența spotului.',
			'settings.radio.zeroBeatRange.title' => 'Bătăi Zero: Interval de evitare',
			'settings.radio.zeroBeatRange.description' => 'Cât de departe de frecvența spotului, de o parte sau de alta. Decalajul nu este niciodată aproape de zero — ar fi din nou bătăi zero.',
			'settings.help.title' => 'Ajutor și Resurse',
			'settings.help.description' => 'Comunitate și suport',
			'settings.help.forums' => 'Forumurile Ham2K',
			'settings.help.forumsDescription' => 'Găsește ajutor, oferă feedback, discută idei…',
			'settings.help.chat' => 'Chat Ham2K',
			'settings.help.chatDescription' => 'Serverul Discord pentru comunitatea noastră online',
			'settings.help.youtube' => 'Ham2K YouTube',
			'settings.help.youtubeDescription' => 'Videoclipuri și transmisii live',
			'settings.help.instagram' => 'Ham2K Instagram',
			'settings.help.instagramDescription' => 'Pentru că nu poți avea prea multe fotografii…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => 'Urmărește-ne pentru noutăți și actualizări',
			'settings.help.contact' => 'Contactează-ne',
			'settings.help.contactDescription' => 'help@ham2k.com — dar încearcă mai întâi Forumurile sau Chat-ul!',
			'settings.exports.title' => 'Exporturi și Importuri',
			'settings.exports.fileOptions' => 'Opțiuni de Export în Fișier',
			'settings.exports.services' => 'Servicii',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}: ${identity}',
			'settings.assistants.title' => 'Asistenți',
			'settings.assistants.on' => 'Se urmărește cât timp o operațiune este deschisă',
			'settings.assistants.off' => 'Oprit',
			'settings.assistants.connectedApps' => 'Aplicații Conectate',
			'settings.assistants.connectedAppsHint' => 'Aplicațiile agent de pe acest calculator, precum Claude sau Gemini, se pot conecta la Ham2K Power Logger prin comanda halo-mcp, cu aprobarea ta.',
			'settings.assistants.setupCommand' => 'Comanda halo-mcp',
			'settings.assistants.setupClaudeCode' => 'Adaugă în Claude Code',
			'settings.assistants.setupOtherApps' => 'Adaugă într-o altă aplicație agent',
			'settings.assistants.setupOtherAppsDescription' => 'Copiază intrarea mcpServers pe care o citesc Claude Desktop, Cursor, Gemini CLI și altele',
			'settings.assistants.setupCopied' => 'Copiat în clipboard',
			'settings.assistants.setupNoCommand' => 'Acest build al Ham2K Power Logger nu include comanda halo-mcp.',
			'settings.assistants.setupMoveApp' => 'Ham2K Power Logger rulează dintr-o locație temporară. Mută-l în dosarul Aplicații și deschide-l de acolo pentru a configura o aplicație agent.',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => 'Alt program ocupă portul ${port} sau sistemul îl rezervă, așa că aplicațiile agent nu se pot conecta.',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'Ham2K Power Logger nu a putut asculta pe portul ${port}, așa că aplicațiile agent nu se pot conecta. Încearcă în continuare.',
			'settings.assistants.appWatch' => 'Doar urmărire',
			'settings.assistants.appChange' => 'Urmărire și modificări',
			'settings.assistants.appRemove' => 'Elimină',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · conectată acum',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}, pornit de ${launcher}',
			'settings.agentLink.title' => ({required Object name}) => 'Permiți accesul pentru ${name}?',
			'settings.agentLink.body' => ({required Object name}) => '${name} cere să folosească Ham2K Power Logger.',
			'settings.agentLink.bodyLauncher' => ({required Object name, required Object launcher}) => '${name}, pornit de ${launcher}, cere să folosească Ham2K Power Logger.',
			'settings.agentLink.watch' => 'Urmărire',
			'settings.agentLink.watchDetail' => 'Citește operațiunile tale și QSO-urile lor, spoturile, radioul și echipamentul tău, observă ce faci în timp ce loghezi și afișează mesaje.',
			'settings.agentLink.change' => 'Modificări',
			'settings.agentLink.changeDetail' => 'Completează QSO-ul, marchează spoturi, controlează radioul și echipamentul și modifică setări și aspecte.',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name} nu mai așteaptă. Dacă îi permiți, intră data viitoare când se conectează.',
			'settings.agentLink.warning' => 'Permite doar o aplicație pe care ai pornit-o tu. Numele este cel declarat de aplicație, iar ce are voie să facă poți schimba sau elimina în Setări, la Aplicații Conectate.',
			'settings.agentLink.deny' => 'Nu Permite',
			'settings.agentLink.allow' => 'Permite',
			'settings.extensionSections.activities' => 'Activități',
			'settings.extensionSections.hunting' => 'Vânătoare',
			'settings.extensionSections.contests' => 'Concursuri',
			'settings.extensionSections.lookups' => 'Căutări',
			'settings.extensionSections.dashboard' => 'Tablou de Bord',
			'settings.map.title' => 'Hărți',
			'settings.map.style.title' => 'Stilul Hărții',
			'settings.map.showCallsigns.title' => 'Afișează Indicativele',
			'settings.map.showCallsigns.description' => 'Fiecare contact este o etichetă cu indicativul său, în culoarea benzii',
			'settings.map.showGrayline.title' => 'Afișează Linia Gri',
			'settings.map.showGrayline.description' => 'Umbrește partea de noapte a Pământului, cu crepusculul ca gradient',
			'settings.map.movement.title' => 'Mișcările Hărții',
			'settings.map.movement.zoomLine' => 'Zoom pe linia QSO-ului curent',
			'settings.map.movement.zoomLocation' => 'Zoom pe locația QSO-ului curent',
			'settings.map.movement.centerLine' => 'Centrează pe linia QSO-ului curent',
			'settings.map.movement.centerLocation' => 'Centrează pe locația QSO-ului curent',
			'settings.map.movement.none' => 'Nu schimba vederea hărții',
			'settings.map.framing.title' => 'Încadrarea Hărții',
			'settings.map.framing.allQsos' => 'Încadrează toate QSO-urile',
			'settings.map.framing.country' => 'Încadrează țara noastră',
			'settings.map.framing.continent' => 'Încadrează continentul nostru',
			'settings.map.framing.world' => 'Încadrează întreaga lume',
			'settings.map.framing.none' => 'Nu schimba vederea hărții',
			'settings.map.styleOpts.automatic' => 'Automat',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => 'Integrări',
			'settings.linkSenders.title' => 'Link-uri din Alte Aplicații',
			'settings.linkSenders.unknownSender' => 'Orice alte aplicații',
			'settings.linkSenders.allowed' => 'Permis',
			'settings.linkSenders.denied' => 'Refuzat',
			'settings.linkSenders.remove' => 'Elimină',
			'settings.privacy.title' => 'Confidențialitate',
			'settings.privacy.shareAppData.title' => 'Partajează datele de utilizare a aplicației',
			'settings.privacy.shareAppData.descriptionOn' => 'Se partajează date despre utilizare, configurare, blocări și performanță pentru a ne ajuta să îmbunătățim aplicația',
			'settings.privacy.shareAppData.descriptionOff' => 'Datele de utilizare ale aplicației rămân private.\nEchipa Ham2K nu va putea detecta blocări sau alte probleme.',
			'settings.privacy.shareOpData.title' => 'Partajează date despre operațiuni',
			'settings.privacy.shareOpData.descriptionOn' => 'Se partajează public și cu alți utilizatori unele date despre operațiuni',
			'settings.privacy.shareOpData.descriptionOff' => 'Datele despre operațiuni rămân private',
			'settings.privacy.privacyPolicy' => 'Politica de Confidențialitate',
			'settings.privacy.termsOfService' => 'Termeni și Condiții',
			'settings.operatorCall' => 'Indicativul Operatorului',
			'settings.sync.title' => 'Sincronizare în Cloud',
			'settings.sync.moreSettings' => 'Mai multe setări de sincronizare',
			'settings.sync.enable' => 'Activează Sincronizarea',
			'settings.sync.deviceKey' => 'Cheia Dispozitivului',
			'settings.peers.title' => 'Alte Dispozitive',
			'settings.peers.enable' => 'Conectează-te la alte dispozitive',
			'settings.peers.enableDescription' => 'Permite partajarea operațiunilor, logării, CAT și GPS cu alte dispozitive prin rețeaua locală',
			'settings.peers.bleEnable' => 'Conectează-te prin Bluetooth',
			'settings.peers.bleDescription' => 'Folosește Bluetooth LE pentru conectare chiar dacă nu există rețea locală',
			'settings.peers.thisDevice' => 'Acest Dispozitiv',
			'settings.peers.deviceName' => 'Nume',
			'settings.peers.deviceNameHint' => 'Cum este văzut acest dispozitiv de celelalte dispozitive',
			'settings.peers.pairedDevices' => 'Dispozitive Asociate',
			'settings.peers.noPairedDevices' => 'Niciun dispozitiv asociat încă. Activează această opțiune pe un alt dispozitiv din această rețea pentru a le asocia.',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'Nu se pot citi dispozitivele asociate: ${error}',
			'settings.peers.nearby' => 'În apropiere',
			'settings.peers.connected' => 'Conectat',
			'settings.peers.viaBluetooth' => 'prin Bluetooth',
			'settings.peers.connecting' => 'Se conectează…',
			'settings.peers.syncing' => 'Se sincronizează…',
			'settings.peers.waitingForThem' => 'Se așteaptă celălalt dispozitiv',
			'settings.peers.notConnected' => 'Neconectat',
			'settings.peers.wantsToPair' => 'vrea să partajeze această operațiune',
			'settings.peers.allow' => 'Permite',
			'settings.peers.link' => 'Asociază',
			'settings.peers.reject' => 'Respinge',
			'settings.peers.forget' => 'Uită',
			'settings.peers.forgetTitle' => ({required Object name}) => 'Uiți ${name}?',
			'settings.peers.forgetBody' => 'Nu se va mai sincroniza cu acest dispozitiv. Îl poți permite din nou mai târziu, iar contactele deja logate se păstrează.',
			'settings.peers.pairTitle' => ({required Object name}) => 'Asociere cu ${name}',
			'settings.peers.pairBody' => 'Acest dispozitiv este în rețeaua ta locală și vrea să se conecteze.',
			'settings.peers.pairBodyBle' => 'Acest dispozitiv este în apropiere și vrea să se conecteze prin Bluetooth LE.',
			'settings.peers.pairIdLabel' => 'ID Dispozitiv',
			'settings.peers.pairWarning' => 'Asociază doar dispozitive pe care le recunoști. Orice dispozitiv din această rețea poate trimite o cerere.',
			'settings.peers.pairWarningBle' => 'Asociază doar dispozitive pe care le recunoști. Orice dispozitiv din apropiere poate trimite o cerere.',
			'settings.peers.problem' => ({required Object error}) => 'Nu se poate accesa rețeaua locală: ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth: ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => 'Conectat la ${device}',
			'settings.peers.statusLost' => ({required Object device}) => 'S-a pierdut conexiunea cu ${device}',
			'settings.peers.statusLeft' => ({required Object device}) => '${device} a ieșit',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '1 contact de la ${device} nu a putut fi salvat aici. A fost omis ca restul jurnalului să se poată sincroniza.', few: '${formatted} contacte de la ${device} nu au putut fi salvate aici. Au fost omise ca restul jurnalului să se poată sincroniza.', other: '${formatted} de contacte de la ${device} nu au putut fi salvate aici. Au fost omise ca restul jurnalului să se poată sincroniza.', ), 
			'settings.peers.statusPerma' => ({required Object connected, required Object linked}) => 'Alte Dispozitive: ${connected} din ${linked} conectate',
			'settings.peers.screenEnable' => 'Partajează ecrane și ferestre',
			'settings.peers.screenDescription' => 'Permite altor dispozitive să afișeze ecrane sau ferestre de pe acest calculator',
			'settings.peers.screenSources' => 'Ecrane și Ferestre',
			'settings.peers.screenRefresh' => 'Actualizează lista',
			'settings.peers.screenUnsupportedPlatform' => 'Acest dispozitiv nu își poate partaja ecranul. macOS poate; orice dispozitiv poate afișa un ecran partajat de altul.',
			'settings.peers.screenUnsupportedVersion' => 'Partajarea ecranului necesită macOS 12.3 sau mai nou. Acest dispozitiv poate totuși afișa un ecran partajat de altul.',
			'settings.peers.screenNeedsPermission' => 'macOS are nevoie de permisiunea ta de înregistrare a ecranului înainte ca această aplicație să poată partaja unul.',
			'settings.peers.screenGrantPermission' => 'Cere permisiunea',
			'settings.peers.screenRelaunchAfterGranting' => 'Permite-o în System Settings, la Privacy & Security → Screen Recording, apoi închide și redeschide această aplicație — macOS îi comunică unei aplicații schimbarea abia la următoarea pornire.',
			'settings.peers.screenProblem' => ({required Object error}) => 'Partajare ecran: ${error}',
			'settings.peers.screenChooseTitle' => 'Alege Ce Partajezi',
			'settings.peers.screenChooseButton' => 'Alege ce partajezi…',
			'settings.peers.screenTabScreens' => 'Ecrane',
			'settings.peers.screenTabApps' => 'Aplicații',
			'settings.peers.screenTabWindows' => 'Ferestre',
			'settings.peers.screenTabEmpty' => 'Nu s-a găsit nimic de acest tip.',
			'settings.peers.screenSharedSummaryNone' => 'Nimic ales încă.',
			'settings.peers.screenThisDevice' => 'Acest dispozitiv',
			'settings.peers.screenSharedTo' => ({required Object devices}) => 'Afișat pe ${devices}',
			'settings.peers.screenSharedToNobody' => 'Nu este afișat',
			'settings.peers.screenStopSharing' => ({required Object name}) => 'Oprește partajarea ${name}',
			'settings.developerMode' => 'Mod Dezvoltator',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} sponsorizează Ham2K',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} ar putea fi sponsor Ham2K',
			'settings.supporter.contribute' => 'Contribuie',
			'settings.supporter.badge' => ({required Object year}) => 'Insignă de sponsor ${year}',
			'settings.syncPanel.subscription' => 'Abonament',
			'settings.syncPanel.subscribe' => 'Abonează-te',
			'settings.syncPanel.subscribeDescription' => 'Planul gratuit sincronizează ultimele tale 7 zile între două dispozitive, la viteză limitată. Un abonament sincronizează toate operațiunile tale pe toate dispozitivele, la viteză maximă.',
			'settings.syncPanel.subscribed' => 'Abonat',
			'settings.syncPanel.subscribedDescription' => 'Mulțumim pentru abonament! Totul se sincronizează la viteză maximă între toate dispozitivele tale. Atinge pentru a gestiona.',
			'settings.syncPanel.purchasePending' => 'Finalizează achiziția în browser. Va apărea aici după ce se încheie.',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => 'Serverul de sincronizare nu a acceptat abonamentul: ${error}',
			'settings.syncPanel.purchaseUnavailable' => 'Achizițiile se fac în contul tău de sincronizare, iar acesta nu a putut fi contactat. Încearcă din nou când ești online.',
			'settings.syncPanel.manageUnavailable' => 'Pagina de gestionare a abonamentului nu poate fi deschisă acum. Un abonament cumpărat pe telefon se gestionează din magazinul de aplicații al acelui telefon.',
			'settings.syncPanel.configuration' => 'Configurare Sincronizare',
			'settings.syncPanel.enableTitle' => 'Sincronizare cu Ham2K Log Filer',
			'settings.syncPanel.enabledDescription' => 'Se face backup și se sincronizează jurnalul între dispozitive',
			'settings.syncPanel.disabledDescription' => 'Oprit — datele rămân doar pe acest dispozitiv',
			'settings.syncPanel.syncing' => 'Se sincronizează',
			'settings.syncPanel.account' => 'Cont',
			'settings.syncPanel.refresh' => 'Actualizează',
			'settings.syncPanel.switchAccounts' => 'Schimbă Contul',
			'settings.syncPanel.switchAccountsDescription' => 'Asociază acest dispozitiv cu alt cont, printr-un cod QR sau prin e-mail',
			'settings.syncPanel.connectionRequests' => 'Cereri de Conexiune',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Un dispozitiv așteaptă să se alăture acestui cont', few: '${n} dispozitive așteaptă să se alăture acestui cont', other: '${n} de dispozitive așteaptă să se alăture acestui cont', ), 
			'settings.syncPanel.accountEmailTitle' => 'E-mailul contului',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => 'Confirmarea a fost trimisă la ${email}. Deschide linkul de acolo pentru a finaliza schimbarea.',
			'settings.syncPanel.resendConfirmation' => 'Retrimite E-mailul de Confirmare',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => 'Se așteaptă confirmarea pentru ${email}',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => 'Retrimis la ${email}.',
			'settings.syncPanel.deviceLinked' => 'Acel dispozitiv este acum asociat cu acest cont.',
			'settings.syncPanel.checking' => 'Se verifică…',
			'settings.syncPanel.notLinked' => 'Neasociat încă',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => 'Înlocuiești datele locale?',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} operațiune', few: '${n} operațiuni', other: '${n} de operațiuni', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} QSO', few: '${n} QSO-uri', other: '${n} de QSO-uri', ), 
			'settings.syncPanel.counts' => 'Date Sincronizate',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'Acest dispozitiv: ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'Așteaptă încărcarea: ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'Acest dispozitiv: se verifică…',
			'settings.syncPanel.countsServerChecking' => 'Server: se verifică…',
			'settings.syncPanel.countsServerUnavailable' => 'Server: indisponibil',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'Se face un backup pentru ${operations} și ${qsos} de pe acest dispozitiv, care sunt apoi șterse, iar în locul lor se descarcă datele contului. Backup-ul rămâne în baza de date a acestui dispozitiv.',
			'settings.syncPanel.replace' => 'Înlocuiește',
			'settings.syncPanel.pendingBannerTitle' => 'A fost detectat un cont Ham2K Log Filer nou',
			'settings.syncPanel.pendingBannerBody' => 'Păstrează operațiunile și QSO-urile existente pe acest dispozitiv și combină-le în cont sau înlocuiește-le cu datele contului (în ambele cazuri rămâne un backup pe acest dispozitiv).',
			'settings.syncPanel.combine' => 'Combină',
			'settings.syncPanel.authIssueTitle' => 'Sincronizarea nu se poate conecta',
			'settings.syncPanel.authIssueText' => 'Ham2K Log Filer respinge în continuare acest dispozitiv. Verifică indicativul în setările de sincronizare.',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => 'Niciun backup al jurnalului din ${time}',
			'settings.syncPanel.stuckText' => 'Sincronizarea eșuează în continuare. Ce loghezi rămâne pe acest dispozitiv până când reușește.',
			'settings.syncPanel.openSettings' => 'Deschide setările de sincronizare',
			'settings.accounts.title' => 'Conturi, Servicii și Surse de Date',
			'settings.accounts.none' => 'Nicio extensie activă cu conturi',
			'settings.accounts.notConfigured' => 'Neconfigurat',
			'settings.accounts.connected' => 'Conectat',
			'settings.accounts.cancelLogin' => 'Anulează autentificarea',
			'settings.accounts.openInBrowser' => 'Deschide în Browser',
			'settings.accounts.loggedInAs' => ({required Object identity}) => 'Autentificat ca ${identity}',
			'settings.accounts.pressSaveToKeep' => 'Apasă Salvează pentru a păstra acest cont conectat.',
			'settings.accounts.connectedTo' => ({required Object label}) => 'Conectat la ${label}',
			'settings.accounts.connect' => 'Conectează',
			'settings.accounts.signsInAt' => ({required Object host, required Object extension}) => 'Autentificarea se face la ${host}, pentru ${extension}',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'Această autentificare este înregistrată pentru ${owner}, așa că ${extension} nu o poate folosi',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => 'Alt serviciu a răspuns la autentificarea pentru ${extension}, așa că a fost oprită',
			'settings.accounts.disconnect' => 'Deconectează',
			'settings.accounts.connectedAs' => 'Conectat ca',
			'settings.accounts.test' => 'Testează',
			'settings.accounts.chooseFile' => 'Alege Fișierul…',
			'settings.accounts.removeFile' => 'Elimină',
			'settings.accounts.noFileChosen' => 'Niciun fișier ales',
			'settings.accounts.fileChosen' => 'Fișier ales',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name} este prea mare: acest cont acceptă un fișier de cel mult ${size} KB',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name} este prea mare: acest cont acceptă un fișier de cel mult ${size} octeți',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'Nu s-a putut citi fișierul: ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name} este gol',
			'settings.accounts.certificatePassword' => 'Parola pentru acest fișier de certificat',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'Parola nu deschide ${name}',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name} nu conține nicio cheie privată, deci nu poate semna. Salvează certificatul din nou, împreună cu cheia sa',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} nu este un fișier de certificat (.p12)',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name} conține un certificat cu care această aplicație nu poate semna',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'Acest dispozitiv nu are nicio cheie pentru ${name}. Alege fișierul din nou pentru a semna de aici',
			'settings.accounts.saveFailed' => ({required Object error}) => 'Salvarea a eșuat: ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'Autentificarea a eșuat: ${error}',
			'settings.accounts.lookupFailed' => 'Conturile nu sunt disponibile acum — încearcă din nou peste câteva momente',
			'settings.accounts.browserLoginTitle' => 'Finalizează autentificarea în browser',
			'settings.accounts.relayLoginWaiting' => 'Se așteaptă să finalizezi autentificarea — procesul continuă automat după aceea.',
			'settings.accounts.loginNoResponse' => 'Acest dispozitiv nu a primit încă răspuns de la autentificare. Dacă ai terminat deja în browser, anulează și încearcă din nou să te conectezi.',
			'settings.accounts.relayLoginNotOpened' => 'Ham2K Power Logger nu a putut deschide automat browserul. Folosește butonul de mai jos pentru a deschide singur pagina de autentificare.',
			'settings.accounts.relayLoginUnavailable' => 'Serverul de sincronizare necesar pentru această autentificare nu a putut fi contactat. Verifică conexiunea și încearcă din nou.',
			'settings.accounts.loginIncompleteResponse' => 'Încercarea de autentificare nu s-a finalizat corect. Te rugăm să încerci din nou să te conectezi.',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'serviciul de autentificare a refuzat schimbul codului (HTTP ${status})',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'serviciul de autentificare a refuzat schimbul codului (HTTP ${status}: ${code})',
			'settings.accounts.tokenReplyUnreadable' => 'serviciul de autentificare a răspuns fără token-uri',
			'settings.accounts.noKeyringTitle' => 'Autentificările conturilor nu pot fi salvate',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'Ham2K Power Logger nu poate accesa un serviciu keyring pe acest calculator, deci autentificările conturilor nu pot fi stocate sau citite — conectarea unui cont va eșua până la rezolvare. Instalează și pornește **gnome-keyring**, **KWallet** sau **KeePassXC** ori deblochează keyring-ul pe care îl ai deja, apoi repornește. Logarea, exporturile și fișierele de date nu sunt afectate; sincronizarea jurnalului rămâne oprită cât timp durează această situație.',
			'settings.accounts.noKeyringInline' => 'Autentificările nu pot fi salvate: keyring-ul acestui calculator nu poate fi accesat. Instalează și pornește gnome-keyring, KWallet sau KeePassXC ori deblochează-l pe cel pe care îl ai.',
			'settings.accounts.noSecureStorageInline' => 'Autentificările nu pot fi salvate: stocarea securizată a acestui calculator nu poate fi accesată.',
			'settings.station.title' => 'Configurația Stației și Control CAT',
			'settings.station.none' => 'Niciun echipament configurat',
			'settings.station.add' => 'Adaugă',
			'settings.station.addTitle' => 'Adaugă echipament',
			'settings.station.searchHint' => 'Caută echipament',
			'settings.station.noMatches' => 'Niciun echipament nu se potrivește',
			'settings.station.detectedEquipment' => 'Echipament Detectat',
			'settings.station.discoveryUnavailable' => ({required Object error}) => 'Nu se pot detecta radiourile: ${error}',
			'settings.station.edit' => 'Editează echipamentul',
			'settings.station.name' => 'Nume',
			'settings.station.nameDescription' => 'Cum îi spui — „Radioul din stânga”. Opțional.',
			'settings.station.transport' => 'Conexiune',
			'settings.station.transportOther' => 'Altele…',
			'settings.station.speExpertNotes' => '- **Închide mai întâi programul Term de la SPE.** Portul amplificatorului acceptă un singur program odată, iar porturile sale USB și RS-232 nu pot fi folosite simultan.\n- **„Pornește” ține amplificatorul pornit.** Ridică linia DTR a portului și o menține ridicată, așa cum face programul SPE, iar acest amplificator reține starea, așa că fiecare conectare o ridică din nou. Cât timp linia este ridicată, comutatorul de alimentare al amplificatorului nu îl poate opri. „Oprește” coboară linia și oprește amplificatorul. Închiderea aplicației sau deconectarea cablului îl pot opri și ele.\n- **Amplificatorul își alege singur banda** din datele CAT sau de bandă ale radioului, la fel ca fără aplicație. „Bandă în Jos” și „Bandă în Sus” doar îl comută manual, câte un pas.',
			'settings.station.serialTcpNotes' => 'O punte serială de rețea (ser2net, un server de dispozitive seriale, socat) transferă portul serial al echipamentului pe un socket TCP, iar aplicația comunică prin punte la fel ca printr-un cablu. Introdu adresa și portul punții, nu ale echipamentului.\n\n- **Doar modul raw.** O punte în modul telnet sau RFC 2217 adaugă propriii octeți în flux, pe care echipamentul îi citește ca date fără sens. În ser2net, setează acceptorul conexiunii pe `tcp` simplu, fără `telnet`.\n- **Puntea setează viteza**, care trebuie să corespundă vitezei echipamentului, ca la un cablu. Setează Viteza din Setări Avansate la aceeași valoare, ca aplicația să se adapteze acelei legături. O linie pe care echipamentul o cere menținută activă, cum ar fi RTS la un Kenwood sau DTR la un amplificator SPE, trebuie menținută tot de punte: aplicația nu o poate controla.\n- **Un singur client odată.** Majoritatea punților acceptă o singură conexiune pe port și închid imediat orice altă conexiune. Conexiunea eșuează atunci cu motivul dat de punte sau, dacă aceasta nu dă niciunul, arată că altceva ar putea ocupa portul, cum ar fi un program de logare, WSJT-X sau rigctld din stație.\n- **Aplicația așteaptă jumătate de secundă după conectare** înainte să trimită ceva, cât timp puntea deschide portul serial: o punte aruncă tot ce ajunge înainte de asta.',
			'settings.station.serialTcpBaudRateDescription' => 'Viteza la care puntea rulează portul serial al radioului: viteza CAT a radioului. O stabilește setarea punții; aceasta îi spune aplicației cât de rapidă este acea legătură.',
			'settings.station.moreBand' => 'Mai multe',
			'settings.station.host' => 'Adresă',
			'settings.station.hostDescription' => 'Numele de gazdă sau adresa IP a radioului în rețeaua ta.',
			'settings.station.port' => 'Port',
			'settings.station.hostRequired' => 'Adresa este obligatorie',
			'settings.station.portInvalid' => 'Portul trebuie să fie între 1 și 65535',
			'settings.station.listenPort' => 'Port de Ascultare',
			'settings.station.listenPortDescription' => 'Portul către care este setată să trimită aplicația care partajează GPS-ul.',
			'settings.station.listeningOn' => ({required Object port}) => 'Se ascultă pe portul ${port}',
			'settings.station.connect' => 'Conectează',
			'settings.station.disconnect' => 'Deconectează',
			'settings.station.stopConnecting' => 'Oprește conectarea',
			'settings.station.remove' => 'Elimină',
			'settings.station.removeTitle' => ({required Object name}) => 'Elimini ${name}?',
			'settings.station.removeMessage' => 'Astfel este eliminat doar din aplicație. Setările echipamentului rămân neschimbate.',
			'settings.station.unknownType' => ({required Object typeKey}) => 'Tip de echipament nerecunoscut „${typeKey}”',
			'settings.station.report' => 'Raportează',
			'settings.station.reportTitle' => 'Raportează acest radio',
			'settings.station.reportIntro' => 'Spune-ne ce radio este de fapt și cum a mers. Raportul tău devine un card citit de echipa Ham2K, iar ce scrii despre cum l-ai pus în funcțiune poate ajuta următorul operator cu același aparat.',
			'settings.station.reportManufacturer' => 'Producător',
			'settings.station.reportManufacturerDescription' => 'Cine îl produce — Icom, Yaesu, Kenwood, Elecraft…',
			'settings.station.reportManufacturerRequired' => 'Producătorul este obligatoriu',
			'settings.station.reportModel' => 'Model',
			'settings.station.reportModelDescription' => 'Modelul, așa cum îl numește radioul însuși — „IC-7300”, „FT-991A”.',
			'settings.station.reportModelRequired' => 'Modelul este obligatoriu',
			'settings.station.reportOutcome' => 'Cum a mers?',
			'settings.station.reportOutcomeWorks' => 'A funcționat bine',
			'settings.station.reportOutcomeIssues' => 'A funcționat, cu probleme',
			'settings.station.reportOutcomeFails' => 'Nu a funcționat deloc',
			'settings.station.reportOutcomeRequired' => 'Te rugăm să ne spui cum a mers',
			'settings.station.reportComments' => 'Comentarii',
			'settings.station.reportCommentsPlaceholder' => 'Ce a mers, ce nu, orice te-a surprins.',
			'settings.station.reportHints' => 'Sfaturi de depanare',
			'settings.station.reportHintsPlaceholder' => 'Vrei să sugerezi câteva sfaturi de depanare pentru alți utilizatori?',
			'settings.station.reportSend' => 'Trimite raportul',
			'settings.station.reportSending' => 'Se trimite raportul…',
			'settings.station.reportSent' => ({required Object ref}) => 'Mulțumim — raportul tău a fost înregistrat ca ${ref}.',
			'settings.station.reportSentNoRef' => 'Mulțumim — raportul tău a fost trimis.',
			'settings.station.reportFailed' => ({required Object error}) => 'Raportul nu a fost trimis: ${error}',
			'settings.station.troubleshootingNotes' => 'Note de Depanare',
			'settings.station.mainVfo' => 'VFO Principal',
			'settings.station.serialPort' => 'Port serial',
			'settings.station.serialPortDescription' => 'Portul pe care apare interfața CAT a radioului.',
			'settings.station.serialPortRequired' => 'Alege un port serial',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => 'portul ${n} din ${total}',
			'settings.station.serialPortSuggested' => 'sugerat',
			'settings.station.serialPortJustNow' => 'Conectat recent',
			'settings.station.serialPortNoDriver' => 'fără driver',
			'settings.station.serialDeviceRequest' => 'Adaugă un dispozitiv USB…',
			'settings.station.bleDevice' => 'Dispozitiv Bluetooth LE',
			'settings.station.bleDeviceDescription' => 'Puntea serială prin care este conectat radioul, cum ar fi un LiNK500MP în Mode 4 sau un adaptor serial BLE.',
			'settings.station.bleScan' => 'Caută dispozitive Bluetooth LE…',
			'settings.station.bleScanNoneFound' => 'Nu a fost găsit niciun dispozitiv Bluetooth LE. Verifică dacă puntea este pornită, în apropiere și în modul Bluetooth LE (Mode 4 pe un LiNK500MP).',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'Scanarea Bluetooth LE nu a putut rula: ${reason}',
			'settings.station.bleOff' => 'Bluetooth este oprit.',
			'settings.station.bleDenied' => 'Permisiunea Bluetooth nu a fost acordată. Permite-o în setările sistemului, apoi încearcă din nou.',
			'settings.station.bleUnsupported' => 'Acest dispozitiv nu are Bluetooth LE.',
			'settings.station.bleStarting' => 'Bluetooth încă pornește. Încearcă din nou peste câteva momente.',
			'settings.station.bleConnectFailed' => 'Dispozitivul Bluetooth LE nu poate fi accesat. Verifică dacă este pornit, în apropiere și neconectat la altă aplicație.',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'Acest dispozitiv Bluetooth LE nu are niciun serviciu serial pe care aplicația să-l recunoască. Te rugăm să-l raportezi împreună cu serviciile lui: ${services}',
			'settings.station.baudRate' => 'Viteză (baud)',
			'settings.station.baudRateDescription' => 'Trebuie să corespundă meniului CAT al radioului. La nepotrivire, radioul trimite înapoi date fără sens, fără nicio eroare.',
			'settings.station.serialRtsHigh' => 'Menține RTS activ',
			'settings.station.serialRtsHighDescription' => 'Doar pentru un radio care așteaptă RTS înainte să răspundă, cum ar fi un Yaesu cu CAT RTS activat. Pe un Digirig, SignaLink și majoritatea cablurilor făcute acasă, RTS este PTT, iar menținerea lui activă trece radioul în emisie.',
			'settings.station.serialDtrHigh' => 'Menține DTR activ',
			'settings.station.serialDtrHighDescription' => 'Doar pentru o interfață CAT alimentată din DTR, cum ar fi unele cabluri RS-232 pentru FT-817. Pe multe cabluri DTR manipulează CW sau PTT, iar menținerea lui activă trece radioul în emisie.',
			'settings.station.serialUsbDriver' => 'Driver cip USB',
			'settings.station.serialUsbDriverDescription' => 'Opțiunea Automat recunoaște majoritatea adaptoarelor. Alege cipul doar pentru un adaptor despre care lista de porturi spune că nu are driver — îl indică ambalajul sau o listă de dispozitive USB.',
			'settings.station.serialUsbDriverAuto' => 'Automat',
			'settings.station.civAddress' => 'Adresa CI-V a radioului',
			'settings.station.civAddressDescription' => 'Hex, așa cum apare în meniul CI-V al radioului. IC-705 vine din fabrică cu A4.',
			'settings.station.civAddressInvalid' => 'O adresă CI-V are două cifre hex, de la 01 la FF',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'Slice ${letter} în această aplicație',
			'settings.station.flexSliceOnApp' => ({required Object letter, required Object app}) => 'Slice ${letter} în ${app}',
			'settings.station.flexSliceOnAppAt' => ({required Object letter, required Object app, required Object station}) => 'Slice ${letter} în ${app} la ${station}',
			'settings.station.flexSliceAt' => ({required Object letter, required Object station}) => 'Slice ${letter} la ${station}',
			'settings.station.flexNewSlice' => 'Slice Nou',
			'settings.station.flexNewSliceRefused' => 'Radioul nu a deschis un slice nou',
			'settings.station.flexCloseSliceRefused' => 'Radioul nu a închis slice-ul',
			'settings.station.flexStationRefused' => 'Radioul a refuzat această aplicație ca stație',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'Nu s-a trecut în emisie: se încearcă în continuare contactarea stației ${station}, care controlează slice-ul',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'Nu se poate asculta aici: ieșirea ${name} nu este conectată',
			'settings.station.audioProblemOutputOpen' => 'Nu se poate asculta aici: ieșirea audio nu a putut fi deschisă',
			'settings.station.audioProblemRoute' => 'Nu se poate asculta aici: această aplicație nu a putut direcționa semnalul audio',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'Nu se poate asculta aici: placa de sunet ${name} nu este conectată',
			'settings.station.audioProblemReceiveCardOpen' => 'Nu se poate asculta aici: placa sa de sunet nu a putut fi deschisă',
			'settings.station.audioProblemDaxChannels' => 'Nu se poate asculta aici: toate canalele DAX ale radioului sunt ocupate',
			'settings.station.audioProblemStream' => 'Nu se poate asculta aici: radioul a refuzat fluxul audio',
			'settings.station.audioProblemStreamUnanswered' => 'Nu se poate asculta aici: radioul nu a răspuns când i s-a cerut semnalul audio',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'Nu se poate vorbi aici: microfonul ${name} nu este conectat',
			'settings.station.audioProblemMicrophoneOpen' => 'Nu se poate vorbi aici: microfonul nu a putut fi deschis',
			'settings.station.audioProblemTalkStream' => 'Nu se poate vorbi aici: radioul a refuzat fluxul de microfon',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'Nu se poate vorbi aici: placa de sunet ${name} nu este conectată',
			'settings.station.audioProblemTalkCardOpen' => 'Nu se poate vorbi aici: placa sa de sunet nu a putut fi deschisă',
			'settings.station.audioProblemTalkCardRefused' => 'Nu se poate emite: radioul nu a acceptat semnalul audio de la calculator',
			'settings.station.audioProblemTalkNotReady' => 'Nu se poate vorbi încă aici: radioul nu a preluat fluxul de microfon',
			'settings.station.audioProblemIpv4' => 'Sunetul nu poate trece prin acest calculator: conectează-te la radio printr-o adresă IPv4',
			'settings.station.audioProblemEngine' => 'Sunetul nu poate trece prin acest calculator: motorul audio al acestei aplicații nu a pornit',
			'settings.station.flexStationNameComputer' => 'Nume SmartSDR pentru acest calculator',
			'settings.station.flexStationNameDevice' => 'Nume SmartSDR pentru acest dispozitiv',
			'settings.station.flexStationNameDescription' => 'Numele sub care SmartSDR și celelalte stații ale radioului listează slice-urile acestei aplicații. Dacă rămâne gol, este numele sub care este cunoscut acest sistem.',
			'settings.station.flexCloseSlice' => 'Închide Slice-ul',
			'settings.station.flexSliceInvalid' => 'Alege unul dintre slice-urile radioului, de la A la H',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'Slice ${letter} nu este folosit pe acest radio — alege alt slice sau creează-l în SmartSDR',
			'settings.station.listenToAudio' => 'Ascultă Audio',
			'settings.station.fullDuplex' => 'Full Duplex',
			'settings.station.fullDuplexOn' => 'Celelalte slice-uri ale radioului continuă să recepționeze în timpul emisiei',
			'settings.station.fullDuplexOff' => 'Celelalte slice-uri ale radioului sunt amuțite în timpul emisiei',
			'settings.station.fullDuplexRefused' => 'Radioul nu a acceptat schimbarea Full Duplex',
			'settings.station.audioMixing' => 'Mixare Audio',
			'settings.station.audioVolume' => 'Volum',
			'settings.station.audioOutput' => 'Ieșire',
			'settings.station.audioOutputDefault' => 'Ieșirea implicită a sistemului',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name} (dispozitivele nu au putut fi listate)',
			'settings.station.audioOnThisComputer' => 'Pe Acest Calculator',
			'settings.station.audioOnThisDevice' => 'Pe Acest Dispozitiv',
			'settings.station.audioOnTheRadio' => 'Pe Radio',
			'settings.station.audioThroughCard' => ({required Object name}) => 'Prin ${name}',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}: ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'S',
			'settings.station.audioBalanceRightShort' => 'D',
			'settings.station.audioBalanceOf' => ({required Object name}) => 'Balans pentru ${name}',
			'settings.station.audioBalanceCentered' => 'Centrat',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '${percent}% stânga',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '${percent}% dreapta',
			'settings.station.audioMute' => ({required Object name}) => 'Dezactivează sunetul pentru ${name}',
			'settings.station.audioUnmute' => ({required Object name}) => 'Activează sunetul pentru ${name}',
			'settings.station.audioMixAllMuted' => 'Sunet dezactivat',
			'settings.station.audioMixMuted' => ({required Object names}) => 'Sunet dezactivat: ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name} (neconectat)',
			'settings.station.receiveAudioDelay' => 'Buffer maxim pentru audio la recepție',
			'settings.station.receiveAudioDelayDescription' => 'Cât de mult poate rămâne în urmă sunetul față de radio pentru a trece peste o rețea aglomerată. Mai scurt înseamnă mai imediat, dar cu întreruperi mai dese, mai ales prin Wi-Fi.',
			'settings.station.receiveAudioDelay40' => 'Scurt, până la 40 ms (rețea prin cablu)',
			'settings.station.receiveAudioDelay100' => 'Mediu, până la 100 ms',
			'settings.station.receiveAudioDelay250' => 'Lung, până la 250 ms (Wi-Fi)',
			'settings.station.receiveAudioDelay500' => 'Cel mai lung, până la 500 ms',
			'settings.station.microphone' => 'Microfon',
			'settings.station.microphoneDefault' => 'Intrarea implicită a sistemului',
			'settings.station.channelNotInUse' => 'nefolosit',
			'settings.station.channelHeldByUnknown' => 'folosit de alt program',
			'settings.station.flexNoSlices' => 'Acest radio nu a raportat niciun slice — verifică dacă SmartSDR rulează și dacă acest client se poate abona',
			'settings.station.spectrumUnsupported' => 'Acest radio nu trimite spectru prin CAT',
			'settings.station.spectrumRequiresBaud' => 'Necesită CAT la 115200 bps',
			'settings.station.spectrumNoRadio' => 'Niciun radio conectat',
			'settings.station.spectrumWaiting' => 'Se așteaptă spectrul radioului…',
			'settings.station.spectrumUnavailable' => 'Afișarea spectrului nu este disponibilă',
			'settings.station.spectrumScopeUnavailable' => 'Acest SDR nu este disponibil',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'Acest SDR urmărește ${radio}',
			'settings.station.spectrumFlexNoSlice' => 'Flex-ul nu are niciun slice liber pentru a afișa banda acestui radio',
			'settings.station.spectrumFlexNotConnected' => 'Flex-ul nu este conectat',
			'settings.station.spectrumFlexRefused' => 'Flex-ul a refuzat să deschidă un slice pentru a afișa banda acestui radio',
			'settings.station.spectrumFlexSliceDisconnected' => 'Unul dintre slice-urile de pe Flex este deconectat',
			'settings.station.spectrumFlexOwnSlice' => 'Acest radio este unul dintre slice-urile Flex-ului, cu propriul scope',
			'settings.station.spectrumNoDaxChannel' => 'Toate canalele DAX IQ ale acestui radio sunt ocupate',
			'settings.station.spectrumNoPanadapter' => 'Acest slice nu are panadapter pe radio',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => 'Radioul a refuzat un flux DAX IQ (eroare ${code})',
			'settings.station.spectrumNoUdp' => 'Datele de spectru ale radioului nu pot ajunge la acest dispozitiv',
			'settings.station.spectrumTciNoIq' => 'Nu vine niciun semnal IQ de la serverul TCI. Thetis îl trimite începând cu versiunea 2.10.3.13.',
			'settings.station.spectrumK4Unavailable' => 'Spectrul LAN al K4 nu poate fi recepționat. Se reîncearcă…',
			'settings.station.spectrumK4RemoteUnavailable' => 'Spectrul la distanță al K4 nu poate fi recepționat',
			'settings.station.spectrumScopeRefused' => 'Radioul a refuzat comenzile de scope',
			'settings.station.spectrumOutOfRange' => 'Scope-ul radioului este setat în afara intervalului pe care îl poate afișa',
			'settings.station.spectrumBandUnsupported' => 'Scope-ul radioului nu poate fi afișat pe această bandă',
			'settings.station.spectrumCropped' => ({required Object why}) => 'Decupat dintr-un baleiaj mai larg. ${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => '${max} baleiaje mai înguste ale acestui radio rulează deja',
			'settings.station.spectrumNoSweepToSpare' => 'Radioul nu mai are niciun baleiaj disponibil',
			'settings.station.spectrumSweepFailed' => 'Acest baleiaj mai îngust nu mai funcționează',
			'settings.station.civScopeAdjust' => 'Ajustează automat bandscope-ul',
			'settings.station.civScopeAdjustApp' => 'Lasă această aplicație să ajusteze bandscope-ul',
			'settings.station.civScopeAdjustRadio' => 'Folosește setările de bandscope ale radioului așa cum sunt',
			'settings.station.spectrumSdrNoRadio' => 'Se așteaptă frecvența radioului asociat…',
			'settings.station.spectrumSdrNotConnected' => 'SDR-ul nu este conectat',
			'settings.station.spectrumSdrNoIf' => 'Setează frecvența IF a radioului în setările acestui SDR',
			'settings.station.spectrumSdrUnreachable' => 'SDR-ul nu se poate acorda unde este radioul sau alt program l-a acordat în altă parte',
			'settings.station.spectrumSdrServerClosed' => 'Conexiunea cu serverul SDR s-a încheiat. Poate fi ocupat, fără niciun receptor atașat sau inaccesibil',
			'settings.station.sdrTuning' => 'Intrare de antenă',
			'settings.station.sdrTuningDescription' => 'De unde vine semnalul receptorului. Pe propria antenă se acordă singur ca să urmărească radioul; pe ieșirea IF a radioului rămâne pe IF.',
			'settings.station.sdrTuningIndependent' => 'Propria antenă',
			'settings.station.sdrTuningIfTap' => 'Ieșirea IF a radioului',
			'settings.station.sdrIfHz' => 'Frecvența IF (Hz)',
			'settings.station.sdrIfHzDescription' => 'Doar pentru o ieșire IF: frecvența pe care o arată scala radioului pe IF-ul său, cum ar fi 68330000 pe un FT-817.',
			'settings.station.sdrIfInverted' => 'IF inversat',
			'settings.station.sdrGainDb' => 'Amplificare (dB)',
			'settings.station.sdrGainDbDescription' => 'Lasă gol pentru amplificarea automată a receptorului.',
			'settings.station.sdrOffsetHz' => 'Decalaj de frecvență (Hz)',
			'settings.station.sdrOffsetHzDescription' => 'Se adaugă la fiecare frecvență trimisă receptorului, pentru un upconverter: 125000000 pentru un Ham It Up.',
			'settings.station.sdrPpm' => 'Corecție de frecvență (ppm)',
			'settings.station.rtlDirectSampling' => 'Eșantionare directă',
			'settings.station.rtlDirectSamplingDescription' => 'Pentru HF pe un RTL-SDR V3 fără upconverter. Un RTL-SDR V4 ajunge în HF fără ea.',
			'settings.station.rtlDirectSamplingOff' => 'Oprit',
			'settings.station.rtlDirectSamplingI' => 'Ramura I',
			'settings.station.rtlDirectSamplingQ' => 'Ramura Q',
			'settings.station.rtlTcpNotAServer' => 'Acesta nu este un server rtl_tcp',
			'settings.station.rtlTcpNotes' => 'Aceasta se conectează la un **server rtl_tcp pe care îl rulezi tu** pe calculatorul în care este conectat dongle-ul.\n\n- **Pornește-l** cu `rtl_tcp -a 0.0.0.0` ca să-l poată accesa alte calculatoare; pe același calculator ajunge simplu `rtl_tcp`.\n- **Portul** este 1234, dacă nu l-ai pornit cu `-p`.\n- **Un singur program odată:** rtl_tcp servește un singur client. Aplicația se conectează doar cât timp este afișat un spectru și eliberează conexiunea la câteva secunde după ce acesta se închide.\n- **Pe Android**, aplicația *SDR driver* rulează același server pe telefon.',
			'settings.station.rspTcpNotes' => 'Aceasta se conectează la un **server rsp_tcp pe care îl rulezi tu** pe calculatorul în care este conectat RSP-ul, cu API-ul SDRplay instalat acolo.\n\n- **Pornește-l** cu `rsp_tcp -a 0.0.0.0`.\n- **Portul** este 1234, dacă nu l-ai pornit cu `-p`.\n- **Un singur program odată:** serverul acceptă un singur client. Aplicația se conectează doar cât timp este afișat un spectru.',
			'settings.station.spyServerNoDevice' => 'SpyServer-ul nu are niciun receptor atașat',
			'settings.station.spyServerNotAServer' => 'Acesta nu este un SpyServer sau nu este o versiune cu care această aplicație poate comunica',
			'settings.station.spyServerGarbled' => 'Nu s-a putut citi fluxul SpyServer-ului',
			'settings.station.spyServerNoSpectrum' => 'SpyServer-ul nu trimite niciun spectru',
			'settings.station.spyServerGain' => 'Treaptă de amplificare',
			'settings.station.spyServerGainDescription' => 'De la 0 până la cea mai mare treaptă a receptorului. Lasă gol pentru a păstra amplificarea setată pe server. Doar primul program conectat la server o poate schimba.',
			'settings.station.sdrUsbSerial' => 'Număr de serie',
			'settings.station.sdrUsbSerialDescription' => 'Ce receptor să fie folosit, când sunt conectate mai multe. Lasă gol pentru a-l folosi pe primul găsit.',
			'settings.station.sdrUsbGain' => 'Treaptă de amplificare',
			'settings.station.sdrUsbGainDescription' => 'De la 0 la 21. Lasă gol pentru amplificarea automată a receptorului.',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => 'Nu s-a putut deschide receptorul: ${why}',
			'settings.station.sdrUsbUnavailable' => 'Acest build al aplicației nu poate folosi receptoare pe USB',
			'settings.station.sdrUsbSdrplayMissing' => 'API-ul SDRplay nu este instalat. Instalează software-ul SDRplay pentru acest calculator, apoi încearcă din nou',
			'settings.station.sdrUsbSdrplayOnMac' => 'Pe un Mac, un receptor SDRplay se conectează prin rsp_tcp: adaugă-l ca SDRplay prin rețea',
			'settings.station.sdrUsbLost' => 'Receptorul s-a oprit. Mai este conectat?',
			'settings.station.sdrUsbNotes' => 'Aceasta deschide receptorul pe USB-ul acestui calculator, fără să mai ruleze alt software.\n\n- **Un singur program îl poate folosi odată.** Închide mai întâi SDR#, SDR++ sau SpyServer.\n- **Pe Windows**, dacă nu este găsit, receptorul are nevoie de driverul WinUSB: instalează-l cu Zadig sau cu programul de instalare a driverului care vine cu SDR#.\n- **Pe Linux**, receptorul are nevoie de o regulă udev ca să poată fi deschis fără root, de exemplu în `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` pentru un Airspy R2 sau Mini și `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` pentru un Airspy HF+. Apoi deconectează-l și conectează-l din nou.',
			'settings.station.sdrUsbSdrplayNotes' => 'Aceasta deschide un receptor SDRplay prin **API-ul SDRplay**, care vine cu software-ul SDRplay pentru Windows și Linux: instalează-l mai întâi.\n\n- **Un singur program îl poate folosi odată.** Închide mai întâi SDRuno, SDRconnect sau SDR++.\n- **Pe un Mac**, conectează în schimb receptorul prin `rsp_tcp` și adaugă-l ca SDRplay prin rețea.\n- Un RSPduo este folosit ca un singur receptor, pe primul său tuner.',
			'settings.station.spyServerNotes' => 'Aceasta se conectează la **SpyServer de la Airspy**, care rulează pe calculatorul în care este conectat receptorul, sau la unul public.\n\n- **Portul** este 5555, dacă `spyserver.config` al serverului nu spune altceva.\n- **Serverul calculează spectrul** și trimite câteva zeci de kiloocteți pe secundă, așa că merge și prin internet.\n- **Doar primul program conectat poate reacorda receptorul.** Cât timp este conectat altul, afișajul arată doar ce este deja acordat pe receptor.\n- **Dacă se conectează și se deconectează imediat,** serverul este plin sau nu are niciun receptor atașat.',
			'settings.station.n3fjpNoRig' => 'N3FJP nu are configurată nicio interfață radio, așa că aceasta urmează ce se tastează în N3FJP, nu un radio',
			'settings.station.winkeyerKeyPort' => 'Ieșire de manipulare',
			'settings.station.winkeyerKeyPortDescription' => 'În care dintre cele două mufe de ieșire ale keyer-ului este conectat radioul.',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'Port ${n}',
			'settings.station.winkeyerPtt' => 'Folosește PTT-ul keyer-ului',
			'settings.station.winkeyerPttDescription' => 'Activează linia PTT pe aceeași mufă, pentru un amplificator sau un radio care are nevoie de ea. Lasă dezactivat pentru un radio manipulat prin mufa de manipulator.',
			'settings.station.winkeyerNoAnswer' => 'Niciun WinKeyer nu a răspuns pe acest port',
			'settings.station.winkeyerStoppedAnswering' => 'WinKeyer-ul a încetat să răspundă în timpul transmiterii; mesajul a fost abandonat',
			'settings.station.icomControlPort' => 'Port de control (UDP)',
			'settings.station.icomControlPortDescription' => 'Portul de control (UDP) al radioului — 50001, dacă nu a fost schimbat în setările sale de rețea sau redirecționat către altul.',
			'settings.station.icomSerialPort' => 'Port serial (UDP)',
			'settings.station.icomSerialPortDescription' => 'Portul serial (UDP) al radioului — 50002, dacă nu a fost schimbat în setările sale de rețea sau redirecționat către altul.',
			'settings.station.icomPortsDiffer' => 'Portul de control și cel serial trebuie să difere',
			'settings.station.radioUser' => 'Nume de utilizator radio',
			'settings.station.radioPass' => 'Parolă radio',
			'settings.station.radioLoginDescription' => 'Autentificarea din Network → Remote a radioului, nu parola ta de WiFi.',
			'settings.station.radioUserRequired' => 'Numele de utilizator pentru controlul de la distanță al radioului este obligatoriu',
			'settings.station.connectFailedBridgeClosed' => 'Puntea a închis imediat legătura. Poate alt program de la stație ține portul radioului: un program de logare, WSJT-X sau rigctld.',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'Puntea a închis imediat legătura, cu mesajul „${said}”.',
			'settings.station.connectFailedBusy' => 'Dispozitivul este ocupat',
			'settings.station.connectFailedDenied' => 'Acces refuzat',
			'settings.station.connectFailedDevice' => 'Dispozitivul nu a fost găsit',
			'settings.station.connectFailedUnsupported' => 'Niciun driver nu recunoaște cipul acestui adaptor USB. Dacă știi ce cip este, alege-l la „Driver cip USB” din Setări Avansate.',
			'settings.station.connectFailedLines' => 'RTS/DTR nu au putut fi menținute cum au fost setate, așa că portul a fost închis. Poate alt program a lăsat activat handshaking-ul hardware — deconectează cablul și conectează-l din nou.',
			'settings.station.connectFailedNetwork' => 'Nu se poate găsi radioul în rețea. Verifică adresa și dacă este pornit și accesibil.',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'Portul ${port} de pe acest dispozitiv este deja folosit. Închide orice altceva ascultă pe el sau schimbă portul.',
			'settings.station.connectFailedListen' => ({required Object port}) => 'Nu s-a putut asculta pe portul ${port}. Alege un port între 1024 și 65535.',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => 'Nu s-a putut asculta pe portul ${port}: ${detail}',
			'settings.station.gpsdNoDevice' => 'gpsd nu are niciun receptor GPS',
			'settings.station.gpsdSaid' => ({required Object message}) => 'gpsd a refuzat: ${message}',
			'settings.station.gpsWaiting' => 'Se așteaptă date NMEA',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'Portul ${port} de pe acest dispozitiv este deja folosit, iar răspunsurile sosesc acolo. Închide orice altceva ascultă pe el — inclusiv alt nod PstRotator — sau schimbă portul.',
			'settings.station.connectFailedTimeout' => 'Radioul nu a răspuns la timp. Verifică dacă este pornit și accesibil.',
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
			'settings.station.models.yaesuGeneric' => 'Yaesu - Generic',
			'settings.station.models.icomGeneric' => 'Icom - Generic',
			'settings.station.models.kenwoodGeneric' => 'Kenwood - Generic',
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
			'settings.station.models.elecraftGeneric' => 'Elecraft - Generic',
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
			'settings.station.models.rigctld' => 'Radio controlat prin rigctld',
			'settings.station.models.rigctldNodeName' => 'Radioul Meu (prin rigctld)',
			'settings.station.models.flrig' => 'Radio controlat prin flrig',
			'settings.station.models.flrigNodeName' => 'Radioul Meu (prin flrig)',
			'settings.station.models.hrd' => 'Radio controlat prin Ham Radio Deluxe®',
			'settings.station.models.hrdNodeName' => 'Radioul Meu (prin HRD)',
			'settings.station.models.n3fjp' => 'Radio controlat prin N3FJP',
			'settings.station.models.n3fjpNodeName' => 'Radioul Meu (prin N3FJP)',
			'settings.station.models.commander' => 'Radio controlat prin DXLab Commander',
			'settings.station.models.commanderNodeName' => 'Radioul Meu (prin Commander)',
			'settings.station.models.antenna' => 'Antenă',
			'settings.station.models.key' => 'Manipulator CW',
			'settings.station.models.midiController' => 'Controler MIDI',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'Receptor GPS',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'Radio Simulat',
			'settings.station.models.placeholderRadioNodeName' => 'Radio Simulat',
			'settings.station.models.simulatedRotator' => 'Rotor Simulat',
			'settings.station.models.simulatedSwitch' => 'Comutator de Antenă Simulat',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Sierra Radio CX-1 Coax Switch',
			'settings.station.models.gs232a' => 'Interfață de Rotor Yaesu GS-232A',
			'settings.station.models.pstRotator' => 'PstRotator (Control UDP)',
			'settings.station.models.buddihex' => 'Rotor de Catarg BuddiHex (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Server Green Heron Everyware',
			'settings.station.models.everywareRotor' => 'Rotor Green Heron Everyware',
			'settings.station.models.everywareSwitch' => 'Comutator Green Heron Everyware',
			'settings.station.models.everywareDirectional' => 'Comutator direcțional Green Heron Everyware',
			'settings.station.models.otrsp' => 'Comutator SO2R (OTRSP)',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer (orice receptor)',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'Rețea/WiFi',
			'settings.station.transports.networkListen' => 'Rețea/WiFi (Conexiuni Primite)',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'Rețea/WiFi Securizată',
			'settings.station.transports.usbSerial' => 'Serial USB',
			'settings.station.transports.wifi' => 'Rețea/WiFi',
			'settings.station.transports.bluetoothSerial' => 'Serial Bluetooth',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'Serial prin TCP',
			'settings.station.transports.placeholder' => 'Substituent',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'Prin serverul său Everyware',
			'settings.station.troubleshootingTitle' => 'Dacă radioul se conectează, dar nu afișează nicio frecvență',
			'settings.station.ft891Troubleshooting' => 'Radioul primește comenzi, dar nu răspunde. Aproape întotdeauna este una dintre următoarele:\n\n- **CAT RTS dezactivat pe radio sau „Menține RTS activ” pornit.** Cu **CAT RTS** activat (meniul FT-891 **05-08**), radioul tace cât timp RTS este pe nivel jos — poate răspunde o dată la deschiderea portului, apoi nimic. Alegerea portului USB propriu al radioului pornește **Menține RTS activ** din Setări Avansate. Pe un Digirig, SignaLink sau pe majoritatea cablurilor făcute în casă, RTS este PTT, iar menținerea lui activă îți trece emițătorul în emisie: dezactivează în schimb CAT RTS pe radio.\n- **Viteza trebuie să corespundă** cu CAT RATE al radioului (meniul **05-06**). La nepotrivire, radioul trimite înapoi date fără sens sau nimic, fără să semnaleze vreo eroare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.',
			'settings.station.yaesuBinaryTroubleshootingTitle' => 'Dacă radioul se conectează, dar nu afișează nicio frecvență',
			'settings.station.yaesuBinaryTroubleshooting' => 'Acest radio folosește vechiul CAT Yaesu de cinci octeți și nu răspunde deloc când ceva nu e în regulă. Aproape întotdeauna este una dintre următoarele:\n\n- **Cablul trebuie să convertească nivelurile.** Mufa CAT din spate nu este nici RS-232, nici USB; are nevoie de un CT-62 sau de un adaptor echivalent. Un simplu cablu audio sau de date nu merge pentru CAT.\n- **Viteza trebuie să corespundă** cu meniul CAT RATE al radioului (**#14** pe un FT-817, **#19** pe un FT-857 sau FT-897). La nepotrivire, radioul nu trimite nimic înapoi și nu semnalează nicio eroare.\n- **Nu lăsa nimic să ridice RTS sau DTR pe acest port.** Pe majoritatea cablurilor pentru aceste radiouri, acele linii sunt PTT și manipulare. Excepția este o interfață mai veche alimentată din DTR: pentru ea activează **Menține DTR activ** din Setări Avansate.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n\nAcest driver a fost scris după tabelul CAT publicat de Yaesu și nu a fost testat pe niciunul dintre aceste radiouri. Dacă funcționează pe jumătate, merită raportat.',
			'settings.station.tenTecTroubleshootingTitle' => 'Dacă radioul se conectează, dar nu afișează nicio frecvență',
			'settings.station.tenTecEagleTroubleshooting' => '- **Portul USB-B din spate este legătura CAT.** Radioul apare ca port serial USB; pe Windows are nevoie de driverul USB to UART de la Ten-Tec, care apare în Device Manager ca „USB to UART (COMx)”.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis, la fel și programul Ten-Tec de actualizare a firmware-ului.\n- **Dacă setezi lățimea filtrului din aplicație, butonul BW nu o mai controlează** până când radioul este oprit și pornit din nou. Așa funcționează radioul.\n\nAcest driver a fost scris după ghidul de referință pentru programatori de la Ten-Tec. Dacă funcționează pe jumătate, merită raportat, împreună cu versiunea de firmware din meniul radioului.',
			'settings.station.tenTecOrionTroubleshooting' => '- **Folosește un cablu serial DB-9 direct** la portul SERIAL DATA, nu unul null-modem.\n- **Această intrare menține RTS activ**, deoarece Orion folosește RTS și CTS pentru handshake. Pe o interfață care comandă PTT din RTS, cum ar fi un Digirig, dezactivează „Menține RTS activ” din Setări Avansate, altfel radioul emite imediat ce aplicația se conectează.\n- **CW din aplicație necesită keyer-ul intern al radioului pornit.** Cu el oprit, radioul ignoră ce trimite aplicația.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n\nAcest driver a fost scris după ghidul de referință pentru programatori de la Ten-Tec și nu a fost testat pe un Orion. Dacă funcționează pe jumătate, merită raportat, împreună cu versiunea de firmware din meniul radioului.',
			'settings.station.tenTecNoCw' => 'Firmware-ul acestui radio nu acceptă CW din aplicație. Ten-Tec l-a adăugat în firmware-ul Orion 1.366.',
			'settings.station.tenTecKeyerOff' => 'Keyer-ul intern al radioului este oprit, așa că ignoră CW-ul trimis din aplicație. Pornește keyer-ul din meniul radioului.',
			'settings.station.guohetecTroubleshootingTitle' => 'Dacă radioul se conectează, dar nu afișează nicio frecvență',
			'settings.station.guohetecTroubleshooting' => 'Q900 are două protocoale CAT, iar această intrare îl folosește pe cel nativ, nu imitația de FT-817. Alege aici **Guohetec Q900**, nu un FT-817 — imitația acceptă mai puține comenzi, iar radioul nu spune pe care îl folosește.\n\n- **Cablul USB-C este legătura CAT** și conectează și placa de sunet. Viteza nu contează pe el; portul ignoră orice valoare are setată.\n- **Nu lăsa nimic să ridice RTS sau DTR pe acest port.** Pe un cablu serial, acele linii sunt PTT și manipulare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n- **Un radio din a doua generație se comportă diferit** față de unul din prima. Apasă lung Menu, apoi About: HW 2.0 înseamnă a doua generație.\n\nAcest driver a fost scris după protocolul publicat de producător și nu a fost testat pe niciunul dintre aceste radiouri. Dacă funcționează pe jumătate, merită raportat.',
			'settings.station.thetisTroubleshootingTitle' => 'Dacă radioul nu se conectează sau se conectează, dar nu urmărește',
			'settings.station.thetisTroubleshooting' => 'Aceasta se conectează la **Thetis**, programul care controlează radioul, nu la radioul însuși: un ANAN nu are CAT propriu.\n\n- **Serverul CAT din Thetis trebuie să ruleze.** În Thetis, la Setup → Serial/Network/Midi CAT → Network, bifează **Server Running**. Nu este serverul TCI, care e altceva.\n- **Portul** este 13013, dacă nu l-ai schimbat acolo.\n- **De pe alt calculator**, serverul din Thetis trebuie să asculte pe adresa sa de rețea, nu pe 127.0.0.1, iar firewall-ul trebuie să lase portul să treacă.\n- **Puterea nominală** este cea scoasă la excitație maximă: 100 W pe majoritatea ANAN-urilor, 200 W pe 8000DLE, 10 W pe 10E. Aplicația setează puterea ca procent din ea.\n- **Mesajele CW pleacă prin keyer-ul CWX din Thetis.** Dacă unul nu pleacă, deschide fereastra CWX din Thetis și încearcă din nou.\n\nAceastă intrare a fost scrisă după referința CAT publicată pentru Thetis și nu a fost testată pe un radio. Dacă funcționează pe jumătate, merită raportat.',
			'settings.station.tciTroubleshootingTitle' => 'Dacă radioul nu se conectează sau se conectează, dar nu urmărește',
			'settings.station.thetisTciTroubleshooting' => 'Aceasta se conectează la **Thetis**, programul care controlează radioul, prin **TCI**, nu la radioul însuși: un ANAN nu are CAT propriu. **Serverul TCI** din Thetis trebuie să ruleze; se configurează în Setup-ul din Thetis, separat de serverul său CAT TCP/IP. Spectrul benzii necesită Thetis 2.10.3.13 sau mai nou.',
			'settings.station.expertSdrTciTroubleshooting' => 'Aceasta se conectează la **ExpertSDR3**, programul care controlează radioul, prin **TCI**. **Serverul TCI** din ExpertSDR3 trebuie activat în setările sale.',
			'settings.station.tciTroubleshooting' => '- **Portul** este 50001, dacă nu l-ai schimbat acolo. ExpertSDR2 folosea 40001.\n- **De pe alt calculator**, serverul trebuie să asculte pe adresa sa de rețea, nu pe 127.0.0.1, iar firewall-ul trebuie să lase portul să treacă.\n- **Puterea nominală** este cea scoasă la excitație maximă. Aplicația setează puterea ca procent din ea.\n\nAceastă intrare a fost scrisă după specificația TCI și nu a fost testată pe un radio. Dacă funcționează pe jumătate, merită raportat.',
			'settings.station.yaesuTroubleshootingTitle' => 'Dacă radioul se conectează, dar nu afișează nicio frecvență',
			'settings.station.yaesuTroubleshooting' => 'Radioul primește comenzi, dar nu răspunde. Aproape întotdeauna este una dintre următoarele:\n\n- **CAT RTS trebuie să fie OFF pe radio.** Când e activat, radioul așteaptă o linie de handshake pe care aplicația o ține jos. Pe un Digirig, SignaLink sau pe majoritatea cablurilor făcute în casă, aceeași linie este PTT, așa că ridicarea ei ți-ar trece emițătorul în emisie. Pe portul USB propriu al radioului, alternativa este **Menține RTS activ** din Setări Avansate. Locul acestei setări diferă de la model la model (meniul **05-08** pe un FT-891).\n- **Viteza trebuie să corespundă** cu meniul CAT RATE al radioului. La nepotrivire, radioul trimite înapoi date fără sens sau nimic, dar niciodată o eroare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n- **Modurile urmează tabelul FT-891.** Cea mai mare parte a gamei Yaesu îl respectă, dar un radio care își numerotează modurile altfel va afișa și va seta modul greșit pentru acestea. Frecvența nu este afectată.',
			'settings.station.ftdx3000Troubleshooting' => '**Meniul 037 CAT SELECT trebuie să fie pe USB** pentru CAT prin portul USB al radioului; dacă e setat pe RS232C, CAT este pe mufa din spate.\n\nAceastă intrare a fost scrisă după documentația CAT publicată și nu a fost încercată pe un FTDX3000. Dacă funcționează doar pe jumătate, merită să ne raportezi.',
			'settings.station.yaesuRs232Troubleshooting' => 'Radioul primește comenzi, dar nu răspunde. Aproape întotdeauna este una dintre următoarele:\n\n- **Mufa CAT este RS-232.** Are nevoie de un adaptor USB-serial și de un cablu DB-9 direct — un cablu null-modem inversează liniile, iar radioul nu primește absolut nimic.\n- **CAT RTS trebuie să fie OFF pe radio.** Când e activat, radioul așteaptă o linie de handshake pe care aplicația o ține jos, dacă nu este pornită opțiunea **Menține RTS activ** din Setări Avansate.\n- **Viteza trebuie să corespundă** cu meniul CAT RATE al radioului. La nepotrivire, radioul trimite înapoi date fără sens sau nimic, dar niciodată o eroare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n\nAceastă intrare a fost scrisă după documentația CAT publicată și nu a fost încercată pe niciunul dintre aceste radiouri. Dacă funcționează doar pe jumătate, merită să ne raportezi.',
			'settings.station.yaesuUsbTroubleshooting' => 'Radioul primește comenzi, dar nu răspunde. Aproape întotdeauna este una dintre următoarele:\n\n- **Folosește primul dintre cele două porturi USB ale radioului.** CAT este de obicei pe primul (portul COM **Enhanced** pe Windows); al doilea (**Standard**) este pentru PTT și manipulare. Selectorul indică primul port ori de câte ori le poate deosebi.\n- **CAT RTS oprit pe radio sau Menține RTS activ pornit.** Cu meniul **CAT RTS** al radioului activat, acesta tace cât timp RTS este jos — poate răspunde o dată la deschiderea portului, apoi nimic. Alegerea portului USB propriu al radioului pornește **Menține RTS activ** din Setări Avansate. Pe un Digirig, SignaLink sau pe majoritatea cablurilor făcute în casă, RTS este PTT, iar ținerea lui sus îți trece emițătorul în emisie: dezactivează în schimb CAT RTS pe radio.\n- **Viteza trebuie să corespundă** cu meniul CAT RATE al radioului. La nepotrivire, radioul trimite înapoi date fără sens sau nimic, dar niciodată o eroare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.',
			'settings.station.k4SerialNotes' => 'Conectează mufa USB-B (PC) din spatele K4. Atât USB-PC1, cât și USB-PC2 funcționează pentru CAT; alege un port nefolosit și potrivește-i setarea Serial USB-PCn: Baud Rate de pe radio. Această aplicație completează 38400; schimb-o dacă e nevoie. O altă aplicație trebuie să folosească celălalt port sau Ethernet.\n\nAceastă conexiune controlează radioul și keyer-ele lui; nu trimite audio către această aplicație.',
			'settings.station.k4TcpNotes' => 'Conectează mufa Ethernet a K4 la rețeaua locală. Introdu numele de gazdă sau adresa IP și portul CAT 9200. Această aplicație folosește aceeași gazdă pe portul fix 9201 când este vizibil un panadapter sau un waterfall; schimbarea portului CAT nu schimbă portul de spectru.\n\nSpectrul arată receptorul principal. Controalele lui de zoom, de ajustare a referinței și de viteză afectează doar afișarea din această aplicație. Streamingul audio nu este suportat.',
			'settings.station.k4PowerTimeout' => 'Puterea K4 nu a fost schimbată, deoarece radioul nu a confirmat intervalul de ieșire. Încearcă din nou.',
			'settings.station.k4RemoteNotes' => 'Activează accesul la distanță pe K4 și introdu parola lui de rețea. Main și Sub împart o singură conexiune criptată pentru controlul radio și spectru. Portul implicit este 9204; introdu portul redirecționat când te conectezi de la distanță.\n\nRedarea audio și streamingul de microfon nu sunt suportate.',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'Receptorul Sub al K4 este oprit',
			'settings.station.k4RemotePasswordRequired' => 'Introdu parola de rețea a K4 pentru o conexiune securizată.',
			'settings.station.k4RemoteHandshakeFailed' => 'K4 nu a putut stabili o conexiune securizată. Verifică parola de rețea și setările de acces la distanță.',
			'settings.station.k4RemoteUnreachable' => 'Conexiunea securizată a K4 nu a putut fi accesată. Verifică adresa, portul și setările de acces la distanță.',
			'settings.station.k4PowerRange' => 'Puterea K4 trebuie să fie 0,1–110 W sau 0,0001–0,01 W când ieșirea de miliwați a transverterului este activă.',
			'settings.station.k3CwVoxOff' => 'VOX este oprit pentru CW, așa că radioul generează doar sidetone. Apasă scurt VOX pe radio pentru a intra în eter.',
			'settings.station.elecraftTroubleshootingTitle' => 'Dacă radioul se conectează, dar nu afișează nicio frecvență',
			'settings.station.elecraftTroubleshooting' => 'Radiourile Elecraft vorbesc CAT Kenwood, iar un KX2 și un KX3 au fost ambele încercate astfel — VFO în ambele direcții, schimbarea modului și zero-beat CW, toate funcționează.\n\nDacă radioul nu răspunde, aproape întotdeauna este una dintre următoarele:\n\n- **Viteza trebuie să corespundă** cu rata setată la **RS232** în meniul radioului. Acestea vin din fabrică pe 38400. La nepotrivire, radioul trimite înapoi date fără sens sau nimic, dar niciodată o eroare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n\n**Dacă frecvența este corectă, dar modul este greșit**, spune-ne. Intrările KX2 și KX3 citesc modul dintr-o poziție din răspunsul de stare al radioului, pe care am stabilit-o după radiourile văzute de noi, iar un firmware care îl pune în altă parte poate ajunge la noi doar printr-un raport.\n\nK3 nu a fost raportat încă nici într-un sens, nici în altul, așa că te rugăm să ne spui ce se întâmplă dacă folosești unul. K4 are propria intrare.',
			'settings.station.lab599TroubleshootingTitle' => 'Dacă radioul se conectează, dar nu afișează nicio frecvență',
			'settings.station.lab599Troubleshooting' => 'Gama TX-500 vorbește CAT Kenwood. Frecvența și modul au fost încercate printr-un LiNK500MP; puterea și instrumentele de măsură sunt scrise după referința CAT a Lab599, așa că te rugăm să raportezi ce se întâmplă, oricum ar fi.\n\n- **Viteza trebuie să corespundă** cu setarea CAT a radioului, 9600 dacă nu ai schimbat-o. La nepotrivire, radioul trimite înapoi date fără sens sau nimic, dar niciodată o eroare.\n- **Alege protocolul CAT pe radio.** TS-2000 acoperă frecvența, modul și puterea. LAB599 permite în plus aplicației să treacă radioul pe DIG, să vadă când emite în DIG și să citească tensiunea de alimentare.\n- **Printr-un LiNK500MP**, ține apăsat butonul VFO cam trei secunde pentru a preda controlul CAT interfeței.\n- **Setează modul LiNK500MP potrivit conexiunii**: Mode 3 pentru Bluetooth, Mode 4 pentru Bluetooth LE. În orice alt mod, o scanare Bluetooth LE nu îl găsește.\n- **Prin Bluetooth**, LiNK500MP se împerechează ca două porturi seriale și doar unul transportă CAT. Dacă radioul tace, alege-l pe celălalt.',
			'settings.station.lab599TroubleshootingIos' => 'Gama TX-500 vorbește CAT Kenwood. Frecvența și modul au fost încercate printr-un LiNK500MP; puterea și instrumentele de măsură sunt scrise după referința CAT a Lab599, așa că te rugăm să raportezi ce se întâmplă, oricum ar fi.\n\n- **Setează LiNK500MP pe Mode 4**, modul lui Bluetooth LE, înainte de a-l căuta. În orice alt mod, un iPhone sau un iPad nu îl poate găsi.\n- **Predă controlul CAT către LiNK500MP**: ține apăsat butonul VFO al radioului cam trei secunde.\n- **Alege protocolul CAT pe radio.** TS-2000 acoperă frecvența, modul și puterea. LAB599 permite în plus aplicației să treacă radioul pe DIG, să vadă când emite în DIG și să citească tensiunea de alimentare.',
			'settings.station.rgoTroubleshootingTitle' => 'Dacă radioul se conectează, dar nu afișează nicio frecvență',
			'settings.station.rgoTroubleshooting' => 'RGO ONE vorbește CAT Kenwood prin portul USB, cu firmware 1.11 sau mai nou (meniul 37 îți arată versiunea). Frecvența, modul, emisia, puterea, S-metrul și manipularea CW au fost toate încercate pe radio.\n\n- **Folosește portul USB.** Apare ca port serial și răspunde la orice viteză: meniul 22 setează doar viteza portului CAT TTL din spate.\n- **Lasă oprite Menține RTS activ și Menține DTR activ** (din Setări Avansate). Cu meniurile 32 și 33 pornite, radioul manipulează CW prin DTR și emite pe RTS.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.',
			'settings.station.kenwoodTroubleshootingTitle' => 'Dacă radioul se conectează, dar nu afișează nicio frecvență',
			'settings.station.kenwoodTroubleshooting' => 'Acest driver este verificat pe TS-590SG și TS-480 de la Kenwood, QMX și QCX-mini de la QRP Labs și KX2 și KX3 de la Elecraft. Restul gamei este scris după referințe CAT publicate, așa că te rugăm să raportezi ce se întâmplă, oricum ar fi.\n\nDacă radioul nu răspunde, aproape întotdeauna este una dintre următoarele:\n\n- **Viteza trebuie să corespundă** cu meniul CAT al radioului. La nepotrivire, radioul trimite înapoi date fără sens sau nimic, dar niciodată o eroare.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.\n- **Unele radiouri au nevoie de CAT activat** în meniu înainte să răspundă în vreun fel.\n- **Radiourile Kenwood așteaptă RTS**: portul lor CAT îl folosește ca handshake, așa că Menține RTS activ (din Setări Avansate) trebuie să fie pornit. O conexiune configurată înainte ca opțiunea să fie pornită implicit o poate avea oprită. Pe un Digirig sau pe alt cablu care comandă PTT din RTS, oprește-o, altfel radioul emite.\n\n**Mai multe front-end-uri SDR vorbesc același protocol**, așa că merită să încerci această intrare și pentru ele; radiourile Elecraft sunt listate separat, la Elecraft. Dacă frecvența este corectă, dar modul este greșit sau lipsește, aceasta este singura parte care diferă în cadrul gamei — aplicația îl deduce din radio și, la nevoie, îl întreabă direct, așa că modul poate doar să apară cu întârziere.',
			'settings.station.statusConnected' => 'Conectat',
			'settings.station.statusLost' => 'Deconectat',
			'settings.station.notConfigured' => 'Neconfigurat',
			'settings.station.currentConfiguration' => 'Configurația Curentă',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => 'Mesajele așteaptă în coadă în loc să întrerupă',
			'settings.station.so2rQueueMessagesDescription' => 'Cu două radiouri, un mesaj pentru unul dintre ele așteaptă cât timp celălalt emite, în loc să-l oprească.',
			'settings.station.so2rSwitch' => 'Comutator SO2R',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => 'Integrat în ${radio}',
			'settings.station.so2rSwitchComputer' => 'Acest Calculator',
			'settings.station.so2rSwitchSettings' => 'Setări comutator SO2R',
			'settings.station.so2rStereo' => 'Stereo: Radio A în stânga, Radio B în dreapta',
			'settings.station.so2rListenWhileTransmitting' => 'Ascultă celălalt radio în timpul emisiei',
			'settings.station.noRadioBSelected' => 'Niciun Radio B selectat',
			'settings.station.radioMode' => 'Mod Radio',
			'settings.station.keyerNotSupported' => 'Nu este suportat de radioul curent',
			'settings.station.catControlPreferences' => 'Preferințe Control CAT',
			'settings.station.chooseTransceiver' => 'Alege transceiverul',
			'settings.station.configurationSection' => 'Mai multe detalii',
			'settings.station.noTransceiverSelected' => 'Niciun transceiver selectat',
			'settings.station.makeMainVfo' => ({required Object name}) => 'Folosește ${name} pentru VFO-ul principal',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, zero: 'Niciun transceiver', one: '${count} transceiver', few: '${count} transceivere', other: '${count} de transceivere', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} antenă', few: '${count} antene', other: '${count} de antene', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} alt dispozitiv', few: '${count} alte dispozitive', other: '${count} de alte dispozitive', ), 
			'settings.station.equipmentInventory' => 'Inventar Echipamente',
			'settings.station.equipmentInUse' => 'Controale Radio',
			'settings.station.noTransceiver' => 'Niciunul',
			'settings.station.peerRadioNotAvailable' => 'Indisponibil',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => 'Pe ${device}',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} este pe alt dispozitiv',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'Acest radio este conectat la ${device}. Conexiunea și setările lui se configurează pe acel dispozitiv.',
			'settings.station.antennaInUse' => 'Antena Folosită',
			'settings.station.loggedKey' => 'Manipulatorul Folosit',
			'settings.station.chooseLocationSource' => 'Alege de unde vine locația',
			'settings.station.locationFromThis' => ({required Object name}) => 'Ia locația de la ${name}',
			'settings.station.systemLocation.windows' => 'Servicii de Localizare Windows',
			'settings.station.systemLocation.macos' => 'Servicii de Localizare macOS',
			'settings.station.systemLocation.linux' => 'Servicii de Localizare Linux',
			'settings.station.systemLocation.browser' => 'Locația Browserului',
			'settings.station.systemLocation.device' => 'Locația Dispozitivului',
			'settings.station.scopeInUse' => 'Spectru de la',
			'settings.station.scopeRadiosOwn' => 'Scope-ul propriu al radioului',
			'settings.station.split' => 'Split',
			'settings.station.splitSwap' => 'Inversează A/B',
			'settings.station.splitCopy' => 'Copiază A în B',
			'settings.station.splitMode' => 'Mod',
			'settings.station.splitNormal' => 'Normal',
			'settings.station.splitNormalDetail' => 'Normal (RX pe A, TX și acord pe B)',
			'settings.station.splitRunning' => 'Running',
			'settings.station.splitRunningDetail' => 'Running (RX și acord pe A, TX pe B)',
			'settings.station.secondReceiver' => 'Al Doilea Receptor',
			'settings.station.secondReceiverFollows' => 'Al Doilea Receptor Urmează',
			'settings.station.secondReceiverFollowsNothing' => 'Nimic, se acordă independent',
			'settings.station.secondReceiverFollowsReceive' => 'Frecvența de recepție',
			'settings.station.secondReceiverFollowsTransmit' => 'Frecvența de emisie',
			'settings.station.keyInUse' => 'Manipulare CW',
			'settings.station.phoneKeying' => 'Keyer de Fonie',
			'settings.station.phoneKeyingNone' => 'Niciunul',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => 'Memoriile din ${radio}',
			'settings.station.phoneKeyingComputer' => 'Audio din acest calculator',
			'settings.station.phoneKeyingComputerWords' => 'Audio și cuvinte din acest calculator',
			'settings.station.phoneKeyingOff' => 'Keyer-ul de fonie este oprit',
			'settings.station.computerVoiceSettings' => 'Audio Calculator',
			'settings.station.cwKeyingOptions' => 'Opțiuni Manipulare CW',
			'settings.station.noneSelected' => 'Niciunul',
			'settings.station.moreSettings' => 'Mai Multe Setări',
			'settings.station.icomCivTroubleshootingTitle' => 'Dacă apar două porturi seriale pentru același radio',
			'settings.station.icomCivTroubleshooting' => 'Mai multe radiouri Icom, printre care IC-705, prezintă **două** porturi seriale USB simultan (Icom le numește Port A și Port B), ambele setate implicit pe CI-V. Nici această aplicație, nici sistemul tău de operare nu le pot deosebi dincolo de atât: același ID USB de producător/produs apare pur și simplu de două ori, uneori marcat aici cu sufixul `#2`. **Port A este de obicei cel corect** — în mod normal, primul listat de sistemul de operare sau de browser, iar acolo unde această aplicație poate deosebi cele două porturi, îl marchează ca sugerat. Dacă comenzile pleacă și radioul nu răspunde niciodată, încearcă apoi celălalt port.',
			'settings.station.civAddressTroubleshootingTitle' => 'Dacă radioul nu răspunde deloc',
			'settings.station.civAddressTroubleshooting' => '- **Adresa CI-V trebuie să corespundă** cu meniul radioului. Această intrare completează adresa cu care vine modelul din fabrică, dar un radio care împarte o magistrală CI-V este exact cazul în care aceasta se schimbă. Un cadru trimis la adresa greșită este ignorat în tăcere, ceea ce arată exact ca un cablu defect.\n- **Viteza trebuie să corespundă** cu CI-V BAUD RATE al radioului (pe USB, CI-V USB Baud Rate). Setează radioul la același număr afișat aici, **nu pe Auto**. Pe Auto, unele radiouri, printre care IC-7300, se conectează și apoi nu mai răspund după aproximativ un minut.\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **Adresa CI-V trebuie să corespundă** cu meniul radioului. Această intrare completează adresa cu care vine modelul din fabrică, dar un radio care împarte o magistrală CI-V este exact cazul în care aceasta se schimbă. Un cadru trimis la adresa greșită este ignorat în tăcere, ceea ce arată exact ca un cablu defect.\n${speed}\n- **Altă aplicație poate ține portul ocupat**: WSJT-X, fldigi și rigctld îl țin toate deschis.',
			'settings.station.icomUsbSpeedFollows' => '- **Nu există nicio viteză de setat.** Prin USB, acest radio comunică la orice viteză folosește calculatorul, iar această intrare folosește întotdeauna 115200, viteza de care are nevoie scope-ul.',
			'settings.station.ic7610UsbSpeed' => '- **Setează CI-V USB Baud Rate la 115200**, viteza pe care această intrare o folosește întotdeauna, deoarece scope-ul are nevoie de ea — **nu pe Auto**. Un radio setat pe orice altă viteză răspunde cu tăcere.',
			'settings.station.civTransceiveTitle' => 'Dacă aplicația urmărește radioul cu întârziere',
			'settings.station.civTransceive' => 'Dacă aplicației îi trebuie câteva secunde să afișeze o schimbare de frecvență sau de mod făcută pe radio, pornește setarea **CI-V Transceive** a radioului (pe majoritatea modelelor actuale, la SET > Connectors > CI-V). Cu ea pornită, radioul raportează fiecare schimbare în momentul în care are loc. Cu ea oprită, aplicația vede o schimbare doar la următoarea interogare, la fiecare câteva secunde.',
			'settings.station.ic7300Mk2Note' => '\n- **IC-7300 MK2** vine din fabrică cu adresa `B6`, nu cu `94`, cea completată aici — alege în schimb intrarea IC-7300 MK2.',
			'settings.station.ic705PortNote' => '\n- **IC-705** prezintă două porturi seriale USB, ambele numite după radio. CI-V este pe **primul** dintre ele, pe care selectorul îl indică ori de câte ori le poate deosebi.',
			'settings.station.ic7760PortNote' => '\n- **IC-7760** vorbește CI-V pe **Port A** dintre cele două porturi seriale USB pe care le prezintă.',
			'settings.station.x6100PortNote' => '\n- **X6100** vorbește CI-V pe portul **DEV** — al doilea dintre cele două porturi seriale pe care le prezintă și cel indicat de selector.',
			'settings.station.rigctldTroubleshootingTitle' => 'Dacă aplicația nu se poate conecta',
			'settings.station.rigctldTroubleshooting' => 'Aceasta se conectează la un **daemon rigctld pe care îl rulezi tu**, nu direct la radio — backend-ul Hamlib comunică cu radioul și suportă sute de modele.\n\n- **Daemonul trebuie să ruleze deja**, de ex. `rigctld -m 1035 -r /dev/ttyUSB0`. Află numărul de model al radioului tău cu `rigctl -l`.\n- **De pe alt calculator**, pornește-l cu `-T 0.0.0.0`: implicit, rigctld acceptă conexiuni doar de pe calculatorul pe care rulează.\n- **Portul** este 4532, dacă nu ai pornit daemonul cu `-t`.\n- După conectare, o frecvență lipsă înseamnă de obicei că daemonul însuși nu poate ajunge la radio. Testează-l cu `rigctl -m 2 f` pe calculatorul daemonului.',
			'settings.station.flrigTroubleshootingTitle' => 'Dacă aplicația nu se poate conecta',
			'settings.station.flrigTroubleshooting' => 'Aceasta se conectează la un **program flrig pe care îl rulezi tu**, nu direct la radio — flrig comunică cu radioul și suportă majoritatea mărcilor și modelelor.\n\n- **flrig trebuie să ruleze deja**, cu transceiverul configurat și conectat.\n- **Portul** este 12345, dacă nu l-ai schimbat în configurația flrig (Config → Setup → Server).\n- **De pe alt calculator**, asigură-te că serverul flrig este accesibil. Ascultă pe toate interfețele, dar firewall-ul tău s-ar putea să nu fie de acord.\n- După conectare, o frecvență lipsă înseamnă de obicei că flrig însuși nu poate accesa radioul. Verifică dacă afișajul flrig urmărește butonul de acord.',
			'settings.station.hrdTroubleshootingTitle' => 'Dacă aplicația nu se poate conecta',
			'settings.station.hrdTroubleshooting' => 'Aceasta se conectează la **Rig Control din Ham Radio Deluxe, care rulează pe calculatorul tău**, nu direct la radio — HRD comunică cu radioul.\n\n- **Rig Control trebuie să ruleze deja** și să fie conectat la radio.\n- **Serverul său IP trebuie să fie activat.** Rig Control comunică cu alte programe doar prin el.\n- **Portul** este 7809, dacă nu l-ai schimbat în setările serverului IP.\n- **De pe alt calculator**, asigură-te că firewall-ul permite conexiunea.\n\nAceastă intrare a fost scrisă după descrierile publicate ale protocolului HRD și nu a fost testată cu HRD. Dacă funcționează doar pe jumătate, merită să ne spui.',
			'settings.station.n3fjpTroubleshootingTitle' => 'Dacă aplicația nu se poate conecta',
			'settings.station.n3fjpTroubleshooting' => 'Aceasta se conectează la **un program de logare N3FJP care rulează pe calculatorul tău**, nu direct la radio — N3FJP comunică cu radioul.\n\n- **API-ul programului trebuie să fie activat**: Settings → Application Program Interface, bifează **TCP API Enabled**.\n- **Portul** este 1100, dacă nu l-ai schimbat acolo.\n- **N3FJP trebuie să aibă configurată o interfață radio** pentru a urmări sau acorda radioul. Fără ea, raportează doar ce se tastează în fereastra sa de introducere.\n- N3FJP raportează doar banda, modul și frecvența: fără putere, fără starea de emisie.\n\nAceastă intrare a fost scrisă după API-ul publicat de N3FJP și nu a fost testată cu N3FJP. Dacă funcționează doar pe jumătate, merită să ne spui.',
			'settings.station.commanderTroubleshootingTitle' => 'Dacă aplicația nu se poate conecta',
			'settings.station.commanderTroubleshooting' => 'Aceasta se conectează la **DXLab Commander, care rulează pe calculatorul tău**, nu direct la radio — Commander comunică cu radioul.\n\n- **Commander trebuie să ruleze deja** și să fie conectat la radio.\n- **Serviciul său de rețea trebuie să fie activat**: butonul **Net Serv** din panoul Radio al ferestrei Configuration din Commander.\n- **Portul** este 52002, al treilea port din blocul care începe la **Base Port** din Net Serv (52000, dacă nu l-ai schimbat).\n- **De pe alt calculator**, asigură-te că firewall-ul permite conexiunea.\n\nAceastă intrare a fost scrisă după mesajele TCP publicate de Commander și nu a fost testată cu Commander. Dacă funcționează doar pe jumătate, merită să ne spui.',
			'settings.station.ic705TroubleshootingTitle' => 'Dacă radioul nu răspunde deloc',
			'settings.station.ic705Troubleshooting' => 'Radioul are o **singură** sesiune de control la distanță. Când autentificarea este ignorată, aproape întotdeauna altceva o folosește.\n\n- **Închide orice alt client.** wfview sau RS-BA1 conectat la același radio ocupă acea sesiune, iar autentificarea de aici este pur și simplu ignorată cât timp o ocupă.\n- **Verifică setările de rețea ale radioului.** WLAN trebuie să fie activ, radioul trebuie să fie în aceeași rețea, iar funcția lui de control la distanță (Network) trebuie să fie activată.\n- **Porturile trebuie să corespundă** cu Control Port și Serial Port (UDP) ale radioului sau cu porturile redirecționate către ele. Un port greșit primește doar tăcere, la fel ca un radio oprit.\n- **Oprește și repornește WLAN-ul radioului** dacă rămâne blocat. Asta eliberează sigur o sesiune blocată pe radio.\n\nO **parolă greșită este refuzată explicit**, nu primește tăcere. Dacă ai ajuns aici în loc de un mesaj „respins”, parola nu este problema.',
			'settings.station.icomLanTroubleshooting' => 'Radioul are o **singură** sesiune de control la distanță. Când autentificarea este ignorată, aproape întotdeauna altceva o folosește.\n\n- **Închide orice alt client.** wfview, RS-BA1 sau Remote Utility de la Icom conectat la același radio ocupă acea sesiune, iar autentificarea de aici este pur și simplu ignorată cât timp o ocupă.\n- **Verifică setările de rețea ale radioului.** Portul său LAN trebuie să fie conectat la aceeași rețea ca acest dispozitiv, **Network Control** trebuie să fie activat, iar numele de utilizator și parola trebuie să fie configurate pe radio ca utilizator de rețea.\n- **Porturile trebuie să corespundă** cu Control Port și Serial Port (UDP) ale radioului sau cu porturile redirecționate către ele. Un port greșit primește doar tăcere, la fel ca un radio oprit.\n- **Dacă se conectează, dar nu răspunde niciodată**, adresa CI-V de aici trebuie să corespundă cu meniul CI-V ADDRESS al radioului. Această intrare completează adresa cu care vine modelul din fabrică.\n- **Oprește și pornește radioul** dacă rămâne blocat.',
			'settings.station.statusStale' => 'Nu răspunde',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => 'Neconectat',
			'settings.station.statusConnecting' => 'Se conectează…',
			'settings.station.statusDisconnecting' => 'Se deconectează…',
			'settings.station.statusError' => 'Conectarea a eșuat',
			'settings.station.currentRadioSettings' => 'Setările curente ale radioului',
			'settings.station.antennaBands' => 'Benzi',
			'settings.station.antennaType' => 'Tip de antenă',
			'settings.station.antennaTypeRequired' => 'Alege un tip de antenă',
			'settings.station.antennaTypes.dipole' => 'Dipol',
			'settings.station.antennaTypes.vertical' => 'Verticală',
			'settings.station.antennaTypes.yagiBeam' => 'Yagi / Beam',
			'settings.station.antennaTypes.loop' => 'Buclă',
			'settings.station.antennaTypes.longWire' => 'Long Wire / EFHW',
			'settings.station.antennaTypes.otherType' => 'Alta',
			'settings.station.keyType' => 'Tip de manipulator',
			'settings.station.keyTypeRequired' => 'Alege un tip de manipulator',
			'settings.station.keyTypes.straight' => 'Manipulator Clasic',
			'settings.station.keyTypes.sideswiper' => 'Sideswiper',
			'settings.station.keyTypes.bug' => 'Bug (semiautomat mecanic)',
			'settings.station.keyTypes.fullyAutomatic' => 'Keyer complet automat',
			'settings.station.keyTypes.singlePaddle' => 'Paletă Simplă',
			'settings.station.keyTypes.dualPaddle' => 'Paletă Dublă',
			'settings.station.keyTypes.computerDriven' => 'Comandat de Calculator',
			'settings.station.keyTypes.otherType' => 'Altul',
			'settings.station.softwareIntermediaries' => 'Intermediari Software',
			'settings.station.otherBrands' => 'Alte Mărci',
			'settings.station.otherEquipment' => 'Alte Echipamente (Antene, Manipulatoare etc.)',
			'settings.station.developmentTools' => 'Instrumente de Dezvoltare',
			'settings.station.newAntenna' => 'Antenă Nouă',
			'settings.station.newKey' => 'Manipulator Nou',
			'settings.station.newKeyer' => 'WinKeyer (K1EL sau compatibil)',
			'settings.station.newMidiController' => 'Controler MIDI',
			'settings.station.newGpsReceiver' => 'Receptor GPS (USB, Serial sau Rețea)',
			'settings.station.newGpsd' => 'gpsd (Daemon GPS)',
			'settings.station.midi.name' => 'Nume',
			'settings.station.midi.device' => 'Dispozitiv',
			'settings.station.midi.deviceNone' => 'Alege un dispozitiv',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name} (neconectat)',
			'settings.station.midi.statusConnected' => 'Conectat',
			'settings.station.midi.statusWaiting' => 'Neconectat — conectează-l sau pornește-l',
			'settings.station.midi.statusNoDevice' => 'Alege dispozitivul care corespunde acestui controler',
			'settings.station.midi.statusUnavailable' => 'MIDI nu este disponibil pe acest dispozitiv',
			'settings.station.midi.statusFailed' => ({required Object message}) => 'Nu s-a putut deschide: ${message}',
			'settings.station.midi.lastMessage' => 'Ultimul mesaj',
			'settings.station.midi.lastNone' => 'Mișcă un control pentru a vedea ce trimite',
			'settings.station.midi.notMapped' => 'neasignat',
			'settings.station.midi.shortcut' => ({required Object command}) => 'scurtătura ${command}',
			'settings.station.midi.sectionRadioA' => 'Radio A',
			'settings.station.midi.sectionRadioB' => 'Radio B',
			'settings.station.midi.radioBNeedsSo2r' => 'Controalele pentru Radio B funcționează doar cât timp SO2R este activat.',
			'settings.station.midi.sectionKeying' => 'Mesaje',
			'settings.station.midi.learn' => 'Învață',
			'settings.station.midi.learning' => 'Mișcă un control…',
			'settings.station.midi.clear' => 'Șterge',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'Necesită un buton sau un pad — încearcă altul',
			'settings.station.midi.needsEncoder' => 'Necesită un buton rotativ care trimite CC — încearcă altul',
			'settings.station.midi.needsFader' => 'Necesită un buton rotativ sau un fader — încearcă altul',
			'settings.station.midi.coding' => 'Codificare',
			'settings.station.midi.codings.relative' => 'Relativ (auto)',
			'settings.station.midi.codings.twos' => 'Relativ (complement față de doi)',
			'settings.station.midi.codings.offset64' => 'Relativ (decalaj 64)',
			'settings.station.midi.codings.sign' => 'Relativ (bit de semn)',
			'settings.station.midi.codings.absolute' => 'Buton rotativ absolut',
			'settings.station.midi.step' => 'Pas',
			'settings.station.midi.stepCw' => 'Pas CW',
			'settings.station.midi.pttHold' => 'Ține apăsat',
			'settings.station.midi.pttToggle' => 'Comutare',
			'settings.station.midi.pttMode' => 'Mod PTT',
			'settings.station.midi.settingsFor' => ({required Object target}) => 'Setări ${target}',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · can. ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => 'Nota ${number} · can. ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => 'Pitch bend · can. ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO Grosier',
			'settings.station.midi.targets.vfoFine' => 'VFO Fin',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => 'Putere',
			'settings.station.midi.targets.wpm' => 'Viteza Keyer-ului',
			'settings.station.midi.targets.bandUp' => 'Bandă în Sus',
			'settings.station.midi.targets.bandDown' => 'Bandă în Jos',
			'settings.station.midi.targets.modeNext' => 'Modul Următor',
			'settings.station.midi.targets.passbandLow' => 'Marginea Inferioară a Benzii de Trecere',
			'settings.station.midi.targets.passbandHigh' => 'Marginea Superioară a Benzii de Trecere',
			'settings.station.midi.targets.afGain' => 'Amplificare AF',
			'settings.station.midi.targets.rfGain' => 'Amplificare RF',
			'settings.station.midi.targets.mute' => 'Fără Sunet',
			'settings.station.midi.targets.message' => ({required Object n}) => 'Mesajul ${n}',
			'settings.station.midi.targets.stop' => 'Oprește Emisia',
			'settings.station.midi.ignored.noRadio' => 'niciun radio',
			'settings.station.midi.ignored.so2rOff' => 'SO2R este dezactivat',
			'settings.station.midi.ignored.dataMode' => 'nu este acordat pe un mod Digital',
			'settings.station.midi.ignored.noPtt' => 'acest radio nu are un PTT prin care aplicația să-l treacă în emisie',
			'settings.station.midi.ignored.notPhone' => 'PTT trece în emisie doar în modurile Fonie',
			'settings.station.midi.ignored.keyedElsewhere' => 'deja în emisie din altă parte — lăsat neatins',
			'settings.station.midi.ignored.unsupported' => 'radioul nu raportează asta',
			'settings.station.midi.ignored.noMovement' => 'nicio mișcare',
			'settings.station.midi.ignored.muteNeedsAf' => 'acest radio oprește sunetul prin amplificarea AF — mișcă mai întâi o dată controlul Amplificare AF',
			'settings.station.keyViaRadio' => ({required Object radio}) => 'Keyer CAT în ${radio}',
			'settings.station.keyOnDevice' => ({required Object device}) => 'Manipulator pe ${device}',
			'settings.station.trackStationInfo' => 'Înregistrează Informațiile Stației la Fiecare QSO',
			'settings.station.includeStationInfoInAdif' => 'Include în exporturile ADIF',
			'settings.station.whatToTrack' => 'Ce se înregistrează?',
			'settings.station.trackFieldRig' => 'Transceiver',
			'settings.station.trackFieldPower' => 'Putere',
			'settings.station.watts' => 'Wați',
			'settings.station.trackFieldAntenna' => 'Antenă',
			'settings.station.trackFieldKey' => 'Manipulator CW',
			'settings.station.placeholderConnectDelay' => 'Întârziere la conectare (ms)',
			'settings.station.placeholderConnectDelayDescription' => 'Cât durează handshake-ul simulat. Gol sau 0 înseamnă conectare instantanee.',
			'settings.station.placeholderDropAfter' => 'Deconectare după (secunde)',
			'settings.station.placeholderDropAfterDescription' => 'Închide singur conexiunea, pentru a testa reconectarea. Gol sau 0 nu deconectează niciodată.',
			'settings.station.placeholderFailConnect' => 'Eșuează mereu la conectare',
			'settings.station.placeholderConnectFailure' => 'Acest echipament a fost setat să refuze conexiunea',
			'settings.station.placeholderFreq' => 'Frecvență (kHz)',
			'settings.station.placeholderFreqDescription' => 'Frecvența de pornire a acestui radio. Apoi raportează orice frecvență pe care i-o setează aplicația.',
			'settings.station.placeholderMode' => 'Mod',
			'settings.station.placeholderModeDescription' => 'Modul în care pornește acest radio, de ex. USB, CW, FT8.',
			'settings.station.placeholderPower' => 'Putere (wați)',
			'settings.station.placeholderPurpose' => 'Folosește acest radio ca să ții evidența transceiverului pe care îl folosești, pentru jurnal',
			'settings.station.placeholderReplyDelay' => 'Întârziere la răspuns (ms)',
			'settings.station.placeholderReplyDelayDescription' => 'Cât îi ia acestui radio să raporteze o schimbare. Gol sau 0 înseamnă răspuns imediat.',
			'settings.station.cwKeyerField' => 'Keyer CW prin CAT',
			'settings.station.cwKeyerFieldDescription' => 'Dacă acest radio manipulează CW din text prin CAT. Dezactivat pentru un radio pe care aplicația nu îl cunoaște.',
			'settings.station.voiceMemories' => 'Memorii vocale',
			'settings.station.voiceMemoriesDescription' => 'Câte memorii vocale redă radioul prin CAT. 0 pentru niciuna.',
			'settings.station.voiceMemoriesInvalid' => 'Un număr întreg, 0 sau mai mare',
			'settings.station.provides' => 'Oferă',
			'settings.station.providesScope' => 'Spectru de Bandă',
			'settings.station.providesKeyer' => 'Keyer CW',
			'settings.station.providesVoice' => 'Keyer Vocal',
			'settings.station.providesSwitch' => 'Comutator de Antenă',
			'settings.station.providesRotator' => 'Rotor',
			'settings.station.providesAudioMixer' => 'Mixer Audio',
			'settings.station.providesSo2rController' => 'Controler SO2R',
			'settings.station.providesAntenna' => 'Antenă',
			'settings.station.providesKey' => 'Manipulator CW',
			'settings.station.yaesuMeterCapture' => 'Capturează citirile instrumentelor',
			'settings.station.yaesuBinaryMeterCaptureDescription' => 'Citește instrumentul de putere de ieșire și indicatorul de SWR ridicat ale radioului în timpul emisiei și scrie valorile brute în jurnalul de diagnostic. Pentru construirea scalei pe care Yaesu nu o publică — valorile nu sunt afișate ca instrumente.',
			'settings.station.kenwoodMeterCaptureDescription' => 'Citește S-metrul radioului în timpul recepției și instrumentele de putere, SWR, COMP și ALC în timpul emisiei și scrie valorile brute în jurnalul de diagnostic. Pentru construirea scalelor pe care Kenwood nu le publică.',
			'settings.station.yaesuMeterCaptureDescription' => 'Citește instrumentele PO, SWR și ALC ale radioului în timpul emisiei și scrie valorile brute în jurnalul de diagnostic. Pentru construirea scalei pe care Yaesu nu o publică — valorile nu sunt afișate ca instrumente.',
			'settings.station.telemetryInterval' => 'Interval de citire a instrumentelor (ms)',
			'settings.station.telemetryIntervalDescription' => 'Cât de des se citesc instrumentele radioului în timpul emisiei. Lasă gol pentru cea mai mare viteză pe care o suportă această conexiune, până la 200 ms.',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => 'Un număr întreg de milisecunde, de la ${min} la ${max}',
			'settings.station.pollInterval' => 'Interval de interogare în repaus (ms)',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => 'Cât de des se cer radioului frecvența și modul cât timp niciunul nu se schimbă. Lasă gol pentru ${fallback} ms.',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => 'Un număr întreg de milisecunde, de la ${min} la ${max}',
			'settings.station.ratedPower' => 'Putere nominală (W)',
			'settings.station.ratedPowerDescription' => 'Puterea pe care o scoate acest radio la excitație maximă. Programul său SDR setează puterea ca procent din aceasta. Lasă gol pentru 100 W.',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => 'Un număr întreg de wați, de la 1 la ${max}',
			'settings.station.advancedSettings' => 'Setări Avansate',
			'settings.station.placeholderSwr' => 'Valoare SWR',
			'settings.station.placeholderSwrDescription' => 'Ce raportează acest radio pe instrumentul SWR în timpul emisiei. Peste 1,8 panoul avertizează.',
			'settings.station.placeholderSwrInvalid' => 'Un număr, 1 sau mai mare',
			'settings.station.keyerNone' => 'Niciunul',
			'settings.station.cwDialect' => 'Dialect de manipulare CW',
			'settings.station.cwDialectDescription' => 'Ce formă a comenzii KY acceptă acest radio. Niciunul înseamnă fără manipulare CW prin CAT.',
			'settings.station.cwDialectKenwood' => 'Kenwood (KY, completat la 24)',
			'settings.station.cwDialectElecraft' => 'Elecraft (text KY)',
			'settings.station.voiceDialect' => 'Dialect de keyer vocal',
			'settings.station.voiceDialectDescription' => 'Cum redă acest radio memoriile vocale prin CAT. Niciunul înseamnă fără memorii vocale prin CAT. Cu un dialect și fără număr, se aplică numărul implicit al dialectului.',
			'settings.station.voiceDialectPb' => 'Kenwood (PB, stil TS-590)',
			'settings.station.voiceDialectK4' => 'Elecraft K4 (PB și DA)',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3 (apăsări de butoane)',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S cu KDVR3 (apăsări de butoane)',
			'settings.station.placeholderDiagnostic' => 'Simulat',
			'settings.station.placeholderWholeNumberInvalid' => 'Trebuie să fie un număr întreg, 0 sau mai mare',
			'settings.station.placeholderFreqInvalid' => 'Trebuie să fie o frecvență în kHz, mai mare decât zero',
			'settings.station.placeholderModeInvalid' => 'Trebuie să fie un nume de mod, de ex. USB, CW, FT8',
			'settings.station.simulatedSwitchAntennas' => 'Antene',
			'settings.station.simulatedSwitchRadios' => 'Porturi radio',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => 'Un număr întreg, de la ${min} la ${max}',
			'settings.station.switchLayout' => 'Configurație',
			'settings.station.switchLayoutDescription' => 'Pe ce parte a comutatorului sunt conectate radiourile tale.',
			'settings.station.switchLayoutRequired' => 'Alege cum este cablat comutatorul',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => 'Comutatorul a refuzat „${command}” (eroare ${code})',
			'settings.station.switchBusyTransmitting' => 'Acel port este în emisie — antena nu a fost schimbată',
			'settings.station.switchNoAntenna' => 'Niciuna',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => '${antennas} antene, ${radios} radiouri',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => '${antennas} antene, 1 radio',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 antenă, ${radios} radiouri',
			'settings.station.switchCommonPort' => 'Comun',
			'settings.station.dcnAddress' => 'Adresa dispozitivului',
			'settings.station.dcnAddressDescription' => 'Adresa setată din comutatoarele DIP ale modulului. Un modul cu relee coaxiale iese din fabrică cu adresa 2.',
			'settings.station.dcnAddressRequired' => 'Trebuie să fie o adresă de dispozitiv de la 1 la 99',
			'settings.station.switchPortLabel' => ({required Object port}) => 'Port ${port}',
			'settings.station.switchPortAutoHint' => 'urmează datele de bandă',
			'settings.station.switchPortTransmittingHint' => 'în emisie — nu se poate schimba acum',
			'settings.station.switchCurrentStateHeader' => 'Starea Curentă',
			'settings.station.switchCurrentStateDescription' => 'Pe ce antenă este acum fiecare port radio. Modificările se aplică imediat.',
			'settings.station.switchWiringHeader' => 'Cablare',
			'settings.station.switchWiringDescription' => 'Denumește fiecare port de antenă așa cum îl știi și alege care dintre antenele tale este conectată la el.',
			'settings.station.switchPortNamePlaceholder' => 'Numele dat de tine',
			'settings.station.switchPortAntenna' => 'Antenă',
			'settings.station.switchPortInhibitedHint' => 'emisie blocată',
			'settings.station.rotatorAxes' => 'Axe',
			'settings.station.rotatorAxesDescription' => 'Dacă rotorul se rotește doar în azimut sau și în elevație (un G-5500 sau similar).',
			'settings.station.rotatorAxesAzimuth' => 'Doar azimut',
			'settings.station.rotatorAxesAzimuthElevation' => 'Azimut și elevație',
			'settings.station.rotatorAzimuthOffset' => 'Decalaj de azimut',
			'settings.station.rotatorAzimuthOffsetDescription' => 'Grade de adăugat la ce citește controlerul, când zeroul lui nu este nordul adevărat. Rotirile sunt corectate corespunzător.',
			'settings.station.rotatorElevationOffset' => 'Decalaj de elevație',
			'settings.station.rotatorAzimuthMin' => 'Azimut minim',
			'settings.station.rotatorAzimuthMax' => 'Azimut maxim',
			'settings.station.rotatorAzimuthMaxDescription' => 'În gradele proprii ale controlerului. Peste 360 pentru un rotor cu suprapunere, care alege apoi rotirea mai scurtă.',
			'settings.station.rotatorElevationMin' => 'Elevație minimă',
			'settings.station.rotatorElevationMax' => 'Elevație maximă',
			'settings.station.rotatorElevationMaxDescription' => 'În gradele proprii ale controlerului. Peste 90 pentru un rotor care poate trece peste zenit.',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => 'Grade întregi, de la ${min} la ${max}',
			'settings.station.rotatorLimitsInvalid' => 'Limita minimă trebuie să fie sub cea maximă',
			'settings.station.rotatorPollInterval' => 'Interval de interogare (ms)',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'Cât de des este întrebat rotorul încotro este orientat. Lasă gol pentru ${fallback} ms.',
			'settings.station.rotatorAxesRequired' => 'Alege pe ce axe se rotește rotorul',
			'settings.station.rotatorRefused' => 'Controlerul a refuzat o comandă. Verifică dacă este setat în modul GS-232.',
			'settings.station.buddihexStuck' => 'Catargul s-a oprit înainte de poziția trimisă ultima dată. Verifică dacă îl blochează ceva, apoi rotește-l cu mai mult de 5° față de poziția curentă pentru a șterge acest mesaj.',
			'settings.station.buddihexCompassMissing' => 'Controlerul rotorului nu își găsește busola. Verifică legăturile busolei la placa controlerului.',
			'settings.station.buddihexCompassNotReady' => 'Busola rotorului nu este încă pregătită. Oprește și pornește controlerul dacă mesajul nu dispare.',
			'settings.station.buddihexCompassCalibration' => 'Busola rotorului nu a trecut verificarea calibrării la pornirea controlerului. Oprește și pornește controlerul pentru a o verifica din nou.',
			'settings.station.buddihexFault' => 'Controlerul rotorului raportează o defecțiune a busolei.',
			'settings.station.buddihexTroubleshooting' => 'Controlerul rotorului BuddiHex răspunde prin WiFi, pe portul UDP 4210:\n\n- **Pe propria lui rețea WiFi**, cea pe care o creează până când este configurat (numită ESP- urmat de șase litere și cifre), adresa lui este 192.168.4.1. Conectează mai întâi acest dispozitiv la acea rețea.\n- **Pe rețeaua ta WiFi**, după ce ai introdus-o în pagina web a controlerului, folosește adresa pe care i-a dat-o routerul: în lista lui de dispozitive, controlerul apare ca ESP- urmat de aceleași șase litere și cifre.\n- **Calibrează-i direcția după fiecare pornire**: îndreaptă antena spre nordul adevărat, apoi apasă Calibrate North în pagina web a controlerului. Uită calibrarea când este oprit și până atunci raportează direcția magnetică a busolei.\n- **Pe Mac, iPhone sau iPad**, Ham2K Power Logger are nevoie de acces la Rețeaua locală (Settings → Privacy & Security → Local Network).',
			'settings.station.rotctldRefused' => ({required Object code}) => 'rotctld a refuzat comanda (eroare Hamlib ${code}).',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'rotctld nu a putut citi încotro este orientat rotorul (eroare Hamlib ${code}).',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'rotctld a refuzat acea direcție, fiind dincolo de limitele rotorului (eroare Hamlib ${code}). Verifică limitele cu care a fost pornit rotctld.',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'rotctld nu a primit niciun răspuns de la rotor (eroare Hamlib ${code}). Verifică legătura rotorului cu calculatorul pe care rulează rotctld.',
			'settings.station.rotctldUnreadable' => 'Ceva răspunde pe acest port, dar nu așa cum răspunde rotctld. Verifică gazda și portul.',
			'settings.station.rotctldTroubleshooting' => 'Aceasta se conectează la un **daemon rotctld pe care îl rulezi tu**, nu direct la rotor — backend-ul Hamlib comunică cu controlerul și suportă majoritatea controlerelor.\n\n- **Daemonul trebuie să ruleze deja**, de ex. `rotctld -m 601 -r /dev/ttyUSB0` pentru un GS-232A. Găsește numărul de model al controlerului tău cu `rotctl -l`.\n- **De pe alt calculator**, permite portul 4533 prin firewall-ul acelui calculator. rotctld ascultă pe toate adresele, dacă nu este pornit cu `-T`.\n- **Portul** este 4533, dacă nu ai pornit daemonul cu `-t`.\n- Răspunde și **PstRotator**, cu **Gpredict** selectat ca tracker și Tracking activat.\n- Rotirile merg doar până la limitele impuse de rotctld, pe care le raportează singur — setează-le cu `-C min_az=…,max_az=…` când îl pornești. Decalajele de aici sunt pentru un controler al cărui zero nu este nordul adevărat.',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} dispozitiv', few: '${count} dispozitive', other: '${count} de dispozitive', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => 'Se caută sateliți',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => 'Se caută · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} satelit', few: '${count} sateliți', other: '${count} de sateliți', ), 
			'settings.station.everywareUser' => 'Utilizator',
			'settings.station.everywareUserDescription' => 'Doar când serverul cere autentificare. Altfel, lasă câmpul gol.',
			'settings.station.everywarePassword' => 'Parolă',
			'settings.station.everywareNeedsLogin' => 'Acest server cere un utilizator și o parolă.',
			'settings.station.everywareLoginRefused' => 'Serverul a refuzat acest utilizator și această parolă.',
			'settings.station.everywareServerOffline' => 'Conectează mai întâi serverul său Everyware.',
			'settings.station.everywareRotorUnreachable' => 'Serverul nu poate accesa controlerul acestui rotor.',
			'settings.station.everywareDeviceGone' => 'Serverul nu mai are acest dispozitiv.',
			'settings.station.everywareNoDirectionOpen' => 'Toate direcțiile sunt blocate de un alt comutator.',
			'settings.station.everywarePositionLocked' => ({required Object position}) => 'Poziția ${position} este blocată de un alt comutator.',
			'settings.station.everywareDevicesHeader' => 'Dispozitive',
			'settings.station.everywareDevicesDescription' => 'Fiecare dispozitiv activat devine un echipament separat, în această listă și în fiecare panou. Dezactivarea lui îl elimină.',
			'settings.station.everywareDevicesDisconnected' => 'Conectează-te pentru a vedea rotoarele și comutatoarele acestui server.',
			'settings.station.everywareDevicesLastSeen' => 'Neconectat: acestea sunt dispozitivele pe care le avea serverul la ultima conectare.',
			'settings.station.everywareKindRotor' => 'Rotor',
			'settings.station.everywareKindSwitch' => 'Comutator',
			'settings.station.everywareKindMap' => 'Comutator direcțional',
			'settings.station.everywareKindBand' => 'Comutator de bandă',
			'settings.station.everywareKindBank' => 'Grup de comutatoare pornit/oprit, încă nesuportat',
			'settings.station.everywareKindStack' => 'Stack, încă nesuportat',
			'settings.station.everywareFollowHeader' => 'Comutare Automată',
			'settings.station.everywareFollowRadio' => 'Urmărește',
			'settings.station.everywareFollowRadioA' => 'Radio A',
			'settings.station.everywareFollowRadioB' => 'Radio B (SO2R)',
			'settings.station.everywareFollowBand' => 'Urmează banda radioului',
			'settings.station.everywareFollowBandDescription' => 'Alege poziția care acoperă frecvența radioului principal ori de câte ori aceasta se schimbă. Și ceilalți care partajează stația văd comutarea.',
			'settings.station.everywareFollowBearing' => 'Îndreaptă spre stația lucrată',
			'settings.station.everywareFollowBearingDescription' => 'Alege direcția cea mai apropiată de stația din câmpul de indicativ ori de câte ori aceasta se schimbă. Și ceilalți care partajează stația văd comutarea.',
			'settings.station.everywareTroubleshooting' => 'Aceasta se conectează la un **server GH Everyware**, programul care partajează în rețea rotoarele și comutatoarele Green Heron ale unei stații.\n\n- **Portul** este 17220, dacă serverul nu a fost configurat pe altul. Din afara rețelei stației, routerul trebuie să redirecționeze acel port către calculatorul serverului.\n- **Utilizator și parolă** doar când serverul are autentificarea utilizatorilor activată. Altfel lasă-le pe amândouă goale.\n- **Serverul acceptă un număr limitat de clienți**, patru dacă nu s-a setat altfel. Când este plin, închide alt client și conectează-te din nou.\n- După conectare, bifează sub **Dispozitive** rotoarele și comutatoarele pe care le vrei. Fiecare devine un echipament separat, în această listă și în fiecare panou.\n- **Alți operatori pot partaja stația.** Când rotești un rotor sau comuți o antenă aici, se schimbă pentru toată lumea.',
			'settings.station.pstRotatorTroubleshooting' => 'PstRotator răspunde doar după ce este configurat pentru asta și altfel nu spune absolut nimic:\n\n- **Activează UDP Control** din meniul Setup al PstRotator.\n- **Potrivește portul**: Communication → UDP Control Port, 12000 dacă nu a fost schimbat. PstRotator răspunde pe portul imediat următor (12001), care trebuie să fie liber pe acest dispozitiv.\n- **Conectează PstRotator la controlerul lui.** Până atunci, nu răspunde nimic prin UDP.\n- **Permite-l prin firewall** pe PC-ul care rulează PstRotator și pe acest dispozitiv, care ascultă răspunsurile.\n- **Pe un Mac, iPhone sau iPad**, Ham2K Power Logger are nevoie de acces la rețeaua locală (Settings → Privacy & Security → Local Network).',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => 'Starea Curentă: ${position}',
			'settings.station.rotatorDisconnected' => 'deconectat',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '${degrees}° azimut',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '${degrees}° az',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '${degrees}° elevație',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '${degrees}° el',
			'settings.station.rotatorNoReading' => 'Se așteaptă ca controlerul să-și raporteze poziția…',
			'settings.station.rotatorNotResponding' => 'nu răspunde',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => 'Se rotește spre ${heading}, cât permit limitele acestui rotor',
			'settings.station.rotatorTargetAzimuth' => 'Rotește la azimutul',
			'settings.station.rotatorTargetAzimuthShort' => 'Rotește la az',
			'settings.station.rotatorTargetElevation' => 'Rotește la elevația',
			'settings.station.rotatorTargetElevationShort' => 'Rotește la el',
			'settings.station.rotatorAzimuthInvalid' => 'Trebuie să fie între 0 și 360',
			'settings.station.rotatorElevationInvalid' => 'Trebuie să fie între 0 și 180',
			'settings.station.rotatorTurn' => 'Rotește',
			'settings.station.rotatorStop' => 'Stop',
			'settings.station.amplifierDisconnected' => 'Deconectat',
			'settings.station.amplifierOperate' => 'Operare',
			'settings.station.amplifierStandby' => 'Standby',
			'settings.station.amplifierAntenna' => ({required Object port}) => 'Ant ${port}',
			'settings.station.amplifierLevelLow' => 'Mică',
			'settings.station.amplifierLevelMid' => 'Medie',
			'settings.station.amplifierLevelHigh' => 'Mare',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W, SWR ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => 'fără bandă',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => 'Alarmă: ${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model}: ${reading}',
			'settings.station.amplifierOff' => 'Oprit sau nu răspunde',
			'settings.station.amplifierWaiting' => 'Se așteaptă ca amplificatorul să raporteze…',
			'settings.station.amplifierHeldOn' => 'Ținut pornit de acest calculator. Cât timp durează asta, propriul lui comutator de alimentare nu îl poate opri: folosește butonul Oprește.',
			'settings.station.amplifierKeyOperate' => 'Operare',
			'settings.station.amplifierKeyStandby' => 'Standby',
			'settings.station.amplifierKeyTune' => 'Acord',
			'settings.station.amplifierKeyAntenna' => 'Antenă',
			'settings.station.amplifierKeyInput' => 'Intrare',
			'settings.station.amplifierKeyLevel' => 'Nivel de Putere',
			'settings.station.amplifierKeyBandDown' => 'Bandă în Jos',
			'settings.station.amplifierKeyBandUp' => 'Bandă în Sus',
			'settings.station.amplifierPowerOn' => 'Pornește',
			'settings.station.amplifierPowerOff' => 'Oprește',
			'settings.station.amplifierPowerUnsupported' => 'Această conexiune nu poate porni amplificatorul. Pentru asta e nevoie de linia DTR a portului propriu al amplificatorului, pe un calculator.',
			'settings.station.amplifierPowerFailed' => 'Portul nu și-a schimbat linia DTR.',
			'settings.station.amplifierPowerDisconnected' => 'Neconectat, așa că nu s-a trimis nimic la amplificator.',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'Alarmă amplificator',
			'settings.station.amplifierWarnings.noAntenna' => 'Nicio antenă selectată',
			'settings.station.amplifierWarnings.antennaSwr' => 'SWR mare la antenă',
			'settings.station.amplifierWarnings.noBand' => 'Nicio bandă validă',
			'settings.station.amplifierWarnings.powerLimit' => 'Limită de putere depășită',
			'settings.station.amplifierWarnings.overheating' => 'Supraîncălzire',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'Tuner indisponibil',
			'settings.station.amplifierWarnings.tuningWithoutPower' => 'Acord fără putere',
			'settings.station.amplifierWarnings.tunerBypassed' => 'Tuner în bypass',
			'settings.station.amplifierWarnings.heldByRemote' => 'Ținut pornit de la distanță',
			'settings.station.amplifierWarnings.combinerOverheating' => 'Supraîncălzire combinator',
			'settings.station.amplifierWarnings.combinerFault' => 'Defect combinator',
			'settings.station.amplifierWarnings.generic' => 'Avertisment',
			'settings.station.amplifierAlarms.swr' => 'SWR peste limită',
			'settings.station.amplifierAlarms.protection' => 'Protecție declanșată',
			'settings.station.amplifierAlarms.overdrive' => 'Intrare supraexcitată',
			'settings.station.amplifierAlarms.overheating' => 'Supraîncălzire',
			'settings.station.amplifierAlarms.combinerFault' => 'Defect combinator',
			'settings.station.amplifierAlarms.generic' => 'Declanșat',
			'settings.station.configUnreadable' => 'Setările salvate ale acestui radio nu au putut fi citite. Deschide-i setările și introdu-le din nou sau elimină-l și adaugă-l din nou.',
			'settings.station.serialUnavailableHere' => 'Porturile seriale nu sunt disponibile pe iPhone sau iPad. Conectează acest radio prin Bluetooth sau prin rețea.',
			'settings.station.transportUnavailableHere' => 'Conexiunea acestui radio nu este disponibilă pe acest dispozitiv.',
			'settings.station.autoConnectHeld' => 'Această aplicație a încetat să răspundă ultima dată când s-a conectat la acest radio, așa că de data aceasta nu s-a conectat singură. Apasă Conectează pentru a încerca din nou.',
			'settings.offlineData.title' => 'Date Offline',
			'settings.offlineData.noFiles' => 'Niciun fișier de date',
			'settings.offlineData.noFilesDescription' => 'Activează extensii de activitate sau de căutare pentru a le descărca aici datele offline.',
			'settings.offlineData.refresh' => 'Actualizează',
			'settings.offlineData.refreshing' => 'Se actualizează…',
			'settings.offlineData.updateAll' => 'Actualizează Tot',
			'settings.offlineData.updatingAll' => 'Se actualizează toate fișierele de date…',
			'settings.offlineData.neverDownloaded' => 'Nedescărcat niciodată',
			'settings.offlineData.updatedJustNow' => 'Actualizat chiar acum',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => 'Actualizat cu ${days}z în urmă',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => 'Actualizat cu ${days}z ${hours}h în urmă',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => 'Actualizat cu ${hours}h în urmă',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => 'Actualizat cu ${hours}h ${minutes}min în urmă',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => 'Actualizat cu ${minutes}min în urmă',
			'settings.offlineData.lastDownloadRefused' => ({required Object imported, required Object existing}) => 'Ultima descărcare avea doar ${imported} din ${existing} înregistrări și nu a fost folosită. Actualizează pentru a o accepta.',
			'settings.offlineData.extensionsSection' => 'Extensii',
			'settings.profiles.notSet' => 'Nesetat',
			'settings.profiles.personalInfo' => 'Informații Personale',
			'settings.profiles.personalInfoNote' => 'Acestea pot fi incluse în jurnalele generate când sunt relevante pentru trimiteri',
			'settings.profiles.name' => 'Nume',
			'settings.profiles.email' => 'E-mail',
			'settings.profiles.club' => 'Club',
			'settings.profiles.arrlSection' => 'Secțiune ARRL',
			'settings.profiles.racSection' => 'Secțiune RAC',
			'settings.profiles.section' => 'Secțiune',
			'settings.search.clear' => 'Șterge',
			'settings.search.hint' => 'Caută în preferințe',
			'settings.developer.developerModeDescription' => 'Activează avertismentele pentru dezvoltatori, jurnalele de depanare și instrumentele.',
			'settings.developer.experiments' => 'Experimente',
			'settings.developer.showIdleMetrics' => 'Afișează metricile de inactivitate',
			'settings.developer.showIdleMetricsDescription' => 'Afișează în bara de stare cât de inactiv a fost motorul de extensii în ultima secundă. Atinge-l pentru mediile pe 10 și 60 de secunde.',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '${percent}% inactiv',
			'settings.developer.idleMetricsAverages' => 'Medie inactivitate:',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}s ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} activat', few: '${count} activate', other: '${count} activate', ), 
			'settings.developer.patchTrack' => 'Track de Code Push',
			'settings.developer.patchTrackDescription' => 'Ce track de actualizări de cod over-the-air urmează acest dispozitiv. Track-urile mai îndrăznețe primesc remedierile mai devreme, mai puțin testate. Actualizările de cod se aplică la următoarea repornire.',
			'settings.developer.trackStable' => 'Stabil',
			'settings.developer.trackUnstable' => 'Instabil',
			'settings.developer.trackBleeding' => 'În dezvoltare',
			'settings.developer.checkingTrack' => ({required Object track}) => 'Se caută o actualizare de cod pe „${track}”…',
			'settings.developer.patchDownloaded' => 'Actualizarea de cod a fost descărcată — repornește aplicația pentru a o aplica.',
			'settings.developer.noNewPatch' => ({required Object track}) => 'Nicio actualizare de cod nouă pe „${track}”.',
			'settings.developer.noPatchInstalled' => 'Nicio actualizare de cod instalată — rulează binarul versiunii lansate.',
			'settings.developer.runningPatch' => ({required Object patch}) => 'Rulează actualizarea de cod #${patch}.',
			'settings.developer.deepLinks' => 'Linkuri directe',
			'settings.developer.registerUrlSchemes' => 'Înregistrează schemele URL',
			'settings.developer.registerUrlSchemesDescription' => 'Permite linkurilor com.ham2k:// să deschidă această copie a aplicației',
			'settings.developer.registerUrlSchemesDone' => 'Această copie deschide acum linkurile com.ham2k://',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => 'Nu s-a putut înregistra: ${error}',
			'settings.developer.diagnostics' => 'Diagnosticare',
			'settings.developer.importExport' => 'Import / Export',
			'settings.developer.systemInformation' => 'Informații Sistem',
			'settings.developer.appVersion' => 'Versiunea Aplicației',
			'settings.developer.dataFolder' => 'Dosarul de Date',
			'settings.developer.worktree' => 'Worktree',
			'settings.developer.launchedAt' => 'Pornire',
			'settings.developer.loading' => '(se încarcă…)',
			'settings.developer.panelLoadFailed' => 'Nu s-a putut încărca acest panou de setări.',
			'settings.developer.extDevServer' => 'Server de Dezvoltare Extensii',
			'settings.developer.extensionSettings' => 'Setări Extensii',
			'settings.developer.extDevServerDescription' => 'Încarcă extensii de pe un server de dezvoltare din rețeaua ta și le reîncarcă la fiecare salvare.',
			'settings.developer.extDevServerAddress' => 'Adresa serverului',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => 'Conectează',
			'settings.developer.extDevServerDisconnect' => 'Deconectează',
			'settings.developer.extDevServerConnecting' => 'Se conectează…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Se servește ${count} extensie: ${keys}', few: 'Se servesc ${count} extensii: ${keys}', other: 'Se servesc ${count} de extensii: ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => 'Neconectat',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => 'Ultima reîncărcare: ${key} la ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} extensie nu se compilează', few: '${count} extensii nu se compilează', other: '${count} de extensii nu se compilează', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'Neîncărcate de pe server: ${reasons}',
			'settings.developer.extDevLink' => 'Instrumente de dezvoltare pe acest calculator',
			'settings.developer.extDevLinkListening' => ({required Object port}) => 'h2kext-dev, rulat în dosarul unei extensii, cere aici încărcarea ei (portul ${port}).',
			'settings.developer.extDevLinkStarting' => 'Se pregătește ascultarea instrumentelor de dezvoltare…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => 'Instrumentele de dezvoltare nu pot ajunge la această aplicație: porturile ${ports} sunt toate ocupate.',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => 'Instrumentele de dezvoltare nu pot ajunge la această aplicație: portul ${port} este ocupat.',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => 'Instrumentele de dezvoltare nu pot ajunge la această aplicație: ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => 'Rulezi o extensie din ${tool}?',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object keys, required Object dir}) => '${tool} cere să încarce ${keys} din ${dir} și să o reîncarce la fiecare salvare.',
			'settings.developer.extDevLinkWarning' => 'Rulează până la închiderea aplicației, cu tot ce poate face o extensie instalată. Permite-o doar dacă ai pornit-o chiar tu.',
			'settings.developer.extDevLinkAllow' => 'Permite',
			'settings.developer.extDevLinkDeny' => 'Nu Permite',
			'settings.developer.catalog' => 'Catalog de Extensii',
			'settings.developer.catalogSearchTracks' => 'Track-uri de Căutare în Catalog',
			'settings.developer.catalogSearchStable' => 'Doar Stabile',
			'settings.developer.catalogSearchUnstable' => 'Instabile sau mai bune',
			'settings.developer.catalogSearchBleeding' => 'În dezvoltare sau mai bune',
			'settings.about.notices' => 'Notificări și Mesaje',
			'settings.about.noticesDescription' => 'Anunțuri și mesaje de stare',
			'settings.about.releaseNotes' => 'Note de Versiune',
			'settings.about.copiedVersion' => 'Detaliile versiunii au fost copiate în clipboard',
			'settings.about.credits' => 'Credite',
			'settings.about.creditsDescription' => 'Oamenii care fac această aplicație',
			'settings.credits.title' => 'Credite',
			'settings.credits.createdBy' => ({required Object callsign}) => 'Creat de ${callsign}',
			'settings.credits.openSource' => ({required Object app}) => '${app} este Open Source',
			'settings.credits.checkOutCode' => 'Consultă codul și contribuie pe GitHub!',
			'settings.credits.teamPoLo' => 'Echipa PoLo',
			'settings.credits.creator' => 'Creator și Dezvoltator Principal',
			'settings.credits.developer' => 'Dezvoltator',
			'settings.credits.leadSupport' => 'Suport principal și Documentație',
			'settings.credits.moreContributors' => 'Mai mulți colaboratori',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'Contribuitor Cod: ${contributions}',
			'settings.credits.documentation' => 'Documentație',
			'settings.panels.settings' => 'Preferințele Aplicației',
			'settings.panels.settingsDescription' => 'Fă aplicația să funcționeze cum vrei',
			'settings.panels.commonSettings' => 'Preferințe Comune',
			'settings.panels.syncDescription' => 'Fă backup și sincronizează-ți jurnalele între dispozitive',
			'settings.panels.accountsDescription' => 'Date de acces la servicii, date offline și altele',
			'settings.panels.extensions' => 'Extensii și Funcții',
			'settings.panels.extensionsDescription' => 'Activități, concursuri, panouri de bord și alte funcții',
			'settings.panels.profilesDescription' => 'Indicativul operatorului și profilul stației',
			'settings.panels.stationProfiles' => 'Profiluri de Stație',
			'settings.panels.developerSettings' => 'Setări pentru Mod Dezvoltator',
			'settings.panels.developerSettingsDescription' => 'Instrumente de depanare și dezvoltare',
			'settings.panels.about' => 'Despre',
			'settings.panels.aboutDescription' => 'Versiune, credite și informații legale',
			'settings.panels.unavailableTitle' => 'Unele setări nu sunt disponibile',
			'settings.panels.unavailableText' => 'Mediul de rulare a extensiilor nu a pornit, așa că lipsesc setările oferite de extensii.',
			'settings.panels.station' => 'Configurația Stației',
			'settings.panels.stationDescription' => 'Control CAT și alte opțiuni',
			'settings.panels.peers' => 'Alte Dispozitive',
			'settings.panels.peersDescription' => 'Conectează-te la alte dispozitive din apropiere',
			'settings.showMoreSettings' => 'Afișează mai multe setări',
			'settings.gridPrecision' => 'Precizia Grilei',
			'settings.gridPrecisionOpts.six' => '6 cifre (FN31pr)',
			'settings.gridPrecisionOpts.eight' => '8 cifre (FN31pr55)',
			'settings.gridPrecisionDescription.six' => '6 cifre',
			'settings.gridPrecisionDescription.eight' => '8 cifre',
			'settings.systemLists.currentRadio' => 'Radioul Curent',
			'settings.systemLists.radioForPosition' => ({required Object position}) => 'Radio pentru Poziția ${position}',
			'settings.systemLists.currentRadioPhrase' => 'radioul principal configurat',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => 'radioul selectat pentru poziția ${position}',
			'commands.enableSyncFirst' => 'Activează mai întâi sincronizarea în Setări.',
			'commands.fullResyncStarted' => 'Resincronizarea completă a început — mai întâi s-a făcut un backup al datelor locale.',
			'commands.noDataFilesMatched' => ({required Object target}) => 'Niciun fișier de date nu corespunde cu „${target}”.',
			'commands.reloadFailed' => ({required Object error}) => 'Reîncărcarea a eșuat: ${error}',
			'commands.reloadingAll' => 'Se reîncarcă toate fișierele de date…',
			'commands.reloadingTarget' => ({required Object target}) => 'Se reîncarcă fișierele de date ${target}…',
			'commands.updatingAllDataFiles' => 'Se caută actualizări pentru fiecare fișier de date…',
			'commands.updatingDataFiles' => ({required Object names}) => 'Se caută actualizări pentru ${names}…',
			'commands.updateDataFilesFailed' => ({required Object error}) => 'Actualizarea a eșuat: ${error}',
			'commands.appUpdatesNotChecked' => 'Acest build nu caută actualizări',
			'commands.appUpToDate' => 'Aplicația este la zi',
			'commands.appUpdateCheckFailed' => 'Nu s-a putut verifica dacă există actualizări ale aplicației',
			'commands.appUpdateNotOpened' => 'Există o actualizare, dar pagina ei din magazin nu s-a deschis',
			'commands.noCatalogExtensions' => 'Nicio extensie instalată din catalog',
			'commands.extensionCheckFailed' => 'Nu s-a putut accesa catalogul de extensii',
			'commands.extensionCheckUnderWay' => 'Catalogul de extensii se verifică deja — încearcă din nou peste câteva clipe',
			'commands.extensionsUpToDate' => 'Extensiile sunt la zi',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'O extensie instalată a fost înlocuită — vezi notificarea ei', few: '${count} extensii instalate au fost înlocuite — vezi notificările lor', other: '${count} de extensii instalate au fost înlocuite — vezi notificările lor', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} actualizare de extensie găsită', few: '${count} actualizări de extensii găsite', other: '${count} de actualizări de extensii găsite', ), 
			'commands.unknownExperiment' => ({required Object token}) => 'Experiment necunoscut „${token}”',
			'commands.experimentEnabled' => ({required Object name}) => '${name} activat',
			'commands.experimentDisabled' => ({required Object name}) => '${name} dezactivat',
			'commands.sentryTestSent' => 'Raportul de eroare de test a fost trimis la Sentry',
			'commands.idleMetricsEnabled' => 'Metricile de inactivitate sunt activate în bara de stare',
			'commands.idleMetricsDisabled' => 'Metricile de inactivitate sunt dezactivate',
			'commands.sentryTestLocalOnly' => 'Sentry este dezactivat în acest build — eroarea de test a fost înregistrată doar local',
			'commands.noOperationOpen' => 'Această comandă necesită o operațiune deschisă',
			'commands.notInChasing' => 'Vânătoarea înregistrează în afara oricărei operațiuni, deci comanda nu are nimic de schimbat',
			'commands.operatorNotInChasing' => 'Vânătoarea înregistrează în afara oricărei operațiuni: setează-i operatorul în Stația de Vânătoare',
			'commands.unknownSegmentKind' => ({required Object kind}) => 'Nu știu cum să marchez „${kind}”',
			'commands.goUnavailable' => ({required Object place}) => '${place} nu este activat în această aplicație',
			'commands.goUnknown' => ({required Object to}) => 'Nu știu cum să ajung la „${to}”',
			'commands.goBlocked' => 'Închide mai întâi dialogul deschis',
			'commands.operationAlreadyStarted' => 'Această operațiune are deja un marcaj de început',
			'commands.couldNotOpenLocation' => 'Pauza a fost adăugată, dar ecranul de locație nu a putut fi deschis',
			'commands.noTestOperations' => 'Nicio operațiune de test de eliminat',
			'commands.purgeTestsUnavailable' => 'PURGETESTS trebuie să afișeze un dialog de confirmare, care nu este disponibil aici',
			'commands.syncAllUnavailable' => 'SYNCALL trebuie să afișeze un dialog de confirmare, care nu este disponibil aici',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'A fost eliminată ${count} operațiune de test', few: 'Au fost eliminate ${count} operațiuni de test', other: 'Au fost eliminate ${count} de operațiuni de test', ), 
			'commands.purgeTestsSomeFailed' => ({required Object purged, required Object total}) => 'Au fost eliminate ${purged} din ${total} operațiuni de test — restul au eșuat; încearcă din nou PURGETESTS',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'A fost eliminat ${count} contact de test fără operațiune', few: 'Au fost eliminate ${count} contacte de test fără operațiune', other: 'Au fost eliminate ${count} de contacte de test fără operațiune', ), 
			'commands.purgeTestsContactsFailed' => 'Operațiunile de test au fost eliminate, dar eliminarea contactelor de test fără operațiune a eșuat; încearcă din nou PURGETESTS',
			'commands.purgeTestsNothingToDo' => 'Nu a fost eliminat nimic',
			'commands.receivedPurgesSomeFailed' => ({required Object removed, required Object total}) => 'Au fost eliminate ${removed} din ${total} operațiuni de test — restul au eșuat; încearcă din nou Revizuiește',
			'commands.receivedPurgesFailed' => 'Nu s-au putut elimina acele operațiuni de test — încearcă din nou Revizuiește',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} operațiune de test a fost eliminată pe alt dispozitiv', few: '${count} operațiuni de test au fost eliminate pe alt dispozitiv', other: '${count} de operațiuni de test au fost eliminate pe alt dispozitiv', ), 
			'commands.receivedPurgesReview' => 'Revizuiește',
			'commands.settingOn' => 'Pornit',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'Oprit',
			'commands.settingEmpty' => '(gol)',
			'commands.settingSecretSet' => '(setat)',
			'commands.settingSecretUnset' => '(nesetat)',
			'commands.settingSelectedCount' => ({required Object count}) => '${count} selectate',
			'commands.settingExpectsOnOff' => 'on sau off',
			'commands.settingExpectsOneOf' => ({required Object choices}) => 'una dintre: ${choices}',
			'commands.settingExpectsNumber' => 'un număr',
			'commands.settingVanished' => ({required Object label}) => '„${label}” nu mai este disponibil',
			'commands.noCwKeyer' => 'Niciun radio conectat nu poate manipula CW',
			'commands.noKeyer' => 'Niciun radio conectat nu poate manipula CW sau reda memorii vocale',
			'commands.keyerNeedsOperation' => 'Deschide o operațiune pentru a folosi keyer-ul CW',
			'commands.esmExperimentOff' => '„Enter trimite mesaje” este oprit — activează-l cu EXP ESM',
			'commands.cwSending' => ({required Object text}) => 'Se trimite CW: ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'Mesaj CW F${n}: ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'Mesajul CW F${n} nu a fost trimis: extensiile nu sunt pregătite',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => 'Mesaj fonie M${n}: ${error}',
			'commands.voiceMessageNotRendered' => 'extensiile nu sunt pregătite',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => 'Nu s-a trimis nimic: Radio ${radio} nu poate emite asta',
			'commands.opStyleUnknown' => ({required Object opStyle}) => 'Nu este un stil de operare: ${opStyle}',
			'commands.opStyleTrackingOff' => 'Urmărirea Run/S&P este dezactivată — activeaz-o în Setări › Logare',
			'commands.opStyleNeedsOperation' => 'Deschide o operațiune pentru a seta Run sau S&P',
			'commands.so2rNoRadioB' => 'Nu s-a trimis nimic: alege un Radio B în Configurația Stației pentru a trimite din acest set',
			'commands.swapExperimentOff' => 'SO2R este oprit — activează-l cu EXP SO2R',
			'commands.swapNeedsOperation' => 'Deschide o operațiune pentru a inversa radiourile',
			'commands.swapNoRadioB' => 'Nimic inversat: alege un Radio B în Configurația Stației',
			'commands.swapEditing' => 'Nimic inversat: termină mai întâi editarea contactului',
			'commands.swapOnAir' => ({required Object radio}) => 'Nimic inversat: Radio ${radio} este în emisie',
			'commands.swapKeyerBusy' => ({required Object radio}) => 'Nimic inversat: Radio ${radio} are mesaje în curs sau în așteptare',
			'commands.swapLocked' => 'Nimic inversat: această operațiune nu poate primi modificări acum',
			'commands.swapDone' => 'Radiourile A și B au fost inversate',
			'commands.swapNotConnected' => ({required Object radio}) => 'Inversate, dar Radio ${radio} nu este conectat și nu s-a mutat',
			'commands.swapNoneConnected' => 'Inversate, dar niciun radio nu este conectat, așa că niciunul nu s-a mutat',
			'commands.swapSplitDone' => 'A și B inversate',
			'commands.swapSplitOnAir' => 'Nimic inversat: radioul este în emisie',
			'commands.swapNothing' => 'Nimic de inversat: split-ul este oprit',
			'commands.settingNotStored' => ({required Object label}) => '„${label}” nu a acceptat această valoare',
			'commandDialog.hint' => 'Caută indicative sau tastează o comandă',
			'commandDialog.noResults' => ({required Object text}) => 'Nimic nu se potrivește cu „${text}”',
			'commandDialog.sectionCommands' => 'Comenzi',
			'commandDialog.sectionGoTo' => 'Mergi la',
			'commandDialog.sectionOperations' => 'Operațiuni',
			'commandDialog.goHome' => 'Acasă',
			'commandDialog.goSettings' => 'Setări',
			'commandDialog.goNewOperation' => 'Operațiune nouă',
			'commandDialog.sectionSuggestions' => 'Încearcă',
			'commandDialog.lookingUp' => 'Se caută indicativul…',
			'commandDialog.blockedByPane' => 'Nu se pot folosi comenzi cât timp un panou sau un dialog este deschis',
			'sets.newFolder' => 'Dosar Nou',
			'sets.deleteFolder' => 'Șterge Dosarul',
			'sets.deleteFolderConfirm' => ({required Object name}) => 'Ștergi dosarul ${name}? Conținutul lui se mută cu un nivel mai sus.',
			'sets.rename' => 'Redenumește',
			'sets.duplicate' => 'Duplică',
			'sets.duplicateName' => ({required Object name}) => '${name} (copie)',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => 'Nu s-a putut duplica ${name}: ${error}',
			'sets.moveTo' => 'Mută în…',
			'sets.moveTitle' => ({required Object name}) => 'Mută ${name} în',
			'sets.topLevel' => 'Nivelul de sus',
			'sets.export' => 'Exportă…',
			'sets.import' => 'Importă…',
			'sets.delete' => 'Șterge…',
			'sets.deleteSet' => 'Șterge Setul',
			'sets.deleteConfirm' => ({required Object name}) => 'Ștergi ${name}? Această acțiune nu poate fi anulată.',
			'sets.deleteFailed' => ({required Object name, required Object error}) => 'Nu s-a putut șterge ${name}: ${error}',
			'sets.inUse' => 'În uz',
			'sets.actions' => ({required Object name}) => 'Acțiuni pentru ${name}',
			'sets.empty' => 'Dosar gol',
			'sets.exported' => ({required Object location}) => 'Salvat în ${location}',
			'sets.exportedNamed' => ({required Object names}) => 'S-au salvat ${names}',
			'sets.exportFailed' => ({required Object error}) => 'Nu s-a putut exporta: ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'Nu s-a putut deschide fișierul: ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => 'Nu s-a putut importa ${filename}: ${error}',
			'sets.imported' => ({required Object name}) => 'S-a importat ${name}',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} nu este un set pe care această aplicație îl poate citi: ${problem}',
			'sets.problemUnreadable' => 'nu este un fișier de set',
			'sets.problemWrongKind' => 'conține un alt tip de set',
			'sets.problemNewerVersion' => 'a fost scris de o versiune mai nouă a aplicației',
			'sets.problemMalformed' => 'părți din el sunt deteriorate',
			'sets.extensionsFolder' => 'Extensii',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name} vine din extensia ${extension}.\nPentru a face modificări, duplică-l în ${manage} și folosește copia.',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'S-a importat ${name}, cu ${n} problemă', few: 'S-a importat ${name}, cu ${n} probleme', other: 'S-a importat ${name}, cu ${n} de probleme', ), 
			'sets.problems' => 'Probleme…',
			'sets.problemsTitle' => ({required Object name}) => 'Probleme în ${name}',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${n} problemă', few: '${n} probleme', other: '${n} de probleme', ), 
			'themes.label' => 'Temă de Culori',
			'themes.title' => 'Teme',
			'themes.manage' => 'Gestionează Temele…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'Tema Mea',
			'themes.fileLabel' => 'Temă Ham2K',
			'themes.fileStem' => 'Temă',
			'themes.missing' => 'Această temă nu este pe acest dispozitiv',
			'themes.modeFixed.light' => 'Această temă este întotdeauna în Mod Luminos',
			'themes.modeFixed.dark' => 'Această temă este întotdeauna în Mod Întunecat',
			'themes.replaceTitle' => 'Înlocuiește Tema',
			'themes.replaceText' => ({required Object name}) => 'Ai deja ${name}. O înlocuiești cu acest fișier sau le păstrezi pe amândouă?',
			'themes.replace' => 'Înlocuiește',
			'themes.keepBoth' => 'Păstrează Ambele',
			'themes.allLayouts' => 'Temă de Culori pentru Toate Aspectele',
			'themes.overrideOption' => 'Suprascrie…',
			'themes.overrideEdit' => 'Editează Suprascrierea…',
			'themes.overrideTitle' => ({required Object name}) => 'Suprascrierea Temei ${name}',
			'themes.overrideColors' => 'Culori',
			'themes.overrideColorsHelp' => 'Setează culori și ajustează-le cum face un fișier de temă, peste tema și modul alese mai sus.',
			'themes.overrideUnreadable' => 'Din acest text nu se poate citi o suprascriere.',
			'keyboardShortcuts.title' => 'Scurtături de Tastatură',
			'keyboardShortcuts.description' => 'Personalizează asocierile tastelor',
			'keyboardShortcuts.search' => 'Caută comenzi și taste',
			'keyboardShortcuts.sets.label' => 'Set de Scurtături',
			'keyboardShortcuts.sets.title' => 'Seturi de Scurtături de Tastatură',
			'keyboardShortcuts.sets.manage' => 'Gestionează Seturile de Scurtături…',
			'keyboardShortcuts.sets.appDefaults' => 'Implicitele Aplicației',
			'keyboardShortcuts.sets.carriedName' => 'Scurtăturile Mele',
			'keyboardShortcuts.sets.appDefaultsLocked' => 'Implicitele Aplicației sunt tastele proprii ale aplicației. Pentru a le schimba, duplică Implicitele Aplicației în Gestionează Seturile de Scurtături… și folosește copia.',
			'keyboardShortcuts.sets.fileLabel' => 'Scurtături de tastatură Ham2K',
			'keyboardShortcuts.sets.fileStem' => 'Scurtături de Tastatură',
			'keyboardShortcuts.resetAll' => 'Resetează Tot',
			'keyboardShortcuts.resetAllTitle' => 'Resetezi toate scurtăturile?',
			'keyboardShortcuts.resetAllBody' => 'Fiecare comandă revine la tastele ei implicite, iar tastele asociate comenzilor tastate sunt eliminate.',
			'keyboardShortcuts.resetAllKeepsMidi' => 'Comenzile își păstrează controalele MIDI asociate.',
			'keyboardShortcuts.reset' => 'Resetează',
			'keyboardShortcuts.noKey' => 'Nicio tastă',
			'keyboardShortcuts.changed' => 'Modificat',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} este asociată și cu ${commands}',
			'keyboardShortcuts.groupApp' => 'Aplicație',
			'keyboardShortcuts.groupKeying' => 'Manipulare',
			'keyboardShortcuts.groupStation' => 'Stație',
			'keyboardShortcuts.groupLogging' => 'Logare',
			'keyboardShortcuts.groupCommands' => 'Comenzi',
			'keyboardShortcuts.groupFixed' => 'Taste Fixe',
			'keyboardShortcuts.contextApp' => 'Oriunde',
			'keyboardShortcuts.contextLogView' => 'Vizualizările Operațiune, Vânătoare și Jurnale',
			'keyboardShortcuts.contextOperation' => 'Vizualizarea Operațiune, la manipularea unui radio prin CAT',
			'keyboardShortcuts.contextLogging' => 'În panoul de logare',
			'keyboardShortcuts.contextStation' => 'Vizualizările Operațiune și Vânătoare',
			'keyboardShortcuts.addCommand' => 'Adaugă o Comandă…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => 'Comandă necunoscută: ${command}',
			'keyboardShortcuts.command.commandDialog' => 'Deschide dialogul de comenzi',
			'keyboardShortcuts.command.toggleTheme' => 'Comută între luminos și întunecat',
			'keyboardShortcuts.command.toggleLanguage' => 'Comută între engleză și spaniolă',
			'keyboardShortcuts.command.fontScaleUp' => 'Text mai mare',
			'keyboardShortcuts.command.fontScaleDown' => 'Text mai mic',
			'keyboardShortcuts.command.fontScaleReset' => 'Dimensiune normală a textului',
			'keyboardShortcuts.command.densityLooser' => 'Aspect mai aerisit',
			'keyboardShortcuts.command.densityDenser' => 'Aspect mai dens',
			'keyboardShortcuts.command.densityAuto' => 'Densitate automată a aspectului',
			'keyboardShortcuts.command.find' => 'Caută în jurnal',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => 'Trimite mesajul ${n}',
			'keyboardShortcuts.command.keyboardMode' => 'Modul tastatură pornit sau oprit',
			'keyboardShortcuts.command.stopKeying' => 'Oprește trimiterea',
			'keyboardShortcuts.command.toggleStyle' => 'Comută între Run și S&P',
			'keyboardShortcuts.command.ptt' => 'PTT (apasă pentru a vorbi)',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R: ascultă ambele radiouri sau doar pe cel activ',
			'keyboardShortcuts.command.wipe' => 'Golește contactul în curs de logare',
			'keyboardShortcuts.command.nextSuggestion' => 'Următorul indicativ sugerat',
			'keyboardShortcuts.command.previousSuggestion' => 'Indicativul sugerat anterior',
			'keyboardShortcuts.command.vfoFineUp' => 'VFO în sus cu un pas fin',
			'keyboardShortcuts.command.vfoFineDown' => 'VFO în jos cu un pas fin',
			'keyboardShortcuts.command.vfoCoarseUp' => 'VFO în sus cu un pas mare',
			'keyboardShortcuts.command.vfoCoarseDown' => 'VFO în jos cu un pas mare',
			'keyboardShortcuts.command.spotsNext' => 'Următorul spot în sus pe bandă',
			'keyboardShortcuts.command.spotsPrevious' => 'Următorul spot în jos pe bandă',
			'keyboardShortcuts.command.spotsNextMult' => 'Următorul multiplicator nou în sus pe bandă',
			'keyboardShortcuts.command.spotsPreviousMult' => 'Următorul multiplicator nou în jos pe bandă',
			'keyboardShortcuts.fixed.callsign' => 'Tastarea indicativelor',
			'keyboardShortcuts.fixed.escape' => 'Oprește trimiterea, revino un pas sau închide',
			'keyboardShortcuts.fixed.enter' => 'Loghează contactul',
			'keyboardShortcuts.fixed.space' => 'Câmpul următor',
			'keyboardShortcuts.fixed.tab' => 'Câmpul următor sau anterior',
			'keyboardShortcuts.fixed.arrows' => 'Deplasare între câmpuri, controale și jurnal',
			'keyboardShortcuts.fixed.walk' => 'Parcurge jurnalul pagină cu pagină sau sari la capetele lui',
			'keyboardShortcuts.fixed.undo' => 'Anulează o golire sau o ștergere',
			'keyboardShortcuts.editor.addShortcut' => 'Adaugă Scurtătură',
			'keyboardShortcuts.editor.listening' => 'Apasă tastele pentru scurtătură…',
			'keyboardShortcuts.editor.listeningHint' => 'Esc oprește ascultarea',
			'keyboardShortcuts.editor.addMidi' => 'Adaugă Control MIDI',
			'keyboardShortcuts.editor.listeningMidi' => 'Apasă un buton pe controlerul tău MIDI…',
			'keyboardShortcuts.editor.midiNoController' => 'Niciun controler MIDI nu este conectat. Adaugă unul în Configurația Stației.',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'Acest control este asociat în setările proprii ale lui ${controller}, care au prioritate față de o scurtătură.',
			'keyboardShortcuts.editor.midiAlready' => 'Acest control este deja aici.',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => 'Acționa ${command}; la salvare se mută aici.',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => 'Adaugă',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} aparține câmpurilor de logare sau unui dialog și nu poate fi schimbată.',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => 'Cu ${keys} se tastează indicativele. Ține apăsat Cmd, Ctrl sau Alt împreună cu ea.',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => 'Sistemul poate prelua ${keys} înainte ca aplicația să o vadă.',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys} se tastează și în câmpul de indicativ, pentru comenzile de timp și etichetele de bandă. Dacă e asociată, scurtătura are prioritate acolo.',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} este deja una dintre tastele acestei comenzi.',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => 'Ia ${keys} de la „${command}”',
			'keyboardShortcuts.editor.resetDefault' => 'Resetează la Implicit',
			'keyboardShortcuts.editor.remove' => 'Elimină',
			'keyboardShortcuts.editor.commandLabel' => 'Comandă',
			'keyboardShortcuts.editor.commandHint' => 'Introdu orice comandă validă sau mai multe comenzi separate prin „;”',
			'keyboardShortcuts.editor.removeCommand' => 'Elimină Comanda',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => 'Nicio comandă nu corespunde cu „${text}”',
			'keyboardShortcuts.editor.noShortcuts' => 'Nicio tastă încă',
			'keyboardShortcuts.file.importTitle' => 'Importă Scurtături',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => 'Scris pe ${platform}.',
			'keyboardShortcuts.file.writtenOnUnknown' => 'Fișierul nu spune pe ce tastatură a fost scris.',
			'keyboardShortcuts.file.translate' => 'Ce tastă corespunde fiecăreia dintre acestea pe această tastatură?',
			'keyboardShortcuts.file.leaveOut' => 'Omite acele scurtături',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'Necunoscute în această versiune, deci omise: ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'Nu sunt scurtături, deci omise: ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'Taste rezervate de aplicație, deci omise: ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'Atribuite mai multor comenzi după import: ${keys}',
			'keyboardShortcuts.file.importAction' => 'Importă',
			'keyboardShortcuts.modifier.cmd' => '⌘ Command',
			'keyboardShortcuts.modifier.ctrl' => 'Ctrl',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => 'Acest build a expirat',
			'expiredBuild.body' => 'Te rugăm să vizitezi ham2k.com și să obții o versiune mai nouă.',
			'expiredBuild.visit' => 'Vizitează ham2k.com',
			'expiredBuild.dismiss' => 'Continuă oricum',
			'staleness.codePushFloorTitle' => 'Te așteaptă o actualizare importantă',
			'staleness.codePushFloorBody' => 'Această versiune conține o corecție pe care încă nu o ai.',
			'staleness.restartToApply' => 'Repornește aplicația pentru a o aplica.',
			'staleness.quitAndReopen' => 'Ieși din aplicație și deschide-o din nou pentru a o aplica.',
			'staleness.reopenToApply' => 'Închide aplicația și deschide-o din nou pentru a o aplica.',
			'staleness.ignoreForNow' => 'Ignoră deocamdată',
			'spotting.noQsoYet' => 'Niciun QSO logat încă pentru spotare.',
			'spotting.setFrequencyFirst' => 'Setează mai întâi o frecvență.',
			'spotting.nothingToSpot' => 'Nimic de spotat — nicio extensie nu oferă spotare aici.',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => 'Nicio sursă de spoturi nu se potrivește cu „${source}” — instalate: ${sources}.',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '„${source}” nu spotează aici — disponibile: ${sources}.',
			'spotting.selfSpotTo' => ({required Object sources}) => 'Te auto-spotezi la ${sources}?',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => 'Te auto-spotezi la ${sources} cu „${comment}”?',
			'spotting.selfSpottingTo' => ({required Object sources}) => 'Auto-spotare la ${sources}…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => 'Auto-spotare la ${sources}: ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => 'Spotezi ultimul QSO logat la ${sources}?',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => 'Spotezi ultimul QSO logat la ${sources} cu „${comment}”?',
			'spotting.spottingLastTo' => ({required Object sources}) => 'Se spotează ultimul QSO la ${sources}…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => 'Se spotează ultimul QSO la ${sources}: ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => 'Spotezi ${call} la ${sources}?',
			'spotting.spotCallToWithComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotezi ${call} la ${sources} cu „${comment}”?',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => 'Se spotează ${call} la ${sources}…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => 'Se spotează ${call} la ${sources}: ${comment}',
			'spotting.incompleteCall' => 'Nu se poate spota un indicativ incomplet — completează mai întâi indicativul.',
			'spotting.notACall' => ({required Object call}) => 'Nu se poate spota ${call} — nu este un indicativ.',
			'spotting.needsLiveTime' => 'Spoturile se fac doar la ora curentă.',
			'spotting.spotFailed' => ({required Object source, required Object message}) => '${source} a eșuat: ${message}',
			'spotting.unknownError' => 'eroare necunoscută',
			'spotting.notSent' => 'Spotul nu a fost trimis.',
			'spotting.allSkipped' => 'Spotul nu a fost trimis: toate sursele de spoturi l-au omis.',
			'spotting.notRefreshedOffline' => 'Fără conexiune — spoturile nu au fost actualizate',
			'spotting.noDestination' => 'Spotul nu a fost trimis: nicio destinație nu îl acceptă — vezi Destinații în setările de spotare.',
			'spotting.noAutoDestination' => 'Nicio destinație nu acceptă auto-respotări — vezi Destinații în setările de spotare.',
			'dataFiles.downloading' => 'Se descarcă…',
			'dataFiles.upToDate' => 'Deja la zi',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => 'Nu s-a putut descărca ${name}',
			'dataFiles.downloadFailedWebHint' => 'Poate fi o problemă de rețea sau gazda acestui link poate să nu permită descărcări directe dintr-un browser web. Încearcă aplicația pentru desktop sau mobil, ori o altă locație de găzduire.',
			'dataFiles.downloadTimedOut' => 'Serverul a întârziat prea mult cu răspunsul. Încearcă din nou mai târziu.',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host} a răspuns cu o eroare (HTTP ${status}). Încearcă din nou mai târziu.',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host} nu a putut furniza acest fișier (HTTP ${status}). Verifică dacă adresa lui mai este corectă.',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host} nu este o adresă de la care această extensie are voie să descarce.',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host} a răspuns cu altceva decât fișierul — adesea pagina de autentificare a unei rețele Wi-Fi. Încearcă din nou după ce ești online.',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'N1MM nu are niciun fișier Call History pentru ${stem}.',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => 'Descărcarea fișierului Call History de la N1MM pentru ${stem} nu a reușit. Încearcă din nou mai târziu.',
			'dataFiles.processingFailedTitle' => ({required Object name}) => 'Nu s-a putut procesa ${name}',
			'dataFiles.importTooSmall' => ({required Object imported, required Object existing}) => 'Descărcarea avea doar ${imported} din cele ${existing} înregistrări de pe acest dispozitiv, așa că cele omise au fost păstrate. Dacă o actualizezi din Setări › Date Offline, va fi acceptată oricum.',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'S-a importat ${count} înregistrare pentru ${label}.', few: 'S-au importat ${count} înregistrări pentru ${label}.', other: 'S-au importat ${count} de înregistrări pentru ${label}.', ), 
			'dataFiles.importedData' => ({required Object label}) => 'S-au importat date pentru ${label}.',
			'dataFiles.cleanedUpTitle' => 'Datele extensiilor au fost curățate',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'S-au eliminat datele pentru ${count} fișier de date de la extensii care nu mai sunt instalate.', few: 'S-au eliminat datele pentru ${count} fișiere de date de la extensii care nu mai sunt instalate.', other: 'S-au eliminat datele pentru ${count} de fișiere de date de la extensii care nu mai sunt instalate.', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} înregistrări',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} înregistrare', few: '${count} înregistrări', other: '${count} de înregistrări', ), 
			'dataFiles.definitionUnavailable' => 'Sursa fișierului nu a furnizat o definiție — extensia ei poate fi în curs de repornire sau configurată greșit. Încearcă din nou peste câteva momente.',
			'updates.updateAvailable' => 'Actualizare disponibilă',
			'updates.newVersionAvailable' => ({required Object version}) => 'O versiune nouă (${version}) este disponibilă.',
			'updates.getIt' => 'Obține-o',
			'updates.ok' => 'OK',
			'updates.updateReady' => 'Actualizare pregătită',
			'updates.restartToApply' => 'O actualizare a fost descărcată. Repornește pentru a o aplica.',
			'updates.appliesNextLaunch' => 'O actualizare a fost descărcată. Se va aplica la următoarea deschidere a aplicației.',
			'updates.restartNow' => 'Repornește acum',
			'updates.reloadToUpdate' => 'O versiune mai nouă a acestei pagini este disponibilă. Reîncarcă pentru a o obține.',
			'updates.reloadNow' => 'Reîncarcă acum',
			'updates.checkForUpdates' => 'Verifică Actualizările',
			'updates.checkingForUpdates' => 'Se caută actualizări…',
			'updates.upToDate' => 'La zi',
			'updates.checkFailed' => 'Nu s-au putut verifica actualizările',
			'updates.automaticChecks' => 'Verifică automat',
			'updates.automaticChecksDescription' => 'Caută versiuni noi în fundal, începând cu următoarea pornire a aplicației',
			'extensionService.runtimeNotReady' => 'Mediul de rulare al extensiilor nu este pregătit.',
			'extensionService.testFailed' => ({required Object error}) => 'Testul a eșuat: ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => 'Conectat ca ${identity}',
			'extensionService.invalidFieldConfiguration' => 'Configurație de câmp invalidă',
			'extensionService.invalidValue' => 'Valoare invalidă',
			'extensionService.validationError' => ({required Object error}) => 'Eroare de validare: ${error}',
			'extensionService.actionFailed' => ({required Object error}) => 'Acțiunea a eșuat: ${error}',
			'extensionService.commandFailed' => 'Comanda nu a putut rula',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name} nu poate schimba setările: nu a cerut acest drept la instalare',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name} nu poate controla radioul: nu a cerut acest drept la instalare',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name} nu poate rula asta: este una dintre comenzile pentru dezvoltatori ale aplicației',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name} a setat ${setting} la ${value}',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name} a trecut la aspectul ${layout}',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name} a adăugat aspectul ${layout}',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name} a schimbat aspectul ${layout}',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name} a eliminat aspectul ${layout}',
			'extensionService.changedTheme' => ({required Object name}) => '${name} a schimbat culorile',
			'extensionService.restoredTheme' => ({required Object name}) => '${name} ți-a readus culorile',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name} nu a putut schimba o setare',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name} nu a putut schimba aspectele',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name} nu a putut schimba culorile',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => 'Rapoartele nu pot fi trimise acum',
			'extensionService.stashUnavailable' => 'Ham2K File Stash nu poate fi accesat acum',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => 'Niciun răspuns la căutarea de activități de la ${names}, așa că unele rezultate pot lipsi.',
			'extensionService.activitySearchSomeSourcesFailed' => 'Unele extensii de activități nu au răspuns la căutare, așa că unele rezultate pot lipsi.',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name} a petrecut prea mult timp în temporizatoarele sale. Acestea sunt oprite până la repornirea extensiilor.',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => 'Temporizatoarele extensiei ${name} au eșuat în mod repetat. Sunt oprite până la repornirea extensiilor.',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => '${name} s-a blocat într-un temporizator. Temporizatoarele sale sunt oprite până la repornirea extensiilor.',
			'gpsFollower.noPermissionTitle' => 'Locația GPS în timp real este în pauză',
			'gpsFollower.noPermission' => 'Locația acestui dispozitiv nu poate fi determinată. Permite accesul la locație pentru ca locația operațiunii să rămână actualizată în timp real.',
			'operationLocationScreen.title' => 'Locație Operațiune',
			'operationLocationScreen.selectedLocation' => 'Locație selectată',
			'operationLocationScreen.gridSquare' => 'Localizator al Grilei Maidenhead',
			'operationLocationScreen.gridInvalid' => 'Necesită 4, 6, 8 sau 10 caractere, de ex. FN31pr',
			'operationLocationScreen.suggestedLocations' => 'Locații sugerate',
			'operationLocationScreen.deviceGps' => 'GPS al dispozitivului',
			'operationLocationScreen.peerGps' => ({required Object device}) => 'GPS de la ${device}',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => 'GPS de la ${receiver}',
			'operationLocationScreen.liveGps' => 'Locație GPS în timp real',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => '${grid} acum — actualizată la fiecare 5 minute',
			'operationLocationScreen.locating' => 'Localizare…',
			'operationLocationScreen.gpsUnavailable' => 'Locație indisponibilă',
			'operationLocationScreen.permissionDenied' => 'Permisiunea de locație a fost refuzată',
			'operationLocationScreen.permissionBlocked' => 'Permisiunea de locație este blocată',
			'operationLocationScreen.moreDetails' => 'Mai Multe Detalii',
			'operationLocationScreen.stateOrProvince' => 'Stat sau Provincie (opțional)',
			'operationLocationScreen.controlsUnavailableTitle' => 'Controalele activității nu sunt disponibile',
			'operationLocationScreen.controlsUnavailableReason' => 'Aceste referințe pot fi folosite în continuare; doar activitățile lor nu au putut fi accesate.',
			'operationLocationScreen.controlsUnavailableRetry' => 'Reîncearcă',
			'operationLocationScreen.county' => 'Județ (opțional)',
			'versionLabel.version' => ({required Object version}) => 'Versiunea ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'Patch ${patch}',
			'versionLabel.build' => ({required Object build}) => 'build ${build}',
			'notices.emptyHistory' => 'Nicio notificare încă',
			'notices.webStorageInMemory' => 'Acest browser nu a putut oferi stocare persistentă — jurnalul există doar în memorie și va fi PIERDUT când se închide această filă. Folosește o versiune actuală de Chrome, Firefox, Safari sau Edge.',
			'notices.webStorageUnreliable' => 'Acest browser folosește o stocare de rezervă care nu este sigură cu mai multe file — păstrează o singură filă deschisă și lasă sincronizarea activată.',
			'notices.logFromNewerBuildTitle' => 'Acest jurnal necesită o versiune mai nouă',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'Jurnalul tău a fost scris de o versiune mai nouă a acestei aplicații (versiunea de stocare ${storage}; aceasta o înțelege pe ${understood}), deci nu poate fi deschis, iar contactele noi nu vor fi salvate. Instalează din nou versiunea mai nouă — sau, dacă voiai să rulezi acest build, indică-i un alt dosar de date. Jurnalul se află în ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'Jurnalul tău a fost scris de o versiune mai nouă a acestei aplicații (versiunea de stocare ${storage}; aceasta o înțelege pe ${understood}), deci nu poate fi deschis, iar contactele noi nu vor fi salvate. Deschide acest jurnal cu acea versiune mai nouă.',
			'notices.uncleanQuit' => 'Data trecută, această aplicație s-a închis înainte să termine salvarea, așa că cele mai recente modificări ale tale pot lipsi.',
			'notices.unfinishedImportTitle' => 'Un import nu s-a terminat',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => 'Această aplicație s-a închis înainte să termine importul ${filename}, așa că unele dintre contactele sale (${total} în total) pot lipsi. Importă din nou fișierul pentru a adăuga restul: contactele aflate deja în jurnal sunt recunoscute, nu adăugate de două ori.',
			'notices.quitDuringImportTitle' => 'Un import este încă în curs',
			'notices.quitDuringImport' => ({required Object filename, required Object written, required Object total}) => '${filename} se importă încă (contacte: ${written} din ${total}). Dacă ieși acum, importul se oprește acolo.',
			'notices.quitDuringImportKeep' => 'Continuă importul',
			'notices.quitDuringImportQuit' => 'Ieși oricum',
			'notices.preferencesRestoredTitle' => 'Setările au fost restaurate dintr-un backup',
			'notices.preferencesRestored' => 'Fișierul de setări nu a putut fi citit, așa că aplicația a restaurat ultima copie bună a acestuia. Este posibil să trebuiască să setezi din nou ce ai schimbat în sesiunea anterioară. Fișierul ilizibil este păstrat alături, cu numele shared_preferences.corrupt-….json.',
			'notices.preferencesResetTitle' => 'Setările au fost resetate',
			'notices.preferencesReset' => 'Fișierul de setări nu a putut fi citit și nu exista niciun backup de folosit, așa că aplicația a pornit cu valorile implicite. Fișierul ilizibil este păstrat în dosarul de date al aplicației, cu numele shared_preferences.corrupt-….json.',
			'notices.autoConnectHeldTitle' => ({required Object name}) => '${name} nu a fost conectat automat',
			'notices.autoConnectHeld' => ({required Object name}) => 'Această aplicație a încetat să răspundă ultima dată când a început să se conecteze la ${name}, așa că de data aceasta nu a mai încercat, ca să nu riște să se repete. Verifică dacă radioul este pornit și cablul este conectat, apoi apasă Conectează pentru el în Setări.',
			'notices.keychainMoveTitle' => 'Unele parole nu au putut fi mutate',
			'notices.keychainMove' => 'Ham2K Power Logger își păstrează acum parolele și autentificările în portchei, sub propriul nume, dar unele dintre ale tale nu au putut fi mutate încă acolo. Până alegi, le folosește în continuare de unde sunt. Apasă Reîncearcă pentru a încerca din nou — macOS îți poate cere parola portcheiului de login — sau continuă fără ele și introdu-le din nou unde este nevoie.',
			'notices.keychainMoveRetry' => 'Reîncearcă',
			'notices.keychainMoveContinue' => 'Continuă fără ele',
			'notices.syncAccountReplacedTitle' => 'Acest Mac se sincronizează cu un cont nou',
			'notices.so2rSplit' => ({required Object radio}) => 'Radioul ${radio} lucrează în split în SO2R.',
			'notices.so2rSplitEnd' => 'Oprește split',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'Aplicația nu a putut păstra identitatea de sincronizare a acestui Mac când și-a mutat parolele în portchei, așa că serverul de sincronizare l-a trecut pe un cont nou (#${account}), iar jurnalul tău se sincronizează acum acolo. Ca să sincronizezi în schimb cu contul anterior (#${previous}), asociază din nou acest Mac cu el în setările de Sincronizare.',
			'syncAccount.anonymous' => ({required Object id}) => 'Cont Anonim (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email} (confirmare în așteptare)',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email} (confirmare în așteptare - #${id})',
			'deepLink.needsAnOperation' => 'Începe mai întâi o operațiune, apoi trimite din nou acel contact',
			'deepLink.waitingInOperation' => 'Acel contact așteaptă în operațiunea din spatele acestui ecran',
			'deepLink.waitingInChasing' => 'Acel contact așteaptă în Vânătoare, în spatele acestui ecran',
			'deepLink.unknownActivities' => ({required Object refs}) => 'Acest dispozitiv nu are nicio activitate pentru ${refs}, așa că acele referințe au fost omise',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'Activitățile tale nu au putut fi accesate, așa că ${refs} a fost omis — încearcă din nou acel link',
			'deepLink.askTitle' => ({required Object sender}) => 'Link de la ${sender}',
			'deepLink.askTitleUnknown' => 'Link de la altă aplicație',
			'deepLink.askTune' => ({required Object where}) => 'Acordezi radioul pe ${where}?',
			'deepLink.askQso' => ({required Object calls}) => 'Completezi un contact cu ${calls}?',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => 'Completezi un contact cu ${calls} și acordezi radioul pe ${where}?',
			'deepLink.askOperation' => ({required Object refs}) => 'Deschizi operațiunea pentru ${refs} și o începi, dacă e nevoie?',
			'deepLink.askJoin' => 'Ceri să te alături operațiunii partajate din acest link?',
			'deepLink.askRemember' => ({required Object sender}) => 'Nu mai întreba pentru linkuri de la ${sender}',
			'deepLink.askRememberUnknown' => 'Nu mai întreba pentru linkuri de la alte aplicații',
			'deepLink.allow' => 'Permite',
			'deepLink.deny' => 'Refuză',
			'confirmDevice.title' => 'Confirmă un Dispozitiv',
			'confirmDevice.codePrompt' => 'Introdu codul afișat pe dispozitivul care vrea să se alăture acestui cont.',
			'confirmDevice.code' => 'Cod',
			'confirmDevice.lookUp' => 'Caută',
			'confirmDevice.codeNotFound' => 'Nicio cerere nu corespunde acestui cod. Codurile expiră după 10 minute — cere celuilalt dispozitiv unul nou.',
			'confirmDevice.linkExpired' => 'Linkul a expirat. Cere celuilalt dispozitiv să afișeze un cod QR nou.',
			'confirmDevice.areYouSure' => ({required Object device}) => 'Asociezi ${device} cu acest cont?',
			'confirmDevice.unnamedDevice' => 'un dispozitiv fără nume',
			'confirmDevice.grantWarning' => 'Va putea citi și modifica fiecare operațiune și QSO din acest cont.',
			'confirmDevice.needsSyncTitle' => 'Acest dispozitiv nu se sincronizează încă',
			'confirmDevice.needsSyncText' => 'Activează sincronizarea Ham2K Log Filer și asociază acest dispozitiv cu un cont înainte să poată admite un altul.',
			'confirmDevice.malformedRequest' => 'Serverul de sincronizare a trimis o cerere pe care această aplicație nu a putut-o citi. Cere celuilalt dispozitiv să încerce din nou.',
			'confirmDevice.linkIt' => 'Asociază Dispozitivul',
			'switchAccounts.noAccountDetails' => 'Încă nu există detalii despre cont',
			'switchAccounts.currentAccount' => 'Contul curent',
			'switchAccounts.otherAccounts' => 'Alte conturi',
			'switchAccounts.linkToAnother' => 'Asociază cu alt cont',
			'switchAccounts.linkWithSibling' => 'Asociază cu altă aplicație Ham2K',
			'switchAccounts.linkWithPolo' => 'Asociază cu contul din versiunea veche',
			'switchAccounts.linkWithSiblingDescription' => 'Ai instalată o altă aplicație Ham2K. Asociază cu contul folosit acolo.',
			'switchAccounts.siblingPrompt' => ({required Object app}) => 'Aprobă cererea în ${app}, apoi revino aici.',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => 'Deschide din nou ${app}',
			'switchAccounts.siblingNoGrant' => 'Nu a funcționat? Deschide-o din nou sau întoarce-te și asociază în alt mod.',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => 'Nu s-a putut deschide ${app}.',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'Linkul a expirat și unul nou este pregătit — deschide din nou ${app}.',
			'switchAccounts.tryAgain' => 'Încearcă din nou',
			'switchAccounts.linkWithQr' => 'Asociază cu un cod QR',
			'switchAccounts.linkWithQrDescription' => 'Scanează-l de pe un dispozitiv care folosește deja contul',
			'switchAccounts.linkWithEmail' => 'Asociază cu o adresă de e-mail',
			'switchAccounts.linkWithEmailDescription' => 'Confirmă cu un cod sau cu un link din e-mail',
			'switchAccounts.enterEmailPrompt' => 'Introdu adresa de e-mail a contului pe care vrei să-l folosească acest dispozitiv.',
			'switchAccounts.emailAddress' => 'Adresă de e-mail',
			'switchAccounts.linkAccount' => 'Asociază contul',
			'switchAccounts.copiedCode' => 'Codul a fost copiat în clipboard',
			'switchAccounts.copyCode' => 'Copiază codul',
			'switchAccounts.codePrompt' => ({required Object email}) => 'Deschide aplicația Ham2K pe un dispozitiv deja asociat cu ${email} și introdu acest cod pentru a aproba cererea:',
			'switchAccounts.waitingForConfirmation' => 'Se așteaptă confirmarea…',
			'switchAccounts.sendEmailInstead' => 'Trimite în schimb un e-mail de confirmare',
			'switchAccounts.emailSent' => ({required Object email}) => 'A fost trimis un e-mail la ${email}. Deschide-l și confirmă cererea pentru a asocia acest dispozitiv.',
			'switchAccounts.resendEmail' => 'Retrimite e-mailul',
			'switchAccounts.qrPrompt' => 'Scanează acest cod QR de pe un dispozitiv deja asociat cu contul dorit — de exemplu, cu o aplicație Ham2K de pe telefon.',
			'switchAccounts.serverUnreachable' => 'Serverul de sincronizare nu a putut fi accesat. Încearcă din nou mai târziu.',
			'switchAccounts.emailRequired' => 'Introdu o adresă de e-mail pentru asociere.',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => 'Nu s-a găsit niciun cont pentru ${email}.',
			'switchAccounts.serverRejected' => ({required Object error}) => 'Serverul de sincronizare a respins cererea: ${error}',
			'switchAccounts.noLinkCode' => 'Serverul de sincronizare nu a returnat un cod de asociere. Încearcă din nou mai târziu.',
			'switchAccounts.noConfirmationCode' => 'Serverul de sincronizare nu a trimis un cod de confirmare. Încearcă din nou mai târziu.',
			'switchAccounts.switchNotAccepted' => 'Acel cont nu a acceptat schimbarea. Încearcă în schimb să-l asociezi cu o adresă de e-mail.',
			'switchAccounts.requestFailed' => 'Ceva n-a mers bine în comunicarea cu serverul de sincronizare. Încearcă din nou mai târziu.',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} QSO', few: '${count} QSO-uri', other: '${count} de QSO-uri', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} operațiune', few: '${count} operațiuni', other: '${count} de operațiuni', ), 
			'qsonImport.title' => 'Importă Operațiune QSON',
			'qsonImport.description' => 'Creează o operațiune nouă dintr-un fișier QSON, așa cum îl exportă Modul Dezvoltator aici sau în PoLo.',
			'qsonImport.importing' => ({required Object filename}) => 'Se importă ${filename}…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => 'Nu s-a putut importa ${filename}: ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'Nu s-a putut deschide un fișier pentru import: ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} nu este text UTF-8, deci nu este un fișier QSON',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} nu este un fișier JSON, deci nu este un fișier QSON',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} nu conține o operațiune QSON',
			'qsonImport.busy' => 'Un import rulează deja. Așteaptă să se termine înainte de a porni altul.',
			'adifImport.title' => 'Importă QSO-uri din ADIF',
			'adifImport.reading' => ({required Object filename}) => 'Se citește ${filename}…',
			'adifImport.comparing' => ({required Object filename}) => 'Se compară ${filename} cu importurile anterioare…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} înregistrare', few: '${formatted} înregistrări', other: '${formatted} de înregistrări', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${total} înregistrări, ${unique} QSO unic', few: '${total} înregistrări, ${unique} QSO-uri unice', other: '${total} înregistrări, ${unique} de QSO-uri unice', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} se află deja în jurnalul tău', few: '${formatted} se află deja în jurnalul tău', other: '${formatted} se află deja în jurnalul tău', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'Acest fișier a fost deja importat pe ${date}',
			'adifImport.downloadCopy' => 'Descarcă-l',
			'adifImport.copyUnavailable' => ({required Object filename}) => 'Copia fișierului ${filename} nu a putut fi descărcată.',
			'adifImport.noCopyKept' => ({required Object filename}) => 'Nu se păstrează nicio copie a fișierului ${filename}.',
			'adifImport.copySaved' => ({required Object location}) => 'Salvat în ${location}',
			'adifImport.copySavedNamed' => ({required Object names}) => 'Salvat: ${names}',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} șters din jurnalul tău, deci nu va fi importat din nou', few: '${formatted} șterse din jurnalul tău, deci nu vor fi importate din nou', other: '${formatted} șterse din jurnalul tău, deci nu vor fi importate din nou', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} QSO nu indică indicativul cu care a fost făcut', few: '${formatted} QSO-uri nu indică indicativul cu care au fost făcute', other: '${formatted} de QSO-uri nu indică indicativul cu care au fost făcute', ), 
			'adifImport.stationCallLabel' => 'Importă-le ca',
			'adifImport.stationCallConfirm' => 'Continuă',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} va fi importat', few: '${formatted} vor fi importate', other: '${formatted} vor fi importate', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} contact nou', few: '${formatted} contacte noi', other: '${formatted} de contacte noi', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} va fi combinat cu un contact existent', few: '${formatted} vor fi combinate cu contacte existente', other: '${formatted} vor fi combinate cu contacte existente', ), 
			'adifImport.showChanges' => 'Afișează modificările',
			'adifImport.hideChanges' => 'Ascunde modificările',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}',
			'adifImport.emptyValue' => '(gol)',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} câmp gol completat', few: '${formatted} câmpuri goale completate', other: '${formatted} de câmpuri goale completate', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'și încă ${count} contact', few: 'și încă ${formatted} contacte', other: 'și încă ${formatted} de contacte', ), 
			'adifImport.noReplacements' => 'Nimic din jurnalul tău nu este înlocuit',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} nu poate fi importat (fără indicativ)', few: '${formatted} nu pot fi importate (fără indicativ)', other: '${formatted} nu pot fi importate (fără indicativ)', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} necesită o verificare atentă', few: '${formatted} necesită o verificare atentă', other: '${formatted} necesită o verificare atentă', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Referințele și confirmările nu au putut fi citite pentru ${count} contact', few: 'Referințele și confirmările nu au putut fi citite pentru ${formatted} contacte', other: 'Referințele și confirmările nu au putut fi citite pentru ${formatted} de contacte', ), 
			'adifImport.partialRefs' => ({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Referințele sau confirmările din ${programs} pot fi incomplete pentru ${count} contact', few: 'Referințele sau confirmările din ${programs} pot fi incomplete pentru ${formatted} contacte', other: 'Referințele sau confirmările din ${programs} pot fi incomplete pentru ${formatted} de contacte', ), 
			'adifImport.stackingTypesUnknown' => 'Contactele combinate pot pierde o referință — activitățile nu au putut indica ce tipuri se cumulează. Anulează și reîncearcă pentru a evita asta.',
			'adifImport.nothingToImport' => 'Nimic din acest fișier nu poate fi importat',
			'adifImport.confirm' => 'Importă',
			'adifImport.importing' => ({required Object filename}) => 'Se importă ${filename}…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'S-a importat ${count} contact din ${filename}', few: 'S-au importat ${formatted} contacte din ${filename}', other: 'S-au importat ${formatted} de contacte din ${filename}', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => 'Nu s-a putut importa ${filename}: ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} nu pare a fi un fișier ADIF',
			'adifImport.needsManage' => 'Doar proprietarul sau un manager al acestei operațiuni partajate poate importa fișiere în ea',
			'adifImport.needsAccountManage' => 'Doar proprietarul sau un manager al acestui cont poate importa fișiere în el',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => 'Atenție: acest ADIF are QSO-uri de la ${calls}, dar vor fi importate ca ${station} dacă continui.',
			'adifImport.stationCallJoin' => ' și ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} nu are dată și nu poate fi importat', few: '${formatted} nu au dată și nu pot fi importate', other: '${formatted} nu au dată și nu pot fi importate', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'Acest fișier conține o activare pentru ${refs}.',
			'adifImport.addActivation' => 'Adaug-o la această operațiune',
			'adifImport.recordFailed' => ({required Object filename}) => 'Evidența importului fișierului ${filename} nu a putut fi salvată, așa că un nou import nu va semnala că a mai fost importat.',
			'adifImport.shortfall' => ({required Object written, required Object planned}) => 'Doar ${written} din ${planned} au putut fi aplicate — jurnalul s-a schimbat cât timp decideai.',
			'adifImport.busy' => 'Un import rulează deja. Așteaptă să se termine înainte de a porni altul.',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename} are mai mult de ${limit} QSO-uri, maximul pe care o operațiune îl poate importa deodată.',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename} are mai mult de ${limit} QSO-uri. Importul unui ADIF într-o operațiune servește la adăugarea câtorva QSO-uri, nu la aducerea unui jurnal mare — pentru asta folosește ecranul Jurnale. Modul dezvoltator îți permite totuși să îl imporți, dacă ești sigur.',
			'adifImport.importAnyway' => 'Importă oricum',
			'offline.statusOffline' => 'Internet: OFFLINE',
			'offline.statusOnline' => 'Internet: conectat',
			'offline.noRoute' => 'Nu există nicio conexiune la rețea.',
			'offline.unreachable' => 'Rețeaua funcționează, dar niciun server nu răspunde — adesea semn că o pagină de autentificare așteaptă într-un browser.',
			'offline.reachable' => 'Toate serviciile răspund normal.',
			'offline.whatStops' => 'Căutările, spoturile și fișierele de date sunt în pauză. Logarea și sincronizarea din apropiere continuă.',
			'offline.servicesTitle' => 'Servicii',
			'offline.noServices' => 'Niciun serviciu nu a raportat încă.',
			'offline.lastSuccess' => ({required Object when}) => 'A răspuns ultima dată cu ${when} în urmă',
			'offline.neverSucceeded' => 'Nu a răspuns încă',
			'offline.nextAttempt' => ({required Object when}) => 'Următoarea încercare peste ${when}',
			'offline.nextAttemptNow' => 'Urmează o nouă încercare',
			'offline.retry' => 'Reîncearcă acum',
			'offline.retrying' => 'Se încearcă…',
			'offline.retryReached' => 'Din nou online.',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'Încă niciun răspuns.',
			'offline.retryNotAttempted' => 'Nimic de trimis acum.',
			'offline.retryThrottled' => 'Tocmai s-a încercat — mai așteaptă puțin.',
			'offline.retryDisabled' => 'Sincronizarea este dezactivată, așa că nu există nimic cu care să se testeze conexiunea.',
			'offline.syncService' => 'Sincronizare Ham2K LoFi',
			'offline.retryInFlight' => 'Se încearcă deja — mai așteaptă puțin.',
			'exportSettings.defaultsDescription' => 'Setări de bază pentru toate exporturile, cu șabloane separate de nume de fișier și titlu pentru activitățile de referință și pentru alte activități. Fiecare tip de export poate avea propriile valori implicite sau setări personalizate.',
			'exportSettings.referenceActivities' => 'Activități de Referință',
			'exportSettings.otherActivities' => 'Alte Activități',
			'exportSettings.adifFields' => 'Câmpuri ADIF',
			'exportSettings.loadFailed' => 'Setările de export nu au putut fi încărcate.',
			'exportSettings.retry' => 'Reîncearcă',
			'exportSettings.compactFileNamesDescriptionOn' => 'Se folosesc nume de fișiere compacte, precum N0CALL@US-1234-20260715.adi.',
			'exportSettings.compactFileNamesDescriptionOff' => 'Se folosesc nume de fișiere descriptive, precum 2026-07-15 N0CALL at US-1234.adi.',
			'exportSettings.includePrivateDataDescriptionOn' => 'Se includ nume, adrese, e-mailuri, notițe și locații precise în fișierele ADIF.',
			'exportSettings.includePrivateDataDescriptionOff' => 'Se omit nume, adrese, e-mailuri și notițe; locațiile se limitează la grile de șase caractere.',
			'exportSettings.includeLookupDataDescriptionOn' => 'Se includ informații de la serviciile de căutare a indicativelor.',
			'exportSettings.includeLookupDataDescriptionOff' => 'Se omit informațiile de la serviciile de căutare a indicativelor; se păstrează valorile introduse manual.',
			'exportSettings.customTemplatesDescriptionOn' => 'Șabloanele tale personalizate sunt active și pot fi editate mai jos.',
			'exportSettings.customTemplatesDescriptionOff' => 'Șabloanele implicite sunt active. Șabloanele tale personalizate sunt păstrate pentru mai târziu.',
			'exportSettings.type' => 'Tip de export',
			'exportSettings.defaults' => 'Setări implicite',
			'exportSettings.includeLookupData' => 'Include datele de căutare',
			'exportSettings.customTemplates' => 'Șabloane personalizate',
			'exportSettings.filenameTemplate' => 'Șablon nume fișier',
			'exportSettings.compactFilenameTemplate' => 'Șablon nume fișier compact',
			'exportSettings.titleTemplate' => 'Șablon titlu',
			'exportSettings.adifNotesTemplate' => 'Notițe ADIF QSO',
			'exportSettings.adifCommentTemplate' => 'Comentarii ADIF QSO',
			'exportSettings.adifQslMessageTemplate' => 'Mesaj ADIF QSL',
			'exportSettings.shared' => 'Setările se aplică fiecărei extensii care folosește acest tip de export.',
			'templateEditor.previewLabel' => 'Previzualizare:',
			'templateEditor.reset' => 'Resetează',
			'templateEditor.docs' => 'Documentație Șabloane',
			'templateEditor.preview' => 'Previzualizare exemplu',
			'templateEditor.reference' => 'Referință șabloane',
			'templateEditor.attributes' => 'Atribute Disponibile',
			'templateEditor.filters' => 'Filtre',
			'templateEditor.flowControl' => 'Controlul Fluxului',
			'templateEditor.unavailable' => 'Previzualizarea nu este disponibilă până când extensiile nu sunt pregătite.',
			'templateEditor.empty' => '(rezultat gol)',
			'fileOpen.dropHint' => 'Plasează fișierul aici',
			'fileOpen.chooseTitle' => ({required Object filename}) => 'Deschide ${filename}',
			'fileOpen.cannotOpen' => ({required Object filename}) => 'Nu se poate deschide ${filename}',
			'fileOpen.cannotOpenDetail' => 'Nu recunoaștem conținutul acestui fișier',
			'fileOpen.installExtension' => 'Instalează extensia',
			'fileOpen.importKeyboardShortcuts' => 'Importă ca set de scurtături de tastatură',
			'fileOpen.importCwMessages' => 'Importă ca set de mesaje CW',
			'fileOpen.importVoiceMessages' => 'Importă ca set de mesaje vocale',
			'fileOpen.importTheme' => 'Importă ca temă',
			'fileOpen.importIntoLogs' => 'Importă în Jurnale',
			'fileOpen.importInto' => ({required Object name}) => 'Importă în ${name}',
			'fileOpen.importAsOperation' => 'Importă ca operațiune nouă',
			'fileOpen.importLayoutInto' => ({required Object view}) => 'Importă ca aspect pentru ${view}',
			'fileOpen.importChaseClaims' => 'Importă în Vânătoare',
			'sharedOperations.joined' => 'Te-ai alăturat unei operațiuni partajate',
			'sharedOperations.joinedFor' => ({required Object owner}) => 'Te-ai alăturat unei operațiuni partajate pentru ${owner}',
			'sharedOperations.asked' => 'Ai cerut să te alături. Proprietarul sau un manager va decide',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => 'Ai cerut să te alături operațiunii ${title}. ${owner} sau un manager va decide',
			'sharedOperations.unknownCode' => 'Nicio operațiune partajată nu are acest cod de alăturare',
			'sharedOperations.removed' => 'Acest dispozitiv a fost eliminat din acea operațiune',
			'sharedOperations.rateLimited' => 'Prea multe încercări. Încearcă din nou mai târziu',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Prea multe încercări. Încearcă din nou peste ${count} minut', few: 'Prea multe încercări. Încearcă din nou peste ${count} minute', other: 'Prea multe încercări. Încearcă din nou peste ${count} de minute', ), 
			'sharedOperations.ownOperation' => 'Aceasta este una dintre operațiunile tale',
			'sharedOperations.unexpected' => 'Nu te-ai putut alătura: răspunsul nu a fost înțeles',
			'sharedOperations.noAccount' => 'Activează sincronizarea în Setări pentru a te alătura unei operațiuni partajate',
			'sharedOperations.failed' => ({required Object error}) => 'Nu te-ai putut alătura: ${error}',
			'sharedOperations.unavailable' => 'Nu s-a putut contacta serverul de sincronizare pentru alăturare',
			'sharedOperations.noNearby' => 'Niciun dispozitiv din apropiere nu are acest cod de alăturare, iar serverul de sincronizare nu poate fi contactat',
			'sharedOperations.request' => ({required Object call}) => '${call} cere să se alăture',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call} cere să se alăture operațiunii ${title}',
			'sharedOperations.requestOpen' => 'Deschide',
			'sharedOperations.joinedTo' => ({required Object title}) => 'Te-ai alăturat operațiunii ${title}',
			'sharedOperations.declinedFor' => ({required Object owner}) => 'Cererea ta de a te alătura operațiunii partajate a lui ${owner} a fost refuzată',
			'sharedOperations.declined' => 'Cererea ta de a te alătura unei operațiuni partajate a fost refuzată',
			'sharedOperations.recoverFrom' => ({required Object title, required Object device}) => 'Recuperezi ${title} de pe ${device}?',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => 'Recuperezi operațiunea ta partajată de pe ${device}?',
			'sharedOperations.recover' => 'Recuperează',
			'sharedOperations.recoverLater' => 'Nu acum',
			'sharedOperations.proposed.kept' => ({required Object title}) => 'Membrii au păstrat ${title} cât timp dispozitivele tale au lipsit',
			'sharedOperations.proposed.keptAny' => 'Membrii au păstrat una dintre operațiunile tale partajate cât timp dispozitivele tale au lipsit',
			'sharedOperations.proposed.review' => 'Revizuiește',
			'sharedOperations.proposed.title' => 'Ce au păstrat membrii',
			'sharedOperations.proposed.body' => 'Cât timp dispozitivele tale au lipsit, dispozitivele membrilor au păstrat această operațiune partajată. Acceptă pentru a o adăuga în jurnalele tale, cu tot ce au păstrat ei.',
			'sharedOperations.proposed.station' => ({required Object call}) => 'Stație: ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${count} contact', few: '${count} contacte', other: '${count} de contacte', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => 'Păstrată de ${calls}',
			'sharedOperations.proposed.accept' => 'Acceptă',
			'sharedOperations.proposed.unreadable' => 'Nu s-a putut citi ce au păstrat membrii. Încearcă din nou mai târziu',
			'sharedOperations.proposed.gone' => 'Nu mai așteaptă nimic pentru această operațiune',
			'sharedOperations.proposed.notTaken' => 'Nu s-a putut adăuga această operațiune în jurnalele tale',
			'sharedOperations.proposed.noRecord' => 'Membrii au păstrat contactele, dar nu și operațiunea în sine. Încearcă din nou după ce s-au sincronizat',
			'sharedOperations.ended.offer' => ({required Object title}) => '${title} s-a încheiat. Păstrezi o copie în jurnalele tale?',
			'sharedOperations.ended.offerAny' => 'O operațiune partajată s-a încheiat. Păstrezi o copie în jurnalele tale?',
			'sharedOperations.ended.keep' => 'Păstrează o copie',
			'sharedOperations.ended.noThanks' => 'Nu, mulțumesc',
			'sharedOperations.ended.notKept' => ({required Object title}) => 'Nu s-a putut păstra o copie pentru ${title}. Încerci din nou?',
			'sharedOperations.ended.untitled' => 'o operațiune partajată',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => 'Am eliminat ${title} de pe acest dispozitiv: partajarea ei s-a încheiat',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => 'Am eliminat ${title} de pe acest dispozitiv: ai fost eliminat din ea',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => 'Am eliminat ${title} de pe acest dispozitiv: ai părăsit-o',
			'sharedOperations.noAnswer' => 'Dispozitivul din apropiere cu acest cod de alăturare nu a răspuns. Încearcă din nou',
			'sharedOperations.refused.title' => 'Modificarea nu a fost salvată',
			'sharedOperations.refused.sharingEnded' => 'Această operațiune partajată s-a încheiat. O poți citi în continuare, dar nu o poți modifica',
			'sharedOperations.refused.notAdmitted' => 'Acest dispozitiv nu participă acum la această operațiune partajată, deci nu o poate modifica',
			'sharedOperations.refused.noMaker' => 'Sincronizarea trebuie să fie activată și conectată la contul tău pentru a loga în această operațiune partajată',
			'sharedOperations.refused.viewOnly' => 'Poți vizualiza această operațiune partajată, dar nu poți loga în ea',
			'sharedOperations.refused.notOwnContact' => 'În această operațiune partajată poți modifica doar contactele logate de acest dispozitiv',
			'sharedOperations.refused.needsManage' => 'Doar proprietarul sau un manager al acestei operațiuni partajate poate modifica asta',
			'sharedOperations.refused.needsOwner' => 'Doar proprietarul acestei operațiuni partajate poate modifica asta',
			'diagInfo.title' => 'Informații de Diagnosticare',
			'diagInfo.gathering' => 'Se colectează informațiile de diagnosticare…',
			'diagInfo.copy' => 'Copiază',
			'diagInfo.copied' => 'Informațiile de diagnosticare au fost copiate în clipboard',
			'diagInfo.send' => 'Trimite la server',
			'diagInfo.sent' => 'Trimis. Mulțumim!',
			'diagInfo.notSent' => 'Acest build nu poate trimite rapoarte. Copiază textul și trimite-ni-l pe altă cale',
			'diagInfo.sendFailed' => 'Nu s-a putut trimite. Copiază textul și trimite-ni-l pe altă cale',
			'diagInfo.offline' => 'Ești offline. Copiază textul și trimite-ni-l pe altă cale',
			'diagInfo.copyFailed' => 'Nu s-a putut copia. Selectează textul și copiază-l manual',
			'wrapped.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.close' => 'Închide Wrapped',
			'wrapped.previous' => 'Slide-ul anterior',
			'wrapped.next' => 'Slide-ul următor',
			'wrapped.shareMessage' => ({required Object year}) => 'Anul meu ${year} în eter, cu Ham2K Power Logger #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'Nu s-a putut partaja slide-ul. Încearcă din nou.',
			'wrapped.saveFailed' => ({required Object error}) => 'Nu s-a putut salva slide-ul: ${error}',
			'wrapped.copyFailed' => 'Clipboard-ul nu a acceptat imaginea. Încearcă din nou.',
			'wrapped.footer.whose' => ({required Object call}) => '${call}',
			'wrapped.intro.kicker' => 'Anul tău',
			'wrapped.intro.onTheAir' => 'în eter',
			'wrapped.intro.counting' => ({required Object percent}) => 'Se acordă… ${percent}%',
			'wrapped.intro.error' => 'Jurnalul tău nu a putut fi citit',
			'wrapped.intro.notEnough' => ({required Object count, required Object year}) => 'Pentru Wrapped ai nevoie de ${count} QSO-uri în ${year}',
			'wrapped.intro.swipe' => 'Glisează în sus ca să-ți despachetezi anul!',
			'wrapped.intro.swipeDesktop' => 'Derulează în jos ca să-ți despachetezi anul!',
			'wrapped.totals.kicker' => 'Anul acesta ai logat',
			'wrapped.totals.qsos' => 'QSO-uri',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'în ${fmtCount} operațiune', few: 'în ${fmtCount} operațiuni', other: 'în ${fmtCount} de operațiuni', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'în ${fmtCount} zi', few: 'în ${fmtCount} zile diferite', other: 'în ${fmtCount} de zile diferite', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'peste o oră în eter', few: 'peste ${fmtCount} ore în eter', other: 'peste ${fmtCount} de ore în eter', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'peste un minut în eter', few: 'peste ${fmtCount} minute în eter', other: 'peste ${fmtCount} de minute în eter', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${fmtCount} minut', few: '${fmtCount} minute', other: '${fmtCount} de minute', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${fmtCount} oră', few: '${fmtCount} ore', other: '${fmtCount} de ore', ), 
			'wrapped.totals.every' => ({required Object every}) => 'Asta înseamnă un QSO la fiecare ${every},',
			'wrapped.totals.allYear' => 'tot anul.',
			'wrapped.bandsModes.kicker' => 'Locul tău preferat pe scală a fost',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${freq} · ${fmtCount} QSO', few: '${freq} · ${fmtCount} QSO-uri', other: '${freq} · ${fmtCount} de QSO-uri', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${fmtCount} QSO CW te face', few: '${fmtCount} QSO-uri CW te fac', other: '${fmtCount} de QSO-uri CW te fac', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${fmtCount} QSO în fonie te face', few: '${fmtCount} QSO-uri în fonie te fac', other: '${fmtCount} de QSO-uri în fonie te fac', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${fmtCount} QSO digital te face', few: '${fmtCount} QSO-uri digitale te fac', other: '${fmtCount} de QSO-uri digitale te fac', ), 
			'wrapped.bandsModes.cwPersona' => 'un fin cunoscător de CW',
			'wrapped.bandsModes.phonePersona' => 'o voce a undelor',
			'wrapped.bandsModes.dataPersona' => 'un șoptitor al modurilor digitale',
			'wrapped.activations.kicker' => 'Ai ieșit în teren și ai activat',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'în ${fmtCount} activare ${program} completă', few: 'în ${fmtCount} activări ${program} complete', other: 'în ${fmtCount} de activări ${program} complete', ), 
			'wrapped.activations.favorite' => 'Locul tău preferat',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${fmtCount} activare', few: '${fmtCount} activări', other: '${fmtCount} de activări', ), 
			'wrapped.hunting.kicker' => 'De la celălalt capăt, ai vânat',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'în ${fmtCount} QSO ${program}', few: 'în ${fmtCount} QSO-uri ${program}', other: 'în ${fmtCount} de QSO-uri ${program}', ), 
			'wrapped.hunting.favorite' => 'Cel la care ai revenit mereu',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${fmtCount} QSO', few: '${fmtCount} QSO-uri', other: '${fmtCount} de QSO-uri', ), 
			'wrapped.programRefs' => ({required Object unit, required Object program}) => '${unit} ${program}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'parc', few: 'parcuri', other: 'parcuri', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'vârf', few: 'vârfuri', other: 'vârfuri', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'rezervație naturală', few: 'rezervații naturale', other: 'rezervații naturale', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'vârf', few: 'vârfuri', other: 'vârfuri', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'buncăr', few: 'buncăre', other: 'buncăre', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'far', few: 'faruri', other: 'faruri', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'far', few: 'faruri', other: 'faruri', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'castel', few: 'castele', other: 'castele', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'castel', few: 'castele', other: 'castele', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'castel', few: 'castele', other: 'castele', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'lac', few: 'lacuri', other: 'lacuri', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'siloz', few: 'silozuri', other: 'silozuri', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'turn', few: 'turnuri', other: 'turnuri', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'moară', few: 'mori', other: 'mori', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'loc', few: 'locuri', other: 'locuri', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'gmina', few: 'gmine', other: 'gmine', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'referință', few: 'referințe', other: 'referințe', ), 
			'wrapped.people.kicker' => 'Ai lucrat',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'stație diferită', few: 'stații diferite', other: 'stații diferite', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => '${fmtCount} dintre ele o singură dată',
			'wrapped.people.bestie' => 'Cel mai bun prieten al tău în eter',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${fmtCount} QSO împreună', few: '${fmtCount} QSO-uri împreună', other: '${fmtCount} de QSO-uri împreună', ), 
			'wrapped.people.regulars' => 'Tot pe lista ta de apelare rapidă',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: '${fmtCount} QSO', few: '${fmtCount} QSO-uri', other: '${fmtCount} de QSO-uri', ), 
			'wrapped.dxcc.kicker' => 'Semnalele tale au ajuns în',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'entitate DXCC', few: 'entități DXCC', other: 'entități DXCC', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'pe ${fmtCount} continent', few: 'pe ${fmtCount} continente', other: 'pe ${fmtCount} de continente', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => 'Noi în jurnalul tău: ${fmtCount}',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 'și încă ${fmtCount}',
			'wrapped.dxcc.mostWorked' => 'Cele mai lucrate',
			'wrapped.map.kicker' => 'Unde au ajuns QSO-urile tale',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'grilă', few: 'grile', other: 'grile', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'în ${fmtCount} câmp Maidenhead', few: 'în ${fmtCount} câmpuri Maidenhead', other: 'în ${fmtCount} de câmpuri Maidenhead', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'și ai operat din ${fmtCount} grilă', few: 'și ai operat din ${fmtCount} grile', other: 'și ai operat din ${fmtCount} de grile', ), 
			'wrapped.distance.kicker' => 'Semnalele tale au parcurs',
			'wrapped.distance.km' => 'kilometri',
			'wrapped.distance.miles' => 'mile',
			'wrapped.distance.moon' => ({required Object fmtCount}) => 'Adică ${fmtCount} călătorii până la Lună',
			'wrapped.distance.laps' => ({required Object fmtCount}) => 'Adică ${fmtCount} ture în jurul Pământului',
			'wrapped.distance.partLap' => ({required Object percent}) => 'Adică ${percent}% din drumul în jurul Pământului',
			'wrapped.distance.longest' => 'Cel mai lung QSO al tău a ajuns la',
			'wrapped.time.kicker' => 'Orele tale de operare spun',
			'wrapped.time.nightOwl' => 'Bufniță de Noapte',
			'wrapped.time.nightOwlLine' => 'Benzile sunt mai bune după lăsarea întunericului',
			'wrapped.time.earlyBird' => 'Patrula Zorilor',
			'wrapped.time.earlyBirdLine' => 'În eter înainte de micul dejun',
			'wrapped.time.lunchBreak' => 'Operator în Pauza de Prânz',
			'wrapped.time.lunchBreakLine' => 'Sandvișul într-o mână, microfonul în cealaltă',
			'wrapped.time.weekendWarrior' => 'Războinic de Weekend',
			'wrapped.time.weekendWarriorLine' => 'Sâmbetele și duminicile sunt ale radioului',
			'wrapped.time.anytime' => 'Operator la Orice Oră',
			'wrapped.time.anytimeLine' => 'Orice oră e bună pentru radio',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Cea mai bună oră: ${fmtCount} QSO, ${date} la ${time}', few: 'Cea mai bună oră: ${fmtCount} QSO-uri, ${date} la ${time}', other: 'Cea mai bună oră: ${fmtCount} de QSO-uri, ${date} la ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(count, one: 'Cea mai aglomerată zi: ${date}, ${fmtCount} QSO', few: 'Cea mai aglomerată zi: ${date}, ${fmtCount} QSO-uri', other: 'Cea mai aglomerată zi: ${date}, ${fmtCount} de QSO-uri', ), 
			'wrapped.endings.kicker' => 'Ai lucrat indicative terminate în',
			'wrapped.endings.kickerAll' => 'Indicative terminate în fiecare literă,',
			'wrapped.endings.aToZ' => 'de la A la Z',
			'wrapped.endings.ofLetters' => ({required Object total}) => 'din ${total} de litere',
			'wrapped.endings.all' => 'Absolut toate.',
			'wrapped.endings.missing' => ({required Object letters}) => 'Încă lipsesc: ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => 'Litere rămase de găsit: ${fmtCount}',
			'wrapped.endings.nextYear' => 'Ceva de vânat anul viitor',
			'wrapped.support.weWantTo' => 'Vrem să-ți',
			'wrapped.support.thankYou' => 'Mulțumim',
			'wrapped.support.trusting' => 'că ai încredințat lui Ham2K toate aceste QSO-uri!',
			'wrapped.support.isSupporter' => ({required Object year}) => 'și îți mulțumim că ești sponsor în ${year}!',
			'wrapped.support.moreHelp' => 'Dar orice ajutor în plus ne ajută să ducem proiectul mai departe.',
			'wrapped.support.isSubscriber' => 'și îți mulțumim că ești abonat!',
			'wrapped.support.badgeToo' => ({required Object year}) => 'Vrei și insigna ${year}?',
			'wrapped.support.lastChance' => ({required Object year}) => 'Aceasta este ultima ta șansă de a obține insigna ${year}',
			'wrapped.support.openSource' => 'Această aplicație este gratuită și Open Source.',
			'wrapped.support.relyOnYou' => 'Ne bazăm pe sprijinul utilizatorilor ca tine pentru a duce acest proiect mai departe!',
			'wrapped.support.sharingHelps' => 'Nu azi? Și partajarea Wrapped-ului tău ajută.',
			'wrapped.support.become' => ({required Object year}) => 'Devino Sponsor ${year}',
			'wrapped.support.contributeMore' => 'Contribuie mai mult',
			'wrapped.notice.title' => 'E timpul să privești înapoi',
			'wrapped.notice.text' => ({required Object year}) => 'la anul tău ${year}',
			'wrapped.notice.go' => 'Hai să începem!',
			'wrapped.settingsRow.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.settingsRow.description' => 'Anul tău în radioamatorism!',
			_ => null,
		};
	}
}
