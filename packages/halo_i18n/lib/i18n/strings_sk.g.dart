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
class TranslationsSk extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsSk({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.sk,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <sk>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsSk _root = this; // ignore: unused_field

	@override 
	TranslationsSk $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsSk(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$sk common = _Translations$common$sk._(_root);
	@override late final _Translations$onboarding$sk onboarding = _Translations$onboarding$sk._(_root);
	@override late final _Translations$startScreen$sk startScreen = _Translations$startScreen$sk._(_root);
	@override late final _Translations$testerOverlay$sk testerOverlay = _Translations$testerOverlay$sk._(_root);
	@override late final _Translations$extensionsPanel$sk extensionsPanel = _Translations$extensionsPanel$sk._(_root);
	@override late final _Translations$home$sk home = _Translations$home$sk._(_root);
	@override late final _Translations$chase$sk chase = _Translations$chase$sk._(_root);
	@override late final _Translations$dialogs$sk dialogs = _Translations$dialogs$sk._(_root);
	@override late final _Translations$operation$sk operation = _Translations$operation$sk._(_root);
	@override late final _Translations$map$sk map = _Translations$map$sk._(_root);
	@override late final _Translations$mapsView$sk mapsView = _Translations$mapsView$sk._(_root);
	@override late final _Translations$activitiesView$sk activitiesView = _Translations$activitiesView$sk._(_root);
	@override late final _Translations$loggingControls$sk loggingControls = _Translations$loggingControls$sk._(_root);
	@override late final _Translations$formChrome$sk formChrome = _Translations$formChrome$sk._(_root);
	@override late final _Translations$qsoEditForm$sk qsoEditForm = _Translations$qsoEditForm$sk._(_root);
	@override late final _Translations$qsoList$sk qsoList = _Translations$qsoList$sk._(_root);
	@override late final _Translations$loggingPanel$sk loggingPanel = _Translations$loggingPanel$sk._(_root);
	@override late final _Translations$fyi$sk fyi = _Translations$fyi$sk._(_root);
	@override late final _Translations$callInfo$sk callInfo = _Translations$callInfo$sk._(_root);
	@override late final _Translations$settings$sk settings = _Translations$settings$sk._(_root);
	@override late final _Translations$commands$sk commands = _Translations$commands$sk._(_root);
	@override late final _Translations$commandDialog$sk commandDialog = _Translations$commandDialog$sk._(_root);
	@override late final _Translations$sets$sk sets = _Translations$sets$sk._(_root);
	@override late final _Translations$themes$sk themes = _Translations$themes$sk._(_root);
	@override late final _Translations$keyboardShortcuts$sk keyboardShortcuts = _Translations$keyboardShortcuts$sk._(_root);
	@override late final _Translations$expiredBuild$sk expiredBuild = _Translations$expiredBuild$sk._(_root);
	@override late final _Translations$staleness$sk staleness = _Translations$staleness$sk._(_root);
	@override late final _Translations$spotting$sk spotting = _Translations$spotting$sk._(_root);
	@override late final _Translations$dataFiles$sk dataFiles = _Translations$dataFiles$sk._(_root);
	@override late final _Translations$updates$sk updates = _Translations$updates$sk._(_root);
	@override late final _Translations$extensionService$sk extensionService = _Translations$extensionService$sk._(_root);
	@override late final _Translations$gpsFollower$sk gpsFollower = _Translations$gpsFollower$sk._(_root);
	@override late final _Translations$operationLocationScreen$sk operationLocationScreen = _Translations$operationLocationScreen$sk._(_root);
	@override late final _Translations$versionLabel$sk versionLabel = _Translations$versionLabel$sk._(_root);
	@override late final _Translations$notices$sk notices = _Translations$notices$sk._(_root);
	@override late final _Translations$syncAccount$sk syncAccount = _Translations$syncAccount$sk._(_root);
	@override late final _Translations$deepLink$sk deepLink = _Translations$deepLink$sk._(_root);
	@override late final _Translations$confirmDevice$sk confirmDevice = _Translations$confirmDevice$sk._(_root);
	@override late final _Translations$switchAccounts$sk switchAccounts = _Translations$switchAccounts$sk._(_root);
	@override late final _Translations$qsonImport$sk qsonImport = _Translations$qsonImport$sk._(_root);
	@override late final _Translations$adifImport$sk adifImport = _Translations$adifImport$sk._(_root);
	@override late final _Translations$offline$sk offline = _Translations$offline$sk._(_root);
	@override late final _Translations$exportSettings$sk exportSettings = _Translations$exportSettings$sk._(_root);
	@override late final _Translations$templateEditor$sk templateEditor = _Translations$templateEditor$sk._(_root);
	@override late final _Translations$fileOpen$sk fileOpen = _Translations$fileOpen$sk._(_root);
	@override late final _Translations$sharedOperations$sk sharedOperations = _Translations$sharedOperations$sk._(_root);
	@override late final _Translations$diagInfo$sk diagInfo = _Translations$diagInfo$sk._(_root);
	@override late final _Translations$wrapped$sk wrapped = _Translations$wrapped$sk._(_root);
}

// Path: common
class _Translations$common$sk extends Translations$common$en {
	_Translations$common$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get save => 'Uložiť';
	@override String get ok => 'OK';
	@override String get cancel => 'Zrušiť';
	@override String get delete => 'Vymazať';
	@override String get create => 'Vytvoriť';
	@override String get error => 'Chyba';
	@override String get close => 'Zatvoriť';
	@override String get done => 'Hotovo';
	@override String get revert => 'Vrátiť späť';
	@override String get callsign => 'Volací znak';
	@override String get clear => 'Vymazať';
	@override String get dismiss => 'Zavrieť';
	@override String get copyDetails => 'Kopírovať podrobnosti';
	@override String get expand => 'Rozbaliť';
	@override String get collapse => 'Zbaliť';
	@override late final _Translations$common$list$sk list = _Translations$common$list$sk._(_root);
}

// Path: onboarding
class _Translations$onboarding$sk extends Translations$onboarding$en {
	_Translations$onboarding$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => 'Vitajte v Ham2K Power Logger!';
	@override String get welcomeBody => 'Máme pre vás niekoľko otázok, aby sme aplikáciu lepšie prispôsobili vašim potrebám.';
	@override String get skip => 'Preskočiť';
	@override String get kContinue => 'Pokračovať';
	@override String get back => 'Späť';
	@override String get next => 'Ďalej';
	@override String get done => 'Hotovo';
	@override String get callsignTitle => 'Aký je váš volací znak?';
	@override String get callsignBody => 'Aby vám bola táto aplikácia užitočná, potrebujete rádioamatérsku licenciu';
	@override String get callsignLabel => 'Volací znak operátora';
	@override String get alreadyHaveAccount => 'Už máte účet?';
	@override String get foundSiblingTitle => 'Prepojiť existujúci účet?';
	@override String foundSiblingBody({required Object app}) => 'Na tomto zariadení sme našli ${app}. Prepojte túto aplikáciu s rovnakým účtom a prenesú sa váš volací znak aj denníky.';
	@override String get foundPoloBody => 'Na tomto zariadení sme našli staršiu verziu Ham2K Portable Logger. Prepojte túto aplikáciu s rovnakým účtom a prenesú sa váš volací znak aj denníky.';
	@override String get foundSiblingsBody => 'Na tomto zariadení sme našli iné aplikácie Ham2K. Prepojte túto aplikáciu s účtom jednej z nich a prenesú sa váš volací znak aj denníky.';
	@override String linkWithApp({required Object app}) => 'Prepojiť s ${app}';
	@override String get linkWithPolo => 'Prepojiť s účtom zo staršej verzie';
	@override String get setUpFresh => 'Začať odznova';
	@override String get activitiesTitle => 'Obľúbené aktivity';
	@override String get activitiesBody => 'Zaujímajú vás niektoré z týchto populárnych aktivačných programov?';
	@override String get activitiesFooter => '(Ďalšie možnosti nájdete v Nastaveniach)';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'Synchronizácia v cloude';
	@override String get syncBody => 'Ham2K Log Filer uchováva zálohu vašich denníkov v cloude a synchronizuje ich medzi všetkými zariadeniami, na ktorých používate aplikácie Ham2K.';
	@override String get syncPricing => 'Je to zadarmo! Platené predplatné to však zrýchli.';
	@override String get syncLabel => 'Povoliť synchronizáciu v cloude';
	@override String get syncOffWarning => 'UPOZORNENIE: zvyšuje sa tým riziko straty údajov o prevádzke, napríklad ak vaše zariadenie zlyhá alebo sa stratí.';
	@override String get notNow => 'Teraz nie';
	@override String get consentTitle => 'Údaje a súkromie';
	@override String get consentUsageBody => 'Aby sme mohli aplikáciu zlepšovať, radi by sme zbierali údaje o výkone, zlyhaniach a používaní aplikácie.';
	@override String get consentUsageLabel => 'Zdieľať údaje o používaní aplikácie';
	@override String get consentOperationBody => 'Niektoré funkcie môžu zahŕňať zdieľanie údajov o vašej prevádzke s inými používateľmi. Kedykoľvek to môžete vypnúť.';
	@override String get consentOperationLabel => 'Zdieľať údaje o prevádzke';
	@override String get finishingSetupTitle => 'Dokončovanie nastavenia…';
	@override String get finishingSetup => 'Sťahovanie referenčných údajov…';
}

// Path: startScreen
class _Translations$startScreen$sk extends Translations$startScreen$en {
	_Translations$startScreen$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get credits => 'od KI2D a priateľov';
}

// Path: testerOverlay
class _Translations$testerOverlay$sk extends Translations$testerOverlay$en {
	_Translations$testerOverlay$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get tape => 'POZOR: STAVENISKO';
	@override String get warningTitle => 'Táto aplikácia je rozpracovaná';
	@override String get warningBody => 'Väčšina funkcií má nerovný povrch a všade hrozí zakopnutie. Pravidelne kontrolujte aktualizácie.';
	@override String whatsNew({required Object build}) => 'Novinky v builde ${build}';
	@override String get thanks => 'Ďakujeme, že riskujete svoj denník, aby ste nám pomohli túto aplikáciu zlepšiť!';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$sk extends Translations$extensionsPanel$en {
	_Translations$extensionsPanel$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'Aktivity';
	@override String get categoryAward => 'Diplomy';
	@override String get categoryContest => 'Súťaže';
	@override String get categoryLookup => 'Vyhľadávanie volacích znakov';
	@override String get categorySpots => 'Zdroje pre spoty';
	@override String get categoryDashboard => 'Panely prehľadu';
	@override String get categoryIntegration => 'Integrácie';
	@override String get categoryOther => 'Ostatné rozšírenia';
	@override String get searchHint => 'Hľadať rozšírenia';
	@override String get applying => 'Aktivácia zmien rozšírení, môže to chvíľu trvať…';
	@override String get noMatches => 'Vášmu hľadaniu nezodpovedajú žiadne rozšírenia';
	@override String get installFromFile => 'Nainštalovať zo súboru…';
	@override String installVersion({required Object version}) => 'Verzia ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => 'Snímka obrazovky ${n} z ${count}';
	@override String get aboutSection => 'O tomto rozšírení';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => 'Predchádzajúca snímka obrazovky';
	@override String get nextScreenshot => 'Ďalšia snímka obrazovky';
	@override String get screenshotUnavailable => 'Snímka obrazovky nie je k dispozícii';
	@override String get canReach => 'Toto rozšírenie môže kontaktovať';
	@override String canHoldConnection({required Object host}) => '${host}, cez trvalé pripojenie';
	@override String get canHoldLocalConnection => 'Zariadenia vo vašej lokálnej sieti, cez trvalé pripojenie';
	@override String canHearProgram({required Object program}) => '${program} vo vašej lokálnej sieti, na počúvanie toho, čo posiela';
	@override String canSendProgram({required Object program}) => '${program} vo vašej lokálnej sieti, na odosielanie správ';
	@override String canHearAndSendProgram({required Object program}) => '${program} vo vašej lokálnej sieti, na počúvanie toho, čo posiela, a na odosielanie správ';
	@override String get canUseLocation => 'Vašu polohu';
	@override String get canReadRadio => 'Vaše rádio, anténne prepínače a rotátory, na čítanie ich nastavení';
	@override String get canControlRadio => 'Vaše rádio, anténne prepínače a rotátory, na ich ovládanie a vysielanie — ladenie, výkon, CW, hlasové pamäte, PTT, antény a azimuty';
	@override String get canCommandRadioRaw => 'Vaše rádio, na odoslanie ľubovoľného príkazu v jeho vlastnom protokole — vrátane takých, ktoré vysielajú alebo menia jeho nastavenia';
	@override String get canReadCluster => 'DX cluster pod vaším prihlásením, na čítanie toho, čo posiela';
	@override String get canSpotCluster => 'DX cluster pod vaším prihlásením, na odosielanie spotov vo vašom mene';
	@override String get canCommandCluster => 'DX cluster pod vaším prihlásením, na odoslanie ľubovoľného príkazu vo vašom mene';
	@override String get canSetUserAgent => 'Predstavovať sa serverom vlastným menom';
	@override String get canChangeSettings => 'Vaše nastavenia, na zmenu ktoréhokoľvek z nich, cez svoje príkazy alebo samo od seba; cez svoje príkazy aj režim vývojára a experimenty';
	@override String get canControlLayouts => 'Vaše rozloženia, na prepínanie medzi nimi, presunutie panelu do popredia a pridanie vlastných rozložení';
	@override String get canControlTheme => 'Farby aplikácie, na ich zmenu namiesto vašich v zobrazení, rozložení alebo paneli, kým beží';
	@override String get canDownloadAnyUrl => 'Súbory s údajmi z ľubovoľnej webovej adresy, napríklad z tej, ktorú mu zadáte';
	@override String get canChangeDraft => 'Spojenie, ktoré práve zapisujete, na zmenu ktoréhokoľvek jeho poľa vrátane volacieho znaku, počas písania';
	@override String get canCapture => 'Vaše zachytené QSOs, na pridávanie spojení zapísaných inými programami, ktoré sa pridajú k prevádzke, ktorá ich prijíma, a na ich zmenu či vymazanie tak, ako to robia tieto programy';
	@override String get noCapabilities => 'Nepožaduje nič mimo aplikácie.';
	@override String get sandboxNote => 'Rozšírenia bežia v izolovanom prostredí: bez prístupu k vašim súborom a bez siete okrem toho, čo je tu uvedené.';
	@override String get installAction => 'Nainštalovať';
	@override String get updateAction => 'Aktualizovať';
	@override String get installFailed => 'Toto rozšírenie sa nepodarilo nainštalovať';
	@override String get uninstallAction => 'Odstrániť';
	@override String uninstallTitle({required Object name}) => 'Odstrániť ${name}?';
	@override String get uninstallBody => 'Toto rozšírenie a jeho nastavenia budú odstránené. Vaše denníky zostanú nedotknuté.';
	@override String installedMessage({required Object name}) => 'Nainštalované: ${name}';
	@override String get installDownloading => 'Sťahovanie…';
	@override String get installWaiting => 'Čakanie na inštaláciu…';
	@override String get installInstalling => 'Inštalácia…';
	@override String get installAwaitingApproval => 'Čakanie na vaše schválenie…';
	@override String installAlreadyRunning({required Object name}) => '${name} sa už inštaluje.';
	@override String updatedTo({required Object version}) => 'Aktualizované na ${version}';
	@override String installIncomplete({required Object name}) => 'Inštalácia ${name} sa nedokončila. Možno bude potrebné nainštalovať ho znova.';
	@override String uninstallFailed({required Object name}) => 'Nepodarilo sa odstrániť ${name}';
	@override String installedFrom({required Object source}) => 'Stiahnuté z ${source}';
	@override String secretsTitle({required Object name}) => 'Uložené prihlasovacie údaje pre ${name}';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => 'Inštalujete ${name} z ${source}, ale verzia, ktorú máte, pochádza z ${installedSource}. Chcete mu sprístupniť prihlasovacie údaje a heslá, ktoré ste uložili pre túto verziu?';
	@override String get secretsAllow => 'Povoliť';
	@override String get secretsRemove => 'Odstrániť ich';
	@override String get sourceHam2k => 'katalógu Ham2K';
	@override String get sourceFile => 'súboru';
	@override String secretsNotRemoved({required Object name}) => 'Nepodarilo sa odstrániť všetky uložené prihlasovacie údaje pre ${name}, preto nebolo nainštalované. Verzia, ktorú máte, zostáva nezmenená.';
	@override String secretsNotCarried({required Object name}) => 'Nepodarilo sa skopírovať všetky uložené prihlasovacie údaje do ${name}, preto nebolo nainštalované. Rozšírenie, ktoré nahrádza, zostáva nezmenené.';
	@override String installSourceUnknown({required Object name}) => 'Nepodarilo sa zistiť, odkiaľ pochádza nainštalované ${name}, preto nebolo aktualizované.';
	@override String downloadFailed({required Object source, required Object status}) => '${source} pre toto rozšírenie vrátil ${status}.';
	@override String get downloadTooLarge => 'Stiahnutý súbor je príliš veľký na to, aby bol rozšírením.';
	@override String get downloadNotSecure => 'Sťahovanie bolo presmerované na nezabezpečené miesto.';
	@override String get catalogLoading => 'Načítavanie katalógu…';
	@override String get catalogUnreachable => 'Katalóg je nedostupný';
	@override String get builtIn => 'Vstavané';
	@override String get updateAvailableBadge => 'Aktualizácia k dispozícii';
	@override String get updatesAvailableTitle => 'Aktualizácie rozšírení';
	@override String updateAvailableFor({required Object name}) => 'Pre ${name} je k dispozícii aktualizácia.';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} a ${count} ďalších treba aktualizovať.';
	@override String updatesAvailableFor({required Object names}) => '${names} treba aktualizovať.';
	@override String get pendingUpdatesSection => 'Čakajúce aktualizácie';
	@override String get updateAllAction => 'Aktualizovať všetko';
	@override String get updatesUnderWay => 'Tieto aktualizácie už prebiehajú.';
	@override String get updatesNothingLeft => 'Vaše rozšírenia sú aktuálne.';
	@override String get updatesNoticeAction => 'Viac informácií';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Aktualizovať ${count} rozšírenie?',
		few: 'Aktualizovať ${count} rozšírenia?',
		other: 'Aktualizovať ${count} rozšírení?',
	);
	@override String get upgradeDoneTitle => 'Vaše rozšírenia sú pripravené';
	@override String get upgradeDoneBody => 'Teraz pochádzajú z katalógu rozšírení Ham2K, takže sa môžu aktualizovať bez čakania na novú verziu aplikácie.';
	@override String upgradeDoneUnserved({required Object names}) => 'Neprenesené: ${names}.';
	@override String upgradeDoneRefused({required Object names}) => 'Nespustili sa: ${names}.';
	@override String get upgradeDoneRefusedHint => 'Stále sú nainštalované a označené v Nastaveniach › Rozšírenia — ich aktualizáciou tam ich obnovíte.';
	@override String get upgradeDoneUnservedHint => 'Katalóg za ne nemá priamu náhradu, preto v ňom hľadajte rozšírenia, ktoré pokrývajú to, čo ste používali.';
	@override String get retiredQp => 'QSO Parties';
	@override String get retiredStateparks => 'Podujatia v štátnych parkoch';
	@override String upgradeDoneMissing({required Object count}) => '${count} z vašich rozšírení ešte nedorazilo. Stiahnu sa, keď bude katalóg rozšírení nabudúce dostupný.';
	@override String get runtimeDeadBody => 'Vaše rozšírenia sa nespustili. Reštart aplikácie by ich mal obnoviť.';
	@override String get refusedTitle => 'Niektoré rozšírenia sa nespustili';
	@override String get upgradeBusyTitle => 'Nastavenie stále prebieha';
	@override String get upgradeRuntimeDeadTitle => 'Vaše rozšírenia nebežia';
	@override String get restoreTitle => 'Niektoré vaše rozšírenia chýbajú';
	@override String get restoreBody => 'Tieto rozšírenia, ktoré ste nainštalovali, nie sú na tomto zariadení. Môžeme ich znova stiahnuť z katalógu rozšírení Ham2K:';
	@override String get restoreFromFile => 'Nainštalované zo súboru. Nainštalujte ich znova z ich súborov alebo ich zabudnite:';
	@override String get restoreOtherCatalog => 'Nainštalované z iného katalógu rozšírení, preto tu nie sú k dispozícii:';
	@override String get restoreForget => 'Zabudnúť';
	@override String get restoreInstall => 'Nainštalovať';
	@override String get restoreLater => 'Neskôr';
	@override String get restoreInstalling => 'Inštalácia vašich rozšírení…';
	@override String get restoreDoneTitle => 'Vaše rozšírenia sú späť';
	@override String restoreDoneBody({required Object names}) => 'Znova nainštalované: ${names}.';
	@override String get restorePartialTitle => 'Niektoré rozšírenia sa nepodarilo nainštalovať';
	@override String restoreFailed({required Object names}) => 'Nepodarilo sa nainštalovať: ${names}. Ponúkneme ich znova pri ďalšom otvorení aplikácie.';
	@override String get restoreBusyBody => 'Aplikácia stále nastavuje vaše rozšírenia. Ponúkneme ich znova pri ďalšom otvorení aplikácie.';
	@override String get restoreRuntimeDeadBody => 'Znova sme ich nainštalovali, ale vaše rozšírenia sa nespustili. Reštart aplikácie by ich mal obnoviť.';
	@override String revokedTitle({required Object name}) => 'Rozšírenie ${name} bolo stiahnuté';
	@override String get revokedBody => 'Katalóg túto verziu stiahol, preto bola vypnutá.';
	@override String forceDisabledTitle({required Object name}) => 'Rozšírenie ${name} bolo vypnuté';
	@override String get forceDisabledBody => 'Ham2K toto rozšírenie nateraz vypol.';
	@override String replacedTitle({required Object name}) => 'Rozšírenie ${name} bolo nahradené';
	@override String replacedBody({required Object replacement}) => 'Nahrádza ho ${replacement}. Prepnúť sa môžete v Rozšíreniach.';
	@override String replacedBy({required Object name}) => 'Nahradené rozšírením ${name}';
	@override String replacedByInstalled({required Object name}) => 'Nahradené rozšírením ${name}, ktoré už máte';
	@override String get replaceAction => 'Nahradiť';
	@override String replaceInstalledBody({required Object replacement}) => 'Jeho nastavenia sa presunú do ${replacement}, ktoré už máte. Vaše denníky zostanú nedotknuté.';
	@override String get downloadHashMismatch => 'Stiahnutý súbor nie je rozšírenie, ktoré opísal katalóg.';
	@override String catalogVersionUnknown({required Object version, required Object key}) => 'Katalóg nemá verziu ${version} rozšírenia ${key}.';
	@override String get catalogLinkUnknown => 'Tento odkaz do katalógu neurčuje verziu rozšírenia.';
	@override String catalogNoRelease({required Object key}) => 'Katalóg nemá na tejto vetve žiadne vydanie ${key}.';
	@override String get installFromLink => 'Nainštalovať z odkazu';
	@override String get unstableReleaseWarning => 'Toto je nestabilné vydanie, ktoré jeho vydavateľ neoznačil za hotové. Môže sa správať nesprávne a bude naďalej dostávať nestabilné aktualizácie.';
	@override String get assistantWarning => 'Toto je asistent: sleduje všetko, čo počas prevádzky robíte, a sám od seba na to reaguje. Asistenti majú priamy prístup k nastaveniam aplikácie, môžu ovládať vaše rozloženia a počas prevádzky vás môžu vyrušiť. Inštalujte ho iba zo zdroja, ktorému naozaj dôverujete.';
	@override String get bleedingReleaseWarning => 'Toto je vývojové vydanie: rozpracovaná práca, ktorá sa môže pokaziť alebo stratiť svoje nastavenia. Bude naďalej dostávať vývojové aktualizácie.';
	@override String get channelUnstable => 'Nestabilná';
	@override String get channelBleeding => 'Vývojová';
	@override String get followsUnstable => 'Dostáva nestabilné a stabilné vydania';
	@override String get followsBleeding => 'Dostáva vývojové, nestabilné a stabilné vydania';
	@override String get followStableAction => 'Sledovať iba stabilné vydania';
	@override String get revokedBadge => 'Stiahnuté';
	@override String get forceDisabledBadge => 'Vypol Ham2K';
	@override String get refusedBadge => 'Nenačítalo sa';
	@override String get downloadNotHttps => 'Sťahovanie neprebieha cez zabezpečené pripojenie.';
	@override String downloadUnreachable({required Object source}) => '${source} nie je pre toto rozšírenie dostupný.';
	@override String get detailsAction => 'Podrobnosti';
	@override String get installedFromFile => 'Nainštalované zo súboru';
	@override String get detailsWhatItDoes => 'Poskytuje podporu pre';
	@override String get installedPreloaded => 'Predinštalované';
	@override String get hookAccount => 'Prihlásenie do účtu';
	@override String get hookCallNotes => 'Poznámky k volacím znakom';
	@override String get hookDataFile => 'Offline dáta';
	@override String get hookExport => 'Export';
	@override String get hookLookup => 'Vyhľadávanie volacích znakov';
	@override String get hookScoring => 'Bodovanie';
	@override String get hookSpots => 'Spoty';
	@override String hookHunting({required Object program}) => 'Lov ${program}';
	@override String hookActivating({required Object program}) => 'Aktivácia ${program}';
	@override String get suggestedSection => 'Navrhované';
	@override String moreAvailableSection({required Object count}) => 'Ďalšie k dispozícii (${count})';
}

// Path: home
class _Translations$home$sk extends Translations$home$en {
	_Translations$home$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get newOperation => 'Nová prevádzka';
	@override String get stationCallsign => 'Volací znak stanice';
	@override String get titleOptional => 'Názov (nepovinné)';
	@override String get emptyList => 'Zatiaľ žiadne prevádzky. Vytvorte novú a začnite logovať.';
	@override String get quickLookup => 'Rýchle vyhľadávanie';
	@override late final _Translations$home$nav$sk nav = _Translations$home$nav$sk._(_root);
	@override late final _Translations$home$panels$sk panels = _Translations$home$panels$sk._(_root);
	@override String get toggleNav => 'Zobraziť alebo skryť popisy navigácie';
	@override late final _Translations$home$logs$sk logs = _Translations$home$logs$sk._(_root);
}

// Path: chase
class _Translations$chase$sk extends Translations$chase$en {
	_Translations$chase$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'loví';
	@override String goalsTwo({required Object first, required Object second}) => '${first} a ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}, ${second} a ďalšie';
	@override late final _Translations$chase$station$sk station = _Translations$chase$station$sk._(_root);
	@override late final _Translations$chase$periodInline$sk periodInline = _Translations$chase$periodInline$sk._(_root);
	@override late final _Translations$chase$periodStats$sk periodStats = _Translations$chase$periodStats$sk._(_root);
	@override late final _Translations$chase$period$sk period = _Translations$chase$period$sk._(_root);
	@override late final _Translations$chase$goals$sk goals = _Translations$chase$goals$sk._(_root);
	@override late final _Translations$chase$panels$sk panels = _Translations$chase$panels$sk._(_root);
	@override late final _Translations$chase$claims$sk claims = _Translations$chase$claims$sk._(_root);
	@override late final _Translations$chase$notice$sk notice = _Translations$chase$notice$sk._(_root);
	@override late final _Translations$chase$alerts$sk alerts = _Translations$chase$alerts$sk._(_root);
	@override String get checklists => 'Postup lovu';
	@override late final _Translations$chase$imports$sk imports = _Translations$chase$imports$sk._(_root);
}

// Path: dialogs
class _Translations$dialogs$sk extends Translations$dialogs$en {
	_Translations$dialogs$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'Podrobnosti o prevádzke';
	@override String get activities => 'Aktivity';
	@override String get stationCallsign => 'Volací znak stanice';
	@override String get advanced => 'Pokročilé';
	@override String get operatingPosition => 'Pracovisko (viac staníc)';
	@override String get stationOwnerCall => 'Volací znak majiteľa stanice';
	@override String get assistance => 'Asistencia';
	@override String get assistanceDescription => 'Používať spotovacie služby a iné zdroje informácií';
	@override String get selfSpotting => 'Self-spotovanie';
	@override String get selfSpottingDescription => 'Povoliť funkcie, ktoré hlásia informácie o vašej frekvencii';
	@override String disabledByRules({required Object rules}) => 'Vypnuté kvôli pravidlám ${rules}';
	@override late final _Translations$dialogs$lookupDespiteAssistance$sk lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$sk._(_root);
	@override String get notes => 'Poznámky';
	@override String get deleteOperationTitle => 'Vymazať prevádzku';
	@override String get purgeTestsTitle => 'Vyčistiť testovacie prevádzky';
	@override String get purgeTestsBody => 'Týmto sa natrvalo vymažú tieto testovacie prevádzky a ich QSOs. Toto sa nedá vrátiť späť.';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Navyše ${count} testovacie spojenie, ktoré nepatrí do žiadnej prevádzky.',
		few: 'Navyše ${count} testovacie spojenia, ktoré nepatria do žiadnej prevádzky.',
		other: 'Navyše ${count} testovacích spojení, ktoré nepatria do žiadnej prevádzky.',
	);
	@override String get purgeTestsAction => 'Vyčistiť';
	@override String get syncAllTitle => 'Nahradiť denník tohto zariadenia?';
	@override String syncAllBody({required Object qsos}) => 'SYNCALL zálohuje a vymaže ${qsos} z tohto zariadenia a potom znova stiahne denník účtu zo servera. Záloha zostane v databáze tohto zariadenia.';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} QSO ešte nebolo synchronizované — server ho nikdy neprijal a NEVRÁTI sa.',
		few: '${n} QSOs ešte neboli synchronizované — server ich nikdy neprijal a NEVRÁTIA sa.',
		other: '${n} QSOs ešte nebolo synchronizovaných — server ich nikdy neprijal a NEVRÁTIA sa.',
	);
	@override String get syncAllAction => 'Vymazať a znova synchronizovať';
	@override String get receivedPurgesTitle => 'Testovacie prevádzky odstránené inde';
	@override String get receivedPurgesBody => 'Tieto boli vymazané ako testovacie prevádzky na inom zariadení. Odstrániť ich aj tu? Týmto sa natrvalo vymažú spolu s ich QSOs a nedá sa to vrátiť späť.';
	@override String get receivedPurgesAction => 'Odstrániť';
	@override late final _Translations$dialogs$callChange$sk callChange = _Translations$dialogs$callChange$sk._(_root);
}

// Path: operation
class _Translations$operation$sk extends Translations$operation$en {
	_Translations$operation$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'Táto prevádzka je vymazaná. Obnovte ju, ak chcete zapisovať spojenia alebo robiť zmeny.';
	@override late final _Translations$operation$tabs$sk tabs = _Translations$operation$tabs$sk._(_root);
	@override late final _Translations$operation$positions$sk positions = _Translations$operation$positions$sk._(_root);
	@override String get deleteOperation => 'Vymazať prevádzku';
	@override String get loggingControlsStale => 'Polia aktivít môžu byť neaktuálne — otvorte prevádzku znova, aby sa obnovili';
	@override String get scoringQsos => 'Bodovanie QSOs';
	@override String get vfoKeysNoFrequency => 'Chýba frekvencia, od ktorej ladiť — zadajte ju alebo pripojte rádio';
	@override String get spotKeysNoneUp => 'Vyššie v pásme už nie sú žiadne spoty';
	@override String get spotKeysNoneDown => 'Nižšie v pásme už nie sú žiadne spoty';
	@override String get spotKeysNoMultUp => 'Vyššie v pásme už nie sú žiadne nové násobiče';
	@override String get spotKeysNoMultDown => 'Nižšie v pásme už nie sú žiadne nové násobiče';
	@override String get spotKeysWrappedUp => 'Pokračuje sa od spodného okraja pásma';
	@override String get spotKeysWrappedDown => 'Pokračuje sa od horného okraja pásma';
	@override String get generalOperation => 'Všeobecná prevádzka';
	@override late final _Translations$operation$lifecycle$sk lifecycle = _Translations$operation$lifecycle$sk._(_root);
	@override String titleFor({required Object value}) => 'pre ${value}';
	@override String titleAt({required Object value}) => 'na ${value}';
	@override String segmentNow({required Object description}) => 'Teraz ${description}';
	@override String get testOperationSuffix => 'Testovanie';
	@override late final _Translations$operation$menu$sk menu = _Translations$operation$menu$sk._(_root);
	@override late final _Translations$operation$layout$sk layout = _Translations$operation$layout$sk._(_root);
	@override late final _Translations$operation$export$sk export = _Translations$operation$export$sk._(_root);
	@override late final _Translations$operation$spots$sk spots = _Translations$operation$spots$sk._(_root);
	@override late final _Translations$operation$import$sk import = _Translations$operation$import$sk._(_root);
}

// Path: map
class _Translations$map$sk extends Translations$map$en {
	_Translations$map$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$sk outlineIssue = _Translations$map$outlineIssue$sk._(_root);
	@override String get outlinesDisclaimer => 'Obrysy sú iba orientačné. Overte si to sami!';
	@override String outlinesCredit({required Object sources}) => 'Obrysy: ${sources}';
	@override String boundariesCredit({required Object sources}) => 'Hranice: ${sources}';
	@override String facilitiesCredit({required Object sources}) => 'Vybavenosť: ${sources}';
	@override String get fullCredits => 'Úplné zdroje údajov';
	@override String get fewerCredits => 'Menej zdrojov';
	@override String get emptyState => 'Zatiaľ žiadne polohy QSOs.\nZobrazia sa tu QSOs s lokátorom, štátom alebo krajinou.';
	@override String get unavailable => 'Mapa momentálne nie je k dispozícii.';
	@override String qthPopupTitle({required Object grid}) => 'QTH: ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => 'Plochá';
	@override String get globe => 'Glóbus';
	@override String get zoomIn => 'Priblížiť';
	@override String get zoomOut => 'Oddialiť';
	@override String get resetNorth => 'Otočiť severom nahor';
	@override late final _Translations$map$postcard$sk postcard = _Translations$map$postcard$sk._(_root);
}

// Path: mapsView
class _Translations$mapsView$sk extends Translations$mapsView$en {
	_Translations$mapsView$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapy';
	@override String get searchHint => 'Hľadať parky, vrcholy a ďalšie';
	@override String get activities => 'Aktivity';
	@override String get layers => 'Vrstvy';
	@override String get baseMap => 'Podkladová mapa';
	@override String get satellite => 'Satelit (Esri)';
	@override String get facilities => 'Vybavenosť parkov';
	@override String get boundaries => 'Hranice';
	@override String get currentLocation => 'Aktuálna poloha';
	@override String noMatches({required Object text}) => 'Pre „${text}“ sa nič nenašlo';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} referencia na ${where}',
		few: '${count} referencie na ${where}',
		other: '${count} referencií na ${where}',
	);
	@override String get startOperation => 'Spustiť prevádzku s týmito referenciami';
}

// Path: activitiesView
class _Translations$activitiesView$sk extends Translations$activitiesView$en {
	_Translations$activitiesView$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aktivity';
	@override String get activitiesCountZero => 'Nie sú vybrané žiadne aktivity';
	@override String get activitiesCountOne => '1 aktivita';
	@override String activitiesCountOther({required Object count}) => 'Aktivity: ${count}';
	@override String get empty => 'Zatiaľ žiadne aktivity — pridajte nejakú pomocou časti Návrhy a vyhľadávanie nižšie';
	@override String get removeActivity => 'Odstrániť';
	@override String openReferenceLink({required Object name}) => 'Otvoriť ${name}';
	@override String get editActivity => 'Upraviť aktivitu';
	@override String get chooseLocation => 'Vyberte, na ktorom z jej miest sa nachádzate';
	@override String changeLocation({required Object location}) => 'Poloha: ${location}. Zmeniť polohu';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${location} (z ${count} miesta)',
		few: '${location} (z ${count} miest)',
		other: '${location} (z ${count} miest)',
	);
	@override String get manageExtensions => 'Spravovať rozšírenia';
	@override String get manage => 'Spravovať';
	@override String activitiesTitle1({required Object first}) => 'Typy aktivít: ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'Typy aktivít: ${first} a ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'Typy aktivít: ${first}, ${second} a ${more} ďalších';
	@override String get reference => 'Referencia';
	@override String get invalidReference => 'Neplatná';
	@override String get duplicateReference => 'Už pridaná';
	@override late final _Translations$activitiesView$gpsOrReference$sk gpsOrReference = _Translations$activitiesView$gpsOrReference$sk._(_root);
	@override String get searchHint => 'Hľadať podľa názvu, referencie alebo čohokoľvek iného…';
	@override String get noSuggestions => 'Žiadne zhody';
	@override String get noSuggestionsHint => 'Hľadajte vyššie podľa názvu alebo čísla referencie';
	@override String get noSuggestionsExample => '(napríklad ‚trail’ alebo ‚4556’)';
	@override String get allOptions => 'Typy aktivít';
	@override String get determiningLocation => 'Zisťovanie aktuálnej polohy…\nČakanie na GPS na nájdenie referencií v blízkosti';
	@override String get locationUnavailableTitle => 'Údaje o polohe nie sú k dispozícii';
	@override String get locationDeniedTitle => 'Prístup k polohe bol zamietnutý';
	@override String get locationBlockedTitle => 'Prístup k polohe je zablokovaný';
	@override String get noNearbyReason => 'Nemožno určiť referencie v blízkosti';
	@override String locationManualHint({required Object icon}) => 'Ťuknite na ${icon} a zadajte polohu ručne,\nalebo jednoducho hľadajte referencie podľa názvu';
	@override String get locationGrantAction => 'Povoliť prístup k polohe';
	@override String get locationSettingsAction => 'Otvoriť nastavenia';
	@override String get locationSettingsUnavailable => 'Povoľte prístup k polohe v systémových nastaveniach';
	@override String get locationGrantRefused => 'Stále bez polohy — systém to znova zamietol';
	@override String get searchUnavailableTitle => 'Vyhľadávanie aktivít nie je k dispozícii';
	@override String get searchUnavailableReason => 'Rozšírenie aktivity nedokázalo odpovedať na vyhľadávanie. Skúste to o chvíľu znova.';
	@override String get emptySheet => 'Pridajte nejakú pomocou návrhov a vyhľadávania nižšie';
	@override String get exports => 'Exporty';
	@override String get exportLogs => 'Exportovať denníky';
	@override String get tools => 'Nástroje';
	@override String get toolsTitle => 'Nástroje prevádzky';
	@override String get operationDetails => 'Podrobnosti o prevádzke';
	@override String get share => 'Zdieľať';
	@override String get shareOperation => 'Zdieľať prevádzku…';
	@override String get sharingOperation => 'Zdieľanie…';
	@override String get sharedOperation => 'Zdieľaná prevádzka';
	@override String get operatorTitle => 'Operátor';
	@override String get joinCode => 'Kód na pripojenie';
	@override String get joinCodeHint => 'Ostatní sa môžu k tejto prevádzke pripojiť pomocou tohto kódu';
	@override String get joinCodeNotSynced => 'Zatiaľ nesynchronizované';
	@override String get joinCodeWaiting => 'Kód sa zobrazí, keď sa toto zariadenie synchronizuje.';
	@override String get newJoinCode => 'Nový kód';
	@override String get copyJoinCode => 'Kopírovať kód';
	@override String get copiedJoinCode => 'Kód na pripojenie skopírovaný';
	@override String get sharingAutoAdmit => 'Prijímať všetky nové žiadosti ako „pozorovateľ“';
	@override String get sharingAutoAdmitOn => 'Každý, kto má kód na pripojenie, sa pridá ako „pozorovateľ“, bez pýtania';
	@override String get sharingAutoAdmitOff => 'Každého člena treba schváliť ručne';
	@override String get shareFailed => 'Túto prevádzku sa nepodarilo zdieľať';
	@override String get sharingRequests => 'Žiadosti';
	@override String get sharingMembers => 'Členovia';
	@override String get sharingRemoved => 'Odstránení';
	@override String sharingDevice({required Object id}) => 'Zariadenie č. ${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'Zariadenie č. ${id} - ${name}';
	@override String get sharingViewer => 'Pozorovateľ';
	@override String get sharingLogger => 'Zapisovateľ';
	@override String get sharingEditor => 'Editor';
	@override String get sharingManager => 'Správca';
	@override String get sharingDecline => 'Odmietnuť';
	@override String get sharingRemove => 'Odstrániť';
	@override String get sharingLetBackIn => 'Pustiť späť';
	@override String get sharingRefusedTitle => 'Člen nezmenený';
	@override String get sharingRefusedText => 'O tomto členovi už skôr padlo iné rozhodnutie.';
	@override String get archive => 'Archivovať';
	@override String get deleteOperation => 'Vymazať prevádzku';
	@override String get undeleteOperation => 'Obnoviť prevádzku';
	@override String get alreadySelected => 'Už vybrané';
	@override String get selected => 'Vybrané';
	@override String pickPosition({required Object index, required Object count}) => '${index} z ${count}';
	@override String get previousPick => 'Predchádzajúca zhoda';
	@override String get nextPick => 'Ďalšia zhoda';
	@override String get retiredReference => 'Zrušená';
	@override String enableExtension({required Object name}) => 'Povoliť ${name}';
	@override String get enableExtensionHint => 'Toto rozšírenie zodpovedá vášmu hľadaniu, ale momentálne nie je povolené';
	@override String get enableExtensionForRefHint => 'Toto rozšírenie spracúva jednu z referencií tejto prevádzky, ale momentálne nie je povolené';
	@override String extensionNotRunning({required Object name}) => '${name} nie je spustené';
	@override String get extensionNotRunningHint => 'Toto rozšírenie bolo vypnuté, viac informácií nájdete v nastaveniach rozšírení';
	@override String installExtension({required Object name}) => 'Nainštalovať ${name}';
	@override String get installExtensionHint => 'Toto rozšírenie zodpovedá vášmu hľadaniu, ale nie je nainštalované';
	@override String get onlyCatalogMatches => 'Žiadne zhody\nNiektoré rozšírenia v katalógu môžu mať výsledky.\nNainštalujte ich v časti Typy aktivít nižšie.';
	@override String get setupUnavailable => 'Nastavenie tejto aktivity sa nepodarilo načítať — skúste to znova cez Spravovať';
	@override String get controlsUnavailableTitle => 'Ovládanie aktivít nie je k dispozícii';
	@override String get controlsUnavailableReason => 'Vaše referencie sú v bezpečí, ale ich úprava momentálne nie je k dispozícii.';
	@override String get controlsUnavailableRetry => 'Skúsiť znova';
	@override String get onlyDisabledMatches => 'Žiadne zhody\nNiektoré dostupné rozšírenia môžu mať výsledky.\nPovoľte ich v časti Typy aktivít nižšie.';
	@override String get onlyNotRunningMatches => 'Žiadne zhody\nNiektoré rozšírenia, ktoré môžu mať výsledky, nie sú spustené.\nPozrite si Typy aktivít nižšie.';
	@override String get mapToggle => 'Mapa';
	@override String get searchToggle => 'Hľadať';
	@override String get addToOperation => 'Pridať do prevádzky';
	@override String get addToOperationShort => 'Pridať';
	@override String get mapEmptyState => 'Žiadne výsledky na zobrazenie na mape';
	@override String get mapEmptyStateHint => 'Prepnite späť na zoznam alebo hľadajte niečo iné';
	@override String get integrations => 'Integrácie';
}

// Path: loggingControls
class _Translations$loggingControls$sk extends Translations$loggingControls$en {
	_Translations$loggingControls$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => 'Čas (UTC)';
	@override String get timeInvalid => 'Neplatný čas: zadajte ho ako 0802 alebo 08:02';
	@override String get dateInvalid => 'Neplatný dátum: zadajte ho ako 2026-12-12 alebo 20261212';
	@override String get date => 'Dátum';
	@override String get now => 'Teraz';
	@override String get manualTimeSettings => 'Ručný čas';
	@override String get manualTimeIncrement => 'Prírastok na QSO';
	@override String get manualTimeIncrementNone => 'Žiadny';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} minúta',
		few: '${count} minúty',
		other: '${count} minút',
	);
	@override String get frequency => 'Frekvencia';
	@override String get mode => 'Mód';
	@override String get theirCall => 'Ich volací znak';
	@override String get noteField => 'Poznámka';
	@override String get todoField => 'Úloha';
	@override String get sent => 'Odoslané';
	@override String get rcvd => 'Prijaté';
	@override String get more => 'Viac';
	@override String get revert => 'Vrátiť späť';
	@override String get undoDelete => 'Vrátiť vymazanie';
	@override String get restore => 'Obnoviť';
	@override String get wipe => 'Vymazať';
	@override String get undo => 'Vrátiť späť';
	@override String get pendingDeleteTapWarning => 'Ťuknite na kôš ešte raz a toto QSO sa vymaže';
	@override String get pendingDeleteClickWarning => 'Kliknite na kôš ešte raz a toto QSO sa vymaže';
	@override String get deletedQsoWarning => 'Vymazané QSO';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'Ťuknite na kôš ešte raz a vymaže sa: ${kind}';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'Kliknite na kôš ešte raz a vymaže sa: ${kind}';
	@override String deletedEventWarning({required Object kind}) => 'Vymazané: ${kind}';
	@override String get timeControl => 'Čas';
	@override String get radioControl => 'Rádio';
	@override String get powerControl => 'Výkon';
	@override String get notesControl => 'Poznámky';
	@override String get operatorControl => 'Operátor';
	@override String get operatorField => 'Operátor';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} volací znak',
		few: '${count} volacie znaky',
		other: '${count} volacích znakov',
	);
	@override String get editStationCalls => 'Upraviť zoznam';
	@override String get stationCallsTitle => 'Volacie znaky stanice';
	@override String get stationCallsHint => 'Volacie znaky pridané tu platia od nasledujúceho spojenia. Odstránený volací znak si ponechá spojenia, ktoré pod ním už boli zapísané.';
	@override String get stationCallsAdd => 'Pridať volací znak';
	@override String get stationCallsAddButton => 'Pridať';
	@override String stationCallsRemove({required Object call}) => 'Odstrániť ${call}';
	@override String stationSaveFailed({required Object error}) => 'Nepodarilo sa zmeniť operátora alebo volacie znaky stanice: ${error}';
	@override String get power => 'Výkon';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'Ovládanie logovania';
	@override String get spottingControl => 'Spotovanie';
	@override String get spottingSelfControl => 'Self-spotovanie';
	@override String spotSelfAt({required Object freq}) => 'Self-spot na ${freq}';
	@override String spotOtherAt({required Object call, required Object freq}) => 'Spot ${call} na ${freq}';
	@override String spotTooLate({required Object call}) => 'Príliš neskoro na spot ${call}';
	@override String get spotNoFreq => 'Najprv nastavte frekvenciu pre spot';
	@override String get selfSpotDisabled => 'Self-spot vypnutý';
	@override String get spotComment => 'Komentár';
	@override String get spottingAutoControl => 'Auto re-spot';
	@override String spotAutoEvery({required Object minutes}) => 'Re-spot každých ${minutes} min';
	@override String spotAutoNext({required Object time}) => 'Auto za ${time}. Zastaviť?';
	@override String spotAutoInMinutes({required Object minutes}) => 'Auto za ${minutes} min';
	@override String spotAutoInSeconds({required Object seconds}) => 'Auto za ${seconds} s';
	@override String spotAutoInCount({required Object seconds}) => 'Auto za ${seconds}';
	@override String get spotAutoNotStarted => 'Auto re-spot sa nespustil: spot neprešiel';
	@override String get spotAutoMoved => 'Auto re-spot sa nespustil: frekvencia sa počas spotovania zmenila';
	@override String get spotAutoStopped => 'Auto re-spot zastavený';
	@override String get spotAutoLeftFreq => 'Auto re-spot zastavený: frekvencia sa zmenila';
	@override String get spotAutoNoFreq => 'Auto re-spot zastavený: rádio nehlási frekvenciu';
	@override String get spotBusy => 'Ešte sa odosiela iný spot';
	@override String get bandOrFreqRequired => 'Pred zápisom nastavte frekvenciu alebo pásmo';
	@override String get modeRequired => 'Pred zápisom vyberte mód';
	@override String get localSpotNeedsFrequency => 'Lokálny spot potrebuje frekvenciu';
	@override String get localSpotNeedsLiveTime => 'Lokálne spoty sa vytvárajú iba v reálnom čase';
	@override String get localSpotsOff => 'Lokálne spoty sú vypnuté v Nastaveniach › Spotovanie';
	@override String incompleteExchange({required Object fields}) => 'Vyplňte ${fields} alebo dajte ? tam, kde ste nezachytili';
	@override String incompleteExchangeShift({required Object fields}) => 'Vyplňte ${fields} alebo dajte ? tam, kde ste nezachytili. Shift+Enter to zapíše tak, ako je';
	@override String get missingBand => 'Bez pásma';
	@override String get missingMode => 'Bez módu';
	@override String saveFailed({required Object error}) => 'Nepodarilo sa uložiť: ${error}';
	@override String deleteFailed({required Object error}) => 'Nepodarilo sa vymazať: ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call} nezapísané. ${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call} nezapísané';
	@override String get slideNoCall => 'Spot nezapísaný: nemá volací znak';
	@override String get slideEditOpen => 'Spojenie je otvorené na úpravu';
	@override String get slideEntryInProgress => 'Logovací panel má rozpracovaný záznam';
	@override late final _Translations$loggingControls$info$sk info = _Translations$loggingControls$info$sk._(_root);
}

// Path: formChrome
class _Translations$formChrome$sk extends Translations$formChrome$en {
	_Translations$formChrome$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get untitled => '(bez názvu)';
	@override String get showMore => 'Zobraziť viac';
	@override String get showAll => 'Zobraziť všetko';
	@override String get showFewer => 'Zobraziť menej';
	@override String get defaults => 'Predvolené';
	@override String get search => 'Hľadať';
	@override String get clear => 'Vymazať';
	@override String get openPage => 'Otvoriť stránku';
	@override String get connected => 'Pripojené';
	@override String get notConnected => 'Nepripojené';
	@override String get manage => 'Spravovať';
	@override String get connect => 'Pripojiť';
	@override String get formTitle => 'Formulár';
	@override String addItem({required Object label}) => 'Pridať ${label}';
	@override String editItem({required Object label}) => 'Upraviť ${label}';
	@override String multiselectStatus({required Object shown, required Object total, required Object selected}) => 'Zobrazuje sa ${shown} z ${total} (vybrané: ${selected})';
	@override String validationError({required Object error}) => 'Chyba overenia: ${error}';
	@override String transformationError({required Object error}) => 'Chyba transformácie: ${error}';
	@override String get notANumber => 'Nie je to číslo';
	@override String actionError({required Object error}) => 'Chyba: ${error}';
	@override String get removeItem => 'Vymazať';
	@override String deleteItemTitle({required Object name}) => 'Vymazať ${name}?';
	@override String get storageUnavailable => 'Prihlasovacie údaje nie sú k dispozícii';
	@override String get notSaved => 'Neuložené: túto zmenu sa nepodarilo uložiť';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$sk extends Translations$qsoEditForm$en {
	_Translations$qsoEditForm$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Upraviť QSO';
	@override String get operatorCall => 'Operátor';
	@override String get position => 'Pracovisko';
	@override String get ourGrid => 'Náš lokátor';
	@override String get theirName => 'Meno';
	@override String get theirGrid => 'Lokátor';
	@override String get theirState => 'Štát';
	@override String get band => 'Pásmo';
	@override String get notes => 'Poznámky';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => 'Ich informácie';
	@override String get sectionOur => 'Naše informácie';
	@override String get sectionNotes => 'Poznámky';
	@override String get theirCity => 'Mesto';
	@override String get theirCounty => 'Kraj';
	@override String get theirEntity => 'Entita';
	@override String get theirCqZone => 'CQ zóna';
	@override String get theirItuZone => 'ITU zóna';
	@override String get theirArrlSection => 'ARRL sekcia';
	@override String get theirLat => 'Zemepisná šírka';
	@override String get theirLon => 'Zemepisná dĺžka';
	@override String get theirPower => 'Ich výkon';
}

// Path: qsoList
class _Translations$qsoList$sk extends Translations$qsoList$en {
	_Translations$qsoList$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Zatiaľ žiadne QSOs — urobte s niekým spojenie!';
	@override String get bandOrModeWarning => 'Skontrolujte, či máte správne pásmo a mód';
	@override String get today => 'Dnes';
	@override String get yesterday => 'Včera';
	@override String get tomorrow => 'Zajtra';
	@override late final _Translations$qsoList$find$sk find = _Translations$qsoList$find$sk._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$sk extends Translations$loggingPanel$en {
	_Translations$loggingPanel$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get stats => 'Štatistiky prevádzky';
	@override String get scoring => 'Bodovanie';
	@override String get duplicates => 'Duplikáty';
}

// Path: fyi
class _Translations$fyi$sk extends Translations$fyi$en {
	_Translations$fyi$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'Vysoké PSV ${swr}';
	@override String swrWarning({required Object swr}) => 'PSV ${swr}';
	@override String respotIn({required Object seconds}) => 'Re-spot za ${seconds} s';
	@override String spottedBy({required Object spotter}) => 'Spot od ${spotter}';
	@override String spottedByOn({required Object spotter, required Object freq}) => 'Spot od ${spotter} na ${freq}';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$sk extends Translations$callInfo$en {
	_Translations$callInfo$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => 'Zobraziť obrázok';
	@override String loadPhotoFrom({required Object host}) => 'Načítať fotografiu z ${host}';
	@override String get imageUnavailable => 'Fotografia nie je k dispozícii';
	@override String get photo => 'Fotografia';
	@override String get notes => 'Poznámky';
	@override String distanceTo({required Object distance}) => '${distance} do';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) do';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) do';
	@override String distanceAway({required Object distance}) => '${distance} ďaleko';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) ďaleko';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) ďaleko';
	@override String get awayPortable => 'Prenosná';
	@override String get awayMobile => 'Mobilná';
	@override String get awayMaritimeMobile => 'Námorná mobilná';
	@override String get awayAeronauticalMobile => 'Letecká mobilná';
	@override String get awayParachuteMobile => 'Padáková mobilná';
	@override String withAway({required Object place, required Object away}) => '${place} (${away})';
	@override String get thisOpCountOne => '1 QSO v tejto prevádzke';
	@override String thisOpCountOther({required Object count}) => '${count} QSOs v tejto prevádzke';
	@override String get otherOpsCountOne => '1 QSO v iných prevádzkach';
	@override String otherOpsCountOther({required Object count}) => '${count} QSOs v iných prevádzkach';
	@override String andMore({required Object count}) => '… a ${count} ďalších';
	@override String withCall({required Object call}) => 's ${call}';
	@override String fromOperation({required Object where}) => 'z ${where}';
	@override late final _Translations$callInfo$history$sk history = _Translations$callInfo$history$sk._(_root);
}

// Path: settings
class _Translations$settings$sk extends Translations$settings$en {
	_Translations$settings$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nastavenia';
	@override String get language => 'Jazyk';
	@override String languageSystem({required Object language}) => 'Podľa nastavení systému (${language})';
	@override late final _Translations$settings$theme$sk theme = _Translations$settings$theme$sk._(_root);
	@override late final _Translations$settings$themeDescription$sk themeDescription = _Translations$settings$themeDescription$sk._(_root);
	@override String get fontScale => 'Veľkosť písma';
	@override late final _Translations$settings$fontScaleOpts$sk fontScaleOpts = _Translations$settings$fontScaleOpts$sk._(_root);
	@override late final _Translations$settings$keepDeviceAwake$sk keepDeviceAwake = _Translations$settings$keepDeviceAwake$sk._(_root);
	@override String get layoutDensity => 'Hustota rozloženia';
	@override late final _Translations$settings$layoutDensityOpts$sk layoutDensityOpts = _Translations$settings$layoutDensityOpts$sk._(_root);
	@override String layoutDensityClamped({required Object effective}) => 'okno je príliš nízke, používa sa ${effective}';
	@override String get layoutDensityAtLimit => 'viac sa nedá';
	@override String get distanceUnits => 'Jednotky vzdialenosti';
	@override late final _Translations$settings$distanceUnitsOpts$sk distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$sk._(_root);
	@override String get userInterface => 'Používateľské rozhranie';
	@override late final _Translations$settings$logging$sk logging = _Translations$settings$logging$sk._(_root);
	@override late final _Translations$settings$catServer$sk catServer = _Translations$settings$catServer$sk._(_root);
	@override late final _Translations$settings$cluster$sk cluster = _Translations$settings$cluster$sk._(_root);
	@override late final _Translations$settings$spotting$sk spotting = _Translations$settings$spotting$sk._(_root);
	@override late final _Translations$settings$radio$sk radio = _Translations$settings$radio$sk._(_root);
	@override late final _Translations$settings$help$sk help = _Translations$settings$help$sk._(_root);
	@override late final _Translations$settings$exports$sk exports = _Translations$settings$exports$sk._(_root);
	@override late final _Translations$settings$assistants$sk assistants = _Translations$settings$assistants$sk._(_root);
	@override late final _Translations$settings$agentLink$sk agentLink = _Translations$settings$agentLink$sk._(_root);
	@override late final _Translations$settings$extensionSections$sk extensionSections = _Translations$settings$extensionSections$sk._(_root);
	@override late final _Translations$settings$map$sk map = _Translations$settings$map$sk._(_root);
	@override late final _Translations$settings$integrations$sk integrations = _Translations$settings$integrations$sk._(_root);
	@override late final _Translations$settings$linkSenders$sk linkSenders = _Translations$settings$linkSenders$sk._(_root);
	@override late final _Translations$settings$privacy$sk privacy = _Translations$settings$privacy$sk._(_root);
	@override String get operatorCall => 'Volací znak operátora';
	@override late final _Translations$settings$sync$sk sync = _Translations$settings$sync$sk._(_root);
	@override late final _Translations$settings$peers$sk peers = _Translations$settings$peers$sk._(_root);
	@override String get developerMode => 'Režim vývojára';
	@override late final _Translations$settings$supporter$sk supporter = _Translations$settings$supporter$sk._(_root);
	@override late final _Translations$settings$syncPanel$sk syncPanel = _Translations$settings$syncPanel$sk._(_root);
	@override late final _Translations$settings$accounts$sk accounts = _Translations$settings$accounts$sk._(_root);
	@override late final _Translations$settings$station$sk station = _Translations$settings$station$sk._(_root);
	@override late final _Translations$settings$offlineData$sk offlineData = _Translations$settings$offlineData$sk._(_root);
	@override late final _Translations$settings$profiles$sk profiles = _Translations$settings$profiles$sk._(_root);
	@override late final _Translations$settings$search$sk search = _Translations$settings$search$sk._(_root);
	@override late final _Translations$settings$developer$sk developer = _Translations$settings$developer$sk._(_root);
	@override late final _Translations$settings$about$sk about = _Translations$settings$about$sk._(_root);
	@override late final _Translations$settings$credits$sk credits = _Translations$settings$credits$sk._(_root);
	@override late final _Translations$settings$panels$sk panels = _Translations$settings$panels$sk._(_root);
	@override String get showMoreSettings => 'Zobraziť ďalšie nastavenia';
	@override String get gridPrecision => 'Presnosť lokátora';
	@override late final _Translations$settings$gridPrecisionOpts$sk gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$sk._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$sk gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$sk._(_root);
	@override late final _Translations$settings$systemLists$sk systemLists = _Translations$settings$systemLists$sk._(_root);
}

// Path: commands
class _Translations$commands$sk extends Translations$commands$en {
	_Translations$commands$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => 'Najprv zapnite synchronizáciu v Nastaveniach.';
	@override String get fullResyncStarted => 'Úplná opätovná synchronizácia sa začala — lokálne údaje boli najprv zálohované.';
	@override String noDataFilesMatched({required Object target}) => '„${target}“ nezodpovedajú žiadne dátové súbory.';
	@override String reloadFailed({required Object error}) => 'Opätovné načítanie zlyhalo: ${error}';
	@override String get reloadingAll => 'Znova sa načítavajú všetky dátové súbory…';
	@override String reloadingTarget({required Object target}) => 'Znova sa načítavajú dátové súbory ${target}…';
	@override String get updatingAllDataFiles => 'Kontrola aktualizácií všetkých dátových súborov…';
	@override String updatingDataFiles({required Object names}) => 'Kontrola aktualizácií pre ${names}…';
	@override String updateDataFilesFailed({required Object error}) => 'Aktualizácia zlyhala: ${error}';
	@override String get appUpdatesNotChecked => 'Tento build nekontroluje aktualizácie';
	@override String get appUpToDate => 'Aplikácia je aktuálna';
	@override String get appUpdateCheckFailed => 'Nepodarilo sa skontrolovať aktualizácie aplikácie';
	@override String get appUpdateNotOpened => 'Aktualizácia je k dispozícii, ale jej stránka v obchode sa neotvorila';
	@override String get noCatalogExtensions => 'Z katalógu nie sú nainštalované žiadne rozšírenia';
	@override String get extensionCheckFailed => 'Nepodarilo sa pripojiť ku katalógu rozšírení';
	@override String get extensionCheckUnderWay => 'Katalóg rozšírení sa už kontroluje — skúste to o chvíľu znova';
	@override String get extensionsUpToDate => 'Rozšírenia sú aktuálne';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Nainštalované rozšírenie bolo nahradené — pozrite si jeho upozornenie',
		few: '${count} nainštalované rozšírenia boli nahradené — pozrite si ich upozornenia',
		other: '${count} nainštalovaných rozšírení bolo nahradených — pozrite si ich upozornenia',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Nájdená ${count} aktualizácia rozšírenia',
		few: 'Nájdené ${count} aktualizácie rozšírení',
		other: 'Nájdených ${count} aktualizácií rozšírení',
	);
	@override String unknownExperiment({required Object token}) => 'Neznámy experiment „${token}“';
	@override String experimentEnabled({required Object name}) => '${name} zapnutý';
	@override String experimentDisabled({required Object name}) => '${name} vypnutý';
	@override String get sentryTestSent => 'Testovacie hlásenie chyby odoslané do Sentry';
	@override String get idleMetricsEnabled => 'Metriky nečinnosti v stavovom riadku zapnuté';
	@override String get idleMetricsDisabled => 'Metriky nečinnosti vypnuté';
	@override String get sentryTestLocalOnly => 'Sentry je v tomto builde vypnuté — testovacia chyba bola zaznamenaná iba lokálne';
	@override String get noOperationOpen => 'Tento príkaz potrebuje otvorenú prevádzku';
	@override String get notInChasing => 'Lov zapisuje mimo akejkoľvek prevádzky, takže tento príkaz nemá čo zmeniť';
	@override String get operatorNotInChasing => 'Lov zapisuje mimo akejkoľvek prevádzky: operátora nastavte v časti Stanica pre lov';
	@override String unknownSegmentKind({required Object kind}) => 'Nie je známe, ako označiť ‚${kind}’';
	@override String goUnavailable({required Object place}) => '${place} nie je v tejto aplikácii zapnuté';
	@override String goUnknown({required Object to}) => 'Nie je známe, ako prejsť na ‚${to}’';
	@override String get goBlocked => 'Najprv zatvorte otvorený dialóg';
	@override String get operationAlreadyStarted => 'Táto prevádzka už má značku začiatku';
	@override String get couldNotOpenLocation => 'Prestávka bola pridaná, ale obrazovku polohy sa nepodarilo otvoriť';
	@override String get noTestOperations => 'Žiadne testovacie prevádzky na vyčistenie';
	@override String get purgeTestsUnavailable => 'PURGETESTS potrebuje zobraziť potvrdzovacie okno, ktoré tu nie je k dispozícii';
	@override String get syncAllUnavailable => 'SYNCALL potrebuje zobraziť potvrdzovacie okno, ktoré tu nie je k dispozícii';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Vyčistená ${count} testovacia prevádzka',
		few: 'Vyčistené ${count} testovacie prevádzky',
		other: 'Vyčistených ${count} testovacích prevádzok',
	);
	@override String purgeTestsSomeFailed({required Object purged, required Object total}) => 'Vyčistených ${purged} z ${total} testovacích prevádzok — zvyšok zlyhal; skúste PURGETESTS znova';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Vyčistené ${count} testovacie spojenie bez prevádzky',
		few: 'Vyčistené ${count} testovacie spojenia bez prevádzky',
		other: 'Vyčistených ${count} testovacích spojení bez prevádzky',
	);
	@override String get purgeTestsContactsFailed => 'Testovacie prevádzky boli vyčistené, ale vyčistenie testovacích spojení bez prevádzky zlyhalo; skúste PURGETESTS znova';
	@override String get purgeTestsNothingToDo => 'Nič nebolo vyčistené';
	@override String receivedPurgesSomeFailed({required Object removed, required Object total}) => 'Odstránených ${removed} z ${total} testovacích prevádzok — zvyšok zlyhal; skúste Skontrolovať znova';
	@override String get receivedPurgesFailed => 'Tieto testovacie prevádzky sa nepodarilo odstrániť — skúste Skontrolovať znova';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} testovacia prevádzka bola odstránená na inom zariadení',
		few: '${count} testovacie prevádzky boli odstránené na inom zariadení',
		other: '${count} testovacích prevádzok bolo odstránených na inom zariadení',
	);
	@override String get receivedPurgesReview => 'Skontrolovať';
	@override String get settingOn => 'Zapnuté';
	@override String get settingOff => 'Vypnuté';
	@override String get settingEmpty => '(prázdne)';
	@override String get settingSecretSet => '(nastavené)';
	@override String get settingSecretUnset => '(nenastavené)';
	@override String settingSelectedCount({required Object count}) => 'Vybrané: ${count}';
	@override String get settingExpectsOnOff => 'on alebo off';
	@override String settingExpectsOneOf({required Object choices}) => 'jedno z: ${choices}';
	@override String get settingExpectsNumber => 'číslo';
	@override String settingVanished({required Object label}) => '„${label}“ už nie je k dispozícii';
	@override String get noCwKeyer => 'Žiadne pripojené rádio nedokáže kľúčovať CW';
	@override String get noKeyer => 'Žiadne pripojené rádio nedokáže kľúčovať CW ani prehrávať hlasové pamäte';
	@override String get keyerNeedsOperation => 'Na použitie CW kľúčovača otvorte prevádzku';
	@override String get esmExperimentOff => 'Funkcia Enter odosiela správy je vypnutá — zapnite ju pomocou EXP ESM';
	@override String cwSending({required Object text}) => 'Odosiela sa CW: ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'CW správa F${n}: ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'CW správa F${n} nebola odoslaná: rozšírenia nie sú pripravené';
	@override String voiceMessageError({required Object n, required Object error}) => 'Hlasová správa M${n}: ${error}';
	@override String get voiceMessageNotRendered => 'rozšírenia nie sú pripravené';
	@override String so2rRadioCannotKey({required Object radio}) => 'Nič sa neodoslalo: rádio ${radio} to nedokáže kľúčovať';
	@override String opStyleUnknown({required Object opStyle}) => 'Neznámy štýl prevádzky: ${opStyle}';
	@override String get opStyleTrackingOff => 'Sledovanie Run/S&P je vypnuté — zapnite ho v Nastaveniach › Logovanie';
	@override String get opStyleNeedsOperation => 'Na nastavenie Run alebo S&P otvorte prevádzku';
	@override String get so2rNoRadioB => 'Nič sa neodoslalo: na kľúčovanie z tejto sady vyberte rádio B v Konfigurácii stanice';
	@override String get swapExperimentOff => 'SO2R je vypnuté — zapnite ho pomocou EXP SO2R';
	@override String get swapNeedsOperation => 'Na prehodenie rádií otvorte prevádzku';
	@override String get swapNoRadioB => 'Nič sa neprehodilo: vyberte rádio B v Konfigurácii stanice';
	@override String get swapEditing => 'Nič sa neprehodilo: najprv dokončite úpravu spojenia';
	@override String swapOnAir({required Object radio}) => 'Nič sa neprehodilo: rádio ${radio} vysiela';
	@override String swapKeyerBusy({required Object radio}) => 'Nič sa neprehodilo: rádio ${radio} odosiela správy alebo ich má v poradí';
	@override String get swapLocked => 'Nič sa neprehodilo: táto prevádzka teraz nemôže prijať zmeny';
	@override String get swapDone => 'Rádiá A a B prehodené';
	@override String swapNotConnected({required Object radio}) => 'Prehodené, ale rádio ${radio} nie je pripojené a nepreladilo sa';
	@override String get swapNoneConnected => 'Prehodené, ale žiadne rádio nie je pripojené, takže sa ani jedno nepreladilo';
	@override String get swapSplitDone => 'A a B prehodené';
	@override String get swapSplitOnAir => 'Nič sa neprehodilo: rádio vysiela';
	@override String get swapNothing => 'Nie je čo prehodiť: split je vypnutý';
	@override String settingNotStored({required Object label}) => '„${label}“ túto hodnotu neprijalo';
}

// Path: commandDialog
class _Translations$commandDialog$sk extends Translations$commandDialog$en {
	_Translations$commandDialog$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Hľadajte volacie znaky alebo zadajte príkaz';
	@override String noResults({required Object text}) => 'Pre „${text}“ sa nič nenašlo';
	@override String get sectionCommands => 'Príkazy';
	@override String get sectionGoTo => 'Prejsť na';
	@override String get sectionOperations => 'Prevádzky';
	@override String get goHome => 'Domov';
	@override String get goSettings => 'Nastavenia';
	@override String get goNewOperation => 'Nová prevádzka';
	@override String get sectionSuggestions => 'Skúste';
	@override String get lookingUp => 'Vyhľadávanie volacieho znaku…';
	@override String get blockedByPane => 'Príkazy sa nedajú použiť, kým je otvorený panel alebo dialóg';
}

// Path: sets
class _Translations$sets$sk extends Translations$sets$en {
	_Translations$sets$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Nový priečinok';
	@override String get deleteFolder => 'Vymazať priečinok';
	@override String deleteFolderConfirm({required Object name}) => 'Vymazať priečinok ${name}? Jeho obsah sa presunie o úroveň vyššie.';
	@override String get rename => 'Premenovať';
	@override String get duplicate => 'Duplikovať';
	@override String duplicateName({required Object name}) => '${name} (kópia)';
	@override String duplicateFailed({required Object name, required Object error}) => 'Nepodarilo sa duplikovať ${name}: ${error}';
	@override String get moveTo => 'Presunúť do…';
	@override String moveTitle({required Object name}) => 'Presunúť ${name} do';
	@override String get topLevel => 'Najvyššia úroveň';
	@override String get export => 'Exportovať…';
	@override String get import => 'Importovať…';
	@override String get delete => 'Vymazať…';
	@override String get deleteSet => 'Vymazať sadu';
	@override String deleteConfirm({required Object name}) => 'Vymazať ${name}? Toto sa nedá vrátiť späť.';
	@override String deleteFailed({required Object name, required Object error}) => 'Nepodarilo sa vymazať ${name}: ${error}';
	@override String get inUse => 'Používa sa';
	@override String actions({required Object name}) => 'Akcie pre ${name}';
	@override String get empty => 'Prázdny priečinok';
	@override String exported({required Object location}) => 'Uložené do ${location}';
	@override String exportedNamed({required Object names}) => 'Uložené: ${names}';
	@override String exportFailed({required Object error}) => 'Nepodarilo sa exportovať: ${error}';
	@override String importPickerFailed({required Object error}) => 'Nepodarilo sa otvoriť súbor: ${error}';
	@override String importFailed({required Object filename, required Object error}) => 'Nepodarilo sa importovať ${filename}: ${error}';
	@override String imported({required Object name}) => 'Importované: ${name}';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} nie je sada, ktorú táto aplikácia dokáže prečítať: ${problem}';
	@override String get problemUnreadable => 'nie je to súbor sady';
	@override String get problemWrongKind => 'obsahuje iný druh sady';
	@override String get problemNewerVersion => 'zapísala ho novšia verzia aplikácie';
	@override String get problemMalformed => 'jeho časti sú poškodené';
	@override String get extensionsFolder => 'Rozšírenia';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name} pochádza z rozšírenia ${extension}.\nAk ho chcete zmeniť, duplikujte ho v ${manage} a použite kópiu.';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Importované ${name} s ${n} problémom',
		few: 'Importované ${name} s ${n} problémami',
		other: 'Importované ${name} s ${n} problémami',
	);
	@override String get problems => 'Problémy…';
	@override String problemsTitle({required Object name}) => 'Problémy v ${name}';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} problém',
		few: '${n} problémy',
		other: '${n} problémov',
	);
}

// Path: themes
class _Translations$themes$sk extends Translations$themes$en {
	_Translations$themes$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get label => 'Farebná téma';
	@override String get title => 'Témy';
	@override String get manage => 'Spravovať témy…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'Moja téma';
	@override String get fileLabel => 'Téma Ham2K';
	@override String get fileStem => 'Téma';
	@override String get missing => 'Táto téma nie je v tomto zariadení';
	@override late final _Translations$themes$modeFixed$sk modeFixed = _Translations$themes$modeFixed$sk._(_root);
	@override String get replaceTitle => 'Nahradiť tému';
	@override String replaceText({required Object name}) => '${name} už máte. Nahradiť ju týmto súborom, alebo ponechať obe?';
	@override String get replace => 'Nahradiť';
	@override String get keepBoth => 'Ponechať obe';
	@override String get allLayouts => 'Farebná téma pre všetky rozloženia';
	@override String get overrideOption => 'Prepísanie…';
	@override String get overrideEdit => 'Upraviť prepísanie…';
	@override String overrideTitle({required Object name}) => 'Prepísanie témy ${name}';
	@override String get overrideColors => 'Farby';
	@override String get overrideColorsHelp => 'Nastavte a upravte farby rovnako ako v súbore témy; prepíšu tému a režim vybrané vyššie.';
	@override String get overrideUnreadable => 'Z tohto textu sa nedá načítať prepísanie.';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$sk extends Translations$keyboardShortcuts$en {
	_Translations$keyboardShortcuts$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Klávesové skratky';
	@override String get description => 'Prispôsobte si priradenie kláves';
	@override String get search => 'Hľadať príkazy a klávesy';
	@override late final _Translations$keyboardShortcuts$sets$sk sets = _Translations$keyboardShortcuts$sets$sk._(_root);
	@override String get resetAll => 'Resetovať všetko';
	@override String get resetAllTitle => 'Resetovať všetky skratky?';
	@override String get resetAllBody => 'Každý príkaz sa vráti k svojim predvoleným klávesám a klávesy priradené textovým príkazom sa odstránia.';
	@override String get resetAllKeepsMidi => 'Príkazom zostanú priradené ovládacie prvky MIDI.';
	@override String get reset => 'Resetovať';
	@override String get noKey => 'Bez klávesy';
	@override String get changed => 'Zmenené';
	@override String conflict({required Object keys, required Object commands}) => '${keys} je priradené aj k ${commands}';
	@override String get groupApp => 'Aplikácia';
	@override String get groupKeying => 'Kľúčovanie';
	@override String get groupStation => 'Stanica';
	@override String get groupLogging => 'Logovanie';
	@override String get groupCommands => 'Príkazy';
	@override String get groupFixed => 'Pevné klávesy';
	@override String get contextApp => 'Kdekoľvek';
	@override String get contextLogView => 'Zobrazenia Prevádzka, Lov a Denníky';
	@override String get contextOperation => 'Zobrazenie Prevádzka, pri kľúčovaní CAT rádia';
	@override String get contextLogging => 'V logovacom paneli';
	@override String get contextStation => 'Zobrazenia Prevádzka a Lov';
	@override String get addCommand => 'Pridať príkaz…';
	@override String unknownCommand({required Object command}) => 'Neznámy príkaz: ${command}';
	@override late final _Translations$keyboardShortcuts$command$sk command = _Translations$keyboardShortcuts$command$sk._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$sk fixed = _Translations$keyboardShortcuts$fixed$sk._(_root);
	@override late final _Translations$keyboardShortcuts$editor$sk editor = _Translations$keyboardShortcuts$editor$sk._(_root);
	@override late final _Translations$keyboardShortcuts$file$sk file = _Translations$keyboardShortcuts$file$sk._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$sk modifier = _Translations$keyboardShortcuts$modifier$sk._(_root);
	@override late final _Translations$keyboardShortcuts$platform$sk platform = _Translations$keyboardShortcuts$platform$sk._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$sk extends Translations$expiredBuild$en {
	_Translations$expiredBuild$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Platnosť tohto buildu vypršala';
	@override String get body => 'Navštívte ham2k.com a stiahnite si novšiu verziu.';
	@override String get visit => 'Navštíviť ham2k.com';
	@override String get dismiss => 'Napriek tomu pokračovať';
}

// Path: staleness
class _Translations$staleness$sk extends Translations$staleness$en {
	_Translations$staleness$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => 'Čaká dôležitá aktualizácia';
	@override String get codePushFloorBody => 'Táto verzia obsahuje opravu, ktorú ešte nemáte.';
	@override String get restartToApply => 'Reštartujte aplikáciu, aby sa oprava uplatnila.';
	@override String get quitAndReopen => 'Ukončite aplikáciu a znova ju otvorte, aby sa oprava uplatnila.';
	@override String get reopenToApply => 'Zatvorte aplikáciu a znova ju otvorte, aby sa oprava uplatnila.';
	@override String get ignoreForNow => 'Zatiaľ ignorovať';
}

// Path: spotting
class _Translations$spotting$sk extends Translations$spotting$en {
	_Translations$spotting$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'Zatiaľ nie je zapísané žiadne QSO, ktoré by sa dalo spotovať.';
	@override String get setFrequencyFirst => 'Najprv nastavte frekvenciu.';
	@override String get nothingToSpot => 'Nie je čo spotovať — žiadne rozšírenie tu neponúka spotovanie.';
	@override String noSuchSource({required Object source, required Object sources}) => 'Žiadny zdroj spotov nezodpovedá „${source}“ — nainštalované: ${sources}.';
	@override String sourceNotOffered({required Object source, required Object sources}) => '„${source}“ tu neponúka spotovanie — k dispozícii: ${sources}.';
	@override String selfSpotTo({required Object sources}) => 'Poslať self-spot do ${sources}?';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => 'Poslať self-spot do ${sources} s komentárom „${comment}“?';
	@override String selfSpottingTo({required Object sources}) => 'Self-spotovanie do ${sources}…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => 'Self-spotovanie do ${sources}: ${comment}';
	@override String spotLastTo({required Object sources}) => 'Spotovať posledné zapísané QSO do ${sources}?';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => 'Spotovať posledné zapísané QSO do ${sources} s komentárom „${comment}“?';
	@override String spottingLastTo({required Object sources}) => 'Spotovanie posledného QSO do ${sources}…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => 'Spotovanie posledného QSO do ${sources}: ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => 'Spotovať ${call} do ${sources}?';
	@override String spotCallToWithComment({required Object call, required Object sources, required Object comment}) => 'Spotovať ${call} do ${sources} s komentárom „${comment}“?';
	@override String spottingCallTo({required Object call, required Object sources}) => 'Spotovanie ${call} do ${sources}…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => 'Spotovanie ${call} do ${sources}: ${comment}';
	@override String get incompleteCall => 'Neúplný volací znak sa nedá spotovať — najprv ho dopíšte.';
	@override String notACall({required Object call}) => '${call} sa nedá spotovať — nie je to volací znak.';
	@override String get needsLiveTime => 'Spoty sa odosielajú iba v reálnom čase.';
	@override String spotFailed({required Object source, required Object message}) => '${source} zlyhal: ${message}';
	@override String get unknownError => 'neznáma chyba';
	@override String get notSent => 'Spot nebol odoslaný.';
	@override String get allSkipped => 'Spot nebol odoslaný: každý zdroj spotov ho preskočil.';
	@override String get notRefreshedOffline => 'Bez pripojenia — spoty neboli obnovené';
	@override String get noDestination => 'Spot nebol odoslaný: žiadny cieľ ho neprijíma — pozrite Ciele v nastaveniach spotovania.';
	@override String get noAutoDestination => 'Žiadny cieľ neprijíma automatické re-spoty — pozrite Ciele v nastaveniach spotovania.';
}

// Path: dataFiles
class _Translations$dataFiles$sk extends Translations$dataFiles$en {
	_Translations$dataFiles$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'Sťahovanie…';
	@override String get upToDate => 'Už je aktuálne';
	@override String downloadFailedTitle({required Object name}) => 'Nepodarilo sa stiahnuť ${name}';
	@override String get downloadFailedWebHint => 'Môže ísť o problém so sieťou alebo hostiteľ tohto odkazu nemusí podporovať priame sťahovanie z webového prehliadača. Skúste desktopovú alebo mobilnú aplikáciu alebo iné umiestnenie súboru.';
	@override String get downloadTimedOut => 'Server neodpovedal včas. Skúste to neskôr znova.';
	@override String downloadServerError({required Object host, required Object status}) => '${host} odpovedal chybou (HTTP ${status}). Skúste to neskôr znova.';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host} nedokázal poskytnúť tento súbor (HTTP ${status}). Skontrolujte, či je jeho adresa stále správna.';
	@override String downloadRefused({required Object host}) => 'Z adresy ${host} toto rozšírenie nesmie sťahovať.';
	@override String downloadNotADatabase({required Object host}) => '${host} neposlal súbor, ale niečo iné — často prihlasovaciu stránku Wi-Fi siete. Skúste to znova, keď budete online.';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'N1MM nemá súbor histórie volacích znakov pre ${stem}.';
	@override String n1mmHistoryUnavailable({required Object stem}) => 'Sťahovanie histórie volacích znakov z N1MM pre ${stem} sa nepodarilo. Skúste to neskôr znova.';
	@override String processingFailedTitle({required Object name}) => 'Nepodarilo sa spracovať ${name}';
	@override String importTooSmall({required Object imported, required Object existing}) => 'Stiahnuté údaje obsahovali iba ${imported} z ${existing} záznamov v tomto zariadení, preto sa chýbajúce záznamy ponechali. Obnovenie v Nastaveniach › Offline dáta ich napriek tomu prijme.';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Importovaný ${count} záznam pre ${label}.',
		few: 'Importované ${count} záznamy pre ${label}.',
		other: 'Importovaných ${count} záznamov pre ${label}.',
	);
	@override String importedData({required Object label}) => 'Importované údaje pre ${label}.';
	@override String get cleanedUpTitle => 'Údaje rozšírení vyčistené';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Odstránené údaje ${count} dátového súboru z rozšírení, ktoré už nie sú nainštalované.',
		few: 'Odstránené údaje ${count} dátových súborov z rozšírení, ktoré už nie sú nainštalované.',
		other: 'Odstránené údaje ${count} dátových súborov z rozšírení, ktoré už nie sú nainštalované.',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} záznamov';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} záznam',
		few: '${count} záznamy',
		other: '${count} záznamov',
	);
	@override String get definitionUnavailable => 'Zdroj súboru neposkytol definíciu — jeho rozšírenie sa možno práve reštartuje alebo je nesprávne nakonfigurované. Skúste to o chvíľu znova.';
}

// Path: updates
class _Translations$updates$sk extends Translations$updates$en {
	_Translations$updates$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Aktualizácia k dispozícii';
	@override String newVersionAvailable({required Object version}) => 'K dispozícii je nová verzia (${version}).';
	@override String get getIt => 'Stiahnuť';
	@override String get ok => 'OK';
	@override String get updateReady => 'Aktualizácia pripravená';
	@override String get restartToApply => 'Aktualizácia bola stiahnutá. Reštartujte aplikáciu, aby sa uplatnila.';
	@override String get appliesNextLaunch => 'Aktualizácia bola stiahnutá. Uplatní sa pri ďalšom otvorení aplikácie.';
	@override String get restartNow => 'Reštartovať teraz';
	@override String get reloadToUpdate => 'K dispozícii je novšia verzia tejto stránky. Získate ju opätovným načítaním.';
	@override String get reloadNow => 'Znova načítať';
	@override String get checkForUpdates => 'Skontrolovať aktualizácie';
	@override String get checkingForUpdates => 'Kontrola aktualizácií…';
	@override String get upToDate => 'Aktuálne';
	@override String get checkFailed => 'Nepodarilo sa skontrolovať aktualizácie';
	@override String get automaticChecks => 'Kontrolovať automaticky';
	@override String get automaticChecksDescription => 'Hľadať nové verzie na pozadí, od ďalšieho spustenia aplikácie';
}

// Path: extensionService
class _Translations$extensionService$sk extends Translations$extensionService$en {
	_Translations$extensionService$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => 'Prostredie rozšírení nie je pripravené.';
	@override String testFailed({required Object error}) => 'Test zlyhal: ${error}';
	@override String connectedAs({required Object identity}) => 'Pripojené ako ${identity}';
	@override String get invalidFieldConfiguration => 'Neplatná konfigurácia poľa';
	@override String get invalidValue => 'Neplatná hodnota';
	@override String validationError({required Object error}) => 'Chyba overenia: ${error}';
	@override String actionFailed({required Object error}) => 'Akcia zlyhala: ${error}';
	@override String get commandFailed => 'Príkaz sa nepodarilo spustiť';
	@override String commandMayNotChangeSettings({required Object name}) => '${name} nemôže meniť nastavenia: pri inštalácii o to nepožiadalo';
	@override String commandMayNotControlRadio({required Object name}) => '${name} nemôže ovládať rádio: pri inštalácii o to nepožiadalo';
	@override String commandDeveloperOnly({required Object name}) => '${name} to nemôže spustiť: je to jeden z vlastných vývojárskych príkazov aplikácie';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name} nastavilo ${setting} na ${value}';
	@override String switchedLayout({required Object name, required Object layout}) => '${name} prepolo na rozloženie ${layout}';
	@override String addedLayout({required Object name, required Object layout}) => '${name} pridalo rozloženie ${layout}';
	@override String changedLayout({required Object name, required Object layout}) => '${name} zmenilo rozloženie ${layout}';
	@override String removedLayout({required Object name, required Object layout}) => '${name} odstránilo rozloženie ${layout}';
	@override String changedTheme({required Object name}) => '${name} zmenilo farby';
	@override String restoredTheme({required Object name}) => '${name} vrátilo vaše farby späť';
	@override String settingChangeFailed({required Object name}) => '${name} nedokázalo zmeniť nastavenie';
	@override String layoutChangeFailed({required Object name}) => '${name} nedokázalo zmeniť rozloženia';
	@override String themeChangeFailed({required Object name}) => '${name} nedokázalo zmeniť farby';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => 'Hlásenia sa momentálne nedajú odoslať';
	@override String get stashUnavailable => 'Ham2K úschovňa súborov je momentálne nedostupná';
	@override String activitySearchSourcesFailed({required Object names}) => 'Hľadanie aktivít: bez odpovede od ${names}, preto môžu niektoré výsledky chýbať.';
	@override String get activitySearchSomeSourcesFailed => 'Niektoré rozšírenia aktivít neodpovedali na hľadanie, preto môžu niektoré výsledky chýbať.';
	@override String timersSuspendedBudget({required Object name}) => '${name} strávilo vo svojich časovačoch príliš veľa času. Sú zastavené až do reštartu rozšírení.';
	@override String timersSuspendedFailures({required Object name}) => 'Časovače ${name} opakovane zlyhávali. Sú zastavené až do reštartu rozšírení.';
	@override String timersSuspendedInterrupted({required Object name}) => '${name} uviazlo v časovači. Jeho časovače sú zastavené až do reštartu rozšírení.';
}

// Path: gpsFollower
class _Translations$gpsFollower$sk extends Translations$gpsFollower$en {
	_Translations$gpsFollower$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'Priebežná GPS poloha je pozastavená';
	@override String get noPermission => 'Polohu tohto zariadenia nemožno určiť. Povoľte prístup k polohe, aby sa poloha prevádzky priebežne aktualizovala.';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$sk extends Translations$operationLocationScreen$en {
	_Translations$operationLocationScreen$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Poloha prevádzky';
	@override String get selectedLocation => 'Vybraná lokalita';
	@override String get gridSquare => 'Lokátor';
	@override String get gridInvalid => 'Musí mať 4, 6, 8 alebo 10 znakov, napr. FN31pr';
	@override String get suggestedLocations => 'Odporúčané lokality';
	@override String get deviceGps => 'GPS zariadenia';
	@override String peerGps({required Object device}) => 'GPS z ${device}';
	@override String receiverGps({required Object receiver}) => 'GPS z ${receiver}';
	@override String get liveGps => 'Priebežná GPS poloha';
	@override String liveGpsNow({required Object grid}) => 'Teraz ${grid} — aktualizuje sa každých 5 minút';
	@override String get locating => 'Lokalizácia…';
	@override String get gpsUnavailable => 'Poloha nie je k dispozícii';
	@override String get permissionDenied => 'Prístup k polohe bol zamietnutý';
	@override String get permissionBlocked => 'Prístup k polohe je zablokovaný';
	@override String get moreDetails => 'Ďalšie podrobnosti';
	@override String get stateOrProvince => 'Štát alebo provincia (nepovinné)';
	@override String get controlsUnavailableTitle => 'Ovládanie aktivít nie je k dispozícii';
	@override String get controlsUnavailableReason => 'Tieto referencie sa dajú stále použiť; len ich aktivity neboli dostupné.';
	@override String get controlsUnavailableRetry => 'Skúsiť znova';
	@override String get county => 'Kraj (nepovinné)';
}

// Path: versionLabel
class _Translations$versionLabel$sk extends Translations$versionLabel$en {
	_Translations$versionLabel$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'Verzia ${version}';
	@override String patch({required Object patch}) => 'Oprava ${patch}';
	@override String build({required Object build}) => 'build ${build}';
}

// Path: notices
class _Translations$notices$sk extends Translations$notices$en {
	_Translations$notices$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'Zatiaľ žiadne upozornenia';
	@override String get webStorageInMemory => 'Tento prehliadač nedokázal poskytnúť trvalé úložisko — denník je iba v pamäti a po zatvorení tejto karty sa STRATÍ. Použite aktuálny Chrome, Firefox, Safari alebo Edge.';
	@override String get webStorageUnreliable => 'Tento prehliadač používa náhradné úložisko, ktoré nie je bezpečné pri viacerých kartách — nechajte otvorenú iba jednu kartu a nechajte zapnutú synchronizáciu.';
	@override String get logFromNewerBuildTitle => 'Tento denník potrebuje novšiu verziu';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'Váš denník zapísala novšia verzia tejto aplikácie (verzia úložiska ${storage}; táto rozumie verzii ${understood}), preto sa nedá otvoriť a nové spojenia sa neuložia. Znova nainštalujte novšiu verziu — alebo, ak ste chceli spustiť tento build, nasmerujte ho na iný priečinok s údajmi. Denník je v ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'Váš denník zapísala novšia verzia tejto aplikácie (verzia úložiska ${storage}; táto rozumie verzii ${understood}), preto sa nedá otvoriť a nové spojenia sa neuložia. Otvorte tento denník radšej v tej novšej verzii.';
	@override String get uncleanQuit => 'Táto aplikácia sa minule zatvorila skôr, než dokončila ukladanie, preto môžu vaše posledné zmeny chýbať.';
	@override String get unfinishedImportTitle => 'Import sa nedokončil';
	@override String unfinishedImport({required Object filename, required Object total}) => 'Táto aplikácia sa zatvorila skôr, než dokončila import súboru ${filename}, preto môžu niektoré z jeho ${total} spojení chýbať. Zvyšok doplníte opätovným importom súboru: spojenia, ktoré už sú v denníku, sa rozpoznajú a nepridajú sa dvakrát.';
	@override String get quitDuringImportTitle => 'Import stále prebieha';
	@override String quitDuringImport({required Object filename, required Object written, required Object total}) => '${filename} sa stále importuje (${written} z ${total} spojení). Ak aplikáciu teraz ukončíte, import sa zastaví v tomto bode.';
	@override String get quitDuringImportKeep => 'Pokračovať v importe';
	@override String get quitDuringImportQuit => 'Napriek tomu ukončiť';
	@override String get preferencesRestoredTitle => 'Nastavenia obnovené zo zálohy';
	@override String get preferencesRestored => 'Súbor nastavení sa nepodarilo prečítať, preto aplikácia obnovila jeho poslednú dobrú kópiu. Čokoľvek ste zmenili v predchádzajúcej relácii, bude možno treba nastaviť znova. Nečitateľný súbor je uložený vedľa neho pod názvom shared_preferences.corrupt-….json.';
	@override String get preferencesResetTitle => 'Nastavenia obnovené na predvolené';
	@override String get preferencesReset => 'Súbor nastavení sa nepodarilo prečítať a nebola k dispozícii žiadna záloha, preto aplikácia začala s predvolenými hodnotami. Nečitateľný súbor je uložený v priečinku s údajmi aplikácie pod názvom shared_preferences.corrupt-….json.';
	@override String autoConnectHeldTitle({required Object name}) => 'Rádio ${name} nebolo pripojené automaticky';
	@override String autoConnectHeld({required Object name}) => 'Táto aplikácia prestala odpovedať, keď sa naposledy začala pripájať k ${name}, preto ho tentoraz vynechala, aby to neriskovala znova. Skontrolujte, či je rádio zapnuté a kábel zapojený, a potom preň v Nastaveniach stlačte Pripojiť.';
	@override String get keychainMoveTitle => 'Niektoré heslá sa nepodarilo presunúť';
	@override String get keychainMove => 'Ham2K Power Logger teraz uchováva svoje heslá a prihlásenia v kľúčenke pod vlastným názvom, no niektoré z vašich sa tam zatiaľ nepodarilo presunúť. Kým sa nerozhodnete, bude ich naďalej používať tam, kde sú. Stlačte Skúsiť znova a presun sa zopakuje — macOS si môže vypýtať heslo k prihlasovacej kľúčenke — alebo pokračujte bez nich a zadajte ich znova tam, kde budú potrebné.';
	@override String get keychainMoveRetry => 'Skúsiť znova';
	@override String get keychainMoveContinue => 'Pokračovať bez nich';
	@override String get syncAccountReplacedTitle => 'Tento Mac sa synchronizuje s novým účtom';
	@override String so2rSplit({required Object radio}) => 'Rádio ${radio} je pri SO2R v režime split.';
	@override String get so2rSplitEnd => 'Ukončiť split';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'Aplikácia nedokázala preniesť synchronizačnú identitu tohto Macu pri presune hesiel v kľúčenke, preto ho synchronizačný server priradil k novému účtu (#${account}) a váš denník sa teraz synchronizuje tam. Ak chcete namiesto toho synchronizovať s predchádzajúcim účtom (#${previous}), znova s ním prepojte tento Mac v nastaveniach synchronizácie.';
}

// Path: syncAccount
class _Translations$syncAccount$sk extends Translations$syncAccount$en {
	_Translations$syncAccount$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => 'Anonymný účet (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email} (čaká na potvrdenie)';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email} (čaká na potvrdenie - #${id})';
}

// Path: deepLink
class _Translations$deepLink$sk extends Translations$deepLink$en {
	_Translations$deepLink$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => 'Najprv spustite prevádzku a potom toto spojenie pošlite znova';
	@override String get waitingInOperation => 'Toto spojenie čaká v prevádzke za touto obrazovkou';
	@override String get waitingInChasing => 'Toto spojenie čaká v Love, za touto obrazovkou';
	@override String unknownActivities({required Object refs}) => 'Toto zariadenie nemá žiadnu aktivitu pre ${refs}, preto boli tieto referencie vynechané';
	@override String activitiesUnavailable({required Object refs}) => 'Vaše aktivity neboli dostupné, preto bolo ${refs} vynechané — skúste tento odkaz znova';
	@override String askTitle({required Object sender}) => 'Odkaz od ${sender}';
	@override String get askTitleUnknown => 'Odkaz z inej aplikácie';
	@override String askTune({required Object where}) => 'Naladiť rádio na ${where}?';
	@override String askQso({required Object calls}) => 'Vyplniť spojenie s ${calls}?';
	@override String askQsoTuned({required Object calls, required Object where}) => 'Vyplniť spojenie s ${calls} a naladiť rádio na ${where}?';
	@override String askOperation({required Object refs}) => 'Otvoriť prevádzku pre ${refs} a v prípade potreby ju spustiť?';
	@override String get askJoin => 'Požiadať o pripojenie k zdieľanej prevádzke, pre ktorú je tento odkaz?';
	@override String askRemember({required Object sender}) => 'Nepýtať sa znova pri odkazoch od ${sender}';
	@override String get askRememberUnknown => 'Nepýtať sa znova pri odkazoch od iných aplikácií';
	@override String get allow => 'Povoliť';
	@override String get deny => 'Zamietnuť';
}

// Path: confirmDevice
class _Translations$confirmDevice$sk extends Translations$confirmDevice$en {
	_Translations$confirmDevice$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Potvrdiť zariadenie';
	@override String get codePrompt => 'Zadajte kód zobrazený na zariadení, ktoré sa chce pripojiť k tomuto účtu.';
	@override String get code => 'Kód';
	@override String get lookUp => 'Vyhľadať';
	@override String get codeNotFound => 'Tomuto kódu nezodpovedá žiadna žiadosť. Kódy vypršia po 10 minútach — požiadajte druhé zariadenie o nový.';
	@override String get linkExpired => 'Platnosť tohto odkazu vypršala. Požiadajte druhé zariadenie, aby zobrazilo nový QR kód.';
	@override String areYouSure({required Object device}) => 'Prepojiť ${device} s týmto účtom?';
	@override String get unnamedDevice => 'nepomenované zariadenie';
	@override String get grantWarning => 'Bude môcť čítať a meniť každú prevádzku a QSO v tomto účte.';
	@override String get needsSyncTitle => 'Toto zariadenie sa ešte nesynchronizuje';
	@override String get needsSyncText => 'Zapnite synchronizáciu Ham2K Log Filer a prepojte toto zariadenie s účtom, až potom môže pridať ďalšie.';
	@override String get malformedRequest => 'Synchronizačný server poslal žiadosť, ktorú táto aplikácia nedokázala prečítať. Požiadajte druhé zariadenie, aby to skúsilo znova.';
	@override String get linkIt => 'Prepojiť zariadenie';
}

// Path: switchAccounts
class _Translations$switchAccounts$sk extends Translations$switchAccounts$en {
	_Translations$switchAccounts$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'Zatiaľ žiadne podrobnosti o účte';
	@override String get currentAccount => 'Aktuálny účet';
	@override String get otherAccounts => 'Iné účty';
	@override String get linkToAnother => 'Prepojiť s iným účtom';
	@override String get linkWithSibling => 'Prepojiť s inou aplikáciou Ham2K';
	@override String get linkWithPolo => 'Prepojiť s účtom zo staršej verzie';
	@override String get linkWithSiblingDescription => 'Máte nainštalovanú inú aplikáciu Ham2K. Prepojte sa s účtom, ktorý sa používa v nej.';
	@override String siblingPrompt({required Object app}) => 'Schváľte žiadosť v ${app} a potom sa vráťte sem.';
	@override String openSiblingAgain({required Object app}) => 'Znova otvoriť ${app}';
	@override String get siblingNoGrant => 'Nefungovalo to? Otvorte ju znova alebo sa vráťte a prepojte sa inak.';
	@override String siblingOpenFailed({required Object app}) => 'Nepodarilo sa otvoriť ${app}.';
	@override String siblingLinkRenewed({required Object app}) => 'Platnosť odkazu vypršala a nový je pripravený — znova otvorte ${app}.';
	@override String get tryAgain => 'Skúsiť znova';
	@override String get linkWithQr => 'Prepojiť pomocou QR kódu';
	@override String get linkWithQrDescription => 'Naskenujte ho zo zariadenia, ktoré už účet používa';
	@override String get linkWithEmail => 'Prepojiť pomocou e-mailovej adresy';
	@override String get linkWithEmailDescription => 'Potvrďte kódom alebo odkazom v e-maile';
	@override String get enterEmailPrompt => 'Zadajte e-mailovú adresu účtu, ktorý má toto zariadenie používať.';
	@override String get emailAddress => 'E-mailová adresa';
	@override String get linkAccount => 'Prepojiť účet';
	@override String get copiedCode => 'Kód skopírovaný do schránky';
	@override String get copyCode => 'Kopírovať kód';
	@override String codePrompt({required Object email}) => 'Otvorte aplikáciu Ham2K na zariadení, ktoré je už prepojené s ${email}, a zadajte tento kód na schválenie žiadosti:';
	@override String get waitingForConfirmation => 'Čaká sa na potvrdenie…';
	@override String get sendEmailInstead => 'Namiesto toho poslať potvrdzovací e-mail';
	@override String emailSent({required Object email}) => 'Na ${email} bol odoslaný e-mail. Otvorte ho a potvrďte žiadosť o prepojenie tohto zariadenia.';
	@override String get resendEmail => 'Znova odoslať e-mail';
	@override String get qrPrompt => 'Naskenujte tento QR kód zo zariadenia, ktoré je už prepojené s požadovaným účtom — napríklad pomocou aplikácie Ham2K vo vašom telefóne.';
	@override String get serverUnreachable => 'Synchronizačný server je nedostupný. Skúste to neskôr znova.';
	@override String get emailRequired => 'Zadajte e-mailovú adresu na prepojenie.';
	@override String noAccountForEmail({required Object email}) => 'Pre ${email} sa nenašiel žiadny účet.';
	@override String serverRejected({required Object error}) => 'Synchronizačný server žiadosť odmietol: ${error}';
	@override String get noLinkCode => 'Synchronizačný server nevrátil kód na prepojenie. Skúste to neskôr znova.';
	@override String get noConfirmationCode => 'Synchronizačný server neposlal potvrdzovací kód. Skúste to neskôr znova.';
	@override String get switchNotAccepted => 'Tento účet prepnutie neprijal. Skúste ho namiesto toho prepojiť pomocou e-mailovej adresy.';
	@override String get requestFailed => 'Pri komunikácii so synchronizačným serverom sa niečo pokazilo. Skúste to neskôr znova.';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} QSO',
		few: '${count} QSOs',
		other: '${count} QSOs',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} prevádzka',
		few: '${count} prevádzky',
		other: '${count} prevádzok',
	);
}

// Path: qsonImport
class _Translations$qsonImport$sk extends Translations$qsonImport$en {
	_Translations$qsonImport$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importovať prevádzku QSON';
	@override String get description => 'Vytvoriť novú prevádzku zo súboru QSON, aký exportuje režim vývojára tu alebo v PoLo.';
	@override String importing({required Object filename}) => 'Importuje sa ${filename}…';
	@override String failed({required Object filename, required Object error}) => 'Nepodarilo sa importovať ${filename}: ${error}';
	@override String pickerFailed({required Object error}) => 'Nepodarilo sa otvoriť súbor na import: ${error}';
	@override String notUtf8({required Object filename}) => '${filename} nie je text v UTF-8, takže to nie je súbor QSON';
	@override String notJson({required Object filename}) => '${filename} nie je súbor JSON, takže to nie je súbor QSON';
	@override String notOperation({required Object filename}) => '${filename} neobsahuje prevádzku QSON';
	@override String get busy => 'Import už prebieha. Pred spustením ďalšieho počkajte, kým sa dokončí.';
}

// Path: adifImport
class _Translations$adifImport$sk extends Translations$adifImport$en {
	_Translations$adifImport$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importovať QSOs z ADIF';
	@override String reading({required Object filename}) => 'Číta sa ${filename}…';
	@override String comparing({required Object filename}) => 'Porovnáva sa ${filename} s predchádzajúcimi importmi…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} záznam',
		few: '${formatted} záznamy',
		other: '${formatted} záznamov',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${total} záznamov, z toho ${unique} jedinečné QSO',
		few: '${total} záznamov, z toho ${unique} jedinečné QSOs',
		other: '${total} záznamov, z toho ${unique} jedinečných QSOs',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} už je vo vašom denníku',
		few: '${formatted} už sú vo vašom denníku',
		other: '${formatted} už je vo vašom denníku',
	);
	@override String importedBefore({required Object date}) => 'Tento súbor už bol importovaný ${date}';
	@override String get downloadCopy => 'Stiahnuť ho';
	@override String copyUnavailable({required Object filename}) => 'Kópiu súboru ${filename} sa nepodarilo stiahnuť.';
	@override String noCopyKept({required Object filename}) => 'Kópia súboru ${filename} sa neuchováva.';
	@override String copySaved({required Object location}) => 'Uložené do ${location}';
	@override String copySavedNamed({required Object names}) => 'Uložené: ${names}';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} vymazané z vášho denníka, preto sa znova neimportuje',
		few: '${formatted} vymazané z vášho denníka, preto sa znova neimportujú',
		other: '${formatted} vymazaných z vášho denníka, preto sa znova neimportuje',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} QSO neuvádza, s akým volacím znakom bolo urobené',
		few: '${formatted} QSOs neuvádzajú, s akým volacím znakom boli urobené',
		other: '${formatted} QSOs neuvádza, s akým volacím znakom boli urobené',
	);
	@override String get stationCallLabel => 'Importovať ich ako';
	@override String get stationCallConfirm => 'Pokračovať';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} sa importuje',
		few: '${formatted} sa importujú',
		other: '${formatted} sa importuje',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} nové spojenie',
		few: '${formatted} nové spojenia',
		other: '${formatted} nových spojení',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} sa zlúči s existujúcim spojením',
		few: '${formatted} sa zlúčia s existujúcimi spojeniami',
		other: '${formatted} sa zlúči s existujúcimi spojeniami',
	);
	@override String get showChanges => 'Zobraziť zmeny';
	@override String get hideChanges => 'Skryť zmeny';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}';
	@override String get emptyValue => '(prázdne)';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} prázdne pole vyplnené',
		few: '${formatted} prázdne polia vyplnené',
		other: '${formatted} prázdnych polí vyplnených',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'a ${count} ďalšie spojenie',
		few: 'a ${formatted} ďalšie spojenia',
		other: 'a ${formatted} ďalších spojení',
	);
	@override String get noReplacements => 'Nič vo vašom denníku sa nenahradí';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} sa nedá importovať (bez volacieho znaku)',
		few: '${formatted} sa nedajú importovať (bez volacieho znaku)',
		other: '${formatted} sa nedá importovať (bez volacieho znaku)',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} si vyžaduje bližšiu kontrolu',
		few: '${formatted} si vyžadujú bližšiu kontrolu',
		other: '${formatted} si vyžaduje bližšiu kontrolu',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Referencie a potvrdenia sa nepodarilo prečítať pre ${count} spojenie',
		few: 'Referencie a potvrdenia sa nepodarilo prečítať pre ${formatted} spojenia',
		other: 'Referencie a potvrdenia sa nepodarilo prečítať pre ${formatted} spojení',
	);
	@override String partialRefs({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Referencie alebo potvrdenia z ${programs} môžu byť neúplné pre ${count} spojenie',
		few: 'Referencie alebo potvrdenia z ${programs} môžu byť neúplné pre ${formatted} spojenia',
		other: 'Referencie alebo potvrdenia z ${programs} môžu byť neúplné pre ${formatted} spojení',
	);
	@override String get stackingTypesUnknown => 'Zlúčené spojenia môžu prísť o referenciu — aktivity neuviedli, ktoré typy sa dajú kombinovať. Aby ste tomu predišli, zrušte import a skúste to znova.';
	@override String get nothingToImport => 'Z tohto súboru sa nedá nič importovať';
	@override String get confirm => 'Importovať';
	@override String importing({required Object filename}) => 'Importuje sa ${filename}…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Importované ${count} spojenie z ${filename}',
		few: 'Importované ${formatted} spojenia z ${filename}',
		other: 'Importovaných ${formatted} spojení z ${filename}',
	);
	@override String failed({required Object filename, required Object error}) => 'Nepodarilo sa importovať ${filename}: ${error}';
	@override String notAdif({required Object filename}) => '${filename} nevyzerá ako súbor ADIF';
	@override String get needsManage => 'Importovať súbory do tejto zdieľanej prevádzky môže iba jej vlastník alebo správca';
	@override String get needsAccountManage => 'Importovať súbory do tohto účtu môže iba jeho vlastník alebo správca';
	@override String stationWarning({required Object calls, required Object station}) => 'Upozornenie: tento ADIF obsahuje QSOs od ${calls}, ale ak budete pokračovať, importujú sa ako ${station}.';
	@override String get stationCallJoin => ' a ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} nemá dátum a nedá sa importovať',
		few: '${formatted} nemajú dátum a nedajú sa importovať',
		other: '${formatted} nemá dátum a nedá sa importovať',
	);
	@override String activationFound({required Object refs}) => 'Tento súbor zaznamenáva aktiváciu ${refs}.';
	@override String get addActivation => 'Pridať ju do tejto prevádzky';
	@override String recordFailed({required Object filename}) => 'Záznam o importe súboru ${filename} sa nepodarilo uložiť, preto pri opätovnom importe aplikácia neupozorní, že už bol importovaný.';
	@override String shortfall({required Object written, required Object planned}) => 'Uplatniť sa dalo iba ${written} z ${planned} — denník sa zmenil, kým ste sa rozhodovali.';
	@override String get busy => 'Import už prebieha. Pred spustením ďalšieho počkajte, kým sa dokončí.';
	@override String tooMany({required Object filename, required Object limit}) => '${filename} obsahuje viac ako ${limit} QSOs, čo je maximum, ktoré môže prevádzka naraz importovať.';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename} obsahuje viac ako ${limit} QSOs. Import ADIF do prevádzky slúži na pridanie niekoľkých QSOs, nie na prenesenie veľkého denníka — na to použite zobrazenie Denníky. Ak ste si istí, režim vývojára vám ho umožní importovať aj tak.';
	@override String get importAnyway => 'Napriek tomu importovať';
}

// Path: offline
class _Translations$offline$sk extends Translations$offline$en {
	_Translations$offline$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'Internet: OFFLINE';
	@override String get statusOnline => 'Internet: pripojený';
	@override String get noRoute => 'Žiadne sieťové pripojenie.';
	@override String get unreachable => 'Sieť funguje, ale žiadny server neodpovedá — často to znamená, že v prehliadači čaká prihlasovacia stránka.';
	@override String get reachable => 'Všetky služby odpovedajú podľa očakávania.';
	@override String get whatStops => 'Vyhľadávanie, spoty a súbory s údajmi sú pozastavené. Logovanie a synchronizácia v blízkosti nie.';
	@override String get servicesTitle => 'Služby';
	@override String get noServices => 'Zatiaľ sa neozvala žiadna služba.';
	@override String lastSuccess({required Object when}) => 'Naposledy odpovedala pred ${when}';
	@override String get neverSucceeded => 'Zatiaľ neodpovedala';
	@override String nextAttempt({required Object when}) => 'Ďalší pokus za ${when}';
	@override String get nextAttemptNow => 'Ďalší pokus je na rade';
	@override String get retry => 'Skúsiť znova teraz';
	@override String get retrying => 'Skúša sa…';
	@override String get retryReached => 'Opäť online.';
	@override String get retryUnreachable => 'Stále bez odpovede.';
	@override String get retryNotAttempted => 'Momentálne nie je čo odoslať.';
	@override String get retryThrottled => 'Práve sa to skúšalo — chvíľu počkajte.';
	@override String get retryDisabled => 'Synchronizácia je vypnutá, takže nie je čím overiť pripojenie.';
	@override String get syncService => 'Ham2K LoFi Sync';
	@override String get retryInFlight => 'Už sa to skúša — vydržte.';
}

// Path: exportSettings
class _Translations$exportSettings$sk extends Translations$exportSettings$en {
	_Translations$exportSettings$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'Základné nastavenia pre všetky exporty so samostatnými šablónami názvu súboru a titulu pre referenčné aktivity a ostatné aktivity. Každý typ exportu môže mať svoje predvolené hodnoty alebo vlastné nastavenia.';
	@override String get referenceActivities => 'Referenčné aktivity';
	@override String get otherActivities => 'Ostatné aktivity';
	@override String get adifFields => 'ADIF polia';
	@override String get loadFailed => 'Nastavenia exportu sa nepodarilo načítať.';
	@override String get retry => 'Skúsiť znova';
	@override String get compactFileNamesDescriptionOn => 'Používajú sa krátke názvy súborov, napríklad N0CALL@US-1234-20260715.adi.';
	@override String get compactFileNamesDescriptionOff => 'Používajú sa popisné názvy súborov, napríklad 2026-07-15 N0CALL at US-1234.adi.';
	@override String get includePrivateDataDescriptionOn => 'Do ADIF súborov sa zahŕňajú mená, adresy, e-maily, poznámky a presné polohy.';
	@override String get includePrivateDataDescriptionOff => 'Vynechávajú sa mená, adresy, e-maily a poznámky; polohy sa obmedzujú na 6-miestne lokátory.';
	@override String get includeLookupDataDescriptionOn => 'Zahŕňajú sa informácie zo služieb vyhľadávania volacích znakov.';
	@override String get includeLookupDataDescriptionOff => 'Vynechávajú sa informácie zo služieb vyhľadávania volacích znakov; ručne zadané hodnoty zostávajú.';
	@override String get customTemplatesDescriptionOn => 'Vaše vlastné šablóny sú aktívne a dajú sa upraviť nižšie.';
	@override String get customTemplatesDescriptionOff => 'Aktívne sú predvolené šablóny. Vaše vlastné šablóny zostávajú uložené na neskôr.';
	@override String get type => 'Typ exportu';
	@override String get defaults => 'Predvolené';
	@override String get includeLookupData => 'Zahrnúť údaje z vyhľadávania';
	@override String get customTemplates => 'Vlastné šablóny';
	@override String get filenameTemplate => 'Šablóna názvu súboru';
	@override String get compactFilenameTemplate => 'Šablóna krátkeho názvu súboru';
	@override String get titleTemplate => 'Šablóna titulu';
	@override String get adifNotesTemplate => 'ADIF QSO poznámky';
	@override String get adifCommentTemplate => 'ADIF QSO komentáre';
	@override String get adifQslMessageTemplate => 'ADIF QSL správa';
	@override String get shared => 'Nastavenia platia pre každé rozšírenie, ktoré používa tento typ exportu.';
}

// Path: templateEditor
class _Translations$templateEditor$sk extends Translations$templateEditor$en {
	_Translations$templateEditor$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'Náhľad:';
	@override String get reset => 'Resetovať';
	@override String get docs => 'Dokumentácia šablón';
	@override String get preview => 'Ukážkový náhľad';
	@override String get reference => 'Príručka šablón';
	@override String get attributes => 'Atribúty k dispozícii';
	@override String get filters => 'Filtre';
	@override String get flowControl => 'Riadenie toku';
	@override String get unavailable => 'Náhľad nie je k dispozícii, kým nie sú rozšírenia pripravené.';
	@override String get empty => '(prázdny výstup)';
}

// Path: fileOpen
class _Translations$fileOpen$sk extends Translations$fileOpen$en {
	_Translations$fileOpen$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'Presuňte súbor sem';
	@override String chooseTitle({required Object filename}) => 'Otvoriť ${filename}';
	@override String cannotOpen({required Object filename}) => 'Nemožno otvoriť ${filename}';
	@override String get cannotOpenDetail => 'Obsah tohto súboru sme nerozpoznali';
	@override String get installExtension => 'Nainštalovať rozšírenie';
	@override String get importKeyboardShortcuts => 'Importovať ako sadu klávesových skratiek';
	@override String get importCwMessages => 'Importovať ako sadu CW správ';
	@override String get importVoiceMessages => 'Importovať ako sadu hlasových správ';
	@override String get importTheme => 'Importovať ako tému';
	@override String get importIntoLogs => 'Importovať do Denníkov';
	@override String importInto({required Object name}) => 'Importovať do ${name}';
	@override String get importAsOperation => 'Importovať ako novú prevádzku';
	@override String importLayoutInto({required Object view}) => 'Importovať ako rozloženie ${view}';
	@override String get importChaseClaims => 'Importovať do Lovu';
}

// Path: sharedOperations
class _Translations$sharedOperations$sk extends Translations$sharedOperations$en {
	_Translations$sharedOperations$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Pripojili ste sa k zdieľanej prevádzke';
	@override String joinedFor({required Object owner}) => 'Pripojili ste sa k zdieľanej prevádzke pre ${owner}';
	@override String get asked => 'Požiadali ste o pripojenie. Rozhodne vlastník alebo správca';
	@override String askedTo({required Object title, required Object owner}) => 'Požiadali ste o pripojenie k ${title}. Rozhodne ${owner} alebo správca';
	@override String get unknownCode => 'Žiadna zdieľaná prevádzka nemá tento kód na pripojenie';
	@override String get removed => 'Toto zariadenie bolo z tejto prevádzky odstránené';
	@override String get rateLimited => 'Príliš veľa pokusov. Skúste to neskôr znova';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Príliš veľa pokusov. Skúste to znova za ${count} minútu',
		few: 'Príliš veľa pokusov. Skúste to znova za ${count} minúty',
		other: 'Príliš veľa pokusov. Skúste to znova za ${count} minút',
	);
	@override String get ownOperation => 'Toto je jedna z vašich prevádzok';
	@override String get unexpected => 'Nepodarilo sa pripojiť: odpoveď nebola zrozumiteľná';
	@override String get noAccount => 'Ak sa chcete pripojiť k zdieľanej prevádzke, zapnite synchronizáciu v Nastaveniach';
	@override String failed({required Object error}) => 'Nepodarilo sa pripojiť: ${error}';
	@override String get unavailable => 'Na pripojenie sa nepodarilo spojiť so synchronizačným serverom';
	@override String get noNearby => 'Žiadne zariadenie v blízkosti nemá tento kód na pripojenie a synchronizačný server je nedostupný';
	@override String request({required Object call}) => '${call} žiada o pripojenie';
	@override String requestTo({required Object call, required Object title}) => '${call} žiada o pripojenie k ${title}';
	@override String get requestOpen => 'Otvoriť';
	@override String joinedTo({required Object title}) => 'Pripojili ste sa k ${title}';
	@override String declinedFor({required Object owner}) => 'Vaša žiadosť o pripojenie k zdieľanej prevádzke ${owner} bola zamietnutá';
	@override String get declined => 'Vaša žiadosť o pripojenie k zdieľanej prevádzke bola zamietnutá';
	@override String recoverFrom({required Object title, required Object device}) => 'Obnoviť ${title} zo zariadenia ${device}?';
	@override String recoverAnyFrom({required Object device}) => 'Obnoviť svoju zdieľanú prevádzku zo zariadenia ${device}?';
	@override String get recover => 'Obnoviť';
	@override String get recoverLater => 'Teraz nie';
	@override late final _Translations$sharedOperations$proposed$sk proposed = _Translations$sharedOperations$proposed$sk._(_root);
	@override late final _Translations$sharedOperations$ended$sk ended = _Translations$sharedOperations$ended$sk._(_root);
	@override String get noAnswer => 'Zariadenie v blízkosti s týmto kódom na pripojenie neodpovedalo. Skúste to znova';
	@override late final _Translations$sharedOperations$refused$sk refused = _Translations$sharedOperations$refused$sk._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$sk extends Translations$diagInfo$en {
	_Translations$diagInfo$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Diagnostické informácie';
	@override String get gathering => 'Zhromažďovanie diagnostických informácií…';
	@override String get copy => 'Kopírovať';
	@override String get copied => 'Diagnostické informácie skopírované do schránky';
	@override String get send => 'Odoslať na server';
	@override String get sent => 'Odoslané. Ďakujeme!';
	@override String get notSent => 'Tento build nedokáže odosielať hlásenia. Namiesto toho skopírujte text a pošlite nám ho';
	@override String get sendFailed => 'Nepodarilo sa odoslať. Namiesto toho skopírujte text a pošlite nám ho';
	@override String get offline => 'Ste offline. Namiesto toho skopírujte text a pošlite nám ho';
	@override String get copyFailed => 'Nepodarilo sa skopírovať. Namiesto toho označte text a skopírujte ho';
}

// Path: wrapped
class _Translations$wrapped$sk extends Translations$wrapped$en {
	_Translations$wrapped$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get close => 'Zavrieť Wrapped';
	@override String get previous => 'Predchádzajúca snímka';
	@override String get next => 'Ďalšia snímka';
	@override String shareMessage({required Object year}) => 'Môj rok ${year} v éteri s Ham2K Power Logger #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'Snímku sa nepodarilo zdieľať. Skúste to znova.';
	@override String saveFailed({required Object error}) => 'Snímku sa nepodarilo uložiť: ${error}';
	@override String get copyFailed => 'Schránka obrázok neprijala. Skúste to znova.';
	@override late final _Translations$wrapped$footer$sk footer = _Translations$wrapped$footer$sk._(_root);
	@override late final _Translations$wrapped$intro$sk intro = _Translations$wrapped$intro$sk._(_root);
	@override late final _Translations$wrapped$totals$sk totals = _Translations$wrapped$totals$sk._(_root);
	@override late final _Translations$wrapped$bandsModes$sk bandsModes = _Translations$wrapped$bandsModes$sk._(_root);
	@override late final _Translations$wrapped$activations$sk activations = _Translations$wrapped$activations$sk._(_root);
	@override late final _Translations$wrapped$hunting$sk hunting = _Translations$wrapped$hunting$sk._(_root);
	@override String programRefs({required Object unit, required Object program}) => '${unit} ${program}';
	@override late final _Translations$wrapped$programs$sk programs = _Translations$wrapped$programs$sk._(_root);
	@override late final _Translations$wrapped$people$sk people = _Translations$wrapped$people$sk._(_root);
	@override late final _Translations$wrapped$dxcc$sk dxcc = _Translations$wrapped$dxcc$sk._(_root);
	@override late final _Translations$wrapped$map$sk map = _Translations$wrapped$map$sk._(_root);
	@override late final _Translations$wrapped$distance$sk distance = _Translations$wrapped$distance$sk._(_root);
	@override late final _Translations$wrapped$time$sk time = _Translations$wrapped$time$sk._(_root);
	@override late final _Translations$wrapped$endings$sk endings = _Translations$wrapped$endings$sk._(_root);
	@override late final _Translations$wrapped$support$sk support = _Translations$wrapped$support$sk._(_root);
	@override late final _Translations$wrapped$notice$sk notice = _Translations$wrapped$notice$sk._(_root);
	@override late final _Translations$wrapped$settingsRow$sk settingsRow = _Translations$wrapped$settingsRow$sk._(_root);
}

// Path: common.list
class _Translations$common$list$sk extends Translations$common$list$en {
	_Translations$common$list$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} a ${second}';
	@override String more({required Object first, required Object rest}) => '${first}, ${rest}';
}

// Path: home.nav
class _Translations$home$nav$sk extends Translations$home$nav$en {
	_Translations$home$nav$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Prevádzky';
	@override String get chase => 'Lov';
	@override String get logs => 'Denníky';
	@override String get maps => 'Mapy';
	@override String get settings => 'Nastavenia';
}

// Path: home.panels
class _Translations$home$panels$sk extends Translations$home$panels$en {
	_Translations$home$panels$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Zoznam prevádzok';
	@override String get operationsDescription => 'Vaše prevádzky, najnovšie ako prvé.';
	@override String get version => 'Aktuálna verzia';
	@override String get versionDescription => 'Logo Ham2K, názov tejto aplikácie a build, ktorý používate.';
}

// Path: home.logs
class _Translations$home$logs$sk extends Translations$home$logs$en {
	_Translations$home$logs$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Denníky';
	@override String get titleFor => 'Denníky pre';
	@override String get emptyCallsigns => 'Zatiaľ žiadne zapísané QSOs';
	@override String emptyQsos({required Object call}) => 'Žiadne QSOs pre ${call}';
	@override String get mapNoSelection => 'Vyberte QSO, aby sa zobrazilo na mape';
	@override String get searchHint => 'Hľadať volací znak alebo meno';
	@override String get noSearchMatches => 'Vášmu hľadaniu nezodpovedajú žiadne QSOs';
	@override String get readFailed => 'Tento denník sa nepodarilo prečítať';
	@override String get refreshFailed => 'Tento denník sa nepodarilo obnoviť, preto sa zobrazuje tak, ako bol naposledy načítaný';
	@override String get exportStale => 'Tento denník sa nepodarilo obnoviť a export by vynechal všetko, čo sa odvtedy zmenilo';
	@override late final _Translations$home$logs$unreadable$sk unreadable = _Translations$home$logs$unreadable$sk._(_root);
	@override String get titleAll => 'Všetky denníky';
	@override String get allCallsigns => 'Všetky volacie znaky';
	@override String get noOperation => 'Nie je súčasťou prevádzky';
	@override String get unsavedTitle => 'Neuložené zmeny';
	@override String get unsavedBody => 'Toto QSO má zmeny, ktoré ste neuložili.';
	@override String get pendingDeleteBody => 'Toto QSO je označené na vymazanie.';
	@override String get editGone => 'Neuložené: toto QSO už nie je v tomto denníku.';
	@override String get discard => 'Zahodiť';
	@override late final _Translations$home$logs$sheet$sk sheet = _Translations$home$logs$sheet$sk._(_root);
	@override late final _Translations$home$logs$groupBy$sk groupBy = _Translations$home$logs$groupBy$sk._(_root);
	@override late final _Translations$home$logs$period$sk period = _Translations$home$logs$period$sk._(_root);
	@override late final _Translations$home$logs$periodTitle$sk periodTitle = _Translations$home$logs$periodTitle$sk._(_root);
	@override late final _Translations$home$logs$columns$sk columns = _Translations$home$logs$columns$sk._(_root);
	@override late final _Translations$home$logs$imports$sk imports = _Translations$home$logs$imports$sk._(_root);
	@override late final _Translations$home$logs$qsl$sk qsl = _Translations$home$logs$qsl$sk._(_root);
	@override late final _Translations$home$logs$panels$sk panels = _Translations$home$logs$panels$sk._(_root);
	@override late final _Translations$home$logs$import$sk import = _Translations$home$logs$import$sk._(_root);
	@override late final _Translations$home$logs$review$sk review = _Translations$home$logs$review$sk._(_root);
}

// Path: chase.station
class _Translations$chase$station$sk extends Translations$chase$station$en {
	_Translations$chase$station$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stanica pre lov';
	@override String get stationLabel => 'Stanica: ';
	@override String get operatorLabel => 'Op: ';
	@override String get noLocation => 'Bez polohy';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$sk extends Translations$chase$periodInline$en {
	_Translations$chase$periodInline$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get today => 'dnes';
	@override String get thisWeek => 'tento týždeň';
	@override String get last14Days => 'za posledných 14 dní';
	@override String get thisMonth => 'tento mesiac';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$sk extends Translations$chase$periodStats$en {
	_Translations$chase$periodStats$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get today => 'Štatistiky za dnes';
	@override String get thisWeek => 'Štatistiky za tento týždeň';
	@override String get last14Days => 'Štatistiky za posledných 14 dní';
	@override String get thisMonth => 'Štatistiky za tento mesiac';
}

// Path: chase.period
class _Translations$chase$period$sk extends Translations$chase$period$en {
	_Translations$chase$period$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get today => 'Dnes';
	@override String get thisWeek => 'Tento týždeň';
	@override String get last14Days => 'Posledných 14 dní';
	@override String get thisMonth => 'Tento mesiac';
}

// Path: chase.goals
class _Translations$chase$goals$sk extends Translations$chase$goals$en {
	_Translations$chase$goals$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ciele lovu';
	@override String remove({required Object name}) => 'Prestať loviť ${name}';
	@override String get extensionsTitle => 'Ďalšie programy pre lov';
	@override String setSetting({required Object label}) => 'Nastaviť ${label}';
	@override String settingTitle({required Object program, required Object label}) => '${program} ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} nie je lokátor';
}

// Path: chase.panels
class _Translations$chase$panels$sk extends Translations$chase$panels$en {
	_Translations$chase$panels$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSOs';
	@override String get loggingDescription => 'Ovládanie logovania nad QSOs ulovenými v danom období.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Logovaný volací znak alebo štatistiky za obdobie.';
	@override String get spots => 'Spoty';
	@override String get spotsDescription => 'Stanice spotované v éteri, pripravené na lov.';
	@override String get map => 'Mapa';
	@override String get mapDescription => 'QSOs za obdobie a logovaná stanica.';
}

// Path: chase.claims
class _Translations$chase$claims$sk extends Translations$chase$claims$en {
	_Translations$chase$claims$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get checking => 'Kontrola QSOs pre lov';
	@override String rebuilding({required Object program}) => 'Kontrola denníka pre ${program}';
	@override String progress({required Object done, required Object total}) => '${done} z ${total} QSOs';
}

// Path: chase.notice
class _Translations$chase$notice$sk extends Translations$chase$notice$en {
	_Translations$chase$notice$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => 'Nová ref. ${program}';
	@override String newRefGuess({required Object program}) => 'Asi nová ref. ${program}';
	@override String newBand({required Object program}) => 'Nové pásmo ${program}';
	@override String newBandGuess({required Object program}) => 'Asi nové pásmo ${program}';
	@override String newMode({required Object program}) => 'Nový mód ${program}';
	@override String newModeGuess({required Object program}) => 'Asi nový mód ${program}';
	@override String unconfirmed({required Object program}) => '${program} nepotvrdené';
	@override String programGuess({required Object notice}) => 'Asi ${notice}';
}

// Path: chase.alerts
class _Translations$chase$alerts$sk extends Translations$chase$alerts$en {
	_Translations$chase$alerts$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Upozornenia';
	@override String get newRef => 'Nová referencia';
	@override String get newBand => 'Nové pásmo';
	@override String get newMode => 'Nový mód';
	@override String get unconfirmed => 'Nepotvrdené';
}

// Path: chase.imports
class _Translations$chase$imports$sk extends Translations$chase$imports$en {
	_Translations$chase$imports$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => 'Importovať ${label}';
	@override String pickTitle({required Object file}) => 'Importovať ${file} ako';
	@override String done({required Object count, required Object program, required Object file}) => 'Importovaných ${count} záznamov ${program} z ${file}';
	@override String doneSkipped({required Object count, required Object program, required Object file, required Object skipped}) => 'Importovaných ${count} záznamov ${program} z ${file}, preskočených ${skipped}, ktoré sa nedali prečítať';
	@override String nothing({required Object file, required Object program}) => '${file} neobsahuje nič, čo by sa dalo importovať do ${program}';
	@override String failed({required Object file, required Object program}) => 'Súbor ${file} sa pre ${program} nepodarilo prečítať';
	@override String unreadable({required Object program, required Object skipped, required Object file}) => 'Pre ${program} sa nepodarilo prečítať žiadny z ${skipped} záznamov v ${file}';
	@override String noProgram({required Object file}) => 'Súbor ${file} nevie importovať žiadny program pre lov';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$sk extends Translations$dialogs$lookupDespiteAssistance$en {
	_Translations$dialogs$lookupDespiteAssistance$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vyhľadať online?';
	@override String get body => 'Asistencia je pre túto prevádzku vypnutá. Vyhľadanie všetkých QSOs tentoraz použije online služby ako QRZ.';
	@override String bodyRules({required Object rules}) => 'Asistencia je pre túto prevádzku vypnutá kvôli pravidlám ${rules}. Vyhľadanie všetkých QSOs tentoraz použije online služby ako QRZ.';
	@override String get action => 'Vyhľadať online';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$sk extends Translations$dialogs$callChange$en {
	_Translations$dialogs$callChange$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => 'Neplatný volací znak: ${call}';
	@override String invalidCallsigns({required Object calls}) => 'Neplatné volacie znaky: ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => 'Doteraz vysielal ${previous}. Pre nové spojenia sa zapíše ${typed}.';
	@override String operatorNoneSoFar({required Object typed}) => 'Doteraz nie je zapísaný žiadny operátor. Pre nové spojenia sa zapíše ${typed}.';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'Táto prevádzka už má spojenia od ${calls}. ${typed} sa zapíše iba pre nové.';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Zapísať ${typed} ako operátora aj pre už zapísané spojenie',
		few: 'Zapísať ${typed} ako operátora aj pre všetky ${count} už zapísané spojenia',
		other: 'Zapísať ${typed} ako operátora aj pre všetkých ${count} už zapísaných spojení',
	);
	@override String get operatorSeveralStations => 'Pri použití viacerých staníc v éteri nie sú samostatní operátori podporovaní';
	@override String get contactsUnreadable => 'Spojenia tejto prevádzky sa nepodarilo prečítať, preto zmena volacieho znaku tu neponúkne ich aktualizáciu';
	@override String restampFailed({required Object error}) => 'Už zapísané spojenia sa nepodarilo aktualizovať, preto sa nič nezmenilo: ${error}';
	@override String restampShortfall({required Object written, required Object planned}) => 'Aktualizovaných bolo ${written} z ${planned} spojení — ostatné už nie sú v tejto prevádzke';
}

// Path: operation.tabs
class _Translations$operation$tabs$sk extends Translations$operation$tabs$en {
	_Translations$operation$tabs$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSOs';
	@override String get info => 'INFO';
	@override String get spots => 'SPOTY';
	@override String get map => 'MAPA';
	@override String get qsosPlain => 'QSOs';
	@override String get clock => 'Hodiny';
	@override String get weather => 'Počasie';
	@override String get website => 'Webová stránka';
	@override String get remoteScreen => 'Vzdialená obrazovka';
	@override String get solar => 'Slnko';
	@override String get radio => 'Rádio';
	@override String get summaries => 'Súhrny prevádzky';
}

// Path: operation.positions
class _Translations$operation$positions$sk extends Translations$operation$positions$en {
	_Translations$operation$positions$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'Túto prevádzku zatiaľ nezdieľajú žiadne ďalšie pracoviská.';
	@override String positionLabel({required Object number}) => 'Prac.: ${number}';
	@override String operatorLabel({required Object call}) => 'Op: ${call}';
	@override String get unnamedPosition => 'Iné pracovisko';
	@override String get thisDevice => 'Naše pracovisko';
	@override String get nameIn => ' v ';
	@override String get panelTitle => 'Pracoviská';
	@override String get panelDescription => 'Čo práve zapisuje každé pracovisko, ktoré zdieľa túto prevádzku.';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$sk extends Translations$operation$lifecycle$en {
	_Translations$operation$lifecycle$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get paused => 'Pozastavená';
	@override String pausedFor({required Object time}) => 'Pozastavená na ${time}';
	@override String get completed => 'Prevádzka ukončená';
	@override String get start => 'Označiť začiatok';
	@override String get pause => 'Pozastaviť';
	@override String get continueOperation => 'Pokračovať';
	@override String get restart => 'Znova spustiť';
	@override String get exports => 'Exporty';
	@override String get end => 'Ukončiť prevádzku';
	@override String get moveFailed => 'Nepodarilo sa zmeniť stav prevádzky';
	@override String get started => 'Spustená';
	@override String get restarted => 'Znova spustená';
	@override String restartedAfter({required Object name, required Object time}) => '${name} po ${time}';
	@override String get finished => 'Ukončená';
	@override String finishedWith({required Object name, required Object qsos, required Object time}) => '${name}, s ${qsos} za ${time}';
	@override String lastExportAgo({required Object time}) => 'Posledný export\n${time}';
	@override String lastExportOn({required Object date}) => 'Posledný export dňa\n${date}';
	@override String get justNow => 'práve teraz';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'pred ${count} minútou',
		few: 'pred ${count} minútami',
		other: 'pred ${count} minútami',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'pred ${count} hodinou',
		few: 'pred ${count} hodinami',
		other: 'pred ${count} hodinami',
	);
}

// Path: operation.menu
class _Translations$operation$menu$sk extends Translations$operation$menu$en {
	_Translations$operation$menu$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'Zobraziť polia RST';
	@override String get showStateField => 'Zobraziť pole Štát';
	@override String get showGridField => 'Zobraziť pole Lokátor';
	@override String get showOptionalFields => 'Zobraziť nepovinné logovacie polia';
	@override String get includeOurExchange => 'Zahrnúť našu výmenu do logovacích polí';
	@override String get showDeletedQsos => 'Zobraziť vymazané QSOs';
	@override String get showDeletedOps => 'Zobraziť vymazané prevádzky';
	@override String get showQsoNumbers => 'Zobraziť čísla QSO';
	@override String get lookupAllQsos => 'Vyhľadať všetky QSOs';
	@override String get loggingSettingsTitle => 'Nastavenia logovania';
	@override String get actionsSection => 'Akcie';
}

// Path: operation.layout
class _Translations$operation$layout$sk extends Translations$operation$layout$en {
	_Translations$operation$layout$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pridať panel';
	@override String get availableSection => 'Panely k dispozícii';
	@override String panelSettings({required Object panel}) => 'Nastavenia panelu ${panel}';
	@override String get panelSettingsAction => 'Nastavenia panelu';
	@override String get panelImportFile => 'Importovať zo súboru…';
	@override String get panelExportFile => 'Exportovať do súboru…';
	@override String panelFileSaved({required Object location}) => 'Uložené do ${location}';
	@override String panelFileFailed({required Object error}) => 'Nepodarilo sa uložiť súbor: ${error}';
	@override String panelFileUnreadable({required Object error}) => 'Nepodarilo sa prečítať tento súbor: ${error}';
	@override String panelImportFailed({required Object panel}) => 'Panel ${panel} nemohol prijať tento súbor';
	@override String panelMenuFailed({required Object panel, required Object entry}) => 'Panel ${panel} nemohol vykonať ${entry}';
	@override String panelSettingsFailed({required Object panel}) => 'Panel ${panel} nemohol uložiť svoje nastavenia';
	@override String get viewName => 'Zobrazenie prevádzky';
	@override String get viewOptions => 'Možnosti rozloženia zobrazenia';
	@override String get viewTitleBuiltIn => 'Toto zobrazenie je vstavané v aplikácii, rovnako ako jeho názov';
	@override String get resetOptions => 'Obnoviť predvolené';
	@override String get removePane => 'Odstrániť';
	@override String resetPaneConfirm({required Object panel}) => 'Obnoviť predvolené nastavenia panelu ${panel}?';
	@override String get resetPaneConfirmBody => 'Jeho názov, hlavička a veľkosť sa vrátia na predvolené. Zvyšok rozloženia zostane nezmenený.';
	@override String get resetViewConfirm => 'Obnoviť predvolené rozloženie tohto zobrazenia?';
	@override String get resetViewConfirmBody => 'Panely sa vrátia do predvoleného usporiadania a možnosti zobrazenia aj všetkých panelov sa vrátia na predvolené.';
	@override String paneOptionsTitle({required Object panel}) => 'Nastavenia rozloženia panelu ${panel}';
	@override String get paneTitle => 'Názov';
	@override String get paneShowHeader => 'Zobraziť hlavičku';
	@override String get paneShowHeaderTabset => 'Vždy zobrazená, kým tento panel zdieľa skupinu — cez hlavičku sa dostanete k ostatným';
	@override String get paneInherit => 'Podľa aplikácie';
	@override String get searchHint => 'Hľadať panely';
	@override String get noPanelsMatch => 'Hľadaniu nezodpovedá žiadny panel.';
	@override String get nothingToAdd => 'Toto zobrazenie už má všetky možné panely';
	@override String addPanel({required Object panel}) => 'Pridať ${panel}';
	@override String showPreview({required Object panel}) => 'Náhľad ${panel}';
	@override String missingExtension({required Object name}) => 'Chýba rozšírenie „${name}“';
	@override String get missingExtensionEnable => 'Povoliť';
	@override String get missingExtensionInstall => 'Nainštalovať…';
	@override String get missingExtensionWontRun => 'Táto verzia sa nespustí. Aktualizujte ju v Nastaveniach › Rozšírenia.';
	@override String get missingExtensionUnavailable => 'V tejto aplikácii nie je k dispozícii';
	@override String get missingExtensionNotInCatalog => 'Nie je v katalógu';
	@override String get missingExtensionCatalogUnreachable => 'Nepodarilo sa pripojiť ku katalógu. Skúste to znova';
	@override String get missingExtensionFailed => 'Nevyšlo to. Skúste to znova';
	@override String get previewUnavailable => 'Obrázok náhľadu tohto panelu sa nepodarilo zobraziť.';
	@override String get nestedPaneTitle => 'Viac';
	@override late final _Translations$operation$layout$layouts$sk layouts = _Translations$operation$layout$layouts$sk._(_root);
	@override String get editLayout => 'Upraviť rozloženie';
	@override String get editingLayout => 'Úprava rozloženia';
	@override String get editingLayoutShort => 'Úprava';
	@override String get revertLayout => 'Zahodiť zmeny rozloženia';
	@override String get done => 'Hotovo';
	@override String get layoutUnreadableTitle => 'Rozloženie sa nepodarilo prečítať';
	@override String get layoutUnreadableBody => 'Vaše uložené rozloženie sa nepodarilo prečítať, preto sa namiesto neho zobrazuje predvolené usporiadanie. Pôvodné rozloženie sa neprepíše, kým sa nerozhodnete toto ponechať.';
	@override String get layoutUnreadableAction => 'Použiť toto rozloženie';
	@override String panelRenderFailed({required Object panel}) => 'Panel ${panel} sa nepodarilo zobraziť';
	@override String panelOverCharacters({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: poslal viac ako ${max} znakov';
	@override String panelOverElements({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: jeho grafika má viac ako ${max} prvkov';
	@override String panelOverDepth({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: jeho grafika je vnorená hlbšie ako ${max} úrovní';
	@override String panelNotArtwork({required Object panel}) => 'Panel ${panel} sa nepodarilo zobraziť: jeho grafika nie je samostatná';
	@override String panelOverLayers({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: jeho scéna má viac ako ${max} vrstiev';
	@override String panelOverControls({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: jeho scéna má viac ako ${max} ovládacích prvkov';
	@override String panelOverItems({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: časť jeho scény má viac ako ${max} položiek';
	@override String panelOverStringLength({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: reťazec scény je dlhší ako ${max} znakov';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: jeho rozloženie je vnorené hlbšie ako ${max} úrovní';
	@override String get panelRenderRetry => 'Skúsiť znova';
	@override String get panelActionFailed => 'Akcia panelu zlyhala. Skúste to znova.';
	@override late final _Translations$operation$layout$panels$sk panels = _Translations$operation$layout$panels$sk._(_root);
	@override String get htmlPanelUnsupported => 'Tento panel potrebuje webové zobrazenie, ktoré táto platforma neposkytuje';
	@override String get htmlPanelUnsupportedOnWeb => 'Tento panel potrebuje izolované prostredie, ktoré webová verzia nedokáže poskytnúť';
}

// Path: operation.export
class _Translations$operation$export$sk extends Translations$operation$export$en {
	_Translations$operation$export$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exporty prevádzky';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Exporty prevádzky: ${n} QSO',
		few: 'Exporty prevádzky: ${n} QSOs',
		other: 'Exporty prevádzky: ${n} QSOs',
	);
	@override String get logTitle => 'Exporty denníka';
	@override String get chaseTitle => 'Exporty lovu';
	@override String get filesTitle => 'Exporty súborov';
	@override String get cloudSync => 'Ham2K Cloud Sync';
	@override String get syncNow => 'Synchronizovať teraz';
	@override String get syncOff => 'Synchronizácia je vypnutá';
	@override String syncFailed({required Object error}) => 'Synchronizácia zlyhala: ${error}';
	@override String get syncNotRun => 'Synchronizácia neprebehla. Skontrolujte Ham2K Cloud Sync v Nastaveniach.';
	@override String get syncedOperation => 'Prevádzka je synchronizovaná';
	@override String get unsyncedOperation => 'Prevádzka má nesynchronizované zmeny';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} QSO v tejto prevádzke',
		few: '${n} QSOs v tejto prevádzke',
		other: '${n} QSOs v tejto prevádzke',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} QSO na export',
		few: '${n} QSOs na export',
		other: '${n} QSOs na export',
	);
	@override String get progressTitle => 'Exportovanie';
	@override String progressCount({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${done} z ${n} QSO',
		few: '${done} z ${n} QSOs',
		other: '${done} z ${n} QSOs',
	);
	@override String qsosSynced({required Object total}) => 'Všetky QSOs (${total}) sú synchronizované';
	@override String qsosPending({required Object pending, required Object total}) => '${pending} z ${total} QSOs čaká na synchronizáciu';
	@override String eventsSynced({required Object total}) => 'Synchronizované značky udalostí: ${total}';
	@override String eventsPending({required Object pending, required Object total}) => '${pending} z ${total} značiek udalostí čaká na synchronizáciu';
	@override String get loading => 'Načítavanie možností exportu…';
	@override String get noOptions => 'Nie sú k dispozícii žiadne formáty exportu (prostredie rozšírení sa ešte spúšťa?)';
	@override String get nothingLogged => 'Zatiaľ nie je čo exportovať — táto prevádzka nemá žiadne QSOs.';
	@override String get share => 'Zdieľať';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Uložiť ${n} súbor',
		few: 'Uložiť ${n} súbory',
		other: 'Uložiť ${n} súborov',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Zdieľať ${n} súbor',
		few: 'Zdieľať ${n} súbory',
		other: 'Zdieľať ${n} súborov',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Exportovať ${n} súbor',
		few: 'Exportovať ${n} súbory',
		other: 'Exportovať ${n} súborov',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Stiahnuť ${n} súbor',
		few: 'Stiahnuť ${n} súbory',
		other: 'Stiahnuť ${n} súborov',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Uložiť ${n} zlúčený súbor',
		few: 'Uložiť ${n} zlúčené súbory',
		other: 'Uložiť ${n} zlúčených súborov',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Uložiť ${n} súbor',
		few: 'Uložiť všetky ${n} súbory',
		other: 'Uložiť všetkých ${n} súborov',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Zdieľať ${n} zlúčený súbor',
		few: 'Zdieľať ${n} zlúčené súbory',
		other: 'Zdieľať ${n} zlúčených súborov',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Zdieľať ${n} súbor',
		few: 'Zdieľať všetky ${n} súbory',
		other: 'Zdieľať všetkých ${n} súborov',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Exportovať ${n} zlúčený súbor',
		few: 'Exportovať ${n} zlúčené súbory',
		other: 'Exportovať ${n} zlúčených súborov',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Exportovať ${n} súbor',
		few: 'Exportovať všetky ${n} súbory',
		other: 'Exportovať všetkých ${n} súborov',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Stiahnuť ${n} zlúčený súbor',
		few: 'Stiahnuť ${n} zlúčené súbory',
		other: 'Stiahnuť ${n} zlúčených súborov',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Stiahnuť ${n} súbor',
		few: 'Stiahnuť všetky ${n} súbory',
		other: 'Stiahnuť všetkých ${n} súborov',
	);
	@override String saveOne({required Object name}) => 'Uložiť ${name}';
	@override String shareOne({required Object name}) => 'Zdieľať ${name}';
	@override String exportOne({required Object name}) => 'Exportovať ${name}';
	@override String downloadOne({required Object name}) => 'Stiahnuť ${name}';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Uschovať ${n} súbor',
		few: 'Uschovať ${n} súbory',
		other: 'Uschovať ${n} súborov',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Uschovať ${n} zlúčený súbor',
		few: 'Uschovať ${n} zlúčené súbory',
		other: 'Uschovať ${n} zlúčených súborov',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Uschovať ${n} súbor',
		few: 'Uschovať všetky ${n} súbory',
		other: 'Uschovať všetkých ${n} súborov',
	);
	@override String get settingsButton => 'Nastavenia exportu';
	@override String get settingsTitle => 'Nastavenia exportu';
	@override late final _Translations$operation$export$compactFileNames$sk compactFileNames = _Translations$operation$export$compactFileNames$sk._(_root);
	@override late final _Translations$operation$export$includePrivateData$sk includePrivateData = _Translations$operation$export$includePrivateData$sk._(_root);
	@override String get resultTitle => 'Export dokončený';
	@override String get resultFailedTitle => 'Export zlyhal';
	@override String get resultPartialTitle => 'Export neúplný';
	@override String get replaceTitle => 'Nahradiť existujúce súbory?';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${names} už v tomto priečinku je. Nahradiť ho?',
		few: '${count} z týchto súborov už v tomto priečinku sú: ${names}. Nahradiť ich?',
		other: '${count} z týchto súborov už v tomto priečinku je: ${names}. Nahradiť ich?',
	);
	@override String get replaceConfirm => 'Nahradiť';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Tento súbor sa nepodarilo vytvoriť:',
		few: 'Tieto súbory sa nepodarilo vytvoriť:',
		other: 'Tieto súbory sa nepodarilo vytvoriť:',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Exportovaný ${n} súbor do ${path}',
		few: 'Exportované ${n} súbory do ${path}',
		other: 'Exportovaných ${n} súborov do ${path}',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Exportovaný ${n} súbor: ${path}',
		few: 'Exportované ${n} súbory: ${path}',
		other: 'Exportovaných ${n} súborov: ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Zdieľaný ${n} súbor',
		few: 'Zdieľané ${n} súbory',
		other: 'Zdieľaných ${n} súborov',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Stiahnutý ${n} súbor',
		few: 'Stiahnuté ${n} súbory',
		other: 'Stiahnutých ${n} súborov',
	);
	@override String exportFailed({required Object error}) => 'Export zlyhal: ${error}';
	@override late final _Translations$operation$export$stash$sk stash = _Translations$operation$export$stash$sk._(_root);
	@override late final _Translations$operation$export$push$sk push = _Translations$operation$export$push$sk._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$sk extends Translations$operation$spots$en {
	_Translations$operation$spots$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Vašim filtrom nezodpovedajú žiadne spoty';
	@override String get disabledNoLocal => 'Spoty sú pre túto prevádzku vypnuté, žiadne ručné záznamy';
	@override String get disabledLocalOff => 'Spoty sú pre túto prevádzku vypnuté, povoľte Lokálne spoty v Nastaveniach › Spotovanie';
	@override String error({required Object error}) => 'Nepodarilo sa načítať spoty: ${error}';
	@override String get unknownBand => 'Iné';
	@override String get auto => 'Automaticky';
	@override String autoValue({required Object value}) => 'Automatické (momentálne ${value})';
	@override String valueAuto({required Object value}) => '${value} (auto)';
	@override String get any => 'Akékoľvek';
	@override String get allBands => 'Všetky pásma';
	@override String get allModes => 'Všetky módy';
	@override String get phoneAndCw => 'Phone a CW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} spot',
		few: '${count} spoty',
		other: '${count} spotov',
	);
	@override String spotsCountFiltered({required Object count, required Object total}) => 'Zobrazuje sa ${count} z ${total} spotov';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Obnovením zobrazíte ${count} aktualizáciu',
		few: 'Obnovením zobrazíte ${count} aktualizácie',
		other: 'Obnovením zobrazíte ${count} aktualizácií',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} minút';
	@override String get callsOfNote => 'Poznámky k volacím znakom';
	@override String get yourSpots => 'Vaše spoty';
	@override String get picks => 'Výber asistentov';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} spot skrytý (${names})',
		few: '${count} spoty skryté (${names})',
		other: '${count} spotov skrytých (${names})',
	);
	@override String get showHidden => 'Zobraziť';
	@override String get hideHidden => 'Skryť';
	@override String get allSpots => 'Všetky spoty';
	@override late final _Translations$operation$spots$continents$sk continents = _Translations$operation$spots$continents$sk._(_root);
	@override late final _Translations$operation$spots$filters$sk filters = _Translations$operation$spots$filters$sk._(_root);
	@override String get unavailableTitle => 'Spoty nie sú k dispozícii';
	@override String unavailableText({required Object sources}) => 'Neodpovedalo: ${sources}.';
	@override String get failedTitle => 'Chyba zdroja spotov';
	@override String failedText({required Object sources}) => 'Chybu vrátilo: ${sources}.';
	@override String get slideLogIt => 'Zapísať';
	@override String get slideIgnore => 'Ignorovať';
	@override String get slideRestore => 'Obnoviť';
	@override late final _Translations$operation$spots$logConflict$sk logConflict = _Translations$operation$spots$logConflict$sk._(_root);
}

// Path: operation.import
class _Translations$operation$import$sk extends Translations$operation$import$en {
	_Translations$operation$import$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => 'Integrácie';
	@override String integrationSettingsButton({required Object title}) => 'Nastavenia ${title}';
	@override String get manageIntegrationExtensions => 'Spravovať rozšírenia integrácií…';
	@override String get importAdifAction => 'Importovať QSOs z ADIF';
	@override String get protocolStatusReceiving => 'Prijímajú sa údaje';
	@override String get protocolStatusNoData => 'V poslednom čase neprišli žiadne údaje';
	@override String protocolBindError({required Object error}) => 'Nepodarilo sa spustiť počúvanie: ${error}';
	@override String get protocolPortShared => 'Port používa iná aplikácia';
	@override String captureFailed({required Object error}) => 'Prichádzajúce QSOs sa nepodarilo uložiť, skúša sa to znova: ${error}';
	@override String listenFor({required Object program}) => 'Počúvať ${program}';
	@override String listenerOffer({required Object program}) => 'Nainštalujte jeho rozšírenie na zachytávanie QSOs, ktoré zapisuje ${program}';
	@override String get heardSectionTitle => 'Počúvanie QSOs';
	@override String get senderThisComputer => 'Tento počítač';
	@override String get senderNetwork => 'Sieť';
	@override String get senderNothingHeard => 'Zatiaľ nič';
	@override String senderComputer({required Object name, required Object address}) => '${name} (${address})';
	@override String get thisDeviceNoAddress => '(tento počítač nie je v žiadnej sieti)';
	@override String senderApps({required Object apps, required Object address}) => '${apps} na ${address}';
	@override String senderAppsThisComputer({required Object apps}) => '${apps} na tomto počítači';
	@override String senderAppsNetwork({required Object apps}) => '${apps} v sieti';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} QSO pridané',
		few: '${count} QSOs pridané',
		other: '${count} QSOs pridaných',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} QSO čaká',
		few: '${count} QSOs čakajú',
		other: '${count} QSOs čaká',
	);
	@override String get senderAddToOperation => 'Pridať do prevádzky';
	@override String get senderAddToChasing => 'Pridať do lovu';
	@override String get senderStopAdding => 'Prestať pridávať';
	@override String stationMismatch({required Object call}) => 'Zapísané ako ${call}, nie ako stanica tejto prevádzky';
	@override String stationMismatchChasing({required Object call}) => 'Zapísané ako ${call}, nie ako loviaca stanica';
	@override String get discardAction => 'Zahodiť';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} nové QSO z ${programs}',
		few: '${count} nové QSOs z ${programs}',
		other: '${count} nových QSOs z ${programs}',
	);
	@override String get gapDialogTitle => 'Zahrnúť staršie záznamy?';
	@override String gapDialogBody({required Object count}) => 'Ďalších ${count} QSOs bolo zachytených skôr, pred medzerou v údajoch. Zahrnúť aj tie?';
	@override String get gapDialogRecentOnly => 'Iba tie nedávne';
	@override String gapDialogIncludeAll({required Object count}) => 'Zahrnúť všetky (${count})';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$sk extends Translations$map$outlineIssue$en {
	_Translations$map$outlineIssue$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get link => 'Problémy?';
	@override String get title => 'Nahlásiť problém s obrysom';
	@override String get reference => 'Ktorý obrys';
	@override String get severity => 'Aké vážne to je?';
	@override String get minor => 'Drobnosť';
	@override String get major => 'Vážny problém';
	@override String get explanation => 'Čo je na ňom zlé?';
	@override String get explanationHint => 'Čo obrys zobrazuje nesprávne a kde';
	@override String get send => 'Odoslať';
	@override String get sending => 'Odosiela sa vaše hlásenie — ďakujeme';
	@override String get copy => 'Kopírovať hlásenie';
	@override String get notSent => 'Hlásenie sa nepodarilo odoslať';
	@override String get copied => 'Hlásenie skopírované';
	@override String get notCopied => 'Hlásenie sa nepodarilo skopírovať';
}

// Path: map.postcard
class _Translations$map$postcard$sk extends Translations$map$postcard$en {
	_Translations$map$postcard$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get button => 'Pohľadnica z prevádzky';
	@override String title({required Object title}) => 'Pohľadnica pre ${title}';
	@override String get portrait => 'Na výšku';
	@override String get landscape => 'Na šírku';
	@override String get square => 'Štvorec';
	@override String get save => 'Uložiť…';
	@override String get download => 'Stiahnuť';
	@override String get share => 'Zdieľať';
	@override String get copy => 'Kopírovať';
	@override String get copied => 'Skopírované do schránky';
	@override String saved({required Object path}) => 'Uložené do ${path}';
	@override String downloaded({required Object name}) => 'Stiahnuté: ${name}';
	@override String savedMany({required Object path, required Object count}) => 'Obrázky uložené do ${path}: ${count}';
	@override String savedFiles({required Object names}) => 'Uložené: ${names}';
	@override String savePartial({required Object error, required Object names}) => '${error} — ${names} už boli uložené';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${error} — prvá strana už bola uložená',
		few: '${error} — prvé ${count} strany už boli uložené',
		other: '${error} — prvých ${count} strán už bolo uložených',
	);
	@override String get saveToPhotos => 'Uložiť do Fotiek';
	@override String get saveToGallery => 'Uložiť do galérie';
	@override String get saveToFiles => 'Uložiť do Súborov…';
	@override String get savedToPhotos => 'Uložené do Fotiek';
	@override String savedManyToPhotos({required Object count}) => 'Obrázky uložené do Fotiek: ${count}';
	@override String get savedToGallery => 'Uložené do galérie';
	@override String savedManyToGallery({required Object count}) => 'Obrázky uložené do galérie: ${count}';
	@override String get photosDenied => 'Prístup k Fotkám je pre túto aplikáciu vypnutý — v Nastaveniach povoľte Iba pridávať fotky';
	@override String get photosRestricted => 'Pridávanie do Fotiek je v tomto zariadení obmedzené funkciou Čas pred obrazovkou alebo profilom zariadenia';
	@override String downloadedMany({required Object count}) => 'Sťahujú sa obrázky (${count}) — povoľte ich, ak sa prehliadač opýta';
	@override String get mapLeftOut => 'Mapa sa nenačítala, preto bola vynechaná';
	@override String withMapLeftOut({required Object outcome}) => '${outcome} — mapa sa nenačítala, preto bola vynechaná';
	@override String continued({required Object title}) => '${title} (pokračovanie)';
	@override String get previousPage => 'Predchádzajúca strana';
	@override String get nextPage => 'Ďalšia strana';
	@override String pageOf({required Object page, required Object count}) => 'Strana ${page} z ${count}';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} Q',
		few: '${count} Qs',
		other: '${count} Qs',
	);
	@override String get options => 'Možnosti pohľadnice';
	@override String get bandLegend => 'Zobraziť legendu pásiem';
	@override String get grayline => 'Zobraziť grayline';
	@override String get sectionsAndOrder => 'Sekcie súhrnu a poradie';
	@override String get sectionDays => 'Každý deň';
	@override String get reset => 'Resetovať';
	@override String failed({required Object error}) => 'Pohľadnicu sa nepodarilo vytvoriť: ${error}';
	@override String get mapNotReady => 'Mapa sa nestihla načítať. Skontrolujte pripojenie a skúste to znova.';
	@override String saveFailed({required Object error}) => 'Pohľadnicu sa nepodarilo uložiť: ${error}';
	@override String get copyFailed => 'Schránka obrázok neprijala. Skúste to znova.';
	@override String get shareFailed => 'Pohľadnicu sa nepodarilo zdieľať. Skúste to znova.';
	@override String get fileName => 'pohladnica';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$sk extends Translations$activitiesView$gpsOrReference$en {
	_Translations$activitiesView$gpsOrReference$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ktorú polohu máme použiť?';
	@override String body({required Object distance, required Object ref}) => 'Vaša GPS poloha je ${distance} od ${ref}';
	@override String refBody({required Object ref, required Object distance, required Object other}) => '${ref} je ${distance} od ${other}';
	@override String get gps => 'GPS poloha';
	@override String get currentGps => 'Aktuálna GPS poloha';
	@override String get liveGps => 'Priebežná GPS poloha';
	@override String liveGpsNow({required Object grid}) => 'Teraz ${grid} — aktualizuje sa každých 5 minút';
	@override String get liveGpsFailed => 'Priebežnú GPS polohu sa nepodarilo zmeniť';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$sk extends Translations$loggingControls$info$en {
	_Translations$loggingControls$info$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'Zatiaľ žiadne QSOs… poďme do éteru!';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSOs';
	@override String qsosInTime({required Object count, required Object time}) => '${count} za ${time}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/h';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} s prestávkami, ${active} aktívne)';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/deň';
	@override String sinceLast({required Object time}) => '${time} od posledného';
	@override String ratePer10({required Object rate}) => '${rate} Q/h pre posledných 10';
	@override String ratePer100({required Object rate}) => '${rate} Q/h pre posledných 100';
	@override String distanceTo({required Object distance}) => '${distance} do';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) do';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) do';
	@override String distanceAway({required Object distance}) => '${distance} ďaleko';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) ďaleko';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) ďaleko';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer}: ${notice}';
	@override String get noticeDupe => 'Duplikát!';
	@override String get noticeNewBand => 'Nové pásmo';
	@override String get noticeNewMode => 'Nový mód';
	@override String get noticeNewDXCC => 'Nové DXCC';
	@override String get noticeNewState => 'Nový štát';
	@override String get noticeNewProvince => 'Nová provincia';
	@override String get noticeNewDay => 'Nový deň';
	@override String get noticeNewRef => 'Nová referencia';
	@override String get noticeNewMult => 'Nový násobič';
	@override String get noticeNewZone => 'Nová zóna';
	@override String get noticeInvalidMode => 'Nesprávny mód';
	@override String get noticeInvalidBand => 'Nesprávne pásmo';
	@override String get noticeInvalidCategory => 'Nedá sa urobiť';
	@override String get noticeOverTime => 'Po čase';
	@override String get noticeWorkedBefore => 'Už urobené';
	@override String get noticeNewPark => 'Nový park';
	@override String get noticeNewSection => 'Nová sekcia';
	@override String get noticeBonusStation => 'Bonusová stanica!';
	@override String get noticeMissingExchange => 'Bez výmeny';
	@override String get noticeInvalidExchange => 'Chybná výmena';
	@override String get noticeUnknownEvent => 'Neznáma udalosť';
	@override String get noticeIncompleteCall => 'Neúplný volací znak — nebodované';
	@override String get noticeOurGrid => 'Nastavte náš lokátor';
	@override String get noticeRareCounty => 'Vzácny kraj!';
	@override String get noticeOurLocation => 'Nastavte náš kraj';
	@override String get noticeShortGrid => 'Lokátor je príliš krátky';
}

// Path: qsoList.find
class _Translations$qsoList$find$sk extends Translations$qsoList$find$en {
	_Translations$qsoList$find$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'Hľadať v denníku (${shortcut})';
	@override String get menuItemNoShortcut => 'Hľadať v denníku';
	@override String get hint => 'Číslo QSO alebo volací znak';
	@override String get noMatches => 'Žiadna zhoda';
	@override String get noOperationQsos => 'V tejto prevádzke nie sú žiadne QSOs';
	@override String get noPeriodQsos => 'V tomto období nie sú žiadne QSOs';
	@override String get outsideQsosOne => '1 QSO mimo tejto prevádzky';
	@override String outsideQsosOther({required Object count}) => '${count} QSOs mimo tejto prevádzky';
	@override String get pastQsosOne => '1 staršie QSO';
	@override String pastQsosOther({required Object count}) => 'Staršie QSOs: ${count}';
}

// Path: callInfo.history
class _Translations$callInfo$history$sk extends Translations$callInfo$history$en {
	_Translations$callInfo$history$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '${n} za posledných 7 dní';
	@override String today({required Object n}) => '${n} dnes';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} QSO',
		few: '${n} QSOs',
		other: '${n} QSOs',
	);
}

// Path: settings.theme
class _Translations$settings$theme$sk extends Translations$settings$theme$en {
	_Translations$settings$theme$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Režim témy';
	@override String get system => 'Podľa nastavení systému';
	@override String get light => 'Svetlý';
	@override String get dark => 'Tmavý';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$sk extends Translations$settings$themeDescription$en {
	_Translations$settings$themeDescription$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get system => 'Riadi sa nastaveniami systému';
	@override String get light => 'Vždy vo svetlom režime';
	@override String get dark => 'Vždy v tmavom režime';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$sk extends Translations$settings$fontScaleOpts$en {
	_Translations$settings$fontScaleOpts$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => 'Najmenšia--';
	@override String get smallestMinus => 'Najmenšia-';
	@override String get smallest => 'Najmenšia';
	@override String get smaller => 'Menšia';
	@override String get normal => 'Normálna';
	@override String get larger => 'Väčšia';
	@override String get largest => 'Najväčšia';
	@override String get largestPlus => 'Najväčšia+';
	@override String get largestPlusPlus => 'Najväčšia++';
}

// Path: settings.keepDeviceAwake
class _Translations$settings$keepDeviceAwake$sk extends Translations$settings$keepDeviceAwake$en {
	_Translations$settings$keepDeviceAwake$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Udržiavať zariadenie aktívne';
	@override String get descriptionOn => 'Zariadenie zostáva aktívne, kým ste v zobrazení logovania alebo prebieha synchronizácia';
	@override String get descriptionOff => 'Zariadenie sa uspáva ako zvyčajne';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$sk extends Translations$settings$layoutDensityOpts$en {
	_Translations$settings$layoutDensityOpts$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Automatická';
	@override String get densest => 'Najhustejšia';
	@override String get dense => 'Hustá';
	@override String get normal => 'Normálna';
	@override String get sparse => 'Riedka';
	@override String get sparsest => 'Najriedkejšia';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$sk extends Translations$settings$distanceUnitsOpts$en {
	_Translations$settings$distanceUnitsOpts$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'Kilometre';
	@override String get miles => 'Míle';
}

// Path: settings.logging
class _Translations$settings$logging$sk extends Translations$settings$logging$en {
	_Translations$settings$logging$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logovanie';
	@override late final _Translations$settings$logging$leftieMode$sk leftieMode = _Translations$settings$logging$leftieMode$sk._(_root);
	@override late final _Translations$settings$logging$countryFlags$sk countryFlags = _Translations$settings$logging$countryFlags$sk._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$sk countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$sk._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$sk suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$sk._(_root);
	@override late final _Translations$settings$logging$showBearing$sk showBearing = _Translations$settings$logging$showBearing$sk._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$sk showReverseBearing = _Translations$settings$logging$showReverseBearing$sk._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$sk swapLoggingFields = _Translations$settings$logging$swapLoggingFields$sk._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$sk swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$sk._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$sk trackOpStyle = _Translations$settings$logging$trackOpStyle$sk._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$sk trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$sk._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$sk alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$sk._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$sk autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$sk._(_root);
	@override late final _Translations$settings$logging$defaultReport$sk defaultReport = _Translations$settings$logging$defaultReport$sk._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$sk defaultReportCW = _Translations$settings$logging$defaultReportCW$sk._(_root);
	@override String invalidReport({required Object example}) => 'Neúplný report: zadajte ho číslicami, napríklad ${example}';
	@override late final _Translations$settings$logging$defaultReportFT8$sk defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$sk._(_root);
	@override late final _Translations$settings$logging$numbersRow$sk numbersRow = _Translations$settings$logging$numbersRow$sk._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$sk numbersRowExtra = _Translations$settings$logging$numbersRowExtra$sk._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$sk numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$sk._(_root);
	@override String get bands => 'Preferované pásma';
	@override String get modes => 'Preferované módy';
}

// Path: settings.catServer
class _Translations$settings$catServer$sk extends Translations$settings$catServer$en {
	_Translations$settings$catServer$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT server';
	@override String get description => 'Umožniť iným aplikáciám (WSJT-X, logovacie programy atď.) ovládať rádio cez Ham2K Power Logger.';
	@override String get protocol => 'Protokol';
	@override late final _Translations$settings$catServer$protocolOpts$sk protocolOpts = _Translations$settings$catServer$protocolOpts$sk._(_root);
	@override String get port => 'Port';
	@override String get openAccess => 'Otvorený prístup';
	@override String get openAccessOn => 'Pripojiť sa môže ľubovoľný počítač v lokálnej sieti.';
	@override String get openAccessOff => 'Pripojiť sa môžu iba aplikácie na tomto počítači.';
	@override String get allowTransmit => 'Povoliť aplikáciám vysielať';
	@override String allowTransmitOn({required Object minutes}) => 'Aplikácie môžu kľúčovať PTT rádia, najviac ${minutes} minút naraz.';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'Aplikácie na ľubovoľnom počítači v lokálnej sieti môžu kľúčovať PTT rádia, najviac ${minutes} minút naraz.';
	@override String get allowTransmitOff => 'Aplikácie nemôžu kľúčovať rádio. Použite VOX alebo ich vlastné nastavenie PTT.';
	@override String get allowTransmitUnsupported => 'Rádio hlavného VFO nemožno kľúčovať z Ham2K Power Logger, takže aplikácie cez neho nemôžu vysielať.';
	@override String get off => 'Vypnuté.';
	@override String starting({required Object protocol}) => '${protocol}, spúšťa sa…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol} na porte ${port}. Pripojení klienti: ${clients}.';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol} na porte ${port}, ale nie je pripojené žiadne rádio hlavného VFO.';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol} nemôže počúvať na porte ${port}: ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol} nemôže počúvať na porte ${port}: používa ho iný program, často samotný ${protocol}. Zatvorte tento program alebo vyberte iný port.';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol} nemôže počúvať na porte ${port}: tento počítač to nepovoľuje. Vyberte port nad 1024.';
	@override String stopped({required Object protocol, required Object port}) => '${protocol} prestal počúvať na porte ${port}. Skúša sa znova…';
}

// Path: settings.cluster
class _Translations$settings$cluster$sk extends Translations$settings$cluster$en {
	_Translations$settings$cluster$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'DX cluster';
	@override String get description => 'Server, na ktorý rozšírenia posielajú spoty a z ktorého ich čítajú, prihlásené volacím znakom operátora.';
	@override String get connect => 'Pripojiť sa k clustru';
	@override String get connectOn => 'Rozšírenia sa k clustru pripoja, keď to potrebujú';
	@override String get connectOff => 'K clustru sa nič nepripája';
	@override String get nodeFilters => 'Nastavovať filtre v clustri';
	@override String get nodeFiltersOn => 'Rozšírenia zužujú, čo vám cluster posiela, aj pre vaše ďalšie clusterové programy';
	@override String get nodeFiltersOff => 'Cluster posiela všetko, čo prepustia jeho filtre pre váš volací znak';
	@override String get console => 'Zobraziť konzolu';
	@override String get consoleDescription => 'Čo cluster posiela a miesto na zadávanie príkazov';
	@override String get consoleTitle => 'Konzola clustra';
	@override String get consoleConnect => 'Pripojiť';
	@override String get consoleDisconnect => 'Odpojiť';
	@override String get consoleCommand => 'Príkaz';
	@override String get consoleEmpty => 'Zatiaľ nič. Pripojte sa alebo počkajte, kým cluster použije nejaké rozšírenie.';
	@override String consoleRetry({required Object command}) => 'Posiela sa znova: ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => 'Neodoslané: ${command} (${reason})';
	@override String get server => 'Server clustra';
	@override String get selectServer => 'Vybrať server';
	@override String get serverOther => 'Iný';
	@override String serverOtherIncomplete({required Object node}) => 'Zatiaľ nie je zadaný hostiteľ, takže spoty idú na ${node}';
	@override String get customHost => 'Server';
	@override String get customPort => 'Port';
	@override String get password => 'Heslo';
	@override String get passwordDescription => 'Iba ak je potrebné';
	@override String passwordStored({required Object node}) => 'Heslo pre ${node} je uložené';
	@override String get scrollback => 'Uchovávané riadky';
	@override String scrollbackOpt({required Object count}) => '${count} riadkov';
	@override String get connection => 'Pripojenie';
	@override String get statusIdle => 'Nepripojené. Pripojí sa, keď to rozšírenie potrebuje. Ťuknutím otestujete.';
	@override String statusConnecting({required Object node}) => 'Pripája sa k ${node}…';
	@override String statusConnected({required Object node, required Object call}) => 'Pripojené k ${node} ako ${call}.';
	@override String statusFailed({required Object node, required Object reason}) => 'Nepodarilo sa pripojiť k ${node}: ${reason}';
	@override String get statusUnsupported => 'Vo webovej verzii nie je k dispozícii.';
	@override String get statusOff => 'Vypnuté. Ak chcete cluster používať, zapnite „Pripojiť sa k clustru“.';
	@override late final _Translations$settings$cluster$errors$sk errors = _Translations$settings$cluster$errors$sk._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$sk extends Translations$settings$spotting$en {
	_Translations$settings$spotting$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotovanie';
	@override String get respotInterval => 'Auto re-spot každých';
	@override String minutes({required Object minutes}) => '${minutes} min';
	@override String get autoRespotByDefault => 'Auto re-spot predvolene';
	@override String get autoRespotByDefaultOn => 'Auto re-spot sa zapína po odoslaní každého spotu';
	@override String get autoRespotByDefaultOff => 'Auto re-spot sa zapína iba ručne';
	@override String get pulseBeforeRespot => 'Pulzovať pred každým auto re-spotom';
	@override String pulseBeforeRespotOn({required Object seconds}) => 'Štítok Spotovanie pulzuje namodro počas ${seconds} s pred každým re-spotom';
	@override String get pulseBeforeRespotOff => 'Pred auto re-spotom nič nepulzuje';
	@override String get localSpots => 'Povoliť lokálne spoty';
	@override String get localSpotsDescription => 'Volacie znaky, ktoré počujete, sa ukladajú do zoznamu spotov';
	@override String get destinations => 'Ciele';
	@override String get destinationAll => 'Všetky spoty';
	@override String get destinationQrvQrt => 'Iba QRV a QRT';
	@override String get destinationExceptAuto => 'Všetky okrem auto re-spotov';
	@override String get destinationNone => 'Neodosielať spoty';
}

// Path: settings.radio
class _Translations$settings$radio$sk extends Translations$settings$radio$en {
	_Translations$settings$radio$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT ovládanie';
	@override String get loggingAndCat => 'Logovanie a CAT';
	@override String get tuningSection => 'Ladenie';
	@override String get keyerSection => 'Kľúčovač';
	@override String get servicesSection => 'Služby';
	@override String get stationConfigurationSection => 'Konfigurácia stanice';
	@override String get moreSettings => 'Ďalšie nastavenia konfigurácie stanice';
	@override late final _Translations$settings$radio$units$sk units = _Translations$settings$radio$units$sk._(_root);
	@override late final _Translations$settings$radio$pttKey$sk pttKey = _Translations$settings$radio$pttKey$sk._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$sk smartVfoSnap = _Translations$settings$radio$smartVfoSnap$sk._(_root);
	@override late final _Translations$settings$radio$snapDebounce$sk snapDebounce = _Translations$settings$radio$snapDebounce$sk._(_root);
	@override late final _Translations$settings$radio$snapLongMove$sk snapLongMove = _Translations$settings$radio$snapLongMove$sk._(_root);
	@override late final _Translations$settings$radio$snapMinMove$sk snapMinMove = _Translations$settings$radio$snapMinMove$sk._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$sk snapMinSpeed = _Translations$settings$radio$snapMinSpeed$sk._(_root);
	@override late final _Translations$settings$radio$enterSends$sk enterSends = _Translations$settings$radio$enterSends$sk._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$sk keyerSpeed = _Translations$settings$radio$keyerSpeed$sk._(_root);
	@override late final _Translations$settings$radio$cwMessages$sk cwMessages = _Translations$settings$radio$cwMessages$sk._(_root);
	@override late final _Translations$settings$radio$keyerControl$sk keyerControl = _Translations$settings$radio$keyerControl$sk._(_root);
	@override late final _Translations$settings$radio$voiceMessages$sk voiceMessages = _Translations$settings$radio$voiceMessages$sk._(_root);
	@override late final _Translations$settings$radio$voiceWords$sk voiceWords = _Translations$settings$radio$voiceWords$sk._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$sk avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$sk._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$sk zeroBeatRange = _Translations$settings$radio$zeroBeatRange$sk._(_root);
}

// Path: settings.help
class _Translations$settings$help$sk extends Translations$settings$help$en {
	_Translations$settings$help$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pomoc a zdroje';
	@override String get description => 'Komunita a podpora';
	@override String get forums => 'Fóra Ham2K';
	@override String get forumsDescription => 'Nájdite pomoc, dajte spätnú väzbu, diskutujte o nápadoch…';
	@override String get chat => 'Ham2K Chat';
	@override String get chatDescription => 'Discord server pre našu online komunitu';
	@override String get youtube => 'Ham2K YouTube';
	@override String get youtubeDescription => 'Videá a živé vysielania';
	@override String get instagram => 'Ham2K Instagram';
	@override String get instagramDescription => 'Pretože nikdy nemôžete mať príliš veľa fotiek…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => 'Sledujte nás pre novinky a aktualizácie';
	@override String get contact => 'Kontaktujte nás';
	@override String get contactDescription => 'help@ham2k.com — ale najprv skúste Fóra alebo Chat!';
}

// Path: settings.exports
class _Translations$settings$exports$sk extends Translations$settings$exports$en {
	_Translations$settings$exports$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exporty a importy';
	@override String get fileOptions => 'Možnosti exportu súborov';
	@override String get services => 'Služby';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}: ${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$sk extends Translations$settings$assistants$en {
	_Translations$settings$assistants$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Asistenti';
	@override String get on => 'Sleduje, kým je otvorená prevádzka';
	@override String get off => 'Vypnuté';
	@override String get connectedApps => 'Pripojené aplikácie';
	@override String get connectedAppsHint => 'Agentové aplikácie v tomto počítači, napríklad Claude alebo Gemini, sa môžu s vaším súhlasom pripojiť k Ham2K Power Logger cez príkaz halo-mcp.';
	@override String get setupCommand => 'Príkaz halo-mcp';
	@override String get setupClaudeCode => 'Pridať do Claude Code';
	@override String get setupOtherApps => 'Pridať do inej agentovej aplikácie';
	@override String get setupOtherAppsDescription => 'Skopíruje položku mcpServers, ktorú čítajú Claude Desktop, Cursor, Gemini CLI a ďalšie';
	@override String get setupCopied => 'Skopírované do schránky';
	@override String get setupNoCommand => 'Tento build Ham2K Power Logger neobsahuje príkaz halo-mcp.';
	@override String get setupMoveApp => 'Ham2K Power Logger je spustený z dočasného umiestnenia. Ak chcete nastaviť agentovú aplikáciu, presuňte ho do priečinka Aplikácie a otvorte ho odtiaľ.';
	@override String connectedAppsPortInUse({required Object port}) => 'Port ${port} používa iný program alebo ho rezervuje systém, takže agentové aplikácie sa nemôžu pripojiť.';
	@override String connectedAppsCannotListen({required Object port}) => 'Ham2K Power Logger nemôže počúvať na porte ${port}, takže agentové aplikácie sa nemôžu pripojiť. Stále to skúša.';
	@override String get appWatch => 'Iba sledovať';
	@override String get appChange => 'Sledovať a robiť zmeny';
	@override String get appRemove => 'Odstrániť';
	@override String appConnected({required Object access}) => '${access} · práve pripojená';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}, spustené cez ${launcher}';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$sk extends Translations$settings$agentLink$en {
	_Translations$settings$agentLink$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => 'Povoliť aplikáciu ${name}?';
	@override String body({required Object name}) => '${name} žiada o prístup k Ham2K Power Logger.';
	@override String bodyLauncher({required Object name, required Object launcher}) => '${name}, spustené cez ${launcher}, žiada o prístup k Ham2K Power Logger.';
	@override String get watch => 'Sledovať';
	@override String get watchDetail => 'Čítať vaše prevádzky a ich QSOs, spoty, rádio a vaše vybavenie, sledovať, čo robíte pri logovaní, a zobrazovať správy.';
	@override String get change => 'Robiť zmeny';
	@override String get changeDetail => 'Vypĺňať QSO, označovať spoty, ovládať rádio a vybavenie a meniť nastavenia a rozloženia.';
	@override String stoppedWaiting({required Object name}) => '${name} prestalo čakať. Ak ho povolíte, získa prístup pri ďalšom pripojení.';
	@override String get warning => 'Povoľte iba aplikáciu, ktorú ste sami spustili. Názov uvádza samotná aplikácia a to, čo smie robiť, môžete zmeniť alebo odobrať v Nastaveniach v časti Pripojené aplikácie.';
	@override String get deny => 'Nepovoliť';
	@override String get allow => 'Povoliť';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$sk extends Translations$settings$extensionSections$en {
	_Translations$settings$extensionSections$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get activities => 'Aktivity';
	@override String get hunting => 'Lov';
	@override String get contests => 'Súťaže';
	@override String get lookups => 'Vyhľadávanie';
	@override String get dashboard => 'Prehľad';
}

// Path: settings.map
class _Translations$settings$map$sk extends Translations$settings$map$en {
	_Translations$settings$map$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapy';
	@override late final _Translations$settings$map$style$sk style = _Translations$settings$map$style$sk._(_root);
	@override late final _Translations$settings$map$showCallsigns$sk showCallsigns = _Translations$settings$map$showCallsigns$sk._(_root);
	@override late final _Translations$settings$map$showGrayline$sk showGrayline = _Translations$settings$map$showGrayline$sk._(_root);
	@override late final _Translations$settings$map$movement$sk movement = _Translations$settings$map$movement$sk._(_root);
	@override late final _Translations$settings$map$framing$sk framing = _Translations$settings$map$framing$sk._(_root);
	@override late final _Translations$settings$map$styleOpts$sk styleOpts = _Translations$settings$map$styleOpts$sk._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$sk extends Translations$settings$integrations$en {
	_Translations$settings$integrations$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Integrácie';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$sk extends Translations$settings$linkSenders$en {
	_Translations$settings$linkSenders$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Odkazy z iných aplikácií';
	@override String get unknownSender => 'Všetky ostatné aplikácie';
	@override String get allowed => 'Povolené';
	@override String get denied => 'Zamietnuté';
	@override String get remove => 'Odstrániť';
}

// Path: settings.privacy
class _Translations$settings$privacy$sk extends Translations$settings$privacy$en {
	_Translations$settings$privacy$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Súkromie';
	@override late final _Translations$settings$privacy$shareAppData$sk shareAppData = _Translations$settings$privacy$shareAppData$sk._(_root);
	@override late final _Translations$settings$privacy$shareOpData$sk shareOpData = _Translations$settings$privacy$shareOpData$sk._(_root);
	@override String get privacyPolicy => 'Zásady ochrany osobných údajov';
	@override String get termsOfService => 'Podmienky služby';
}

// Path: settings.sync
class _Translations$settings$sync$sk extends Translations$settings$sync$en {
	_Translations$settings$sync$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Synchronizácia v cloude';
	@override String get moreSettings => 'Ďalšie nastavenia synchronizácie';
	@override String get enable => 'Povoliť synchronizáciu';
	@override String get deviceKey => 'Kľúč zariadenia';
}

// Path: settings.peers
class _Translations$settings$peers$sk extends Translations$settings$peers$en {
	_Translations$settings$peers$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Iné zariadenia';
	@override String get enable => 'Pripojiť sa k iným zariadeniam';
	@override String get enableDescription => 'Povoliť zdieľanie prevádzok, logovania, CAT a GPS s inými zariadeniami cez lokálnu sieť';
	@override String get bleEnable => 'Pripojiť sa cez Bluetooth';
	@override String get bleDescription => 'Použiť Bluetooth LE na pripojenie, aj keď nie je k dispozícii lokálna sieť';
	@override String get thisDevice => 'Toto zariadenie';
	@override String get deviceName => 'Názov';
	@override String get deviceNameHint => 'Ako toto zariadenie vidia iné zariadenia';
	@override String get pairedDevices => 'Prepojené zariadenia';
	@override String get noPairedDevices => 'Zatiaľ žiadne prepojené zariadenia. Ak ich chcete prepojiť, zapnite túto funkciu na inom zariadení v tejto sieti.';
	@override String deviceListProblem({required Object error}) => 'Nepodarilo sa načítať prepojené zariadenia: ${error}';
	@override String get nearby => 'V blízkosti';
	@override String get connected => 'Pripojené';
	@override String get viaBluetooth => 'cez Bluetooth';
	@override String get connecting => 'Pripája sa…';
	@override String get syncing => 'Synchronizuje sa…';
	@override String get waitingForThem => 'Čaká sa na druhé zariadenie';
	@override String get notConnected => 'Nepripojené';
	@override String get wantsToPair => 'chce zdieľať túto prevádzku';
	@override String get allow => 'Povoliť';
	@override String get link => 'Prepojiť';
	@override String get reject => 'Odmietnuť';
	@override String get forget => 'Zabudnúť';
	@override String forgetTitle({required Object name}) => 'Zabudnúť zariadenie ${name}?';
	@override String get forgetBody => 'Prestane sa synchronizovať s týmto zariadením. Neskôr ho môžete znova povoliť a už zapísané spojenia zostanú zachované.';
	@override String pairTitle({required Object name}) => 'Prepojiť so zariadením ${name}';
	@override String get pairBody => 'Toto zariadenie je vo vašej lokálnej sieti a chce sa pripojiť.';
	@override String get pairBodyBle => 'Toto zariadenie je v blízkosti a chce sa pripojiť cez Bluetooth LE.';
	@override String get pairIdLabel => 'ID zariadenia';
	@override String get pairWarning => 'Prepájajte iba so zariadeniami, ktoré poznáte. Žiadosť môže poslať ľubovoľné zariadenie v tejto sieti.';
	@override String get pairWarningBle => 'Prepájajte iba so zariadeniami, ktoré poznáte. Žiadosť môže poslať ľubovoľné zariadenie v blízkosti.';
	@override String problem({required Object error}) => 'Lokálna sieť je nedostupná: ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth: ${error}';
	@override String statusConnected({required Object device}) => 'Pripojené k ${device}';
	@override String statusLost({required Object device}) => 'Stratené pripojenie k ${device}';
	@override String statusLeft({required Object device}) => '${device} sa odpojilo';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '1 spojenie zo zariadenia ${device} sa tu nepodarilo uložiť. Bolo preskočené, aby sa zvyšok denníka mohol synchronizovať.',
		few: '${formatted} spojenia zo zariadenia ${device} sa tu nepodarilo uložiť. Boli preskočené, aby sa zvyšok denníka mohol synchronizovať.',
		other: '${formatted} spojení zo zariadenia ${device} sa tu nepodarilo uložiť. Boli preskočené, aby sa zvyšok denníka mohol synchronizovať.',
	);
	@override String statusPerma({required Object connected, required Object linked}) => 'Iné zariadenia: pripojené ${connected} z ${linked}';
	@override String get screenEnable => 'Zdieľať obrazovky a okná';
	@override String get screenDescription => 'Povoliť iným zariadeniam zobrazovať obrazovky alebo okná z tohto počítača';
	@override String get screenSources => 'Obrazovky a okná';
	@override String get screenRefresh => 'Obnoviť zoznam';
	@override String get screenUnsupportedPlatform => 'Toto zariadenie nemôže zdieľať svoju obrazovku. macOS to dokáže; každé zariadenie môže zobraziť obrazovku zdieľanú iným.';
	@override String get screenUnsupportedVersion => 'Zdieľanie obrazovky vyžaduje macOS 12.3 alebo novší. Toto zariadenie môže stále zobraziť obrazovku zdieľanú iným.';
	@override String get screenNeedsPermission => 'macOS potrebuje vaše povolenie na nahrávanie obrazovky, aby ju táto aplikácia mohla zdieľať.';
	@override String get screenGrantPermission => 'Požiadať o povolenie';
	@override String get screenRelaunchAfterGranting => 'Povoľte to v Systémových nastaveniach v časti Súkromie a bezpečnosť → Nahrávanie obrazovky, potom túto aplikáciu ukončite a znova otvorte — macOS informuje aplikáciu o zmene až pri jej ďalšom spustení.';
	@override String screenProblem({required Object error}) => 'Zdieľanie obrazovky: ${error}';
	@override String get screenChooseTitle => 'Vyberte, čo zdieľať';
	@override String get screenChooseButton => 'Vybrať, čo zdieľať…';
	@override String get screenTabScreens => 'Obrazovky';
	@override String get screenTabApps => 'Aplikácie';
	@override String get screenTabWindows => 'Okná';
	@override String get screenTabEmpty => 'Nič také sa nenašlo.';
	@override String get screenSharedSummaryNone => 'Zatiaľ nič nie je vybrané.';
	@override String get screenThisDevice => 'Toto zariadenie';
	@override String screenSharedTo({required Object devices}) => 'Zobrazuje sa na ${devices}';
	@override String get screenSharedToNobody => 'Nezobrazuje sa';
	@override String screenStopSharing({required Object name}) => 'Prestať zdieľať ${name}';
}

// Path: settings.supporter
class _Translations$settings$supporter$sk extends Translations$settings$supporter$en {
	_Translations$settings$supporter$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} je podporovateľom Ham2K';
	@override String couldBeSupporter({required Object call}) => '${call} by mohol byť podporovateľom Ham2K';
	@override String get contribute => 'Prispieť';
	@override String badge({required Object year}) => 'Odznak podporovateľa ${year}';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$sk extends Translations$settings$syncPanel$en {
	_Translations$settings$syncPanel$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'Predplatné';
	@override String get subscribe => 'Predplatiť';
	@override String get subscribeDescription => 'Bezplatný plán synchronizuje vašich posledných 7 dní medzi dvoma zariadeniami obmedzenou rýchlosťou. Predplatné synchronizuje všetky vaše prevádzky na všetkých vašich zariadeniach plnou rýchlosťou.';
	@override String get subscribed => 'Predplatené';
	@override String get subscribedDescription => 'Ďakujeme za predplatné! Všetko sa synchronizuje plnou rýchlosťou medzi všetkými vašimi zariadeniami. Ťuknite pre správu.';
	@override String get purchasePending => 'Dokončite nákup v prehliadači. Keď bude hotový, zobrazí sa tu.';
	@override String subscriptionRefused({required Object error}) => 'Synchronizačný server neprijal predplatné: ${error}';
	@override String get purchaseUnavailable => 'Nákupy sa pripisujú vášmu účtu synchronizácie a ten nebol dostupný. Skúste to znova, keď budete online.';
	@override String get manageUnavailable => 'Stránku na správu vášho predplatného sa teraz nedá otvoriť. Predplatné kúpené v telefóne sa spravuje v obchode s aplikáciami daného telefónu.';
	@override String get configuration => 'Konfigurácia synchronizácie';
	@override String get enableTitle => 'Synchronizovať s Ham2K Log Filer';
	@override String get enabledDescription => 'Váš denník sa zálohuje a synchronizuje medzi zariadeniami';
	@override String get disabledDescription => 'Vypnuté — zostáva iba na tomto zariadení';
	@override String get syncing => 'Synchronizácia';
	@override String get account => 'Účet';
	@override String get refresh => 'Obnoviť';
	@override String get switchAccounts => 'Zmeniť účet';
	@override String get switchAccountsDescription => 'Prepojiť toto zariadenie s iným účtom pomocou QR kódu alebo e-mailu';
	@override String get connectionRequests => 'Žiadosti o pripojenie';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Jedno zariadenie čaká na pripojenie k tomuto účtu',
		few: '${n} zariadenia čakajú na pripojenie k tomuto účtu',
		other: '${n} zariadení čaká na pripojenie k tomuto účtu',
	);
	@override String get accountEmailTitle => 'E-mail účtu';
	@override String accountEmailSent({required Object email}) => 'Potvrdenie bolo odoslané na ${email}. Zmenu dokončíte otvorením odkazu v ňom.';
	@override String get resendConfirmation => 'Znova odoslať potvrdzovací e-mail';
	@override String resendConfirmationDescription({required Object email}) => 'Čaká sa na ${email}';
	@override String accountEmailResent({required Object email}) => 'Znova odoslané na ${email}.';
	@override String get deviceLinked => 'Zariadenie je teraz prepojené s týmto účtom.';
	@override String get checking => 'Kontroluje sa…';
	@override String get notLinked => 'Zatiaľ neprepojené';
	@override String linkedAccount({required Object account, required Object id}) => '${account} (#${id})';
	@override String get replaceDialogTitle => 'Nahradiť miestne dáta?';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} prevádzka',
		few: '${n} prevádzky',
		other: '${n} prevádzok',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} QSO',
		few: '${n} QSOs',
		other: '${n} QSOs',
	);
	@override String get counts => 'Synchronizované údaje';
	@override String countsLocal({required Object qsos, required Object operations}) => 'Toto zariadenie: ${qsos} · ${operations}';
	@override String countsPending({required Object items}) => 'Čaká na nahratie: ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'Toto zariadenie: kontroluje sa…';
	@override String get countsServerChecking => 'Server: kontroluje sa…';
	@override String get countsServerUnavailable => 'Server: nedostupný';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'Týmto sa zálohuje a z tohto zariadenia vymaže ${operations} a ${qsos} a namiesto nich sa stiahnu údaje účtu. Záloha zostane v databáze tohto zariadenia.';
	@override String get replace => 'Nahradiť';
	@override String get pendingBannerTitle => 'Zistený nový účet Ham2K Log Filer';
	@override String get pendingBannerBody => 'Ponechajte existujúce prevádzky a QSOs tohto zariadenia a zlúčte ich s účtom, alebo ich nahraďte údajmi účtu (záloha v oboch prípadoch zostane na tomto zariadení).';
	@override String get combine => 'Kombinovať';
	@override String get authIssueTitle => 'Synchronizácia sa nemôže pripojiť';
	@override String get authIssueText => 'Ham2K Log Filer stále odmieta toto zariadenie. Skontrolujte svoj volací znak v nastaveniach synchronizácie.';
	@override String stuckTitle({required Object time}) => 'Denník nie je zálohovaný od ${time}';
	@override String get stuckText => 'Synchronizácia opakovane zlyháva. Čo zapíšete, zostáva na tomto zariadení, kým sa synchronizácia nepodarí.';
	@override String get openSettings => 'Otvoriť nastavenia synchronizácie';
}

// Path: settings.accounts
class _Translations$settings$accounts$sk extends Translations$settings$accounts$en {
	_Translations$settings$accounts$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Účty, služby a zdroje údajov';
	@override String get none => 'Žiadne aktívne rozšírenia s účtami';
	@override String get notConfigured => 'Nenakonfigurované';
	@override String get connected => 'Pripojené';
	@override String get cancelLogin => 'Zrušiť prihlásenie';
	@override String get openInBrowser => 'Otvoriť v prehliadači';
	@override String loggedInAs({required Object identity}) => 'Prihlásené ako ${identity}';
	@override String get pressSaveToKeep => 'Stlačte Uložiť, aby tento účet zostal pripojený.';
	@override String connectedTo({required Object label}) => 'Pripojené k ${label}';
	@override String get connect => 'Pripojiť';
	@override String signsInAt({required Object host, required Object extension}) => 'Prihlasuje sa na ${host} pre ${extension}';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'Toto prihlásenie je registrované pre ${owner}, takže ho ${extension} nemôže použiť';
	@override String oauthAnsweredByAnother({required Object extension}) => 'Na prihlásenie pre ${extension} odpovedala iná služba, preto bolo zastavené';
	@override String get disconnect => 'Odpojiť';
	@override String get connectedAs => 'Pripojené ako';
	@override String get test => 'Test';
	@override String get chooseFile => 'Vybrať súbor…';
	@override String get removeFile => 'Odstrániť';
	@override String get noFileChosen => 'Nie je vybraný žiadny súbor';
	@override String get fileChosen => 'Súbor vybraný';
	@override String fileTooLarge({required Object name, required Object size}) => '${name} je príliš veľký: tento účet prijme súbor s veľkosťou najviac ${size} KB';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name} je príliš veľký: tento účet prijme súbor s veľkosťou najviac ${size} bajtov';
	@override String fileUnreadable({required Object error}) => 'Nepodarilo sa prečítať tento súbor: ${error}';
	@override String fileEmpty({required Object name}) => '${name} je prázdny';
	@override String get certificatePassword => 'Heslo k tomuto súboru certifikátu';
	@override String certificateWrongPassword({required Object name}) => 'Toto heslo neotvorí ${name}';
	@override String certificateNoKey({required Object name}) => '${name} neobsahuje súkromný kľúč, takže ním nemožno podpisovať. Uložte certifikát znova, aj s jeho kľúčom';
	@override String certificateNotPkcs12({required Object name}) => '${name} nie je súbor certifikátu (.p12)';
	@override String certificateUnsupported({required Object name}) => '${name} obsahuje certifikát, ktorým táto aplikácia nedokáže podpisovať';
	@override String certificateNotOnDevice({required Object name}) => 'Toto zariadenie nemá kľúč pre ${name}. Ak chcete podpisovať odtiaľto, vyberte súbor znova';
	@override String saveFailed({required Object error}) => 'Uloženie zlyhalo: ${error}';
	@override String loginFailed({required Object error}) => 'Prihlásenie zlyhalo: ${error}';
	@override String get lookupFailed => 'Účty momentálne nie sú dostupné — skúste to o chvíľu znova';
	@override String get browserLoginTitle => 'Dokončite prihlásenie vo webovom prehliadači';
	@override String get relayLoginWaiting => 'Čaká sa, kým dokončíte prihlásenie — potom sa bude automaticky pokračovať.';
	@override String get loginNoResponse => 'Prihlásenie zatiaľ tomuto zariadeniu neodpovedalo. Ak ste ho už v prehliadači dokončili, zrušte ho a skúste sa pripojiť znova.';
	@override String get relayLoginNotOpened => 'Ham2K Power Logger nedokázal automaticky otvoriť váš prehliadač. Prihlasovaciu stránku otvorte sami tlačidlom nižšie.';
	@override String get relayLoginUnavailable => 'Nepodarilo sa pripojiť k synchronizačnému serveru potrebnému na dokončenie prihlásenia. Skontrolujte pripojenie a skúste to znova.';
	@override String get loginIncompleteResponse => 'Tento pokus o prihlásenie sa správne nedokončil. Skúste sa pripojiť znova.';
	@override String tokenExchangeFailed({required Object status}) => 'prihlasovacia služba odmietla vymeniť kód (HTTP ${status})';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'prihlasovacia služba odmietla vymeniť kód (HTTP ${status}: ${code})';
	@override String get tokenReplyUnreadable => 'prihlasovacia služba odpovedala bez tokenov';
	@override String get noKeyringTitle => 'Prihlásenia k účtom sa nedajú uložiť';
	@override String get noKeyringText => 'Ham2K Power Logger nemá prístup k službe kľúčenky na tomto počítači, takže prihlásenia k účtom sa nedajú uložiť ani načítať — pripojenie účtu zlyhá, kým sa to nevyrieši. Nainštalujte a spustite **gnome-keyring**, **KWallet** alebo **KeePassXC**, alebo odomknite kľúčenku, ktorú už máte, a potom aplikáciu reštartujte. Logovanie, exporty a súbory s údajmi nie sú ovplyvnené; synchronizácia denníka zostane počas tejto doby vypnutá.';
	@override String get noKeyringInline => 'Prihlásenia sa nedajú uložiť: kľúčenka tohto počítača je nedostupná. Nainštalujte a spustite gnome-keyring, KWallet alebo KeePassXC, alebo odomknite tú, ktorú máte.';
	@override String get noSecureStorageInline => 'Prihlásenia sa nedajú uložiť: zabezpečené úložisko tohto počítača je nedostupné.';
}

// Path: settings.station
class _Translations$settings$station$sk extends Translations$settings$station$en {
	_Translations$settings$station$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Konfigurácia stanice a CAT ovládanie';
	@override String get none => 'Nie je nakonfigurované žiadne vybavenie';
	@override String get add => 'Pridať';
	@override String get addTitle => 'Pridať vybavenie';
	@override String get searchHint => 'Hľadať vybavenie';
	@override String get noMatches => 'Žiadne zodpovedajúce vybavenie';
	@override String get detectedEquipment => 'Zistené vybavenie';
	@override String discoveryUnavailable({required Object error}) => 'Nemožno vyhľadávať rádiá: ${error}';
	@override String get edit => 'Upraviť vybavenie';
	@override String get name => 'Názov';
	@override String get nameDescription => 'Ako ho nazývate — „Ľavé rádio“. Nepovinné.';
	@override String get transport => 'Pripojenie';
	@override String get transportOther => 'Iné…';
	@override String get speExpertNotes => '- **Najskôr zatvorte program Term od SPE.** Port koncového stupňa obsluhuje naraz iba jeden program a jeho porty USB a RS-232 sa nedajú používať súčasne.\n- **Tlačidlo Zapnúť drží koncový stupeň zapnutý.** Nastaví linku DTR portu do vysokej úrovne a drží ju tam, ako to robí vlastný program SPE, a tento koncový stupeň si to pamätá, takže ju každé pripojenie nastaví znova. Kým je vo vysokej úrovni, vlastný vypínač koncového stupňa ho nedokáže vypnúť. Tlačidlo Vypnúť ju vráti do nízkej úrovne a koncový stupeň vypne. Vypnúť ho môže aj ukončenie aplikácie alebo odpojenie kábla.\n- **Koncový stupeň si pásmo vyberá sám** podľa CAT alebo pásmových údajov rádia, rovnako ako bez aplikácie. Tlačidlá Pásmo dole a Pásmo hore ho iba ručne prepínajú o krok.';
	@override String get serialTcpNotes => 'Sieťový sériový most (ser2net, sériový server zariadení, socat) sprístupní sériový port vybavenia cez TCP socket a aplikácia s ním cez most komunikuje ako cez kábel. Zadajte adresu a port mostu, nie vybavenia.\n\n- **Iba režim raw.** Most v režime telnet alebo RFC 2217 pridáva do toku vlastné bajty, ktoré vybavenie číta ako nezmysly. V ser2net nastavte akceptor pripojenia na čisté `tcp`, bez `telnet`.\n- **Rýchlosť nastavuje most** a musí zodpovedať vlastnej rýchlosti vybavenia, rovnako ako pri kábli. V Pokročilých nastaveniach nastavte Rýchlosť na rovnakú hodnotu, aby sa aplikácia prispôsobila tomuto vedeniu. Linku, ktorú vybavenie potrebuje držať, napríklad RTS pri Kenwoode alebo DTR pri koncovom stupni SPE, musí držať aj most: aplikácia ju nedokáže ovládať.\n- **Naraz iba jeden klient.** Väčšina mostov prijme na port iba jedno pripojenie a každé ďalšie okamžite ukončí. Pripojenie potom zlyhá s dôvodom od mostu, alebo, ak ho most neuvedie, oznámi, že port môže používať niečo iné, napríklad logovací program, WSJT-X alebo rigctld na stanici.\n- **Aplikácia po pripojení počká pol sekundy**, kým niečo odošle, zatiaľ čo most otvára sériový port: most zahodí všetko, čo príde skôr.';
	@override String get serialTcpBaudRateDescription => 'Rýchlosť, ktorou most prevádzkuje sériový port rádia: CAT rýchlosť rádia. Určuje ju nastavenie samotného mostu; toto aplikácii hovorí, aké rýchle je toto vedenie.';
	@override String get moreBand => 'Viac';
	@override String get host => 'Adresa';
	@override String get hostDescription => 'Názov hostiteľa alebo IP adresa rádia vo vašej sieti.';
	@override String get port => 'Port';
	@override String get hostRequired => 'Adresa je povinná';
	@override String get portInvalid => 'Port musí byť od 1 do 65535';
	@override String get listenPort => 'Počúvať na porte';
	@override String get listenPortDescription => 'Port, na ktorý odosiela údaje aplikácia zdieľajúca GPS.';
	@override String listeningOn({required Object port}) => 'Počúva sa na porte ${port}';
	@override String get connect => 'Pripojiť';
	@override String get disconnect => 'Odpojiť';
	@override String get stopConnecting => 'Zastaviť pripájanie';
	@override String get remove => 'Odstrániť';
	@override String removeTitle({required Object name}) => 'Odstrániť ${name}?';
	@override String get removeMessage => 'Odstráni sa iba z aplikácie. Nastavenia vybavenia zostanú nezmenené.';
	@override String unknownType({required Object typeKey}) => 'Nerozpoznaný typ vybavenia „${typeKey}“';
	@override String get report => 'Nahlásiť';
	@override String get reportTitle => 'Nahlásiť toto rádio';
	@override String get reportIntro => 'Povedzte nám, o aké rádio naozaj ide a ako to dopadlo. Z vášho hlásenia vznikne karta, ktorú číta tím Ham2K, a to, čo napíšete o jeho sprevádzkovaní, môže pomôcť ďalšiemu operátorovi s rovnakým rádiom.';
	@override String get reportManufacturer => 'Výrobca';
	@override String get reportManufacturerDescription => 'Kto ho vyrába — Icom, Yaesu, Kenwood, Elecraft…';
	@override String get reportManufacturerRequired => 'Výrobca je povinný';
	@override String get reportModel => 'Model';
	@override String get reportModelDescription => 'Model tak, ako ho uvádza samotné rádio — „IC-7300“, „FT-991A“.';
	@override String get reportModelRequired => 'Model je povinný';
	@override String get reportOutcome => 'Ako to dopadlo?';
	@override String get reportOutcomeWorks => 'Fungovalo dobre';
	@override String get reportOutcomeIssues => 'Fungovalo, ale s problémami';
	@override String get reportOutcomeFails => 'Vôbec nefungovalo';
	@override String get reportOutcomeRequired => 'Povedzte nám, ako to dopadlo';
	@override String get reportComments => 'Komentáre';
	@override String get reportCommentsPlaceholder => 'Čo fungovalo, čo nie, čokoľvek, čo vás prekvapilo.';
	@override String get reportHints => 'Tipy na riešenie problémov';
	@override String get reportHintsPlaceholder => 'Chcete navrhnúť tipy na riešenie problémov pre ostatných používateľov?';
	@override String get reportSend => 'Odoslať hlásenie';
	@override String get reportSending => 'Odosielanie hlásenia…';
	@override String reportSent({required Object ref}) => 'Ďakujeme — vaše hlásenie bolo zaevidované ako ${ref}.';
	@override String get reportSentNoRef => 'Ďakujeme — vaše hlásenie bolo odoslané.';
	@override String reportFailed({required Object error}) => 'Hlásenie sa neodoslalo: ${error}';
	@override String get troubleshootingNotes => 'Poznámky k riešeniu problémov';
	@override String get mainVfo => 'Hlavné VFO';
	@override String get serialPort => 'Sériový port';
	@override String get serialPortDescription => 'Port, na ktorom sa zobrazuje CAT rozhranie rádia.';
	@override String get serialPortRequired => 'Vyberte sériový port';
	@override String serialPortOrdinal({required Object n, required Object total}) => 'port ${n} z ${total}';
	@override String get serialPortSuggested => 'odporúčaný';
	@override String get serialPortJustNow => 'Nedávno pripojený';
	@override String get serialPortNoDriver => 'bez ovládača';
	@override String get serialDeviceRequest => 'Pridať USB zariadenie…';
	@override String get bleDevice => 'Zariadenie Bluetooth LE';
	@override String get bleDeviceDescription => 'Sériový most, cez ktorý je pripojené vaše rádio, napríklad LiNK500MP v režime Mode 4 alebo sériový adaptér BLE.';
	@override String get bleScan => 'Vyhľadať zariadenia Bluetooth LE…';
	@override String get bleScanNoneFound => 'Nenašli sa žiadne zariadenia Bluetooth LE. Skontrolujte, či je most zapnutý, v blízkosti a v režime Bluetooth LE (Mode 4 na LiNK500MP).';
	@override String bleScanFailed({required Object reason}) => 'Vyhľadávanie Bluetooth LE sa nepodarilo spustiť: ${reason}';
	@override String get bleOff => 'Bluetooth je vypnutý.';
	@override String get bleDenied => 'Povolenie pre Bluetooth nebolo udelené. Povoľte ho v systémových nastaveniach a skúste to znova.';
	@override String get bleUnsupported => 'Toto zariadenie nemá Bluetooth LE.';
	@override String get bleStarting => 'Bluetooth sa ešte spúšťa. Skúste to o chvíľu znova.';
	@override String get bleConnectFailed => 'Zariadenie Bluetooth LE je nedostupné. Skontrolujte, či je zapnuté, v blízkosti a nie je pripojené k inej aplikácii.';
	@override String bleNoSerialService({required Object services}) => 'Toto zariadenie Bluetooth LE nemá žiadnu sériovú službu, ktorú aplikácia pozná. Nahláste ho prosím aj s jeho službami: ${services}';
	@override String get baudRate => 'Rýchlosť (baud)';
	@override String get baudRateDescription => 'Musí zodpovedať CAT menu rádia. Pri nezhode rádio posiela nezmysly a žiadnu chybu.';
	@override String get serialRtsHigh => 'Držať RTS vo vysokej úrovni';
	@override String get serialRtsHighDescription => 'Iba pre rádio, ktoré pred odpoveďou čaká na RTS, napríklad Yaesu so zapnutým CAT RTS. Pri Digirig, SignaLink a väčšine podomácky vyrobených káblov je RTS signál PTT a jeho držanie vo vysokej úrovni spustí vysielanie.';
	@override String get serialDtrHigh => 'Držať DTR vo vysokej úrovni';
	@override String get serialDtrHighDescription => 'Iba pre CAT rozhranie, ktoré sa napája z DTR, napríklad niektoré káble RS-232 pre FT-817. Pri mnohých kábloch DTR kľúčuje CW alebo PTT a jeho držanie vo vysokej úrovni spustí vysielanie.';
	@override String get serialUsbDriver => 'Ovládač USB čipu';
	@override String get serialUsbDriverDescription => 'Automaticky rozpozná väčšinu adaptérov. Čip vyberte iba pre adaptér, pri ktorom zoznam portov hlási, že nemá ovládač — jeho názov je na obale alebo v zozname USB zariadení.';
	@override String get serialUsbDriverAuto => 'Automaticky';
	@override String get civAddress => 'CI-V adresa rádia';
	@override String get civAddressDescription => 'Hexadecimálne, ako ju zobrazuje CI-V menu rádia. IC-705 sa dodáva s A4.';
	@override String get civAddressInvalid => 'CI-V adresa sú dve hexadecimálne číslice, 01 až FF';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'Slice ${letter} v tejto aplikácii';
	@override String flexSliceOnApp({required Object letter, required Object app}) => 'Slice ${letter} v ${app}';
	@override String flexSliceOnAppAt({required Object letter, required Object app, required Object station}) => 'Slice ${letter} v ${app} na stanici ${station}';
	@override String flexSliceAt({required Object letter, required Object station}) => 'Slice ${letter} na stanici ${station}';
	@override String get flexNewSlice => 'Nový slice';
	@override String get flexNewSliceRefused => 'Rádio neotvorilo nový slice';
	@override String get flexCloseSliceRefused => 'Rádio nezatvorilo slice';
	@override String get flexStationRefused => 'Rádio odmietlo túto aplikáciu ako stanicu';
	@override String flexSliceOtherStation({required Object station}) => 'Nekľúčované: stále sa skúša zastihnúť stanicu ${station}, ktorá ovláda slice';
	@override String audioProblemOutput({required Object name}) => 'Tu sa nedá počúvať: výstup ${name} nie je pripojený';
	@override String get audioProblemOutputOpen => 'Tu sa nedá počúvať: zvukový výstup sa nepodarilo otvoriť';
	@override String get audioProblemRoute => 'Tu sa nedá počúvať: táto aplikácia nedokázala nasmerovať svoj zvuk';
	@override String audioProblemReceiveCard({required Object name}) => 'Tu sa nedá počúvať: zvuková karta ${name} nie je pripojená';
	@override String get audioProblemReceiveCardOpen => 'Tu sa nedá počúvať: zvukovú kartu rádia sa nepodarilo otvoriť';
	@override String get audioProblemDaxChannels => 'Tu sa nedá počúvať: všetky DAX kanály rádia sú obsadené';
	@override String get audioProblemStream => 'Tu sa nedá počúvať: rádio odmietlo svoj zvukový stream';
	@override String get audioProblemStreamUnanswered => 'Tu sa nedá počúvať: rádio neodpovedalo na žiadosť o zvuk';
	@override String audioProblemMicrophone({required Object name}) => 'Tu sa nedá hovoriť: mikrofón ${name} nie je pripojený';
	@override String get audioProblemMicrophoneOpen => 'Tu sa nedá hovoriť: mikrofón sa nepodarilo otvoriť';
	@override String get audioProblemTalkStream => 'Tu sa nedá hovoriť: rádio odmietlo stream z mikrofónu';
	@override String audioProblemTalkCard({required Object name}) => 'Tu sa nedá hovoriť: zvuková karta ${name} nie je pripojená';
	@override String get audioProblemTalkCardOpen => 'Tu sa nedá hovoriť: zvukovú kartu rádia sa nepodarilo otvoriť';
	@override String get audioProblemTalkCardRefused => 'Nemožno vysielať: rádio neprijalo zvuk z počítača';
	@override String get audioProblemTalkNotReady => 'Tu sa zatiaľ nedá hovoriť: rádio ešte neprevzalo stream z mikrofónu';
	@override String get audioProblemIpv4 => 'Zvuk nemôže ísť cez tento počítač: pripojte sa k rádiu cez IPv4 adresu';
	@override String get audioProblemEngine => 'Zvuk nemôže ísť cez tento počítač: zvukové jadro tejto aplikácie sa nespustilo';
	@override String get flexStationNameComputer => 'Názov v SmartSDR pre tento počítač';
	@override String get flexStationNameDevice => 'Názov v SmartSDR pre toto zariadenie';
	@override String get flexStationNameDescription => 'Pod týmto názvom SmartSDR a ostatné stanice rádia uvádzajú vlastné slice tejto aplikácie. Ak zostane prázdny, použije sa názov, pod ktorým vystupuje tento systém.';
	@override String get flexCloseSlice => 'Zatvoriť slice';
	@override String get flexSliceInvalid => 'Vyberte jeden zo slice rádia, A až H';
	@override String flexSliceMissing({required Object letter}) => 'Slice ${letter} sa na tomto rádiu nepoužíva — vyberte iný slice alebo ho vytvorte v SmartSDR';
	@override String get listenToAudio => 'Počúvať zvuk';
	@override String get fullDuplex => 'Full Duplex';
	@override String get fullDuplexOn => 'Ostatné slice rádia počas vysielania naďalej prijímajú';
	@override String get fullDuplexOff => 'Ostatné slice rádia sú počas vysielania stlmené';
	@override String get fullDuplexRefused => 'Rádio nezmenilo Full Duplex';
	@override String get audioMixing => 'Mixovanie zvuku';
	@override String get audioVolume => 'Hlasitosť';
	@override String get audioOutput => 'Výstup';
	@override String get audioOutputDefault => 'Predvolený výstup systému';
	@override String audioDevicesUnlisted({required Object name}) => '${name} (zariadenia sa nepodarilo vypísať)';
	@override String get audioOnThisComputer => 'Na tomto počítači';
	@override String get audioOnThisDevice => 'Na tomto zariadení';
	@override String get audioOnTheRadio => 'Na rádiu';
	@override String audioThroughCard({required Object name}) => 'Cez ${name}';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}: ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'Ľ';
	@override String get audioBalanceRightShort => 'P';
	@override String audioBalanceOf({required Object name}) => 'Vyváženie ${name}';
	@override String get audioBalanceCentered => 'V strede';
	@override String audioBalanceLeft({required Object percent}) => '${percent}% vľavo';
	@override String audioBalanceRight({required Object percent}) => '${percent}% vpravo';
	@override String audioMute({required Object name}) => 'Stlmiť ${name}';
	@override String audioUnmute({required Object name}) => 'Zrušiť stlmenie ${name}';
	@override String get audioMixAllMuted => 'Stlmené';
	@override String audioMixMuted({required Object names}) => 'Stlmené: ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name} (nepripojené)';
	@override String get receiveAudioDelay => 'Max. vyrovnávacia pamäť prijímaného zvuku';
	@override String get receiveAudioDelayDescription => 'O koľko môže zvuk zaostávať za rádiom, aby prekonal vyťaženú sieť. Kratšia je okamžitejšia, ale zvuk častejšie vypadáva, najmä cez Wi-Fi.';
	@override String get receiveAudioDelay40 => 'Krátka, do 40 ms (káblová sieť)';
	@override String get receiveAudioDelay100 => 'Stredná, do 100 ms';
	@override String get receiveAudioDelay250 => 'Dlhá, do 250 ms (Wi-Fi)';
	@override String get receiveAudioDelay500 => 'Najdlhšia, do 500 ms';
	@override String get microphone => 'Mikrofón';
	@override String get microphoneDefault => 'Predvolený vstup systému';
	@override String get channelNotInUse => 'nepoužíva sa';
	@override String get channelHeldByUnknown => 'používa ho iný program';
	@override String get flexNoSlices => 'Toto rádio nehlási žiadne slice — skontrolujte, či beží SmartSDR a či sa tento klient môže prihlásiť na odber';
	@override String get spectrumUnsupported => 'Toto rádio cez CAT neposiela spektrum';
	@override String get spectrumRequiresBaud => 'Vyžaduje CAT s rýchlosťou 115200 bps';
	@override String get spectrumNoRadio => 'Nie je pripojené žiadne rádio';
	@override String get spectrumWaiting => 'Čaká sa na spektrum rádia…';
	@override String get spectrumUnavailable => 'Zobrazenie spektra nie je k dispozícii';
	@override String get spectrumScopeUnavailable => 'Toto SDR nie je k dispozícii';
	@override String spectrumScopeFollows({required Object radio}) => 'Toto SDR sleduje ${radio}';
	@override String get spectrumFlexNoSlice => 'Flex nemá voľný slice na zobrazenie pásma tohto rádia';
	@override String get spectrumFlexNotConnected => 'Flex nie je pripojený';
	@override String get spectrumFlexRefused => 'Flex neotvoril slice na zobrazenie pásma tohto rádia';
	@override String get spectrumFlexSliceDisconnected => 'Jeden zo slice na Flexe je odpojený';
	@override String get spectrumFlexOwnSlice => 'Toto rádio je jedným z vlastných slice Flexu a má vlastný scope';
	@override String get spectrumNoDaxChannel => 'Všetky DAX IQ kanály na tomto rádiu sú obsadené';
	@override String get spectrumNoPanadapter => 'Tento slice nemá na rádiu panadaptér';
	@override String spectrumStreamRefused({required Object code}) => 'Rádio odmietlo DAX IQ stream (chyba ${code})';
	@override String get spectrumNoUdp => 'Údaje spektra z rádia sa nedostanú k tomuto zariadeniu';
	@override String get spectrumTciNoIq => 'Z TCI servera neprichádzajú žiadne IQ údaje. Thetis ich posiela od verzie 2.10.3.13.';
	@override String get spectrumK4Unavailable => 'Nedá sa prijímať spektrum K4 cez LAN. Skúša sa znova…';
	@override String get spectrumK4RemoteUnavailable => 'Nedá sa prijímať vzdialené spektrum K4';
	@override String get spectrumScopeRefused => 'Rádio odmietlo príkazy pre scope';
	@override String get spectrumOutOfRange => 'Scope rádia je nastavený mimo rozsahu, ktorý dokáže zobraziť';
	@override String get spectrumBandUnsupported => 'Scope rádia sa na tomto pásme nedá zobraziť';
	@override String spectrumCropped({required Object why}) => 'Orezané zo širšieho rozmietania. ${why}';
	@override String spectrumCroppedCap({required Object max}) => 'Už beží ${max} užších rozmietaní tohto rádia';
	@override String get spectrumNoSweepToSpare => 'Rádio nemá voľné žiadne ďalšie rozmietanie';
	@override String get spectrumSweepFailed => 'Toto užšie rozmietanie prestalo fungovať';
	@override String get civScopeAdjust => 'Automaticky upravovať scope';
	@override String get civScopeAdjustApp => 'Nechať túto aplikáciu upravovať scope';
	@override String get civScopeAdjustRadio => 'Použiť nastavenia scope rádia bez zmeny';
	@override String get spectrumSdrNoRadio => 'Čaká sa na frekvenciu prepojeného rádia…';
	@override String get spectrumSdrNotConnected => 'SDR nie je pripojené';
	@override String get spectrumSdrNoIf => 'Nastavte medzifrekvenciu rádia v nastaveniach tohto SDR';
	@override String get spectrumSdrUnreachable => 'SDR sa nedokáže naladiť tam, kde je rádio, alebo ho iný program naladil inde';
	@override String get spectrumSdrServerClosed => 'Pripojenie k SDR serveru sa ukončilo. Server môže byť obsadený, nemusí mať pripojený prijímač alebo je nedostupný';
	@override String get sdrTuning => 'Anténny vstup';
	@override String get sdrTuningDescription => 'Odkiaľ prichádza signál prijímača. Na vlastnej anténe sa sám ladí podľa rádia; na výstupe medzifrekvencie rádia zostáva na medzifrekvencii.';
	@override String get sdrTuningIndependent => 'Vlastná anténa';
	@override String get sdrTuningIfTap => 'Výstup medzifrekvencie rádia';
	@override String get sdrIfHz => 'Medzifrekvencia (Hz)';
	@override String get sdrIfHzDescription => 'Iba pre výstup medzifrekvencie: frekvencia na medzifrekvencii, ktorá zodpovedá frekvencii naladenej na rádiu, napríklad 68330000 pri FT-817.';
	@override String get sdrIfInverted => 'Medzifrekvencia je invertovaná';
	@override String get sdrGainDb => 'Zisk (dB)';
	@override String get sdrGainDbDescription => 'Nechajte prázdne pre automatický zisk prijímača.';
	@override String get sdrOffsetHz => 'Frekvenčný posun (Hz)';
	@override String get sdrOffsetHzDescription => 'Pripočíta sa ku každej frekvencii odosielanej do prijímača, pre upconverter: 125000000 pre Ham It Up.';
	@override String get sdrPpm => 'Korekcia frekvencie (ppm)';
	@override String get rtlDirectSampling => 'Priame vzorkovanie';
	@override String get rtlDirectSamplingDescription => 'Pre KV na RTL-SDR V3 bez upconvertera. RTL-SDR V4 dosiahne KV aj bez neho.';
	@override String get rtlDirectSamplingOff => 'Vypnuté';
	@override String get rtlDirectSamplingI => 'Vetva I';
	@override String get rtlDirectSamplingQ => 'Vetva Q';
	@override String get rtlTcpNotAServer => 'Toto nie je server rtl_tcp';
	@override String get rtlTcpNotes => 'Toto sa pripája k **serveru rtl_tcp, ktorý si spustíte sami** na počítači, do ktorého je zapojený dongle.\n\n- **Spustite ho** príkazom `rtl_tcp -a 0.0.0.0`, aby sa k nemu dostali aj iné počítače; na tom istom počítači stačí samotné `rtl_tcp`.\n- **Port** je 1234, pokiaľ ste ho nespustili s `-p`.\n- **Jeden program naraz:** rtl_tcp obsluhuje jediného klienta. Aplikácia je pripojená iba vtedy, keď je zobrazené spektrum, a pár sekúnd po jeho zatvorení sa odpojí.\n- **Na Androide** rovnaký server na telefóne spúšťa aplikácia *SDR driver*.';
	@override String get rspTcpNotes => 'Toto sa pripája k **serveru rsp_tcp, ktorý si spustíte sami** na počítači, do ktorého je zapojený RSP a kde je nainštalované API od SDRplay.\n\n- **Spustite ho** príkazom `rsp_tcp -a 0.0.0.0`.\n- **Port** je 1234, pokiaľ ste ho nespustili s `-p`.\n- **Jeden program naraz:** server prijme jediného klienta. Aplikácia je pripojená iba vtedy, keď je zobrazené spektrum.';
	@override String get spyServerNoDevice => 'SpyServer nemá pripojený žiadny prijímač';
	@override String get spyServerNotAServer => 'Toto nie je SpyServer alebo nie je vo verzii, s ktorou táto aplikácia dokáže komunikovať';
	@override String get spyServerGarbled => 'Dátový tok zo SpyServera sa nepodarilo prečítať';
	@override String get spyServerNoSpectrum => 'SpyServer neposiela spektrum';
	@override String get spyServerGain => 'Stupeň zisku';
	@override String get spyServerGainDescription => 'Od 0 po najvyšší stupeň prijímača. Nechajte prázdne, ak chcete ponechať zisk nastavený na serveri. Zmeniť ho môže iba prvý program pripojený k serveru.';
	@override String get sdrUsbSerial => 'Sériové číslo';
	@override String get sdrUsbSerialDescription => 'Ktorý prijímač, ak je ich pripojených viac. Nechajte prázdne, ak chcete použiť prvý nájdený.';
	@override String get sdrUsbGain => 'Stupeň zisku';
	@override String get sdrUsbGainDescription => 'Od 0 do 21. Nechajte prázdne pre automatický zisk prijímača.';
	@override String sdrUsbOpenFailed({required Object why}) => 'Prijímač sa nepodarilo otvoriť: ${why}';
	@override String get sdrUsbUnavailable => 'Tento build aplikácie nedokáže používať prijímače cez USB';
	@override String get sdrUsbSdrplayMissing => 'API od SDRplay nie je nainštalované. Nainštalujte softvér SDRplay pre tento počítač a potom to skúste znova';
	@override String get sdrUsbSdrplayOnMac => 'Na Macu sa prijímač SDRplay pripája cez rsp_tcp: pridajte ho ako SDRplay v sieti';
	@override String get sdrUsbLost => 'Prijímač sa zastavil. Je stále pripojený?';
	@override String get sdrUsbNotes => 'Toto otvorí prijímač cez USB tohto počítača, bez ďalšieho spusteného softvéru.\n\n- **Naraz ho môže používať iba jeden program.** Najskôr zatvorte SDR#, SDR++ alebo SpyServer.\n- **Vo Windows**, ak sa prijímač nenájde, potrebuje ovládač WinUSB: nainštalujte ho pomocou programu Zadig alebo inštalátora ovládačov, ktorý je súčasťou SDR#.\n- **V Linuxe** prijímač potrebuje pravidlo udev, aby sa dal otvoriť bez roota, napríklad v `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` pre Airspy R2 alebo Mini a `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` pre Airspy HF+. Potom ho odpojte a znova pripojte.';
	@override String get sdrUsbSdrplayNotes => 'Toto otvorí prijímač SDRplay cez **API od SDRplay**, ktoré je súčasťou vlastného softvéru SDRplay pre Windows a Linux: ten najskôr nainštalujte.\n\n- **Naraz ho môže používať iba jeden program.** Najskôr zatvorte SDRuno, SDRconnect alebo SDR++.\n- **Na Macu** pripojte prijímač namiesto toho cez `rsp_tcp` a pridajte ho ako SDRplay v sieti.\n- RSPduo sa používa ako jeden prijímač, na svojom prvom tuneri.';
	@override String get spyServerNotes => 'Toto sa pripája k **SpyServeru od Airspy**, spustenému na počítači, do ktorého je zapojený prijímač, alebo k verejnému serveru.\n\n- **Port** je 5555, pokiaľ `spyserver.config` servera neurčuje inak.\n- **Spektrum počíta server** a posiela niekoľko desiatok kilobajtov za sekundu, takže to funguje aj cez internet.\n- **Preladiť prijímač môže iba prvý pripojený program.** Kým je pripojený iný, zobrazenie ukazuje iba to, na čo je prijímač už naladený.\n- **Ak sa pripojí a hneď sa odpojí,** server je plný alebo nemá pripojený prijímač.';
	@override String get n3fjpNoRig => 'N3FJP nemá nastavené rozhranie rádia, takže toto sleduje to, čo sa zadá do N3FJP, nie rádio';
	@override String get winkeyerKeyPort => 'Výstup kľúčovania';
	@override String get winkeyerKeyPortDescription => 'Do ktorého z dvoch výstupných konektorov kľúčovača je pripojené vaše rádio.';
	@override String winkeyerKeyPortLabel({required Object n}) => 'Port ${n}';
	@override String get winkeyerPtt => 'Použiť PTT kľúčovača';
	@override String get winkeyerPttDescription => 'Kľúčovať linku PTT na tom istom konektore, pre koncový stupeň alebo rádio, ktoré to potrebuje. Nechajte vypnuté pre rádio kľúčované cez konektor kľúča.';
	@override String get winkeyerNoAnswer => 'Na tomto porte neodpovedal žiadny WinKeyer';
	@override String get winkeyerStoppedAnswering => 'WinKeyer počas vysielania prestal odpovedať; správa bola zahodená';
	@override String get icomControlPort => 'Riadiaci port (UDP)';
	@override String get icomControlPortDescription => 'Control Port (UDP) rádia — 50001, pokiaľ nebol zmenený v jeho sieťových nastaveniach alebo presmerovaný na iný.';
	@override String get icomSerialPort => 'Sériový port (UDP)';
	@override String get icomSerialPortDescription => 'Serial Port (UDP) rádia — 50002, pokiaľ nebol zmenený v jeho sieťových nastaveniach alebo presmerovaný na iný.';
	@override String get icomPortsDiffer => 'Riadiaci a sériový port musia byť rôzne';
	@override String get radioUser => 'Používateľské meno rádia';
	@override String get radioPass => 'Heslo rádia';
	@override String get radioLoginDescription => 'Prihlasovacie údaje z menu rádia Network → Remote, nie vaše heslo k WiFi.';
	@override String get radioUserRequired => 'Používateľské meno pre diaľkové ovládanie rádia je povinné';
	@override String get connectFailedBridgeClosed => 'Most okamžite ukončil pripojenie. Port rádia môže na stanici držať iný program: logovací program, WSJT-X alebo rigctld.';
	@override String connectFailedBridgeSaid({required Object said}) => 'Most okamžite ukončil pripojenie s hlásením „${said}“.';
	@override String get connectFailedBusy => 'Zariadenie sa používa';
	@override String get connectFailedDenied => 'Prístup zamietnutý';
	@override String get connectFailedDevice => 'Zariadenie sa nenašlo';
	@override String get connectFailedUnsupported => 'Čip tohto USB adaptéra nerozpoznáva žiadny ovládač. Ak viete, o aký čip ide, vyberte ho v Pokročilých nastaveniach v položke Ovládač USB čipu.';
	@override String get connectFailedLines => 'RTS/DTR sa nepodarilo udržať podľa nastavenia, preto bol port zatvorený. Iný program mohol nechať zapnuté hardvérové riadenie toku — odpojte a znova pripojte kábel.';
	@override String get connectFailedNetwork => 'Nemožno nájsť rádio v sieti. Skontrolujte jeho adresu a to, či je zapnuté a dostupné.';
	@override String connectFailedListenPort({required Object port}) => 'Port ${port} na tomto zariadení sa už používa. Zatvorte všetko ostatné, čo na ňom počúva, alebo port zmeňte.';
	@override String connectFailedListen({required Object port}) => 'Nepodarilo sa počúvať na porte ${port}. Vyberte port od 1024 do 65535.';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => 'Nepodarilo sa počúvať na porte ${port}: ${detail}';
	@override String get gpsdNoDevice => 'gpsd nemá GPS prijímač';
	@override String gpsdSaid({required Object message}) => 'gpsd odmietol: ${message}';
	@override String get gpsWaiting => 'Čakanie na údaje NMEA';
	@override String connectFailedReplyPort({required Object port}) => 'Port ${port} na tomto zariadení sa už používa a odpovede prichádzajú práve naň. Zatvorte všetko ostatné, čo na ňom počúva — vrátane iného uzla PstRotator — alebo port zmeňte.';
	@override String get connectFailedTimeout => 'Rádio neodpovedalo včas. Skontrolujte, či je zapnuté a dostupné.';
	@override late final _Translations$settings$station$models$sk models = _Translations$settings$station$models$sk._(_root);
	@override late final _Translations$settings$station$transports$sk transports = _Translations$settings$station$transports$sk._(_root);
	@override String get troubleshootingTitle => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu';
	@override String get ft891Troubleshooting => 'Rádio prijíma príkazy, ale neodpovedá. Takmer vždy ide o jedno z nasledujúcich:\n\n- **CAT RTS na rádiu vypnuté alebo zapnuté Držať RTS vo vysokej úrovni.** So zapnutým **CAT RTS** (menu FT-891 **05-08**) rádio mlčí, kým je RTS v nízkej úrovni — pri otvorení portu môže raz odpovedať, potom už nič. Výber vlastného USB portu rádia zapne **Držať RTS vo vysokej úrovni** v časti Pokročilé nastavenia. Pri Digirigu, SignaLinku a väčšine podomácky vyrobených káblov je RTS linka PTT a jej držanie vo vysokej úrovni kľúčuje váš vysielač: radšej vypnite CAT RTS na rádiu.\n- **Rýchlosť musí zodpovedať** nastaveniu CAT RATE rádia (menu **05-06**). Pri nezhode rádio vracia nezmysly alebo nič a nikdy nehlási chybu.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho nechávajú otvorený.';
	@override String get yaesuBinaryTroubleshootingTitle => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu';
	@override String get yaesuBinaryTroubleshooting => 'Toto rádio používa starší päťbajtový CAT od Yaesu a keď niečo nie je v poriadku, vôbec neodpovedá. Takmer vždy ide o jedno z nasledujúcich:\n\n- **Kábel musí prevádzať úrovne.** Konektor CAT vzadu nie je RS-232 ani USB; potrebuje CT-62 alebo rovnocenný adaptér. Obyčajný audio alebo dátový kábel pre CAT nefunguje.\n- **Rýchlosť musí zodpovedať** menu CAT RATE rádia (**#14** na FT-817, **#19** na FT-857 alebo FT-897). Pri nezhode rádio nič nevracia a nikdy nehlási chybu.\n- **Nikdy nedovoľte, aby niečo zdvihlo RTS alebo DTR na tomto porte.** Na väčšine káblov pre tieto rádiá sú tieto linky PTT a kľúčovanie. Výnimkou je staršie rozhranie napájané z DTR: preň zapnite **Držať DTR vo vysokej úrovni** v časti Pokročilé nastavenia.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho nechávajú otvorený.\n\nTento ovládač bol napísaný podľa zverejnenej tabuľky CAT od Yaesu a so žiadnym z týchto rádií ešte nebol vyskúšaný. Ak funguje len napoly, oplatí sa to nahlásiť.';
	@override String get tenTecTroubleshootingTitle => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu';
	@override String get tenTecEagleTroubleshooting => '- **Konektor USB-B vzadu je linka CAT.** Rádio sa zobrazí ako sériový USB port; vo Windows potrebuje ovládač Ten-Tec USB to UART, ktorý sa v Správcovi zariadení zobrazuje ako „USB to UART (COMx)“.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho nechávajú otvorený, a rovnako aj aktualizátor firmvéru od Ten-Tec.\n- **Nastavenie šírky filtra z aplikácie vyradí gombík BW**, kým sa rádio nevypne a znova nezapne. Tak rádio funguje.\n\nTento ovládač bol napísaný podľa programátorskej referenčnej príručky Ten-Tec. Ak funguje len napoly, oplatí sa to nahlásiť, spolu s verziou firmvéru z menu rádia.';
	@override String get tenTecOrionTroubleshooting => '- **Použite priamy sériový kábel DB-9** do portu SERIAL DATA, nie null-modemový.\n- **Táto položka drží RTS vo vysokej úrovni**, pretože Orion používa RTS a CTS na handshake. Na rozhraní, ktoré kľúčuje PTT cez RTS, napríklad Digirig, vypnite Držať RTS vo vysokej úrovni v časti Pokročilé nastavenia, inak rádio začne vysielať hneď po pripojení aplikácie.\n- **CW z aplikácie vyžaduje zapnutý interný kľúčovač rádia.** Keď je vypnutý, rádio ignoruje, čo aplikácia posiela.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho nechávajú otvorený.\n\nTento ovládač bol napísaný podľa programátorskej referenčnej príručky Ten-Tec a s Orionom ešte nebol vyskúšaný. Ak funguje len napoly, oplatí sa to nahlásiť, spolu s verziou firmvéru z menu rádia.';
	@override String get tenTecNoCw => 'Firmvér tohto rádia neprijíma CW z aplikácie. Ten-Tec to pridal vo firmvéri Orion 1.366.';
	@override String get tenTecKeyerOff => 'Interný kľúčovač rádia je vypnutý, preto rádio ignoruje CW odosielané z aplikácie. Zapnite kľúčovač v menu rádia.';
	@override String get guohetecTroubleshootingTitle => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu';
	@override String get guohetecTroubleshooting => 'Q900 má dva protokoly CAT a táto položka používa jeho natívny protokol namiesto napodobeniny FT-817. Vyberte tu **Guohetec Q900**, nie FT-817 — napodobenina podporuje menej príkazov a rádio neoznamuje, ktorý protokol práve používa.\n\n- **Kábel USB-C je linka CAT** a pripája aj zvukovú kartu. Rýchlosť na ňom nezáleží; port ignoruje, na čo je nastavená.\n- **Nikdy nedovoľte, aby niečo zdvihlo RTS alebo DTR na tomto porte.** Na sériovom kábli sú tieto linky PTT a kľúčovanie.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho nechávajú otvorený.\n- **Rádio druhej generácie sa správa inak** ako rádio prvej generácie. Dlho stlačte Menu, potom About: HW 2.0 je druhá generácia.\n\nTento ovládač bol napísaný podľa zverejneného protokolu výrobcu a so žiadnym z týchto rádií ešte nebol vyskúšaný. Ak funguje len napoly, oplatí sa to nahlásiť.';
	@override String get thetisTroubleshootingTitle => 'Ak sa rádio nepripojí alebo sa pripojí, ale nesleduje zmeny';
	@override String get thetisTroubleshooting => 'Toto sa pripája k programu **Thetis**, ktorý ovláda rádio, nie priamo k rádiu: ANAN nemá vlastný CAT.\n\n- **CAT server programu Thetis musí bežať.** V programe Thetis v Setup → Serial/Network/Midi CAT → Network zaškrtnite **Server Running**. Nejde o TCI server, to je niečo iné.\n- **Port** je 13013, pokiaľ ste ho tam nezmenili.\n- **Pri pripojení z iného počítača** musí server programu Thetis počúvať na sieťovej adrese počítača namiesto 127.0.0.1 a firewall počítača musí port prepustiť.\n- **Menovitý výkon** je výkon pri plnom vybudení: 100 W pri väčšine ANAN, 200 W pri 8000DLE, 10 W pri 10E. Aplikácia nastavuje výkon ako jeho podiel.\n- **CW správy sa vysielajú cez kľúčovač CWX programu Thetis.** Ak sa niektorá neodošle, otvorte v programe Thetis okno CWX a skúste to znova.\n\nTáto položka bola napísaná podľa zverejnenej CAT referencie programu Thetis a s rádiom ešte nebola vyskúšaná. Ak funguje len napoly, oplatí sa to nahlásiť.';
	@override String get tciTroubleshootingTitle => 'Ak sa rádio nepripojí alebo sa pripojí, ale nesleduje zmeny';
	@override String get thetisTciTroubleshooting => 'Toto sa pripája k programu **Thetis**, ktorý ovláda rádio, cez **TCI**, nie priamo k rádiu: ANAN nemá vlastný CAT. **TCI server** programu Thetis musí bežať; nastavuje sa v Setup programu Thetis, oddelene od jeho TCP/IP CAT servera. Scope pásma vyžaduje Thetis 2.10.3.13 alebo novší.';
	@override String get expertSdrTciTroubleshooting => 'Toto sa pripája k programu **ExpertSDR3**, ktorý ovláda rádio, cez **TCI**. **TCI server** programu ExpertSDR3 musí byť zapnutý v jeho nastaveniach.';
	@override String get tciTroubleshooting => '- **Port** je 50001, pokiaľ ste ho tam nezmenili. ExpertSDR2 používal 40001.\n- **Pri pripojení z iného počítača** musí server počúvať na sieťovej adrese počítača namiesto 127.0.0.1 a firewall počítača musí port prepustiť.\n- **Menovitý výkon** je výkon pri plnom vybudení. Aplikácia nastavuje výkon ako jeho podiel.\n\nTáto položka bola napísaná podľa špecifikácie TCI a s rádiom ešte nebola vyskúšaná. Ak funguje len napoly, oplatí sa to nahlásiť.';
	@override String get yaesuTroubleshootingTitle => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu';
	@override String get yaesuTroubleshooting => 'Rádio prijíma príkazy, ale neodpovedá. Takmer vždy ide o jedno z tohto:\n\n- **CAT RTS musí byť na rádiu nastavené na OFF.** Keď je zapnuté, rádio čaká na riadiaci signál (handshake), ktorý aplikácia drží v nízkej úrovni. Na Digirigu, SignaLinku a väčšine podomácky vyrobených káblov je ten istý signál PTT, takže jeho zdvihnutie by zakľúčovalo váš vysielač. Na vlastnom USB porte rádia je alternatívou **Držať RTS vo vysokej úrovni** v časti Pokročilé nastavenia. Kde sa toto nastavenie na rádiu nachádza, závisí od modelu (na FT-891 menu **05-08**).\n- **Rýchlosť musí zodpovedať** menu CAT RATE rádia. Pri nezhode rádio posiela nezmysly alebo nič, ale nikdy chybu.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.\n- **Módy sa riadia tabuľkou FT-891.** Väčšina rádií Yaesu jej zodpovedá, ale rádio, ktoré čísluje módy inak, pri nich zobrazí a nastaví nesprávny mód. Frekvencie sa to netýka.';
	@override String get ftdx3000Troubleshooting => '**Menu 037 CAT SELECT musí byť USB** pre CAT cez USB port rádia; pri nastavení RS232C je CAT na konektore na zadnom paneli.\n\nTáto položka bola napísaná podľa zverejnenej CAT dokumentácie a na FTDX3000 zatiaľ nebola vyskúšaná. Ak funguje len napoly, oplatí sa to nahlásiť.';
	@override String get yaesuRs232Troubleshooting => 'Rádio prijíma príkazy, ale neodpovedá. Takmer vždy ide o jedno z tohto:\n\n- **CAT konektor je RS-232.** Potrebuje prevodník USB na sériový port a priamy kábel DB-9 — null-modem kábel prehadzuje vodiče a rádio nedostane vôbec nič.\n- **CAT RTS musí byť na rádiu nastavené na OFF.** Keď je zapnuté, rádio čaká na riadiaci signál (handshake), ktorý aplikácia drží v nízkej úrovni, pokiaľ nie je v časti Pokročilé nastavenia zapnuté **Držať RTS vo vysokej úrovni**.\n- **Rýchlosť musí zodpovedať** menu CAT RATE rádia. Pri nezhode rádio posiela nezmysly alebo nič, ale nikdy chybu.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.\n\nTáto položka bola napísaná podľa zverejnenej CAT dokumentácie a na žiadnom z týchto rádií zatiaľ nebola vyskúšaná. Ak funguje len napoly, oplatí sa to nahlásiť.';
	@override String get yaesuUsbTroubleshooting => 'Rádio prijíma príkazy, ale neodpovedá. Takmer vždy ide o jedno z tohto:\n\n- **Použite prvý z dvoch USB portov rádia.** CAT je zvyčajne na prvom (vo Windows port COM **Enhanced**); druhý (**Standard**) slúži na PTT a kľúčovanie. Výber portu ukazuje na prvý všade, kde ich dokáže rozlíšiť.\n- **CAT RTS na rádiu vypnuté, alebo zapnuté Držať RTS vo vysokej úrovni.** So zapnutým menu **CAT RTS** rádio mlčí, kým je RTS v nízkej úrovni — pri otvorení portu môže raz odpovedať, potom už nič. Výberom vlastného USB portu rádia sa v časti Pokročilé nastavenia zapne **Držať RTS vo vysokej úrovni**. Na Digirigu, SignaLinku a väčšine podomácky vyrobených káblov je RTS signál PTT a jeho držanie vo vysokej úrovni zakľúčuje váš vysielač: vtedy radšej vypnite CAT RTS na rádiu.\n- **Rýchlosť musí zodpovedať** menu CAT RATE rádia. Pri nezhode rádio posiela nezmysly alebo nič, ale nikdy chybu.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.';
	@override String get k4SerialNotes => 'Pripojte zadný konektor USB-B (PC) na K4. Pre CAT funguje USB-PC1 aj USB-PC2; vyberte nepoužívaný port a na rádiu mu nastavte zodpovedajúce Serial USB-PCn: Baud Rate. Táto aplikácia predvyplní 38400; v prípade potreby to zmeňte. Iná aplikácia musí používať druhý port alebo Ethernet.\n\nToto pripojenie ovláda rádio a jeho kľúčovače; zvuk do tejto aplikácie neposiela.';
	@override String get k4TcpNotes => 'Pripojte ethernetový konektor K4 do lokálnej siete. Zadajte jeho názov hostiteľa alebo IP adresu a CAT port 9200. Keď je zobrazený panadaptér alebo vodopád, táto aplikácia používa toho istého hostiteľa na pevnom porte 9201; zmena CAT portu port spektra nemení.\n\nSpektrum zobrazuje hlavný prijímač. Jeho ovládanie priblíženia, referenčnej úrovne a rýchlosti ovplyvňuje iba zobrazenie v tejto aplikácii. Streamovanie zvuku nie je podporované.';
	@override String get k4PowerTimeout => 'Výkon K4 sa nezmenil, pretože rádio nepotvrdilo svoj výstupný rozsah. Skúste to znova.';
	@override String get k4RemoteNotes => 'Zapnite na K4 vzdialený prístup a zadajte jeho sieťové heslo. Main a Sub zdieľajú jedno šifrované pripojenie pre ovládanie rádia aj spektrum. Predvolený port je 9204; pri vzdialenom pripojení zadajte svoj presmerovaný port.\n\nPrehrávanie zvuku a streamovanie mikrofónu nie sú podporované.';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'Prijímač Sub na K4 je vypnutý';
	@override String get k4RemotePasswordRequired => 'Na zabezpečené pripojenie zadajte sieťové heslo K4.';
	@override String get k4RemoteHandshakeFailed => 'K4 nedokázal vytvoriť zabezpečené pripojenie. Skontrolujte jeho sieťové heslo a nastavenia vzdialeného prístupu.';
	@override String get k4RemoteUnreachable => 'Zabezpečené pripojenie K4 je nedostupné. Skontrolujte jeho adresu, port a nastavenia vzdialeného prístupu.';
	@override String get k4PowerRange => 'Výkon K4 musí byť 0,1–110 W, alebo 0,0001–0,01 W, keď je aktívny miliwattový výstup pre transvertor.';
	@override String get k3CwVoxOff => 'VOX je pre CW vypnutý, takže rádio dáva iba príposluch. Ak chcete vysielať do éteru, krátko stlačte na rádiu VOX.';
	@override String get elecraftTroubleshootingTitle => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu';
	@override String get elecraftTroubleshooting => 'Rádiá Elecraft používajú Kenwood CAT a KX2 aj KX3 boli takto vyskúšané — VFO oboma smermi, prepínanie módov aj dolaďovanie CW na nulový záznej fungujú.\n\nAk rádio neodpovedá, takmer vždy ide o jedno z tohto:\n\n- **Rýchlosť musí zodpovedať** hodnote nastavenej v menu rádia pod **RS232**. Z výroby je to 38400. Pri nezhode rádio posiela nezmysly alebo nič, ale nikdy chybu.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.\n\n**Ak je frekvencia správna, ale mód nie**, dajte nám vedieť. Položky KX2 a KX3 čítajú mód z pozície v stavovej odpovedi rádia, ktorú sme určili podľa rádií, ktoré sme mali k dispozícii, a firmvér, ktorý ho má inde, odhalí iba vaše hlásenie.\n\nO K3 zatiaľ nemáme žiadne hlásenie, preto ak ho používate, dajte nám prosím vedieť, ako to dopadlo. K4 má vlastnú položku.';
	@override String get lab599TroubleshootingTitle => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu';
	@override String get lab599Troubleshooting => 'Rad TX-500 používa Kenwood CAT. Frekvencia a mód boli vyskúšané cez LiNK500MP; výkon a merače sú napísané podľa CAT referencie od Lab599, preto nám prosím dajte vedieť, ako to dopadlo, nech už to funguje alebo nie.\n\n- **Rýchlosť musí zodpovedať** CAT nastaveniu rádia, teda 9600, ak ste ho nezmenili. Pri nezhode rádio posiela nezmysly alebo nič, ale nikdy chybu.\n- **Vyberte CAT protokol na rádiu.** TS-2000 pokrýva frekvenciu, mód a výkon. LAB599 navyše aplikácii umožní prepnúť rádio na DIG, vidieť, že vysiela v DIG, a čítať jeho napájacie napätie.\n- **Cez LiNK500MP** stlačte a asi tri sekundy podržte gombík VFO, čím odovzdáte CAT ovládanie rozhraniu.\n- **Nastavte režim LiNK500MP podľa pripojenia**: Mode 3 pre Bluetooth, Mode 4 pre Bluetooth LE. V inom režime ho vyhľadávanie Bluetooth LE nenájde.\n- **Cez Bluetooth** sa LiNK500MP spáruje ako dva sériové porty a CAT ide iba cez jeden. Ak rádio mlčí, vyberte ten druhý.';
	@override String get lab599TroubleshootingIos => 'Rad TX-500 používa Kenwood CAT. Frekvencia a mód boli vyskúšané cez LiNK500MP; výkon a merače sú napísané podľa CAT referencie od Lab599, preto nám prosím dajte vedieť, ako to dopadlo, nech už to funguje alebo nie.\n\n- **Nastavte LiNK500MP na Mode 4**, jeho režim Bluetooth LE, skôr než ho začnete vyhľadávať. V inom režime ho iPhone ani iPad nenájde.\n- **Odovzdajte CAT ovládanie rozhraniu LiNK500MP**: stlačte a asi tri sekundy podržte gombík VFO na rádiu.\n- **Vyberte CAT protokol na rádiu.** TS-2000 pokrýva frekvenciu, mód a výkon. LAB599 navyše aplikácii umožní prepnúť rádio na DIG, vidieť, že vysiela v DIG, a čítať jeho napájacie napätie.';
	@override String get rgoTroubleshootingTitle => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu';
	@override String get rgoTroubleshooting => 'RGO ONE používa Kenwood CAT cez svoj USB port, s firmvérom 1.11 alebo novším (vašu verziu ukazuje menu 37). Frekvencia, mód, vysielanie, výkon, S-meter aj CW kľúčovanie boli na rádiu vyskúšané.\n\n- **Použite USB port.** Zobrazí sa ako sériový port a odpovedá pri akejkoľvek rýchlosti: menu 22 nastavuje rýchlosť iba pre zadný TTL CAT port.\n- **Nechajte Držať RTS vo vysokej úrovni a Držať DTR vo vysokej úrovni vypnuté** (v časti Pokročilé nastavenia). So zapnutými menu 32 a 33 rádio kľúčuje CW cez DTR a vysiela cez RTS.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.';
	@override String get kenwoodTroubleshootingTitle => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu';
	@override String get kenwoodTroubleshooting => 'Tento ovládač je overený na Kenwood TS-590SG a TS-480, QRP Labs QMX a QCX-mini a Elecraft KX2 a KX3. Zvyšok radu je napísaný podľa zverejnených CAT referencií, preto nám prosím dajte vedieť, ako to dopadlo, nech už to funguje alebo nie.\n\nAk rádio neodpovedá, takmer vždy ide o jedno z tohto:\n\n- **Rýchlosť musí zodpovedať** CAT menu rádia. Pri nezhode rádio posiela nezmysly alebo nič, ale nikdy chybu.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.\n- **Niektoré rádiá potrebujú mať CAT povolené** v menu, inak vôbec neodpovedajú.\n- **Rádiá Kenwood čakajú na RTS**: ich CAT port ho používa ako riadiaci signál (handshake), preto musí byť zapnuté Držať RTS vo vysokej úrovni (v časti Pokročilé nastavenia). Pripojenie nastavené predtým, než sa to predvolene zaplo, ho môže mať vypnuté. Na Digirigu alebo inom kábli, ktorý kľúčuje PTT cez RTS, ho vypnite, inak rádio vysiela.\n\n**Rovnakým protokolom komunikuje aj viacero SDR zariadení**, takže sa oplatí vyskúšať túto položku aj pre ne; rádiá Elecraft sú uvedené samostatne, pod Elecraft. Ak je frekvencia správna, ale mód je nesprávny alebo chýba, je to jediná časť, ktorá sa v rámci radu líši — aplikácia ho zisťuje z rádia a ak to nejde, opýta sa ho priamo, takže mód sa môže len oneskorovať.';
	@override String get statusConnected => 'Pripojené';
	@override String get statusLost => 'Odpojené';
	@override String get notConfigured => 'Nenakonfigurované';
	@override String get currentConfiguration => 'Aktuálna konfigurácia';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => 'Správy sa zaradia do poradia namiesto prerušenia';
	@override String get so2rQueueMessagesDescription => 'Pri dvoch rádiách správa pre jedno počká, kým druhé vysiela, namiesto toho, aby ho prerušila.';
	@override String get so2rSwitch => 'SO2R prepínač';
	@override String so2rSwitchBuiltIn({required Object radio}) => 'Vstavaný v ${radio}';
	@override String get so2rSwitchComputer => 'Tento počítač';
	@override String get so2rSwitchSettings => 'Nastavenia SO2R prepínača';
	@override String get so2rStereo => 'Stereo: rádio A vľavo, rádio B vpravo';
	@override String get so2rListenWhileTransmitting => 'Počas vysielania počúvať druhé rádio';
	@override String get noRadioBSelected => 'Nie je vybrané rádio B';
	@override String get radioMode => 'Mód rádia';
	@override String get keyerNotSupported => 'Aktuálne rádio to nepodporuje';
	@override String get catControlPreferences => 'Predvoľby CAT ovládania';
	@override String get chooseTransceiver => 'Vybrať rádio';
	@override String get configurationSection => 'Ďalšie podrobnosti';
	@override String get noTransceiverSelected => 'Nie je vybrané žiadne rádio';
	@override String makeMainVfo({required Object name}) => 'Použiť ${name} pre hlavné VFO';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		zero: 'Žiadne rádiá',
		one: '${count} rádio',
		few: '${count} rádiá',
		other: '${count} rádií',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} anténa',
		few: '${count} antény',
		other: '${count} antén',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} iné zariadenie',
		few: '${count} iné zariadenia',
		other: '${count} iných zariadení',
	);
	@override String get equipmentInventory => 'Inventár vybavenia';
	@override String get equipmentInUse => 'Ovládanie rádia';
	@override String get noTransceiver => 'Žiadne';
	@override String get peerRadioNotAvailable => 'Nedostupné';
	@override String peerRadioOnDevice({required Object device}) => 'Na ${device}';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} je na inom zariadení';
	@override String peerRadioElsewhereMessage({required Object device}) => 'Toto rádio je pripojené k ${device}. Jeho pripojenie a nastavenia sa konfigurujú na tom zariadení.';
	@override String get antennaInUse => 'Používaná anténa';
	@override String get loggedKey => 'Používaný kľúč';
	@override String get chooseLocationSource => 'Vybrať zdroj polohy';
	@override String locationFromThis({required Object name}) => 'Získavať polohu z ${name}';
	@override late final _Translations$settings$station$systemLocation$sk systemLocation = _Translations$settings$station$systemLocation$sk._(_root);
	@override String get scopeInUse => 'Spektrum z';
	@override String get scopeRadiosOwn => 'Vlastný scope rádia';
	@override String get split => 'Split';
	@override String get splitSwap => 'Vymeniť A/B';
	@override String get splitCopy => 'Kopírovať A do B';
	@override String get splitMode => 'Režim';
	@override String get splitNormal => 'Normálny';
	@override String get splitNormalDetail => 'Normálny (RX na A, TX a ladenie na B)';
	@override String get splitRunning => 'Run';
	@override String get splitRunningDetail => 'Run (RX a ladenie na A, TX na B)';
	@override String get secondReceiver => 'Druhý prijímač';
	@override String get secondReceiverFollows => 'Druhý prijímač sleduje';
	@override String get secondReceiverFollowsNothing => 'Nič, ladí sa samostatne';
	@override String get secondReceiverFollowsReceive => 'Prijímaciu frekvenciu';
	@override String get secondReceiverFollowsTransmit => 'Vysielaciu frekvenciu';
	@override String get keyInUse => 'CW kľúčovanie';
	@override String get phoneKeying => 'Hlasové kľúčovanie';
	@override String get phoneKeyingNone => 'Žiadne';
	@override String phoneKeyingRadio({required Object radio}) => 'Pamäte v ${radio}';
	@override String get phoneKeyingComputer => 'Zvuk v tomto počítači';
	@override String get phoneKeyingComputerWords => 'Zvuk a slová v tomto počítači';
	@override String get phoneKeyingOff => 'Hlasové kľúčovanie je vypnuté';
	@override String get computerVoiceSettings => 'Zvuk počítača';
	@override String get cwKeyingOptions => 'Možnosti CW kľúčovania';
	@override String get noneSelected => 'Žiadny';
	@override String get moreSettings => 'Ďalšie nastavenia';
	@override String get icomCivTroubleshootingTitle => 'Ak sa pre to isté rádio zobrazia dva sériové porty';
	@override String get icomCivTroubleshooting => 'Viaceré rádiá Icom, medzi nimi aj IC-705, poskytujú naraz **dva** sériové USB porty (Icom ich nazýva Port A a Port B), oba predvolene nastavené na CI-V. Ani táto aplikácia, ani váš OS ich inak nerozlíšia: rovnaké USB vendor/product ID sa jednoducho zobrazí dvakrát, niekedy tu s príponou `#2`. **Správny je zvyčajne Port A** — obvykle ten, ktorý váš OS alebo prehliadač uvádza ako prvý, a kde táto aplikácia dokáže porty rozlíšiť, označí ho ako odporúčaný. Ak príkazy odchádzajú, ale rádio nikdy neodpovie, skúste potom druhý port.';
	@override String get civAddressTroubleshootingTitle => 'Ak rádio vôbec neodpovedá';
	@override String get civAddressTroubleshooting => '- **CI-V adresa musí zodpovedať** menu rádia. Táto položka predvyplní adresu, s ktorou sa model dodáva, ale práve pri rádiu na zdieľanej CI-V zbernici sa zvykne meniť. Rámec odoslaný na nesprávnu adresu sa potichu ignoruje, čo vyzerá presne ako nefunkčný kábel.\n- **Rýchlosť musí zodpovedať** CI-V BAUD RATE rádia (pri USB CI-V USB Baud Rate). Nastavte na rádiu rovnaké číslo, aké je zobrazené tu, **nie Auto**. Pri Auto sa niektoré rádiá, medzi nimi aj IC-7300, pripoja a asi po minúte prestanú odpovedať.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **CI-V adresa musí zodpovedať** menu rádia. Táto položka predvyplní adresu, s ktorou sa model dodáva, ale práve pri rádiu na zdieľanej CI-V zbernici sa zvykne meniť. Rámec odoslaný na nesprávnu adresu sa potichu ignoruje, čo vyzerá presne ako nefunkčný kábel.\n${speed}\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.';
	@override String get icomUsbSpeedFollows => '- **Rýchlosť sa nenastavuje.** Cez USB toto rádio komunikuje takou rýchlosťou, akú používa počítač, a táto položka vždy používa 115200, rýchlosť, ktorú potrebuje scope.';
	@override String get ic7610UsbSpeed => '- **Nastavte CI-V USB Baud Rate na 115200**, rýchlosť, ktorú táto položka vždy používa, pretože ju potrebuje scope — **nie Auto**. Rádio nastavené na inú rýchlosť odpovedá mlčaním.';
	@override String get civTransceiveTitle => 'Ak aplikácia pomaly sleduje rádio';
	@override String get civTransceive => 'Ak aplikácii trvá niekoľko sekúnd, kým zobrazí zmenu frekvencie alebo módu urobenú na rádiu, zapnite na rádiu nastavenie **CI-V Transceive** (na väčšine súčasných modelov v SET > Connectors > CI-V). Keď je zapnuté, rádio hlási každú zmenu hneď, ako nastane. Keď je vypnuté, aplikácia zmenu uvidí až pri ďalšom dopyte, každých pár sekúnd.';
	@override String get ic7300Mk2Note => '\n- **IC-7300 MK2** sa dodáva s adresou `B6`, nie `94`, ktorá je tu predvyplnená — namiesto toho vyberte položku IC-7300 MK2.';
	@override String get ic705PortNote => '\n- **IC-705** poskytuje dva sériové USB porty, oba pomenované podľa rádia. CI-V je na **prvom** z nich, na ktorý výber portu ukazuje všade, kde ich dokáže rozlíšiť.';
	@override String get ic7760PortNote => '\n- **IC-7760** používa CI-V na **Port A** z dvoch sériových USB portov, ktoré poskytuje.';
	@override String get x6100PortNote => '\n- **X6100** používa CI-V na svojom porte **DEV** — druhom z dvoch sériových portov, ktoré poskytuje, a na ktorý výber portu ukazuje.';
	@override String get rigctldTroubleshootingTitle => 'Ak sa aplikácia nemôže pripojiť';
	@override String get rigctldTroubleshooting => 'Toto sa pripája k **démonu rigctld, ktorý spúšťate sami**, nie priamo k rádiu — s rádiom komunikuje backend Hamlib, ktorý podporuje stovky modelov.\n\n- **Démon už musí bežať**, napr. `rigctld -m 1035 -r /dev/ttyUSB0`. Číslo modelu vášho rádia zistíte pomocou `rigctl -l`.\n- **Z iného počítača** ho spustite s `-T 0.0.0.0`: predvolene rigctld prijíma pripojenia iba z počítača, na ktorom beží.\n- **Port** je 4532, pokiaľ ste démona nespustili s `-t`.\n- Ak po pripojení chýba frekvencia, zvyčajne to znamená, že sa k rádiu nedostane samotný démon. Otestujte ho pomocou `rigctl -m 2 f` na počítači, kde démon beží.';
	@override String get flrigTroubleshootingTitle => 'Ak sa aplikácia nemôže pripojiť';
	@override String get flrigTroubleshooting => 'Toto sa pripája k **programu flrig, ktorý spúšťate sami**, nie priamo k rádiu — flrig komunikuje s rádiom a podporuje väčšinu značiek a modelov.\n\n- **flrig už musí bežať** a mať nakonfigurované a pripojené rádio.\n- **Port** je 12345, pokiaľ ste ho nezmenili v konfigurácii flrig (Config → Setup → Server).\n- **Z iného počítača** sa uistite, že server flrig je dostupný. Počúva na všetkých rozhraniach, ale váš firewall s tým nemusí súhlasiť.\n- Ak po pripojení chýba frekvencia, zvyčajne to znamená, že sa k rádiu nedostane samotný flrig. Skontrolujte, či displej flrig sleduje ladenie rádia.';
	@override String get hrdTroubleshootingTitle => 'Ak sa aplikácia nemôže pripojiť';
	@override String get hrdTroubleshooting => 'Toto sa pripája k **Rig Control z Ham Radio Deluxe, ktorý beží na vašom počítači**, nie priamo k rádiu — HRD komunikuje s rádiom.\n\n- **Rig Control už musí bežať** a byť pripojený k rádiu.\n- **Jeho IP server musí byť zapnutý.** Rig Control komunikuje s inými programami iba cez neho.\n- **Port** je 7809, pokiaľ ste ho nezmenili v nastaveniach IP servera.\n- **Z iného počítača** sa uistite, že váš firewall pripojenie prepustí.\n\nTáto položka bola napísaná podľa zverejnených popisov protokolu HRD a s HRD sa zatiaľ nevyskúšala. Ak funguje len napoly, oplatí sa to nahlásiť.';
	@override String get n3fjpTroubleshootingTitle => 'Ak sa aplikácia nemôže pripojiť';
	@override String get n3fjpTroubleshooting => 'Toto sa pripája k **logovaciemu programu N3FJP, ktorý beží na vašom počítači**, nie priamo k rádiu — N3FJP komunikuje s rádiom.\n\n- **API programu musí byť zapnuté**: Settings → Application Program Interface, zaškrtnite **TCP API Enabled**.\n- **Port** je 1100, pokiaľ ste ho tam nezmenili.\n- **N3FJP musí mať nastavené rozhranie k rádiu**, aby mohol rádio sledovať alebo ladiť. Bez neho hlási iba to, čo sa zadá do jeho vstupného okna.\n- N3FJP hlási iba pásmo, mód a frekvenciu: žiadny výkon ani stav vysielania.\n\nTáto položka bola napísaná podľa zverejneného API N3FJP a s N3FJP sa zatiaľ nevyskúšala. Ak funguje len napoly, oplatí sa to nahlásiť.';
	@override String get commanderTroubleshootingTitle => 'Ak sa aplikácia nemôže pripojiť';
	@override String get commanderTroubleshooting => 'Toto sa pripája k **DXLab Commander, ktorý beží na vašom počítači**, nie priamo k rádiu — Commander komunikuje s rádiom.\n\n- **Commander už musí bežať** a byť pripojený k rádiu.\n- **Jeho sieťová služba musí byť zapnutá**: tlačidlo **Net Serv** na paneli Radio v okne Configuration programu Commander.\n- **Port** je 52002, tretí port bloku, ktorý začína na **Base Port** v Net Serv (52000, pokiaľ ste ho nezmenili).\n- **Z iného počítača** sa uistite, že váš firewall pripojenie prepustí.\n\nTáto položka bola napísaná podľa zverejnených TCP správ programu Commander a s Commanderom sa zatiaľ nevyskúšala. Ak funguje len napoly, oplatí sa to nahlásiť.';
	@override String get ic705TroubleshootingTitle => 'Ak rádio vôbec neodpovedá';
	@override String get ic705Troubleshooting => 'Rádio má **jedinú** reláciu diaľkového ovládania. Keď sa prihlásenie ignoruje, takmer vždy ju používa niečo iné.\n\n- **Zatvorte všetkých ostatných klientov.** wfview alebo RS-BA1 pripojený k tomu istému rádiu drží túto jedinú reláciu a prihlásenie odtiaľto sa dovtedy jednoducho ignoruje.\n- **Skontrolujte sieťové nastavenia rádia.** WLAN musí byť zapnutá, rádio musí byť v tej istej sieti a jeho funkcia diaľkového ovládania (Network) musí byť povolená.\n- **Porty musia zodpovedať** portom Control Port a Serial Port (UDP) rádia alebo portom, ktoré sú na ne presmerované. Nesprávny port odpovedá mlčaním, rovnako ako vypnuté rádio.\n- **Vypnite a zapnite WLAN rádia**, ak sa zasekne. Spoľahlivo to uvoľní reláciu zaseknutú v rádiu.\n\n**Nesprávne heslo rádio výslovne odmietne**, neodpovie mlčaním. Ak ste sa dostali sem, a nie k správe „odmietnuté“, problém nie je v hesle.';
	@override String get icomLanTroubleshooting => 'Rádio má **jedinú** reláciu diaľkového ovládania. Keď sa prihlásenie ignoruje, takmer vždy ju používa niečo iné.\n\n- **Zatvorte všetkých ostatných klientov.** wfview, RS-BA1 alebo Remote Utility od Icomu pripojený k tomu istému rádiu drží túto jedinú reláciu a prihlásenie odtiaľto sa dovtedy jednoducho ignoruje.\n- **Skontrolujte sieťové nastavenia rádia.** Jeho port LAN musí byť pripojený k tej istej sieti ako toto zariadenie, jeho **Network Control** musí byť zapnuté a používateľské meno a heslo musia byť v rádiu nastavené ako sieťový používateľ.\n- **Porty musia zodpovedať** portom Control Port a Serial Port (UDP) rádia alebo portom, ktoré sú na ne presmerované. Nesprávny port odpovedá mlčaním, rovnako ako vypnuté rádio.\n- **Ak sa pripojí, ale nikdy neodpovie**, adresa CI-V tu musí zodpovedať menu CI-V ADDRESS rádia. Táto položka vopred vyplní adresu, s ktorou sa model dodáva.\n- **Vypnite a zapnite rádio**, ak sa zasekne.';
	@override String get statusStale => 'Neodpovedá';
	@override String get statusDisconnected => 'Nepripojené';
	@override String get statusConnecting => 'Pripája sa…';
	@override String get statusDisconnecting => 'Odpája sa…';
	@override String get statusError => 'Pripojenie zlyhalo';
	@override String get currentRadioSettings => 'Aktuálne nastavenia rádia';
	@override String get antennaBands => 'Pásma';
	@override String get antennaType => 'Typ antény';
	@override String get antennaTypeRequired => 'Vyberte typ antény';
	@override late final _Translations$settings$station$antennaTypes$sk antennaTypes = _Translations$settings$station$antennaTypes$sk._(_root);
	@override String get keyType => 'Typ kľúča';
	@override String get keyTypeRequired => 'Vyberte typ kľúča';
	@override late final _Translations$settings$station$keyTypes$sk keyTypes = _Translations$settings$station$keyTypes$sk._(_root);
	@override String get softwareIntermediaries => 'Sprostredkujúci softvér';
	@override String get otherBrands => 'Iné značky';
	@override String get otherEquipment => 'Iné vybavenie (antény, kľúče atď.)';
	@override String get developmentTools => 'Vývojárske nástroje';
	@override String get newAntenna => 'Nová anténa';
	@override String get newKey => 'Nový kľúč';
	@override String get newKeyer => 'WinKeyer (K1EL alebo kompatibilný)';
	@override String get newMidiController => 'MIDI kontrolér';
	@override String get newGpsReceiver => 'GPS prijímač (USB, sériový alebo sieťový)';
	@override String get newGpsd => 'gpsd (GPS démon)';
	@override late final _Translations$settings$station$midi$sk midi = _Translations$settings$station$midi$sk._(_root);
	@override String keyViaRadio({required Object radio}) => 'CAT kľúčovač v ${radio}';
	@override String keyOnDevice({required Object device}) => 'Kľúč na ${device}';
	@override String get trackStationInfo => 'Zaznamenávať informácie o stanici pre každé QSO';
	@override String get includeStationInfoInAdif => 'Zahrnúť do exportov ADIF';
	@override String get whatToTrack => 'Čo zaznamenávať?';
	@override String get trackFieldRig => 'Rádio';
	@override String get trackFieldPower => 'Výkon';
	@override String get watts => 'Watty';
	@override String get trackFieldAntenna => 'Anténa';
	@override String get trackFieldKey => 'Telegrafný kľúč';
	@override String get placeholderConnectDelay => 'Oneskorenie pripojenia (ms)';
	@override String get placeholderConnectDelayDescription => 'Ako dlho trvá simulovaný handshake. Pri prázdnej hodnote alebo 0 sa pripojí okamžite.';
	@override String get placeholderDropAfter => 'Odpojiť po (sekundách)';
	@override String get placeholderDropAfterDescription => 'Pripojenie samo zatvorí, aby sa vyskúšalo opätovné pripojenie. Pri prázdnej hodnote alebo 0 sa nikdy neodpojí.';
	@override String get placeholderFailConnect => 'Vždy zlyhať pri pripájaní';
	@override String get placeholderConnectFailure => 'Toto vybavenie má nastavené odmietnuť pripojenie';
	@override String get placeholderFreq => 'Frekvencia (kHz)';
	@override String get placeholderFreqDescription => 'Kde toto rádio začína. Potom hlási to, na čo ho aplikácia naladí.';
	@override String get placeholderMode => 'Mód';
	@override String get placeholderModeDescription => 'Mód, v ktorom toto rádio začína, napr. USB, CW, FT8.';
	@override String get placeholderPower => 'Výkon (watty)';
	@override String get placeholderPurpose => 'Toto rádio použite na to, aby sa pri logovaní zaznamenávalo, ktoré rádio práve používate';
	@override String get placeholderReplyDelay => 'Oneskorenie odpovede (ms)';
	@override String get placeholderReplyDelayDescription => 'Ako dlho trvá tomuto rádiu nahlásiť zmenu. Pri prázdnej hodnote alebo 0 odpovie okamžite.';
	@override String get cwKeyerField => 'CAT CW kľúčovač';
	@override String get cwKeyerFieldDescription => 'Či toto rádio kľúčuje CW z textu cez CAT. Vypnuté pre rádio, ktoré aplikácia nepozná.';
	@override String get voiceMemories => 'Hlasové pamäte';
	@override String get voiceMemoriesDescription => 'Koľko hlasových pamätí prehráva rádio cez CAT. 0 znamená žiadne.';
	@override String get voiceMemoriesInvalid => 'Celé číslo, 0 alebo viac';
	@override String get provides => 'Poskytuje';
	@override String get providesScope => 'Scope pásma';
	@override String get providesKeyer => 'CW kľúčovač';
	@override String get providesVoice => 'Hlasový kľúčovač';
	@override String get providesSwitch => 'Anténny prepínač';
	@override String get providesRotator => 'Rotátor';
	@override String get providesAudioMixer => 'Zvukový mixér';
	@override String get providesSo2rController => 'SO2R kontrolér';
	@override String get providesAntenna => 'Anténa';
	@override String get providesKey => 'Telegrafný kľúč';
	@override String get yaesuMeterCapture => 'Zaznamenávať hodnoty meračov';
	@override String get yaesuBinaryMeterCaptureDescription => 'Počas vysielania číta merač výstupného výkonu rádia a príznak vysokého PSV a surové hodnoty vypisuje do logu. Slúži na zostavenie stupnice, ktorú Yaesu nezverejňuje — hodnoty sa nezobrazujú ako merače.';
	@override String get kenwoodMeterCaptureDescription => 'Počas príjmu číta S-meter rádia, počas vysielania jeho merače výkonu, PSV, COMP a ALC, a surové hodnoty vypisuje do logu. Slúži na zostavenie stupníc, ktoré Kenwood nezverejňuje.';
	@override String get yaesuMeterCaptureDescription => 'Počas vysielania číta merače PO, PSV a ALC rádia a surové hodnoty vypisuje do logu. Slúži na zostavenie stupnice, ktorú Yaesu nezverejňuje — hodnoty sa nezobrazujú ako merače.';
	@override String get telemetryInterval => 'Interval čítania meračov (ms)';
	@override String get telemetryIntervalDescription => 'Ako často čítať merače rádia počas vysielania. Ak necháte prázdne, použije sa najkratší interval, aký toto pripojenie zvládne, najviac 200 ms.';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => 'Celý počet milisekúnd, ${min} až ${max}';
	@override String get pollInterval => 'Interval dopytovania v nečinnosti (ms)';
	@override String pollIntervalDescription({required Object fallback}) => 'Ako často sa pýtať rádia na frekvenciu a mód, keď sa ani jedno nemení. Ak necháte prázdne, použije sa ${fallback} ms.';
	@override String pollIntervalInvalid({required Object min, required Object max}) => 'Celý počet milisekúnd, ${min} až ${max}';
	@override String get ratedPower => 'Menovitý výkon (W)';
	@override String get ratedPowerDescription => 'Výkon, ktorý toto rádio dáva pri plnom vybudení. Jeho SDR program nastavuje výkon ako podiel z neho. Ak necháte prázdne, použije sa 100 W.';
	@override String ratedPowerInvalid({required Object max}) => 'Celý počet wattov, 1 až ${max}';
	@override String get advancedSettings => 'Pokročilé nastavenia';
	@override String get placeholderSwr => 'Hodnota PSV';
	@override String get placeholderSwrDescription => 'Čo toto rádio hlási na merači PSV počas vysielania. Nad 1,8 panel upozorní.';
	@override String get placeholderSwrInvalid => 'Číslo, 1 alebo viac';
	@override String get keyerNone => 'Žiadny';
	@override String get cwDialect => 'Dialekt kľúčovania CW';
	@override String get cwDialectDescription => 'Akú podobu príkazu KY toto rádio prijíma. Žiadny znamená bez kľúčovania CW cez CAT.';
	@override String get cwDialectKenwood => 'Kenwood (KY, doplnené na 24)';
	@override String get cwDialectElecraft => 'Elecraft (KY text)';
	@override String get voiceDialect => 'Dialekt hlasového kľúčovača';
	@override String get voiceDialectDescription => 'Ako toto rádio prehráva hlasové pamäte cez CAT. Žiadny znamená bez hlasových pamätí cez CAT. Pri zvolenom dialekte bez zadaného počtu platí predvolený počet dialektu.';
	@override String get voiceDialectPb => 'Kenwood (PB, štýl TS-590)';
	@override String get voiceDialectK4 => 'Elecraft K4 (PB a DA)';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3 (stlačenia tlačidiel)';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S s KDVR3 (stlačenia tlačidiel)';
	@override String get placeholderDiagnostic => 'Simulované';
	@override String get placeholderWholeNumberInvalid => 'Musí byť celé číslo, 0 alebo viac';
	@override String get placeholderFreqInvalid => 'Musí byť frekvencia v kHz, väčšia ako nula';
	@override String get placeholderModeInvalid => 'Musí byť názov módu, napr. USB, CW, FT8';
	@override String get simulatedSwitchAntennas => 'Antény';
	@override String get simulatedSwitchRadios => 'Porty pre rádiá';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => 'Celé číslo, ${min} až ${max}';
	@override String get switchLayout => 'Rozloženie';
	@override String get switchLayoutDescription => 'Na ktorú stranu prepínača sú pripojené vaše rádiá.';
	@override String get switchLayoutRequired => 'Vyberte, ako je prepínač zapojený';
	@override String switchCommandRefused({required Object command, required Object code}) => 'Prepínač odmietol „${command}“ (chyba ${code})';
	@override String get switchBusyTransmitting => 'Tento port vysiela — anténa sa nezmenila';
	@override String get switchNoAntenna => 'Žiadna';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => 'Antény: ${antennas}, rádiá: ${radios}';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => 'Antény: ${antennas}, 1 rádio';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 anténa, rádiá: ${radios}';
	@override String get switchCommonPort => 'Spoločný';
	@override String get dcnAddress => 'Adresa zariadenia';
	@override String get dcnAddressDescription => 'Adresa nastavená na DIP prepínačoch modulu. Modul koaxiálneho relé sa z výroby dodáva s adresou 2.';
	@override String get dcnAddressRequired => 'Musí byť adresa zariadenia od 1 do 99';
	@override String switchPortLabel({required Object port}) => 'Port ${port}';
	@override String get switchPortAutoHint => 'sleduje údaje o pásme';
	@override String get switchPortTransmittingHint => 'vysiela — teraz sa nedá zmeniť';
	@override String get switchCurrentStateHeader => 'Aktuálny stav';
	@override String get switchCurrentStateDescription => 'Na ktorej anténe je práve teraz každý port pre rádio. Zmeny sa prejavia okamžite.';
	@override String get switchWiringHeader => 'Zapojenie';
	@override String get switchWiringDescription => 'Pomenujte každý anténny port tak, ako ho poznáte, a vyberte, ktorá z vašich antén je naň pripojená.';
	@override String get switchPortNamePlaceholder => 'Váš názov preň';
	@override String get switchPortAntenna => 'Anténa';
	@override String get switchPortInhibitedHint => 'vysielanie zablokované';
	@override String get rotatorAxes => 'Osi';
	@override String get rotatorAxesDescription => 'Či sa rotátor otáča iba v azimute, alebo aj v elevácii (G-5500 alebo podobný).';
	@override String get rotatorAxesAzimuth => 'Iba azimut';
	@override String get rotatorAxesAzimuthElevation => 'Azimut a elevácia';
	@override String get rotatorAzimuthOffset => 'Posun azimutu';
	@override String get rotatorAzimuthOffsetDescription => 'Koľko stupňov pripočítať k hodnote kontroléra, keď jeho nula nie je skutočný sever. Otáčanie sa podľa toho opraví.';
	@override String get rotatorElevationOffset => 'Posun elevácie';
	@override String get rotatorAzimuthMin => 'Najnižší azimut';
	@override String get rotatorAzimuthMax => 'Najvyšší azimut';
	@override String get rotatorAzimuthMaxDescription => 'V stupňoch samotného kontroléra. Nad 360 pre rotátor s presahom, ktorý sa potom otáča kratšou cestou.';
	@override String get rotatorElevationMin => 'Najnižšia elevácia';
	@override String get rotatorElevationMax => 'Najvyššia elevácia';
	@override String get rotatorElevationMaxDescription => 'V stupňoch samotného kontroléra. Nad 90 pre rotátor, ktorý sa preklápa.';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => 'Celé stupne, ${min} až ${max}';
	@override String get rotatorLimitsInvalid => 'Dolná hranica musí byť nižšia ako horná';
	@override String get rotatorPollInterval => 'Interval dopytovania (ms)';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'Ako často sa pýtať rotátora, kam mieri. Ak necháte prázdne, použije sa ${fallback} ms.';
	@override String get rotatorAxesRequired => 'Vyberte, v ktorých osiach sa rotátor otáča';
	@override String get rotatorRefused => 'Kontrolér odmietol príkaz. Skontrolujte, či je nastavený na režim GS-232.';
	@override String get buddihexStuck => 'Stožiar sa prestal otáčať skôr, ako dosiahol naposledy zadanú polohu. Skontrolujte, či mu niečo neprekáža, a potom ho otočte o viac ako 5° od aktuálnej polohy, aby sa to zrušilo.';
	@override String get buddihexCompassMissing => 'Kontrolér rotátora nenachádza svoj kompas. Skontrolujte zapojenie kompasu k doske kontroléra.';
	@override String get buddihexCompassNotReady => 'Kompas rotátora ešte nie je pripravený. Ak to nezmizne, vypnite a zapnite kontrolér.';
	@override String get buddihexCompassCalibration => 'Kompas rotátora pri spustení kontroléra neprešiel kontrolou kalibrácie. Vypnite a zapnite kontrolér, aby sa skontroloval znova.';
	@override String get buddihexFault => 'Kontrolér rotátora hlási poruchu kompasu.';
	@override String get buddihexTroubleshooting => 'Kontrolér rotátora BuddiHex odpovedá cez WiFi na UDP porte 4210:\n\n- **Vo vlastnej WiFi sieti**, ktorú vytvára, kým nie je nastavený (s názvom ESP- a šiestimi písmenami a číslicami), má adresu 192.168.4.1. Najskôr k tejto sieti pripojte toto zariadenie.\n- **Vo vašej WiFi**, keď ju zadáte na webovej stránke kontroléra, použite adresu, ktorú mu pridelil váš router: v jeho zozname zariadení sa kontrolér volá ESP- a tých istých šesť písmen a číslic.\n- **Po každom zapnutí kalibrujte azimut**: nasmerujte anténu na skutočný sever a potom na webovej stránke kontroléra stlačte Calibrate North. Po vypnutí kalibráciu zabudne a dovtedy hlási magnetický azimut kompasu.\n- **Na Macu, iPhone alebo iPade** potrebuje Ham2K Power Logger prístup k lokálnej sieti (Nastavenia → Súkromie a bezpečnosť → Lokálna sieť).';
	@override String rotctldRefused({required Object code}) => 'rotctld odmietol príkaz (chyba Hamlib ${code}).';
	@override String rotctldReadFailed({required Object code}) => 'rotctld nedokázal zistiť, kam rotátor mieri (chyba Hamlib ${code}).';
	@override String rotctldPastLimits({required Object code}) => 'rotctld odmietol tento azimut, pretože je mimo limitov rotátora (chyba Hamlib ${code}). Skontrolujte limity, s ktorými bol rotctld spustený.';
	@override String rotctldTimedOut({required Object code}) => 'rotctld nedostal od rotátora odpoveď (chyba Hamlib ${code}). Skontrolujte pripojenie rotátora k počítaču, na ktorom beží rotctld.';
	@override String get rotctldUnreadable => 'Na tomto porte niečo odpovedá, ale nie tak ako rotctld. Skontrolujte hostiteľa a port.';
	@override String get rotctldTroubleshooting => 'Toto sa pripája k **démonu rotctld, ktorý spúšťate sami**, nie priamo k rotátoru — backend Hamlibu komunikuje s kontrolérom a podporuje väčšinu z nich.\n\n- **Démon už musí bežať**, napr. `rotctld -m 601 -r /dev/ttyUSB0` pre GS-232A. Číslo modelu vášho kontroléra zistíte pomocou `rotctl -l`.\n- **Z iného počítača** povoľte port 4533 vo firewalle počítača s démonom. rotctld počúva na všetkých adresách, pokiaľ nebol spustený s `-T`.\n- **Port** je 4533, pokiaľ ste démona nespustili s `-t`.\n- **PstRotator** odpovedá tiež, ak má ako tracker vybraný **Gpredict** a zapnuté Tracking.\n- Otáčanie ide len po limity, ktoré rotctld vynucuje a sám hlási — nastavte ich pri jeho spustení pomocou `-C min_az=…,max_az=…`. Posuny tu slúžia pre kontrolér, ktorého nula nie je skutočný sever.';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} zariadenie',
		few: '${count} zariadenia',
		other: '${count} zariadení',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => 'Hľadanie satelitov';
	@override String gpsSearchingWith({required Object satellites}) => 'Hľadanie · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} satelit',
		few: '${count} satelity',
		other: '${count} satelitov',
	);
	@override String get everywareUser => 'Používateľ';
	@override String get everywareUserDescription => 'Iba ak server vyžaduje prihlásenie. Inak nechajte prázdne.';
	@override String get everywarePassword => 'Heslo';
	@override String get everywareNeedsLogin => 'Tento server vyžaduje používateľa a heslo.';
	@override String get everywareLoginRefused => 'Server odmietol tohto používateľa a heslo.';
	@override String get everywareServerOffline => 'Najskôr pripojte jeho server Everyware.';
	@override String get everywareRotorUnreachable => 'Server sa nedostane ku kontroléru tohto rotátora.';
	@override String get everywareDeviceGone => 'Server už toto zariadenie nemá.';
	@override String get everywareNoDirectionOpen => 'Všetky smery sú zablokované iným prepínačom.';
	@override String everywarePositionLocked({required Object position}) => 'Poloha ${position} je zablokovaná iným prepínačom.';
	@override String get everywareDevicesHeader => 'Zariadenia';
	@override String get everywareDevicesDescription => 'Každé zapnuté sa stane samostatným vybavením, v tomto zozname aj v každom paneli. Vypnutím ho odstránite.';
	@override String get everywareDevicesDisconnected => 'Pripojte sa, aby ste videli rotátory a prepínače tohto servera.';
	@override String get everywareDevicesLastSeen => 'Nepripojené: toto mal server pri poslednom pripojení.';
	@override String get everywareKindRotor => 'Rotátor';
	@override String get everywareKindSwitch => 'Prepínač';
	@override String get everywareKindMap => 'Smerový prepínač';
	@override String get everywareKindBand => 'Pásmový prepínač';
	@override String get everywareKindBank => 'Sada zap./vyp. prepínačov, zatiaľ nepodporovaná';
	@override String get everywareKindStack => 'Stack, zatiaľ nepodporovaný';
	@override String get everywareFollowHeader => 'Automatické prepínanie';
	@override String get everywareFollowRadio => 'Sledované rádio';
	@override String get everywareFollowRadioA => 'Rádio A';
	@override String get everywareFollowRadioB => 'Rádio B (SO2R)';
	@override String get everywareFollowBand => 'Sledovať pásmo rádia';
	@override String get everywareFollowBandDescription => 'Pri každej zmene frekvencie hlavného rádia vyberie polohu, ktorá ju pokrýva. Ostatní, ktorí stanicu zdieľajú, vidia prepnutie tiež.';
	@override String get everywareFollowBearing => 'Smerovať na stanicu, s ktorou pracujete';
	@override String get everywareFollowBearingDescription => 'Pri každej zmene stanice v poli volacieho znaku vyberie smer, ktorý k nej mieri najpresnejšie. Ostatní, ktorí stanicu zdieľajú, vidia prepnutie tiež.';
	@override String get everywareTroubleshooting => 'Pripája sa k **serveru GH Everyware**, programu, ktorý cez sieť zdieľa rotátory a prepínače Green Heron danej stanice.\n\n- **Port** je 17220, pokiaľ server nebol nastavený na iný. Zvonka siete stanice musí router presmerovať tento port na počítač so serverom.\n- **Používateľ a heslo** len vtedy, keď má server zapnuté overovanie používateľov. Inak nechajte obe polia prázdne.\n- **Server prijme len obmedzený počet klientov**, štyroch, ak nie je nastavené inak. Keď je plný, zatvorte iného klienta a pripojte sa znova.\n- Po pripojení zaškrtnite v časti **Zariadenia** rotátory a prepínače, ktoré chcete. Každý sa stane samostatným vybavením, v tomto zozname aj v každom paneli.\n- **Stanicu môžu zdieľať aj iní operátori.** Keď tu otočíte rotátor alebo prepnete anténu, zmení sa to pre všetkých.';
	@override String get pstRotatorTroubleshooting => 'PstRotator odpovedá, až keď je na to nastavený, inak mlčí:\n\n- **Zapnite UDP Control** v menu Setup programu PstRotator.\n- **Nastavte rovnaký port**: Communication → UDP Control Port, 12000, ak ste ho nezmenili. PstRotator odpovedá na nasledujúcom porte (12001), ktorý musí byť na tomto zariadení voľný.\n- **Pripojte PstRotator k jeho kontroléru.** Kým nie je pripojený, cez UDP neodpovedá vôbec.\n- **Povoľte ho vo firewalle** na PC, kde beží PstRotator, aj na tomto zariadení, ktoré odpovede prijíma.\n- **Na Macu, iPhone alebo iPade** potrebuje Ham2K Power Logger prístup k lokálnej sieti (Nastavenia → Súkromie a bezpečnosť → Lokálna sieť).';
	@override String rotatorCurrentStateHeader({required Object position}) => 'Aktuálny stav: ${position}';
	@override String get rotatorDisconnected => 'odpojený';
	@override String rotatorAzimuthReading({required Object degrees}) => '${degrees}° azimut';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '${degrees}° az';
	@override String rotatorElevationReading({required Object degrees}) => '${degrees}° elevácia';
	@override String rotatorElevationReadingShort({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNoReading => 'Čaká sa, kým kontrolér nahlási svoju polohu…';
	@override String get rotatorNotResponding => 'neodpovedá';
	@override String rotatorHeldAtLimit({required Object heading}) => 'Otáča sa na ${heading}, až kam to dovolia limity tohto rotátora';
	@override String get rotatorTargetAzimuth => 'Otočiť na azimut';
	@override String get rotatorTargetAzimuthShort => 'Otočiť na az';
	@override String get rotatorTargetElevation => 'Otočiť na eleváciu';
	@override String get rotatorTargetElevationShort => 'Otočiť na el';
	@override String get rotatorAzimuthInvalid => 'Musí byť 0 až 360';
	@override String get rotatorElevationInvalid => 'Musí byť 0 až 180';
	@override String get rotatorTurn => 'Otočiť';
	@override String get rotatorStop => 'Zastaviť';
	@override String get amplifierDisconnected => 'Odpojený';
	@override String get amplifierOperate => 'Operate';
	@override String get amplifierStandby => 'Standby';
	@override String amplifierAntenna({required Object port}) => 'Ant ${port}';
	@override String get amplifierLevelLow => 'Nízky';
	@override String get amplifierLevelMid => 'Stredný';
	@override String get amplifierLevelHigh => 'Vysoký';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W, PSV ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => 'bez pásma';
	@override String amplifierAlarmLine({required Object alarm}) => 'Alarm: ${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model}: ${reading}';
	@override String get amplifierOff => 'Vypnutý alebo neodpovedá';
	@override String get amplifierWaiting => 'Čaká sa na hlásenie koncového stupňa…';
	@override String get amplifierHeldOn => 'Tento počítač ho drží zapnutý. Kým to trvá, jeho vlastný vypínač ho nevypne: použite Vypnúť.';
	@override String get amplifierKeyOperate => 'Operate';
	@override String get amplifierKeyStandby => 'Standby';
	@override String get amplifierKeyTune => 'Ladiť';
	@override String get amplifierKeyAntenna => 'Anténa';
	@override String get amplifierKeyInput => 'Vstup';
	@override String get amplifierKeyLevel => 'Úroveň výkonu';
	@override String get amplifierKeyBandDown => 'Pásmo dole';
	@override String get amplifierKeyBandUp => 'Pásmo hore';
	@override String get amplifierPowerOn => 'Zapnúť';
	@override String get amplifierPowerOff => 'Vypnúť';
	@override String get amplifierPowerUnsupported => 'Cez toto pripojenie sa koncový stupeň zapnúť nedá. Na to treba linku DTR vlastného portu koncového stupňa, a to na počítači.';
	@override String get amplifierPowerFailed => 'Port nezmenil stav linky DTR.';
	@override String get amplifierPowerDisconnected => 'Nie je pripojené, preto sa koncovému stupňu nič neodoslalo.';
	@override late final _Translations$settings$station$amplifierWarnings$sk amplifierWarnings = _Translations$settings$station$amplifierWarnings$sk._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$sk amplifierAlarms = _Translations$settings$station$amplifierAlarms$sk._(_root);
	@override String get configUnreadable => 'Uložené nastavenia tohto rádia sa nepodarilo prečítať. Otvorte jeho nastavenia a zadajte ich znova, alebo ho odstráňte a pridajte znova.';
	@override String get serialUnavailableHere => 'Sériové porty nie sú na iPhone ani iPade k dispozícii. Pripojte toto rádio cez Bluetooth alebo sieť.';
	@override String get transportUnavailableHere => 'Pripojenie tohto rádia nie je na tomto zariadení k dispozícii.';
	@override String get autoConnectHeld => 'Táto aplikácia prestala odpovedať, keď sa naposledy pripájala k tomuto rádiu, preto sa tentoraz nepripojila sama. Stlačte Pripojiť a skúste to znova.';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$sk extends Translations$settings$offlineData$en {
	_Translations$settings$offlineData$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Offline dáta';
	@override String get noFiles => 'Žiadne dátové súbory';
	@override String get noFilesDescription => 'Povoľte rozšírenia aktivít alebo vyhľadávania a ich offline dáta sa budú sťahovať sem.';
	@override String get refresh => 'Obnoviť';
	@override String get refreshing => 'Obnovovanie…';
	@override String get updateAll => 'Aktualizovať všetko';
	@override String get updatingAll => 'Aktualizácia všetkých dátových súborov…';
	@override String get neverDownloaded => 'Nikdy nestiahnuté';
	@override String get updatedJustNow => 'Aktualizované práve teraz';
	@override String updatedDaysAgo({required Object days}) => 'Aktualizované pred ${days} d';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => 'Aktualizované pred ${days} d ${hours} h';
	@override String updatedHoursAgo({required Object hours}) => 'Aktualizované pred ${hours} h';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => 'Aktualizované pred ${hours} h ${minutes} min';
	@override String updatedMinutesAgo({required Object minutes}) => 'Aktualizované pred ${minutes} min';
	@override String lastDownloadRefused({required Object imported, required Object existing}) => 'Posledné stiahnutie obsahovalo iba ${imported} z ${existing} záznamov a nebolo použité. Obnovením ho prijmete.';
	@override String get extensionsSection => 'Rozšírenia';
}

// Path: settings.profiles
class _Translations$settings$profiles$sk extends Translations$settings$profiles$en {
	_Translations$settings$profiles$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get notSet => 'Nenastavené';
	@override String get personalInfo => 'Osobné údaje';
	@override String get personalInfoNote => 'Môžu byť zahrnuté do vygenerovaných denníkov, ak sú potrebné pri ich odovzdávaní';
	@override String get name => 'Meno';
	@override String get email => 'E-mail';
	@override String get club => 'Klub';
	@override String get arrlSection => 'ARRL sekcia';
	@override String get racSection => 'RAC sekcia';
	@override String get section => 'Sekcia';
}

// Path: settings.search
class _Translations$settings$search$sk extends Translations$settings$search$en {
	_Translations$settings$search$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get clear => 'Vymazať';
	@override String get hint => 'Hľadať v nastaveniach';
}

// Path: settings.developer
class _Translations$settings$developer$sk extends Translations$settings$developer$en {
	_Translations$settings$developer$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => 'Povoliť upozornenia pre vývojárov, ladiace logy a nástroje.';
	@override String get experiments => 'Experimenty';
	@override String get showIdleMetrics => 'Zobraziť metriky nečinnosti';
	@override String get showIdleMetricsDescription => 'V stavovom riadku zobrazovať, ako veľmi bolo prostredie rozšírení za poslednú sekundu nečinné. Ťuknutím zobrazíte 10- a 60-sekundové priemery.';
	@override String idleMetricsReadout({required Object percent}) => '${percent}% nečinné';
	@override String get idleMetricsAverages => 'Priemer nečinnosti:';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}s ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} zapnutý',
		few: '${count} zapnuté',
		other: '${count} zapnutých',
	);
	@override String get patchTrack => 'Vetva aktualizácií kódu';
	@override String get patchTrackDescription => 'Vetva aktualizácií kódu cez internet, ktorú toto zariadenie sleduje. Odvážnejšie vetvy dostávajú opravy skôr, ale menej otestované. Aktualizácie kódu sa uplatnia pri ďalšom reštarte.';
	@override String get trackStable => 'Stabilná';
	@override String get trackUnstable => 'Nestabilná';
	@override String get trackBleeding => 'Najnovšie aktualizácie';
	@override String checkingTrack({required Object track}) => 'Hľadá sa aktualizácia kódu vo vetve „${track}“…';
	@override String get patchDownloaded => 'Aktualizácia kódu stiahnutá — reštartujte aplikáciu, aby sa uplatnila.';
	@override String noNewPatch({required Object track}) => 'Žiadna nová aktualizácia kódu vo vetve „${track}“.';
	@override String get noPatchInstalled => 'Nie je nainštalovaná žiadna aktualizácia kódu — beží vydaná binárka.';
	@override String runningPatch({required Object patch}) => 'Beží aktualizácia kódu č. ${patch}.';
	@override String get deepLinks => 'Priame odkazy';
	@override String get registerUrlSchemes => 'Registrovať schémy URL';
	@override String get registerUrlSchemesDescription => 'Odkazy com.ham2k:// budú otvárať túto kópiu aplikácie';
	@override String get registerUrlSchemesDone => 'Táto kópia teraz otvára odkazy com.ham2k://';
	@override String registerUrlSchemesFailed({required Object error}) => 'Nepodarilo sa zaregistrovať: ${error}';
	@override String get diagnostics => 'Diagnostika';
	@override String get importExport => 'Import / Export';
	@override String get systemInformation => 'Informácie o systéme';
	@override String get appVersion => 'Verzia aplikácie';
	@override String get dataFolder => 'Priečinok s údajmi';
	@override String get worktree => 'Worktree';
	@override String get launchedAt => 'Spustené';
	@override String get loading => '(načítavanie…)';
	@override String get panelLoadFailed => 'Tento panel nastavení sa nepodarilo načítať.';
	@override String get extDevServer => 'Vývojový server rozšírení';
	@override String get extensionSettings => 'Nastavenia rozšírení';
	@override String get extDevServerDescription => 'Načítavať rozšírenia z vývojového servera vo vašej sieti a znova ich načítať pri každom uložení.';
	@override String get extDevServerAddress => 'Adresa servera';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => 'Pripojiť';
	@override String get extDevServerDisconnect => 'Odpojiť';
	@override String get extDevServerConnecting => 'Pripája sa…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Poskytuje sa ${count} rozšírenie: ${keys}',
		few: 'Poskytujú sa ${count} rozšírenia: ${keys}',
		other: 'Poskytuje sa ${count} rozšírení: ${keys}',
	);
	@override String get extDevServerDisconnected => 'Nepripojené';
	@override String extDevServerLastReload({required Object key, required Object time}) => 'Posledné opätovné načítanie: ${key} o ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} rozšírenie sa nedá zostaviť',
		few: '${count} rozšírenia sa nedajú zostaviť',
		other: '${count} rozšírení sa nedá zostaviť',
	);
	@override String extDevServerRefused({required Object reasons}) => 'Nenačítané zo servera: ${reasons}';
	@override String get extDevLink => 'Vývojárske nástroje na tomto počítači';
	@override String extDevLinkListening({required Object port}) => 'h2kext-dev, spustený v priečinku rozšírenia, tu žiada o jeho načítanie (port ${port}).';
	@override String get extDevLinkStarting => 'Príprava na počúvanie vývojárskych nástrojov…';
	@override String extDevLinkUnavailable({required Object ports}) => 'Vývojárske nástroje sa k tejto aplikácii nedostanú: porty ${ports} sú všetky obsadené.';
	@override String extDevLinkPortTaken({required Object port}) => 'Vývojárske nástroje sa k tejto aplikácii nedostanú: port ${port} je obsadený.';
	@override String extDevLinkFailed({required Object error}) => 'Vývojárske nástroje sa k tejto aplikácii nedostanú: ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => 'Spustiť rozšírenie z ${tool}?';
	@override String extDevLinkBody({required Object tool, required Object keys, required Object dir}) => '${tool} žiada o načítanie ${keys} z ${dir} a o jeho opätovné načítanie pri každom uložení.';
	@override String get extDevLinkWarning => 'Beží, kým sa aplikácia neukončí, a smie robiť všetko, čo nainštalované rozšírenie. Povoľte to, iba ak ste ho spustili sami.';
	@override String get extDevLinkAllow => 'Povoliť';
	@override String get extDevLinkDeny => 'Nepovoliť';
	@override String get catalog => 'Katalóg rozšírení';
	@override String get catalogSearchTracks => 'Vetvy pri hľadaní v katalógu';
	@override String get catalogSearchStable => 'Iba stabilné';
	@override String get catalogSearchUnstable => 'Nestabilné alebo stabilnejšie';
	@override String get catalogSearchBleeding => 'Vývojové alebo stabilnejšie';
}

// Path: settings.about
class _Translations$settings$about$sk extends Translations$settings$about$en {
	_Translations$settings$about$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get notices => 'Upozornenia a správy';
	@override String get noticesDescription => 'Oznámenia a stavové správy';
	@override String get releaseNotes => 'Poznámky k vydaniu';
	@override String get copiedVersion => 'Podrobnosti o verzii skopírované do schránky';
	@override String get credits => 'Aplikácia funguje zásluhou';
	@override String get creditsDescription => 'Ľudia, ktorí vytvárajú túto aplikáciu';
}

// Path: settings.credits
class _Translations$settings$credits$sk extends Translations$settings$credits$en {
	_Translations$settings$credits$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aplikácia funguje zásluhou';
	@override String createdBy({required Object callsign}) => 'Vytvoril ${callsign}';
	@override String openSource({required Object app}) => '${app} je Open Source';
	@override String get checkOutCode => 'Pozrite si kód a prispejte na GitHub!';
	@override String get teamPoLo => 'Tím PoLo';
	@override String get creator => 'Tvorca & hlavný vývojár';
	@override String get developer => 'Vývojár';
	@override String get leadSupport => 'Hlavná podpora a dokumentácia';
	@override String get moreContributors => 'Viac prispievateľov';
	@override String codeContributor({required Object contributions}) => 'Code prispievateľ: ${contributions}';
	@override String get documentation => 'Dokumentácia';
}

// Path: settings.panels
class _Translations$settings$panels$sk extends Translations$settings$panels$en {
	_Translations$settings$panels$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Predvoľby aplikácie';
	@override String get settingsDescription => 'Prispôsobte si aplikáciu podľa seba';
	@override String get commonSettings => 'Bežné predvoľby';
	@override String get syncDescription => 'Zálohujte a synchronizujte svoje denníky medzi zariadeniami';
	@override String get accountsDescription => 'Prihlasovacie údaje k službám, offline dáta a ďalšie';
	@override String get extensions => 'Rozšírenia a funkcie';
	@override String get extensionsDescription => 'Aktivity, súťaže, panely prehľadu a ďalšie funkcie';
	@override String get profilesDescription => 'Volací znak operátora a profil stanice';
	@override String get stationProfiles => 'Profily stanice';
	@override String get developerSettings => 'Nastavenia pre vývojárov';
	@override String get developerSettingsDescription => 'Nástroje na ladenie a vývoj';
	@override String get about => 'O aplikácii';
	@override String get aboutDescription => 'Verzia, autori a právne informácie';
	@override String get unavailableTitle => 'Niektoré nastavenia nie sú k dispozícii';
	@override String get unavailableText => 'Prostredie rozšírení sa nepodarilo spustiť, preto chýbajú nastavenia pridané rozšíreniami.';
	@override String get station => 'Konfigurácia stanice';
	@override String get stationDescription => 'CAT ovládanie a ďalšie možnosti';
	@override String get peers => 'Iné zariadenia';
	@override String get peersDescription => 'Pripojiť sa k iným zariadeniam v blízkosti';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$sk extends Translations$settings$gridPrecisionOpts$en {
	_Translations$settings$gridPrecisionOpts$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get six => '6 miest (FN31pr)';
	@override String get eight => '8 miest (FN31pr55)';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$sk extends Translations$settings$gridPrecisionDescription$en {
	_Translations$settings$gridPrecisionDescription$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get six => '6 miest';
	@override String get eight => '8 miest';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$sk extends Translations$settings$systemLists$en {
	_Translations$settings$systemLists$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => 'Aktuálne rádio';
	@override String radioForPosition({required Object position}) => 'Rádio pre pozíciu ${position}';
	@override String get currentRadioPhrase => 'hlavné nastavené rádio';
	@override String radioForPositionPhrase({required Object position}) => 'rádio vybrané pre pozíciu ${position}';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$sk extends Translations$themes$modeFixed$en {
	_Translations$themes$modeFixed$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get light => 'Táto téma je vždy vo svetlom režime';
	@override String get dark => 'Táto téma je vždy v tmavom režime';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$sk extends Translations$keyboardShortcuts$sets$en {
	_Translations$keyboardShortcuts$sets$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get label => 'Sada skratiek';
	@override String get title => 'Sady klávesových skratiek';
	@override String get manage => 'Spravovať sady skratiek…';
	@override String get appDefaults => 'Predvolené skratky';
	@override String get carriedName => 'Moje skratky';
	@override String get appDefaultsLocked => 'Predvolené skratky sú vlastné klávesy aplikácie. Ak ich chcete zmeniť, duplikujte Predvolené skratky v časti Spravovať sady skratiek… a použite kópiu.';
	@override String get fileLabel => 'Klávesové skratky Ham2K';
	@override String get fileStem => 'Klávesové skratky';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$sk extends Translations$keyboardShortcuts$command$en {
	_Translations$keyboardShortcuts$command$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'Otvoriť dialóg príkazov';
	@override String get toggleTheme => 'Prepnúť medzi svetlým a tmavým režimom';
	@override String get toggleLanguage => 'Prepnúť medzi angličtinou a španielčinou';
	@override String get fontScaleUp => 'Väčšie písmo';
	@override String get fontScaleDown => 'Menšie písmo';
	@override String get fontScaleReset => 'Normálna veľkosť písma';
	@override String get densityLooser => 'Vzdušnejšie rozloženie';
	@override String get densityDenser => 'Hustejšie rozloženie';
	@override String get densityAuto => 'Automatická hustota rozloženia';
	@override String get find => 'Hľadať v denníku';
	@override String keyerMessage({required Object n}) => 'Odoslať správu ${n}';
	@override String get keyboardMode => 'Zapnúť alebo vypnúť režim klávesnice';
	@override String get stopKeying => 'Zastaviť vysielanie';
	@override String get toggleStyle => 'Prepnúť medzi Run a S&P';
	@override String get ptt => 'Push to talk (PTT)';
	@override String get so2rStereo => 'SO2R: počúvať obe rádiá alebo len to aktívne';
	@override String get wipe => 'Vyčistiť práve zapisované spojenie';
	@override String get nextSuggestion => 'Ďalší navrhovaný volací znak';
	@override String get previousSuggestion => 'Predchádzajúci navrhovaný volací znak';
	@override String get vfoFineUp => 'VFO o jeden jemný krok hore';
	@override String get vfoFineDown => 'VFO o jeden jemný krok dole';
	@override String get vfoCoarseUp => 'VFO o jeden hrubý krok hore';
	@override String get vfoCoarseDown => 'VFO o jeden hrubý krok dole';
	@override String get spotsNext => 'Ďalší spot vyššie v pásme';
	@override String get spotsPrevious => 'Ďalší spot nižšie v pásme';
	@override String get spotsNextMult => 'Ďalší nový násobič vyššie v pásme';
	@override String get spotsPreviousMult => 'Ďalší nový násobič nižšie v pásme';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$sk extends Translations$keyboardShortcuts$fixed$en {
	_Translations$keyboardShortcuts$fixed$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'Písanie volacích znakov';
	@override String get escape => 'Zastaviť vysielanie, vrátiť sa o krok späť alebo zavrieť';
	@override String get enter => 'Zapísať spojenie';
	@override String get space => 'Ďalšie pole';
	@override String get tab => 'Ďalšie alebo predchádzajúce pole';
	@override String get arrows => 'Pohyb medzi poľami, ovládacími prvkami a denníkom';
	@override String get walk => 'Listovať denníkom alebo prejsť na jeho začiatok či koniec';
	@override String get undo => 'Vrátiť späť vyčistenie alebo vymazanie';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$sk extends Translations$keyboardShortcuts$editor$en {
	_Translations$keyboardShortcuts$editor$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'Pridať skratku';
	@override String get listening => 'Stlačte klávesy pre skratku…';
	@override String get listeningHint => 'Esc ukončí počúvanie';
	@override String get addMidi => 'Pridať ovládací prvok MIDI';
	@override String get listeningMidi => 'Stlačte tlačidlo na svojom MIDI kontroléri…';
	@override String get midiNoController => 'Nie je pripojený žiadny MIDI kontrolér. Pridajte ho v Konfigurácii stanice.';
	@override String midiMappedInController({required Object controller}) => 'Tento ovládací prvok je namapovaný vo vlastných nastaveniach ${controller}, ktoré majú prednosť pred skratkou.';
	@override String get midiAlready => 'Tento ovládací prvok tu už je.';
	@override String midiMoves({required Object command}) => 'Spúšťal príkaz ${command}; uložením sa presunie sem.';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => 'Pridať';
	@override String refusedFixed({required Object keys}) => '${keys} patrí logovacím poliam alebo dialógu a nedá sa zmeniť.';
	@override String refusedCallsign({required Object keys}) => '${keys} slúži na písanie volacích znakov. Podržte s ním Cmd, Ctrl alebo Alt.';
	@override String reserved({required Object keys}) => 'Systém môže ${keys} zachytiť skôr, než ho aplikácia uvidí.';
	@override String callField({required Object keys}) => '${keys} sa píše aj do poľa volacieho znaku, pri časových príkazoch a značkách pásma. Ak je priradená, skratka tam má prednosť.';
	@override String already({required Object keys}) => '${keys} už je jednou z kláves tohto príkazu.';
	@override String takeIt({required Object keys, required Object command}) => 'Vziať ${keys} príkazu „${command}“';
	@override String get resetDefault => 'Resetovať na predvolené';
	@override String get remove => 'Odstrániť';
	@override String get commandLabel => 'Príkaz';
	@override String get commandHint => 'Zadajte ľubovoľný platný príkaz alebo viac príkazov oddelených „;“';
	@override String get removeCommand => 'Odstrániť príkaz';
	@override String commandUnknown({required Object text}) => 'Neexistuje príkaz „${text}“';
	@override String get noShortcuts => 'Zatiaľ bez klávesy';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$sk extends Translations$keyboardShortcuts$file$en {
	_Translations$keyboardShortcuts$file$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'Importovať klávesové skratky';
	@override String writtenOn({required Object platform}) => 'Vytvorené v systéme ${platform}.';
	@override String get writtenOnUnknown => 'Súbor neuvádza, na akej klávesnici bol vytvorený.';
	@override String get translate => 'Ktorá klávesa na tejto klávesnici zodpovedá každej z týchto kláves?';
	@override String get leaveOut => 'Vynechať tieto skratky';
	@override String unknown({required Object commands}) => 'V tejto verzii neznáme, preto vynechané: ${commands}';
	@override String unreadableChords({required Object chords}) => 'Nie sú to skratky, preto vynechané: ${chords}';
	@override String refusedChords({required Object chords}) => 'Klávesy, ktoré si aplikácia vyhradzuje pre seba, preto vynechané: ${chords}';
	@override String conflicts({required Object keys}) => 'Po importe priradené viac ako jednému príkazu: ${keys}';
	@override String get importAction => 'Importovať';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$sk extends Translations$keyboardShortcuts$modifier$en {
	_Translations$keyboardShortcuts$modifier$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Command';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$sk extends Translations$keyboardShortcuts$platform$en {
	_Translations$keyboardShortcuts$platform$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$sk extends Translations$sharedOperations$proposed$en {
	_Translations$sharedOperations$proposed$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => 'Členovia uchovali ${title}, kým boli vaše zariadenia nedostupné';
	@override String get keptAny => 'Členovia uchovali jednu z vašich zdieľaných prevádzok, kým boli vaše zariadenia nedostupné';
	@override String get review => 'Skontrolovať';
	@override String get title => 'Čo členovia uchovali';
	@override String get body => 'Kým boli vaše zariadenia nedostupné, zariadenia členov uchovali túto zdieľanú prevádzku. Prijatím ju pridáte do svojich denníkov so všetkým, čo uchovali.';
	@override String station({required Object call}) => 'Stanica: ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${count} spojenie',
		few: '${count} spojenia',
		other: '${count} spojení',
	);
	@override String members({required Object calls}) => 'Uchovali ${calls}';
	@override String get accept => 'Prijať';
	@override String get unreadable => 'Nepodarilo sa načítať, čo členovia uchovali. Skúste to neskôr znova';
	@override String get gone => 'Na túto prevádzku už nič nečaká';
	@override String get notTaken => 'Túto prevádzku sa nepodarilo pridať do vašich denníkov';
	@override String get noRecord => 'Členovia uchovali spojenia, ale nie samotnú prevádzku. Skúste to znova, keď sa zosynchronizujú';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$sk extends Translations$sharedOperations$ended$en {
	_Translations$sharedOperations$ended$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => 'Skončila sa ${title}. Ponechať si kópiu vo svojich denníkoch?';
	@override String get offerAny => 'Zdieľaná prevádzka sa skončila. Ponechať si kópiu vo svojich denníkoch?';
	@override String get keep => 'Ponechať kópiu';
	@override String get noThanks => 'Nie, ďakujem';
	@override String notKept({required Object title}) => 'Kópiu ${title} sa nepodarilo ponechať. Skúsiť znova?';
	@override String get untitled => 'zdieľaná prevádzka';
	@override String purgedEnded({required Object title}) => 'Z tohto zariadenia bola odstránená ${title}: jej zdieľanie sa skončilo';
	@override String purgedRemoved({required Object title}) => 'Z tohto zariadenia bola odstránená ${title}: boli ste z nej odstránený';
	@override String purgedLeft({required Object title}) => 'Z tohto zariadenia bola odstránená ${title}: opustili ste ju';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$sk extends Translations$sharedOperations$refused$en {
	_Translations$sharedOperations$refused$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zmena nebola uložená';
	@override String get sharingEnded => 'Táto zdieľaná prevádzka sa skončila. Stále ju môžete čítať, ale nie meniť';
	@override String get notAdmitted => 'Toto zariadenie sa momentálne nezúčastňuje tejto zdieľanej prevádzky, takže ju nemôže meniť';
	@override String get noMaker => 'Na zapisovanie do tejto zdieľanej prevádzky musí byť synchronizácia zapnutá a pripojená k vášmu účtu';
	@override String get viewOnly => 'Túto zdieľanú prevádzku si môžete prezerať, ale nemôžete do nej zapisovať';
	@override String get notOwnContact => 'V tejto zdieľanej prevádzke môžete meniť iba spojenia zapísané týmto zariadením';
	@override String get needsManage => 'To môže zmeniť iba vlastník alebo správca tejto zdieľanej prevádzky';
	@override String get needsOwner => 'To môže zmeniť iba vlastník tejto zdieľanej prevádzky';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$sk extends Translations$wrapped$footer$en {
	_Translations$wrapped$footer$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call}';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$sk extends Translations$wrapped$intro$en {
	_Translations$wrapped$intro$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Váš rok';
	@override String get onTheAir => 'v éteri';
	@override String counting({required Object percent}) => 'Ladenie… ${percent}%';
	@override String get error => 'Váš denník sa nepodarilo načítať';
	@override String notEnough({required Object count, required Object year}) => 'Wrapped potrebuje ${count} QSOs v roku ${year}';
	@override String get swipe => 'Potiahnite nahor a rozbaľte svoj rok!';
	@override String get swipeDesktop => 'Posuňte nadol a rozbaľte svoj rok!';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$sk extends Translations$wrapped$totals$en {
	_Translations$wrapped$totals$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Tento rok ste zapísali';
	@override String get qsos => 'QSOs';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'v ${fmtCount} prevádzke',
		few: 'v ${fmtCount} prevádzkach',
		other: 'v ${fmtCount} prevádzkach',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'počas ${fmtCount} dňa',
		few: 'počas ${fmtCount} rôznych dní',
		other: 'počas ${fmtCount} rôznych dní',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'viac ako hodinu v éteri',
		few: 'viac ako ${fmtCount} hodiny v éteri',
		other: 'viac ako ${fmtCount} hodín v éteri',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'viac ako minútu v éteri',
		few: 'viac ako ${fmtCount} minúty v éteri',
		other: 'viac ako ${fmtCount} minút v éteri',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'každú minútu',
		few: 'každé ${fmtCount} minúty',
		other: 'každých ${fmtCount} minút',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'každú hodinu',
		few: 'každé ${fmtCount} hodiny',
		other: 'každých ${fmtCount} hodín',
	);
	@override String every({required Object every}) => 'To je jedno QSO ${every},';
	@override String get allYear => 'celý rok.';
}

// Path: wrapped.bandsModes
class _Translations$wrapped$bandsModes$sk extends Translations$wrapped$bandsModes$en {
	_Translations$wrapped$bandsModes$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vaším domovom na stupnici bolo';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${freq} · ${fmtCount} QSO',
		few: '${freq} · ${fmtCount} QSOs',
		other: '${freq} · ${fmtCount} QSOs',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${fmtCount} CW QSO z vás robí',
		few: '${fmtCount} CW QSOs z vás robia',
		other: '${fmtCount} CW QSOs z vás robí',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${fmtCount} Phone QSO z vás robí',
		few: '${fmtCount} Phone QSOs z vás robia',
		other: '${fmtCount} Phone QSOs z vás robí',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${fmtCount} digitálne QSO z vás robí',
		few: '${fmtCount} digitálne QSOs z vás robia',
		other: '${fmtCount} digitálnych QSOs z vás robí',
	);
	@override String get cwPersona => 'znalca CW';
	@override String get phonePersona => 'hlas éteru';
	@override String get dataPersona => 'digitálneho zaklínača';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$sk extends Translations$wrapped$activations$en {
	_Translations$wrapped$activations$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vyrazili ste von a aktivovali ste';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'v ${fmtCount} kompletnej aktivácii ${program}',
		few: 'v ${fmtCount} kompletných aktiváciách ${program}',
		other: 'v ${fmtCount} kompletných aktiváciách ${program}',
	);
	@override String get favorite => 'Vaše obľúbené miesto';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${fmtCount} aktivácia',
		few: '${fmtCount} aktivácie',
		other: '${fmtCount} aktivácií',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$sk extends Translations$wrapped$hunting$en {
	_Translations$wrapped$hunting$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Z druhej strany ste lovili';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'v ${fmtCount} ${program} QSO',
		few: 'v ${fmtCount} ${program} QSOs',
		other: 'v ${fmtCount} ${program} QSOs',
	);
	@override String get favorite => 'Miesto, kam ste sa stále vracali';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${fmtCount} QSO',
		few: '${fmtCount} QSOs',
		other: '${fmtCount} QSOs',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$sk extends Translations$wrapped$programs$en {
	_Translations$wrapped$programs$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'park',
		few: 'parky',
		other: 'parkov',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'vrchol',
		few: 'vrcholy',
		other: 'vrcholov',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'chránené územie',
		few: 'chránené územia',
		other: 'chránených území',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'vrchol',
		few: 'vrcholy',
		other: 'vrcholov',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'bunker',
		few: 'bunkre',
		other: 'bunkrov',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'maják',
		few: 'majáky',
		other: 'majákov',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'maják',
		few: 'majáky',
		other: 'majákov',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'hrad',
		few: 'hrady',
		other: 'hradov',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'hrad',
		few: 'hrady',
		other: 'hradov',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'hrad',
		few: 'hrady',
		other: 'hradov',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'jazero',
		few: 'jazerá',
		other: 'jazier',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'silo',
		few: 'silá',
		other: 'síl',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'vežu',
		few: 'veže',
		other: 'veží',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'mlyn',
		few: 'mlyny',
		other: 'mlynov',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'miesto',
		few: 'miesta',
		other: 'miest',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'gminu',
		few: 'gminy',
		other: 'gmín',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'referenciu',
		few: 'referencie',
		other: 'referencií',
	);
}

// Path: wrapped.people
class _Translations$wrapped$people$sk extends Translations$wrapped$people$en {
	_Translations$wrapped$people$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Urobili ste';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'stanicu',
		few: 'rôzne stanice',
		other: 'rôznych staníc',
	);
	@override String once({required Object fmtCount}) => '${fmtCount} z nich iba raz';
	@override String get bestie => 'Váš najlepší kamarát v éteri';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${fmtCount} spoločné QSO',
		few: '${fmtCount} spoločné QSOs',
		other: '${fmtCount} spoločných QSOs',
	);
	@override String get regulars => 'Aj na vašej rýchlej voľbe';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${fmtCount} QSO',
		few: '${fmtCount} QSOs',
		other: '${fmtCount} QSOs',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$sk extends Translations$wrapped$dxcc$en {
	_Translations$wrapped$dxcc$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vaše signály dosiahli';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'DXCC entitu',
		few: 'DXCC entity',
		other: 'DXCC entít',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'na ${fmtCount} kontinente',
		few: 'na ${fmtCount} kontinentoch',
		other: 'na ${fmtCount} kontinentoch',
	);
	@override String newToLog({required Object fmtCount}) => '${fmtCount} nových vo vašom denníku';
	@override String andMore({required Object fmtCount}) => 'a ${fmtCount} ďalších';
	@override String get mostWorked => 'Najčastejšie urobené';
}

// Path: wrapped.map
class _Translations$wrapped$map$sk extends Translations$wrapped$map$en {
	_Translations$wrapped$map$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Kam dopadli vaše QSOs';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'lokátor',
		few: 'lokátory',
		other: 'lokátorov',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'v ${fmtCount} Maidenhead poli',
		few: 'v ${fmtCount} Maidenhead poliach',
		other: 'v ${fmtCount} Maidenhead poliach',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'a vysielali ste z ${fmtCount} lokátora',
		few: 'a vysielali ste z ${fmtCount} lokátorov',
		other: 'a vysielali ste z ${fmtCount} lokátorov',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$sk extends Translations$wrapped$distance$en {
	_Translations$wrapped$distance$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vaše signály precestovali';
	@override String get km => 'kilometrov';
	@override String get miles => 'míľ';
	@override String moon({required Object fmtCount}) => 'To je ako ${fmtCount}-krát na Mesiac';
	@override String laps({required Object fmtCount}) => 'To je ako ${fmtCount}-krát okolo Zeme';
	@override String partLap({required Object percent}) => 'To je ${percent}% cesty okolo Zeme';
	@override String get longest => 'Vaše najdlhšie QSO dosiahlo';
}

// Path: wrapped.time
class _Translations$wrapped$time$sk extends Translations$wrapped$time$en {
	_Translations$wrapped$time$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vaše prevádzkové hodiny prezrádzajú';
	@override String get nightOwl => 'Nočná sova';
	@override String get nightOwlLine => 'Po zotmení sú pásma lepšie';
	@override String get earlyBird => 'Ranná hliadka';
	@override String get earlyBirdLine => 'V éteri ešte pred raňajkami';
	@override String get lunchBreak => 'Obedňajší operátor';
	@override String get lunchBreakLine => 'Sendvič v jednej ruke, mikrofón v druhej';
	@override String get weekendWarrior => 'Víkendový bojovník';
	@override String get weekendWarriorLine => 'Soboty a nedele patria rádiu';
	@override String get anytime => 'Nonstop operátor';
	@override String get anytimeLine => 'Každá hodina je dobrá na rádio';
	@override String bestHour({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Najlepšia hodina: ${fmtCount} QSO, ${date} o ${time}',
		few: 'Najlepšia hodina: ${fmtCount} QSOs, ${date} o ${time}',
		other: 'Najlepšia hodina: ${fmtCount} QSOs, ${date} o ${time}',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Najrušnejší deň: ${date}, ${fmtCount} QSO',
		few: 'Najrušnejší deň: ${date}, ${fmtCount} QSOs',
		other: 'Najrušnejší deň: ${date}, ${fmtCount} QSOs',
	);
}

// Path: wrapped.endings
class _Translations$wrapped$endings$sk extends Translations$wrapped$endings$en {
	_Translations$wrapped$endings$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Urobili ste volacie znaky končiace na';
	@override String get kickerAll => 'Volacie znaky končiace na každé písmeno,';
	@override String get aToZ => 'od A po Z';
	@override String ofLetters({required Object total}) => 'z ${total} písmen';
	@override String get all => 'Úplne všetky.';
	@override String missing({required Object letters}) => 'Stále chýba: ${letters}';
	@override String missingCount({required Object fmtCount}) => 'Zostáva nájsť písmen: ${fmtCount}';
	@override String get nextYear => 'Je čo loviť aj budúci rok';
}

// Path: wrapped.support
class _Translations$wrapped$support$sk extends Translations$wrapped$support$en {
	_Translations$wrapped$support$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => 'Chceme vám';
	@override String get thankYou => 'Poďakovať';
	@override String get trusting => 'za to, že ste Ham2K zverili všetky tie QSOs!';
	@override String isSupporter({required Object year}) => 'a ďakujeme, že ste podporovateľom v roku ${year}!';
	@override String get moreHelp => 'Ďalšia pomoc nám však vždy príde vhod, aby tento projekt mohol pokračovať.';
	@override String get isSubscriber => 'a ďakujeme, že máte predplatné!';
	@override String badgeToo({required Object year}) => 'Chcete aj odznak za rok ${year}?';
	@override String lastChance({required Object year}) => 'Toto je vaša posledná šanca získať odznak za rok ${year}';
	@override String get openSource => 'Táto aplikácia je bezplatná a Open Source.';
	@override String get relyOnYou => 'Spoliehame sa na podporu používateľov, ako ste vy, aby tento projekt mohol pokračovať!';
	@override String get sharingHelps => 'Dnes nie? Pomôže aj zdieľanie vášho Wrapped.';
	@override String become({required Object year}) => 'Stať sa podporovateľom na rok ${year}';
	@override String get contributeMore => 'Prispieť viac';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$sk extends Translations$wrapped$notice$en {
	_Translations$wrapped$notice$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Je čas zamyslieť sa';
	@override String text({required Object year}) => 'nad vaším rokom ${year}';
	@override String get go => 'Poďme na to!';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$sk extends Translations$wrapped$settingsRow$en {
	_Translations$wrapped$settingsRow$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get description => 'Váš rádioamatérsky rok!';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$sk extends Translations$home$logs$unreadable$en {
	_Translations$home$logs$unreadable$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} QSO v tomto denníku sa nepodarilo prečítať',
		few: '${n} QSOs v tomto denníku sa nepodarilo prečítať',
		other: '${n} QSOs v tomto denníku sa nepodarilo prečítať',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} QSO v tomto denníku sa nepodarilo prečítať a export by ho vynechal',
		few: '${n} QSOs v tomto denníku sa nepodarilo prečítať a export by ich vynechal',
		other: '${n} QSOs v tomto denníku sa nepodarilo prečítať a export by ich vynechal',
	);
	@override String get details => 'Podrobnosti…';
	@override String get title => 'QSOs, ktoré sa nepodarilo prečítať';
	@override String get intro => 'Tieto QSOs sú uložené v tomto zariadení, ale ich údaje sú poškodené, preto ich denník vynecháva. Skopírujte podrobnosti a pošlite ich spolu so žiadosťou o podporu.';
	@override String notJson({required Object detail}) => 'Neplatný JSON: ${detail}';
	@override String notAnObject({required Object detail}) => 'Nie je to záznam QSO: údaje sú JSON ${detail}';
	@override String operation({required Object title}) => 'Prevádzka: ${title}';
	@override String get unknownOperation => 'Prevádzka sa v tomto zariadení nenašla';
	@override String get operationLookupFailed => 'Prevádzku sa nepodarilo vyhľadať';
	@override String storedData({required Object count}) => 'Uložené údaje (${count} znakov)';
	@override String get copied => 'Podrobnosti skopírované do schránky';
	@override String get notCopied => 'Podrobnosti sa nepodarilo skopírovať';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$sk extends Translations$home$logs$sheet$en {
	_Translations$home$logs$sheet$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'Volacie znaky staníc';
	@override String get groupBy => 'Zoskupiť podľa';
	@override String get period => 'Obdobie';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$sk extends Translations$home$logs$groupBy$en {
	_Translations$home$logs$groupBy$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get none => 'Nezoskupené';
	@override String get date => 'Dátum';
	@override String get dx => 'DX';
	@override String get unknownContinent => 'Neznámy kontinent';
	@override String get unknownEntity => 'Neznáma entita';
	@override String get unknownDate => 'Bez dátumu';
}

// Path: home.logs.period
class _Translations$home$logs$period$sk extends Translations$home$logs$period$en {
	_Translations$home$logs$period$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => 'Tento mesiac';
	@override String get last3Months => 'Posledné 3 mesiace';
	@override String get thisYear => 'Tento rok';
	@override String get lastYear => 'Minulý rok';
	@override String get allTime => 'Celé obdobie';
	@override String get custom => 'Vlastný rozsah';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$sk extends Translations$home$logs$periodTitle$en {
	_Translations$home$logs$periodTitle$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => 'za ${span}';
	@override String get custom => 'Vlastný rozsah';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$sk extends Translations$home$logs$columns$en {
	_Translations$home$logs$columns$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get date => 'Dátum';
	@override String get time => 'Čas';
	@override String get freq => 'Frekvencia';
	@override String get mode => 'Mód';
	@override String get call => 'Volací znak';
	@override String get name => 'Meno';
	@override String get station => 'Stanica';
	@override String get band => 'Pásmo';
	@override String get sent => 'Odoslané';
	@override String get rcvd => 'Prijaté';
	@override String get grid => 'Lokátor';
	@override String get state => 'Štát';
	@override String get country => 'Krajina';
	@override String get refs => 'Ref.';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class _Translations$home$logs$imports$sk extends Translations$home$logs$imports$en {
	_Translations$home$logs$imports$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importy';
	@override String get adif => 'Importovať ADIF…';
	@override String get adifDescription => 'Pridať spojenia zo súboru ADIF do vašich denníkov';
	@override String get pullSection => 'Stiahnuť zo služieb';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => 'Naposledy stiahnuté ${date}';
	@override String get neverPulled => 'Ešte nestiahnuté: prvé stiahnutie prinesie všetko';
	@override String get pullEverything => 'Stiahnuť všetko';
	@override String pulling({required Object service}) => 'Sťahovanie z ${service}…';
	@override String pullFailed({required Object service, required Object error}) => 'Nepodarilo sa stiahnuť z ${service}: ${error}';
	@override String get pullsUnavailable => 'Služby momentálne nie sú k dispozícii';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$sk extends Translations$home$logs$qsl$en {
	_Translations$home$logs$qsl$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'QSL lístok';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$sk extends Translations$home$logs$panels$en {
	_Translations$home$logs$panels$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'Denník QSO';
	@override String get qsosDescription => 'QSOs vybraného volacieho znaku zo všetkých prevádzok.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Celkový počet QSOs alebo vyhľadanie volacieho znaku vybraného QSO.';
	@override String get map => 'Mapa';
	@override String get mapDescription => 'Poloha vybraného QSO.';
}

// Path: home.logs.import
class _Translations$home$logs$import$sk extends Translations$home$logs$import$en {
	_Translations$home$logs$import$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Volací znak: ${calls}',
		few: 'Volacie znaky: ${calls}',
		other: 'Volacie znaky: ${calls}',
	);
	@override String get noStationCall => 'Bez volacieho znaku stanice';
	@override String date({required Object date}) => 'Dátum: ${date}';
	@override String dateRange({required Object range}) => 'Rozsah dátumov: ${range}';
	@override String get skippedOne => '1 záznam sa nepodarilo prečítať';
	@override String skippedOther({required Object count}) => '${count} záznamov sa nepodarilo prečítať';
	@override String get readingTitle => 'Čítanie súboru ADIF…';
	@override String get parsingTitle => 'Spracovanie záznamov…';
	@override String get comparingTitle => 'Porovnávanie s predchádzajúcimi importmi…';
	@override String get checkingTitle => 'Kontrola duplikátov…';
	@override String get importingTitle => 'Importovanie QSOs…';
	@override String readingDetail({required Object kb}) => '${kb} Kb';
	@override String checkingDetail({required Object done, required Object total}) => 'Skontrolované ${done} z ${total}';
	@override String parsingDetail({required Object done, required Object total}) => '${done} z ${total} Kb';
	@override String comparingDetail({required Object done, required Object total}) => 'Porovnané ${done} z ${total}';
	@override String importingDetail({required Object imported, required Object total}) => 'Importované ${imported} z ${total}';
}

// Path: home.logs.review
class _Translations$home$logs$review$sk extends Translations$home$logs$review$en {
	_Translations$home$logs$review$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'Sady na kontrolu';
	@override String get title => 'Kontrola';
	@override String get column => 'Problém';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} QSO na kontrolu',
		few: '${n} QSOs na kontrolu',
		other: '${n} QSOs na kontrolu',
	);
	@override String get pin => 'Ponechať na neskôr';
	@override String get unpin => 'Už neponechávať';
	@override String get dismissAll => 'Ignorovať všetko';
	@override String get close => 'Späť do denníka';
	@override String get dismiss => 'Ignorovať';
	@override String get restore => 'Obnoviť';
	@override String get edited => 'Medzitým upravené';
	@override String get empty => 'Tu už nie je čo kontrolovať';
	@override String get gone => 'Táto sada na kontrolu už neexistuje';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$sk extends Translations$operation$layout$layouts$en {
	_Translations$operation$layout$layouts$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Predvolené';
	@override String untitledName({required Object number}) => 'Rozloženie ${number}';
	@override String switcherLabel({required Object name}) => 'Rozloženie: ${name}';
	@override String get menuNew => 'Nové…';
	@override String get menuExport => 'Exportovať…';
	@override String get menuImport => 'Importovať…';
	@override String get menuTitle => 'Rozloženia';
	@override String get newTitle => 'Nové rozloženie';
	@override String get editTitle => 'Upraviť rozloženie';
	@override String get edit => 'Upraviť';
	@override String get duplicateCurrent => 'Duplikovať aktuálne rozloženie';
	@override String get startFromDefault => 'Začať z predvoleného rozloženia';
	@override String get nameLabel => 'Názov';
	@override String get descriptionLabel => 'Popis';
	@override String get create => 'Vytvoriť';
	@override String leaveEditTitle({required Object name}) => 'Uložiť zmeny v rozložení „${name}“?';
	@override String get leaveEditBody => 'Toto rozloženie má zmeny, ktoré ste neuložili.';
	@override String get discard => 'Zahodiť';
	@override String get deleteTitle => 'Vymazať toto rozloženie?';
	@override String deleteBody({required Object name}) => 'Ste si istí, že chcete vymazať rozloženie „${name}“?';
	@override String get exportTitle => 'Exportovať rozloženie';
	@override String get exportPick => 'Panely na export';
	@override String get tabSet => 'Sada tabov';
	@override String get exportAction => 'Exportovať';
	@override String exported({required Object location}) => 'Rozloženie uložené do ${location}';
	@override String exportFailed({required Object error}) => 'Nepodarilo sa exportovať rozloženie: ${error}';
	@override String get importTitle => 'Importovať rozloženie';
	@override String importFromOtherView({required Object view}) => 'Vytvorené pre zobrazenie ${view}: panely, ktoré má iba toto zobrazenie, sa vynechajú.';
	@override String get viewHome => 'Domov';
	@override String get viewOperation => 'Prevádzka';
	@override String get viewLogs => 'Denníky';
	@override String get viewChase => 'Lov';
	@override String get importAsNew => 'Ako nové rozloženie';
	@override String get importReplace => 'Namiesto tohto rozloženia';
	@override String get importAdd => 'Pridané k tomuto rozloženiu';
	@override String get importAddHint => 'Panely sa pridajú do nového stĺpca vpravo.';
	@override String get importPick => 'Panely na import';
	@override String get importReplaceSettings => 'Nahradiť nastavenia panelov, ktoré sú tu už nastavené';
	@override String get importAction => 'Importovať';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} nie je rozloženie, ktoré táto aplikácia vie prečítať: ${problem}';
	@override String problemNotYaml({required Object line}) => 'text nie je platný YAML (riadok ${line})';
	@override String get problemNotLayoutFile => 'nie je to súbor rozloženia Ham2K';
	@override String get problemNewerVersion => 'zapísala ho novšia verzia aplikácie';
	@override String get problemNoArrangement => 'neobsahuje žiadne usporiadanie';
	@override String get problemMalformed => 'časť z neho nezodpovedá formátu rozloženia';
	@override String get problemTooLarge => 'je príliš veľký';
	@override String importPickerFailed({required Object error}) => 'Nepodarilo sa otvoriť súbor: ${error}';
	@override String importFailed({required Object error}) => 'Nepodarilo sa importovať rozloženie: ${error}';
	@override String duplicateFailed({required Object error}) => 'Nepodarilo sa skopírovať rozloženie: ${error}';
	@override String get importNothing => 'Nebol vybraný žiadny panel, takže sa nič neimportovalo.';
	@override String importSkipped({required Object panels}) => 'Vynechané: ${panels}';
	@override String importKeptPinned({required Object panels}) => 'Ponechané ${panels}: usporiadanie pre malú obrazovku sa bez neho nezaobíde.';
	@override String get notOffered => 'V tomto zobrazení nie je k dispozícii';
	@override String get alreadyPlaced => 'Už je v tomto rozložení';
	@override String needsExtension({required Object name}) => 'Vyžaduje ${name}';
	@override String get listRecoveredTitle => 'Názvy rozložení sa nepodarilo prečítať';
	@override String get listRecoveredBody => 'Zoznam rozložení tohto zobrazenia sa nepodarilo prečítať. Všetky rozloženia tu stále sú, namiesto názvu majú číslo.';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$sk extends Translations$operation$layout$panels$en {
	_Translations$operation$layout$panels$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'Denník a vstupné polia';
	@override String get infoDescription => 'Čo vieme o protistanici';
	@override String get infoTheme => 'Téma';
	@override String get infoThemeApp => 'Automaticky';
	@override String get infoThemeGray => 'Sivá';
	@override String get infoThemeMuted => 'Tlmená';
	@override String get infoThemeContrast => 'Kontrastná';
	@override String get infoThemeTeal => 'Modrozelená';
	@override String get infoChecklistStyle => 'Štýl kontrolného zoznamu';
	@override String get infoHighlightPending => 'Zvýrazniť čakajúce';
	@override String get infoHighlightWorked => 'Zvýrazniť urobené';
	@override String get spotsDescription => 'Spoty z clustrov a programov aktivít';
	@override String get mapDescription => 'Kde sú protistanice';
	@override String get summariesDescription => 'Štatistiky a výsledky prevádzky, v sekciách a poradí podľa vášho výberu';
	@override String get summariesSections => 'Sekcie a poradie';
	@override String get summariesDays => 'Každý deň';
	@override String get summariesReset => 'Obnoviť zoznam';
	@override String get summariesAllHidden => 'Všetky sekcie sú skryté. V nastaveniach tohto panelu vyberte tie, ktoré sa majú zobraziť.';
	@override String get clockDescription => 'Hodiny v ľubovoľnom časovom pásme';
	@override String get clockFace => 'Ciferník';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'Analógový';
	@override String get clockZone => 'Časové pásmo';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'Toto zariadenie';
	@override String get clockShowSeconds => 'Zobraziť sekundy';
	@override String get weatherDescription => 'Aktuálne podmienky a predpoveď na ďalších osem hodín tam, kde vysielate';
	@override String get weatherUseOperationLocation => 'Použiť polohu prevádzky';
	@override String get weatherLocation => 'Poloha';
	@override String get weatherLocationDescription => 'Lokátor (FN31pr) alebo šírka,dĺžka. Ignoruje sa, kým je zaškrtnuté ‚Použiť polohu prevádzky’.';
	@override String get weatherNoLocation => 'Poloha nie je nastavená. Zadajte polohu v nastaveniach tohto panelu alebo ho umiestnite do prevádzky, ktorá polohu má.';
	@override String weatherBadLocation({required Object location}) => 'Nepodarilo sa prečítať polohu ${location}. Použite lokátor ako FN31pr alebo 42.36,-71.06.';
	@override String get weatherUnreachable => 'Nepodarilo sa pripojiť k Open-Meteo — chýba sieť? Čoskoro to skúsime znova.';
	@override String get weatherUnreadable => 'Open-Meteo odpovedalo, ale ničím čitateľným. Čoskoro to skúsime znova.';
	@override String weatherGusts({required Object speed}) => 'nárazy ${speed}';
	@override String get panelAgeNow => 'práve teraz';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'pred ${count} min',
		few: 'pred ${count} min',
		other: 'pred ${count} min',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'pred ${count} h',
		few: 'pred ${count} h',
		other: 'pred ${count} h',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$sk weatherConditions = _Translations$operation$layout$panels$weatherConditions$sk._(_root);
	@override String get websiteDescription => 'Webová stránka podľa vášho výberu v paneli';
	@override String get websiteUrl => 'Adresa';
	@override String get websiteRefresh => 'Obnovovanie';
	@override String get websiteRefreshNever => 'Nikdy';
	@override String get websiteRefresh1 => 'Každú minútu';
	@override String get websiteRefresh5 => 'Každých 5 minút';
	@override String get websiteRefresh15 => 'Každých 15 minút';
	@override String get websiteTitle => 'Názov panelu';
	@override String get websiteRefreshNow => 'Obnoviť teraz';
	@override String get websiteNoUrl => 'Zatiaľ bez adresy. Otvorte nastavenia tohto panelu a vyberte stránku.';
	@override String get websiteBadUrl => 'Toto nevyzerá ako webová adresa. Musí začínať na https://';
	@override String get websiteNotHttps => 'Zobraziť sa tu dajú iba adresy https://.';
	@override String get websiteUnsupported => 'Na tomto systéme sa webové stránky v paneli zobraziť nedajú.';
	@override String get websiteOpenExternally => 'Otvoriť v prehliadači';
	@override String websiteLoadFailed({required Object reason}) => 'Nepodarilo sa načítať stránku: ${reason}';
	@override String websiteBack({required Object site}) => 'Späť na ${site}';
	@override String get remoteScreenDescription => 'Obrazovka, aplikácia alebo okno zdieľané iným z vašich zariadení.';
	@override String get remoteScreenTarget => 'Obrazovka';
	@override String get remoteScreenChoose => 'Vybrať obrazovku…';
	@override String get remoteScreenPickerTitle => 'Zdieľané obrazovky';
	@override String get remoteScreenPickerEmpty => 'Žiadne z vašich zariadení nezdieľa obrazovku. Na zariadení, ktoré chcete vidieť, zapnite Zdieľať obrazovky a okná v Nastaveniach → Iné zariadenia.';
	@override String get remoteScreenUnset => 'Nie je vybraná žiadna obrazovka. Otvorte nastavenia tohto panelu a vyberte jednu, ktorú zdieľajú vaše iné zariadenia.';
	@override String get remoteScreenConnecting => 'Pripája sa…';
	@override String get remoteScreenPeerAway => 'Toto zariadenie práve nie je pripojené.';
	@override String get remoteScreenNotOffered => 'Toto zariadenie prestalo zdieľať túto obrazovku.';
	@override String get remoteScreenNoListener => 'Toto zariadenie nemôže prijímať pripojenia — skontrolujte jeho firewall.';
	@override String get remoteScreenNoLan => 'Obrazovky sa zdieľajú iba cez lokálnu sieť, nie cez Bluetooth.';
	@override String get remoteScreenRefused => 'Toto zariadenie odmietlo zdieľať túto obrazovku.';
	@override String get remoteScreenAdjust => 'Upraviť zobrazenie';
	@override String get remoteScreenDetail => 'Detail';
	@override String get remoteScreenDetailStandard => 'Štandardný';
	@override String get remoteScreenDetailHigh => 'Vysoký';
	@override String get remoteScreenDetailMaximum => 'Maximálny';
	@override String get remoteScreenAdjustDone => 'OK';
	@override String get remoteScreenZoomIn => 'Priblížiť';
	@override String get remoteScreenZoomOut => 'Oddialiť';
	@override String get remoteScreenStopped => 'Táto obrazovka alebo okno sa už nezobrazuje.';
	@override String get remoteScreenCaptureFailed => 'Toto zariadenie nedokázalo zachytiť obrazovku — možno potrebuje povolenie na nahrávanie obrazovky.';
	@override String get remoteScreenNoAnswer => 'Toto zariadenie neodpovedalo. Možno nemá zapnuté zdieľanie obrazovky.';
	@override String get remoteScreenNoMedia => 'Nepodarilo sa otvoriť pripojenie pre obraz. Skontrolujte firewall na tomto zariadení.';
	@override String get remoteScreenWrongAddress => 'Toto zariadenie odmietlo pripojenie pre obraz, pretože prišlo z inej sieťovej adresy. Ak je toto zariadenie vo viacerých sieťach, používajte iba jednu.';
	@override String get solarDescription => 'Slnečné a geomagnetické podmienky so šírením na jednotlivých pásmach';
	@override String get solarUnreachable => 'Nepodarilo sa pripojiť k hamqsl.com — chýba sieť? Čoskoro to skúsime znova.';
	@override String get solarUnreadable => 'hamqsl.com odpovedalo, ale nie údajmi, ktoré by sme mohli použiť. Čoskoro to skúsime znova.';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => 'Deň';
	@override String get solarBandNight => 'Noc';
	@override String get solarBandGood => 'Dobré';
	@override String get solarBandFair => 'Priemerné';
	@override String get solarBandPoor => 'Slabé';
	@override String solarSources({required Object primary, required Object secondary}) => 'Zdroje: ${primary}, ${secondary}';
	@override String get remoteScreenDegraded => 'Pripojenie má problémy — vynechávajú sa snímky.';
	@override String get remoteScreenStalled => 'Snímky prestali prichádzať — toto pripojenie môže byť príliš pomalé.';
	@override String get radioDescription => 'Predný panel rádia — frekvencia, mód a výkon cez CAT ovládanie';
	@override String get radioStyle => 'Štýl';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'Moderný';
	@override String get radioRadio => 'Rádio';
	@override String radioAutoNamed({required Object name}) => 'VFO A — ${name}';
	@override String get radioAutoNone => 'VFO A — nie je určené žiadne rádio';
	@override String get radioNoRadio => 'Žiadne rádio na zobrazenie. Vyberte ho v nastaveniach tohto panelu alebo ho pridajte v Konfigurácii stanice.';
	@override String get radioNotConfigured => 'Toto rádio ešte nie je nakonfigurované. Vyberte jeho port alebo adresu v Konfigurácii stanice.';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => 'Rádio nie je pripojené';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'Pripojiť toto rádio';
	@override String get radioDisconnect => 'Odpojiť toto rádio';
	@override String get radioStopConnecting => 'Prestať pripájať toto rádio';
	@override String get radioStale => 'BEZ ÚDAJOV';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'PSV';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'vysoké PSV';
	@override String get rotatorNoRotator => 'Žiadny rotátor na zobrazenie. Vyberte ho v nastaveniach tohto panelu alebo ho pridajte v Konfigurácii stanice.';
	@override String get rotatorNoLocation => 'Chýba poloha, na ktorú by sa dala mapa vycentrovať. Nastavte ju v nastaveniach tohto panelu.';
	@override String get rotatorDisconnected => 'odpojený';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => 'neodpovedá';
	@override String get rotatorResetView => 'Znova zobraziť celú mapu';
	@override String get mapResetView => 'Späť na vlastné zobrazenie panelu';
	@override String rotatorElevation({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNorth => 'S';
	@override String get rotatorEast => 'V';
	@override String get rotatorSouth => 'J';
	@override String get rotatorWest => 'Z';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$sk extends Translations$operation$export$compactFileNames$en {
	_Translations$operation$export$compactFileNames$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Použiť krátke názvy súborov';
	@override String get descriptionOn => 'Používajú sa krátke názvy pre nahrávacie nástroje, napr. N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => 'Používajú sa čitateľné názvy, napr. 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$sk extends Translations$operation$export$includePrivateData$en {
	_Translations$operation$export$includePrivateData$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zahrnúť súkromné údaje';
	@override String get descriptionOn => 'Zahŕňajú sa mená, adresy, e-maily, lokátory a poznámky';
	@override String get descriptionOff => 'Vynechávajú sa mená, adresy, e-maily, lokátory a poznámky';
	@override String get note => 'Úplný export ADIF vždy obsahuje všetko';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$sk extends Translations$operation$export$stash$en {
	_Translations$operation$export$stash$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => 'Najprv pridajte e-mailovú adresu';
	@override String get needsEmailBody => 'Ham2K úschovňa súborov posiela vaše súbory na e-mailovú adresu vášho účtu LoFi a touto adresou sa prihlasujete na stash.ham2k.net. Váš účet ešte nemá potvrdenú adresu — pridajte ju v Nastaveniach › Synchronizácia v cloude.';
	@override String get openSyncSettings => 'Otvoriť synchronizáciu v cloude';
	@override String get replaceTitle => 'Nedávna úschova bude nahradená';
	@override String replaceBody({required Object name}) => '„${name}“ ste odoslali pred menej ako 6 hodinami a ešte sa nestiahol. Bezplatné účty môžu mať naraz iba jednu úschovu, takže odoslaním teraz ju nahradíte.';
	@override String get replaceConfirm => 'Napriek tomu odoslať';
	@override String get failedTitle => 'Nepodarilo sa odoslať do Ham2K úschovne súborov';
	@override String get sentTitle => 'Odoslané do Ham2K úschovne súborov';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Tento súbor si môžete prevziať návštevou **[stash.ham2k.net](https://stash.ham2k.net)** v ľubovoľnom prehliadači.',
		few: 'Tieto súbory si môžete prevziať návštevou **[stash.ham2k.net](https://stash.ham2k.net)** v ľubovoľnom prehliadači.',
		other: 'Tieto súbory si môžete prevziať návštevou **[stash.ham2k.net](https://stash.ham2k.net)** v ľubovoľnom prehliadači.',
	);
	@override String get mayHaveArrived => 'Úschovňa neodpovedá — súbor mohol aj tak doraziť. Pred ďalším odoslaním skontrolujte stash.ham2k.net';
	@override String get notSent => 'neodoslané';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Tento súbor nedorazil:',
		few: 'Tieto ${n} súbory nedorazili:',
		other: 'Týchto ${n} súborov nedorazilo:',
	);
	@override String get emailOffer => 'Alebo vám pre pohodlie môžeme poslať e-mail s priamym odkazom.';
	@override String get emailMe => 'Poslať mi odkaz e-mailom';
	@override String get emailSent => 'Poslali sme vám e-mailom odkaz na stiahnutie.';
	@override String emailFailed({required Object error}) => 'Nepodarilo sa odoslať e-mail: ${error}';
	@override String get freeTier => 'Bezplatné účty môžu mať naraz uloženú iba jednu úschovu. Predplatitelia ich môžu mať toľko, koľko chcú.';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Odoslaný ${n} súbor do Ham2K úschovne súborov (stash.ham2k.net)',
		few: 'Odoslané ${n} súbory do Ham2K úschovne súborov (stash.ham2k.net)',
		other: 'Odoslaných ${n} súborov do Ham2K úschovne súborov (stash.ham2k.net)',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$sk extends Translations$operation$export$push$en {
	_Translations$operation$export$push$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Synchronizácia a odoslanie do služieb';
	@override String get pushOnlyTitle => 'Odoslanie do služieb';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} QSO na odoslanie',
		few: '${n} QSOs na odoslanie',
		other: '${n} QSOs na odoslanie',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} na odstránenie',
		few: '${n} na odstránenie',
		other: '${n} na odstránenie',
	);
	@override String toSendTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} QSO na odoslanie do ${destination}',
		few: '${n} QSOs na odoslanie do ${destination}',
		other: '${n} QSOs na odoslanie do ${destination}',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Odoslané ${n} QSO',
		few: 'Odoslané všetky ${n} QSOs',
		other: 'Odoslaných všetkých ${n} QSOs',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Odoslané ${n} QSO do ${destination}',
		few: 'Odoslané všetky ${n} QSOs do ${destination}',
		other: 'Odoslaných všetkých ${n} QSOs do ${destination}',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: 'Odoslané ${n} QSO',
		few: 'Odoslané ${n} QSOs',
		other: 'Odoslaných ${n} QSOs',
	);
	@override String get nothingToSend => 'Nič na odoslanie';
	@override String get done => 'Hotovo';
	@override String pending({required Object count}) => 'Čaká: ${count}';
	@override String completed({required Object count}) => 'Dokončené: ${count}';
	@override String get button => 'Odoslať';
	@override String buttonFor({required Object name}) => 'Odoslať: ${name}';
	@override String progress({required Object done, required Object total}) => 'Odosielanie ${done} z ${total}…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count,
		one: '${n} zlyhalo: ${error}',
		few: '${n} zlyhali, prvé: ${error}',
		other: '${n} zlyhalo, prvé: ${error}',
	);
	@override String pushFailed({required Object error}) => 'Odoslanie zlyhalo: ${error}';
	@override String get timedOut => 'Služba odpovedala príliš dlho, preto sa odosielanie zastavilo. Na dokončenie odošlite znova.';
	@override String loadFailed({required Object error}) => 'Nepodarilo sa skontrolovať služby: ${error}';
	@override String get checkFailed => 'Nepodarilo sa skontrolovať';
	@override String get review => 'Skontrolovať';
	@override String reviewFor({required Object name}) => 'Skontrolovať QSOs, ktoré služba ${name} neprijala';
	@override String get reviewNotKept => 'Z neočakávaných dôvodov sa nepodarilo pripraviť zoznam chýb a iných problémov na kontrolu. Odošlite znova a skúste to ešte raz.';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$sk extends Translations$operation$spots$continents$en {
	_Translations$operation$spots$continents$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get af => 'Afrika';
	@override String get as => 'Ázia';
	@override String get eu => 'Európa';
	@override String get na => 'Severná Amerika';
	@override String get oc => 'Oceánia';
	@override String get sa => 'Južná Amerika';
	@override String get an => 'Antarktída';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$sk extends Translations$operation$spots$filters$en {
	_Translations$operation$spots$filters$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtrovať spoty';
	@override String get band => 'Pásmo';
	@override String get mode => 'Mód';
	@override String get age => 'Vek';
	@override String get sources => 'Zdroje';
	@override String get continent => 'Kontinent';
	@override String get sorting => 'Triedenie';
	@override String get sortByTime => 'Podľa času spotu';
	@override String get sortByFrequency => 'Podľa frekvencie';
	@override String get sortByWanted => 'Najžiadanejšie';
	@override String get groupByBand => 'Zoskupiť podľa pásma';
	@override String get groupCallsWithNotes => 'Skupina volacích znakov s poznámkami';
	@override String get alertingOnly => 'Iba spoty s upozorneniami';
	@override String get sourceNoReply => 'Bez odpovede';
	@override String get sourceError => 'Chyba';
	@override String get sourceLocal => 'Zadané tu';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$sk extends Translations$operation$spots$logConflict$en {
	_Translations$operation$spots$logConflict$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logovací panel je obsadený';
	@override String get editingBody => 'Upravujete zapísané spojenie. Zapísať namiesto toho tento spot, alebo sa vrátiť a dokončiť úpravu?';
	@override String get composingBody => 'Začali ste zadávať spojenie. Zapísať namiesto toho tento spot, alebo sa vrátiť a dokončiť, čo ste písali?';
	@override String get goBack => 'Vrátiť sa';
	@override String get clearAndLog => 'Vymazať a zapísať spot';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$sk extends Translations$settings$logging$leftieMode$en {
	_Translations$settings$logging$leftieMode$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mód pre ľavákov';
	@override String get descriptionOn => 'Používa sa rozloženie pre ľavákov';
	@override String get descriptionOff => 'Používa sa rozloženie pre pravákov';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$sk extends Translations$settings$logging$countryFlags$en {
	_Translations$settings$logging$countryFlags$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vlajky krajín';
	@override String get dx => 'Zobraziť iba pre DX spojenia';
	@override String get all => 'Zobraziť vlajky pre všetky spojenia';
	@override String get none => 'Nezobrazovať žiadne vlajky';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$sk extends Translations$settings$logging$countryFlagsDescription$en {
	_Translations$settings$logging$countryFlagsDescription$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get dx => 'Zobrazujú sa vlajky iba pre DX spojenia';
	@override String get all => 'Zobrazujú sa vlajky pre všetky spojenia';
	@override String get none => 'Nezobrazujú sa žiadne vlajky';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$sk extends Translations$settings$logging$suggestDefaultOperator$en {
	_Translations$settings$logging$suggestDefaultOperator$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Navrhovať operátora';
	@override String get descriptionOn => 'Váš volací znak sa ponúka ako operátor, keď prevádzka beží pod iným volacím znakom stanice';
	@override String get descriptionOff => 'Operátor zostáva prázdny, kým ho nevyplníte';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$sk extends Translations$settings$logging$showBearing$en {
	_Translations$settings$logging$showBearing$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zobrazovať azimut';
	@override String get descriptionOn => 'Zobrazuje sa odhadovaný azimut k stanici';
	@override String get descriptionOff => 'Informácie o azimute sa nezobrazujú';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$sk extends Translations$settings$logging$showReverseBearing$en {
	_Translations$settings$logging$showReverseBearing$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zobraziť aj spätný azimut';
	@override String get descriptionOn => 'Zobrazuje sa aj azimut od stanice, napríklad „45° / 225°“';
	@override String get descriptionOff => 'Zobrazuje sa iba azimut k stanici';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$sk extends Translations$settings$logging$swapLoggingFields$en {
	_Translations$settings$logging$swapLoggingFields$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Prehodiť logovacie polia';
	@override String get oursFirst => 'Najprv naše';
	@override String get theirsFirst => 'Najprv ich';
	@override String get byStyle => 'Podľa Run / S&P';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$sk extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	_Translations$settings$logging$swapLoggingFieldsDescription$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => 'Vždy sa najprv zobrazujú naše polia';
	@override String get theirsFirst => 'Vždy sa najprv zobrazujú ich polia';
	@override String get byStyle => 'Počas S&P sa najprv zobrazujú ich polia';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$sk extends Translations$settings$logging$trackOpStyle$en {
	_Translations$settings$logging$trackOpStyle$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sledovať štýl prevádzky Run / S&P';
	@override String get never => 'Nikdy';
	@override String get keyer => 'Pri použití kľúčovača';
	@override String get always => 'Vždy';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$sk extends Translations$settings$logging$trackOpStyleDescription$en {
	_Translations$settings$logging$trackOpStyleDescription$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get never => 'Nesleduje sa, či robíte Run alebo S&P';
	@override String get keyer => 'Sleduje sa v prevádzke, keď odvysielate správu kľúčovačom alebo sami vyberiete Run či S&P';
	@override String get always => 'Sleduje sa, či robíte Run alebo S&P, a zaznamenáva sa to pri každom spojení';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$sk extends Translations$settings$logging$alwaysShowStyle$en {
	_Translations$settings$logging$alwaysShowStyle$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vždy zobrazovať indikátor Run/S&P';
	@override String get descriptionOn => 'Zobrazuje sa pri Run aj pri S&P';
	@override String get descriptionOff => 'Zobrazuje sa iba pri Run';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$sk extends Translations$settings$logging$autoAdvanceFields$en {
	_Translations$settings$logging$autoAdvanceFields$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Automatický posun polí';
	@override String get description => 'Po zadaní úplnej hodnoty automaticky prejsť na ďalšie pole, iba pri niektorých poliach (označených *)';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$sk extends Translations$settings$logging$defaultReport$en {
	_Translations$settings$logging$defaultReport$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Predvolený report — Phone';
	@override String get description => 'Použije sa, keď Odoslané alebo Prijaté zostane prázdne pri SSB, FM alebo AM';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$sk extends Translations$settings$logging$defaultReportCW$en {
	_Translations$settings$logging$defaultReportCW$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Predvolený report — CW a dátové módy';
	@override String get description => 'Použije sa, keď Odoslané alebo Prijaté zostane prázdne pri CW, RTTY a iných dátových módoch';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$sk extends Translations$settings$logging$defaultReportFT8$en {
	_Translations$settings$logging$defaultReportFT8$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Predvolený report — FT8 a módy pre slabé signály';
	@override String get description => 'Použije sa, keď Odoslané alebo Prijaté zostane prázdne pri FT8, FT4, JS8, Q65 a módoch JT';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$sk extends Translations$settings$logging$numbersRow$en {
	_Translations$settings$logging$numbersRow$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Riadok s číslami';
	@override String get description => 'Pri logovaní zobraziť nad klávesnicou riadok s číselnými klávesami';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$sk extends Translations$settings$logging$numbersRowExtra$en {
	_Translations$settings$logging$numbersRowExtra$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Klávesa lomky a bodky';
	@override String get description => 'Pridá kontextovú klávesu: „/“ pre volacie znaky, „.“ pre čísla';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$sk extends Translations$settings$logging$numbersRowVibrate$en {
	_Translations$settings$logging$numbersRowVibrate$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vibrovať pri stlačení klávesy';
	@override String get description => 'Hmatová odozva pri ťuknutí na číselnú klávesu';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$sk extends Translations$settings$catServer$protocolOpts$en {
	_Translations$settings$catServer$protocolOpts$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get off => 'Vypnuté';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$sk extends Translations$settings$cluster$errors$en {
	_Translations$settings$cluster$errors$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'chýba volací znak operátora na prihlásenie';
	@override String get connectFailed => 'uzol je nedostupný';
	@override String get needsPassword => 'uzol vyžaduje heslo a žiadne nie je uložené';
	@override String get loginFailed => 'uzol neprijal prihlásenie';
	@override String get disconnected => 'uzol ukončil pripojenie';
	@override String get timeout => 'uzol neodpovedal';
	@override String get off => '„Pripojiť sa k clustru“ je vypnuté';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$sk extends Translations$settings$radio$units$en {
	_Translations$settings$radio$units$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$sk extends Translations$settings$radio$pttKey$en {
	_Translations$settings$radio$pttKey$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ovládať PTT klávesnicou';
	@override late final _Translations$settings$radio$pttKey$modes$sk modes = _Translations$settings$radio$pttKey$modes$sk._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$sk descriptions = _Translations$settings$radio$pttKey$descriptions$sk._(_root);
	@override String get key => 'Klávesa PTT';
	@override String get pill => 'TX';
	@override String get transmitting => 'Vysiela sa';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$sk extends Translations$settings$radio$smartVfoSnap$en {
	_Translations$settings$radio$smartVfoSnap$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Inteligentné zaokrúhľovanie VFO';
	@override String get descriptionOn => 'Keď prestanete otáčať ladiacim gombíkom, frekvencia sa zaokrúhľuje na rozumný krok. Iba hlasové módy.';
	@override String get descriptionOff => 'Frekvencia zostáva presne tam, kam ste naladili.';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$sk extends Translations$settings$radio$snapDebounce$en {
	_Translations$settings$radio$snapDebounce$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zaokrúhľovanie: oneskorenie ustálenia';
	@override String get description => 'Ako dlho musí gombík stáť, kým sa frekvencia zaokrúhli. Kratšie pôsobí okamžite, dlhšie nechá priestor na pomalý pohyb.';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$sk extends Translations$settings$radio$snapLongMove$en {
	_Translations$settings$radio$snapLongMove$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zaokrúhľovanie: dlhý pohyb';
	@override String get description => 'Pri pohybe aspoň o túto hodnotu sa frekvencia zaokrúhli na celé kHz, nech ste skončili akokoľvek pomaly.';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$sk extends Translations$settings$radio$snapMinMove$en {
	_Translations$settings$radio$snapMinMove$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zaokrúhľovanie: najmenší pohyb';
	@override String get description => 'Pri pohybe menšom ako táto hodnota sa frekvencia nezaokrúhli, takže jemné ladenie zostane nedotknuté.';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$sk extends Translations$settings$radio$snapMinSpeed$en {
	_Translations$settings$radio$snapMinSpeed$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zaokrúhľovanie: najpomalší pohyb';
	@override String get description => 'Ak otáčate gombíkom pomalšie ako táto hodnota, frekvencia sa nezaokrúhli, pokiaľ nešlo o dlhý pohyb.';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$sk extends Translations$settings$radio$enterSends$en {
	_Translations$settings$radio$enterSends$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESM VYP';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Enter odosiela správy';
	@override String get off => 'Vypnuté';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Enter odosiela správy: ${state}. Ťuknite pre zmenu.';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$sk extends Translations$settings$radio$keyerSpeed$en {
	_Translations$settings$radio$keyerSpeed$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rýchlosť kľúčovača';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$sk extends Translations$settings$radio$cwMessages$en {
	_Translations$settings$radio$cwMessages$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Správy CW kľúčovača';
	@override String get notSupported => 'Aktuálne rádio nepodporuje CW kľúčovanie';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'Správa ${n}';
	@override String get labelField => 'Popis';
	@override String labelKey({required Object n}) => 'Popis F${n}';
	@override String get details => 'Podrobnosti';
	@override String get empty => '(prázdne)';
	@override String get sets => 'Sada správ';
	@override String get setDefault => 'Predvolená';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'ESM správy';
	@override String get setSaved => 'Moje správy';
	@override String get setsTitle => 'Sady CW správ';
	@override String get manageSets => 'Spravovať CW sady…';
	@override String get fileLabel => 'Ham2K sada CW správ';
	@override String get fileStem => 'CW správy';
	@override String get repeat => 'Opakovať správu 1';
	@override String get repeatShort => 'Opakovať M1';
	@override String get cooldown => 'Pauza pred opakovaním';
	@override String cooldownSeconds({required Object n}) => '${n} s';
	@override String get repeatWait => 'Opakuje sa';
	@override String get keyboard => 'Písať a odosielať';
	@override String get keyboardField => 'Píšte text na odoslanie';
	@override String get help => 'Pomocník';
	@override String get helpTitle => 'Písanie CW správ';
	@override String get helpIntro => 'Správy môžu používať šablóny s týmito hodnotami:';
	@override String get helpOpCall => 'Váš volací znak';
	@override String get helpQsoCall => 'Ich volací znak — v zásobníku // ten, ktorý sa zapíše';
	@override String get helpQsoFullCall => 'Ich volací znak, ak je platný; prázdne pri čiastočnom';
	@override String get helpQsoPartial => 'Čiastočný volací znak; prázdne, ak je zadaný úplný platný volací znak';
	@override String get helpQsoNextCall => 'V zásobníku // volací znak, ktorý sa ako ďalší vyberie na zápis, ak je platný a úplný';
	@override String get helpQsoNextPartial => 'V zásobníku // ďalší čiastočný volací znak po zapísaní aktuálneho spojenia';
	@override String get helpQsoName => 'Ich krstné meno, ako bolo zadané, inak z vyhľadávania';
	@override String get helpQsoState => 'Ich štát, ako bol zadaný, inak z vyhľadávania';
	@override String get helpKeyerMsg => 'Správa 1 tak, ako by sa odoslala, vo vnútri inej správy. Platí pre správy 1 až 8';
	@override String get helpQsoRst => 'Report, ktorý odosielate';
	@override String get helpQsoSerial => 'Vaše poradové číslo v súťaži, v ktorej sa odovzdáva';
	@override String get helpPad => 'Doplní nulami na daný počet číslic: 7 sa odošle ako 007';
	@override String get helpCut => 'Skrátené čísla, T pre 0 a N pre 9: 599 sa odošle ako 5NN';
	@override String get helpCutDigits => 'Vyberá číslice na skrátenie, v úvodzovkách — 0 je T, 1 je A, 5 je E, 9 je N';
	@override String get helpFullExample => 'Úplný príklad:';
	@override String get helpExample => 'Odošle W1AW 5NN TT7';
	@override String get helpEsmIntro => 'Keď je zapnuté „Enter odosiela správy“, klávesa Enter vysiela správy podľa ich funkčnej klávesy, ako v N1MM. Sada „ESM správy“ začína týmito:';
	@override String get helpEsmCq => 'Pri Run: Enter s prázdnym poľom volacieho znaku volá CQ';
	@override String get helpEsmExchange => 'Vaša výmena: pri Run po ich volacom znaku, pri S&P potom, ako odpovedia';
	@override String get helpEsmThanks => 'Poďakovanie po zapísaní spojenia: qso je spojenie tak, ako bolo zapísané, next to, ktoré nasleduje';
	@override String get helpEsmMyCall => 'Pri S&P váš volací znak pre stanicu, ktorej odpovedáte';
	@override String get helpEsmHisCall => 'Pri Run ich volací znak pred vašou výmenou';
	@override String get helpEsmAgain => 'Opýta sa znova, keď sa z ich výmeny nič neprijalo';
	@override String get helpEsmStackThanks => 'Navrhované F3 pre zásobníky //: poďakuje, potom zavolá ďalšiu stanicu v zásobníku a odošle vašu výmenu, alebo sa opýta na čiastočný volací znak (TU KR?); ak už nič nezostáva, iba TU';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$sk extends Translations$settings$radio$keyerControl$en {
	_Translations$settings$radio$keyerControl$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get label => 'Kľúčovač';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'Hlas';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$sk extends Translations$settings$radio$voiceMessages$en {
	_Translations$settings$radio$voiceMessages$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Správy hlasového kľúčovača';
	@override String get notSupported => 'Aktuálne rádio nepodporuje hlasové správy';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'Správa ${n}';
	@override String messageTitle({required Object n}) => 'Hlasová pamäť ${n}';
	@override String get labelField => 'Popis';
	@override String labelKey({required Object n}) => 'Popis hlasovej pamäte ${n}';
	@override String durationSeconds({required Object n}) => '${n} s';
	@override String get emptyOnRadio => 'Prázdna';
	@override String get notMeasured => 'Neznáma dĺžka';
	@override String get recordButton => 'Nahrať';
	@override String get stopButton => 'Zastaviť';
	@override String get repeat => 'Opakovať správu 1';
	@override String recordHelpTitle({required Object model}) => 'Poznámky k ${model}:';
	@override String namedOnDevice({required Object device}) => 'Tieto pamäte sú v rádiu pripojenom k zariadeniu ${device}. Ich názvy a dĺžky patria tomuto zariadeniu.';
	@override String get namedOnRadio => 'Uložené v rádiu, kde to vidia aj jeho ostatní klienti.';
	@override String get recordHelpYaesuDvs => 'Počkajte na indikátor [REC] na rádiu, potom podržte tlačidlo PTT a nahrajte správu. Ukončite ju stlačením tlačidla ZASTAVIŤ tu v aplikácii ešte pred uvoľnením PTT, aby ste predišli nechceným cvaknutiam.';
	@override String get recordHelpFt891 => 'Počkajte, kým indikátor [REC] blikne aspoň štyrikrát, potom podržte tlačidlo PTT a nahrajte správu. Ukončite ju stlačením tlačidla ZASTAVIŤ tu v aplikácii ešte pred uvoľnením PTT, aby ste predišli nechceným cvaknutiam.';
	@override String get recordHelpK3 => 'Nastavte zisk MIC tak, aby pri hlasových špičkách svietilo 5 dielikov ALC. Stlačte REC (nikdy nie PTT), potom M1–M4, hovorte a nahrávanie ukončite stlačením REC. Podržaním REC prepínate medzi dvoma bankami rádia.';
	@override String get pill => 'Hlas';
	@override String play({required Object n}) => 'Prehrať pamäť ${n}';
	@override String get stop => 'Zastaviť';
	@override String record({required Object n}) => 'Nahrať pamäť ${n}';
	@override String get stopRecording => 'Zastaviť nahrávanie';
	@override String get playing => 'Prehrávanie…';
	@override String get recording => 'Nahrávanie…';
	@override String recordingMemory({required Object label}) => 'Nahrávanie ${label}';
	@override String get doubtful => 'Prehralo ju rádio? Hneď hlásilo, že je nečinné.';
	@override String get recordOnRadio => 'Pamäte musíte nahrať priamo v rádiu.';
	@override String get sets => 'Sada správ';
	@override String get soundFilesSet => 'Zvukové súbory v tomto počítači';
	@override String get openFileButton => 'Otvoriť súbor';
	@override String deleteSetConfirm({required Object name}) => 'Vymazať ${name} a jej nahrávky? Toto sa nedá vrátiť späť.';
	@override String get setsTitle => 'Sady hlasových správ';
	@override String get manageSets => 'Spravovať hlasové sady…';
	@override String get fileLabel => 'Ham2K sada hlasových správ';
	@override String get fileStem => 'Hlasové správy';
	@override String get output => 'Posielať zvuk do';
	@override String outputFor({required Object radio}) => 'Posielať zvuk pre rádio ${radio} do';
	@override String get input => 'Nahrávať z';
	@override String get outputRadio => 'Posielať do rádia cez sieť';
	@override String get inputDefault => 'Predvolené systémom';
	@override String get pickDevice => 'Vyberte zvukové zariadenie';
	@override String deviceMissing({required Object name}) => '${name} (nepripojené)';
	@override String get lead => 'Oneskorenie po zakľúčovaní';
	@override String get tail => 'Oneskorenie pred odkľúčovaním';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => 'Vypočuť si';
	@override String get notRecorded => 'Nenahrané';
	@override String get unplayable => 'Tento súbor sa nedá prehrať';
	@override String get problemNoOutput => 'Pred prehraním správy vyberte zvukové zariadenie, ktoré privádza zvuk do rádia.';
	@override String get problemOutputMissing => 'Zvukové zariadenie, ktoré privádza zvuk do rádia, nie je pripojené.';
	@override String get problemInputMissing => 'Nahrávacie zariadenie nie je pripojené.';
	@override String get problemDeviceFailed => 'Zvukové zariadenie sa nepodarilo otvoriť.';
	@override String get problemNotRecorded => 'Táto správa zatiaľ nemá nahrávku.';
	@override String get problemRecordingSilent => 'Nahrávacie zariadenie nezachytilo žiadny zvuk, správa preto zostala bez zmeny. Skontrolujte vstup a to, či aplikácia smie používať mikrofón.';
	@override String get problemRadioAudioUnavailable => 'Rádio teraz neprijíma zvuk z aplikácie. Potrebuje na to sieťové pripojenie k rádiu.';
	@override String get problemSourceRefused => 'Rádio neprepnulo vysielaný zvuk na aplikáciu, správa sa preto zastavila. Nastavte rádio tak, aby vysielalo zvuk z aplikácie.';
	@override String get problemCannotKey => 'Toto rádio nemožno kľúčovať cez CAT, takže počítač doň nemôže prehrávať správy.';
	@override String get problemUnplayable => 'Súbor tejto správy nie je zvukový súbor, ktorý aplikácia vie prehrať. Použite súbor WAV, FLAC alebo MP3, alebo správu nahrajte znova.';
	@override String get problemRecordingFailed => 'Nahrávka sa predčasne skončila, správa preto zostala bez zmeny. Skontrolujte, či je nahrávacie zariadenie stále pripojené a či je na disku miesto.';
	@override String get problemFileFailed => 'Nahrávku sa nepodarilo uložiť na miesto správy, správa preto zostala bez zmeny.';
	@override String problemWordsMissing({required Object words}) => 'Táto správa potrebuje slová, ktoré ste nenahrali: ${words}.';
	@override String problemTemplateFailed({required Object error}) => 'Šablóna tejto správy má problém: ${error}';
	@override String get problemNoOperation => 'Správy hovorené vašimi slovami sa prehrávajú v prevádzke alebo v Love, kde je spojenie, pre ktoré sa majú povedať.';
	@override String get problemNothingSaid => 'Táto správa pre toto spojenie nič nehovorí.';
	@override String get templateField => 'Povedať mojimi slovami';
	@override String get templateHelp => 'Nechajte prázdne, ak sa má prehrať nahrávka. Inak sa správa povie slovami, ktoré ste nahrali, doplnenými pre každé spojenie pomocou týchto hodnôt:';
	@override String get help => 'Pomocník';
	@override String get helpTitle => 'Správy hovorené vašimi slovami';
	@override String get helpFullExample => 'Celá správa:';
	@override String get helpExample => 'Ich volací znak, ich report a vaša nahrávka „QSL?“';
	@override String get playOnRadio => 'Prehrať na rádiu';
	@override String get templateHelpCall => 'Ich volací znak';
	@override String get templateHelpReport => 'Report, ktorý im dávate';
	@override String get templateHelpMessage => 'Nahrávka správy 2, prehraná tak, ako bola nahraná';
	@override String get voiced => 'Hovorené vašimi slovami';
	@override String willSay({required Object words}) => 'Povie: ${words}';
	@override String willSayMissing({required Object words}) => 'Zatiaľ nenahrané: ${words}';
	@override String get previewNoOperation => 'Otvorte prevádzku a uvidíte, čo povie.';
	@override String get wordsDescription => 'Použite vlastný hlas pre volacie znaky, čísla a ďalšie.';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$sk extends Translations$settings$radio$voiceWords$en {
	_Translations$settings$radio$voiceWords$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nahrávky slov';
	@override String get callField => 'Slová pre operátora';
	@override String get intro => 'Každé slovo alebo číslo nahrajte trikrát, rýchlo za sebou, tak ako ho hovoríte vo volacom znaku. Dlhšie frázy sa nahrávajú iba raz. Nahrajte ďalšiu nahrávku, najviac päť, a správy ich budú striedať, takže nikdy neznejú dvakrát rovnako.';
	@override String get recordAnother => 'Nahrať ďalšiu';
	@override String reading({required Object n}) => 'Nahrávka ${n}';
	@override String takeOpening({required Object n}) => 'Prvé opakovanie ${n}';
	@override String takeMiddle({required Object n}) => 'Stredné opakovanie ${n}';
	@override String takeClosing({required Object n}) => 'Posledné opakovanie ${n}';
	@override String get deleteReading => 'Vymazať nahrávku';
	@override String deleteReadingTitle({required Object word}) => 'Vymazať túto nahrávku slova „${word}“?';
	@override String get recordAll => 'Nahrať všetko';
	@override String get deleteAll => 'Vymazať všetko';
	@override String deleteAllTitle({required Object call}) => 'Vymazať všetky nahrávky pre ${call}?';
	@override String get recordAllIntro => 'Každé prečítajte tak, ako by ste ho povedali v éteri, a potom zastavte. Každé vyslovené slovo sa prehrá samostatne: prijmite ho a pokračujte ďalším, alebo ho nahrajte znova.';
	@override String recordAllSet({required Object n, required Object missing, required Object total}) => 'Sada ${n}: zostáva nahrať ${missing} z ${total}';
	@override String get recordAllDone => 'Každé slovo má všetkých päť nahrávok každého opakovania.';
	@override String get reRecord => 'Nahrať znova (Backspace)';
	@override String get acceptNext => 'Ďalej (medzerník)';
	@override String get recordSpace => 'Nahrať (medzerník)';
	@override String get stopSpace => 'Zastaviť (medzerník)';
	@override String get skip => 'Preskočiť';
	@override String get splitWordCount => 'Nepodarilo sa v nej nájsť každé slovo. Prečítajte ju znova, trochu zreteľnejšie.';
	@override String recordingOne({required Object word}) => 'Povedzte „${word} ${word} ${word}“ a potom stlačte Zastaviť.';
	@override String recordingOnce({required Object words}) => 'Povedzte „${words}“ a potom stlačte Zastaviť.';
	@override String get notRecorded => 'Nenahrané';
	@override String get addPhrase => 'Pridať frázu';
	@override String get phraseField => 'Fráza, ako ju píšete v správe';
	@override String get deletePhrase => 'Vymazať frázu';
	@override String get tryField => 'Skúste povedať';
	@override String get pauseLetters => 'Pauza medzi písmenami';
	@override String get pauseWords => 'Pauza medzi slovami';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => 'Rýchlosť';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => 'Pokročilé nastavenia';
	@override String get splitSilent => 'V nahrávke nie je nič počuť.';
	@override String get splitNotThreeTakes => 'Nepodarilo sa nájsť tri opakovania. Povedzte slovo trikrát rýchlo za sebou a skúste to znova.';
	@override String get splitLineCount => 'V nahrávke sa nepodarilo nájsť každé slovo. Každé prečítajte trikrát, s nádychom medzi slovami.';
	@override String get splitLinesTooClose => 'Slová sa nepodarilo rozlíšiť. Medzi slovami sa dlhšie nadýchnite.';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$sk extends Translations$settings$radio$avoidZeroBeat$en {
	_Translations$settings$radio$avoidZeroBeat$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vyhnúť sa nulovému zázneju pri spotoch';
	@override String get descriptionOn => 'S pripojeným rádiom sa ladí o pár Hz vedľa CW spotu, aby všetci, ktorí naň odpovedajú, nevolali na rovnakom tóne.';
	@override String get descriptionOff => 'Ladí sa presne na spotovanú frekvenciu.';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$sk extends Translations$settings$radio$zeroBeatRange$en {
	_Translations$settings$radio$zeroBeatRange$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nulový záznej: rozsah vyhýbania';
	@override String get description => 'Ako ďaleko od spotovanej frekvencie pristáť, na ktorúkoľvek stranu. Posun nikdy nie je blízko nuly — to by bol opäť nulový záznej.';
}

// Path: settings.map.style
class _Translations$settings$map$style$sk extends Translations$settings$map$style$en {
	_Translations$settings$map$style$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Štýl mapy';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$sk extends Translations$settings$map$showCallsigns$en {
	_Translations$settings$map$showCallsigns$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zobraziť volacie znaky';
	@override String get description => 'Každé spojenie je štítok s volacím znakom vo farbe svojho pásma';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$sk extends Translations$settings$map$showGrayline$en {
	_Translations$settings$map$showGrayline$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zobraziť grayline';
	@override String get description => 'Zatieňuje nočnú stranu Zeme, súmrak zobrazuje ako plynulý prechod';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$sk extends Translations$settings$map$movement$en {
	_Translations$settings$map$movement$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pohyb mapy';
	@override String get zoomLine => 'Priblížiť na čiaru aktuálneho QSO';
	@override String get zoomLocation => 'Priblížiť na polohu aktuálneho QSO';
	@override String get centerLine => 'Vycentrovať na čiaru aktuálneho QSO';
	@override String get centerLocation => 'Vycentrovať na polohu aktuálneho QSO';
	@override String get none => 'Nemeniť zobrazenie mapy';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$sk extends Translations$settings$map$framing$en {
	_Translations$settings$map$framing$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Výrez mapy';
	@override String get allQsos => 'Zobraziť všetky QSOs';
	@override String get country => 'Prispôsobiť našej krajine';
	@override String get continent => 'Prispôsobiť nášmu kontinentu';
	@override String get world => 'Zobraziť celý svet';
	@override String get none => 'Nemeniť zobrazenie mapy';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$sk extends Translations$settings$map$styleOpts$en {
	_Translations$settings$map$styleOpts$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get automatic => 'Automatický';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$sk extends Translations$settings$privacy$shareAppData$en {
	_Translations$settings$privacy$shareAppData$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zdieľať údaje o používaní aplikácie';
	@override String get descriptionOn => 'Zdieľajú sa údaje o používaní, konfigurácii, zlyhaniach a výkone, aby sme mohli aplikáciu zlepšovať';
	@override String get descriptionOff => 'Údaje o používaní aplikácie zostávajú súkromné.\nTím Ham2K nebude môcť zistiť zlyhania ani iné problémy.';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$sk extends Translations$settings$privacy$shareOpData$en {
	_Translations$settings$privacy$shareOpData$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zdieľať údaje o prevádzke';
	@override String get descriptionOn => 'Niektoré údaje o prevádzke sa zdieľajú verejne a s inými používateľmi';
	@override String get descriptionOff => 'Údaje o prevádzke zostávajú súkromné';
}

// Path: settings.station.models
class _Translations$settings$station$models$sk extends Translations$settings$station$models$en {
	_Translations$settings$station$models$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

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
	@override String get yaesuGeneric => 'Yaesu - všeobecné';
	@override String get icomGeneric => 'Icom - všeobecné';
	@override String get kenwoodGeneric => 'Kenwood - všeobecné';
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
	@override String get elecraftGeneric => 'Elecraft - všeobecné';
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
	@override String get rigctld => 'Rádio ovládané cez rigctld';
	@override String get rigctldNodeName => 'Moje rádio (cez rigctld)';
	@override String get flrig => 'Rádio ovládané cez flrig';
	@override String get flrigNodeName => 'Moje rádio (cez flrig)';
	@override String get hrd => 'Rádio ovládané cez Ham Radio Deluxe®';
	@override String get hrdNodeName => 'Moje rádio (cez HRD)';
	@override String get n3fjp => 'Rádio ovládané cez N3FJP';
	@override String get n3fjpNodeName => 'Moje rádio (cez N3FJP)';
	@override String get commander => 'Rádio ovládané cez DXLab Commander';
	@override String get commanderNodeName => 'Moje rádio (cez Commander)';
	@override String get antenna => 'Anténa';
	@override String get key => 'Telegrafný kľúč';
	@override String get midiController => 'MIDI kontrolér';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'GPS prijímač';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'Simulované rádio';
	@override String get placeholderRadioNodeName => 'Simulované rádio';
	@override String get simulatedRotator => 'Simulovaný rotátor';
	@override String get simulatedSwitch => 'Simulovaný anténny prepínač';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Sierra Radio CX-1 Coax Switch';
	@override String get gs232a => 'Rozhranie rotátora Yaesu GS-232A';
	@override String get pstRotator => 'PstRotator (ovládanie cez UDP)';
	@override String get buddihex => 'Stožiarový rotátor BuddiHex (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Server Green Heron Everyware';
	@override String get everywareRotor => 'Rotátor Green Heron Everyware';
	@override String get everywareSwitch => 'Prepínač Green Heron Everyware';
	@override String get everywareDirectional => 'Smerový prepínač Green Heron Everyware';
	@override String get otrsp => 'SO2R prepínač (OTRSP)';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer (ľubovoľný prijímač)';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$sk extends Translations$settings$station$transports$en {
	_Translations$settings$station$transports$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get network => 'Sieť/WiFi';
	@override String get networkListen => 'Sieť/WiFi (prichádzajúce)';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'Zabezpečená sieť/WiFi';
	@override String get usbSerial => 'Sériový cez USB';
	@override String get wifi => 'Sieť/WiFi';
	@override String get bluetoothSerial => 'Sériový cez Bluetooth';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'Sériový cez TCP';
	@override String get placeholder => 'Zástupné';
	@override String get usb => 'USB';
	@override String get everywareServer => 'Cez jeho server Everyware';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$sk extends Translations$settings$station$systemLocation$en {
	_Translations$settings$station$systemLocation$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Polohové služby Windows';
	@override String get macos => 'Polohové služby macOS';
	@override String get linux => 'Polohové služby Linux';
	@override String get browser => 'Poloha z prehliadača';
	@override String get device => 'Poloha zariadenia';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$sk extends Translations$settings$station$antennaTypes$en {
	_Translations$settings$station$antennaTypes$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'Dipól';
	@override String get vertical => 'Vertikál';
	@override String get yagiBeam => 'Yagi / smerovka';
	@override String get loop => 'Slučka';
	@override String get longWire => 'Dlhý drôt / EFHW';
	@override String get otherType => 'Iné';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$sk extends Translations$settings$station$keyTypes$en {
	_Translations$settings$station$keyTypes$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get straight => 'Ručný kľúč';
	@override String get sideswiper => 'Sideswiper';
	@override String get bug => 'Bug (mechanický poloautomat)';
	@override String get fullyAutomatic => 'Plne automatický kľúčovač';
	@override String get singlePaddle => 'Jednopáková pastička';
	@override String get dualPaddle => 'Dvojpáková pastička';
	@override String get computerDriven => 'Riadený počítačom';
	@override String get otherType => 'Iné';
}

// Path: settings.station.midi
class _Translations$settings$station$midi$sk extends Translations$settings$station$midi$en {
	_Translations$settings$station$midi$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get name => 'Názov';
	@override String get device => 'Zariadenie';
	@override String get deviceNone => 'Vyberte zariadenie';
	@override String deviceMissing({required Object name}) => '${name} (nepripojené)';
	@override String get statusConnected => 'Pripojené';
	@override String get statusWaiting => 'Nepripojené — pripojte ho alebo ho zapnite';
	@override String get statusNoDevice => 'Vyberte zariadenie, ktorým je tento kontrolér';
	@override String get statusUnavailable => 'MIDI nie je v tomto zariadení k dispozícii';
	@override String statusFailed({required Object message}) => 'Nepodarilo sa ho otvoriť: ${message}';
	@override String get lastMessage => 'Posledná správa';
	@override String get lastNone => 'Pohnite ovládacím prvkom a uvidíte, čo posiela';
	@override String get notMapped => 'nepriradené';
	@override String shortcut({required Object command}) => 'skratka ${command}';
	@override String get sectionRadioA => 'Rádio A';
	@override String get sectionRadioB => 'Rádio B';
	@override String get radioBNeedsSo2r => 'Ovládacie prvky rádia B fungujú iba pri zapnutom SO2R.';
	@override String get sectionKeying => 'Správy';
	@override String get learn => 'Naučiť';
	@override String get learning => 'Pohnite ovládacím prvkom…';
	@override String get clear => 'Vymazať';
	@override String get unmapped => '—';
	@override String get needsButton => 'Vyžaduje tlačidlo alebo pad — skúste iný';
	@override String get needsEncoder => 'Vyžaduje gombík, ktorý posiela CC — skúste iný';
	@override String get needsFader => 'Vyžaduje gombík alebo posuvník — skúste iný';
	@override String get coding => 'Kódovanie';
	@override late final _Translations$settings$station$midi$codings$sk codings = _Translations$settings$station$midi$codings$sk._(_root);
	@override String get step => 'Krok';
	@override String get stepCw => 'Krok v CW';
	@override String get pttHold => 'Podržať';
	@override String get pttToggle => 'Prepínať';
	@override String get pttMode => 'Režim PTT';
	@override String settingsFor({required Object target}) => 'Nastavenia pre ${target}';
	@override late final _Translations$settings$station$midi$control$sk control = _Translations$settings$station$midi$control$sk._(_root);
	@override late final _Translations$settings$station$midi$targets$sk targets = _Translations$settings$station$midi$targets$sk._(_root);
	@override late final _Translations$settings$station$midi$ignored$sk ignored = _Translations$settings$station$midi$ignored$sk._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$sk extends Translations$settings$station$amplifierWarnings$en {
	_Translations$settings$station$amplifierWarnings$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'Alarm koncového stupňa';
	@override String get noAntenna => 'Nie je vybraná žiadna anténa';
	@override String get antennaSwr => 'Vysoké PSV antény';
	@override String get noBand => 'Žiadne platné pásmo';
	@override String get powerLimit => 'Prekročený limit výkonu';
	@override String get overheating => 'Prehrievanie';
	@override String get tunerUnavailable => 'Tuner nie je k dispozícii';
	@override String get tuningWithoutPower => 'Ladenie bez výkonu';
	@override String get tunerBypassed => 'Tuner premostený';
	@override String get heldByRemote => 'Držaný zapnutý na diaľku';
	@override String get combinerOverheating => 'Prehrievanie zlučovača';
	@override String get combinerFault => 'Porucha zlučovača';
	@override String get generic => 'Upozornenie';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$sk extends Translations$settings$station$amplifierAlarms$en {
	_Translations$settings$station$amplifierAlarms$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get swr => 'PSV nad limitom';
	@override String get protection => 'Zareagovala ochrana';
	@override String get overdrive => 'Prebudený vstup';
	@override String get overheating => 'Prehrievanie';
	@override String get combinerFault => 'Porucha zlučovača';
	@override String get generic => 'Alarm spustený';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$sk extends Translations$operation$layout$panels$weatherConditions$en {
	_Translations$operation$layout$panels$weatherConditions$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Neznáme';
	@override String get sunny => 'Slnečno';
	@override String get clear => 'Jasno';
	@override String get mainlySunny => 'Prevažne slnečno';
	@override String get mainlyClear => 'Prevažne jasno';
	@override String get partlyCloudy => 'Polojasno';
	@override String get cloudy => 'Zamračené';
	@override String get foggy => 'Hmla';
	@override String get rimeFog => 'Mrznúca hmla';
	@override String get lightDrizzle => 'Slabé mrholenie';
	@override String get drizzle => 'Mrholenie';
	@override String get heavyDrizzle => 'Silné mrholenie';
	@override String get lightFreezingDrizzle => 'Slabé mrznúce mrholenie';
	@override String get freezingDrizzle => 'Mrznúce mrholenie';
	@override String get lightRain => 'Slabý dážď';
	@override String get rain => 'Dážď';
	@override String get heavyRain => 'Silný dážď';
	@override String get lightFreezingRain => 'Slabý mrznúci dážď';
	@override String get freezingRain => 'Mrznúci dážď';
	@override String get lightSnow => 'Slabé sneženie';
	@override String get snow => 'Sneženie';
	@override String get heavySnow => 'Silné sneženie';
	@override String get snowGrains => 'Snehové zrná';
	@override String get lightShowers => 'Slabé prehánky';
	@override String get showers => 'Prehánky';
	@override String get heavyShowers => 'Silné prehánky';
	@override String get lightSnowShowers => 'Slabé snehové prehánky';
	@override String get snowShowers => 'Snehové prehánky';
	@override String get thunderstorm => 'Búrka';
	@override String get lightThunderstormsWithHail => 'Slabé búrky s krupobitím';
	@override String get thunderstormWithHail => 'Búrka s krupobitím';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$sk extends Translations$settings$radio$pttKey$modes$en {
	_Translations$settings$radio$pttKey$modes$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get off => 'Nie';
	@override String get toggle => 'Prepínať';
	@override String get hold => 'Podržať';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$sk extends Translations$settings$radio$pttKey$descriptions$en {
	_Translations$settings$radio$pttKey$descriptions$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get off => 'Klávesnica rádio nekľúčuje.';
	@override String get toggle => 'V módoch Phone klávesa PTT zakľúčuje rádio a ďalšie stlačenie ho odkľúčuje. Po minúte sa odkľúčuje samo.';
	@override String get hold => 'V módoch Phone rádio vysiela, kým držíte klávesu PTT, najviac minútu.';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$sk extends Translations$settings$station$midi$codings$en {
	_Translations$settings$station$midi$codings$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get relative => 'Relatívne (auto)';
	@override String get twos => 'Relatívne (dvojkový doplnok)';
	@override String get offset64 => 'Relatívne (posun 64)';
	@override String get sign => 'Relatívne (znamienkový bit)';
	@override String get absolute => 'Absolútny gombík';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$sk extends Translations$settings$station$midi$control$en {
	_Translations$settings$station$midi$control$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · kan. ${channel}';
	@override String note({required Object number, required Object channel}) => 'Nota ${number} · kan. ${channel}';
	@override String pb({required Object channel}) => 'Pitch bend · kan. ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$sk extends Translations$settings$station$midi$targets$en {
	_Translations$settings$station$midi$targets$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO hrubo';
	@override String get vfoFine => 'VFO jemne';
	@override String get ptt => 'PTT';
	@override String get power => 'Výkon';
	@override String get wpm => 'Rýchlosť kľúčovača';
	@override String get bandUp => 'Pásmo hore';
	@override String get bandDown => 'Pásmo dole';
	@override String get modeNext => 'Ďalší mód';
	@override String get passbandLow => 'Dolný okraj priepustného pásma';
	@override String get passbandHigh => 'Horný okraj priepustného pásma';
	@override String get afGain => 'AF zisk';
	@override String get rfGain => 'RF zisk';
	@override String get mute => 'Stlmiť';
	@override String message({required Object n}) => 'Správa ${n}';
	@override String get stop => 'Ukončiť vysielanie';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$sk extends Translations$settings$station$midi$ignored$en {
	_Translations$settings$station$midi$ignored$sk._(TranslationsSk root) : this._root = root, super.internal(root);

	final TranslationsSk _root; // ignore: unused_field

	// Translations
	@override String get noRadio => 'žiadne rádio';
	@override String get so2rOff => 'SO2R je vypnuté';
	@override String get dataMode => 'rádio nie je naladené v digitálnom móde';
	@override String get noPtt => 'toto rádio nemá PTT, ktoré by aplikácia mohla kľúčovať';
	@override String get notPhone => 'PTT kľúčuje iba v módoch Phone';
	@override String get keyedElsewhere => 'už kľúčované odinakiaľ — ponechané tak';
	@override String get unsupported => 'rádio to nehlási';
	@override String get noMovement => 'žiadny pohyb';
	@override String get muteNeedsAf => 'toto rádio stlmuje cez AF zisk — najprv raz pohnite ovládacím prvkom AF zisk';
}

/// The flat map containing all translations for locale <sk>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsSk {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => 'Uložiť',
			'common.ok' => 'OK',
			'common.cancel' => 'Zrušiť',
			'common.delete' => 'Vymazať',
			'common.create' => 'Vytvoriť',
			'common.error' => 'Chyba',
			'common.close' => 'Zatvoriť',
			'common.done' => 'Hotovo',
			'common.revert' => 'Vrátiť späť',
			'common.callsign' => 'Volací znak',
			'common.clear' => 'Vymazať',
			'common.dismiss' => 'Zavrieť',
			'common.copyDetails' => 'Kopírovať podrobnosti',
			'common.expand' => 'Rozbaliť',
			'common.collapse' => 'Zbaliť',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} a ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}, ${rest}',
			'onboarding.welcomeHeading' => 'Vitajte v Ham2K Power Logger!',
			'onboarding.welcomeBody' => 'Máme pre vás niekoľko otázok, aby sme aplikáciu lepšie prispôsobili vašim potrebám.',
			'onboarding.skip' => 'Preskočiť',
			'onboarding.kContinue' => 'Pokračovať',
			'onboarding.back' => 'Späť',
			'onboarding.next' => 'Ďalej',
			'onboarding.done' => 'Hotovo',
			'onboarding.callsignTitle' => 'Aký je váš volací znak?',
			'onboarding.callsignBody' => 'Aby vám bola táto aplikácia užitočná, potrebujete rádioamatérsku licenciu',
			'onboarding.callsignLabel' => 'Volací znak operátora',
			'onboarding.alreadyHaveAccount' => 'Už máte účet?',
			'onboarding.foundSiblingTitle' => 'Prepojiť existujúci účet?',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'Na tomto zariadení sme našli ${app}. Prepojte túto aplikáciu s rovnakým účtom a prenesú sa váš volací znak aj denníky.',
			'onboarding.foundPoloBody' => 'Na tomto zariadení sme našli staršiu verziu Ham2K Portable Logger. Prepojte túto aplikáciu s rovnakým účtom a prenesú sa váš volací znak aj denníky.',
			'onboarding.foundSiblingsBody' => 'Na tomto zariadení sme našli iné aplikácie Ham2K. Prepojte túto aplikáciu s účtom jednej z nich a prenesú sa váš volací znak aj denníky.',
			'onboarding.linkWithApp' => ({required Object app}) => 'Prepojiť s ${app}',
			'onboarding.linkWithPolo' => 'Prepojiť s účtom zo staršej verzie',
			'onboarding.setUpFresh' => 'Začať odznova',
			'onboarding.activitiesTitle' => 'Obľúbené aktivity',
			'onboarding.activitiesBody' => 'Zaujímajú vás niektoré z týchto populárnych aktivačných programov?',
			'onboarding.activitiesFooter' => '(Ďalšie možnosti nájdete v Nastaveniach)',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'Synchronizácia v cloude',
			'onboarding.syncBody' => 'Ham2K Log Filer uchováva zálohu vašich denníkov v cloude a synchronizuje ich medzi všetkými zariadeniami, na ktorých používate aplikácie Ham2K.',
			'onboarding.syncPricing' => 'Je to zadarmo! Platené predplatné to však zrýchli.',
			'onboarding.syncLabel' => 'Povoliť synchronizáciu v cloude',
			'onboarding.syncOffWarning' => 'UPOZORNENIE: zvyšuje sa tým riziko straty údajov o prevádzke, napríklad ak vaše zariadenie zlyhá alebo sa stratí.',
			'onboarding.notNow' => 'Teraz nie',
			'onboarding.consentTitle' => 'Údaje a súkromie',
			'onboarding.consentUsageBody' => 'Aby sme mohli aplikáciu zlepšovať, radi by sme zbierali údaje o výkone, zlyhaniach a používaní aplikácie.',
			'onboarding.consentUsageLabel' => 'Zdieľať údaje o používaní aplikácie',
			'onboarding.consentOperationBody' => 'Niektoré funkcie môžu zahŕňať zdieľanie údajov o vašej prevádzke s inými používateľmi. Kedykoľvek to môžete vypnúť.',
			'onboarding.consentOperationLabel' => 'Zdieľať údaje o prevádzke',
			'onboarding.finishingSetupTitle' => 'Dokončovanie nastavenia…',
			'onboarding.finishingSetup' => 'Sťahovanie referenčných údajov…',
			'startScreen.credits' => 'od KI2D a priateľov',
			'testerOverlay.tape' => 'POZOR: STAVENISKO',
			'testerOverlay.warningTitle' => 'Táto aplikácia je rozpracovaná',
			'testerOverlay.warningBody' => 'Väčšina funkcií má nerovný povrch a všade hrozí zakopnutie. Pravidelne kontrolujte aktualizácie.',
			'testerOverlay.whatsNew' => ({required Object build}) => 'Novinky v builde ${build}',
			'testerOverlay.thanks' => 'Ďakujeme, že riskujete svoj denník, aby ste nám pomohli túto aplikáciu zlepšiť!',
			'extensionsPanel.categoryActivity' => 'Aktivity',
			'extensionsPanel.categoryAward' => 'Diplomy',
			'extensionsPanel.categoryContest' => 'Súťaže',
			'extensionsPanel.categoryLookup' => 'Vyhľadávanie volacích znakov',
			'extensionsPanel.categorySpots' => 'Zdroje pre spoty',
			'extensionsPanel.categoryDashboard' => 'Panely prehľadu',
			'extensionsPanel.categoryIntegration' => 'Integrácie',
			'extensionsPanel.categoryOther' => 'Ostatné rozšírenia',
			'extensionsPanel.searchHint' => 'Hľadať rozšírenia',
			'extensionsPanel.applying' => 'Aktivácia zmien rozšírení, môže to chvíľu trvať…',
			'extensionsPanel.noMatches' => 'Vášmu hľadaniu nezodpovedajú žiadne rozšírenia',
			'extensionsPanel.installFromFile' => 'Nainštalovať zo súboru…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'Verzia ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => 'Snímka obrazovky ${n} z ${count}',
			'extensionsPanel.aboutSection' => 'O tomto rozšírení',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => 'Predchádzajúca snímka obrazovky',
			'extensionsPanel.nextScreenshot' => 'Ďalšia snímka obrazovky',
			'extensionsPanel.screenshotUnavailable' => 'Snímka obrazovky nie je k dispozícii',
			'extensionsPanel.canReach' => 'Toto rozšírenie môže kontaktovať',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}, cez trvalé pripojenie',
			'extensionsPanel.canHoldLocalConnection' => 'Zariadenia vo vašej lokálnej sieti, cez trvalé pripojenie',
			'extensionsPanel.canHearProgram' => ({required Object program}) => '${program} vo vašej lokálnej sieti, na počúvanie toho, čo posiela',
			'extensionsPanel.canSendProgram' => ({required Object program}) => '${program} vo vašej lokálnej sieti, na odosielanie správ',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => '${program} vo vašej lokálnej sieti, na počúvanie toho, čo posiela, a na odosielanie správ',
			'extensionsPanel.canUseLocation' => 'Vašu polohu',
			'extensionsPanel.canReadRadio' => 'Vaše rádio, anténne prepínače a rotátory, na čítanie ich nastavení',
			'extensionsPanel.canControlRadio' => 'Vaše rádio, anténne prepínače a rotátory, na ich ovládanie a vysielanie — ladenie, výkon, CW, hlasové pamäte, PTT, antény a azimuty',
			'extensionsPanel.canCommandRadioRaw' => 'Vaše rádio, na odoslanie ľubovoľného príkazu v jeho vlastnom protokole — vrátane takých, ktoré vysielajú alebo menia jeho nastavenia',
			'extensionsPanel.canReadCluster' => 'DX cluster pod vaším prihlásením, na čítanie toho, čo posiela',
			'extensionsPanel.canSpotCluster' => 'DX cluster pod vaším prihlásením, na odosielanie spotov vo vašom mene',
			'extensionsPanel.canCommandCluster' => 'DX cluster pod vaším prihlásením, na odoslanie ľubovoľného príkazu vo vašom mene',
			'extensionsPanel.canSetUserAgent' => 'Predstavovať sa serverom vlastným menom',
			'extensionsPanel.canChangeSettings' => 'Vaše nastavenia, na zmenu ktoréhokoľvek z nich, cez svoje príkazy alebo samo od seba; cez svoje príkazy aj režim vývojára a experimenty',
			'extensionsPanel.canControlLayouts' => 'Vaše rozloženia, na prepínanie medzi nimi, presunutie panelu do popredia a pridanie vlastných rozložení',
			'extensionsPanel.canControlTheme' => 'Farby aplikácie, na ich zmenu namiesto vašich v zobrazení, rozložení alebo paneli, kým beží',
			'extensionsPanel.canDownloadAnyUrl' => 'Súbory s údajmi z ľubovoľnej webovej adresy, napríklad z tej, ktorú mu zadáte',
			'extensionsPanel.canChangeDraft' => 'Spojenie, ktoré práve zapisujete, na zmenu ktoréhokoľvek jeho poľa vrátane volacieho znaku, počas písania',
			'extensionsPanel.canCapture' => 'Vaše zachytené QSOs, na pridávanie spojení zapísaných inými programami, ktoré sa pridajú k prevádzke, ktorá ich prijíma, a na ich zmenu či vymazanie tak, ako to robia tieto programy',
			'extensionsPanel.noCapabilities' => 'Nepožaduje nič mimo aplikácie.',
			'extensionsPanel.sandboxNote' => 'Rozšírenia bežia v izolovanom prostredí: bez prístupu k vašim súborom a bez siete okrem toho, čo je tu uvedené.',
			'extensionsPanel.installAction' => 'Nainštalovať',
			'extensionsPanel.updateAction' => 'Aktualizovať',
			'extensionsPanel.installFailed' => 'Toto rozšírenie sa nepodarilo nainštalovať',
			'extensionsPanel.uninstallAction' => 'Odstrániť',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => 'Odstrániť ${name}?',
			'extensionsPanel.uninstallBody' => 'Toto rozšírenie a jeho nastavenia budú odstránené. Vaše denníky zostanú nedotknuté.',
			'extensionsPanel.installedMessage' => ({required Object name}) => 'Nainštalované: ${name}',
			'extensionsPanel.installDownloading' => 'Sťahovanie…',
			'extensionsPanel.installWaiting' => 'Čakanie na inštaláciu…',
			'extensionsPanel.installInstalling' => 'Inštalácia…',
			'extensionsPanel.installAwaitingApproval' => 'Čakanie na vaše schválenie…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => '${name} sa už inštaluje.',
			'extensionsPanel.updatedTo' => ({required Object version}) => 'Aktualizované na ${version}',
			'extensionsPanel.installIncomplete' => ({required Object name}) => 'Inštalácia ${name} sa nedokončila. Možno bude potrebné nainštalovať ho znova.',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => 'Nepodarilo sa odstrániť ${name}',
			'extensionsPanel.installedFrom' => ({required Object source}) => 'Stiahnuté z ${source}',
			'extensionsPanel.secretsTitle' => ({required Object name}) => 'Uložené prihlasovacie údaje pre ${name}',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => 'Inštalujete ${name} z ${source}, ale verzia, ktorú máte, pochádza z ${installedSource}. Chcete mu sprístupniť prihlasovacie údaje a heslá, ktoré ste uložili pre túto verziu?',
			'extensionsPanel.secretsAllow' => 'Povoliť',
			'extensionsPanel.secretsRemove' => 'Odstrániť ich',
			'extensionsPanel.sourceHam2k' => 'katalógu Ham2K',
			'extensionsPanel.sourceFile' => 'súboru',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => 'Nepodarilo sa odstrániť všetky uložené prihlasovacie údaje pre ${name}, preto nebolo nainštalované. Verzia, ktorú máte, zostáva nezmenená.',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => 'Nepodarilo sa skopírovať všetky uložené prihlasovacie údaje do ${name}, preto nebolo nainštalované. Rozšírenie, ktoré nahrádza, zostáva nezmenené.',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'Nepodarilo sa zistiť, odkiaľ pochádza nainštalované ${name}, preto nebolo aktualizované.',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => '${source} pre toto rozšírenie vrátil ${status}.',
			'extensionsPanel.downloadTooLarge' => 'Stiahnutý súbor je príliš veľký na to, aby bol rozšírením.',
			'extensionsPanel.downloadNotSecure' => 'Sťahovanie bolo presmerované na nezabezpečené miesto.',
			'extensionsPanel.catalogLoading' => 'Načítavanie katalógu…',
			'extensionsPanel.catalogUnreachable' => 'Katalóg je nedostupný',
			'extensionsPanel.builtIn' => 'Vstavané',
			'extensionsPanel.updateAvailableBadge' => 'Aktualizácia k dispozícii',
			'extensionsPanel.updatesAvailableTitle' => 'Aktualizácie rozšírení',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => 'Pre ${name} je k dispozícii aktualizácia.',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} a ${count} ďalších treba aktualizovať.',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} treba aktualizovať.',
			'extensionsPanel.pendingUpdatesSection' => 'Čakajúce aktualizácie',
			'extensionsPanel.updateAllAction' => 'Aktualizovať všetko',
			'extensionsPanel.updatesUnderWay' => 'Tieto aktualizácie už prebiehajú.',
			'extensionsPanel.updatesNothingLeft' => 'Vaše rozšírenia sú aktuálne.',
			'extensionsPanel.updatesNoticeAction' => 'Viac informácií',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Aktualizovať ${count} rozšírenie?', few: 'Aktualizovať ${count} rozšírenia?', other: 'Aktualizovať ${count} rozšírení?', ), 
			'extensionsPanel.upgradeDoneTitle' => 'Vaše rozšírenia sú pripravené',
			'extensionsPanel.upgradeDoneBody' => 'Teraz pochádzajú z katalógu rozšírení Ham2K, takže sa môžu aktualizovať bez čakania na novú verziu aplikácie.',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'Neprenesené: ${names}.',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => 'Nespustili sa: ${names}.',
			'extensionsPanel.upgradeDoneRefusedHint' => 'Stále sú nainštalované a označené v Nastaveniach › Rozšírenia — ich aktualizáciou tam ich obnovíte.',
			'extensionsPanel.upgradeDoneUnservedHint' => 'Katalóg za ne nemá priamu náhradu, preto v ňom hľadajte rozšírenia, ktoré pokrývajú to, čo ste používali.',
			'extensionsPanel.retiredQp' => 'QSO Parties',
			'extensionsPanel.retiredStateparks' => 'Podujatia v štátnych parkoch',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => '${count} z vašich rozšírení ešte nedorazilo. Stiahnu sa, keď bude katalóg rozšírení nabudúce dostupný.',
			'extensionsPanel.runtimeDeadBody' => 'Vaše rozšírenia sa nespustili. Reštart aplikácie by ich mal obnoviť.',
			'extensionsPanel.refusedTitle' => 'Niektoré rozšírenia sa nespustili',
			'extensionsPanel.upgradeBusyTitle' => 'Nastavenie stále prebieha',
			'extensionsPanel.upgradeRuntimeDeadTitle' => 'Vaše rozšírenia nebežia',
			'extensionsPanel.restoreTitle' => 'Niektoré vaše rozšírenia chýbajú',
			'extensionsPanel.restoreBody' => 'Tieto rozšírenia, ktoré ste nainštalovali, nie sú na tomto zariadení. Môžeme ich znova stiahnuť z katalógu rozšírení Ham2K:',
			'extensionsPanel.restoreFromFile' => 'Nainštalované zo súboru. Nainštalujte ich znova z ich súborov alebo ich zabudnite:',
			'extensionsPanel.restoreOtherCatalog' => 'Nainštalované z iného katalógu rozšírení, preto tu nie sú k dispozícii:',
			'extensionsPanel.restoreForget' => 'Zabudnúť',
			'extensionsPanel.restoreInstall' => 'Nainštalovať',
			'extensionsPanel.restoreLater' => 'Neskôr',
			'extensionsPanel.restoreInstalling' => 'Inštalácia vašich rozšírení…',
			'extensionsPanel.restoreDoneTitle' => 'Vaše rozšírenia sú späť',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => 'Znova nainštalované: ${names}.',
			'extensionsPanel.restorePartialTitle' => 'Niektoré rozšírenia sa nepodarilo nainštalovať',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'Nepodarilo sa nainštalovať: ${names}. Ponúkneme ich znova pri ďalšom otvorení aplikácie.',
			'extensionsPanel.restoreBusyBody' => 'Aplikácia stále nastavuje vaše rozšírenia. Ponúkneme ich znova pri ďalšom otvorení aplikácie.',
			'extensionsPanel.restoreRuntimeDeadBody' => 'Znova sme ich nainštalovali, ale vaše rozšírenia sa nespustili. Reštart aplikácie by ich mal obnoviť.',
			'extensionsPanel.revokedTitle' => ({required Object name}) => 'Rozšírenie ${name} bolo stiahnuté',
			'extensionsPanel.revokedBody' => 'Katalóg túto verziu stiahol, preto bola vypnutá.',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => 'Rozšírenie ${name} bolo vypnuté',
			'extensionsPanel.forceDisabledBody' => 'Ham2K toto rozšírenie nateraz vypol.',
			'extensionsPanel.replacedTitle' => ({required Object name}) => 'Rozšírenie ${name} bolo nahradené',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => 'Nahrádza ho ${replacement}. Prepnúť sa môžete v Rozšíreniach.',
			'extensionsPanel.replacedBy' => ({required Object name}) => 'Nahradené rozšírením ${name}',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'Nahradené rozšírením ${name}, ktoré už máte',
			'extensionsPanel.replaceAction' => 'Nahradiť',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => 'Jeho nastavenia sa presunú do ${replacement}, ktoré už máte. Vaše denníky zostanú nedotknuté.',
			'extensionsPanel.downloadHashMismatch' => 'Stiahnutý súbor nie je rozšírenie, ktoré opísal katalóg.',
			'extensionsPanel.catalogVersionUnknown' => ({required Object version, required Object key}) => 'Katalóg nemá verziu ${version} rozšírenia ${key}.',
			'extensionsPanel.catalogLinkUnknown' => 'Tento odkaz do katalógu neurčuje verziu rozšírenia.',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'Katalóg nemá na tejto vetve žiadne vydanie ${key}.',
			'extensionsPanel.installFromLink' => 'Nainštalovať z odkazu',
			'extensionsPanel.unstableReleaseWarning' => 'Toto je nestabilné vydanie, ktoré jeho vydavateľ neoznačil za hotové. Môže sa správať nesprávne a bude naďalej dostávať nestabilné aktualizácie.',
			'extensionsPanel.assistantWarning' => 'Toto je asistent: sleduje všetko, čo počas prevádzky robíte, a sám od seba na to reaguje. Asistenti majú priamy prístup k nastaveniam aplikácie, môžu ovládať vaše rozloženia a počas prevádzky vás môžu vyrušiť. Inštalujte ho iba zo zdroja, ktorému naozaj dôverujete.',
			'extensionsPanel.bleedingReleaseWarning' => 'Toto je vývojové vydanie: rozpracovaná práca, ktorá sa môže pokaziť alebo stratiť svoje nastavenia. Bude naďalej dostávať vývojové aktualizácie.',
			'extensionsPanel.channelUnstable' => 'Nestabilná',
			'extensionsPanel.channelBleeding' => 'Vývojová',
			'extensionsPanel.followsUnstable' => 'Dostáva nestabilné a stabilné vydania',
			'extensionsPanel.followsBleeding' => 'Dostáva vývojové, nestabilné a stabilné vydania',
			'extensionsPanel.followStableAction' => 'Sledovať iba stabilné vydania',
			'extensionsPanel.revokedBadge' => 'Stiahnuté',
			'extensionsPanel.forceDisabledBadge' => 'Vypol Ham2K',
			'extensionsPanel.refusedBadge' => 'Nenačítalo sa',
			'extensionsPanel.downloadNotHttps' => 'Sťahovanie neprebieha cez zabezpečené pripojenie.',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => '${source} nie je pre toto rozšírenie dostupný.',
			'extensionsPanel.detailsAction' => 'Podrobnosti',
			'extensionsPanel.installedFromFile' => 'Nainštalované zo súboru',
			'extensionsPanel.detailsWhatItDoes' => 'Poskytuje podporu pre',
			'extensionsPanel.installedPreloaded' => 'Predinštalované',
			'extensionsPanel.hookAccount' => 'Prihlásenie do účtu',
			'extensionsPanel.hookCallNotes' => 'Poznámky k volacím znakom',
			'extensionsPanel.hookDataFile' => 'Offline dáta',
			'extensionsPanel.hookExport' => 'Export',
			'extensionsPanel.hookLookup' => 'Vyhľadávanie volacích znakov',
			'extensionsPanel.hookScoring' => 'Bodovanie',
			'extensionsPanel.hookSpots' => 'Spoty',
			'extensionsPanel.hookHunting' => ({required Object program}) => 'Lov ${program}',
			'extensionsPanel.hookActivating' => ({required Object program}) => 'Aktivácia ${program}',
			'extensionsPanel.suggestedSection' => 'Navrhované',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => 'Ďalšie k dispozícii (${count})',
			'home.newOperation' => 'Nová prevádzka',
			'home.stationCallsign' => 'Volací znak stanice',
			'home.titleOptional' => 'Názov (nepovinné)',
			'home.emptyList' => 'Zatiaľ žiadne prevádzky. Vytvorte novú a začnite logovať.',
			'home.quickLookup' => 'Rýchle vyhľadávanie',
			'home.nav.operations' => 'Prevádzky',
			'home.nav.chase' => 'Lov',
			'home.nav.logs' => 'Denníky',
			'home.nav.maps' => 'Mapy',
			'home.nav.settings' => 'Nastavenia',
			'home.panels.operations' => 'Zoznam prevádzok',
			'home.panels.operationsDescription' => 'Vaše prevádzky, najnovšie ako prvé.',
			'home.panels.version' => 'Aktuálna verzia',
			'home.panels.versionDescription' => 'Logo Ham2K, názov tejto aplikácie a build, ktorý používate.',
			'home.toggleNav' => 'Zobraziť alebo skryť popisy navigácie',
			'home.logs.title' => 'Denníky',
			'home.logs.titleFor' => 'Denníky pre',
			'home.logs.emptyCallsigns' => 'Zatiaľ žiadne zapísané QSOs',
			'home.logs.emptyQsos' => ({required Object call}) => 'Žiadne QSOs pre ${call}',
			'home.logs.mapNoSelection' => 'Vyberte QSO, aby sa zobrazilo na mape',
			'home.logs.searchHint' => 'Hľadať volací znak alebo meno',
			'home.logs.noSearchMatches' => 'Vášmu hľadaniu nezodpovedajú žiadne QSOs',
			'home.logs.readFailed' => 'Tento denník sa nepodarilo prečítať',
			'home.logs.refreshFailed' => 'Tento denník sa nepodarilo obnoviť, preto sa zobrazuje tak, ako bol naposledy načítaný',
			'home.logs.exportStale' => 'Tento denník sa nepodarilo obnoviť a export by vynechal všetko, čo sa odvtedy zmenilo',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} QSO v tomto denníku sa nepodarilo prečítať', few: '${n} QSOs v tomto denníku sa nepodarilo prečítať', other: '${n} QSOs v tomto denníku sa nepodarilo prečítať', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} QSO v tomto denníku sa nepodarilo prečítať a export by ho vynechal', few: '${n} QSOs v tomto denníku sa nepodarilo prečítať a export by ich vynechal', other: '${n} QSOs v tomto denníku sa nepodarilo prečítať a export by ich vynechal', ), 
			'home.logs.unreadable.details' => 'Podrobnosti…',
			'home.logs.unreadable.title' => 'QSOs, ktoré sa nepodarilo prečítať',
			'home.logs.unreadable.intro' => 'Tieto QSOs sú uložené v tomto zariadení, ale ich údaje sú poškodené, preto ich denník vynecháva. Skopírujte podrobnosti a pošlite ich spolu so žiadosťou o podporu.',
			'home.logs.unreadable.notJson' => ({required Object detail}) => 'Neplatný JSON: ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'Nie je to záznam QSO: údaje sú JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => 'Prevádzka: ${title}',
			'home.logs.unreadable.unknownOperation' => 'Prevádzka sa v tomto zariadení nenašla',
			'home.logs.unreadable.operationLookupFailed' => 'Prevádzku sa nepodarilo vyhľadať',
			'home.logs.unreadable.storedData' => ({required Object count}) => 'Uložené údaje (${count} znakov)',
			'home.logs.unreadable.copied' => 'Podrobnosti skopírované do schránky',
			'home.logs.unreadable.notCopied' => 'Podrobnosti sa nepodarilo skopírovať',
			'home.logs.titleAll' => 'Všetky denníky',
			'home.logs.allCallsigns' => 'Všetky volacie znaky',
			'home.logs.noOperation' => 'Nie je súčasťou prevádzky',
			'home.logs.unsavedTitle' => 'Neuložené zmeny',
			'home.logs.unsavedBody' => 'Toto QSO má zmeny, ktoré ste neuložili.',
			'home.logs.pendingDeleteBody' => 'Toto QSO je označené na vymazanie.',
			'home.logs.editGone' => 'Neuložené: toto QSO už nie je v tomto denníku.',
			'home.logs.discard' => 'Zahodiť',
			'home.logs.sheet.callsigns' => 'Volacie znaky staníc',
			'home.logs.sheet.groupBy' => 'Zoskupiť podľa',
			'home.logs.sheet.period' => 'Obdobie',
			'home.logs.groupBy.none' => 'Nezoskupené',
			'home.logs.groupBy.date' => 'Dátum',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => 'Neznámy kontinent',
			'home.logs.groupBy.unknownEntity' => 'Neznáma entita',
			'home.logs.groupBy.unknownDate' => 'Bez dátumu',
			'home.logs.period.thisMonth' => 'Tento mesiac',
			'home.logs.period.last3Months' => 'Posledné 3 mesiace',
			'home.logs.period.thisYear' => 'Tento rok',
			'home.logs.period.lastYear' => 'Minulý rok',
			'home.logs.period.allTime' => 'Celé obdobie',
			'home.logs.period.custom' => 'Vlastný rozsah',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => 'za ${span}',
			'home.logs.periodTitle.custom' => 'Vlastný rozsah',
			'home.logs.columns.date' => 'Dátum',
			'home.logs.columns.time' => 'Čas',
			'home.logs.columns.freq' => 'Frekvencia',
			'home.logs.columns.mode' => 'Mód',
			'home.logs.columns.call' => 'Volací znak',
			'home.logs.columns.name' => 'Meno',
			'home.logs.columns.station' => 'Stanica',
			'home.logs.columns.band' => 'Pásmo',
			'home.logs.columns.sent' => 'Odoslané',
			'home.logs.columns.rcvd' => 'Prijaté',
			'home.logs.columns.grid' => 'Lokátor',
			'home.logs.columns.state' => 'Štát',
			'home.logs.columns.country' => 'Krajina',
			'home.logs.columns.refs' => 'Ref.',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => 'Importy',
			'home.logs.imports.adif' => 'Importovať ADIF…',
			'home.logs.imports.adifDescription' => 'Pridať spojenia zo súboru ADIF do vašich denníkov',
			'home.logs.imports.pullSection' => 'Stiahnuť zo služieb',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => 'Naposledy stiahnuté ${date}',
			'home.logs.imports.neverPulled' => 'Ešte nestiahnuté: prvé stiahnutie prinesie všetko',
			'home.logs.imports.pullEverything' => 'Stiahnuť všetko',
			'home.logs.imports.pulling' => ({required Object service}) => 'Sťahovanie z ${service}…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => 'Nepodarilo sa stiahnuť z ${service}: ${error}',
			'home.logs.imports.pullsUnavailable' => 'Služby momentálne nie sú k dispozícii',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'QSL lístok',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'Denník QSO',
			'home.logs.panels.qsosDescription' => 'QSOs vybraného volacieho znaku zo všetkých prevádzok.',
			'home.logs.panels.info' => 'Info',
			'home.logs.panels.infoDescription' => 'Celkový počet QSOs alebo vyhľadanie volacieho znaku vybraného QSO.',
			'home.logs.panels.map' => 'Mapa',
			'home.logs.panels.mapDescription' => 'Poloha vybraného QSO.',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Volací znak: ${calls}', few: 'Volacie znaky: ${calls}', other: 'Volacie znaky: ${calls}', ), 
			'home.logs.import.noStationCall' => 'Bez volacieho znaku stanice',
			'home.logs.import.date' => ({required Object date}) => 'Dátum: ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => 'Rozsah dátumov: ${range}',
			'home.logs.import.skippedOne' => '1 záznam sa nepodarilo prečítať',
			'home.logs.import.skippedOther' => ({required Object count}) => '${count} záznamov sa nepodarilo prečítať',
			'home.logs.import.readingTitle' => 'Čítanie súboru ADIF…',
			'home.logs.import.parsingTitle' => 'Spracovanie záznamov…',
			'home.logs.import.comparingTitle' => 'Porovnávanie s predchádzajúcimi importmi…',
			'home.logs.import.checkingTitle' => 'Kontrola duplikátov…',
			'home.logs.import.importingTitle' => 'Importovanie QSOs…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Kb',
			'home.logs.import.checkingDetail' => ({required Object done, required Object total}) => 'Skontrolované ${done} z ${total}',
			'home.logs.import.parsingDetail' => ({required Object done, required Object total}) => '${done} z ${total} Kb',
			'home.logs.import.comparingDetail' => ({required Object done, required Object total}) => 'Porovnané ${done} z ${total}',
			'home.logs.import.importingDetail' => ({required Object imported, required Object total}) => 'Importované ${imported} z ${total}',
			'home.logs.review.sheet' => 'Sady na kontrolu',
			'home.logs.review.title' => 'Kontrola',
			'home.logs.review.column' => 'Problém',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} QSO na kontrolu', few: '${n} QSOs na kontrolu', other: '${n} QSOs na kontrolu', ), 
			'home.logs.review.pin' => 'Ponechať na neskôr',
			'home.logs.review.unpin' => 'Už neponechávať',
			'home.logs.review.dismissAll' => 'Ignorovať všetko',
			'home.logs.review.close' => 'Späť do denníka',
			'home.logs.review.dismiss' => 'Ignorovať',
			'home.logs.review.restore' => 'Obnoviť',
			'home.logs.review.edited' => 'Medzitým upravené',
			'home.logs.review.empty' => 'Tu už nie je čo kontrolovať',
			'home.logs.review.gone' => 'Táto sada na kontrolu už neexistuje',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'loví',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} a ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}, ${second} a ďalšie',
			'chase.station.title' => 'Stanica pre lov',
			'chase.station.stationLabel' => 'Stanica: ',
			'chase.station.operatorLabel' => 'Op: ',
			'chase.station.noLocation' => 'Bez polohy',
			'chase.periodInline.today' => 'dnes',
			'chase.periodInline.thisWeek' => 'tento týždeň',
			'chase.periodInline.last14Days' => 'za posledných 14 dní',
			'chase.periodInline.thisMonth' => 'tento mesiac',
			'chase.periodStats.today' => 'Štatistiky za dnes',
			'chase.periodStats.thisWeek' => 'Štatistiky za tento týždeň',
			'chase.periodStats.last14Days' => 'Štatistiky za posledných 14 dní',
			'chase.periodStats.thisMonth' => 'Štatistiky za tento mesiac',
			'chase.period.today' => 'Dnes',
			'chase.period.thisWeek' => 'Tento týždeň',
			'chase.period.last14Days' => 'Posledných 14 dní',
			'chase.period.thisMonth' => 'Tento mesiac',
			'chase.goals.title' => 'Ciele lovu',
			'chase.goals.remove' => ({required Object name}) => 'Prestať loviť ${name}',
			'chase.goals.extensionsTitle' => 'Ďalšie programy pre lov',
			'chase.goals.setSetting' => ({required Object label}) => 'Nastaviť ${label}',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} nie je lokátor',
			'chase.panels.logging' => 'QSOs',
			'chase.panels.loggingDescription' => 'Ovládanie logovania nad QSOs ulovenými v danom období.',
			'chase.panels.info' => 'Info',
			'chase.panels.infoDescription' => 'Logovaný volací znak alebo štatistiky za obdobie.',
			'chase.panels.spots' => 'Spoty',
			'chase.panels.spotsDescription' => 'Stanice spotované v éteri, pripravené na lov.',
			'chase.panels.map' => 'Mapa',
			'chase.panels.mapDescription' => 'QSOs za obdobie a logovaná stanica.',
			'chase.claims.checking' => 'Kontrola QSOs pre lov',
			'chase.claims.rebuilding' => ({required Object program}) => 'Kontrola denníka pre ${program}',
			'chase.claims.progress' => ({required Object done, required Object total}) => '${done} z ${total} QSOs',
			'chase.notice.newRef' => ({required Object program}) => 'Nová ref. ${program}',
			'chase.notice.newRefGuess' => ({required Object program}) => 'Asi nová ref. ${program}',
			'chase.notice.newBand' => ({required Object program}) => 'Nové pásmo ${program}',
			'chase.notice.newBandGuess' => ({required Object program}) => 'Asi nové pásmo ${program}',
			'chase.notice.newMode' => ({required Object program}) => 'Nový mód ${program}',
			'chase.notice.newModeGuess' => ({required Object program}) => 'Asi nový mód ${program}',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program} nepotvrdené',
			'chase.notice.programGuess' => ({required Object notice}) => 'Asi ${notice}',
			'chase.alerts.title' => 'Upozornenia',
			'chase.alerts.newRef' => 'Nová referencia',
			'chase.alerts.newBand' => 'Nové pásmo',
			'chase.alerts.newMode' => 'Nový mód',
			'chase.alerts.unconfirmed' => 'Nepotvrdené',
			'chase.checklists' => 'Postup lovu',
			'chase.imports.importFrom' => ({required Object label}) => 'Importovať ${label}',
			'chase.imports.pickTitle' => ({required Object file}) => 'Importovať ${file} ako',
			'chase.imports.done' => ({required Object count, required Object program, required Object file}) => 'Importovaných ${count} záznamov ${program} z ${file}',
			'chase.imports.doneSkipped' => ({required Object count, required Object program, required Object file, required Object skipped}) => 'Importovaných ${count} záznamov ${program} z ${file}, preskočených ${skipped}, ktoré sa nedali prečítať',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file} neobsahuje nič, čo by sa dalo importovať do ${program}',
			'chase.imports.failed' => ({required Object file, required Object program}) => 'Súbor ${file} sa pre ${program} nepodarilo prečítať',
			'chase.imports.unreadable' => ({required Object program, required Object skipped, required Object file}) => 'Pre ${program} sa nepodarilo prečítať žiadny z ${skipped} záznamov v ${file}',
			'chase.imports.noProgram' => ({required Object file}) => 'Súbor ${file} nevie importovať žiadny program pre lov',
			'dialogs.operationDetails' => 'Podrobnosti o prevádzke',
			'dialogs.activities' => 'Aktivity',
			'dialogs.stationCallsign' => 'Volací znak stanice',
			'dialogs.advanced' => 'Pokročilé',
			'dialogs.operatingPosition' => 'Pracovisko (viac staníc)',
			'dialogs.stationOwnerCall' => 'Volací znak majiteľa stanice',
			'dialogs.assistance' => 'Asistencia',
			'dialogs.assistanceDescription' => 'Používať spotovacie služby a iné zdroje informácií',
			'dialogs.selfSpotting' => 'Self-spotovanie',
			'dialogs.selfSpottingDescription' => 'Povoliť funkcie, ktoré hlásia informácie o vašej frekvencii',
			'dialogs.disabledByRules' => ({required Object rules}) => 'Vypnuté kvôli pravidlám ${rules}',
			'dialogs.lookupDespiteAssistance.title' => 'Vyhľadať online?',
			'dialogs.lookupDespiteAssistance.body' => 'Asistencia je pre túto prevádzku vypnutá. Vyhľadanie všetkých QSOs tentoraz použije online služby ako QRZ.',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'Asistencia je pre túto prevádzku vypnutá kvôli pravidlám ${rules}. Vyhľadanie všetkých QSOs tentoraz použije online služby ako QRZ.',
			'dialogs.lookupDespiteAssistance.action' => 'Vyhľadať online',
			'dialogs.notes' => 'Poznámky',
			'dialogs.deleteOperationTitle' => 'Vymazať prevádzku',
			'dialogs.purgeTestsTitle' => 'Vyčistiť testovacie prevádzky',
			'dialogs.purgeTestsBody' => 'Týmto sa natrvalo vymažú tieto testovacie prevádzky a ich QSOs. Toto sa nedá vrátiť späť.',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Navyše ${count} testovacie spojenie, ktoré nepatrí do žiadnej prevádzky.', few: 'Navyše ${count} testovacie spojenia, ktoré nepatria do žiadnej prevádzky.', other: 'Navyše ${count} testovacích spojení, ktoré nepatria do žiadnej prevádzky.', ), 
			'dialogs.purgeTestsAction' => 'Vyčistiť',
			'dialogs.syncAllTitle' => 'Nahradiť denník tohto zariadenia?',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALL zálohuje a vymaže ${qsos} z tohto zariadenia a potom znova stiahne denník účtu zo servera. Záloha zostane v databáze tohto zariadenia.',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} QSO ešte nebolo synchronizované — server ho nikdy neprijal a NEVRÁTI sa.', few: '${n} QSOs ešte neboli synchronizované — server ich nikdy neprijal a NEVRÁTIA sa.', other: '${n} QSOs ešte nebolo synchronizovaných — server ich nikdy neprijal a NEVRÁTIA sa.', ), 
			'dialogs.syncAllAction' => 'Vymazať a znova synchronizovať',
			'dialogs.receivedPurgesTitle' => 'Testovacie prevádzky odstránené inde',
			'dialogs.receivedPurgesBody' => 'Tieto boli vymazané ako testovacie prevádzky na inom zariadení. Odstrániť ich aj tu? Týmto sa natrvalo vymažú spolu s ich QSOs a nedá sa to vrátiť späť.',
			'dialogs.receivedPurgesAction' => 'Odstrániť',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => 'Neplatný volací znak: ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => 'Neplatné volacie znaky: ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => 'Doteraz vysielal ${previous}. Pre nové spojenia sa zapíše ${typed}.',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'Doteraz nie je zapísaný žiadny operátor. Pre nové spojenia sa zapíše ${typed}.',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'Táto prevádzka už má spojenia od ${calls}. ${typed} sa zapíše iba pre nové.',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Zapísať ${typed} ako operátora aj pre už zapísané spojenie', few: 'Zapísať ${typed} ako operátora aj pre všetky ${count} už zapísané spojenia', other: 'Zapísať ${typed} ako operátora aj pre všetkých ${count} už zapísaných spojení', ), 
			'dialogs.callChange.operatorSeveralStations' => 'Pri použití viacerých staníc v éteri nie sú samostatní operátori podporovaní',
			'dialogs.callChange.contactsUnreadable' => 'Spojenia tejto prevádzky sa nepodarilo prečítať, preto zmena volacieho znaku tu neponúkne ich aktualizáciu',
			'dialogs.callChange.restampFailed' => ({required Object error}) => 'Už zapísané spojenia sa nepodarilo aktualizovať, preto sa nič nezmenilo: ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object written, required Object planned}) => 'Aktualizovaných bolo ${written} z ${planned} spojení — ostatné už nie sú v tejto prevádzke',
			'operation.deletedReadOnly' => 'Táto prevádzka je vymazaná. Obnovte ju, ak chcete zapisovať spojenia alebo robiť zmeny.',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSOs',
			'operation.tabs.info' => 'INFO',
			'operation.tabs.spots' => 'SPOTY',
			'operation.tabs.map' => 'MAPA',
			'operation.tabs.qsosPlain' => 'QSOs',
			'operation.tabs.clock' => 'Hodiny',
			'operation.tabs.weather' => 'Počasie',
			'operation.tabs.website' => 'Webová stránka',
			'operation.tabs.remoteScreen' => 'Vzdialená obrazovka',
			'operation.tabs.solar' => 'Slnko',
			'operation.tabs.radio' => 'Rádio',
			'operation.tabs.summaries' => 'Súhrny prevádzky',
			'operation.positions.nobodyYet' => 'Túto prevádzku zatiaľ nezdieľajú žiadne ďalšie pracoviská.',
			'operation.positions.positionLabel' => ({required Object number}) => 'Prac.: ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op: ${call}',
			'operation.positions.unnamedPosition' => 'Iné pracovisko',
			'operation.positions.thisDevice' => 'Naše pracovisko',
			'operation.positions.nameIn' => ' v ',
			'operation.positions.panelTitle' => 'Pracoviská',
			'operation.positions.panelDescription' => 'Čo práve zapisuje každé pracovisko, ktoré zdieľa túto prevádzku.',
			'operation.deleteOperation' => 'Vymazať prevádzku',
			'operation.loggingControlsStale' => 'Polia aktivít môžu byť neaktuálne — otvorte prevádzku znova, aby sa obnovili',
			'operation.scoringQsos' => 'Bodovanie QSOs',
			'operation.vfoKeysNoFrequency' => 'Chýba frekvencia, od ktorej ladiť — zadajte ju alebo pripojte rádio',
			'operation.spotKeysNoneUp' => 'Vyššie v pásme už nie sú žiadne spoty',
			'operation.spotKeysNoneDown' => 'Nižšie v pásme už nie sú žiadne spoty',
			'operation.spotKeysNoMultUp' => 'Vyššie v pásme už nie sú žiadne nové násobiče',
			'operation.spotKeysNoMultDown' => 'Nižšie v pásme už nie sú žiadne nové násobiče',
			'operation.spotKeysWrappedUp' => 'Pokračuje sa od spodného okraja pásma',
			'operation.spotKeysWrappedDown' => 'Pokračuje sa od horného okraja pásma',
			'operation.generalOperation' => 'Všeobecná prevádzka',
			'operation.lifecycle.paused' => 'Pozastavená',
			'operation.lifecycle.pausedFor' => ({required Object time}) => 'Pozastavená na ${time}',
			'operation.lifecycle.completed' => 'Prevádzka ukončená',
			'operation.lifecycle.start' => 'Označiť začiatok',
			'operation.lifecycle.pause' => 'Pozastaviť',
			'operation.lifecycle.continueOperation' => 'Pokračovať',
			'operation.lifecycle.restart' => 'Znova spustiť',
			'operation.lifecycle.exports' => 'Exporty',
			'operation.lifecycle.end' => 'Ukončiť prevádzku',
			'operation.lifecycle.moveFailed' => 'Nepodarilo sa zmeniť stav prevádzky',
			'operation.lifecycle.started' => 'Spustená',
			'operation.lifecycle.restarted' => 'Znova spustená',
			'operation.lifecycle.restartedAfter' => ({required Object name, required Object time}) => '${name} po ${time}',
			'operation.lifecycle.finished' => 'Ukončená',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object qsos, required Object time}) => '${name}, s ${qsos} za ${time}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => 'Posledný export\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => 'Posledný export dňa\n${date}',
			'operation.lifecycle.justNow' => 'práve teraz',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'pred ${count} minútou', few: 'pred ${count} minútami', other: 'pred ${count} minútami', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'pred ${count} hodinou', few: 'pred ${count} hodinami', other: 'pred ${count} hodinami', ), 
			'operation.titleFor' => ({required Object value}) => 'pre ${value}',
			'operation.titleAt' => ({required Object value}) => 'na ${value}',
			'operation.segmentNow' => ({required Object description}) => 'Teraz ${description}',
			'operation.testOperationSuffix' => 'Testovanie',
			'operation.menu.showRstFields' => 'Zobraziť polia RST',
			'operation.menu.showStateField' => 'Zobraziť pole Štát',
			'operation.menu.showGridField' => 'Zobraziť pole Lokátor',
			'operation.menu.showOptionalFields' => 'Zobraziť nepovinné logovacie polia',
			'operation.menu.includeOurExchange' => 'Zahrnúť našu výmenu do logovacích polí',
			'operation.menu.showDeletedQsos' => 'Zobraziť vymazané QSOs',
			'operation.menu.showDeletedOps' => 'Zobraziť vymazané prevádzky',
			'operation.menu.showQsoNumbers' => 'Zobraziť čísla QSO',
			'operation.menu.lookupAllQsos' => 'Vyhľadať všetky QSOs',
			'operation.menu.loggingSettingsTitle' => 'Nastavenia logovania',
			'operation.menu.actionsSection' => 'Akcie',
			'operation.layout.title' => 'Pridať panel',
			'operation.layout.availableSection' => 'Panely k dispozícii',
			'operation.layout.panelSettings' => ({required Object panel}) => 'Nastavenia panelu ${panel}',
			'operation.layout.panelSettingsAction' => 'Nastavenia panelu',
			'operation.layout.panelImportFile' => 'Importovať zo súboru…',
			'operation.layout.panelExportFile' => 'Exportovať do súboru…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => 'Uložené do ${location}',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'Nepodarilo sa uložiť súbor: ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'Nepodarilo sa prečítať tento súbor: ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => 'Panel ${panel} nemohol prijať tento súbor',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => 'Panel ${panel} nemohol vykonať ${entry}',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => 'Panel ${panel} nemohol uložiť svoje nastavenia',
			'operation.layout.viewName' => 'Zobrazenie prevádzky',
			'operation.layout.viewOptions' => 'Možnosti rozloženia zobrazenia',
			'operation.layout.viewTitleBuiltIn' => 'Toto zobrazenie je vstavané v aplikácii, rovnako ako jeho názov',
			'operation.layout.resetOptions' => 'Obnoviť predvolené',
			'operation.layout.removePane' => 'Odstrániť',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => 'Obnoviť predvolené nastavenia panelu ${panel}?',
			'operation.layout.resetPaneConfirmBody' => 'Jeho názov, hlavička a veľkosť sa vrátia na predvolené. Zvyšok rozloženia zostane nezmenený.',
			'operation.layout.resetViewConfirm' => 'Obnoviť predvolené rozloženie tohto zobrazenia?',
			'operation.layout.resetViewConfirmBody' => 'Panely sa vrátia do predvoleného usporiadania a možnosti zobrazenia aj všetkých panelov sa vrátia na predvolené.',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => 'Nastavenia rozloženia panelu ${panel}',
			'operation.layout.paneTitle' => 'Názov',
			'operation.layout.paneShowHeader' => 'Zobraziť hlavičku',
			'operation.layout.paneShowHeaderTabset' => 'Vždy zobrazená, kým tento panel zdieľa skupinu — cez hlavičku sa dostanete k ostatným',
			'operation.layout.paneInherit' => 'Podľa aplikácie',
			'operation.layout.searchHint' => 'Hľadať panely',
			'operation.layout.noPanelsMatch' => 'Hľadaniu nezodpovedá žiadny panel.',
			'operation.layout.nothingToAdd' => 'Toto zobrazenie už má všetky možné panely',
			'operation.layout.addPanel' => ({required Object panel}) => 'Pridať ${panel}',
			'operation.layout.showPreview' => ({required Object panel}) => 'Náhľad ${panel}',
			'operation.layout.missingExtension' => ({required Object name}) => 'Chýba rozšírenie „${name}“',
			'operation.layout.missingExtensionEnable' => 'Povoliť',
			'operation.layout.missingExtensionInstall' => 'Nainštalovať…',
			'operation.layout.missingExtensionWontRun' => 'Táto verzia sa nespustí. Aktualizujte ju v Nastaveniach › Rozšírenia.',
			'operation.layout.missingExtensionUnavailable' => 'V tejto aplikácii nie je k dispozícii',
			'operation.layout.missingExtensionNotInCatalog' => 'Nie je v katalógu',
			'operation.layout.missingExtensionCatalogUnreachable' => 'Nepodarilo sa pripojiť ku katalógu. Skúste to znova',
			'operation.layout.missingExtensionFailed' => 'Nevyšlo to. Skúste to znova',
			'operation.layout.previewUnavailable' => 'Obrázok náhľadu tohto panelu sa nepodarilo zobraziť.',
			'operation.layout.nestedPaneTitle' => 'Viac',
			'operation.layout.layouts.defaultName' => 'Predvolené',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'Rozloženie ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'Rozloženie: ${name}',
			'operation.layout.layouts.menuNew' => 'Nové…',
			'operation.layout.layouts.menuExport' => 'Exportovať…',
			'operation.layout.layouts.menuImport' => 'Importovať…',
			'operation.layout.layouts.menuTitle' => 'Rozloženia',
			'operation.layout.layouts.newTitle' => 'Nové rozloženie',
			'operation.layout.layouts.editTitle' => 'Upraviť rozloženie',
			'operation.layout.layouts.edit' => 'Upraviť',
			'operation.layout.layouts.duplicateCurrent' => 'Duplikovať aktuálne rozloženie',
			'operation.layout.layouts.startFromDefault' => 'Začať z predvoleného rozloženia',
			'operation.layout.layouts.nameLabel' => 'Názov',
			'operation.layout.layouts.descriptionLabel' => 'Popis',
			'operation.layout.layouts.create' => 'Vytvoriť',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => 'Uložiť zmeny v rozložení „${name}“?',
			'operation.layout.layouts.leaveEditBody' => 'Toto rozloženie má zmeny, ktoré ste neuložili.',
			'operation.layout.layouts.discard' => 'Zahodiť',
			'operation.layout.layouts.deleteTitle' => 'Vymazať toto rozloženie?',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => 'Ste si istí, že chcete vymazať rozloženie „${name}“?',
			'operation.layout.layouts.exportTitle' => 'Exportovať rozloženie',
			'operation.layout.layouts.exportPick' => 'Panely na export',
			'operation.layout.layouts.tabSet' => 'Sada tabov',
			'operation.layout.layouts.exportAction' => 'Exportovať',
			'operation.layout.layouts.exported' => ({required Object location}) => 'Rozloženie uložené do ${location}',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'Nepodarilo sa exportovať rozloženie: ${error}',
			'operation.layout.layouts.importTitle' => 'Importovať rozloženie',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => 'Vytvorené pre zobrazenie ${view}: panely, ktoré má iba toto zobrazenie, sa vynechajú.',
			'operation.layout.layouts.viewHome' => 'Domov',
			'operation.layout.layouts.viewOperation' => 'Prevádzka',
			'operation.layout.layouts.viewLogs' => 'Denníky',
			'operation.layout.layouts.viewChase' => 'Lov',
			'operation.layout.layouts.importAsNew' => 'Ako nové rozloženie',
			'operation.layout.layouts.importReplace' => 'Namiesto tohto rozloženia',
			'operation.layout.layouts.importAdd' => 'Pridané k tomuto rozloženiu',
			'operation.layout.layouts.importAddHint' => 'Panely sa pridajú do nového stĺpca vpravo.',
			'operation.layout.layouts.importPick' => 'Panely na import',
			'operation.layout.layouts.importReplaceSettings' => 'Nahradiť nastavenia panelov, ktoré sú tu už nastavené',
			'operation.layout.layouts.importAction' => 'Importovať',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} nie je rozloženie, ktoré táto aplikácia vie prečítať: ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'text nie je platný YAML (riadok ${line})',
			'operation.layout.layouts.problemNotLayoutFile' => 'nie je to súbor rozloženia Ham2K',
			'operation.layout.layouts.problemNewerVersion' => 'zapísala ho novšia verzia aplikácie',
			'operation.layout.layouts.problemNoArrangement' => 'neobsahuje žiadne usporiadanie',
			'operation.layout.layouts.problemMalformed' => 'časť z neho nezodpovedá formátu rozloženia',
			'operation.layout.layouts.problemTooLarge' => 'je príliš veľký',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'Nepodarilo sa otvoriť súbor: ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'Nepodarilo sa importovať rozloženie: ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'Nepodarilo sa skopírovať rozloženie: ${error}',
			'operation.layout.layouts.importNothing' => 'Nebol vybraný žiadny panel, takže sa nič neimportovalo.',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => 'Vynechané: ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => 'Ponechané ${panels}: usporiadanie pre malú obrazovku sa bez neho nezaobíde.',
			'operation.layout.layouts.notOffered' => 'V tomto zobrazení nie je k dispozícii',
			'operation.layout.layouts.alreadyPlaced' => 'Už je v tomto rozložení',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => 'Vyžaduje ${name}',
			'operation.layout.layouts.listRecoveredTitle' => 'Názvy rozložení sa nepodarilo prečítať',
			'operation.layout.layouts.listRecoveredBody' => 'Zoznam rozložení tohto zobrazenia sa nepodarilo prečítať. Všetky rozloženia tu stále sú, namiesto názvu majú číslo.',
			'operation.layout.editLayout' => 'Upraviť rozloženie',
			'operation.layout.editingLayout' => 'Úprava rozloženia',
			'operation.layout.editingLayoutShort' => 'Úprava',
			'operation.layout.revertLayout' => 'Zahodiť zmeny rozloženia',
			'operation.layout.done' => 'Hotovo',
			'operation.layout.layoutUnreadableTitle' => 'Rozloženie sa nepodarilo prečítať',
			'operation.layout.layoutUnreadableBody' => 'Vaše uložené rozloženie sa nepodarilo prečítať, preto sa namiesto neho zobrazuje predvolené usporiadanie. Pôvodné rozloženie sa neprepíše, kým sa nerozhodnete toto ponechať.',
			'operation.layout.layoutUnreadableAction' => 'Použiť toto rozloženie',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => 'Panel ${panel} sa nepodarilo zobraziť',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: poslal viac ako ${max} znakov',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: jeho grafika má viac ako ${max} prvkov',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: jeho grafika je vnorená hlbšie ako ${max} úrovní',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => 'Panel ${panel} sa nepodarilo zobraziť: jeho grafika nie je samostatná',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: jeho scéna má viac ako ${max} vrstiev',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: jeho scéna má viac ako ${max} ovládacích prvkov',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: časť jeho scény má viac ako ${max} položiek',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: reťazec scény je dlhší ako ${max} znakov',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => 'Panel ${panel} sa nepodarilo zobraziť: jeho rozloženie je vnorené hlbšie ako ${max} úrovní',
			'operation.layout.panelRenderRetry' => 'Skúsiť znova',
			'operation.layout.panelActionFailed' => 'Akcia panelu zlyhala. Skúste to znova.',
			'operation.layout.panels.loggingDescription' => 'Denník a vstupné polia',
			'operation.layout.panels.infoDescription' => 'Čo vieme o protistanici',
			'operation.layout.panels.infoTheme' => 'Téma',
			'operation.layout.panels.infoThemeApp' => 'Automaticky',
			'operation.layout.panels.infoThemeGray' => 'Sivá',
			'operation.layout.panels.infoThemeMuted' => 'Tlmená',
			'operation.layout.panels.infoThemeContrast' => 'Kontrastná',
			'operation.layout.panels.infoThemeTeal' => 'Modrozelená',
			'operation.layout.panels.infoChecklistStyle' => 'Štýl kontrolného zoznamu',
			'operation.layout.panels.infoHighlightPending' => 'Zvýrazniť čakajúce',
			'operation.layout.panels.infoHighlightWorked' => 'Zvýrazniť urobené',
			'operation.layout.panels.spotsDescription' => 'Spoty z clustrov a programov aktivít',
			'operation.layout.panels.mapDescription' => 'Kde sú protistanice',
			'operation.layout.panels.summariesDescription' => 'Štatistiky a výsledky prevádzky, v sekciách a poradí podľa vášho výberu',
			'operation.layout.panels.summariesSections' => 'Sekcie a poradie',
			'operation.layout.panels.summariesDays' => 'Každý deň',
			'operation.layout.panels.summariesReset' => 'Obnoviť zoznam',
			'operation.layout.panels.summariesAllHidden' => 'Všetky sekcie sú skryté. V nastaveniach tohto panelu vyberte tie, ktoré sa majú zobraziť.',
			'operation.layout.panels.clockDescription' => 'Hodiny v ľubovoľnom časovom pásme',
			'operation.layout.panels.clockFace' => 'Ciferník',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'Analógový',
			'operation.layout.panels.clockZone' => 'Časové pásmo',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'Toto zariadenie',
			'operation.layout.panels.clockShowSeconds' => 'Zobraziť sekundy',
			'operation.layout.panels.weatherDescription' => 'Aktuálne podmienky a predpoveď na ďalších osem hodín tam, kde vysielate',
			'operation.layout.panels.weatherUseOperationLocation' => 'Použiť polohu prevádzky',
			'operation.layout.panels.weatherLocation' => 'Poloha',
			'operation.layout.panels.weatherLocationDescription' => 'Lokátor (FN31pr) alebo šírka,dĺžka. Ignoruje sa, kým je zaškrtnuté ‚Použiť polohu prevádzky’.',
			'operation.layout.panels.weatherNoLocation' => 'Poloha nie je nastavená. Zadajte polohu v nastaveniach tohto panelu alebo ho umiestnite do prevádzky, ktorá polohu má.',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => 'Nepodarilo sa prečítať polohu ${location}. Použite lokátor ako FN31pr alebo 42.36,-71.06.',
			'operation.layout.panels.weatherUnreachable' => 'Nepodarilo sa pripojiť k Open-Meteo — chýba sieť? Čoskoro to skúsime znova.',
			'operation.layout.panels.weatherUnreadable' => 'Open-Meteo odpovedalo, ale ničím čitateľným. Čoskoro to skúsime znova.',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => 'nárazy ${speed}',
			'operation.layout.panels.panelAgeNow' => 'práve teraz',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'pred ${count} min', few: 'pred ${count} min', other: 'pred ${count} min', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'pred ${count} h', few: 'pred ${count} h', other: 'pred ${count} h', ), 
			'operation.layout.panels.weatherConditions.unknown' => 'Neznáme',
			'operation.layout.panels.weatherConditions.sunny' => 'Slnečno',
			'operation.layout.panels.weatherConditions.clear' => 'Jasno',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'Prevažne slnečno',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'Prevažne jasno',
			'operation.layout.panels.weatherConditions.partlyCloudy' => 'Polojasno',
			'operation.layout.panels.weatherConditions.cloudy' => 'Zamračené',
			'operation.layout.panels.weatherConditions.foggy' => 'Hmla',
			'operation.layout.panels.weatherConditions.rimeFog' => 'Mrznúca hmla',
			'operation.layout.panels.weatherConditions.lightDrizzle' => 'Slabé mrholenie',
			'operation.layout.panels.weatherConditions.drizzle' => 'Mrholenie',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => 'Silné mrholenie',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => 'Slabé mrznúce mrholenie',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => 'Mrznúce mrholenie',
			'operation.layout.panels.weatherConditions.lightRain' => 'Slabý dážď',
			'operation.layout.panels.weatherConditions.rain' => 'Dážď',
			'operation.layout.panels.weatherConditions.heavyRain' => 'Silný dážď',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => 'Slabý mrznúci dážď',
			'operation.layout.panels.weatherConditions.freezingRain' => 'Mrznúci dážď',
			'operation.layout.panels.weatherConditions.lightSnow' => 'Slabé sneženie',
			'operation.layout.panels.weatherConditions.snow' => 'Sneženie',
			'operation.layout.panels.weatherConditions.heavySnow' => 'Silné sneženie',
			'operation.layout.panels.weatherConditions.snowGrains' => 'Snehové zrná',
			'operation.layout.panels.weatherConditions.lightShowers' => 'Slabé prehánky',
			'operation.layout.panels.weatherConditions.showers' => 'Prehánky',
			'operation.layout.panels.weatherConditions.heavyShowers' => 'Silné prehánky',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => 'Slabé snehové prehánky',
			'operation.layout.panels.weatherConditions.snowShowers' => 'Snehové prehánky',
			'operation.layout.panels.weatherConditions.thunderstorm' => 'Búrka',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'Slabé búrky s krupobitím',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'Búrka s krupobitím',
			'operation.layout.panels.websiteDescription' => 'Webová stránka podľa vášho výberu v paneli',
			'operation.layout.panels.websiteUrl' => 'Adresa',
			'operation.layout.panels.websiteRefresh' => 'Obnovovanie',
			'operation.layout.panels.websiteRefreshNever' => 'Nikdy',
			'operation.layout.panels.websiteRefresh1' => 'Každú minútu',
			'operation.layout.panels.websiteRefresh5' => 'Každých 5 minút',
			'operation.layout.panels.websiteRefresh15' => 'Každých 15 minút',
			'operation.layout.panels.websiteTitle' => 'Názov panelu',
			'operation.layout.panels.websiteRefreshNow' => 'Obnoviť teraz',
			'operation.layout.panels.websiteNoUrl' => 'Zatiaľ bez adresy. Otvorte nastavenia tohto panelu a vyberte stránku.',
			'operation.layout.panels.websiteBadUrl' => 'Toto nevyzerá ako webová adresa. Musí začínať na https://',
			'operation.layout.panels.websiteNotHttps' => 'Zobraziť sa tu dajú iba adresy https://.',
			'operation.layout.panels.websiteUnsupported' => 'Na tomto systéme sa webové stránky v paneli zobraziť nedajú.',
			'operation.layout.panels.websiteOpenExternally' => 'Otvoriť v prehliadači',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'Nepodarilo sa načítať stránku: ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => 'Späť na ${site}',
			'operation.layout.panels.remoteScreenDescription' => 'Obrazovka, aplikácia alebo okno zdieľané iným z vašich zariadení.',
			'operation.layout.panels.remoteScreenTarget' => 'Obrazovka',
			'operation.layout.panels.remoteScreenChoose' => 'Vybrať obrazovku…',
			'operation.layout.panels.remoteScreenPickerTitle' => 'Zdieľané obrazovky',
			'operation.layout.panels.remoteScreenPickerEmpty' => 'Žiadne z vašich zariadení nezdieľa obrazovku. Na zariadení, ktoré chcete vidieť, zapnite Zdieľať obrazovky a okná v Nastaveniach → Iné zariadenia.',
			'operation.layout.panels.remoteScreenUnset' => 'Nie je vybraná žiadna obrazovka. Otvorte nastavenia tohto panelu a vyberte jednu, ktorú zdieľajú vaše iné zariadenia.',
			'operation.layout.panels.remoteScreenConnecting' => 'Pripája sa…',
			'operation.layout.panels.remoteScreenPeerAway' => 'Toto zariadenie práve nie je pripojené.',
			'operation.layout.panels.remoteScreenNotOffered' => 'Toto zariadenie prestalo zdieľať túto obrazovku.',
			'operation.layout.panels.remoteScreenNoListener' => 'Toto zariadenie nemôže prijímať pripojenia — skontrolujte jeho firewall.',
			'operation.layout.panels.remoteScreenNoLan' => 'Obrazovky sa zdieľajú iba cez lokálnu sieť, nie cez Bluetooth.',
			'operation.layout.panels.remoteScreenRefused' => 'Toto zariadenie odmietlo zdieľať túto obrazovku.',
			'operation.layout.panels.remoteScreenAdjust' => 'Upraviť zobrazenie',
			'operation.layout.panels.remoteScreenDetail' => 'Detail',
			'operation.layout.panels.remoteScreenDetailStandard' => 'Štandardný',
			'operation.layout.panels.remoteScreenDetailHigh' => 'Vysoký',
			'operation.layout.panels.remoteScreenDetailMaximum' => 'Maximálny',
			'operation.layout.panels.remoteScreenAdjustDone' => 'OK',
			'operation.layout.panels.remoteScreenZoomIn' => 'Priblížiť',
			'operation.layout.panels.remoteScreenZoomOut' => 'Oddialiť',
			'operation.layout.panels.remoteScreenStopped' => 'Táto obrazovka alebo okno sa už nezobrazuje.',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'Toto zariadenie nedokázalo zachytiť obrazovku — možno potrebuje povolenie na nahrávanie obrazovky.',
			'operation.layout.panels.remoteScreenNoAnswer' => 'Toto zariadenie neodpovedalo. Možno nemá zapnuté zdieľanie obrazovky.',
			'operation.layout.panels.remoteScreenNoMedia' => 'Nepodarilo sa otvoriť pripojenie pre obraz. Skontrolujte firewall na tomto zariadení.',
			'operation.layout.panels.remoteScreenWrongAddress' => 'Toto zariadenie odmietlo pripojenie pre obraz, pretože prišlo z inej sieťovej adresy. Ak je toto zariadenie vo viacerých sieťach, používajte iba jednu.',
			'operation.layout.panels.solarDescription' => 'Slnečné a geomagnetické podmienky so šírením na jednotlivých pásmach',
			'operation.layout.panels.solarUnreachable' => 'Nepodarilo sa pripojiť k hamqsl.com — chýba sieť? Čoskoro to skúsime znova.',
			'operation.layout.panels.solarUnreadable' => 'hamqsl.com odpovedalo, ale nie údajmi, ktoré by sme mohli použiť. Čoskoro to skúsime znova.',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => 'Deň',
			'operation.layout.panels.solarBandNight' => 'Noc',
			'operation.layout.panels.solarBandGood' => 'Dobré',
			'operation.layout.panels.solarBandFair' => 'Priemerné',
			'operation.layout.panels.solarBandPoor' => 'Slabé',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => 'Zdroje: ${primary}, ${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => 'Pripojenie má problémy — vynechávajú sa snímky.',
			'operation.layout.panels.remoteScreenStalled' => 'Snímky prestali prichádzať — toto pripojenie môže byť príliš pomalé.',
			'operation.layout.panels.radioDescription' => 'Predný panel rádia — frekvencia, mód a výkon cez CAT ovládanie',
			'operation.layout.panels.radioStyle' => 'Štýl',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'Moderný',
			'operation.layout.panels.radioRadio' => 'Rádio',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A — ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A — nie je určené žiadne rádio',
			'operation.layout.panels.radioNoRadio' => 'Žiadne rádio na zobrazenie. Vyberte ho v nastaveniach tohto panelu alebo ho pridajte v Konfigurácii stanice.',
			'operation.layout.panels.radioNotConfigured' => 'Toto rádio ešte nie je nakonfigurované. Vyberte jeho port alebo adresu v Konfigurácii stanice.',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => 'Rádio nie je pripojené',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'Pripojiť toto rádio',
			'operation.layout.panels.radioDisconnect' => 'Odpojiť toto rádio',
			'operation.layout.panels.radioStopConnecting' => 'Prestať pripájať toto rádio',
			'operation.layout.panels.radioStale' => 'BEZ ÚDAJOV',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'PSV',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'vysoké PSV',
			'operation.layout.panels.rotatorNoRotator' => 'Žiadny rotátor na zobrazenie. Vyberte ho v nastaveniach tohto panelu alebo ho pridajte v Konfigurácii stanice.',
			'operation.layout.panels.rotatorNoLocation' => 'Chýba poloha, na ktorú by sa dala mapa vycentrovať. Nastavte ju v nastaveniach tohto panelu.',
			'operation.layout.panels.rotatorDisconnected' => 'odpojený',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => 'neodpovedá',
			'operation.layout.panels.rotatorResetView' => 'Znova zobraziť celú mapu',
			'operation.layout.panels.mapResetView' => 'Späť na vlastné zobrazenie panelu',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '${degrees}° el',
			'operation.layout.panels.rotatorNorth' => 'S',
			'operation.layout.panels.rotatorEast' => 'V',
			'operation.layout.panels.rotatorSouth' => 'J',
			'operation.layout.panels.rotatorWest' => 'Z',
			'operation.layout.htmlPanelUnsupported' => 'Tento panel potrebuje webové zobrazenie, ktoré táto platforma neposkytuje',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'Tento panel potrebuje izolované prostredie, ktoré webová verzia nedokáže poskytnúť',
			'operation.export.title' => 'Exporty prevádzky',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Exporty prevádzky: ${n} QSO', few: 'Exporty prevádzky: ${n} QSOs', other: 'Exporty prevádzky: ${n} QSOs', ), 
			'operation.export.logTitle' => 'Exporty denníka',
			'operation.export.chaseTitle' => 'Exporty lovu',
			'operation.export.filesTitle' => 'Exporty súborov',
			'operation.export.cloudSync' => 'Ham2K Cloud Sync',
			'operation.export.syncNow' => 'Synchronizovať teraz',
			'operation.export.syncOff' => 'Synchronizácia je vypnutá',
			'operation.export.syncFailed' => ({required Object error}) => 'Synchronizácia zlyhala: ${error}',
			'operation.export.syncNotRun' => 'Synchronizácia neprebehla. Skontrolujte Ham2K Cloud Sync v Nastaveniach.',
			'operation.export.syncedOperation' => 'Prevádzka je synchronizovaná',
			'operation.export.unsyncedOperation' => 'Prevádzka má nesynchronizované zmeny',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} QSO v tejto prevádzke', few: '${n} QSOs v tejto prevádzke', other: '${n} QSOs v tejto prevádzke', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} QSO na export', few: '${n} QSOs na export', other: '${n} QSOs na export', ), 
			'operation.export.progressTitle' => 'Exportovanie',
			'operation.export.progressCount' => ({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${done} z ${n} QSO', few: '${done} z ${n} QSOs', other: '${done} z ${n} QSOs', ), 
			'operation.export.qsosSynced' => ({required Object total}) => 'Všetky QSOs (${total}) sú synchronizované',
			'operation.export.qsosPending' => ({required Object pending, required Object total}) => '${pending} z ${total} QSOs čaká na synchronizáciu',
			'operation.export.eventsSynced' => ({required Object total}) => 'Synchronizované značky udalostí: ${total}',
			'operation.export.eventsPending' => ({required Object pending, required Object total}) => '${pending} z ${total} značiek udalostí čaká na synchronizáciu',
			'operation.export.loading' => 'Načítavanie možností exportu…',
			'operation.export.noOptions' => 'Nie sú k dispozícii žiadne formáty exportu (prostredie rozšírení sa ešte spúšťa?)',
			'operation.export.nothingLogged' => 'Zatiaľ nie je čo exportovať — táto prevádzka nemá žiadne QSOs.',
			'operation.export.share' => 'Zdieľať',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Uložiť ${n} súbor', few: 'Uložiť ${n} súbory', other: 'Uložiť ${n} súborov', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Zdieľať ${n} súbor', few: 'Zdieľať ${n} súbory', other: 'Zdieľať ${n} súborov', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Exportovať ${n} súbor', few: 'Exportovať ${n} súbory', other: 'Exportovať ${n} súborov', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Stiahnuť ${n} súbor', few: 'Stiahnuť ${n} súbory', other: 'Stiahnuť ${n} súborov', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Uložiť ${n} zlúčený súbor', few: 'Uložiť ${n} zlúčené súbory', other: 'Uložiť ${n} zlúčených súborov', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Uložiť ${n} súbor', few: 'Uložiť všetky ${n} súbory', other: 'Uložiť všetkých ${n} súborov', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Zdieľať ${n} zlúčený súbor', few: 'Zdieľať ${n} zlúčené súbory', other: 'Zdieľať ${n} zlúčených súborov', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Zdieľať ${n} súbor', few: 'Zdieľať všetky ${n} súbory', other: 'Zdieľať všetkých ${n} súborov', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Exportovať ${n} zlúčený súbor', few: 'Exportovať ${n} zlúčené súbory', other: 'Exportovať ${n} zlúčených súborov', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Exportovať ${n} súbor', few: 'Exportovať všetky ${n} súbory', other: 'Exportovať všetkých ${n} súborov', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Stiahnuť ${n} zlúčený súbor', few: 'Stiahnuť ${n} zlúčené súbory', other: 'Stiahnuť ${n} zlúčených súborov', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Stiahnuť ${n} súbor', few: 'Stiahnuť všetky ${n} súbory', other: 'Stiahnuť všetkých ${n} súborov', ), 
			'operation.export.saveOne' => ({required Object name}) => 'Uložiť ${name}',
			'operation.export.shareOne' => ({required Object name}) => 'Zdieľať ${name}',
			'operation.export.exportOne' => ({required Object name}) => 'Exportovať ${name}',
			'operation.export.downloadOne' => ({required Object name}) => 'Stiahnuť ${name}',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Uschovať ${n} súbor', few: 'Uschovať ${n} súbory', other: 'Uschovať ${n} súborov', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Uschovať ${n} zlúčený súbor', few: 'Uschovať ${n} zlúčené súbory', other: 'Uschovať ${n} zlúčených súborov', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Uschovať ${n} súbor', few: 'Uschovať všetky ${n} súbory', other: 'Uschovať všetkých ${n} súborov', ), 
			'operation.export.settingsButton' => 'Nastavenia exportu',
			'operation.export.settingsTitle' => 'Nastavenia exportu',
			'operation.export.compactFileNames.title' => 'Použiť krátke názvy súborov',
			'operation.export.compactFileNames.descriptionOn' => 'Používajú sa krátke názvy pre nahrávacie nástroje, napr. N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => 'Používajú sa čitateľné názvy, napr. 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => 'Zahrnúť súkromné údaje',
			'operation.export.includePrivateData.descriptionOn' => 'Zahŕňajú sa mená, adresy, e-maily, lokátory a poznámky',
			'operation.export.includePrivateData.descriptionOff' => 'Vynechávajú sa mená, adresy, e-maily, lokátory a poznámky',
			'operation.export.includePrivateData.note' => 'Úplný export ADIF vždy obsahuje všetko',
			'operation.export.resultTitle' => 'Export dokončený',
			'operation.export.resultFailedTitle' => 'Export zlyhal',
			'operation.export.resultPartialTitle' => 'Export neúplný',
			'operation.export.replaceTitle' => 'Nahradiť existujúce súbory?',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${names} už v tomto priečinku je. Nahradiť ho?', few: '${count} z týchto súborov už v tomto priečinku sú: ${names}. Nahradiť ich?', other: '${count} z týchto súborov už v tomto priečinku je: ${names}. Nahradiť ich?', ), 
			'operation.export.replaceConfirm' => 'Nahradiť',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Tento súbor sa nepodarilo vytvoriť:', few: 'Tieto súbory sa nepodarilo vytvoriť:', other: 'Tieto súbory sa nepodarilo vytvoriť:', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Exportovaný ${n} súbor do ${path}', few: 'Exportované ${n} súbory do ${path}', other: 'Exportovaných ${n} súborov do ${path}', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Exportovaný ${n} súbor: ${path}', few: 'Exportované ${n} súbory: ${path}', other: 'Exportovaných ${n} súborov: ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Zdieľaný ${n} súbor', few: 'Zdieľané ${n} súbory', other: 'Zdieľaných ${n} súborov', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Stiahnutý ${n} súbor', few: 'Stiahnuté ${n} súbory', other: 'Stiahnutých ${n} súborov', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'Export zlyhal: ${error}',
			'operation.export.stash.needsEmailTitle' => 'Najprv pridajte e-mailovú adresu',
			'operation.export.stash.needsEmailBody' => 'Ham2K úschovňa súborov posiela vaše súbory na e-mailovú adresu vášho účtu LoFi a touto adresou sa prihlasujete na stash.ham2k.net. Váš účet ešte nemá potvrdenú adresu — pridajte ju v Nastaveniach › Synchronizácia v cloude.',
			'operation.export.stash.openSyncSettings' => 'Otvoriť synchronizáciu v cloude',
			'operation.export.stash.replaceTitle' => 'Nedávna úschova bude nahradená',
			'operation.export.stash.replaceBody' => ({required Object name}) => '„${name}“ ste odoslali pred menej ako 6 hodinami a ešte sa nestiahol. Bezplatné účty môžu mať naraz iba jednu úschovu, takže odoslaním teraz ju nahradíte.',
			'operation.export.stash.replaceConfirm' => 'Napriek tomu odoslať',
			'operation.export.stash.failedTitle' => 'Nepodarilo sa odoslať do Ham2K úschovne súborov',
			'operation.export.stash.sentTitle' => 'Odoslané do Ham2K úschovne súborov',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Tento súbor si môžete prevziať návštevou **[stash.ham2k.net](https://stash.ham2k.net)** v ľubovoľnom prehliadači.', few: 'Tieto súbory si môžete prevziať návštevou **[stash.ham2k.net](https://stash.ham2k.net)** v ľubovoľnom prehliadači.', other: 'Tieto súbory si môžete prevziať návštevou **[stash.ham2k.net](https://stash.ham2k.net)** v ľubovoľnom prehliadači.', ), 
			'operation.export.stash.mayHaveArrived' => 'Úschovňa neodpovedá — súbor mohol aj tak doraziť. Pred ďalším odoslaním skontrolujte stash.ham2k.net',
			'operation.export.stash.notSent' => 'neodoslané',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Tento súbor nedorazil:', few: 'Tieto ${n} súbory nedorazili:', other: 'Týchto ${n} súborov nedorazilo:', ), 
			'operation.export.stash.emailOffer' => 'Alebo vám pre pohodlie môžeme poslať e-mail s priamym odkazom.',
			'operation.export.stash.emailMe' => 'Poslať mi odkaz e-mailom',
			'operation.export.stash.emailSent' => 'Poslali sme vám e-mailom odkaz na stiahnutie.',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'Nepodarilo sa odoslať e-mail: ${error}',
			'operation.export.stash.freeTier' => 'Bezplatné účty môžu mať naraz uloženú iba jednu úschovu. Predplatitelia ich môžu mať toľko, koľko chcú.',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Odoslaný ${n} súbor do Ham2K úschovne súborov (stash.ham2k.net)', few: 'Odoslané ${n} súbory do Ham2K úschovne súborov (stash.ham2k.net)', other: 'Odoslaných ${n} súborov do Ham2K úschovne súborov (stash.ham2k.net)', ), 
			'operation.export.push.title' => 'Synchronizácia a odoslanie do služieb',
			'operation.export.push.pushOnlyTitle' => 'Odoslanie do služieb',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} QSO na odoslanie', few: '${n} QSOs na odoslanie', other: '${n} QSOs na odoslanie', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} na odstránenie', few: '${n} na odstránenie', other: '${n} na odstránenie', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} QSO na odoslanie do ${destination}', few: '${n} QSOs na odoslanie do ${destination}', other: '${n} QSOs na odoslanie do ${destination}', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Odoslané ${n} QSO', few: 'Odoslané všetky ${n} QSOs', other: 'Odoslaných všetkých ${n} QSOs', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Odoslané ${n} QSO do ${destination}', few: 'Odoslané všetky ${n} QSOs do ${destination}', other: 'Odoslaných všetkých ${n} QSOs do ${destination}', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Odoslané ${n} QSO', few: 'Odoslané ${n} QSOs', other: 'Odoslaných ${n} QSOs', ), 
			'operation.export.push.nothingToSend' => 'Nič na odoslanie',
			'operation.export.push.done' => 'Hotovo',
			'operation.export.push.pending' => ({required Object count}) => 'Čaká: ${count}',
			'operation.export.push.completed' => ({required Object count}) => 'Dokončené: ${count}',
			'operation.export.push.button' => 'Odoslať',
			'operation.export.push.buttonFor' => ({required Object name}) => 'Odoslať: ${name}',
			'operation.export.push.progress' => ({required Object done, required Object total}) => 'Odosielanie ${done} z ${total}…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} zlyhalo: ${error}', few: '${n} zlyhali, prvé: ${error}', other: '${n} zlyhalo, prvé: ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => 'Odoslanie zlyhalo: ${error}',
			'operation.export.push.timedOut' => 'Služba odpovedala príliš dlho, preto sa odosielanie zastavilo. Na dokončenie odošlite znova.',
			'operation.export.push.loadFailed' => ({required Object error}) => 'Nepodarilo sa skontrolovať služby: ${error}',
			'operation.export.push.checkFailed' => 'Nepodarilo sa skontrolovať',
			'operation.export.push.review' => 'Skontrolovať',
			'operation.export.push.reviewFor' => ({required Object name}) => 'Skontrolovať QSOs, ktoré služba ${name} neprijala',
			'operation.export.push.reviewNotKept' => 'Z neočakávaných dôvodov sa nepodarilo pripraviť zoznam chýb a iných problémov na kontrolu. Odošlite znova a skúste to ešte raz.',
			'operation.spots.empty' => 'Vašim filtrom nezodpovedajú žiadne spoty',
			'operation.spots.disabledNoLocal' => 'Spoty sú pre túto prevádzku vypnuté, žiadne ručné záznamy',
			'operation.spots.disabledLocalOff' => 'Spoty sú pre túto prevádzku vypnuté, povoľte Lokálne spoty v Nastaveniach › Spotovanie',
			'operation.spots.error' => ({required Object error}) => 'Nepodarilo sa načítať spoty: ${error}',
			'operation.spots.unknownBand' => 'Iné',
			'operation.spots.auto' => 'Automaticky',
			'operation.spots.autoValue' => ({required Object value}) => 'Automatické (momentálne ${value})',
			'operation.spots.valueAuto' => ({required Object value}) => '${value} (auto)',
			'operation.spots.any' => 'Akékoľvek',
			'operation.spots.allBands' => 'Všetky pásma',
			'operation.spots.allModes' => 'Všetky módy',
			'operation.spots.phoneAndCw' => 'Phone a CW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} spot', few: '${count} spoty', other: '${count} spotov', ), 
			'operation.spots.spotsCountFiltered' => ({required Object count, required Object total}) => 'Zobrazuje sa ${count} z ${total} spotov',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Obnovením zobrazíte ${count} aktualizáciu', few: 'Obnovením zobrazíte ${count} aktualizácie', other: 'Obnovením zobrazíte ${count} aktualizácií', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} minút',
			'operation.spots.callsOfNote' => 'Poznámky k volacím znakom',
			'operation.spots.yourSpots' => 'Vaše spoty',
			'operation.spots.picks' => 'Výber asistentov',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} spot skrytý (${names})', few: '${count} spoty skryté (${names})', other: '${count} spotov skrytých (${names})', ), 
			'operation.spots.showHidden' => 'Zobraziť',
			'operation.spots.hideHidden' => 'Skryť',
			'operation.spots.allSpots' => 'Všetky spoty',
			'operation.spots.continents.af' => 'Afrika',
			'operation.spots.continents.as' => 'Ázia',
			'operation.spots.continents.eu' => 'Európa',
			'operation.spots.continents.na' => 'Severná Amerika',
			'operation.spots.continents.oc' => 'Oceánia',
			'operation.spots.continents.sa' => 'Južná Amerika',
			'operation.spots.continents.an' => 'Antarktída',
			'operation.spots.filters.title' => 'Filtrovať spoty',
			'operation.spots.filters.band' => 'Pásmo',
			'operation.spots.filters.mode' => 'Mód',
			'operation.spots.filters.age' => 'Vek',
			'operation.spots.filters.sources' => 'Zdroje',
			'operation.spots.filters.continent' => 'Kontinent',
			'operation.spots.filters.sorting' => 'Triedenie',
			'operation.spots.filters.sortByTime' => 'Podľa času spotu',
			'operation.spots.filters.sortByFrequency' => 'Podľa frekvencie',
			'operation.spots.filters.sortByWanted' => 'Najžiadanejšie',
			'operation.spots.filters.groupByBand' => 'Zoskupiť podľa pásma',
			'operation.spots.filters.groupCallsWithNotes' => 'Skupina volacích znakov s poznámkami',
			'operation.spots.filters.alertingOnly' => 'Iba spoty s upozorneniami',
			'operation.spots.filters.sourceNoReply' => 'Bez odpovede',
			'operation.spots.filters.sourceError' => 'Chyba',
			'operation.spots.filters.sourceLocal' => 'Zadané tu',
			'operation.spots.unavailableTitle' => 'Spoty nie sú k dispozícii',
			'operation.spots.unavailableText' => ({required Object sources}) => 'Neodpovedalo: ${sources}.',
			'operation.spots.failedTitle' => 'Chyba zdroja spotov',
			'operation.spots.failedText' => ({required Object sources}) => 'Chybu vrátilo: ${sources}.',
			'operation.spots.slideLogIt' => 'Zapísať',
			'operation.spots.slideIgnore' => 'Ignorovať',
			'operation.spots.slideRestore' => 'Obnoviť',
			'operation.spots.logConflict.title' => 'Logovací panel je obsadený',
			'operation.spots.logConflict.editingBody' => 'Upravujete zapísané spojenie. Zapísať namiesto toho tento spot, alebo sa vrátiť a dokončiť úpravu?',
			'operation.spots.logConflict.composingBody' => 'Začali ste zadávať spojenie. Zapísať namiesto toho tento spot, alebo sa vrátiť a dokončiť, čo ste písali?',
			'operation.spots.logConflict.goBack' => 'Vrátiť sa',
			'operation.spots.logConflict.clearAndLog' => 'Vymazať a zapísať spot',
			'operation.import.integrationsTitle' => 'Integrácie',
			'operation.import.integrationSettingsButton' => ({required Object title}) => 'Nastavenia ${title}',
			'operation.import.manageIntegrationExtensions' => 'Spravovať rozšírenia integrácií…',
			'operation.import.importAdifAction' => 'Importovať QSOs z ADIF',
			'operation.import.protocolStatusReceiving' => 'Prijímajú sa údaje',
			'operation.import.protocolStatusNoData' => 'V poslednom čase neprišli žiadne údaje',
			'operation.import.protocolBindError' => ({required Object error}) => 'Nepodarilo sa spustiť počúvanie: ${error}',
			'operation.import.protocolPortShared' => 'Port používa iná aplikácia',
			'operation.import.captureFailed' => ({required Object error}) => 'Prichádzajúce QSOs sa nepodarilo uložiť, skúša sa to znova: ${error}',
			'operation.import.listenFor' => ({required Object program}) => 'Počúvať ${program}',
			'operation.import.listenerOffer' => ({required Object program}) => 'Nainštalujte jeho rozšírenie na zachytávanie QSOs, ktoré zapisuje ${program}',
			'operation.import.heardSectionTitle' => 'Počúvanie QSOs',
			'operation.import.senderThisComputer' => 'Tento počítač',
			'operation.import.senderNetwork' => 'Sieť',
			'operation.import.senderNothingHeard' => 'Zatiaľ nič',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name} (${address})',
			'operation.import.thisDeviceNoAddress' => '(tento počítač nie je v žiadnej sieti)',
			'operation.import.senderApps' => ({required Object apps, required Object address}) => '${apps} na ${address}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => '${apps} na tomto počítači',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => '${apps} v sieti',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} QSO pridané', few: '${count} QSOs pridané', other: '${count} QSOs pridaných', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} QSO čaká', few: '${count} QSOs čakajú', other: '${count} QSOs čaká', ), 
			'operation.import.senderAddToOperation' => 'Pridať do prevádzky',
			'operation.import.senderAddToChasing' => 'Pridať do lovu',
			'operation.import.senderStopAdding' => 'Prestať pridávať',
			'operation.import.stationMismatch' => ({required Object call}) => 'Zapísané ako ${call}, nie ako stanica tejto prevádzky',
			'operation.import.stationMismatchChasing' => ({required Object call}) => 'Zapísané ako ${call}, nie ako loviaca stanica',
			'operation.import.discardAction' => 'Zahodiť',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} nové QSO z ${programs}', few: '${count} nové QSOs z ${programs}', other: '${count} nových QSOs z ${programs}', ), 
			'operation.import.gapDialogTitle' => 'Zahrnúť staršie záznamy?',
			'operation.import.gapDialogBody' => ({required Object count}) => 'Ďalších ${count} QSOs bolo zachytených skôr, pred medzerou v údajoch. Zahrnúť aj tie?',
			'operation.import.gapDialogRecentOnly' => 'Iba tie nedávne',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => 'Zahrnúť všetky (${count})',
			'map.outlineIssue.link' => 'Problémy?',
			'map.outlineIssue.title' => 'Nahlásiť problém s obrysom',
			'map.outlineIssue.reference' => 'Ktorý obrys',
			'map.outlineIssue.severity' => 'Aké vážne to je?',
			'map.outlineIssue.minor' => 'Drobnosť',
			'map.outlineIssue.major' => 'Vážny problém',
			'map.outlineIssue.explanation' => 'Čo je na ňom zlé?',
			'map.outlineIssue.explanationHint' => 'Čo obrys zobrazuje nesprávne a kde',
			'map.outlineIssue.send' => 'Odoslať',
			'map.outlineIssue.sending' => 'Odosiela sa vaše hlásenie — ďakujeme',
			'map.outlineIssue.copy' => 'Kopírovať hlásenie',
			'map.outlineIssue.notSent' => 'Hlásenie sa nepodarilo odoslať',
			'map.outlineIssue.copied' => 'Hlásenie skopírované',
			'map.outlineIssue.notCopied' => 'Hlásenie sa nepodarilo skopírovať',
			'map.outlinesDisclaimer' => 'Obrysy sú iba orientačné. Overte si to sami!',
			'map.outlinesCredit' => ({required Object sources}) => 'Obrysy: ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => 'Hranice: ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => 'Vybavenosť: ${sources}',
			'map.fullCredits' => 'Úplné zdroje údajov',
			'map.fewerCredits' => 'Menej zdrojov',
			'map.emptyState' => 'Zatiaľ žiadne polohy QSOs.\nZobrazia sa tu QSOs s lokátorom, štátom alebo krajinou.',
			'map.unavailable' => 'Mapa momentálne nie je k dispozícii.',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH: ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => 'Plochá',
			'map.globe' => 'Glóbus',
			'map.zoomIn' => 'Priblížiť',
			'map.zoomOut' => 'Oddialiť',
			'map.resetNorth' => 'Otočiť severom nahor',
			'map.postcard.button' => 'Pohľadnica z prevádzky',
			'map.postcard.title' => ({required Object title}) => 'Pohľadnica pre ${title}',
			'map.postcard.portrait' => 'Na výšku',
			'map.postcard.landscape' => 'Na šírku',
			'map.postcard.square' => 'Štvorec',
			'map.postcard.save' => 'Uložiť…',
			'map.postcard.download' => 'Stiahnuť',
			'map.postcard.share' => 'Zdieľať',
			'map.postcard.copy' => 'Kopírovať',
			'map.postcard.copied' => 'Skopírované do schránky',
			'map.postcard.saved' => ({required Object path}) => 'Uložené do ${path}',
			'map.postcard.downloaded' => ({required Object name}) => 'Stiahnuté: ${name}',
			'map.postcard.savedMany' => ({required Object path, required Object count}) => 'Obrázky uložené do ${path}: ${count}',
			'map.postcard.savedFiles' => ({required Object names}) => 'Uložené: ${names}',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error} — ${names} už boli uložené',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${error} — prvá strana už bola uložená', few: '${error} — prvé ${count} strany už boli uložené', other: '${error} — prvých ${count} strán už bolo uložených', ), 
			'map.postcard.saveToPhotos' => 'Uložiť do Fotiek',
			'map.postcard.saveToGallery' => 'Uložiť do galérie',
			'map.postcard.saveToFiles' => 'Uložiť do Súborov…',
			'map.postcard.savedToPhotos' => 'Uložené do Fotiek',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => 'Obrázky uložené do Fotiek: ${count}',
			'map.postcard.savedToGallery' => 'Uložené do galérie',
			'map.postcard.savedManyToGallery' => ({required Object count}) => 'Obrázky uložené do galérie: ${count}',
			'map.postcard.photosDenied' => 'Prístup k Fotkám je pre túto aplikáciu vypnutý — v Nastaveniach povoľte Iba pridávať fotky',
			'map.postcard.photosRestricted' => 'Pridávanie do Fotiek je v tomto zariadení obmedzené funkciou Čas pred obrazovkou alebo profilom zariadenia',
			'map.postcard.downloadedMany' => ({required Object count}) => 'Sťahujú sa obrázky (${count}) — povoľte ich, ak sa prehliadač opýta',
			'map.postcard.mapLeftOut' => 'Mapa sa nenačítala, preto bola vynechaná',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome} — mapa sa nenačítala, preto bola vynechaná',
			'map.postcard.continued' => ({required Object title}) => '${title} (pokračovanie)',
			'map.postcard.previousPage' => 'Predchádzajúca strana',
			'map.postcard.nextPage' => 'Ďalšia strana',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => 'Strana ${page} z ${count}',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} Q', few: '${count} Qs', other: '${count} Qs', ), 
			'map.postcard.options' => 'Možnosti pohľadnice',
			'map.postcard.bandLegend' => 'Zobraziť legendu pásiem',
			'map.postcard.grayline' => 'Zobraziť grayline',
			'map.postcard.sectionsAndOrder' => 'Sekcie súhrnu a poradie',
			'map.postcard.sectionDays' => 'Každý deň',
			'map.postcard.reset' => 'Resetovať',
			'map.postcard.failed' => ({required Object error}) => 'Pohľadnicu sa nepodarilo vytvoriť: ${error}',
			'map.postcard.mapNotReady' => 'Mapa sa nestihla načítať. Skontrolujte pripojenie a skúste to znova.',
			'map.postcard.saveFailed' => ({required Object error}) => 'Pohľadnicu sa nepodarilo uložiť: ${error}',
			'map.postcard.copyFailed' => 'Schránka obrázok neprijala. Skúste to znova.',
			'map.postcard.shareFailed' => 'Pohľadnicu sa nepodarilo zdieľať. Skúste to znova.',
			'map.postcard.fileName' => 'pohladnica',
			'mapsView.title' => 'Mapy',
			'mapsView.searchHint' => 'Hľadať parky, vrcholy a ďalšie',
			'mapsView.activities' => 'Aktivity',
			'mapsView.layers' => 'Vrstvy',
			'mapsView.baseMap' => 'Podkladová mapa',
			'mapsView.satellite' => 'Satelit (Esri)',
			'mapsView.facilities' => 'Vybavenosť parkov',
			'mapsView.boundaries' => 'Hranice',
			'mapsView.currentLocation' => 'Aktuálna poloha',
			'mapsView.noMatches' => ({required Object text}) => 'Pre „${text}“ sa nič nenašlo',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} referencia na ${where}', few: '${count} referencie na ${where}', other: '${count} referencií na ${where}', ), 
			'mapsView.startOperation' => 'Spustiť prevádzku s týmito referenciami',
			'activitiesView.title' => 'Aktivity',
			'activitiesView.activitiesCountZero' => 'Nie sú vybrané žiadne aktivity',
			'activitiesView.activitiesCountOne' => '1 aktivita',
			'activitiesView.activitiesCountOther' => ({required Object count}) => 'Aktivity: ${count}',
			'activitiesView.empty' => 'Zatiaľ žiadne aktivity — pridajte nejakú pomocou časti Návrhy a vyhľadávanie nižšie',
			'activitiesView.removeActivity' => 'Odstrániť',
			'activitiesView.openReferenceLink' => ({required Object name}) => 'Otvoriť ${name}',
			'activitiesView.editActivity' => 'Upraviť aktivitu',
			'activitiesView.chooseLocation' => 'Vyberte, na ktorom z jej miest sa nachádzate',
			'activitiesView.changeLocation' => ({required Object location}) => 'Poloha: ${location}. Zmeniť polohu',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${location} (z ${count} miesta)', few: '${location} (z ${count} miest)', other: '${location} (z ${count} miest)', ), 
			'activitiesView.manageExtensions' => 'Spravovať rozšírenia',
			'activitiesView.manage' => 'Spravovať',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'Typy aktivít: ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'Typy aktivít: ${first} a ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'Typy aktivít: ${first}, ${second} a ${more} ďalších',
			'activitiesView.reference' => 'Referencia',
			'activitiesView.invalidReference' => 'Neplatná',
			'activitiesView.duplicateReference' => 'Už pridaná',
			'activitiesView.gpsOrReference.title' => 'Ktorú polohu máme použiť?',
			'activitiesView.gpsOrReference.body' => ({required Object distance, required Object ref}) => 'Vaša GPS poloha je ${distance} od ${ref}',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object distance, required Object other}) => '${ref} je ${distance} od ${other}',
			'activitiesView.gpsOrReference.gps' => 'GPS poloha',
			'activitiesView.gpsOrReference.currentGps' => 'Aktuálna GPS poloha',
			'activitiesView.gpsOrReference.liveGps' => 'Priebežná GPS poloha',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => 'Teraz ${grid} — aktualizuje sa každých 5 minút',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'Priebežnú GPS polohu sa nepodarilo zmeniť',
			'activitiesView.searchHint' => 'Hľadať podľa názvu, referencie alebo čohokoľvek iného…',
			'activitiesView.noSuggestions' => 'Žiadne zhody',
			'activitiesView.noSuggestionsHint' => 'Hľadajte vyššie podľa názvu alebo čísla referencie',
			'activitiesView.noSuggestionsExample' => '(napríklad ‚trail’ alebo ‚4556’)',
			'activitiesView.allOptions' => 'Typy aktivít',
			'activitiesView.determiningLocation' => 'Zisťovanie aktuálnej polohy…\nČakanie na GPS na nájdenie referencií v blízkosti',
			'activitiesView.locationUnavailableTitle' => 'Údaje o polohe nie sú k dispozícii',
			'activitiesView.locationDeniedTitle' => 'Prístup k polohe bol zamietnutý',
			'activitiesView.locationBlockedTitle' => 'Prístup k polohe je zablokovaný',
			'activitiesView.noNearbyReason' => 'Nemožno určiť referencie v blízkosti',
			'activitiesView.locationManualHint' => ({required Object icon}) => 'Ťuknite na ${icon} a zadajte polohu ručne,\nalebo jednoducho hľadajte referencie podľa názvu',
			'activitiesView.locationGrantAction' => 'Povoliť prístup k polohe',
			'activitiesView.locationSettingsAction' => 'Otvoriť nastavenia',
			'activitiesView.locationSettingsUnavailable' => 'Povoľte prístup k polohe v systémových nastaveniach',
			'activitiesView.locationGrantRefused' => 'Stále bez polohy — systém to znova zamietol',
			'activitiesView.searchUnavailableTitle' => 'Vyhľadávanie aktivít nie je k dispozícii',
			'activitiesView.searchUnavailableReason' => 'Rozšírenie aktivity nedokázalo odpovedať na vyhľadávanie. Skúste to o chvíľu znova.',
			'activitiesView.emptySheet' => 'Pridajte nejakú pomocou návrhov a vyhľadávania nižšie',
			'activitiesView.exports' => 'Exporty',
			'activitiesView.exportLogs' => 'Exportovať denníky',
			'activitiesView.tools' => 'Nástroje',
			'activitiesView.toolsTitle' => 'Nástroje prevádzky',
			'activitiesView.operationDetails' => 'Podrobnosti o prevádzke',
			'activitiesView.share' => 'Zdieľať',
			'activitiesView.shareOperation' => 'Zdieľať prevádzku…',
			'activitiesView.sharingOperation' => 'Zdieľanie…',
			'activitiesView.sharedOperation' => 'Zdieľaná prevádzka',
			'activitiesView.operatorTitle' => 'Operátor',
			'activitiesView.joinCode' => 'Kód na pripojenie',
			'activitiesView.joinCodeHint' => 'Ostatní sa môžu k tejto prevádzke pripojiť pomocou tohto kódu',
			'activitiesView.joinCodeNotSynced' => 'Zatiaľ nesynchronizované',
			'activitiesView.joinCodeWaiting' => 'Kód sa zobrazí, keď sa toto zariadenie synchronizuje.',
			'activitiesView.newJoinCode' => 'Nový kód',
			'activitiesView.copyJoinCode' => 'Kopírovať kód',
			'activitiesView.copiedJoinCode' => 'Kód na pripojenie skopírovaný',
			'activitiesView.sharingAutoAdmit' => 'Prijímať všetky nové žiadosti ako „pozorovateľ“',
			'activitiesView.sharingAutoAdmitOn' => 'Každý, kto má kód na pripojenie, sa pridá ako „pozorovateľ“, bez pýtania',
			'activitiesView.sharingAutoAdmitOff' => 'Každého člena treba schváliť ručne',
			'activitiesView.shareFailed' => 'Túto prevádzku sa nepodarilo zdieľať',
			'activitiesView.sharingRequests' => 'Žiadosti',
			'activitiesView.sharingMembers' => 'Členovia',
			'activitiesView.sharingRemoved' => 'Odstránení',
			'activitiesView.sharingDevice' => ({required Object id}) => 'Zariadenie č. ${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'Zariadenie č. ${id} - ${name}',
			'activitiesView.sharingViewer' => 'Pozorovateľ',
			'activitiesView.sharingLogger' => 'Zapisovateľ',
			'activitiesView.sharingEditor' => 'Editor',
			'activitiesView.sharingManager' => 'Správca',
			'activitiesView.sharingDecline' => 'Odmietnuť',
			'activitiesView.sharingRemove' => 'Odstrániť',
			'activitiesView.sharingLetBackIn' => 'Pustiť späť',
			'activitiesView.sharingRefusedTitle' => 'Člen nezmenený',
			'activitiesView.sharingRefusedText' => 'O tomto členovi už skôr padlo iné rozhodnutie.',
			'activitiesView.archive' => 'Archivovať',
			'activitiesView.deleteOperation' => 'Vymazať prevádzku',
			'activitiesView.undeleteOperation' => 'Obnoviť prevádzku',
			'activitiesView.alreadySelected' => 'Už vybrané',
			'activitiesView.selected' => 'Vybrané',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} z ${count}',
			'activitiesView.previousPick' => 'Predchádzajúca zhoda',
			'activitiesView.nextPick' => 'Ďalšia zhoda',
			'activitiesView.retiredReference' => 'Zrušená',
			'activitiesView.enableExtension' => ({required Object name}) => 'Povoliť ${name}',
			'activitiesView.enableExtensionHint' => 'Toto rozšírenie zodpovedá vášmu hľadaniu, ale momentálne nie je povolené',
			'activitiesView.enableExtensionForRefHint' => 'Toto rozšírenie spracúva jednu z referencií tejto prevádzky, ale momentálne nie je povolené',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} nie je spustené',
			'activitiesView.extensionNotRunningHint' => 'Toto rozšírenie bolo vypnuté, viac informácií nájdete v nastaveniach rozšírení',
			'activitiesView.installExtension' => ({required Object name}) => 'Nainštalovať ${name}',
			'activitiesView.installExtensionHint' => 'Toto rozšírenie zodpovedá vášmu hľadaniu, ale nie je nainštalované',
			'activitiesView.onlyCatalogMatches' => 'Žiadne zhody\nNiektoré rozšírenia v katalógu môžu mať výsledky.\nNainštalujte ich v časti Typy aktivít nižšie.',
			'activitiesView.setupUnavailable' => 'Nastavenie tejto aktivity sa nepodarilo načítať — skúste to znova cez Spravovať',
			'activitiesView.controlsUnavailableTitle' => 'Ovládanie aktivít nie je k dispozícii',
			'activitiesView.controlsUnavailableReason' => 'Vaše referencie sú v bezpečí, ale ich úprava momentálne nie je k dispozícii.',
			'activitiesView.controlsUnavailableRetry' => 'Skúsiť znova',
			'activitiesView.onlyDisabledMatches' => 'Žiadne zhody\nNiektoré dostupné rozšírenia môžu mať výsledky.\nPovoľte ich v časti Typy aktivít nižšie.',
			'activitiesView.onlyNotRunningMatches' => 'Žiadne zhody\nNiektoré rozšírenia, ktoré môžu mať výsledky, nie sú spustené.\nPozrite si Typy aktivít nižšie.',
			'activitiesView.mapToggle' => 'Mapa',
			'activitiesView.searchToggle' => 'Hľadať',
			'activitiesView.addToOperation' => 'Pridať do prevádzky',
			'activitiesView.addToOperationShort' => 'Pridať',
			'activitiesView.mapEmptyState' => 'Žiadne výsledky na zobrazenie na mape',
			'activitiesView.mapEmptyStateHint' => 'Prepnite späť na zoznam alebo hľadajte niečo iné',
			'activitiesView.integrations' => 'Integrácie',
			'loggingControls.timeUtc' => 'Čas (UTC)',
			'loggingControls.timeInvalid' => 'Neplatný čas: zadajte ho ako 0802 alebo 08:02',
			'loggingControls.dateInvalid' => 'Neplatný dátum: zadajte ho ako 2026-12-12 alebo 20261212',
			'loggingControls.date' => 'Dátum',
			'loggingControls.now' => 'Teraz',
			'loggingControls.manualTimeSettings' => 'Ručný čas',
			'loggingControls.manualTimeIncrement' => 'Prírastok na QSO',
			'loggingControls.manualTimeIncrementNone' => 'Žiadny',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} minúta', few: '${count} minúty', other: '${count} minút', ), 
			'loggingControls.frequency' => 'Frekvencia',
			'loggingControls.mode' => 'Mód',
			'loggingControls.theirCall' => 'Ich volací znak',
			'loggingControls.noteField' => 'Poznámka',
			'loggingControls.todoField' => 'Úloha',
			'loggingControls.sent' => 'Odoslané',
			'loggingControls.rcvd' => 'Prijaté',
			'loggingControls.more' => 'Viac',
			'loggingControls.revert' => 'Vrátiť späť',
			'loggingControls.undoDelete' => 'Vrátiť vymazanie',
			'loggingControls.restore' => 'Obnoviť',
			'loggingControls.wipe' => 'Vymazať',
			'loggingControls.undo' => 'Vrátiť späť',
			'loggingControls.pendingDeleteTapWarning' => 'Ťuknite na kôš ešte raz a toto QSO sa vymaže',
			'loggingControls.pendingDeleteClickWarning' => 'Kliknite na kôš ešte raz a toto QSO sa vymaže',
			'loggingControls.deletedQsoWarning' => 'Vymazané QSO',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'Ťuknite na kôš ešte raz a vymaže sa: ${kind}',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'Kliknite na kôš ešte raz a vymaže sa: ${kind}',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => 'Vymazané: ${kind}',
			'loggingControls.timeControl' => 'Čas',
			'loggingControls.radioControl' => 'Rádio',
			'loggingControls.powerControl' => 'Výkon',
			'loggingControls.notesControl' => 'Poznámky',
			'loggingControls.operatorControl' => 'Operátor',
			'loggingControls.operatorField' => 'Operátor',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} volací znak', few: '${count} volacie znaky', other: '${count} volacích znakov', ), 
			'loggingControls.editStationCalls' => 'Upraviť zoznam',
			'loggingControls.stationCallsTitle' => 'Volacie znaky stanice',
			'loggingControls.stationCallsHint' => 'Volacie znaky pridané tu platia od nasledujúceho spojenia. Odstránený volací znak si ponechá spojenia, ktoré pod ním už boli zapísané.',
			'loggingControls.stationCallsAdd' => 'Pridať volací znak',
			'loggingControls.stationCallsAddButton' => 'Pridať',
			'loggingControls.stationCallsRemove' => ({required Object call}) => 'Odstrániť ${call}',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'Nepodarilo sa zmeniť operátora alebo volacie znaky stanice: ${error}',
			'loggingControls.power' => 'Výkon',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'Ovládanie logovania',
			'loggingControls.spottingControl' => 'Spotovanie',
			'loggingControls.spottingSelfControl' => 'Self-spotovanie',
			'loggingControls.spotSelfAt' => ({required Object freq}) => 'Self-spot na ${freq}',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => 'Spot ${call} na ${freq}',
			'loggingControls.spotTooLate' => ({required Object call}) => 'Príliš neskoro na spot ${call}',
			'loggingControls.spotNoFreq' => 'Najprv nastavte frekvenciu pre spot',
			'loggingControls.selfSpotDisabled' => 'Self-spot vypnutý',
			'loggingControls.spotComment' => 'Komentár',
			'loggingControls.spottingAutoControl' => 'Auto re-spot',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => 'Re-spot každých ${minutes} min',
			'loggingControls.spotAutoNext' => ({required Object time}) => 'Auto za ${time}. Zastaviť?',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => 'Auto za ${minutes} min',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => 'Auto za ${seconds} s',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => 'Auto za ${seconds}',
			'loggingControls.spotAutoNotStarted' => 'Auto re-spot sa nespustil: spot neprešiel',
			'loggingControls.spotAutoMoved' => 'Auto re-spot sa nespustil: frekvencia sa počas spotovania zmenila',
			'loggingControls.spotAutoStopped' => 'Auto re-spot zastavený',
			'loggingControls.spotAutoLeftFreq' => 'Auto re-spot zastavený: frekvencia sa zmenila',
			'loggingControls.spotAutoNoFreq' => 'Auto re-spot zastavený: rádio nehlási frekvenciu',
			'loggingControls.spotBusy' => 'Ešte sa odosiela iný spot',
			'loggingControls.bandOrFreqRequired' => 'Pred zápisom nastavte frekvenciu alebo pásmo',
			'loggingControls.modeRequired' => 'Pred zápisom vyberte mód',
			'loggingControls.localSpotNeedsFrequency' => 'Lokálny spot potrebuje frekvenciu',
			'loggingControls.localSpotNeedsLiveTime' => 'Lokálne spoty sa vytvárajú iba v reálnom čase',
			'loggingControls.localSpotsOff' => 'Lokálne spoty sú vypnuté v Nastaveniach › Spotovanie',
			'loggingControls.incompleteExchange' => ({required Object fields}) => 'Vyplňte ${fields} alebo dajte ? tam, kde ste nezachytili',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => 'Vyplňte ${fields} alebo dajte ? tam, kde ste nezachytili. Shift+Enter to zapíše tak, ako je',
			'loggingControls.missingBand' => 'Bez pásma',
			'loggingControls.missingMode' => 'Bez módu',
			'loggingControls.saveFailed' => ({required Object error}) => 'Nepodarilo sa uložiť: ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => 'Nepodarilo sa vymazať: ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call} nezapísané. ${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call} nezapísané',
			'loggingControls.slideNoCall' => 'Spot nezapísaný: nemá volací znak',
			'loggingControls.slideEditOpen' => 'Spojenie je otvorené na úpravu',
			'loggingControls.slideEntryInProgress' => 'Logovací panel má rozpracovaný záznam',
			'loggingControls.info.noQsos' => 'Zatiaľ žiadne QSOs… poďme do éteru!',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSOs',
			'loggingControls.info.qsosInTime' => ({required Object count, required Object time}) => '${count} za ${time}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/h',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} s prestávkami, ${active} aktívne)',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/deň',
			'loggingControls.info.sinceLast' => ({required Object time}) => '${time} od posledného',
			'loggingControls.info.ratePer10' => ({required Object rate}) => '${rate} Q/h pre posledných 10',
			'loggingControls.info.ratePer100' => ({required Object rate}) => '${rate} Q/h pre posledných 100',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '${distance} do',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) do',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) do',
			'loggingControls.info.distanceAway' => ({required Object distance}) => '${distance} ďaleko',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) ďaleko',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) ďaleko',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer}: ${notice}',
			'loggingControls.info.noticeDupe' => 'Duplikát!',
			'loggingControls.info.noticeNewBand' => 'Nové pásmo',
			'loggingControls.info.noticeNewMode' => 'Nový mód',
			'loggingControls.info.noticeNewDXCC' => 'Nové DXCC',
			'loggingControls.info.noticeNewState' => 'Nový štát',
			'loggingControls.info.noticeNewProvince' => 'Nová provincia',
			'loggingControls.info.noticeNewDay' => 'Nový deň',
			'loggingControls.info.noticeNewRef' => 'Nová referencia',
			'loggingControls.info.noticeNewMult' => 'Nový násobič',
			'loggingControls.info.noticeNewZone' => 'Nová zóna',
			'loggingControls.info.noticeInvalidMode' => 'Nesprávny mód',
			'loggingControls.info.noticeInvalidBand' => 'Nesprávne pásmo',
			'loggingControls.info.noticeInvalidCategory' => 'Nedá sa urobiť',
			'loggingControls.info.noticeOverTime' => 'Po čase',
			'loggingControls.info.noticeWorkedBefore' => 'Už urobené',
			'loggingControls.info.noticeNewPark' => 'Nový park',
			'loggingControls.info.noticeNewSection' => 'Nová sekcia',
			'loggingControls.info.noticeBonusStation' => 'Bonusová stanica!',
			'loggingControls.info.noticeMissingExchange' => 'Bez výmeny',
			'loggingControls.info.noticeInvalidExchange' => 'Chybná výmena',
			'loggingControls.info.noticeUnknownEvent' => 'Neznáma udalosť',
			'loggingControls.info.noticeIncompleteCall' => 'Neúplný volací znak — nebodované',
			'loggingControls.info.noticeOurGrid' => 'Nastavte náš lokátor',
			'loggingControls.info.noticeRareCounty' => 'Vzácny kraj!',
			'loggingControls.info.noticeOurLocation' => 'Nastavte náš kraj',
			'loggingControls.info.noticeShortGrid' => 'Lokátor je príliš krátky',
			'formChrome.untitled' => '(bez názvu)',
			'formChrome.showMore' => 'Zobraziť viac',
			'formChrome.showAll' => 'Zobraziť všetko',
			'formChrome.showFewer' => 'Zobraziť menej',
			'formChrome.defaults' => 'Predvolené',
			'formChrome.search' => 'Hľadať',
			'formChrome.clear' => 'Vymazať',
			'formChrome.openPage' => 'Otvoriť stránku',
			'formChrome.connected' => 'Pripojené',
			'formChrome.notConnected' => 'Nepripojené',
			'formChrome.manage' => 'Spravovať',
			'formChrome.connect' => 'Pripojiť',
			'formChrome.formTitle' => 'Formulár',
			'formChrome.addItem' => ({required Object label}) => 'Pridať ${label}',
			'formChrome.editItem' => ({required Object label}) => 'Upraviť ${label}',
			'formChrome.multiselectStatus' => ({required Object shown, required Object total, required Object selected}) => 'Zobrazuje sa ${shown} z ${total} (vybrané: ${selected})',
			'formChrome.validationError' => ({required Object error}) => 'Chyba overenia: ${error}',
			'formChrome.transformationError' => ({required Object error}) => 'Chyba transformácie: ${error}',
			'formChrome.notANumber' => 'Nie je to číslo',
			'formChrome.actionError' => ({required Object error}) => 'Chyba: ${error}',
			'formChrome.removeItem' => 'Vymazať',
			'formChrome.deleteItemTitle' => ({required Object name}) => 'Vymazať ${name}?',
			'formChrome.storageUnavailable' => 'Prihlasovacie údaje nie sú k dispozícii',
			'formChrome.notSaved' => 'Neuložené: túto zmenu sa nepodarilo uložiť',
			'qsoEditForm.title' => 'Upraviť QSO',
			'qsoEditForm.operatorCall' => 'Operátor',
			'qsoEditForm.position' => 'Pracovisko',
			'qsoEditForm.ourGrid' => 'Náš lokátor',
			'qsoEditForm.theirName' => 'Meno',
			'qsoEditForm.theirGrid' => 'Lokátor',
			'qsoEditForm.theirState' => 'Štát',
			'qsoEditForm.band' => 'Pásmo',
			'qsoEditForm.notes' => 'Poznámky',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => 'Ich informácie',
			'qsoEditForm.sectionOur' => 'Naše informácie',
			'qsoEditForm.sectionNotes' => 'Poznámky',
			'qsoEditForm.theirCity' => 'Mesto',
			'qsoEditForm.theirCounty' => 'Kraj',
			'qsoEditForm.theirEntity' => 'Entita',
			'qsoEditForm.theirCqZone' => 'CQ zóna',
			'qsoEditForm.theirItuZone' => 'ITU zóna',
			'qsoEditForm.theirArrlSection' => 'ARRL sekcia',
			'qsoEditForm.theirLat' => 'Zemepisná šírka',
			'qsoEditForm.theirLon' => 'Zemepisná dĺžka',
			'qsoEditForm.theirPower' => 'Ich výkon',
			'qsoList.empty' => 'Zatiaľ žiadne QSOs — urobte s niekým spojenie!',
			'qsoList.bandOrModeWarning' => 'Skontrolujte, či máte správne pásmo a mód',
			'qsoList.today' => 'Dnes',
			'qsoList.yesterday' => 'Včera',
			'qsoList.tomorrow' => 'Zajtra',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'Hľadať v denníku (${shortcut})',
			'qsoList.find.menuItemNoShortcut' => 'Hľadať v denníku',
			'qsoList.find.hint' => 'Číslo QSO alebo volací znak',
			'qsoList.find.noMatches' => 'Žiadna zhoda',
			'qsoList.find.noOperationQsos' => 'V tejto prevádzke nie sú žiadne QSOs',
			'qsoList.find.noPeriodQsos' => 'V tomto období nie sú žiadne QSOs',
			'qsoList.find.outsideQsosOne' => '1 QSO mimo tejto prevádzky',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => '${count} QSOs mimo tejto prevádzky',
			'qsoList.find.pastQsosOne' => '1 staršie QSO',
			'qsoList.find.pastQsosOther' => ({required Object count}) => 'Staršie QSOs: ${count}',
			'loggingPanel.stats' => 'Štatistiky prevádzky',
			'loggingPanel.scoring' => 'Bodovanie',
			'loggingPanel.duplicates' => 'Duplikáty',
			'fyi.swrAlert' => ({required Object swr}) => 'Vysoké PSV ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'PSV ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => 'Re-spot za ${seconds} s',
			'fyi.spottedBy' => ({required Object spotter}) => 'Spot od ${spotter}',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => 'Spot od ${spotter} na ${freq}',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => 'Zobraziť obrázok',
			'callInfo.loadPhotoFrom' => ({required Object host}) => 'Načítať fotografiu z ${host}',
			'callInfo.imageUnavailable' => 'Fotografia nie je k dispozícii',
			'callInfo.photo' => 'Fotografia',
			'callInfo.notes' => 'Poznámky',
			'callInfo.distanceTo' => ({required Object distance}) => '${distance} do',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) do',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) do',
			'callInfo.distanceAway' => ({required Object distance}) => '${distance} ďaleko',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) ďaleko',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) ďaleko',
			'callInfo.awayPortable' => 'Prenosná',
			'callInfo.awayMobile' => 'Mobilná',
			'callInfo.awayMaritimeMobile' => 'Námorná mobilná',
			'callInfo.awayAeronauticalMobile' => 'Letecká mobilná',
			'callInfo.awayParachuteMobile' => 'Padáková mobilná',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place} (${away})',
			'callInfo.thisOpCountOne' => '1 QSO v tejto prevádzke',
			'callInfo.thisOpCountOther' => ({required Object count}) => '${count} QSOs v tejto prevádzke',
			'callInfo.otherOpsCountOne' => '1 QSO v iných prevádzkach',
			'callInfo.otherOpsCountOther' => ({required Object count}) => '${count} QSOs v iných prevádzkach',
			'callInfo.andMore' => ({required Object count}) => '… a ${count} ďalších',
			'callInfo.withCall' => ({required Object call}) => 's ${call}',
			'callInfo.fromOperation' => ({required Object where}) => 'z ${where}',
			'callInfo.history.last7days' => ({required Object n}) => '${n} za posledných 7 dní',
			'callInfo.history.today' => ({required Object n}) => '${n} dnes',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} QSO', few: '${n} QSOs', other: '${n} QSOs', ), 
			'settings.title' => 'Nastavenia',
			'settings.language' => 'Jazyk',
			'settings.languageSystem' => ({required Object language}) => 'Podľa nastavení systému (${language})',
			'settings.theme.title' => 'Režim témy',
			'settings.theme.system' => 'Podľa nastavení systému',
			'settings.theme.light' => 'Svetlý',
			'settings.theme.dark' => 'Tmavý',
			'settings.themeDescription.system' => 'Riadi sa nastaveniami systému',
			'settings.themeDescription.light' => 'Vždy vo svetlom režime',
			'settings.themeDescription.dark' => 'Vždy v tmavom režime',
			'settings.fontScale' => 'Veľkosť písma',
			'settings.fontScaleOpts.smallestMinusMinus' => 'Najmenšia--',
			'settings.fontScaleOpts.smallestMinus' => 'Najmenšia-',
			'settings.fontScaleOpts.smallest' => 'Najmenšia',
			'settings.fontScaleOpts.smaller' => 'Menšia',
			'settings.fontScaleOpts.normal' => 'Normálna',
			'settings.fontScaleOpts.larger' => 'Väčšia',
			'settings.fontScaleOpts.largest' => 'Najväčšia',
			'settings.fontScaleOpts.largestPlus' => 'Najväčšia+',
			'settings.fontScaleOpts.largestPlusPlus' => 'Najväčšia++',
			'settings.keepDeviceAwake.title' => 'Udržiavať zariadenie aktívne',
			'settings.keepDeviceAwake.descriptionOn' => 'Zariadenie zostáva aktívne, kým ste v zobrazení logovania alebo prebieha synchronizácia',
			'settings.keepDeviceAwake.descriptionOff' => 'Zariadenie sa uspáva ako zvyčajne',
			'settings.layoutDensity' => 'Hustota rozloženia',
			'settings.layoutDensityOpts.auto' => 'Automatická',
			'settings.layoutDensityOpts.densest' => 'Najhustejšia',
			'settings.layoutDensityOpts.dense' => 'Hustá',
			'settings.layoutDensityOpts.normal' => 'Normálna',
			'settings.layoutDensityOpts.sparse' => 'Riedka',
			'settings.layoutDensityOpts.sparsest' => 'Najriedkejšia',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'okno je príliš nízke, používa sa ${effective}',
			'settings.layoutDensityAtLimit' => 'viac sa nedá',
			'settings.distanceUnits' => 'Jednotky vzdialenosti',
			'settings.distanceUnitsOpts.kilometers' => 'Kilometre',
			'settings.distanceUnitsOpts.miles' => 'Míle',
			'settings.userInterface' => 'Používateľské rozhranie',
			'settings.logging.title' => 'Logovanie',
			'settings.logging.leftieMode.title' => 'Mód pre ľavákov',
			'settings.logging.leftieMode.descriptionOn' => 'Používa sa rozloženie pre ľavákov',
			'settings.logging.leftieMode.descriptionOff' => 'Používa sa rozloženie pre pravákov',
			'settings.logging.countryFlags.title' => 'Vlajky krajín',
			'settings.logging.countryFlags.dx' => 'Zobraziť iba pre DX spojenia',
			'settings.logging.countryFlags.all' => 'Zobraziť vlajky pre všetky spojenia',
			'settings.logging.countryFlags.none' => 'Nezobrazovať žiadne vlajky',
			'settings.logging.countryFlagsDescription.dx' => 'Zobrazujú sa vlajky iba pre DX spojenia',
			'settings.logging.countryFlagsDescription.all' => 'Zobrazujú sa vlajky pre všetky spojenia',
			'settings.logging.countryFlagsDescription.none' => 'Nezobrazujú sa žiadne vlajky',
			'settings.logging.suggestDefaultOperator.title' => 'Navrhovať operátora',
			'settings.logging.suggestDefaultOperator.descriptionOn' => 'Váš volací znak sa ponúka ako operátor, keď prevádzka beží pod iným volacím znakom stanice',
			'settings.logging.suggestDefaultOperator.descriptionOff' => 'Operátor zostáva prázdny, kým ho nevyplníte',
			'settings.logging.showBearing.title' => 'Zobrazovať azimut',
			'settings.logging.showBearing.descriptionOn' => 'Zobrazuje sa odhadovaný azimut k stanici',
			'settings.logging.showBearing.descriptionOff' => 'Informácie o azimute sa nezobrazujú',
			'settings.logging.showReverseBearing.title' => 'Zobraziť aj spätný azimut',
			'settings.logging.showReverseBearing.descriptionOn' => 'Zobrazuje sa aj azimut od stanice, napríklad „45° / 225°“',
			'settings.logging.showReverseBearing.descriptionOff' => 'Zobrazuje sa iba azimut k stanici',
			'settings.logging.swapLoggingFields.title' => 'Prehodiť logovacie polia',
			'settings.logging.swapLoggingFields.oursFirst' => 'Najprv naše',
			'settings.logging.swapLoggingFields.theirsFirst' => 'Najprv ich',
			'settings.logging.swapLoggingFields.byStyle' => 'Podľa Run / S&P',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => 'Vždy sa najprv zobrazujú naše polia',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => 'Vždy sa najprv zobrazujú ich polia',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => 'Počas S&P sa najprv zobrazujú ich polia',
			'settings.logging.trackOpStyle.title' => 'Sledovať štýl prevádzky Run / S&P',
			'settings.logging.trackOpStyle.never' => 'Nikdy',
			'settings.logging.trackOpStyle.keyer' => 'Pri použití kľúčovača',
			'settings.logging.trackOpStyle.always' => 'Vždy',
			'settings.logging.trackOpStyleDescription.never' => 'Nesleduje sa, či robíte Run alebo S&P',
			'settings.logging.trackOpStyleDescription.keyer' => 'Sleduje sa v prevádzke, keď odvysielate správu kľúčovačom alebo sami vyberiete Run či S&P',
			'settings.logging.trackOpStyleDescription.always' => 'Sleduje sa, či robíte Run alebo S&P, a zaznamenáva sa to pri každom spojení',
			'settings.logging.alwaysShowStyle.title' => 'Vždy zobrazovať indikátor Run/S&P',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'Zobrazuje sa pri Run aj pri S&P',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'Zobrazuje sa iba pri Run',
			'settings.logging.autoAdvanceFields.title' => 'Automatický posun polí',
			'settings.logging.autoAdvanceFields.description' => 'Po zadaní úplnej hodnoty automaticky prejsť na ďalšie pole, iba pri niektorých poliach (označených *)',
			'settings.logging.defaultReport.title' => 'Predvolený report — Phone',
			'settings.logging.defaultReport.description' => 'Použije sa, keď Odoslané alebo Prijaté zostane prázdne pri SSB, FM alebo AM',
			'settings.logging.defaultReportCW.title' => 'Predvolený report — CW a dátové módy',
			'settings.logging.defaultReportCW.description' => 'Použije sa, keď Odoslané alebo Prijaté zostane prázdne pri CW, RTTY a iných dátových módoch',
			'settings.logging.invalidReport' => ({required Object example}) => 'Neúplný report: zadajte ho číslicami, napríklad ${example}',
			'settings.logging.defaultReportFT8.title' => 'Predvolený report — FT8 a módy pre slabé signály',
			'settings.logging.defaultReportFT8.description' => 'Použije sa, keď Odoslané alebo Prijaté zostane prázdne pri FT8, FT4, JS8, Q65 a módoch JT',
			'settings.logging.numbersRow.title' => 'Riadok s číslami',
			'settings.logging.numbersRow.description' => 'Pri logovaní zobraziť nad klávesnicou riadok s číselnými klávesami',
			'settings.logging.numbersRowExtra.title' => 'Klávesa lomky a bodky',
			'settings.logging.numbersRowExtra.description' => 'Pridá kontextovú klávesu: „/“ pre volacie znaky, „.“ pre čísla',
			'settings.logging.numbersRowVibrate.title' => 'Vibrovať pri stlačení klávesy',
			'settings.logging.numbersRowVibrate.description' => 'Hmatová odozva pri ťuknutí na číselnú klávesu',
			'settings.logging.bands' => 'Preferované pásma',
			'settings.logging.modes' => 'Preferované módy',
			'settings.catServer.title' => 'CAT server',
			'settings.catServer.description' => 'Umožniť iným aplikáciám (WSJT-X, logovacie programy atď.) ovládať rádio cez Ham2K Power Logger.',
			'settings.catServer.protocol' => 'Protokol',
			'settings.catServer.protocolOpts.off' => 'Vypnuté',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'Port',
			'settings.catServer.openAccess' => 'Otvorený prístup',
			'settings.catServer.openAccessOn' => 'Pripojiť sa môže ľubovoľný počítač v lokálnej sieti.',
			'settings.catServer.openAccessOff' => 'Pripojiť sa môžu iba aplikácie na tomto počítači.',
			'settings.catServer.allowTransmit' => 'Povoliť aplikáciám vysielať',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'Aplikácie môžu kľúčovať PTT rádia, najviac ${minutes} minút naraz.',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'Aplikácie na ľubovoľnom počítači v lokálnej sieti môžu kľúčovať PTT rádia, najviac ${minutes} minút naraz.',
			'settings.catServer.allowTransmitOff' => 'Aplikácie nemôžu kľúčovať rádio. Použite VOX alebo ich vlastné nastavenie PTT.',
			'settings.catServer.allowTransmitUnsupported' => 'Rádio hlavného VFO nemožno kľúčovať z Ham2K Power Logger, takže aplikácie cez neho nemôžu vysielať.',
			'settings.catServer.off' => 'Vypnuté.',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}, spúšťa sa…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol} na porte ${port}. Pripojení klienti: ${clients}.',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol} na porte ${port}, ale nie je pripojené žiadne rádio hlavného VFO.',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol} nemôže počúvať na porte ${port}: ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol} nemôže počúvať na porte ${port}: používa ho iný program, často samotný ${protocol}. Zatvorte tento program alebo vyberte iný port.',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol} nemôže počúvať na porte ${port}: tento počítač to nepovoľuje. Vyberte port nad 1024.',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol} prestal počúvať na porte ${port}. Skúša sa znova…',
			'settings.cluster.title' => 'DX cluster',
			'settings.cluster.description' => 'Server, na ktorý rozšírenia posielajú spoty a z ktorého ich čítajú, prihlásené volacím znakom operátora.',
			'settings.cluster.connect' => 'Pripojiť sa k clustru',
			'settings.cluster.connectOn' => 'Rozšírenia sa k clustru pripoja, keď to potrebujú',
			'settings.cluster.connectOff' => 'K clustru sa nič nepripája',
			'settings.cluster.nodeFilters' => 'Nastavovať filtre v clustri',
			'settings.cluster.nodeFiltersOn' => 'Rozšírenia zužujú, čo vám cluster posiela, aj pre vaše ďalšie clusterové programy',
			'settings.cluster.nodeFiltersOff' => 'Cluster posiela všetko, čo prepustia jeho filtre pre váš volací znak',
			'settings.cluster.console' => 'Zobraziť konzolu',
			'settings.cluster.consoleDescription' => 'Čo cluster posiela a miesto na zadávanie príkazov',
			'settings.cluster.consoleTitle' => 'Konzola clustra',
			'settings.cluster.consoleConnect' => 'Pripojiť',
			'settings.cluster.consoleDisconnect' => 'Odpojiť',
			'settings.cluster.consoleCommand' => 'Príkaz',
			'settings.cluster.consoleEmpty' => 'Zatiaľ nič. Pripojte sa alebo počkajte, kým cluster použije nejaké rozšírenie.',
			'settings.cluster.consoleRetry' => ({required Object command}) => 'Posiela sa znova: ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => 'Neodoslané: ${command} (${reason})',
			'settings.cluster.server' => 'Server clustra',
			'settings.cluster.selectServer' => 'Vybrať server',
			'settings.cluster.serverOther' => 'Iný',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'Zatiaľ nie je zadaný hostiteľ, takže spoty idú na ${node}',
			'settings.cluster.customHost' => 'Server',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'Port',
			'settings.cluster.password' => 'Heslo',
			'settings.cluster.passwordDescription' => 'Iba ak je potrebné',
			'settings.cluster.passwordStored' => ({required Object node}) => 'Heslo pre ${node} je uložené',
			'settings.cluster.scrollback' => 'Uchovávané riadky',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} riadkov',
			'settings.cluster.connection' => 'Pripojenie',
			'settings.cluster.statusIdle' => 'Nepripojené. Pripojí sa, keď to rozšírenie potrebuje. Ťuknutím otestujete.',
			'settings.cluster.statusConnecting' => ({required Object node}) => 'Pripája sa k ${node}…',
			'settings.cluster.statusConnected' => ({required Object node, required Object call}) => 'Pripojené k ${node} ako ${call}.',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => 'Nepodarilo sa pripojiť k ${node}: ${reason}',
			'settings.cluster.statusUnsupported' => 'Vo webovej verzii nie je k dispozícii.',
			'settings.cluster.statusOff' => 'Vypnuté. Ak chcete cluster používať, zapnite „Pripojiť sa k clustru“.',
			'settings.cluster.errors.noCall' => 'chýba volací znak operátora na prihlásenie',
			'settings.cluster.errors.connectFailed' => 'uzol je nedostupný',
			'settings.cluster.errors.needsPassword' => 'uzol vyžaduje heslo a žiadne nie je uložené',
			'settings.cluster.errors.loginFailed' => 'uzol neprijal prihlásenie',
			'settings.cluster.errors.disconnected' => 'uzol ukončil pripojenie',
			'settings.cluster.errors.timeout' => 'uzol neodpovedal',
			'settings.cluster.errors.off' => '„Pripojiť sa k clustru“ je vypnuté',
			'settings.spotting.title' => 'Spotovanie',
			'settings.spotting.respotInterval' => 'Auto re-spot každých',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} min',
			'settings.spotting.autoRespotByDefault' => 'Auto re-spot predvolene',
			'settings.spotting.autoRespotByDefaultOn' => 'Auto re-spot sa zapína po odoslaní každého spotu',
			'settings.spotting.autoRespotByDefaultOff' => 'Auto re-spot sa zapína iba ručne',
			'settings.spotting.pulseBeforeRespot' => 'Pulzovať pred každým auto re-spotom',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => 'Štítok Spotovanie pulzuje namodro počas ${seconds} s pred každým re-spotom',
			'settings.spotting.pulseBeforeRespotOff' => 'Pred auto re-spotom nič nepulzuje',
			'settings.spotting.localSpots' => 'Povoliť lokálne spoty',
			'settings.spotting.localSpotsDescription' => 'Volacie znaky, ktoré počujete, sa ukladajú do zoznamu spotov',
			'settings.spotting.destinations' => 'Ciele',
			'settings.spotting.destinationAll' => 'Všetky spoty',
			'settings.spotting.destinationQrvQrt' => 'Iba QRV a QRT',
			'settings.spotting.destinationExceptAuto' => 'Všetky okrem auto re-spotov',
			'settings.spotting.destinationNone' => 'Neodosielať spoty',
			'settings.radio.title' => 'CAT ovládanie',
			'settings.radio.loggingAndCat' => 'Logovanie a CAT',
			'settings.radio.tuningSection' => 'Ladenie',
			'settings.radio.keyerSection' => 'Kľúčovač',
			'settings.radio.servicesSection' => 'Služby',
			'settings.radio.stationConfigurationSection' => 'Konfigurácia stanice',
			'settings.radio.moreSettings' => 'Ďalšie nastavenia konfigurácie stanice',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'Ovládať PTT klávesnicou',
			'settings.radio.pttKey.modes.off' => 'Nie',
			'settings.radio.pttKey.modes.toggle' => 'Prepínať',
			'settings.radio.pttKey.modes.hold' => 'Podržať',
			'settings.radio.pttKey.descriptions.off' => 'Klávesnica rádio nekľúčuje.',
			'settings.radio.pttKey.descriptions.toggle' => 'V módoch Phone klávesa PTT zakľúčuje rádio a ďalšie stlačenie ho odkľúčuje. Po minúte sa odkľúčuje samo.',
			'settings.radio.pttKey.descriptions.hold' => 'V módoch Phone rádio vysiela, kým držíte klávesu PTT, najviac minútu.',
			'settings.radio.pttKey.key' => 'Klávesa PTT',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => 'Vysiela sa',
			'settings.radio.smartVfoSnap.title' => 'Inteligentné zaokrúhľovanie VFO',
			'settings.radio.smartVfoSnap.descriptionOn' => 'Keď prestanete otáčať ladiacim gombíkom, frekvencia sa zaokrúhľuje na rozumný krok. Iba hlasové módy.',
			'settings.radio.smartVfoSnap.descriptionOff' => 'Frekvencia zostáva presne tam, kam ste naladili.',
			'settings.radio.snapDebounce.title' => 'Zaokrúhľovanie: oneskorenie ustálenia',
			'settings.radio.snapDebounce.description' => 'Ako dlho musí gombík stáť, kým sa frekvencia zaokrúhli. Kratšie pôsobí okamžite, dlhšie nechá priestor na pomalý pohyb.',
			'settings.radio.snapLongMove.title' => 'Zaokrúhľovanie: dlhý pohyb',
			'settings.radio.snapLongMove.description' => 'Pri pohybe aspoň o túto hodnotu sa frekvencia zaokrúhli na celé kHz, nech ste skončili akokoľvek pomaly.',
			'settings.radio.snapMinMove.title' => 'Zaokrúhľovanie: najmenší pohyb',
			'settings.radio.snapMinMove.description' => 'Pri pohybe menšom ako táto hodnota sa frekvencia nezaokrúhli, takže jemné ladenie zostane nedotknuté.',
			'settings.radio.snapMinSpeed.title' => 'Zaokrúhľovanie: najpomalší pohyb',
			'settings.radio.snapMinSpeed.description' => 'Ak otáčate gombíkom pomalšie ako táto hodnota, frekvencia sa nezaokrúhli, pokiaľ nešlo o dlhý pohyb.',
			'settings.radio.enterSends.pillOff' => 'ESM VYP',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Enter odosiela správy',
			'settings.radio.enterSends.off' => 'Vypnuté',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Enter odosiela správy: ${state}. Ťuknite pre zmenu.',
			'settings.radio.keyerSpeed.title' => 'Rýchlosť kľúčovača',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'Správy CW kľúčovača',
			'settings.radio.cwMessages.notSupported' => 'Aktuálne rádio nepodporuje CW kľúčovanie',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'Správa ${n}',
			'settings.radio.cwMessages.labelField' => 'Popis',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'Popis F${n}',
			'settings.radio.cwMessages.details' => 'Podrobnosti',
			'settings.radio.cwMessages.empty' => '(prázdne)',
			'settings.radio.cwMessages.sets' => 'Sada správ',
			'settings.radio.cwMessages.setDefault' => 'Predvolená',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'ESM správy',
			'settings.radio.cwMessages.setSaved' => 'Moje správy',
			'settings.radio.cwMessages.setsTitle' => 'Sady CW správ',
			'settings.radio.cwMessages.manageSets' => 'Spravovať CW sady…',
			'settings.radio.cwMessages.fileLabel' => 'Ham2K sada CW správ',
			'settings.radio.cwMessages.fileStem' => 'CW správy',
			'settings.radio.cwMessages.repeat' => 'Opakovať správu 1',
			'settings.radio.cwMessages.repeatShort' => 'Opakovať M1',
			'settings.radio.cwMessages.cooldown' => 'Pauza pred opakovaním',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.cwMessages.repeatWait' => 'Opakuje sa',
			'settings.radio.cwMessages.keyboard' => 'Písať a odosielať',
			'settings.radio.cwMessages.keyboardField' => 'Píšte text na odoslanie',
			'settings.radio.cwMessages.help' => 'Pomocník',
			'settings.radio.cwMessages.helpTitle' => 'Písanie CW správ',
			'settings.radio.cwMessages.helpIntro' => 'Správy môžu používať šablóny s týmito hodnotami:',
			'settings.radio.cwMessages.helpOpCall' => 'Váš volací znak',
			'settings.radio.cwMessages.helpQsoCall' => 'Ich volací znak — v zásobníku // ten, ktorý sa zapíše',
			'settings.radio.cwMessages.helpQsoFullCall' => 'Ich volací znak, ak je platný; prázdne pri čiastočnom',
			'settings.radio.cwMessages.helpQsoPartial' => 'Čiastočný volací znak; prázdne, ak je zadaný úplný platný volací znak',
			'settings.radio.cwMessages.helpQsoNextCall' => 'V zásobníku // volací znak, ktorý sa ako ďalší vyberie na zápis, ak je platný a úplný',
			'settings.radio.cwMessages.helpQsoNextPartial' => 'V zásobníku // ďalší čiastočný volací znak po zapísaní aktuálneho spojenia',
			'settings.radio.cwMessages.helpQsoName' => 'Ich krstné meno, ako bolo zadané, inak z vyhľadávania',
			'settings.radio.cwMessages.helpQsoState' => 'Ich štát, ako bol zadaný, inak z vyhľadávania',
			'settings.radio.cwMessages.helpKeyerMsg' => 'Správa 1 tak, ako by sa odoslala, vo vnútri inej správy. Platí pre správy 1 až 8',
			'settings.radio.cwMessages.helpQsoRst' => 'Report, ktorý odosielate',
			'settings.radio.cwMessages.helpQsoSerial' => 'Vaše poradové číslo v súťaži, v ktorej sa odovzdáva',
			'settings.radio.cwMessages.helpPad' => 'Doplní nulami na daný počet číslic: 7 sa odošle ako 007',
			'settings.radio.cwMessages.helpCut' => 'Skrátené čísla, T pre 0 a N pre 9: 599 sa odošle ako 5NN',
			'settings.radio.cwMessages.helpCutDigits' => 'Vyberá číslice na skrátenie, v úvodzovkách — 0 je T, 1 je A, 5 je E, 9 je N',
			'settings.radio.cwMessages.helpFullExample' => 'Úplný príklad:',
			'settings.radio.cwMessages.helpExample' => 'Odošle W1AW 5NN TT7',
			'settings.radio.cwMessages.helpEsmIntro' => 'Keď je zapnuté „Enter odosiela správy“, klávesa Enter vysiela správy podľa ich funkčnej klávesy, ako v N1MM. Sada „ESM správy“ začína týmito:',
			'settings.radio.cwMessages.helpEsmCq' => 'Pri Run: Enter s prázdnym poľom volacieho znaku volá CQ',
			'settings.radio.cwMessages.helpEsmExchange' => 'Vaša výmena: pri Run po ich volacom znaku, pri S&P potom, ako odpovedia',
			'settings.radio.cwMessages.helpEsmThanks' => 'Poďakovanie po zapísaní spojenia: qso je spojenie tak, ako bolo zapísané, next to, ktoré nasleduje',
			'settings.radio.cwMessages.helpEsmMyCall' => 'Pri S&P váš volací znak pre stanicu, ktorej odpovedáte',
			'settings.radio.cwMessages.helpEsmHisCall' => 'Pri Run ich volací znak pred vašou výmenou',
			'settings.radio.cwMessages.helpEsmAgain' => 'Opýta sa znova, keď sa z ich výmeny nič neprijalo',
			'settings.radio.cwMessages.helpEsmStackThanks' => 'Navrhované F3 pre zásobníky //: poďakuje, potom zavolá ďalšiu stanicu v zásobníku a odošle vašu výmenu, alebo sa opýta na čiastočný volací znak (TU KR?); ak už nič nezostáva, iba TU',
			'settings.radio.keyerControl.label' => 'Kľúčovač',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'Hlas',
			'settings.radio.voiceMessages.title' => 'Správy hlasového kľúčovača',
			'settings.radio.voiceMessages.notSupported' => 'Aktuálne rádio nepodporuje hlasové správy',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'Správa ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'Hlasová pamäť ${n}',
			'settings.radio.voiceMessages.labelField' => 'Popis',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'Popis hlasovej pamäte ${n}',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.voiceMessages.emptyOnRadio' => 'Prázdna',
			'settings.radio.voiceMessages.notMeasured' => 'Neznáma dĺžka',
			'settings.radio.voiceMessages.recordButton' => 'Nahrať',
			'settings.radio.voiceMessages.stopButton' => 'Zastaviť',
			'settings.radio.voiceMessages.repeat' => 'Opakovať správu 1',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => 'Poznámky k ${model}:',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'Tieto pamäte sú v rádiu pripojenom k zariadeniu ${device}. Ich názvy a dĺžky patria tomuto zariadeniu.',
			'settings.radio.voiceMessages.namedOnRadio' => 'Uložené v rádiu, kde to vidia aj jeho ostatní klienti.',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => 'Počkajte na indikátor [REC] na rádiu, potom podržte tlačidlo PTT a nahrajte správu. Ukončite ju stlačením tlačidla ZASTAVIŤ tu v aplikácii ešte pred uvoľnením PTT, aby ste predišli nechceným cvaknutiam.',
			'settings.radio.voiceMessages.recordHelpFt891' => 'Počkajte, kým indikátor [REC] blikne aspoň štyrikrát, potom podržte tlačidlo PTT a nahrajte správu. Ukončite ju stlačením tlačidla ZASTAVIŤ tu v aplikácii ešte pred uvoľnením PTT, aby ste predišli nechceným cvaknutiam.',
			'settings.radio.voiceMessages.recordHelpK3' => 'Nastavte zisk MIC tak, aby pri hlasových špičkách svietilo 5 dielikov ALC. Stlačte REC (nikdy nie PTT), potom M1–M4, hovorte a nahrávanie ukončite stlačením REC. Podržaním REC prepínate medzi dvoma bankami rádia.',
			'settings.radio.voiceMessages.pill' => 'Hlas',
			'settings.radio.voiceMessages.play' => ({required Object n}) => 'Prehrať pamäť ${n}',
			'settings.radio.voiceMessages.stop' => 'Zastaviť',
			'settings.radio.voiceMessages.record' => ({required Object n}) => 'Nahrať pamäť ${n}',
			'settings.radio.voiceMessages.stopRecording' => 'Zastaviť nahrávanie',
			'settings.radio.voiceMessages.playing' => 'Prehrávanie…',
			'settings.radio.voiceMessages.recording' => 'Nahrávanie…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => 'Nahrávanie ${label}',
			'settings.radio.voiceMessages.doubtful' => 'Prehralo ju rádio? Hneď hlásilo, že je nečinné.',
			'settings.radio.voiceMessages.recordOnRadio' => 'Pamäte musíte nahrať priamo v rádiu.',
			'settings.radio.voiceMessages.sets' => 'Sada správ',
			'settings.radio.voiceMessages.soundFilesSet' => 'Zvukové súbory v tomto počítači',
			'settings.radio.voiceMessages.openFileButton' => 'Otvoriť súbor',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => 'Vymazať ${name} a jej nahrávky? Toto sa nedá vrátiť späť.',
			'settings.radio.voiceMessages.setsTitle' => 'Sady hlasových správ',
			'settings.radio.voiceMessages.manageSets' => 'Spravovať hlasové sady…',
			'settings.radio.voiceMessages.fileLabel' => 'Ham2K sada hlasových správ',
			'settings.radio.voiceMessages.fileStem' => 'Hlasové správy',
			'settings.radio.voiceMessages.output' => 'Posielať zvuk do',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => 'Posielať zvuk pre rádio ${radio} do',
			'settings.radio.voiceMessages.input' => 'Nahrávať z',
			'settings.radio.voiceMessages.outputRadio' => 'Posielať do rádia cez sieť',
			'settings.radio.voiceMessages.inputDefault' => 'Predvolené systémom',
			'settings.radio.voiceMessages.pickDevice' => 'Vyberte zvukové zariadenie',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name} (nepripojené)',
			'settings.radio.voiceMessages.lead' => 'Oneskorenie po zakľúčovaní',
			'settings.radio.voiceMessages.tail' => 'Oneskorenie pred odkľúčovaním',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => 'Vypočuť si',
			'settings.radio.voiceMessages.notRecorded' => 'Nenahrané',
			'settings.radio.voiceMessages.unplayable' => 'Tento súbor sa nedá prehrať',
			'settings.radio.voiceMessages.problemNoOutput' => 'Pred prehraním správy vyberte zvukové zariadenie, ktoré privádza zvuk do rádia.',
			'settings.radio.voiceMessages.problemOutputMissing' => 'Zvukové zariadenie, ktoré privádza zvuk do rádia, nie je pripojené.',
			'settings.radio.voiceMessages.problemInputMissing' => 'Nahrávacie zariadenie nie je pripojené.',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'Zvukové zariadenie sa nepodarilo otvoriť.',
			'settings.radio.voiceMessages.problemNotRecorded' => 'Táto správa zatiaľ nemá nahrávku.',
			'settings.radio.voiceMessages.problemRecordingSilent' => 'Nahrávacie zariadenie nezachytilo žiadny zvuk, správa preto zostala bez zmeny. Skontrolujte vstup a to, či aplikácia smie používať mikrofón.',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => 'Rádio teraz neprijíma zvuk z aplikácie. Potrebuje na to sieťové pripojenie k rádiu.',
			'settings.radio.voiceMessages.problemSourceRefused' => 'Rádio neprepnulo vysielaný zvuk na aplikáciu, správa sa preto zastavila. Nastavte rádio tak, aby vysielalo zvuk z aplikácie.',
			'settings.radio.voiceMessages.problemCannotKey' => 'Toto rádio nemožno kľúčovať cez CAT, takže počítač doň nemôže prehrávať správy.',
			'settings.radio.voiceMessages.problemUnplayable' => 'Súbor tejto správy nie je zvukový súbor, ktorý aplikácia vie prehrať. Použite súbor WAV, FLAC alebo MP3, alebo správu nahrajte znova.',
			'settings.radio.voiceMessages.problemRecordingFailed' => 'Nahrávka sa predčasne skončila, správa preto zostala bez zmeny. Skontrolujte, či je nahrávacie zariadenie stále pripojené a či je na disku miesto.',
			'settings.radio.voiceMessages.problemFileFailed' => 'Nahrávku sa nepodarilo uložiť na miesto správy, správa preto zostala bez zmeny.',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'Táto správa potrebuje slová, ktoré ste nenahrali: ${words}.',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'Šablóna tejto správy má problém: ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => 'Správy hovorené vašimi slovami sa prehrávajú v prevádzke alebo v Love, kde je spojenie, pre ktoré sa majú povedať.',
			'settings.radio.voiceMessages.problemNothingSaid' => 'Táto správa pre toto spojenie nič nehovorí.',
			'settings.radio.voiceMessages.templateField' => 'Povedať mojimi slovami',
			'settings.radio.voiceMessages.templateHelp' => 'Nechajte prázdne, ak sa má prehrať nahrávka. Inak sa správa povie slovami, ktoré ste nahrali, doplnenými pre každé spojenie pomocou týchto hodnôt:',
			'settings.radio.voiceMessages.help' => 'Pomocník',
			'settings.radio.voiceMessages.helpTitle' => 'Správy hovorené vašimi slovami',
			'settings.radio.voiceMessages.helpFullExample' => 'Celá správa:',
			'settings.radio.voiceMessages.helpExample' => 'Ich volací znak, ich report a vaša nahrávka „QSL?“',
			'settings.radio.voiceMessages.playOnRadio' => 'Prehrať na rádiu',
			'settings.radio.voiceMessages.templateHelpCall' => 'Ich volací znak',
			'settings.radio.voiceMessages.templateHelpReport' => 'Report, ktorý im dávate',
			'settings.radio.voiceMessages.templateHelpMessage' => 'Nahrávka správy 2, prehraná tak, ako bola nahraná',
			'settings.radio.voiceMessages.voiced' => 'Hovorené vašimi slovami',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => 'Povie: ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => 'Zatiaľ nenahrané: ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => 'Otvorte prevádzku a uvidíte, čo povie.',
			'settings.radio.voiceMessages.wordsDescription' => 'Použite vlastný hlas pre volacie znaky, čísla a ďalšie.',
			'settings.radio.voiceWords.title' => 'Nahrávky slov',
			'settings.radio.voiceWords.callField' => 'Slová pre operátora',
			'settings.radio.voiceWords.intro' => 'Každé slovo alebo číslo nahrajte trikrát, rýchlo za sebou, tak ako ho hovoríte vo volacom znaku. Dlhšie frázy sa nahrávajú iba raz. Nahrajte ďalšiu nahrávku, najviac päť, a správy ich budú striedať, takže nikdy neznejú dvakrát rovnako.',
			'settings.radio.voiceWords.recordAnother' => 'Nahrať ďalšiu',
			'settings.radio.voiceWords.reading' => ({required Object n}) => 'Nahrávka ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => 'Prvé opakovanie ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => 'Stredné opakovanie ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => 'Posledné opakovanie ${n}',
			'settings.radio.voiceWords.deleteReading' => 'Vymazať nahrávku',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => 'Vymazať túto nahrávku slova „${word}“?',
			'settings.radio.voiceWords.recordAll' => 'Nahrať všetko',
			'settings.radio.voiceWords.deleteAll' => 'Vymazať všetko',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => 'Vymazať všetky nahrávky pre ${call}?',
			'settings.radio.voiceWords.recordAllIntro' => 'Každé prečítajte tak, ako by ste ho povedali v éteri, a potom zastavte. Každé vyslovené slovo sa prehrá samostatne: prijmite ho a pokračujte ďalším, alebo ho nahrajte znova.',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object missing, required Object total}) => 'Sada ${n}: zostáva nahrať ${missing} z ${total}',
			'settings.radio.voiceWords.recordAllDone' => 'Každé slovo má všetkých päť nahrávok každého opakovania.',
			'settings.radio.voiceWords.reRecord' => 'Nahrať znova (Backspace)',
			'settings.radio.voiceWords.acceptNext' => 'Ďalej (medzerník)',
			'settings.radio.voiceWords.recordSpace' => 'Nahrať (medzerník)',
			'settings.radio.voiceWords.stopSpace' => 'Zastaviť (medzerník)',
			'settings.radio.voiceWords.skip' => 'Preskočiť',
			'settings.radio.voiceWords.splitWordCount' => 'Nepodarilo sa v nej nájsť každé slovo. Prečítajte ju znova, trochu zreteľnejšie.',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => 'Povedzte „${word} ${word} ${word}“ a potom stlačte Zastaviť.',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => 'Povedzte „${words}“ a potom stlačte Zastaviť.',
			'settings.radio.voiceWords.notRecorded' => 'Nenahrané',
			'settings.radio.voiceWords.addPhrase' => 'Pridať frázu',
			'settings.radio.voiceWords.phraseField' => 'Fráza, ako ju píšete v správe',
			'settings.radio.voiceWords.deletePhrase' => 'Vymazať frázu',
			'settings.radio.voiceWords.tryField' => 'Skúste povedať',
			'settings.radio.voiceWords.pauseLetters' => 'Pauza medzi písmenami',
			'settings.radio.voiceWords.pauseWords' => 'Pauza medzi slovami',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => 'Rýchlosť',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => 'Pokročilé nastavenia',
			'settings.radio.voiceWords.splitSilent' => 'V nahrávke nie je nič počuť.',
			'settings.radio.voiceWords.splitNotThreeTakes' => 'Nepodarilo sa nájsť tri opakovania. Povedzte slovo trikrát rýchlo za sebou a skúste to znova.',
			'settings.radio.voiceWords.splitLineCount' => 'V nahrávke sa nepodarilo nájsť každé slovo. Každé prečítajte trikrát, s nádychom medzi slovami.',
			'settings.radio.voiceWords.splitLinesTooClose' => 'Slová sa nepodarilo rozlíšiť. Medzi slovami sa dlhšie nadýchnite.',
			'settings.radio.avoidZeroBeat.title' => 'Vyhnúť sa nulovému zázneju pri spotoch',
			'settings.radio.avoidZeroBeat.descriptionOn' => 'S pripojeným rádiom sa ladí o pár Hz vedľa CW spotu, aby všetci, ktorí naň odpovedajú, nevolali na rovnakom tóne.',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'Ladí sa presne na spotovanú frekvenciu.',
			'settings.radio.zeroBeatRange.title' => 'Nulový záznej: rozsah vyhýbania',
			'settings.radio.zeroBeatRange.description' => 'Ako ďaleko od spotovanej frekvencie pristáť, na ktorúkoľvek stranu. Posun nikdy nie je blízko nuly — to by bol opäť nulový záznej.',
			'settings.help.title' => 'Pomoc a zdroje',
			'settings.help.description' => 'Komunita a podpora',
			'settings.help.forums' => 'Fóra Ham2K',
			'settings.help.forumsDescription' => 'Nájdite pomoc, dajte spätnú väzbu, diskutujte o nápadoch…',
			'settings.help.chat' => 'Ham2K Chat',
			'settings.help.chatDescription' => 'Discord server pre našu online komunitu',
			'settings.help.youtube' => 'Ham2K YouTube',
			'settings.help.youtubeDescription' => 'Videá a živé vysielania',
			'settings.help.instagram' => 'Ham2K Instagram',
			'settings.help.instagramDescription' => 'Pretože nikdy nemôžete mať príliš veľa fotiek…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => 'Sledujte nás pre novinky a aktualizácie',
			'settings.help.contact' => 'Kontaktujte nás',
			'settings.help.contactDescription' => 'help@ham2k.com — ale najprv skúste Fóra alebo Chat!',
			'settings.exports.title' => 'Exporty a importy',
			'settings.exports.fileOptions' => 'Možnosti exportu súborov',
			'settings.exports.services' => 'Služby',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}: ${identity}',
			'settings.assistants.title' => 'Asistenti',
			'settings.assistants.on' => 'Sleduje, kým je otvorená prevádzka',
			'settings.assistants.off' => 'Vypnuté',
			'settings.assistants.connectedApps' => 'Pripojené aplikácie',
			'settings.assistants.connectedAppsHint' => 'Agentové aplikácie v tomto počítači, napríklad Claude alebo Gemini, sa môžu s vaším súhlasom pripojiť k Ham2K Power Logger cez príkaz halo-mcp.',
			'settings.assistants.setupCommand' => 'Príkaz halo-mcp',
			'settings.assistants.setupClaudeCode' => 'Pridať do Claude Code',
			'settings.assistants.setupOtherApps' => 'Pridať do inej agentovej aplikácie',
			'settings.assistants.setupOtherAppsDescription' => 'Skopíruje položku mcpServers, ktorú čítajú Claude Desktop, Cursor, Gemini CLI a ďalšie',
			'settings.assistants.setupCopied' => 'Skopírované do schránky',
			'settings.assistants.setupNoCommand' => 'Tento build Ham2K Power Logger neobsahuje príkaz halo-mcp.',
			'settings.assistants.setupMoveApp' => 'Ham2K Power Logger je spustený z dočasného umiestnenia. Ak chcete nastaviť agentovú aplikáciu, presuňte ho do priečinka Aplikácie a otvorte ho odtiaľ.',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => 'Port ${port} používa iný program alebo ho rezervuje systém, takže agentové aplikácie sa nemôžu pripojiť.',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'Ham2K Power Logger nemôže počúvať na porte ${port}, takže agentové aplikácie sa nemôžu pripojiť. Stále to skúša.',
			'settings.assistants.appWatch' => 'Iba sledovať',
			'settings.assistants.appChange' => 'Sledovať a robiť zmeny',
			'settings.assistants.appRemove' => 'Odstrániť',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · práve pripojená',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}, spustené cez ${launcher}',
			'settings.agentLink.title' => ({required Object name}) => 'Povoliť aplikáciu ${name}?',
			'settings.agentLink.body' => ({required Object name}) => '${name} žiada o prístup k Ham2K Power Logger.',
			'settings.agentLink.bodyLauncher' => ({required Object name, required Object launcher}) => '${name}, spustené cez ${launcher}, žiada o prístup k Ham2K Power Logger.',
			'settings.agentLink.watch' => 'Sledovať',
			'settings.agentLink.watchDetail' => 'Čítať vaše prevádzky a ich QSOs, spoty, rádio a vaše vybavenie, sledovať, čo robíte pri logovaní, a zobrazovať správy.',
			'settings.agentLink.change' => 'Robiť zmeny',
			'settings.agentLink.changeDetail' => 'Vypĺňať QSO, označovať spoty, ovládať rádio a vybavenie a meniť nastavenia a rozloženia.',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name} prestalo čakať. Ak ho povolíte, získa prístup pri ďalšom pripojení.',
			'settings.agentLink.warning' => 'Povoľte iba aplikáciu, ktorú ste sami spustili. Názov uvádza samotná aplikácia a to, čo smie robiť, môžete zmeniť alebo odobrať v Nastaveniach v časti Pripojené aplikácie.',
			'settings.agentLink.deny' => 'Nepovoliť',
			'settings.agentLink.allow' => 'Povoliť',
			'settings.extensionSections.activities' => 'Aktivity',
			'settings.extensionSections.hunting' => 'Lov',
			'settings.extensionSections.contests' => 'Súťaže',
			'settings.extensionSections.lookups' => 'Vyhľadávanie',
			'settings.extensionSections.dashboard' => 'Prehľad',
			'settings.map.title' => 'Mapy',
			'settings.map.style.title' => 'Štýl mapy',
			'settings.map.showCallsigns.title' => 'Zobraziť volacie znaky',
			'settings.map.showCallsigns.description' => 'Každé spojenie je štítok s volacím znakom vo farbe svojho pásma',
			'settings.map.showGrayline.title' => 'Zobraziť grayline',
			'settings.map.showGrayline.description' => 'Zatieňuje nočnú stranu Zeme, súmrak zobrazuje ako plynulý prechod',
			'settings.map.movement.title' => 'Pohyb mapy',
			'settings.map.movement.zoomLine' => 'Priblížiť na čiaru aktuálneho QSO',
			'settings.map.movement.zoomLocation' => 'Priblížiť na polohu aktuálneho QSO',
			'settings.map.movement.centerLine' => 'Vycentrovať na čiaru aktuálneho QSO',
			'settings.map.movement.centerLocation' => 'Vycentrovať na polohu aktuálneho QSO',
			'settings.map.movement.none' => 'Nemeniť zobrazenie mapy',
			'settings.map.framing.title' => 'Výrez mapy',
			'settings.map.framing.allQsos' => 'Zobraziť všetky QSOs',
			'settings.map.framing.country' => 'Prispôsobiť našej krajine',
			'settings.map.framing.continent' => 'Prispôsobiť nášmu kontinentu',
			'settings.map.framing.world' => 'Zobraziť celý svet',
			'settings.map.framing.none' => 'Nemeniť zobrazenie mapy',
			'settings.map.styleOpts.automatic' => 'Automatický',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => 'Integrácie',
			'settings.linkSenders.title' => 'Odkazy z iných aplikácií',
			'settings.linkSenders.unknownSender' => 'Všetky ostatné aplikácie',
			'settings.linkSenders.allowed' => 'Povolené',
			'settings.linkSenders.denied' => 'Zamietnuté',
			'settings.linkSenders.remove' => 'Odstrániť',
			'settings.privacy.title' => 'Súkromie',
			'settings.privacy.shareAppData.title' => 'Zdieľať údaje o používaní aplikácie',
			'settings.privacy.shareAppData.descriptionOn' => 'Zdieľajú sa údaje o používaní, konfigurácii, zlyhaniach a výkone, aby sme mohli aplikáciu zlepšovať',
			'settings.privacy.shareAppData.descriptionOff' => 'Údaje o používaní aplikácie zostávajú súkromné.\nTím Ham2K nebude môcť zistiť zlyhania ani iné problémy.',
			'settings.privacy.shareOpData.title' => 'Zdieľať údaje o prevádzke',
			'settings.privacy.shareOpData.descriptionOn' => 'Niektoré údaje o prevádzke sa zdieľajú verejne a s inými používateľmi',
			'settings.privacy.shareOpData.descriptionOff' => 'Údaje o prevádzke zostávajú súkromné',
			'settings.privacy.privacyPolicy' => 'Zásady ochrany osobných údajov',
			'settings.privacy.termsOfService' => 'Podmienky služby',
			'settings.operatorCall' => 'Volací znak operátora',
			'settings.sync.title' => 'Synchronizácia v cloude',
			'settings.sync.moreSettings' => 'Ďalšie nastavenia synchronizácie',
			'settings.sync.enable' => 'Povoliť synchronizáciu',
			'settings.sync.deviceKey' => 'Kľúč zariadenia',
			'settings.peers.title' => 'Iné zariadenia',
			'settings.peers.enable' => 'Pripojiť sa k iným zariadeniam',
			'settings.peers.enableDescription' => 'Povoliť zdieľanie prevádzok, logovania, CAT a GPS s inými zariadeniami cez lokálnu sieť',
			'settings.peers.bleEnable' => 'Pripojiť sa cez Bluetooth',
			'settings.peers.bleDescription' => 'Použiť Bluetooth LE na pripojenie, aj keď nie je k dispozícii lokálna sieť',
			'settings.peers.thisDevice' => 'Toto zariadenie',
			'settings.peers.deviceName' => 'Názov',
			'settings.peers.deviceNameHint' => 'Ako toto zariadenie vidia iné zariadenia',
			'settings.peers.pairedDevices' => 'Prepojené zariadenia',
			'settings.peers.noPairedDevices' => 'Zatiaľ žiadne prepojené zariadenia. Ak ich chcete prepojiť, zapnite túto funkciu na inom zariadení v tejto sieti.',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'Nepodarilo sa načítať prepojené zariadenia: ${error}',
			'settings.peers.nearby' => 'V blízkosti',
			'settings.peers.connected' => 'Pripojené',
			'settings.peers.viaBluetooth' => 'cez Bluetooth',
			'settings.peers.connecting' => 'Pripája sa…',
			'settings.peers.syncing' => 'Synchronizuje sa…',
			'settings.peers.waitingForThem' => 'Čaká sa na druhé zariadenie',
			'settings.peers.notConnected' => 'Nepripojené',
			'settings.peers.wantsToPair' => 'chce zdieľať túto prevádzku',
			'settings.peers.allow' => 'Povoliť',
			'settings.peers.link' => 'Prepojiť',
			'settings.peers.reject' => 'Odmietnuť',
			'settings.peers.forget' => 'Zabudnúť',
			'settings.peers.forgetTitle' => ({required Object name}) => 'Zabudnúť zariadenie ${name}?',
			'settings.peers.forgetBody' => 'Prestane sa synchronizovať s týmto zariadením. Neskôr ho môžete znova povoliť a už zapísané spojenia zostanú zachované.',
			'settings.peers.pairTitle' => ({required Object name}) => 'Prepojiť so zariadením ${name}',
			'settings.peers.pairBody' => 'Toto zariadenie je vo vašej lokálnej sieti a chce sa pripojiť.',
			'settings.peers.pairBodyBle' => 'Toto zariadenie je v blízkosti a chce sa pripojiť cez Bluetooth LE.',
			'settings.peers.pairIdLabel' => 'ID zariadenia',
			'settings.peers.pairWarning' => 'Prepájajte iba so zariadeniami, ktoré poznáte. Žiadosť môže poslať ľubovoľné zariadenie v tejto sieti.',
			'settings.peers.pairWarningBle' => 'Prepájajte iba so zariadeniami, ktoré poznáte. Žiadosť môže poslať ľubovoľné zariadenie v blízkosti.',
			'settings.peers.problem' => ({required Object error}) => 'Lokálna sieť je nedostupná: ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth: ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => 'Pripojené k ${device}',
			'settings.peers.statusLost' => ({required Object device}) => 'Stratené pripojenie k ${device}',
			'settings.peers.statusLeft' => ({required Object device}) => '${device} sa odpojilo',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '1 spojenie zo zariadenia ${device} sa tu nepodarilo uložiť. Bolo preskočené, aby sa zvyšok denníka mohol synchronizovať.', few: '${formatted} spojenia zo zariadenia ${device} sa tu nepodarilo uložiť. Boli preskočené, aby sa zvyšok denníka mohol synchronizovať.', other: '${formatted} spojení zo zariadenia ${device} sa tu nepodarilo uložiť. Boli preskočené, aby sa zvyšok denníka mohol synchronizovať.', ), 
			'settings.peers.statusPerma' => ({required Object connected, required Object linked}) => 'Iné zariadenia: pripojené ${connected} z ${linked}',
			'settings.peers.screenEnable' => 'Zdieľať obrazovky a okná',
			'settings.peers.screenDescription' => 'Povoliť iným zariadeniam zobrazovať obrazovky alebo okná z tohto počítača',
			'settings.peers.screenSources' => 'Obrazovky a okná',
			'settings.peers.screenRefresh' => 'Obnoviť zoznam',
			'settings.peers.screenUnsupportedPlatform' => 'Toto zariadenie nemôže zdieľať svoju obrazovku. macOS to dokáže; každé zariadenie môže zobraziť obrazovku zdieľanú iným.',
			'settings.peers.screenUnsupportedVersion' => 'Zdieľanie obrazovky vyžaduje macOS 12.3 alebo novší. Toto zariadenie môže stále zobraziť obrazovku zdieľanú iným.',
			'settings.peers.screenNeedsPermission' => 'macOS potrebuje vaše povolenie na nahrávanie obrazovky, aby ju táto aplikácia mohla zdieľať.',
			'settings.peers.screenGrantPermission' => 'Požiadať o povolenie',
			'settings.peers.screenRelaunchAfterGranting' => 'Povoľte to v Systémových nastaveniach v časti Súkromie a bezpečnosť → Nahrávanie obrazovky, potom túto aplikáciu ukončite a znova otvorte — macOS informuje aplikáciu o zmene až pri jej ďalšom spustení.',
			'settings.peers.screenProblem' => ({required Object error}) => 'Zdieľanie obrazovky: ${error}',
			'settings.peers.screenChooseTitle' => 'Vyberte, čo zdieľať',
			'settings.peers.screenChooseButton' => 'Vybrať, čo zdieľať…',
			'settings.peers.screenTabScreens' => 'Obrazovky',
			'settings.peers.screenTabApps' => 'Aplikácie',
			'settings.peers.screenTabWindows' => 'Okná',
			'settings.peers.screenTabEmpty' => 'Nič také sa nenašlo.',
			'settings.peers.screenSharedSummaryNone' => 'Zatiaľ nič nie je vybrané.',
			'settings.peers.screenThisDevice' => 'Toto zariadenie',
			'settings.peers.screenSharedTo' => ({required Object devices}) => 'Zobrazuje sa na ${devices}',
			'settings.peers.screenSharedToNobody' => 'Nezobrazuje sa',
			'settings.peers.screenStopSharing' => ({required Object name}) => 'Prestať zdieľať ${name}',
			'settings.developerMode' => 'Režim vývojára',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} je podporovateľom Ham2K',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} by mohol byť podporovateľom Ham2K',
			'settings.supporter.contribute' => 'Prispieť',
			'settings.supporter.badge' => ({required Object year}) => 'Odznak podporovateľa ${year}',
			'settings.syncPanel.subscription' => 'Predplatné',
			'settings.syncPanel.subscribe' => 'Predplatiť',
			'settings.syncPanel.subscribeDescription' => 'Bezplatný plán synchronizuje vašich posledných 7 dní medzi dvoma zariadeniami obmedzenou rýchlosťou. Predplatné synchronizuje všetky vaše prevádzky na všetkých vašich zariadeniach plnou rýchlosťou.',
			'settings.syncPanel.subscribed' => 'Predplatené',
			'settings.syncPanel.subscribedDescription' => 'Ďakujeme za predplatné! Všetko sa synchronizuje plnou rýchlosťou medzi všetkými vašimi zariadeniami. Ťuknite pre správu.',
			'settings.syncPanel.purchasePending' => 'Dokončite nákup v prehliadači. Keď bude hotový, zobrazí sa tu.',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => 'Synchronizačný server neprijal predplatné: ${error}',
			'settings.syncPanel.purchaseUnavailable' => 'Nákupy sa pripisujú vášmu účtu synchronizácie a ten nebol dostupný. Skúste to znova, keď budete online.',
			'settings.syncPanel.manageUnavailable' => 'Stránku na správu vášho predplatného sa teraz nedá otvoriť. Predplatné kúpené v telefóne sa spravuje v obchode s aplikáciami daného telefónu.',
			'settings.syncPanel.configuration' => 'Konfigurácia synchronizácie',
			'settings.syncPanel.enableTitle' => 'Synchronizovať s Ham2K Log Filer',
			'settings.syncPanel.enabledDescription' => 'Váš denník sa zálohuje a synchronizuje medzi zariadeniami',
			'settings.syncPanel.disabledDescription' => 'Vypnuté — zostáva iba na tomto zariadení',
			'settings.syncPanel.syncing' => 'Synchronizácia',
			'settings.syncPanel.account' => 'Účet',
			'settings.syncPanel.refresh' => 'Obnoviť',
			'settings.syncPanel.switchAccounts' => 'Zmeniť účet',
			'settings.syncPanel.switchAccountsDescription' => 'Prepojiť toto zariadenie s iným účtom pomocou QR kódu alebo e-mailu',
			'settings.syncPanel.connectionRequests' => 'Žiadosti o pripojenie',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Jedno zariadenie čaká na pripojenie k tomuto účtu', few: '${n} zariadenia čakajú na pripojenie k tomuto účtu', other: '${n} zariadení čaká na pripojenie k tomuto účtu', ), 
			'settings.syncPanel.accountEmailTitle' => 'E-mail účtu',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => 'Potvrdenie bolo odoslané na ${email}. Zmenu dokončíte otvorením odkazu v ňom.',
			'settings.syncPanel.resendConfirmation' => 'Znova odoslať potvrdzovací e-mail',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => 'Čaká sa na ${email}',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => 'Znova odoslané na ${email}.',
			'settings.syncPanel.deviceLinked' => 'Zariadenie je teraz prepojené s týmto účtom.',
			'settings.syncPanel.checking' => 'Kontroluje sa…',
			'settings.syncPanel.notLinked' => 'Zatiaľ neprepojené',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => 'Nahradiť miestne dáta?',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} prevádzka', few: '${n} prevádzky', other: '${n} prevádzok', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} QSO', few: '${n} QSOs', other: '${n} QSOs', ), 
			'settings.syncPanel.counts' => 'Synchronizované údaje',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'Toto zariadenie: ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'Čaká na nahratie: ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'Toto zariadenie: kontroluje sa…',
			'settings.syncPanel.countsServerChecking' => 'Server: kontroluje sa…',
			'settings.syncPanel.countsServerUnavailable' => 'Server: nedostupný',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'Týmto sa zálohuje a z tohto zariadenia vymaže ${operations} a ${qsos} a namiesto nich sa stiahnu údaje účtu. Záloha zostane v databáze tohto zariadenia.',
			'settings.syncPanel.replace' => 'Nahradiť',
			'settings.syncPanel.pendingBannerTitle' => 'Zistený nový účet Ham2K Log Filer',
			'settings.syncPanel.pendingBannerBody' => 'Ponechajte existujúce prevádzky a QSOs tohto zariadenia a zlúčte ich s účtom, alebo ich nahraďte údajmi účtu (záloha v oboch prípadoch zostane na tomto zariadení).',
			'settings.syncPanel.combine' => 'Kombinovať',
			'settings.syncPanel.authIssueTitle' => 'Synchronizácia sa nemôže pripojiť',
			'settings.syncPanel.authIssueText' => 'Ham2K Log Filer stále odmieta toto zariadenie. Skontrolujte svoj volací znak v nastaveniach synchronizácie.',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => 'Denník nie je zálohovaný od ${time}',
			'settings.syncPanel.stuckText' => 'Synchronizácia opakovane zlyháva. Čo zapíšete, zostáva na tomto zariadení, kým sa synchronizácia nepodarí.',
			'settings.syncPanel.openSettings' => 'Otvoriť nastavenia synchronizácie',
			'settings.accounts.title' => 'Účty, služby a zdroje údajov',
			'settings.accounts.none' => 'Žiadne aktívne rozšírenia s účtami',
			'settings.accounts.notConfigured' => 'Nenakonfigurované',
			'settings.accounts.connected' => 'Pripojené',
			'settings.accounts.cancelLogin' => 'Zrušiť prihlásenie',
			'settings.accounts.openInBrowser' => 'Otvoriť v prehliadači',
			'settings.accounts.loggedInAs' => ({required Object identity}) => 'Prihlásené ako ${identity}',
			'settings.accounts.pressSaveToKeep' => 'Stlačte Uložiť, aby tento účet zostal pripojený.',
			'settings.accounts.connectedTo' => ({required Object label}) => 'Pripojené k ${label}',
			'settings.accounts.connect' => 'Pripojiť',
			'settings.accounts.signsInAt' => ({required Object host, required Object extension}) => 'Prihlasuje sa na ${host} pre ${extension}',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'Toto prihlásenie je registrované pre ${owner}, takže ho ${extension} nemôže použiť',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => 'Na prihlásenie pre ${extension} odpovedala iná služba, preto bolo zastavené',
			'settings.accounts.disconnect' => 'Odpojiť',
			'settings.accounts.connectedAs' => 'Pripojené ako',
			'settings.accounts.test' => 'Test',
			'settings.accounts.chooseFile' => 'Vybrať súbor…',
			'settings.accounts.removeFile' => 'Odstrániť',
			'settings.accounts.noFileChosen' => 'Nie je vybraný žiadny súbor',
			'settings.accounts.fileChosen' => 'Súbor vybraný',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name} je príliš veľký: tento účet prijme súbor s veľkosťou najviac ${size} KB',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name} je príliš veľký: tento účet prijme súbor s veľkosťou najviac ${size} bajtov',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'Nepodarilo sa prečítať tento súbor: ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name} je prázdny',
			'settings.accounts.certificatePassword' => 'Heslo k tomuto súboru certifikátu',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'Toto heslo neotvorí ${name}',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name} neobsahuje súkromný kľúč, takže ním nemožno podpisovať. Uložte certifikát znova, aj s jeho kľúčom',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} nie je súbor certifikátu (.p12)',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name} obsahuje certifikát, ktorým táto aplikácia nedokáže podpisovať',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'Toto zariadenie nemá kľúč pre ${name}. Ak chcete podpisovať odtiaľto, vyberte súbor znova',
			'settings.accounts.saveFailed' => ({required Object error}) => 'Uloženie zlyhalo: ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'Prihlásenie zlyhalo: ${error}',
			'settings.accounts.lookupFailed' => 'Účty momentálne nie sú dostupné — skúste to o chvíľu znova',
			'settings.accounts.browserLoginTitle' => 'Dokončite prihlásenie vo webovom prehliadači',
			'settings.accounts.relayLoginWaiting' => 'Čaká sa, kým dokončíte prihlásenie — potom sa bude automaticky pokračovať.',
			'settings.accounts.loginNoResponse' => 'Prihlásenie zatiaľ tomuto zariadeniu neodpovedalo. Ak ste ho už v prehliadači dokončili, zrušte ho a skúste sa pripojiť znova.',
			'settings.accounts.relayLoginNotOpened' => 'Ham2K Power Logger nedokázal automaticky otvoriť váš prehliadač. Prihlasovaciu stránku otvorte sami tlačidlom nižšie.',
			'settings.accounts.relayLoginUnavailable' => 'Nepodarilo sa pripojiť k synchronizačnému serveru potrebnému na dokončenie prihlásenia. Skontrolujte pripojenie a skúste to znova.',
			'settings.accounts.loginIncompleteResponse' => 'Tento pokus o prihlásenie sa správne nedokončil. Skúste sa pripojiť znova.',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'prihlasovacia služba odmietla vymeniť kód (HTTP ${status})',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'prihlasovacia služba odmietla vymeniť kód (HTTP ${status}: ${code})',
			'settings.accounts.tokenReplyUnreadable' => 'prihlasovacia služba odpovedala bez tokenov',
			'settings.accounts.noKeyringTitle' => 'Prihlásenia k účtom sa nedajú uložiť',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'Ham2K Power Logger nemá prístup k službe kľúčenky na tomto počítači, takže prihlásenia k účtom sa nedajú uložiť ani načítať — pripojenie účtu zlyhá, kým sa to nevyrieši. Nainštalujte a spustite **gnome-keyring**, **KWallet** alebo **KeePassXC**, alebo odomknite kľúčenku, ktorú už máte, a potom aplikáciu reštartujte. Logovanie, exporty a súbory s údajmi nie sú ovplyvnené; synchronizácia denníka zostane počas tejto doby vypnutá.',
			'settings.accounts.noKeyringInline' => 'Prihlásenia sa nedajú uložiť: kľúčenka tohto počítača je nedostupná. Nainštalujte a spustite gnome-keyring, KWallet alebo KeePassXC, alebo odomknite tú, ktorú máte.',
			'settings.accounts.noSecureStorageInline' => 'Prihlásenia sa nedajú uložiť: zabezpečené úložisko tohto počítača je nedostupné.',
			'settings.station.title' => 'Konfigurácia stanice a CAT ovládanie',
			'settings.station.none' => 'Nie je nakonfigurované žiadne vybavenie',
			'settings.station.add' => 'Pridať',
			'settings.station.addTitle' => 'Pridať vybavenie',
			'settings.station.searchHint' => 'Hľadať vybavenie',
			'settings.station.noMatches' => 'Žiadne zodpovedajúce vybavenie',
			'settings.station.detectedEquipment' => 'Zistené vybavenie',
			'settings.station.discoveryUnavailable' => ({required Object error}) => 'Nemožno vyhľadávať rádiá: ${error}',
			'settings.station.edit' => 'Upraviť vybavenie',
			'settings.station.name' => 'Názov',
			'settings.station.nameDescription' => 'Ako ho nazývate — „Ľavé rádio“. Nepovinné.',
			'settings.station.transport' => 'Pripojenie',
			'settings.station.transportOther' => 'Iné…',
			'settings.station.speExpertNotes' => '- **Najskôr zatvorte program Term od SPE.** Port koncového stupňa obsluhuje naraz iba jeden program a jeho porty USB a RS-232 sa nedajú používať súčasne.\n- **Tlačidlo Zapnúť drží koncový stupeň zapnutý.** Nastaví linku DTR portu do vysokej úrovne a drží ju tam, ako to robí vlastný program SPE, a tento koncový stupeň si to pamätá, takže ju každé pripojenie nastaví znova. Kým je vo vysokej úrovni, vlastný vypínač koncového stupňa ho nedokáže vypnúť. Tlačidlo Vypnúť ju vráti do nízkej úrovne a koncový stupeň vypne. Vypnúť ho môže aj ukončenie aplikácie alebo odpojenie kábla.\n- **Koncový stupeň si pásmo vyberá sám** podľa CAT alebo pásmových údajov rádia, rovnako ako bez aplikácie. Tlačidlá Pásmo dole a Pásmo hore ho iba ručne prepínajú o krok.',
			'settings.station.serialTcpNotes' => 'Sieťový sériový most (ser2net, sériový server zariadení, socat) sprístupní sériový port vybavenia cez TCP socket a aplikácia s ním cez most komunikuje ako cez kábel. Zadajte adresu a port mostu, nie vybavenia.\n\n- **Iba režim raw.** Most v režime telnet alebo RFC 2217 pridáva do toku vlastné bajty, ktoré vybavenie číta ako nezmysly. V ser2net nastavte akceptor pripojenia na čisté `tcp`, bez `telnet`.\n- **Rýchlosť nastavuje most** a musí zodpovedať vlastnej rýchlosti vybavenia, rovnako ako pri kábli. V Pokročilých nastaveniach nastavte Rýchlosť na rovnakú hodnotu, aby sa aplikácia prispôsobila tomuto vedeniu. Linku, ktorú vybavenie potrebuje držať, napríklad RTS pri Kenwoode alebo DTR pri koncovom stupni SPE, musí držať aj most: aplikácia ju nedokáže ovládať.\n- **Naraz iba jeden klient.** Väčšina mostov prijme na port iba jedno pripojenie a každé ďalšie okamžite ukončí. Pripojenie potom zlyhá s dôvodom od mostu, alebo, ak ho most neuvedie, oznámi, že port môže používať niečo iné, napríklad logovací program, WSJT-X alebo rigctld na stanici.\n- **Aplikácia po pripojení počká pol sekundy**, kým niečo odošle, zatiaľ čo most otvára sériový port: most zahodí všetko, čo príde skôr.',
			'settings.station.serialTcpBaudRateDescription' => 'Rýchlosť, ktorou most prevádzkuje sériový port rádia: CAT rýchlosť rádia. Určuje ju nastavenie samotného mostu; toto aplikácii hovorí, aké rýchle je toto vedenie.',
			'settings.station.moreBand' => 'Viac',
			'settings.station.host' => 'Adresa',
			'settings.station.hostDescription' => 'Názov hostiteľa alebo IP adresa rádia vo vašej sieti.',
			'settings.station.port' => 'Port',
			'settings.station.hostRequired' => 'Adresa je povinná',
			'settings.station.portInvalid' => 'Port musí byť od 1 do 65535',
			'settings.station.listenPort' => 'Počúvať na porte',
			'settings.station.listenPortDescription' => 'Port, na ktorý odosiela údaje aplikácia zdieľajúca GPS.',
			'settings.station.listeningOn' => ({required Object port}) => 'Počúva sa na porte ${port}',
			'settings.station.connect' => 'Pripojiť',
			'settings.station.disconnect' => 'Odpojiť',
			'settings.station.stopConnecting' => 'Zastaviť pripájanie',
			'settings.station.remove' => 'Odstrániť',
			'settings.station.removeTitle' => ({required Object name}) => 'Odstrániť ${name}?',
			'settings.station.removeMessage' => 'Odstráni sa iba z aplikácie. Nastavenia vybavenia zostanú nezmenené.',
			'settings.station.unknownType' => ({required Object typeKey}) => 'Nerozpoznaný typ vybavenia „${typeKey}“',
			'settings.station.report' => 'Nahlásiť',
			'settings.station.reportTitle' => 'Nahlásiť toto rádio',
			'settings.station.reportIntro' => 'Povedzte nám, o aké rádio naozaj ide a ako to dopadlo. Z vášho hlásenia vznikne karta, ktorú číta tím Ham2K, a to, čo napíšete o jeho sprevádzkovaní, môže pomôcť ďalšiemu operátorovi s rovnakým rádiom.',
			'settings.station.reportManufacturer' => 'Výrobca',
			'settings.station.reportManufacturerDescription' => 'Kto ho vyrába — Icom, Yaesu, Kenwood, Elecraft…',
			'settings.station.reportManufacturerRequired' => 'Výrobca je povinný',
			'settings.station.reportModel' => 'Model',
			'settings.station.reportModelDescription' => 'Model tak, ako ho uvádza samotné rádio — „IC-7300“, „FT-991A“.',
			'settings.station.reportModelRequired' => 'Model je povinný',
			'settings.station.reportOutcome' => 'Ako to dopadlo?',
			'settings.station.reportOutcomeWorks' => 'Fungovalo dobre',
			'settings.station.reportOutcomeIssues' => 'Fungovalo, ale s problémami',
			'settings.station.reportOutcomeFails' => 'Vôbec nefungovalo',
			'settings.station.reportOutcomeRequired' => 'Povedzte nám, ako to dopadlo',
			'settings.station.reportComments' => 'Komentáre',
			'settings.station.reportCommentsPlaceholder' => 'Čo fungovalo, čo nie, čokoľvek, čo vás prekvapilo.',
			'settings.station.reportHints' => 'Tipy na riešenie problémov',
			'settings.station.reportHintsPlaceholder' => 'Chcete navrhnúť tipy na riešenie problémov pre ostatných používateľov?',
			'settings.station.reportSend' => 'Odoslať hlásenie',
			'settings.station.reportSending' => 'Odosielanie hlásenia…',
			'settings.station.reportSent' => ({required Object ref}) => 'Ďakujeme — vaše hlásenie bolo zaevidované ako ${ref}.',
			'settings.station.reportSentNoRef' => 'Ďakujeme — vaše hlásenie bolo odoslané.',
			'settings.station.reportFailed' => ({required Object error}) => 'Hlásenie sa neodoslalo: ${error}',
			'settings.station.troubleshootingNotes' => 'Poznámky k riešeniu problémov',
			'settings.station.mainVfo' => 'Hlavné VFO',
			'settings.station.serialPort' => 'Sériový port',
			'settings.station.serialPortDescription' => 'Port, na ktorom sa zobrazuje CAT rozhranie rádia.',
			'settings.station.serialPortRequired' => 'Vyberte sériový port',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => 'port ${n} z ${total}',
			'settings.station.serialPortSuggested' => 'odporúčaný',
			'settings.station.serialPortJustNow' => 'Nedávno pripojený',
			'settings.station.serialPortNoDriver' => 'bez ovládača',
			'settings.station.serialDeviceRequest' => 'Pridať USB zariadenie…',
			'settings.station.bleDevice' => 'Zariadenie Bluetooth LE',
			'settings.station.bleDeviceDescription' => 'Sériový most, cez ktorý je pripojené vaše rádio, napríklad LiNK500MP v režime Mode 4 alebo sériový adaptér BLE.',
			'settings.station.bleScan' => 'Vyhľadať zariadenia Bluetooth LE…',
			'settings.station.bleScanNoneFound' => 'Nenašli sa žiadne zariadenia Bluetooth LE. Skontrolujte, či je most zapnutý, v blízkosti a v režime Bluetooth LE (Mode 4 na LiNK500MP).',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'Vyhľadávanie Bluetooth LE sa nepodarilo spustiť: ${reason}',
			'settings.station.bleOff' => 'Bluetooth je vypnutý.',
			'settings.station.bleDenied' => 'Povolenie pre Bluetooth nebolo udelené. Povoľte ho v systémových nastaveniach a skúste to znova.',
			'settings.station.bleUnsupported' => 'Toto zariadenie nemá Bluetooth LE.',
			'settings.station.bleStarting' => 'Bluetooth sa ešte spúšťa. Skúste to o chvíľu znova.',
			'settings.station.bleConnectFailed' => 'Zariadenie Bluetooth LE je nedostupné. Skontrolujte, či je zapnuté, v blízkosti a nie je pripojené k inej aplikácii.',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'Toto zariadenie Bluetooth LE nemá žiadnu sériovú službu, ktorú aplikácia pozná. Nahláste ho prosím aj s jeho službami: ${services}',
			'settings.station.baudRate' => 'Rýchlosť (baud)',
			'settings.station.baudRateDescription' => 'Musí zodpovedať CAT menu rádia. Pri nezhode rádio posiela nezmysly a žiadnu chybu.',
			'settings.station.serialRtsHigh' => 'Držať RTS vo vysokej úrovni',
			'settings.station.serialRtsHighDescription' => 'Iba pre rádio, ktoré pred odpoveďou čaká na RTS, napríklad Yaesu so zapnutým CAT RTS. Pri Digirig, SignaLink a väčšine podomácky vyrobených káblov je RTS signál PTT a jeho držanie vo vysokej úrovni spustí vysielanie.',
			'settings.station.serialDtrHigh' => 'Držať DTR vo vysokej úrovni',
			'settings.station.serialDtrHighDescription' => 'Iba pre CAT rozhranie, ktoré sa napája z DTR, napríklad niektoré káble RS-232 pre FT-817. Pri mnohých kábloch DTR kľúčuje CW alebo PTT a jeho držanie vo vysokej úrovni spustí vysielanie.',
			'settings.station.serialUsbDriver' => 'Ovládač USB čipu',
			'settings.station.serialUsbDriverDescription' => 'Automaticky rozpozná väčšinu adaptérov. Čip vyberte iba pre adaptér, pri ktorom zoznam portov hlási, že nemá ovládač — jeho názov je na obale alebo v zozname USB zariadení.',
			'settings.station.serialUsbDriverAuto' => 'Automaticky',
			'settings.station.civAddress' => 'CI-V adresa rádia',
			'settings.station.civAddressDescription' => 'Hexadecimálne, ako ju zobrazuje CI-V menu rádia. IC-705 sa dodáva s A4.',
			'settings.station.civAddressInvalid' => 'CI-V adresa sú dve hexadecimálne číslice, 01 až FF',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'Slice ${letter} v tejto aplikácii',
			'settings.station.flexSliceOnApp' => ({required Object letter, required Object app}) => 'Slice ${letter} v ${app}',
			'settings.station.flexSliceOnAppAt' => ({required Object letter, required Object app, required Object station}) => 'Slice ${letter} v ${app} na stanici ${station}',
			'settings.station.flexSliceAt' => ({required Object letter, required Object station}) => 'Slice ${letter} na stanici ${station}',
			'settings.station.flexNewSlice' => 'Nový slice',
			'settings.station.flexNewSliceRefused' => 'Rádio neotvorilo nový slice',
			'settings.station.flexCloseSliceRefused' => 'Rádio nezatvorilo slice',
			'settings.station.flexStationRefused' => 'Rádio odmietlo túto aplikáciu ako stanicu',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'Nekľúčované: stále sa skúša zastihnúť stanicu ${station}, ktorá ovláda slice',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'Tu sa nedá počúvať: výstup ${name} nie je pripojený',
			'settings.station.audioProblemOutputOpen' => 'Tu sa nedá počúvať: zvukový výstup sa nepodarilo otvoriť',
			'settings.station.audioProblemRoute' => 'Tu sa nedá počúvať: táto aplikácia nedokázala nasmerovať svoj zvuk',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'Tu sa nedá počúvať: zvuková karta ${name} nie je pripojená',
			'settings.station.audioProblemReceiveCardOpen' => 'Tu sa nedá počúvať: zvukovú kartu rádia sa nepodarilo otvoriť',
			'settings.station.audioProblemDaxChannels' => 'Tu sa nedá počúvať: všetky DAX kanály rádia sú obsadené',
			'settings.station.audioProblemStream' => 'Tu sa nedá počúvať: rádio odmietlo svoj zvukový stream',
			'settings.station.audioProblemStreamUnanswered' => 'Tu sa nedá počúvať: rádio neodpovedalo na žiadosť o zvuk',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'Tu sa nedá hovoriť: mikrofón ${name} nie je pripojený',
			'settings.station.audioProblemMicrophoneOpen' => 'Tu sa nedá hovoriť: mikrofón sa nepodarilo otvoriť',
			'settings.station.audioProblemTalkStream' => 'Tu sa nedá hovoriť: rádio odmietlo stream z mikrofónu',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'Tu sa nedá hovoriť: zvuková karta ${name} nie je pripojená',
			'settings.station.audioProblemTalkCardOpen' => 'Tu sa nedá hovoriť: zvukovú kartu rádia sa nepodarilo otvoriť',
			'settings.station.audioProblemTalkCardRefused' => 'Nemožno vysielať: rádio neprijalo zvuk z počítača',
			'settings.station.audioProblemTalkNotReady' => 'Tu sa zatiaľ nedá hovoriť: rádio ešte neprevzalo stream z mikrofónu',
			'settings.station.audioProblemIpv4' => 'Zvuk nemôže ísť cez tento počítač: pripojte sa k rádiu cez IPv4 adresu',
			'settings.station.audioProblemEngine' => 'Zvuk nemôže ísť cez tento počítač: zvukové jadro tejto aplikácie sa nespustilo',
			'settings.station.flexStationNameComputer' => 'Názov v SmartSDR pre tento počítač',
			'settings.station.flexStationNameDevice' => 'Názov v SmartSDR pre toto zariadenie',
			'settings.station.flexStationNameDescription' => 'Pod týmto názvom SmartSDR a ostatné stanice rádia uvádzajú vlastné slice tejto aplikácie. Ak zostane prázdny, použije sa názov, pod ktorým vystupuje tento systém.',
			'settings.station.flexCloseSlice' => 'Zatvoriť slice',
			'settings.station.flexSliceInvalid' => 'Vyberte jeden zo slice rádia, A až H',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'Slice ${letter} sa na tomto rádiu nepoužíva — vyberte iný slice alebo ho vytvorte v SmartSDR',
			'settings.station.listenToAudio' => 'Počúvať zvuk',
			'settings.station.fullDuplex' => 'Full Duplex',
			'settings.station.fullDuplexOn' => 'Ostatné slice rádia počas vysielania naďalej prijímajú',
			'settings.station.fullDuplexOff' => 'Ostatné slice rádia sú počas vysielania stlmené',
			'settings.station.fullDuplexRefused' => 'Rádio nezmenilo Full Duplex',
			'settings.station.audioMixing' => 'Mixovanie zvuku',
			'settings.station.audioVolume' => 'Hlasitosť',
			'settings.station.audioOutput' => 'Výstup',
			'settings.station.audioOutputDefault' => 'Predvolený výstup systému',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name} (zariadenia sa nepodarilo vypísať)',
			'settings.station.audioOnThisComputer' => 'Na tomto počítači',
			'settings.station.audioOnThisDevice' => 'Na tomto zariadení',
			'settings.station.audioOnTheRadio' => 'Na rádiu',
			'settings.station.audioThroughCard' => ({required Object name}) => 'Cez ${name}',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}: ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'Ľ',
			'settings.station.audioBalanceRightShort' => 'P',
			'settings.station.audioBalanceOf' => ({required Object name}) => 'Vyváženie ${name}',
			'settings.station.audioBalanceCentered' => 'V strede',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '${percent}% vľavo',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '${percent}% vpravo',
			'settings.station.audioMute' => ({required Object name}) => 'Stlmiť ${name}',
			'settings.station.audioUnmute' => ({required Object name}) => 'Zrušiť stlmenie ${name}',
			'settings.station.audioMixAllMuted' => 'Stlmené',
			'settings.station.audioMixMuted' => ({required Object names}) => 'Stlmené: ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name} (nepripojené)',
			'settings.station.receiveAudioDelay' => 'Max. vyrovnávacia pamäť prijímaného zvuku',
			'settings.station.receiveAudioDelayDescription' => 'O koľko môže zvuk zaostávať za rádiom, aby prekonal vyťaženú sieť. Kratšia je okamžitejšia, ale zvuk častejšie vypadáva, najmä cez Wi-Fi.',
			'settings.station.receiveAudioDelay40' => 'Krátka, do 40 ms (káblová sieť)',
			'settings.station.receiveAudioDelay100' => 'Stredná, do 100 ms',
			'settings.station.receiveAudioDelay250' => 'Dlhá, do 250 ms (Wi-Fi)',
			'settings.station.receiveAudioDelay500' => 'Najdlhšia, do 500 ms',
			'settings.station.microphone' => 'Mikrofón',
			'settings.station.microphoneDefault' => 'Predvolený vstup systému',
			'settings.station.channelNotInUse' => 'nepoužíva sa',
			'settings.station.channelHeldByUnknown' => 'používa ho iný program',
			'settings.station.flexNoSlices' => 'Toto rádio nehlási žiadne slice — skontrolujte, či beží SmartSDR a či sa tento klient môže prihlásiť na odber',
			'settings.station.spectrumUnsupported' => 'Toto rádio cez CAT neposiela spektrum',
			'settings.station.spectrumRequiresBaud' => 'Vyžaduje CAT s rýchlosťou 115200 bps',
			'settings.station.spectrumNoRadio' => 'Nie je pripojené žiadne rádio',
			'settings.station.spectrumWaiting' => 'Čaká sa na spektrum rádia…',
			'settings.station.spectrumUnavailable' => 'Zobrazenie spektra nie je k dispozícii',
			'settings.station.spectrumScopeUnavailable' => 'Toto SDR nie je k dispozícii',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'Toto SDR sleduje ${radio}',
			'settings.station.spectrumFlexNoSlice' => 'Flex nemá voľný slice na zobrazenie pásma tohto rádia',
			'settings.station.spectrumFlexNotConnected' => 'Flex nie je pripojený',
			'settings.station.spectrumFlexRefused' => 'Flex neotvoril slice na zobrazenie pásma tohto rádia',
			'settings.station.spectrumFlexSliceDisconnected' => 'Jeden zo slice na Flexe je odpojený',
			'settings.station.spectrumFlexOwnSlice' => 'Toto rádio je jedným z vlastných slice Flexu a má vlastný scope',
			'settings.station.spectrumNoDaxChannel' => 'Všetky DAX IQ kanály na tomto rádiu sú obsadené',
			'settings.station.spectrumNoPanadapter' => 'Tento slice nemá na rádiu panadaptér',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => 'Rádio odmietlo DAX IQ stream (chyba ${code})',
			'settings.station.spectrumNoUdp' => 'Údaje spektra z rádia sa nedostanú k tomuto zariadeniu',
			'settings.station.spectrumTciNoIq' => 'Z TCI servera neprichádzajú žiadne IQ údaje. Thetis ich posiela od verzie 2.10.3.13.',
			'settings.station.spectrumK4Unavailable' => 'Nedá sa prijímať spektrum K4 cez LAN. Skúša sa znova…',
			'settings.station.spectrumK4RemoteUnavailable' => 'Nedá sa prijímať vzdialené spektrum K4',
			'settings.station.spectrumScopeRefused' => 'Rádio odmietlo príkazy pre scope',
			'settings.station.spectrumOutOfRange' => 'Scope rádia je nastavený mimo rozsahu, ktorý dokáže zobraziť',
			'settings.station.spectrumBandUnsupported' => 'Scope rádia sa na tomto pásme nedá zobraziť',
			'settings.station.spectrumCropped' => ({required Object why}) => 'Orezané zo širšieho rozmietania. ${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => 'Už beží ${max} užších rozmietaní tohto rádia',
			'settings.station.spectrumNoSweepToSpare' => 'Rádio nemá voľné žiadne ďalšie rozmietanie',
			'settings.station.spectrumSweepFailed' => 'Toto užšie rozmietanie prestalo fungovať',
			'settings.station.civScopeAdjust' => 'Automaticky upravovať scope',
			'settings.station.civScopeAdjustApp' => 'Nechať túto aplikáciu upravovať scope',
			'settings.station.civScopeAdjustRadio' => 'Použiť nastavenia scope rádia bez zmeny',
			'settings.station.spectrumSdrNoRadio' => 'Čaká sa na frekvenciu prepojeného rádia…',
			'settings.station.spectrumSdrNotConnected' => 'SDR nie je pripojené',
			'settings.station.spectrumSdrNoIf' => 'Nastavte medzifrekvenciu rádia v nastaveniach tohto SDR',
			'settings.station.spectrumSdrUnreachable' => 'SDR sa nedokáže naladiť tam, kde je rádio, alebo ho iný program naladil inde',
			'settings.station.spectrumSdrServerClosed' => 'Pripojenie k SDR serveru sa ukončilo. Server môže byť obsadený, nemusí mať pripojený prijímač alebo je nedostupný',
			'settings.station.sdrTuning' => 'Anténny vstup',
			'settings.station.sdrTuningDescription' => 'Odkiaľ prichádza signál prijímača. Na vlastnej anténe sa sám ladí podľa rádia; na výstupe medzifrekvencie rádia zostáva na medzifrekvencii.',
			'settings.station.sdrTuningIndependent' => 'Vlastná anténa',
			'settings.station.sdrTuningIfTap' => 'Výstup medzifrekvencie rádia',
			'settings.station.sdrIfHz' => 'Medzifrekvencia (Hz)',
			'settings.station.sdrIfHzDescription' => 'Iba pre výstup medzifrekvencie: frekvencia na medzifrekvencii, ktorá zodpovedá frekvencii naladenej na rádiu, napríklad 68330000 pri FT-817.',
			'settings.station.sdrIfInverted' => 'Medzifrekvencia je invertovaná',
			'settings.station.sdrGainDb' => 'Zisk (dB)',
			'settings.station.sdrGainDbDescription' => 'Nechajte prázdne pre automatický zisk prijímača.',
			'settings.station.sdrOffsetHz' => 'Frekvenčný posun (Hz)',
			'settings.station.sdrOffsetHzDescription' => 'Pripočíta sa ku každej frekvencii odosielanej do prijímača, pre upconverter: 125000000 pre Ham It Up.',
			'settings.station.sdrPpm' => 'Korekcia frekvencie (ppm)',
			'settings.station.rtlDirectSampling' => 'Priame vzorkovanie',
			'settings.station.rtlDirectSamplingDescription' => 'Pre KV na RTL-SDR V3 bez upconvertera. RTL-SDR V4 dosiahne KV aj bez neho.',
			'settings.station.rtlDirectSamplingOff' => 'Vypnuté',
			'settings.station.rtlDirectSamplingI' => 'Vetva I',
			'settings.station.rtlDirectSamplingQ' => 'Vetva Q',
			'settings.station.rtlTcpNotAServer' => 'Toto nie je server rtl_tcp',
			'settings.station.rtlTcpNotes' => 'Toto sa pripája k **serveru rtl_tcp, ktorý si spustíte sami** na počítači, do ktorého je zapojený dongle.\n\n- **Spustite ho** príkazom `rtl_tcp -a 0.0.0.0`, aby sa k nemu dostali aj iné počítače; na tom istom počítači stačí samotné `rtl_tcp`.\n- **Port** je 1234, pokiaľ ste ho nespustili s `-p`.\n- **Jeden program naraz:** rtl_tcp obsluhuje jediného klienta. Aplikácia je pripojená iba vtedy, keď je zobrazené spektrum, a pár sekúnd po jeho zatvorení sa odpojí.\n- **Na Androide** rovnaký server na telefóne spúšťa aplikácia *SDR driver*.',
			'settings.station.rspTcpNotes' => 'Toto sa pripája k **serveru rsp_tcp, ktorý si spustíte sami** na počítači, do ktorého je zapojený RSP a kde je nainštalované API od SDRplay.\n\n- **Spustite ho** príkazom `rsp_tcp -a 0.0.0.0`.\n- **Port** je 1234, pokiaľ ste ho nespustili s `-p`.\n- **Jeden program naraz:** server prijme jediného klienta. Aplikácia je pripojená iba vtedy, keď je zobrazené spektrum.',
			'settings.station.spyServerNoDevice' => 'SpyServer nemá pripojený žiadny prijímač',
			'settings.station.spyServerNotAServer' => 'Toto nie je SpyServer alebo nie je vo verzii, s ktorou táto aplikácia dokáže komunikovať',
			'settings.station.spyServerGarbled' => 'Dátový tok zo SpyServera sa nepodarilo prečítať',
			'settings.station.spyServerNoSpectrum' => 'SpyServer neposiela spektrum',
			'settings.station.spyServerGain' => 'Stupeň zisku',
			'settings.station.spyServerGainDescription' => 'Od 0 po najvyšší stupeň prijímača. Nechajte prázdne, ak chcete ponechať zisk nastavený na serveri. Zmeniť ho môže iba prvý program pripojený k serveru.',
			'settings.station.sdrUsbSerial' => 'Sériové číslo',
			'settings.station.sdrUsbSerialDescription' => 'Ktorý prijímač, ak je ich pripojených viac. Nechajte prázdne, ak chcete použiť prvý nájdený.',
			'settings.station.sdrUsbGain' => 'Stupeň zisku',
			'settings.station.sdrUsbGainDescription' => 'Od 0 do 21. Nechajte prázdne pre automatický zisk prijímača.',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => 'Prijímač sa nepodarilo otvoriť: ${why}',
			'settings.station.sdrUsbUnavailable' => 'Tento build aplikácie nedokáže používať prijímače cez USB',
			'settings.station.sdrUsbSdrplayMissing' => 'API od SDRplay nie je nainštalované. Nainštalujte softvér SDRplay pre tento počítač a potom to skúste znova',
			'settings.station.sdrUsbSdrplayOnMac' => 'Na Macu sa prijímač SDRplay pripája cez rsp_tcp: pridajte ho ako SDRplay v sieti',
			'settings.station.sdrUsbLost' => 'Prijímač sa zastavil. Je stále pripojený?',
			'settings.station.sdrUsbNotes' => 'Toto otvorí prijímač cez USB tohto počítača, bez ďalšieho spusteného softvéru.\n\n- **Naraz ho môže používať iba jeden program.** Najskôr zatvorte SDR#, SDR++ alebo SpyServer.\n- **Vo Windows**, ak sa prijímač nenájde, potrebuje ovládač WinUSB: nainštalujte ho pomocou programu Zadig alebo inštalátora ovládačov, ktorý je súčasťou SDR#.\n- **V Linuxe** prijímač potrebuje pravidlo udev, aby sa dal otvoriť bez roota, napríklad v `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` pre Airspy R2 alebo Mini a `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` pre Airspy HF+. Potom ho odpojte a znova pripojte.',
			'settings.station.sdrUsbSdrplayNotes' => 'Toto otvorí prijímač SDRplay cez **API od SDRplay**, ktoré je súčasťou vlastného softvéru SDRplay pre Windows a Linux: ten najskôr nainštalujte.\n\n- **Naraz ho môže používať iba jeden program.** Najskôr zatvorte SDRuno, SDRconnect alebo SDR++.\n- **Na Macu** pripojte prijímač namiesto toho cez `rsp_tcp` a pridajte ho ako SDRplay v sieti.\n- RSPduo sa používa ako jeden prijímač, na svojom prvom tuneri.',
			'settings.station.spyServerNotes' => 'Toto sa pripája k **SpyServeru od Airspy**, spustenému na počítači, do ktorého je zapojený prijímač, alebo k verejnému serveru.\n\n- **Port** je 5555, pokiaľ `spyserver.config` servera neurčuje inak.\n- **Spektrum počíta server** a posiela niekoľko desiatok kilobajtov za sekundu, takže to funguje aj cez internet.\n- **Preladiť prijímač môže iba prvý pripojený program.** Kým je pripojený iný, zobrazenie ukazuje iba to, na čo je prijímač už naladený.\n- **Ak sa pripojí a hneď sa odpojí,** server je plný alebo nemá pripojený prijímač.',
			'settings.station.n3fjpNoRig' => 'N3FJP nemá nastavené rozhranie rádia, takže toto sleduje to, čo sa zadá do N3FJP, nie rádio',
			'settings.station.winkeyerKeyPort' => 'Výstup kľúčovania',
			'settings.station.winkeyerKeyPortDescription' => 'Do ktorého z dvoch výstupných konektorov kľúčovača je pripojené vaše rádio.',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'Port ${n}',
			'settings.station.winkeyerPtt' => 'Použiť PTT kľúčovača',
			'settings.station.winkeyerPttDescription' => 'Kľúčovať linku PTT na tom istom konektore, pre koncový stupeň alebo rádio, ktoré to potrebuje. Nechajte vypnuté pre rádio kľúčované cez konektor kľúča.',
			'settings.station.winkeyerNoAnswer' => 'Na tomto porte neodpovedal žiadny WinKeyer',
			'settings.station.winkeyerStoppedAnswering' => 'WinKeyer počas vysielania prestal odpovedať; správa bola zahodená',
			'settings.station.icomControlPort' => 'Riadiaci port (UDP)',
			'settings.station.icomControlPortDescription' => 'Control Port (UDP) rádia — 50001, pokiaľ nebol zmenený v jeho sieťových nastaveniach alebo presmerovaný na iný.',
			'settings.station.icomSerialPort' => 'Sériový port (UDP)',
			'settings.station.icomSerialPortDescription' => 'Serial Port (UDP) rádia — 50002, pokiaľ nebol zmenený v jeho sieťových nastaveniach alebo presmerovaný na iný.',
			'settings.station.icomPortsDiffer' => 'Riadiaci a sériový port musia byť rôzne',
			'settings.station.radioUser' => 'Používateľské meno rádia',
			'settings.station.radioPass' => 'Heslo rádia',
			'settings.station.radioLoginDescription' => 'Prihlasovacie údaje z menu rádia Network → Remote, nie vaše heslo k WiFi.',
			'settings.station.radioUserRequired' => 'Používateľské meno pre diaľkové ovládanie rádia je povinné',
			'settings.station.connectFailedBridgeClosed' => 'Most okamžite ukončil pripojenie. Port rádia môže na stanici držať iný program: logovací program, WSJT-X alebo rigctld.',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'Most okamžite ukončil pripojenie s hlásením „${said}“.',
			'settings.station.connectFailedBusy' => 'Zariadenie sa používa',
			'settings.station.connectFailedDenied' => 'Prístup zamietnutý',
			'settings.station.connectFailedDevice' => 'Zariadenie sa nenašlo',
			'settings.station.connectFailedUnsupported' => 'Čip tohto USB adaptéra nerozpoznáva žiadny ovládač. Ak viete, o aký čip ide, vyberte ho v Pokročilých nastaveniach v položke Ovládač USB čipu.',
			'settings.station.connectFailedLines' => 'RTS/DTR sa nepodarilo udržať podľa nastavenia, preto bol port zatvorený. Iný program mohol nechať zapnuté hardvérové riadenie toku — odpojte a znova pripojte kábel.',
			'settings.station.connectFailedNetwork' => 'Nemožno nájsť rádio v sieti. Skontrolujte jeho adresu a to, či je zapnuté a dostupné.',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'Port ${port} na tomto zariadení sa už používa. Zatvorte všetko ostatné, čo na ňom počúva, alebo port zmeňte.',
			'settings.station.connectFailedListen' => ({required Object port}) => 'Nepodarilo sa počúvať na porte ${port}. Vyberte port od 1024 do 65535.',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => 'Nepodarilo sa počúvať na porte ${port}: ${detail}',
			'settings.station.gpsdNoDevice' => 'gpsd nemá GPS prijímač',
			'settings.station.gpsdSaid' => ({required Object message}) => 'gpsd odmietol: ${message}',
			'settings.station.gpsWaiting' => 'Čakanie na údaje NMEA',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'Port ${port} na tomto zariadení sa už používa a odpovede prichádzajú práve naň. Zatvorte všetko ostatné, čo na ňom počúva — vrátane iného uzla PstRotator — alebo port zmeňte.',
			'settings.station.connectFailedTimeout' => 'Rádio neodpovedalo včas. Skontrolujte, či je zapnuté a dostupné.',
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
			'settings.station.models.yaesuGeneric' => 'Yaesu - všeobecné',
			'settings.station.models.icomGeneric' => 'Icom - všeobecné',
			'settings.station.models.kenwoodGeneric' => 'Kenwood - všeobecné',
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
			'settings.station.models.elecraftGeneric' => 'Elecraft - všeobecné',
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
			'settings.station.models.rigctld' => 'Rádio ovládané cez rigctld',
			'settings.station.models.rigctldNodeName' => 'Moje rádio (cez rigctld)',
			'settings.station.models.flrig' => 'Rádio ovládané cez flrig',
			'settings.station.models.flrigNodeName' => 'Moje rádio (cez flrig)',
			'settings.station.models.hrd' => 'Rádio ovládané cez Ham Radio Deluxe®',
			'settings.station.models.hrdNodeName' => 'Moje rádio (cez HRD)',
			'settings.station.models.n3fjp' => 'Rádio ovládané cez N3FJP',
			'settings.station.models.n3fjpNodeName' => 'Moje rádio (cez N3FJP)',
			'settings.station.models.commander' => 'Rádio ovládané cez DXLab Commander',
			'settings.station.models.commanderNodeName' => 'Moje rádio (cez Commander)',
			'settings.station.models.antenna' => 'Anténa',
			'settings.station.models.key' => 'Telegrafný kľúč',
			'settings.station.models.midiController' => 'MIDI kontrolér',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'GPS prijímač',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'Simulované rádio',
			'settings.station.models.placeholderRadioNodeName' => 'Simulované rádio',
			'settings.station.models.simulatedRotator' => 'Simulovaný rotátor',
			'settings.station.models.simulatedSwitch' => 'Simulovaný anténny prepínač',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Sierra Radio CX-1 Coax Switch',
			'settings.station.models.gs232a' => 'Rozhranie rotátora Yaesu GS-232A',
			'settings.station.models.pstRotator' => 'PstRotator (ovládanie cez UDP)',
			'settings.station.models.buddihex' => 'Stožiarový rotátor BuddiHex (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Server Green Heron Everyware',
			'settings.station.models.everywareRotor' => 'Rotátor Green Heron Everyware',
			'settings.station.models.everywareSwitch' => 'Prepínač Green Heron Everyware',
			'settings.station.models.everywareDirectional' => 'Smerový prepínač Green Heron Everyware',
			'settings.station.models.otrsp' => 'SO2R prepínač (OTRSP)',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer (ľubovoľný prijímač)',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'Sieť/WiFi',
			'settings.station.transports.networkListen' => 'Sieť/WiFi (prichádzajúce)',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'Zabezpečená sieť/WiFi',
			'settings.station.transports.usbSerial' => 'Sériový cez USB',
			'settings.station.transports.wifi' => 'Sieť/WiFi',
			'settings.station.transports.bluetoothSerial' => 'Sériový cez Bluetooth',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'Sériový cez TCP',
			'settings.station.transports.placeholder' => 'Zástupné',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'Cez jeho server Everyware',
			'settings.station.troubleshootingTitle' => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu',
			'settings.station.ft891Troubleshooting' => 'Rádio prijíma príkazy, ale neodpovedá. Takmer vždy ide o jedno z nasledujúcich:\n\n- **CAT RTS na rádiu vypnuté alebo zapnuté Držať RTS vo vysokej úrovni.** So zapnutým **CAT RTS** (menu FT-891 **05-08**) rádio mlčí, kým je RTS v nízkej úrovni — pri otvorení portu môže raz odpovedať, potom už nič. Výber vlastného USB portu rádia zapne **Držať RTS vo vysokej úrovni** v časti Pokročilé nastavenia. Pri Digirigu, SignaLinku a väčšine podomácky vyrobených káblov je RTS linka PTT a jej držanie vo vysokej úrovni kľúčuje váš vysielač: radšej vypnite CAT RTS na rádiu.\n- **Rýchlosť musí zodpovedať** nastaveniu CAT RATE rádia (menu **05-06**). Pri nezhode rádio vracia nezmysly alebo nič a nikdy nehlási chybu.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho nechávajú otvorený.',
			'settings.station.yaesuBinaryTroubleshootingTitle' => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu',
			'settings.station.yaesuBinaryTroubleshooting' => 'Toto rádio používa starší päťbajtový CAT od Yaesu a keď niečo nie je v poriadku, vôbec neodpovedá. Takmer vždy ide o jedno z nasledujúcich:\n\n- **Kábel musí prevádzať úrovne.** Konektor CAT vzadu nie je RS-232 ani USB; potrebuje CT-62 alebo rovnocenný adaptér. Obyčajný audio alebo dátový kábel pre CAT nefunguje.\n- **Rýchlosť musí zodpovedať** menu CAT RATE rádia (**#14** na FT-817, **#19** na FT-857 alebo FT-897). Pri nezhode rádio nič nevracia a nikdy nehlási chybu.\n- **Nikdy nedovoľte, aby niečo zdvihlo RTS alebo DTR na tomto porte.** Na väčšine káblov pre tieto rádiá sú tieto linky PTT a kľúčovanie. Výnimkou je staršie rozhranie napájané z DTR: preň zapnite **Držať DTR vo vysokej úrovni** v časti Pokročilé nastavenia.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho nechávajú otvorený.\n\nTento ovládač bol napísaný podľa zverejnenej tabuľky CAT od Yaesu a so žiadnym z týchto rádií ešte nebol vyskúšaný. Ak funguje len napoly, oplatí sa to nahlásiť.',
			'settings.station.tenTecTroubleshootingTitle' => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu',
			'settings.station.tenTecEagleTroubleshooting' => '- **Konektor USB-B vzadu je linka CAT.** Rádio sa zobrazí ako sériový USB port; vo Windows potrebuje ovládač Ten-Tec USB to UART, ktorý sa v Správcovi zariadení zobrazuje ako „USB to UART (COMx)“.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho nechávajú otvorený, a rovnako aj aktualizátor firmvéru od Ten-Tec.\n- **Nastavenie šírky filtra z aplikácie vyradí gombík BW**, kým sa rádio nevypne a znova nezapne. Tak rádio funguje.\n\nTento ovládač bol napísaný podľa programátorskej referenčnej príručky Ten-Tec. Ak funguje len napoly, oplatí sa to nahlásiť, spolu s verziou firmvéru z menu rádia.',
			'settings.station.tenTecOrionTroubleshooting' => '- **Použite priamy sériový kábel DB-9** do portu SERIAL DATA, nie null-modemový.\n- **Táto položka drží RTS vo vysokej úrovni**, pretože Orion používa RTS a CTS na handshake. Na rozhraní, ktoré kľúčuje PTT cez RTS, napríklad Digirig, vypnite Držať RTS vo vysokej úrovni v časti Pokročilé nastavenia, inak rádio začne vysielať hneď po pripojení aplikácie.\n- **CW z aplikácie vyžaduje zapnutý interný kľúčovač rádia.** Keď je vypnutý, rádio ignoruje, čo aplikácia posiela.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho nechávajú otvorený.\n\nTento ovládač bol napísaný podľa programátorskej referenčnej príručky Ten-Tec a s Orionom ešte nebol vyskúšaný. Ak funguje len napoly, oplatí sa to nahlásiť, spolu s verziou firmvéru z menu rádia.',
			'settings.station.tenTecNoCw' => 'Firmvér tohto rádia neprijíma CW z aplikácie. Ten-Tec to pridal vo firmvéri Orion 1.366.',
			'settings.station.tenTecKeyerOff' => 'Interný kľúčovač rádia je vypnutý, preto rádio ignoruje CW odosielané z aplikácie. Zapnite kľúčovač v menu rádia.',
			'settings.station.guohetecTroubleshootingTitle' => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu',
			'settings.station.guohetecTroubleshooting' => 'Q900 má dva protokoly CAT a táto položka používa jeho natívny protokol namiesto napodobeniny FT-817. Vyberte tu **Guohetec Q900**, nie FT-817 — napodobenina podporuje menej príkazov a rádio neoznamuje, ktorý protokol práve používa.\n\n- **Kábel USB-C je linka CAT** a pripája aj zvukovú kartu. Rýchlosť na ňom nezáleží; port ignoruje, na čo je nastavená.\n- **Nikdy nedovoľte, aby niečo zdvihlo RTS alebo DTR na tomto porte.** Na sériovom kábli sú tieto linky PTT a kľúčovanie.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho nechávajú otvorený.\n- **Rádio druhej generácie sa správa inak** ako rádio prvej generácie. Dlho stlačte Menu, potom About: HW 2.0 je druhá generácia.\n\nTento ovládač bol napísaný podľa zverejneného protokolu výrobcu a so žiadnym z týchto rádií ešte nebol vyskúšaný. Ak funguje len napoly, oplatí sa to nahlásiť.',
			'settings.station.thetisTroubleshootingTitle' => 'Ak sa rádio nepripojí alebo sa pripojí, ale nesleduje zmeny',
			'settings.station.thetisTroubleshooting' => 'Toto sa pripája k programu **Thetis**, ktorý ovláda rádio, nie priamo k rádiu: ANAN nemá vlastný CAT.\n\n- **CAT server programu Thetis musí bežať.** V programe Thetis v Setup → Serial/Network/Midi CAT → Network zaškrtnite **Server Running**. Nejde o TCI server, to je niečo iné.\n- **Port** je 13013, pokiaľ ste ho tam nezmenili.\n- **Pri pripojení z iného počítača** musí server programu Thetis počúvať na sieťovej adrese počítača namiesto 127.0.0.1 a firewall počítača musí port prepustiť.\n- **Menovitý výkon** je výkon pri plnom vybudení: 100 W pri väčšine ANAN, 200 W pri 8000DLE, 10 W pri 10E. Aplikácia nastavuje výkon ako jeho podiel.\n- **CW správy sa vysielajú cez kľúčovač CWX programu Thetis.** Ak sa niektorá neodošle, otvorte v programe Thetis okno CWX a skúste to znova.\n\nTáto položka bola napísaná podľa zverejnenej CAT referencie programu Thetis a s rádiom ešte nebola vyskúšaná. Ak funguje len napoly, oplatí sa to nahlásiť.',
			'settings.station.tciTroubleshootingTitle' => 'Ak sa rádio nepripojí alebo sa pripojí, ale nesleduje zmeny',
			'settings.station.thetisTciTroubleshooting' => 'Toto sa pripája k programu **Thetis**, ktorý ovláda rádio, cez **TCI**, nie priamo k rádiu: ANAN nemá vlastný CAT. **TCI server** programu Thetis musí bežať; nastavuje sa v Setup programu Thetis, oddelene od jeho TCP/IP CAT servera. Scope pásma vyžaduje Thetis 2.10.3.13 alebo novší.',
			'settings.station.expertSdrTciTroubleshooting' => 'Toto sa pripája k programu **ExpertSDR3**, ktorý ovláda rádio, cez **TCI**. **TCI server** programu ExpertSDR3 musí byť zapnutý v jeho nastaveniach.',
			'settings.station.tciTroubleshooting' => '- **Port** je 50001, pokiaľ ste ho tam nezmenili. ExpertSDR2 používal 40001.\n- **Pri pripojení z iného počítača** musí server počúvať na sieťovej adrese počítača namiesto 127.0.0.1 a firewall počítača musí port prepustiť.\n- **Menovitý výkon** je výkon pri plnom vybudení. Aplikácia nastavuje výkon ako jeho podiel.\n\nTáto položka bola napísaná podľa špecifikácie TCI a s rádiom ešte nebola vyskúšaná. Ak funguje len napoly, oplatí sa to nahlásiť.',
			'settings.station.yaesuTroubleshootingTitle' => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu',
			'settings.station.yaesuTroubleshooting' => 'Rádio prijíma príkazy, ale neodpovedá. Takmer vždy ide o jedno z tohto:\n\n- **CAT RTS musí byť na rádiu nastavené na OFF.** Keď je zapnuté, rádio čaká na riadiaci signál (handshake), ktorý aplikácia drží v nízkej úrovni. Na Digirigu, SignaLinku a väčšine podomácky vyrobených káblov je ten istý signál PTT, takže jeho zdvihnutie by zakľúčovalo váš vysielač. Na vlastnom USB porte rádia je alternatívou **Držať RTS vo vysokej úrovni** v časti Pokročilé nastavenia. Kde sa toto nastavenie na rádiu nachádza, závisí od modelu (na FT-891 menu **05-08**).\n- **Rýchlosť musí zodpovedať** menu CAT RATE rádia. Pri nezhode rádio posiela nezmysly alebo nič, ale nikdy chybu.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.\n- **Módy sa riadia tabuľkou FT-891.** Väčšina rádií Yaesu jej zodpovedá, ale rádio, ktoré čísluje módy inak, pri nich zobrazí a nastaví nesprávny mód. Frekvencie sa to netýka.',
			'settings.station.ftdx3000Troubleshooting' => '**Menu 037 CAT SELECT musí byť USB** pre CAT cez USB port rádia; pri nastavení RS232C je CAT na konektore na zadnom paneli.\n\nTáto položka bola napísaná podľa zverejnenej CAT dokumentácie a na FTDX3000 zatiaľ nebola vyskúšaná. Ak funguje len napoly, oplatí sa to nahlásiť.',
			'settings.station.yaesuRs232Troubleshooting' => 'Rádio prijíma príkazy, ale neodpovedá. Takmer vždy ide o jedno z tohto:\n\n- **CAT konektor je RS-232.** Potrebuje prevodník USB na sériový port a priamy kábel DB-9 — null-modem kábel prehadzuje vodiče a rádio nedostane vôbec nič.\n- **CAT RTS musí byť na rádiu nastavené na OFF.** Keď je zapnuté, rádio čaká na riadiaci signál (handshake), ktorý aplikácia drží v nízkej úrovni, pokiaľ nie je v časti Pokročilé nastavenia zapnuté **Držať RTS vo vysokej úrovni**.\n- **Rýchlosť musí zodpovedať** menu CAT RATE rádia. Pri nezhode rádio posiela nezmysly alebo nič, ale nikdy chybu.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.\n\nTáto položka bola napísaná podľa zverejnenej CAT dokumentácie a na žiadnom z týchto rádií zatiaľ nebola vyskúšaná. Ak funguje len napoly, oplatí sa to nahlásiť.',
			'settings.station.yaesuUsbTroubleshooting' => 'Rádio prijíma príkazy, ale neodpovedá. Takmer vždy ide o jedno z tohto:\n\n- **Použite prvý z dvoch USB portov rádia.** CAT je zvyčajne na prvom (vo Windows port COM **Enhanced**); druhý (**Standard**) slúži na PTT a kľúčovanie. Výber portu ukazuje na prvý všade, kde ich dokáže rozlíšiť.\n- **CAT RTS na rádiu vypnuté, alebo zapnuté Držať RTS vo vysokej úrovni.** So zapnutým menu **CAT RTS** rádio mlčí, kým je RTS v nízkej úrovni — pri otvorení portu môže raz odpovedať, potom už nič. Výberom vlastného USB portu rádia sa v časti Pokročilé nastavenia zapne **Držať RTS vo vysokej úrovni**. Na Digirigu, SignaLinku a väčšine podomácky vyrobených káblov je RTS signál PTT a jeho držanie vo vysokej úrovni zakľúčuje váš vysielač: vtedy radšej vypnite CAT RTS na rádiu.\n- **Rýchlosť musí zodpovedať** menu CAT RATE rádia. Pri nezhode rádio posiela nezmysly alebo nič, ale nikdy chybu.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.',
			'settings.station.k4SerialNotes' => 'Pripojte zadný konektor USB-B (PC) na K4. Pre CAT funguje USB-PC1 aj USB-PC2; vyberte nepoužívaný port a na rádiu mu nastavte zodpovedajúce Serial USB-PCn: Baud Rate. Táto aplikácia predvyplní 38400; v prípade potreby to zmeňte. Iná aplikácia musí používať druhý port alebo Ethernet.\n\nToto pripojenie ovláda rádio a jeho kľúčovače; zvuk do tejto aplikácie neposiela.',
			'settings.station.k4TcpNotes' => 'Pripojte ethernetový konektor K4 do lokálnej siete. Zadajte jeho názov hostiteľa alebo IP adresu a CAT port 9200. Keď je zobrazený panadaptér alebo vodopád, táto aplikácia používa toho istého hostiteľa na pevnom porte 9201; zmena CAT portu port spektra nemení.\n\nSpektrum zobrazuje hlavný prijímač. Jeho ovládanie priblíženia, referenčnej úrovne a rýchlosti ovplyvňuje iba zobrazenie v tejto aplikácii. Streamovanie zvuku nie je podporované.',
			'settings.station.k4PowerTimeout' => 'Výkon K4 sa nezmenil, pretože rádio nepotvrdilo svoj výstupný rozsah. Skúste to znova.',
			'settings.station.k4RemoteNotes' => 'Zapnite na K4 vzdialený prístup a zadajte jeho sieťové heslo. Main a Sub zdieľajú jedno šifrované pripojenie pre ovládanie rádia aj spektrum. Predvolený port je 9204; pri vzdialenom pripojení zadajte svoj presmerovaný port.\n\nPrehrávanie zvuku a streamovanie mikrofónu nie sú podporované.',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'Prijímač Sub na K4 je vypnutý',
			'settings.station.k4RemotePasswordRequired' => 'Na zabezpečené pripojenie zadajte sieťové heslo K4.',
			'settings.station.k4RemoteHandshakeFailed' => 'K4 nedokázal vytvoriť zabezpečené pripojenie. Skontrolujte jeho sieťové heslo a nastavenia vzdialeného prístupu.',
			'settings.station.k4RemoteUnreachable' => 'Zabezpečené pripojenie K4 je nedostupné. Skontrolujte jeho adresu, port a nastavenia vzdialeného prístupu.',
			'settings.station.k4PowerRange' => 'Výkon K4 musí byť 0,1–110 W, alebo 0,0001–0,01 W, keď je aktívny miliwattový výstup pre transvertor.',
			'settings.station.k3CwVoxOff' => 'VOX je pre CW vypnutý, takže rádio dáva iba príposluch. Ak chcete vysielať do éteru, krátko stlačte na rádiu VOX.',
			'settings.station.elecraftTroubleshootingTitle' => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu',
			'settings.station.elecraftTroubleshooting' => 'Rádiá Elecraft používajú Kenwood CAT a KX2 aj KX3 boli takto vyskúšané — VFO oboma smermi, prepínanie módov aj dolaďovanie CW na nulový záznej fungujú.\n\nAk rádio neodpovedá, takmer vždy ide o jedno z tohto:\n\n- **Rýchlosť musí zodpovedať** hodnote nastavenej v menu rádia pod **RS232**. Z výroby je to 38400. Pri nezhode rádio posiela nezmysly alebo nič, ale nikdy chybu.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.\n\n**Ak je frekvencia správna, ale mód nie**, dajte nám vedieť. Položky KX2 a KX3 čítajú mód z pozície v stavovej odpovedi rádia, ktorú sme určili podľa rádií, ktoré sme mali k dispozícii, a firmvér, ktorý ho má inde, odhalí iba vaše hlásenie.\n\nO K3 zatiaľ nemáme žiadne hlásenie, preto ak ho používate, dajte nám prosím vedieť, ako to dopadlo. K4 má vlastnú položku.',
			'settings.station.lab599TroubleshootingTitle' => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu',
			'settings.station.lab599Troubleshooting' => 'Rad TX-500 používa Kenwood CAT. Frekvencia a mód boli vyskúšané cez LiNK500MP; výkon a merače sú napísané podľa CAT referencie od Lab599, preto nám prosím dajte vedieť, ako to dopadlo, nech už to funguje alebo nie.\n\n- **Rýchlosť musí zodpovedať** CAT nastaveniu rádia, teda 9600, ak ste ho nezmenili. Pri nezhode rádio posiela nezmysly alebo nič, ale nikdy chybu.\n- **Vyberte CAT protokol na rádiu.** TS-2000 pokrýva frekvenciu, mód a výkon. LAB599 navyše aplikácii umožní prepnúť rádio na DIG, vidieť, že vysiela v DIG, a čítať jeho napájacie napätie.\n- **Cez LiNK500MP** stlačte a asi tri sekundy podržte gombík VFO, čím odovzdáte CAT ovládanie rozhraniu.\n- **Nastavte režim LiNK500MP podľa pripojenia**: Mode 3 pre Bluetooth, Mode 4 pre Bluetooth LE. V inom režime ho vyhľadávanie Bluetooth LE nenájde.\n- **Cez Bluetooth** sa LiNK500MP spáruje ako dva sériové porty a CAT ide iba cez jeden. Ak rádio mlčí, vyberte ten druhý.',
			'settings.station.lab599TroubleshootingIos' => 'Rad TX-500 používa Kenwood CAT. Frekvencia a mód boli vyskúšané cez LiNK500MP; výkon a merače sú napísané podľa CAT referencie od Lab599, preto nám prosím dajte vedieť, ako to dopadlo, nech už to funguje alebo nie.\n\n- **Nastavte LiNK500MP na Mode 4**, jeho režim Bluetooth LE, skôr než ho začnete vyhľadávať. V inom režime ho iPhone ani iPad nenájde.\n- **Odovzdajte CAT ovládanie rozhraniu LiNK500MP**: stlačte a asi tri sekundy podržte gombík VFO na rádiu.\n- **Vyberte CAT protokol na rádiu.** TS-2000 pokrýva frekvenciu, mód a výkon. LAB599 navyše aplikácii umožní prepnúť rádio na DIG, vidieť, že vysiela v DIG, a čítať jeho napájacie napätie.',
			'settings.station.rgoTroubleshootingTitle' => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu',
			'settings.station.rgoTroubleshooting' => 'RGO ONE používa Kenwood CAT cez svoj USB port, s firmvérom 1.11 alebo novším (vašu verziu ukazuje menu 37). Frekvencia, mód, vysielanie, výkon, S-meter aj CW kľúčovanie boli na rádiu vyskúšané.\n\n- **Použite USB port.** Zobrazí sa ako sériový port a odpovedá pri akejkoľvek rýchlosti: menu 22 nastavuje rýchlosť iba pre zadný TTL CAT port.\n- **Nechajte Držať RTS vo vysokej úrovni a Držať DTR vo vysokej úrovni vypnuté** (v časti Pokročilé nastavenia). So zapnutými menu 32 a 33 rádio kľúčuje CW cez DTR a vysiela cez RTS.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.',
			'settings.station.kenwoodTroubleshootingTitle' => 'Ak sa rádio pripojí, ale nezobrazuje frekvenciu',
			'settings.station.kenwoodTroubleshooting' => 'Tento ovládač je overený na Kenwood TS-590SG a TS-480, QRP Labs QMX a QCX-mini a Elecraft KX2 a KX3. Zvyšok radu je napísaný podľa zverejnených CAT referencií, preto nám prosím dajte vedieť, ako to dopadlo, nech už to funguje alebo nie.\n\nAk rádio neodpovedá, takmer vždy ide o jedno z tohto:\n\n- **Rýchlosť musí zodpovedať** CAT menu rádia. Pri nezhode rádio posiela nezmysly alebo nič, ale nikdy chybu.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.\n- **Niektoré rádiá potrebujú mať CAT povolené** v menu, inak vôbec neodpovedajú.\n- **Rádiá Kenwood čakajú na RTS**: ich CAT port ho používa ako riadiaci signál (handshake), preto musí byť zapnuté Držať RTS vo vysokej úrovni (v časti Pokročilé nastavenia). Pripojenie nastavené predtým, než sa to predvolene zaplo, ho môže mať vypnuté. Na Digirigu alebo inom kábli, ktorý kľúčuje PTT cez RTS, ho vypnite, inak rádio vysiela.\n\n**Rovnakým protokolom komunikuje aj viacero SDR zariadení**, takže sa oplatí vyskúšať túto položku aj pre ne; rádiá Elecraft sú uvedené samostatne, pod Elecraft. Ak je frekvencia správna, ale mód je nesprávny alebo chýba, je to jediná časť, ktorá sa v rámci radu líši — aplikácia ho zisťuje z rádia a ak to nejde, opýta sa ho priamo, takže mód sa môže len oneskorovať.',
			'settings.station.statusConnected' => 'Pripojené',
			'settings.station.statusLost' => 'Odpojené',
			'settings.station.notConfigured' => 'Nenakonfigurované',
			'settings.station.currentConfiguration' => 'Aktuálna konfigurácia',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => 'Správy sa zaradia do poradia namiesto prerušenia',
			'settings.station.so2rQueueMessagesDescription' => 'Pri dvoch rádiách správa pre jedno počká, kým druhé vysiela, namiesto toho, aby ho prerušila.',
			'settings.station.so2rSwitch' => 'SO2R prepínač',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => 'Vstavaný v ${radio}',
			'settings.station.so2rSwitchComputer' => 'Tento počítač',
			'settings.station.so2rSwitchSettings' => 'Nastavenia SO2R prepínača',
			'settings.station.so2rStereo' => 'Stereo: rádio A vľavo, rádio B vpravo',
			'settings.station.so2rListenWhileTransmitting' => 'Počas vysielania počúvať druhé rádio',
			'settings.station.noRadioBSelected' => 'Nie je vybrané rádio B',
			'settings.station.radioMode' => 'Mód rádia',
			'settings.station.keyerNotSupported' => 'Aktuálne rádio to nepodporuje',
			'settings.station.catControlPreferences' => 'Predvoľby CAT ovládania',
			'settings.station.chooseTransceiver' => 'Vybrať rádio',
			'settings.station.configurationSection' => 'Ďalšie podrobnosti',
			'settings.station.noTransceiverSelected' => 'Nie je vybrané žiadne rádio',
			'settings.station.makeMainVfo' => ({required Object name}) => 'Použiť ${name} pre hlavné VFO',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, zero: 'Žiadne rádiá', one: '${count} rádio', few: '${count} rádiá', other: '${count} rádií', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} anténa', few: '${count} antény', other: '${count} antén', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} iné zariadenie', few: '${count} iné zariadenia', other: '${count} iných zariadení', ), 
			'settings.station.equipmentInventory' => 'Inventár vybavenia',
			'settings.station.equipmentInUse' => 'Ovládanie rádia',
			'settings.station.noTransceiver' => 'Žiadne',
			'settings.station.peerRadioNotAvailable' => 'Nedostupné',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => 'Na ${device}',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} je na inom zariadení',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'Toto rádio je pripojené k ${device}. Jeho pripojenie a nastavenia sa konfigurujú na tom zariadení.',
			'settings.station.antennaInUse' => 'Používaná anténa',
			'settings.station.loggedKey' => 'Používaný kľúč',
			'settings.station.chooseLocationSource' => 'Vybrať zdroj polohy',
			'settings.station.locationFromThis' => ({required Object name}) => 'Získavať polohu z ${name}',
			'settings.station.systemLocation.windows' => 'Polohové služby Windows',
			'settings.station.systemLocation.macos' => 'Polohové služby macOS',
			'settings.station.systemLocation.linux' => 'Polohové služby Linux',
			'settings.station.systemLocation.browser' => 'Poloha z prehliadača',
			'settings.station.systemLocation.device' => 'Poloha zariadenia',
			'settings.station.scopeInUse' => 'Spektrum z',
			'settings.station.scopeRadiosOwn' => 'Vlastný scope rádia',
			'settings.station.split' => 'Split',
			'settings.station.splitSwap' => 'Vymeniť A/B',
			'settings.station.splitCopy' => 'Kopírovať A do B',
			'settings.station.splitMode' => 'Režim',
			'settings.station.splitNormal' => 'Normálny',
			'settings.station.splitNormalDetail' => 'Normálny (RX na A, TX a ladenie na B)',
			'settings.station.splitRunning' => 'Run',
			'settings.station.splitRunningDetail' => 'Run (RX a ladenie na A, TX na B)',
			'settings.station.secondReceiver' => 'Druhý prijímač',
			'settings.station.secondReceiverFollows' => 'Druhý prijímač sleduje',
			'settings.station.secondReceiverFollowsNothing' => 'Nič, ladí sa samostatne',
			'settings.station.secondReceiverFollowsReceive' => 'Prijímaciu frekvenciu',
			'settings.station.secondReceiverFollowsTransmit' => 'Vysielaciu frekvenciu',
			'settings.station.keyInUse' => 'CW kľúčovanie',
			'settings.station.phoneKeying' => 'Hlasové kľúčovanie',
			'settings.station.phoneKeyingNone' => 'Žiadne',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => 'Pamäte v ${radio}',
			'settings.station.phoneKeyingComputer' => 'Zvuk v tomto počítači',
			'settings.station.phoneKeyingComputerWords' => 'Zvuk a slová v tomto počítači',
			'settings.station.phoneKeyingOff' => 'Hlasové kľúčovanie je vypnuté',
			'settings.station.computerVoiceSettings' => 'Zvuk počítača',
			'settings.station.cwKeyingOptions' => 'Možnosti CW kľúčovania',
			'settings.station.noneSelected' => 'Žiadny',
			'settings.station.moreSettings' => 'Ďalšie nastavenia',
			'settings.station.icomCivTroubleshootingTitle' => 'Ak sa pre to isté rádio zobrazia dva sériové porty',
			'settings.station.icomCivTroubleshooting' => 'Viaceré rádiá Icom, medzi nimi aj IC-705, poskytujú naraz **dva** sériové USB porty (Icom ich nazýva Port A a Port B), oba predvolene nastavené na CI-V. Ani táto aplikácia, ani váš OS ich inak nerozlíšia: rovnaké USB vendor/product ID sa jednoducho zobrazí dvakrát, niekedy tu s príponou `#2`. **Správny je zvyčajne Port A** — obvykle ten, ktorý váš OS alebo prehliadač uvádza ako prvý, a kde táto aplikácia dokáže porty rozlíšiť, označí ho ako odporúčaný. Ak príkazy odchádzajú, ale rádio nikdy neodpovie, skúste potom druhý port.',
			'settings.station.civAddressTroubleshootingTitle' => 'Ak rádio vôbec neodpovedá',
			'settings.station.civAddressTroubleshooting' => '- **CI-V adresa musí zodpovedať** menu rádia. Táto položka predvyplní adresu, s ktorou sa model dodáva, ale práve pri rádiu na zdieľanej CI-V zbernici sa zvykne meniť. Rámec odoslaný na nesprávnu adresu sa potichu ignoruje, čo vyzerá presne ako nefunkčný kábel.\n- **Rýchlosť musí zodpovedať** CI-V BAUD RATE rádia (pri USB CI-V USB Baud Rate). Nastavte na rádiu rovnaké číslo, aké je zobrazené tu, **nie Auto**. Pri Auto sa niektoré rádiá, medzi nimi aj IC-7300, pripoja a asi po minúte prestanú odpovedať.\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **CI-V adresa musí zodpovedať** menu rádia. Táto položka predvyplní adresu, s ktorou sa model dodáva, ale práve pri rádiu na zdieľanej CI-V zbernici sa zvykne meniť. Rámec odoslaný na nesprávnu adresu sa potichu ignoruje, čo vyzerá presne ako nefunkčný kábel.\n${speed}\n- **Port môže držať iná aplikácia**: WSJT-X, fldigi aj rigctld ho držia otvorený.',
			'settings.station.icomUsbSpeedFollows' => '- **Rýchlosť sa nenastavuje.** Cez USB toto rádio komunikuje takou rýchlosťou, akú používa počítač, a táto položka vždy používa 115200, rýchlosť, ktorú potrebuje scope.',
			'settings.station.ic7610UsbSpeed' => '- **Nastavte CI-V USB Baud Rate na 115200**, rýchlosť, ktorú táto položka vždy používa, pretože ju potrebuje scope — **nie Auto**. Rádio nastavené na inú rýchlosť odpovedá mlčaním.',
			'settings.station.civTransceiveTitle' => 'Ak aplikácia pomaly sleduje rádio',
			'settings.station.civTransceive' => 'Ak aplikácii trvá niekoľko sekúnd, kým zobrazí zmenu frekvencie alebo módu urobenú na rádiu, zapnite na rádiu nastavenie **CI-V Transceive** (na väčšine súčasných modelov v SET > Connectors > CI-V). Keď je zapnuté, rádio hlási každú zmenu hneď, ako nastane. Keď je vypnuté, aplikácia zmenu uvidí až pri ďalšom dopyte, každých pár sekúnd.',
			'settings.station.ic7300Mk2Note' => '\n- **IC-7300 MK2** sa dodáva s adresou `B6`, nie `94`, ktorá je tu predvyplnená — namiesto toho vyberte položku IC-7300 MK2.',
			'settings.station.ic705PortNote' => '\n- **IC-705** poskytuje dva sériové USB porty, oba pomenované podľa rádia. CI-V je na **prvom** z nich, na ktorý výber portu ukazuje všade, kde ich dokáže rozlíšiť.',
			'settings.station.ic7760PortNote' => '\n- **IC-7760** používa CI-V na **Port A** z dvoch sériových USB portov, ktoré poskytuje.',
			'settings.station.x6100PortNote' => '\n- **X6100** používa CI-V na svojom porte **DEV** — druhom z dvoch sériových portov, ktoré poskytuje, a na ktorý výber portu ukazuje.',
			'settings.station.rigctldTroubleshootingTitle' => 'Ak sa aplikácia nemôže pripojiť',
			'settings.station.rigctldTroubleshooting' => 'Toto sa pripája k **démonu rigctld, ktorý spúšťate sami**, nie priamo k rádiu — s rádiom komunikuje backend Hamlib, ktorý podporuje stovky modelov.\n\n- **Démon už musí bežať**, napr. `rigctld -m 1035 -r /dev/ttyUSB0`. Číslo modelu vášho rádia zistíte pomocou `rigctl -l`.\n- **Z iného počítača** ho spustite s `-T 0.0.0.0`: predvolene rigctld prijíma pripojenia iba z počítača, na ktorom beží.\n- **Port** je 4532, pokiaľ ste démona nespustili s `-t`.\n- Ak po pripojení chýba frekvencia, zvyčajne to znamená, že sa k rádiu nedostane samotný démon. Otestujte ho pomocou `rigctl -m 2 f` na počítači, kde démon beží.',
			'settings.station.flrigTroubleshootingTitle' => 'Ak sa aplikácia nemôže pripojiť',
			'settings.station.flrigTroubleshooting' => 'Toto sa pripája k **programu flrig, ktorý spúšťate sami**, nie priamo k rádiu — flrig komunikuje s rádiom a podporuje väčšinu značiek a modelov.\n\n- **flrig už musí bežať** a mať nakonfigurované a pripojené rádio.\n- **Port** je 12345, pokiaľ ste ho nezmenili v konfigurácii flrig (Config → Setup → Server).\n- **Z iného počítača** sa uistite, že server flrig je dostupný. Počúva na všetkých rozhraniach, ale váš firewall s tým nemusí súhlasiť.\n- Ak po pripojení chýba frekvencia, zvyčajne to znamená, že sa k rádiu nedostane samotný flrig. Skontrolujte, či displej flrig sleduje ladenie rádia.',
			'settings.station.hrdTroubleshootingTitle' => 'Ak sa aplikácia nemôže pripojiť',
			'settings.station.hrdTroubleshooting' => 'Toto sa pripája k **Rig Control z Ham Radio Deluxe, ktorý beží na vašom počítači**, nie priamo k rádiu — HRD komunikuje s rádiom.\n\n- **Rig Control už musí bežať** a byť pripojený k rádiu.\n- **Jeho IP server musí byť zapnutý.** Rig Control komunikuje s inými programami iba cez neho.\n- **Port** je 7809, pokiaľ ste ho nezmenili v nastaveniach IP servera.\n- **Z iného počítača** sa uistite, že váš firewall pripojenie prepustí.\n\nTáto položka bola napísaná podľa zverejnených popisov protokolu HRD a s HRD sa zatiaľ nevyskúšala. Ak funguje len napoly, oplatí sa to nahlásiť.',
			'settings.station.n3fjpTroubleshootingTitle' => 'Ak sa aplikácia nemôže pripojiť',
			'settings.station.n3fjpTroubleshooting' => 'Toto sa pripája k **logovaciemu programu N3FJP, ktorý beží na vašom počítači**, nie priamo k rádiu — N3FJP komunikuje s rádiom.\n\n- **API programu musí byť zapnuté**: Settings → Application Program Interface, zaškrtnite **TCP API Enabled**.\n- **Port** je 1100, pokiaľ ste ho tam nezmenili.\n- **N3FJP musí mať nastavené rozhranie k rádiu**, aby mohol rádio sledovať alebo ladiť. Bez neho hlási iba to, čo sa zadá do jeho vstupného okna.\n- N3FJP hlási iba pásmo, mód a frekvenciu: žiadny výkon ani stav vysielania.\n\nTáto položka bola napísaná podľa zverejneného API N3FJP a s N3FJP sa zatiaľ nevyskúšala. Ak funguje len napoly, oplatí sa to nahlásiť.',
			'settings.station.commanderTroubleshootingTitle' => 'Ak sa aplikácia nemôže pripojiť',
			'settings.station.commanderTroubleshooting' => 'Toto sa pripája k **DXLab Commander, ktorý beží na vašom počítači**, nie priamo k rádiu — Commander komunikuje s rádiom.\n\n- **Commander už musí bežať** a byť pripojený k rádiu.\n- **Jeho sieťová služba musí byť zapnutá**: tlačidlo **Net Serv** na paneli Radio v okne Configuration programu Commander.\n- **Port** je 52002, tretí port bloku, ktorý začína na **Base Port** v Net Serv (52000, pokiaľ ste ho nezmenili).\n- **Z iného počítača** sa uistite, že váš firewall pripojenie prepustí.\n\nTáto položka bola napísaná podľa zverejnených TCP správ programu Commander a s Commanderom sa zatiaľ nevyskúšala. Ak funguje len napoly, oplatí sa to nahlásiť.',
			'settings.station.ic705TroubleshootingTitle' => 'Ak rádio vôbec neodpovedá',
			'settings.station.ic705Troubleshooting' => 'Rádio má **jedinú** reláciu diaľkového ovládania. Keď sa prihlásenie ignoruje, takmer vždy ju používa niečo iné.\n\n- **Zatvorte všetkých ostatných klientov.** wfview alebo RS-BA1 pripojený k tomu istému rádiu drží túto jedinú reláciu a prihlásenie odtiaľto sa dovtedy jednoducho ignoruje.\n- **Skontrolujte sieťové nastavenia rádia.** WLAN musí byť zapnutá, rádio musí byť v tej istej sieti a jeho funkcia diaľkového ovládania (Network) musí byť povolená.\n- **Porty musia zodpovedať** portom Control Port a Serial Port (UDP) rádia alebo portom, ktoré sú na ne presmerované. Nesprávny port odpovedá mlčaním, rovnako ako vypnuté rádio.\n- **Vypnite a zapnite WLAN rádia**, ak sa zasekne. Spoľahlivo to uvoľní reláciu zaseknutú v rádiu.\n\n**Nesprávne heslo rádio výslovne odmietne**, neodpovie mlčaním. Ak ste sa dostali sem, a nie k správe „odmietnuté“, problém nie je v hesle.',
			'settings.station.icomLanTroubleshooting' => 'Rádio má **jedinú** reláciu diaľkového ovládania. Keď sa prihlásenie ignoruje, takmer vždy ju používa niečo iné.\n\n- **Zatvorte všetkých ostatných klientov.** wfview, RS-BA1 alebo Remote Utility od Icomu pripojený k tomu istému rádiu drží túto jedinú reláciu a prihlásenie odtiaľto sa dovtedy jednoducho ignoruje.\n- **Skontrolujte sieťové nastavenia rádia.** Jeho port LAN musí byť pripojený k tej istej sieti ako toto zariadenie, jeho **Network Control** musí byť zapnuté a používateľské meno a heslo musia byť v rádiu nastavené ako sieťový používateľ.\n- **Porty musia zodpovedať** portom Control Port a Serial Port (UDP) rádia alebo portom, ktoré sú na ne presmerované. Nesprávny port odpovedá mlčaním, rovnako ako vypnuté rádio.\n- **Ak sa pripojí, ale nikdy neodpovie**, adresa CI-V tu musí zodpovedať menu CI-V ADDRESS rádia. Táto položka vopred vyplní adresu, s ktorou sa model dodáva.\n- **Vypnite a zapnite rádio**, ak sa zasekne.',
			'settings.station.statusStale' => 'Neodpovedá',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => 'Nepripojené',
			'settings.station.statusConnecting' => 'Pripája sa…',
			'settings.station.statusDisconnecting' => 'Odpája sa…',
			'settings.station.statusError' => 'Pripojenie zlyhalo',
			'settings.station.currentRadioSettings' => 'Aktuálne nastavenia rádia',
			'settings.station.antennaBands' => 'Pásma',
			'settings.station.antennaType' => 'Typ antény',
			'settings.station.antennaTypeRequired' => 'Vyberte typ antény',
			'settings.station.antennaTypes.dipole' => 'Dipól',
			'settings.station.antennaTypes.vertical' => 'Vertikál',
			'settings.station.antennaTypes.yagiBeam' => 'Yagi / smerovka',
			'settings.station.antennaTypes.loop' => 'Slučka',
			'settings.station.antennaTypes.longWire' => 'Dlhý drôt / EFHW',
			'settings.station.antennaTypes.otherType' => 'Iné',
			'settings.station.keyType' => 'Typ kľúča',
			'settings.station.keyTypeRequired' => 'Vyberte typ kľúča',
			'settings.station.keyTypes.straight' => 'Ručný kľúč',
			'settings.station.keyTypes.sideswiper' => 'Sideswiper',
			'settings.station.keyTypes.bug' => 'Bug (mechanický poloautomat)',
			'settings.station.keyTypes.fullyAutomatic' => 'Plne automatický kľúčovač',
			'settings.station.keyTypes.singlePaddle' => 'Jednopáková pastička',
			'settings.station.keyTypes.dualPaddle' => 'Dvojpáková pastička',
			'settings.station.keyTypes.computerDriven' => 'Riadený počítačom',
			'settings.station.keyTypes.otherType' => 'Iné',
			'settings.station.softwareIntermediaries' => 'Sprostredkujúci softvér',
			'settings.station.otherBrands' => 'Iné značky',
			'settings.station.otherEquipment' => 'Iné vybavenie (antény, kľúče atď.)',
			'settings.station.developmentTools' => 'Vývojárske nástroje',
			'settings.station.newAntenna' => 'Nová anténa',
			'settings.station.newKey' => 'Nový kľúč',
			'settings.station.newKeyer' => 'WinKeyer (K1EL alebo kompatibilný)',
			'settings.station.newMidiController' => 'MIDI kontrolér',
			'settings.station.newGpsReceiver' => 'GPS prijímač (USB, sériový alebo sieťový)',
			'settings.station.newGpsd' => 'gpsd (GPS démon)',
			'settings.station.midi.name' => 'Názov',
			'settings.station.midi.device' => 'Zariadenie',
			'settings.station.midi.deviceNone' => 'Vyberte zariadenie',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name} (nepripojené)',
			'settings.station.midi.statusConnected' => 'Pripojené',
			'settings.station.midi.statusWaiting' => 'Nepripojené — pripojte ho alebo ho zapnite',
			'settings.station.midi.statusNoDevice' => 'Vyberte zariadenie, ktorým je tento kontrolér',
			'settings.station.midi.statusUnavailable' => 'MIDI nie je v tomto zariadení k dispozícii',
			'settings.station.midi.statusFailed' => ({required Object message}) => 'Nepodarilo sa ho otvoriť: ${message}',
			'settings.station.midi.lastMessage' => 'Posledná správa',
			'settings.station.midi.lastNone' => 'Pohnite ovládacím prvkom a uvidíte, čo posiela',
			'settings.station.midi.notMapped' => 'nepriradené',
			'settings.station.midi.shortcut' => ({required Object command}) => 'skratka ${command}',
			'settings.station.midi.sectionRadioA' => 'Rádio A',
			'settings.station.midi.sectionRadioB' => 'Rádio B',
			'settings.station.midi.radioBNeedsSo2r' => 'Ovládacie prvky rádia B fungujú iba pri zapnutom SO2R.',
			'settings.station.midi.sectionKeying' => 'Správy',
			'settings.station.midi.learn' => 'Naučiť',
			'settings.station.midi.learning' => 'Pohnite ovládacím prvkom…',
			'settings.station.midi.clear' => 'Vymazať',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'Vyžaduje tlačidlo alebo pad — skúste iný',
			'settings.station.midi.needsEncoder' => 'Vyžaduje gombík, ktorý posiela CC — skúste iný',
			'settings.station.midi.needsFader' => 'Vyžaduje gombík alebo posuvník — skúste iný',
			'settings.station.midi.coding' => 'Kódovanie',
			'settings.station.midi.codings.relative' => 'Relatívne (auto)',
			'settings.station.midi.codings.twos' => 'Relatívne (dvojkový doplnok)',
			'settings.station.midi.codings.offset64' => 'Relatívne (posun 64)',
			'settings.station.midi.codings.sign' => 'Relatívne (znamienkový bit)',
			'settings.station.midi.codings.absolute' => 'Absolútny gombík',
			'settings.station.midi.step' => 'Krok',
			'settings.station.midi.stepCw' => 'Krok v CW',
			'settings.station.midi.pttHold' => 'Podržať',
			'settings.station.midi.pttToggle' => 'Prepínať',
			'settings.station.midi.pttMode' => 'Režim PTT',
			'settings.station.midi.settingsFor' => ({required Object target}) => 'Nastavenia pre ${target}',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · kan. ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => 'Nota ${number} · kan. ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => 'Pitch bend · kan. ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO hrubo',
			'settings.station.midi.targets.vfoFine' => 'VFO jemne',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => 'Výkon',
			'settings.station.midi.targets.wpm' => 'Rýchlosť kľúčovača',
			'settings.station.midi.targets.bandUp' => 'Pásmo hore',
			'settings.station.midi.targets.bandDown' => 'Pásmo dole',
			'settings.station.midi.targets.modeNext' => 'Ďalší mód',
			'settings.station.midi.targets.passbandLow' => 'Dolný okraj priepustného pásma',
			'settings.station.midi.targets.passbandHigh' => 'Horný okraj priepustného pásma',
			'settings.station.midi.targets.afGain' => 'AF zisk',
			'settings.station.midi.targets.rfGain' => 'RF zisk',
			'settings.station.midi.targets.mute' => 'Stlmiť',
			'settings.station.midi.targets.message' => ({required Object n}) => 'Správa ${n}',
			'settings.station.midi.targets.stop' => 'Ukončiť vysielanie',
			'settings.station.midi.ignored.noRadio' => 'žiadne rádio',
			'settings.station.midi.ignored.so2rOff' => 'SO2R je vypnuté',
			'settings.station.midi.ignored.dataMode' => 'rádio nie je naladené v digitálnom móde',
			'settings.station.midi.ignored.noPtt' => 'toto rádio nemá PTT, ktoré by aplikácia mohla kľúčovať',
			'settings.station.midi.ignored.notPhone' => 'PTT kľúčuje iba v módoch Phone',
			'settings.station.midi.ignored.keyedElsewhere' => 'už kľúčované odinakiaľ — ponechané tak',
			'settings.station.midi.ignored.unsupported' => 'rádio to nehlási',
			'settings.station.midi.ignored.noMovement' => 'žiadny pohyb',
			'settings.station.midi.ignored.muteNeedsAf' => 'toto rádio stlmuje cez AF zisk — najprv raz pohnite ovládacím prvkom AF zisk',
			'settings.station.keyViaRadio' => ({required Object radio}) => 'CAT kľúčovač v ${radio}',
			'settings.station.keyOnDevice' => ({required Object device}) => 'Kľúč na ${device}',
			'settings.station.trackStationInfo' => 'Zaznamenávať informácie o stanici pre každé QSO',
			'settings.station.includeStationInfoInAdif' => 'Zahrnúť do exportov ADIF',
			'settings.station.whatToTrack' => 'Čo zaznamenávať?',
			'settings.station.trackFieldRig' => 'Rádio',
			'settings.station.trackFieldPower' => 'Výkon',
			'settings.station.watts' => 'Watty',
			'settings.station.trackFieldAntenna' => 'Anténa',
			'settings.station.trackFieldKey' => 'Telegrafný kľúč',
			'settings.station.placeholderConnectDelay' => 'Oneskorenie pripojenia (ms)',
			'settings.station.placeholderConnectDelayDescription' => 'Ako dlho trvá simulovaný handshake. Pri prázdnej hodnote alebo 0 sa pripojí okamžite.',
			'settings.station.placeholderDropAfter' => 'Odpojiť po (sekundách)',
			'settings.station.placeholderDropAfterDescription' => 'Pripojenie samo zatvorí, aby sa vyskúšalo opätovné pripojenie. Pri prázdnej hodnote alebo 0 sa nikdy neodpojí.',
			'settings.station.placeholderFailConnect' => 'Vždy zlyhať pri pripájaní',
			'settings.station.placeholderConnectFailure' => 'Toto vybavenie má nastavené odmietnuť pripojenie',
			'settings.station.placeholderFreq' => 'Frekvencia (kHz)',
			'settings.station.placeholderFreqDescription' => 'Kde toto rádio začína. Potom hlási to, na čo ho aplikácia naladí.',
			'settings.station.placeholderMode' => 'Mód',
			'settings.station.placeholderModeDescription' => 'Mód, v ktorom toto rádio začína, napr. USB, CW, FT8.',
			'settings.station.placeholderPower' => 'Výkon (watty)',
			'settings.station.placeholderPurpose' => 'Toto rádio použite na to, aby sa pri logovaní zaznamenávalo, ktoré rádio práve používate',
			'settings.station.placeholderReplyDelay' => 'Oneskorenie odpovede (ms)',
			'settings.station.placeholderReplyDelayDescription' => 'Ako dlho trvá tomuto rádiu nahlásiť zmenu. Pri prázdnej hodnote alebo 0 odpovie okamžite.',
			'settings.station.cwKeyerField' => 'CAT CW kľúčovač',
			'settings.station.cwKeyerFieldDescription' => 'Či toto rádio kľúčuje CW z textu cez CAT. Vypnuté pre rádio, ktoré aplikácia nepozná.',
			'settings.station.voiceMemories' => 'Hlasové pamäte',
			'settings.station.voiceMemoriesDescription' => 'Koľko hlasových pamätí prehráva rádio cez CAT. 0 znamená žiadne.',
			'settings.station.voiceMemoriesInvalid' => 'Celé číslo, 0 alebo viac',
			'settings.station.provides' => 'Poskytuje',
			'settings.station.providesScope' => 'Scope pásma',
			'settings.station.providesKeyer' => 'CW kľúčovač',
			'settings.station.providesVoice' => 'Hlasový kľúčovač',
			'settings.station.providesSwitch' => 'Anténny prepínač',
			'settings.station.providesRotator' => 'Rotátor',
			'settings.station.providesAudioMixer' => 'Zvukový mixér',
			'settings.station.providesSo2rController' => 'SO2R kontrolér',
			'settings.station.providesAntenna' => 'Anténa',
			'settings.station.providesKey' => 'Telegrafný kľúč',
			'settings.station.yaesuMeterCapture' => 'Zaznamenávať hodnoty meračov',
			'settings.station.yaesuBinaryMeterCaptureDescription' => 'Počas vysielania číta merač výstupného výkonu rádia a príznak vysokého PSV a surové hodnoty vypisuje do logu. Slúži na zostavenie stupnice, ktorú Yaesu nezverejňuje — hodnoty sa nezobrazujú ako merače.',
			'settings.station.kenwoodMeterCaptureDescription' => 'Počas príjmu číta S-meter rádia, počas vysielania jeho merače výkonu, PSV, COMP a ALC, a surové hodnoty vypisuje do logu. Slúži na zostavenie stupníc, ktoré Kenwood nezverejňuje.',
			'settings.station.yaesuMeterCaptureDescription' => 'Počas vysielania číta merače PO, PSV a ALC rádia a surové hodnoty vypisuje do logu. Slúži na zostavenie stupnice, ktorú Yaesu nezverejňuje — hodnoty sa nezobrazujú ako merače.',
			'settings.station.telemetryInterval' => 'Interval čítania meračov (ms)',
			'settings.station.telemetryIntervalDescription' => 'Ako často čítať merače rádia počas vysielania. Ak necháte prázdne, použije sa najkratší interval, aký toto pripojenie zvládne, najviac 200 ms.',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => 'Celý počet milisekúnd, ${min} až ${max}',
			'settings.station.pollInterval' => 'Interval dopytovania v nečinnosti (ms)',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => 'Ako často sa pýtať rádia na frekvenciu a mód, keď sa ani jedno nemení. Ak necháte prázdne, použije sa ${fallback} ms.',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => 'Celý počet milisekúnd, ${min} až ${max}',
			'settings.station.ratedPower' => 'Menovitý výkon (W)',
			'settings.station.ratedPowerDescription' => 'Výkon, ktorý toto rádio dáva pri plnom vybudení. Jeho SDR program nastavuje výkon ako podiel z neho. Ak necháte prázdne, použije sa 100 W.',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => 'Celý počet wattov, 1 až ${max}',
			'settings.station.advancedSettings' => 'Pokročilé nastavenia',
			'settings.station.placeholderSwr' => 'Hodnota PSV',
			'settings.station.placeholderSwrDescription' => 'Čo toto rádio hlási na merači PSV počas vysielania. Nad 1,8 panel upozorní.',
			'settings.station.placeholderSwrInvalid' => 'Číslo, 1 alebo viac',
			'settings.station.keyerNone' => 'Žiadny',
			'settings.station.cwDialect' => 'Dialekt kľúčovania CW',
			'settings.station.cwDialectDescription' => 'Akú podobu príkazu KY toto rádio prijíma. Žiadny znamená bez kľúčovania CW cez CAT.',
			'settings.station.cwDialectKenwood' => 'Kenwood (KY, doplnené na 24)',
			'settings.station.cwDialectElecraft' => 'Elecraft (KY text)',
			'settings.station.voiceDialect' => 'Dialekt hlasového kľúčovača',
			'settings.station.voiceDialectDescription' => 'Ako toto rádio prehráva hlasové pamäte cez CAT. Žiadny znamená bez hlasových pamätí cez CAT. Pri zvolenom dialekte bez zadaného počtu platí predvolený počet dialektu.',
			'settings.station.voiceDialectPb' => 'Kenwood (PB, štýl TS-590)',
			'settings.station.voiceDialectK4' => 'Elecraft K4 (PB a DA)',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3 (stlačenia tlačidiel)',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S s KDVR3 (stlačenia tlačidiel)',
			'settings.station.placeholderDiagnostic' => 'Simulované',
			'settings.station.placeholderWholeNumberInvalid' => 'Musí byť celé číslo, 0 alebo viac',
			'settings.station.placeholderFreqInvalid' => 'Musí byť frekvencia v kHz, väčšia ako nula',
			'settings.station.placeholderModeInvalid' => 'Musí byť názov módu, napr. USB, CW, FT8',
			'settings.station.simulatedSwitchAntennas' => 'Antény',
			'settings.station.simulatedSwitchRadios' => 'Porty pre rádiá',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => 'Celé číslo, ${min} až ${max}',
			'settings.station.switchLayout' => 'Rozloženie',
			'settings.station.switchLayoutDescription' => 'Na ktorú stranu prepínača sú pripojené vaše rádiá.',
			'settings.station.switchLayoutRequired' => 'Vyberte, ako je prepínač zapojený',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => 'Prepínač odmietol „${command}“ (chyba ${code})',
			'settings.station.switchBusyTransmitting' => 'Tento port vysiela — anténa sa nezmenila',
			'settings.station.switchNoAntenna' => 'Žiadna',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => 'Antény: ${antennas}, rádiá: ${radios}',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => 'Antény: ${antennas}, 1 rádio',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 anténa, rádiá: ${radios}',
			'settings.station.switchCommonPort' => 'Spoločný',
			'settings.station.dcnAddress' => 'Adresa zariadenia',
			'settings.station.dcnAddressDescription' => 'Adresa nastavená na DIP prepínačoch modulu. Modul koaxiálneho relé sa z výroby dodáva s adresou 2.',
			'settings.station.dcnAddressRequired' => 'Musí byť adresa zariadenia od 1 do 99',
			'settings.station.switchPortLabel' => ({required Object port}) => 'Port ${port}',
			'settings.station.switchPortAutoHint' => 'sleduje údaje o pásme',
			'settings.station.switchPortTransmittingHint' => 'vysiela — teraz sa nedá zmeniť',
			'settings.station.switchCurrentStateHeader' => 'Aktuálny stav',
			'settings.station.switchCurrentStateDescription' => 'Na ktorej anténe je práve teraz každý port pre rádio. Zmeny sa prejavia okamžite.',
			'settings.station.switchWiringHeader' => 'Zapojenie',
			'settings.station.switchWiringDescription' => 'Pomenujte každý anténny port tak, ako ho poznáte, a vyberte, ktorá z vašich antén je naň pripojená.',
			'settings.station.switchPortNamePlaceholder' => 'Váš názov preň',
			'settings.station.switchPortAntenna' => 'Anténa',
			'settings.station.switchPortInhibitedHint' => 'vysielanie zablokované',
			'settings.station.rotatorAxes' => 'Osi',
			'settings.station.rotatorAxesDescription' => 'Či sa rotátor otáča iba v azimute, alebo aj v elevácii (G-5500 alebo podobný).',
			'settings.station.rotatorAxesAzimuth' => 'Iba azimut',
			'settings.station.rotatorAxesAzimuthElevation' => 'Azimut a elevácia',
			'settings.station.rotatorAzimuthOffset' => 'Posun azimutu',
			'settings.station.rotatorAzimuthOffsetDescription' => 'Koľko stupňov pripočítať k hodnote kontroléra, keď jeho nula nie je skutočný sever. Otáčanie sa podľa toho opraví.',
			'settings.station.rotatorElevationOffset' => 'Posun elevácie',
			'settings.station.rotatorAzimuthMin' => 'Najnižší azimut',
			'settings.station.rotatorAzimuthMax' => 'Najvyšší azimut',
			'settings.station.rotatorAzimuthMaxDescription' => 'V stupňoch samotného kontroléra. Nad 360 pre rotátor s presahom, ktorý sa potom otáča kratšou cestou.',
			'settings.station.rotatorElevationMin' => 'Najnižšia elevácia',
			'settings.station.rotatorElevationMax' => 'Najvyššia elevácia',
			'settings.station.rotatorElevationMaxDescription' => 'V stupňoch samotného kontroléra. Nad 90 pre rotátor, ktorý sa preklápa.',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => 'Celé stupne, ${min} až ${max}',
			'settings.station.rotatorLimitsInvalid' => 'Dolná hranica musí byť nižšia ako horná',
			'settings.station.rotatorPollInterval' => 'Interval dopytovania (ms)',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'Ako často sa pýtať rotátora, kam mieri. Ak necháte prázdne, použije sa ${fallback} ms.',
			'settings.station.rotatorAxesRequired' => 'Vyberte, v ktorých osiach sa rotátor otáča',
			'settings.station.rotatorRefused' => 'Kontrolér odmietol príkaz. Skontrolujte, či je nastavený na režim GS-232.',
			'settings.station.buddihexStuck' => 'Stožiar sa prestal otáčať skôr, ako dosiahol naposledy zadanú polohu. Skontrolujte, či mu niečo neprekáža, a potom ho otočte o viac ako 5° od aktuálnej polohy, aby sa to zrušilo.',
			'settings.station.buddihexCompassMissing' => 'Kontrolér rotátora nenachádza svoj kompas. Skontrolujte zapojenie kompasu k doske kontroléra.',
			'settings.station.buddihexCompassNotReady' => 'Kompas rotátora ešte nie je pripravený. Ak to nezmizne, vypnite a zapnite kontrolér.',
			'settings.station.buddihexCompassCalibration' => 'Kompas rotátora pri spustení kontroléra neprešiel kontrolou kalibrácie. Vypnite a zapnite kontrolér, aby sa skontroloval znova.',
			'settings.station.buddihexFault' => 'Kontrolér rotátora hlási poruchu kompasu.',
			'settings.station.buddihexTroubleshooting' => 'Kontrolér rotátora BuddiHex odpovedá cez WiFi na UDP porte 4210:\n\n- **Vo vlastnej WiFi sieti**, ktorú vytvára, kým nie je nastavený (s názvom ESP- a šiestimi písmenami a číslicami), má adresu 192.168.4.1. Najskôr k tejto sieti pripojte toto zariadenie.\n- **Vo vašej WiFi**, keď ju zadáte na webovej stránke kontroléra, použite adresu, ktorú mu pridelil váš router: v jeho zozname zariadení sa kontrolér volá ESP- a tých istých šesť písmen a číslic.\n- **Po každom zapnutí kalibrujte azimut**: nasmerujte anténu na skutočný sever a potom na webovej stránke kontroléra stlačte Calibrate North. Po vypnutí kalibráciu zabudne a dovtedy hlási magnetický azimut kompasu.\n- **Na Macu, iPhone alebo iPade** potrebuje Ham2K Power Logger prístup k lokálnej sieti (Nastavenia → Súkromie a bezpečnosť → Lokálna sieť).',
			'settings.station.rotctldRefused' => ({required Object code}) => 'rotctld odmietol príkaz (chyba Hamlib ${code}).',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'rotctld nedokázal zistiť, kam rotátor mieri (chyba Hamlib ${code}).',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'rotctld odmietol tento azimut, pretože je mimo limitov rotátora (chyba Hamlib ${code}). Skontrolujte limity, s ktorými bol rotctld spustený.',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'rotctld nedostal od rotátora odpoveď (chyba Hamlib ${code}). Skontrolujte pripojenie rotátora k počítaču, na ktorom beží rotctld.',
			'settings.station.rotctldUnreadable' => 'Na tomto porte niečo odpovedá, ale nie tak ako rotctld. Skontrolujte hostiteľa a port.',
			'settings.station.rotctldTroubleshooting' => 'Toto sa pripája k **démonu rotctld, ktorý spúšťate sami**, nie priamo k rotátoru — backend Hamlibu komunikuje s kontrolérom a podporuje väčšinu z nich.\n\n- **Démon už musí bežať**, napr. `rotctld -m 601 -r /dev/ttyUSB0` pre GS-232A. Číslo modelu vášho kontroléra zistíte pomocou `rotctl -l`.\n- **Z iného počítača** povoľte port 4533 vo firewalle počítača s démonom. rotctld počúva na všetkých adresách, pokiaľ nebol spustený s `-T`.\n- **Port** je 4533, pokiaľ ste démona nespustili s `-t`.\n- **PstRotator** odpovedá tiež, ak má ako tracker vybraný **Gpredict** a zapnuté Tracking.\n- Otáčanie ide len po limity, ktoré rotctld vynucuje a sám hlási — nastavte ich pri jeho spustení pomocou `-C min_az=…,max_az=…`. Posuny tu slúžia pre kontrolér, ktorého nula nie je skutočný sever.',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} zariadenie', few: '${count} zariadenia', other: '${count} zariadení', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => 'Hľadanie satelitov',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => 'Hľadanie · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} satelit', few: '${count} satelity', other: '${count} satelitov', ), 
			'settings.station.everywareUser' => 'Používateľ',
			'settings.station.everywareUserDescription' => 'Iba ak server vyžaduje prihlásenie. Inak nechajte prázdne.',
			'settings.station.everywarePassword' => 'Heslo',
			'settings.station.everywareNeedsLogin' => 'Tento server vyžaduje používateľa a heslo.',
			'settings.station.everywareLoginRefused' => 'Server odmietol tohto používateľa a heslo.',
			'settings.station.everywareServerOffline' => 'Najskôr pripojte jeho server Everyware.',
			'settings.station.everywareRotorUnreachable' => 'Server sa nedostane ku kontroléru tohto rotátora.',
			'settings.station.everywareDeviceGone' => 'Server už toto zariadenie nemá.',
			'settings.station.everywareNoDirectionOpen' => 'Všetky smery sú zablokované iným prepínačom.',
			'settings.station.everywarePositionLocked' => ({required Object position}) => 'Poloha ${position} je zablokovaná iným prepínačom.',
			'settings.station.everywareDevicesHeader' => 'Zariadenia',
			'settings.station.everywareDevicesDescription' => 'Každé zapnuté sa stane samostatným vybavením, v tomto zozname aj v každom paneli. Vypnutím ho odstránite.',
			'settings.station.everywareDevicesDisconnected' => 'Pripojte sa, aby ste videli rotátory a prepínače tohto servera.',
			'settings.station.everywareDevicesLastSeen' => 'Nepripojené: toto mal server pri poslednom pripojení.',
			'settings.station.everywareKindRotor' => 'Rotátor',
			'settings.station.everywareKindSwitch' => 'Prepínač',
			'settings.station.everywareKindMap' => 'Smerový prepínač',
			'settings.station.everywareKindBand' => 'Pásmový prepínač',
			'settings.station.everywareKindBank' => 'Sada zap./vyp. prepínačov, zatiaľ nepodporovaná',
			'settings.station.everywareKindStack' => 'Stack, zatiaľ nepodporovaný',
			'settings.station.everywareFollowHeader' => 'Automatické prepínanie',
			'settings.station.everywareFollowRadio' => 'Sledované rádio',
			'settings.station.everywareFollowRadioA' => 'Rádio A',
			'settings.station.everywareFollowRadioB' => 'Rádio B (SO2R)',
			'settings.station.everywareFollowBand' => 'Sledovať pásmo rádia',
			'settings.station.everywareFollowBandDescription' => 'Pri každej zmene frekvencie hlavného rádia vyberie polohu, ktorá ju pokrýva. Ostatní, ktorí stanicu zdieľajú, vidia prepnutie tiež.',
			'settings.station.everywareFollowBearing' => 'Smerovať na stanicu, s ktorou pracujete',
			'settings.station.everywareFollowBearingDescription' => 'Pri každej zmene stanice v poli volacieho znaku vyberie smer, ktorý k nej mieri najpresnejšie. Ostatní, ktorí stanicu zdieľajú, vidia prepnutie tiež.',
			'settings.station.everywareTroubleshooting' => 'Pripája sa k **serveru GH Everyware**, programu, ktorý cez sieť zdieľa rotátory a prepínače Green Heron danej stanice.\n\n- **Port** je 17220, pokiaľ server nebol nastavený na iný. Zvonka siete stanice musí router presmerovať tento port na počítač so serverom.\n- **Používateľ a heslo** len vtedy, keď má server zapnuté overovanie používateľov. Inak nechajte obe polia prázdne.\n- **Server prijme len obmedzený počet klientov**, štyroch, ak nie je nastavené inak. Keď je plný, zatvorte iného klienta a pripojte sa znova.\n- Po pripojení zaškrtnite v časti **Zariadenia** rotátory a prepínače, ktoré chcete. Každý sa stane samostatným vybavením, v tomto zozname aj v každom paneli.\n- **Stanicu môžu zdieľať aj iní operátori.** Keď tu otočíte rotátor alebo prepnete anténu, zmení sa to pre všetkých.',
			'settings.station.pstRotatorTroubleshooting' => 'PstRotator odpovedá, až keď je na to nastavený, inak mlčí:\n\n- **Zapnite UDP Control** v menu Setup programu PstRotator.\n- **Nastavte rovnaký port**: Communication → UDP Control Port, 12000, ak ste ho nezmenili. PstRotator odpovedá na nasledujúcom porte (12001), ktorý musí byť na tomto zariadení voľný.\n- **Pripojte PstRotator k jeho kontroléru.** Kým nie je pripojený, cez UDP neodpovedá vôbec.\n- **Povoľte ho vo firewalle** na PC, kde beží PstRotator, aj na tomto zariadení, ktoré odpovede prijíma.\n- **Na Macu, iPhone alebo iPade** potrebuje Ham2K Power Logger prístup k lokálnej sieti (Nastavenia → Súkromie a bezpečnosť → Lokálna sieť).',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => 'Aktuálny stav: ${position}',
			'settings.station.rotatorDisconnected' => 'odpojený',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '${degrees}° azimut',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '${degrees}° az',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '${degrees}° elevácia',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '${degrees}° el',
			'settings.station.rotatorNoReading' => 'Čaká sa, kým kontrolér nahlási svoju polohu…',
			'settings.station.rotatorNotResponding' => 'neodpovedá',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => 'Otáča sa na ${heading}, až kam to dovolia limity tohto rotátora',
			'settings.station.rotatorTargetAzimuth' => 'Otočiť na azimut',
			'settings.station.rotatorTargetAzimuthShort' => 'Otočiť na az',
			'settings.station.rotatorTargetElevation' => 'Otočiť na eleváciu',
			'settings.station.rotatorTargetElevationShort' => 'Otočiť na el',
			'settings.station.rotatorAzimuthInvalid' => 'Musí byť 0 až 360',
			'settings.station.rotatorElevationInvalid' => 'Musí byť 0 až 180',
			'settings.station.rotatorTurn' => 'Otočiť',
			'settings.station.rotatorStop' => 'Zastaviť',
			'settings.station.amplifierDisconnected' => 'Odpojený',
			'settings.station.amplifierOperate' => 'Operate',
			'settings.station.amplifierStandby' => 'Standby',
			'settings.station.amplifierAntenna' => ({required Object port}) => 'Ant ${port}',
			'settings.station.amplifierLevelLow' => 'Nízky',
			'settings.station.amplifierLevelMid' => 'Stredný',
			'settings.station.amplifierLevelHigh' => 'Vysoký',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W, PSV ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => 'bez pásma',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => 'Alarm: ${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model}: ${reading}',
			'settings.station.amplifierOff' => 'Vypnutý alebo neodpovedá',
			'settings.station.amplifierWaiting' => 'Čaká sa na hlásenie koncového stupňa…',
			'settings.station.amplifierHeldOn' => 'Tento počítač ho drží zapnutý. Kým to trvá, jeho vlastný vypínač ho nevypne: použite Vypnúť.',
			'settings.station.amplifierKeyOperate' => 'Operate',
			'settings.station.amplifierKeyStandby' => 'Standby',
			'settings.station.amplifierKeyTune' => 'Ladiť',
			'settings.station.amplifierKeyAntenna' => 'Anténa',
			'settings.station.amplifierKeyInput' => 'Vstup',
			'settings.station.amplifierKeyLevel' => 'Úroveň výkonu',
			'settings.station.amplifierKeyBandDown' => 'Pásmo dole',
			'settings.station.amplifierKeyBandUp' => 'Pásmo hore',
			'settings.station.amplifierPowerOn' => 'Zapnúť',
			'settings.station.amplifierPowerOff' => 'Vypnúť',
			'settings.station.amplifierPowerUnsupported' => 'Cez toto pripojenie sa koncový stupeň zapnúť nedá. Na to treba linku DTR vlastného portu koncového stupňa, a to na počítači.',
			'settings.station.amplifierPowerFailed' => 'Port nezmenil stav linky DTR.',
			'settings.station.amplifierPowerDisconnected' => 'Nie je pripojené, preto sa koncovému stupňu nič neodoslalo.',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'Alarm koncového stupňa',
			'settings.station.amplifierWarnings.noAntenna' => 'Nie je vybraná žiadna anténa',
			'settings.station.amplifierWarnings.antennaSwr' => 'Vysoké PSV antény',
			'settings.station.amplifierWarnings.noBand' => 'Žiadne platné pásmo',
			'settings.station.amplifierWarnings.powerLimit' => 'Prekročený limit výkonu',
			'settings.station.amplifierWarnings.overheating' => 'Prehrievanie',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'Tuner nie je k dispozícii',
			'settings.station.amplifierWarnings.tuningWithoutPower' => 'Ladenie bez výkonu',
			'settings.station.amplifierWarnings.tunerBypassed' => 'Tuner premostený',
			'settings.station.amplifierWarnings.heldByRemote' => 'Držaný zapnutý na diaľku',
			'settings.station.amplifierWarnings.combinerOverheating' => 'Prehrievanie zlučovača',
			'settings.station.amplifierWarnings.combinerFault' => 'Porucha zlučovača',
			'settings.station.amplifierWarnings.generic' => 'Upozornenie',
			'settings.station.amplifierAlarms.swr' => 'PSV nad limitom',
			'settings.station.amplifierAlarms.protection' => 'Zareagovala ochrana',
			'settings.station.amplifierAlarms.overdrive' => 'Prebudený vstup',
			'settings.station.amplifierAlarms.overheating' => 'Prehrievanie',
			'settings.station.amplifierAlarms.combinerFault' => 'Porucha zlučovača',
			'settings.station.amplifierAlarms.generic' => 'Alarm spustený',
			'settings.station.configUnreadable' => 'Uložené nastavenia tohto rádia sa nepodarilo prečítať. Otvorte jeho nastavenia a zadajte ich znova, alebo ho odstráňte a pridajte znova.',
			'settings.station.serialUnavailableHere' => 'Sériové porty nie sú na iPhone ani iPade k dispozícii. Pripojte toto rádio cez Bluetooth alebo sieť.',
			'settings.station.transportUnavailableHere' => 'Pripojenie tohto rádia nie je na tomto zariadení k dispozícii.',
			'settings.station.autoConnectHeld' => 'Táto aplikácia prestala odpovedať, keď sa naposledy pripájala k tomuto rádiu, preto sa tentoraz nepripojila sama. Stlačte Pripojiť a skúste to znova.',
			'settings.offlineData.title' => 'Offline dáta',
			'settings.offlineData.noFiles' => 'Žiadne dátové súbory',
			'settings.offlineData.noFilesDescription' => 'Povoľte rozšírenia aktivít alebo vyhľadávania a ich offline dáta sa budú sťahovať sem.',
			'settings.offlineData.refresh' => 'Obnoviť',
			'settings.offlineData.refreshing' => 'Obnovovanie…',
			'settings.offlineData.updateAll' => 'Aktualizovať všetko',
			'settings.offlineData.updatingAll' => 'Aktualizácia všetkých dátových súborov…',
			'settings.offlineData.neverDownloaded' => 'Nikdy nestiahnuté',
			'settings.offlineData.updatedJustNow' => 'Aktualizované práve teraz',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => 'Aktualizované pred ${days} d',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => 'Aktualizované pred ${days} d ${hours} h',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => 'Aktualizované pred ${hours} h',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => 'Aktualizované pred ${hours} h ${minutes} min',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => 'Aktualizované pred ${minutes} min',
			'settings.offlineData.lastDownloadRefused' => ({required Object imported, required Object existing}) => 'Posledné stiahnutie obsahovalo iba ${imported} z ${existing} záznamov a nebolo použité. Obnovením ho prijmete.',
			'settings.offlineData.extensionsSection' => 'Rozšírenia',
			'settings.profiles.notSet' => 'Nenastavené',
			'settings.profiles.personalInfo' => 'Osobné údaje',
			'settings.profiles.personalInfoNote' => 'Môžu byť zahrnuté do vygenerovaných denníkov, ak sú potrebné pri ich odovzdávaní',
			'settings.profiles.name' => 'Meno',
			'settings.profiles.email' => 'E-mail',
			'settings.profiles.club' => 'Klub',
			'settings.profiles.arrlSection' => 'ARRL sekcia',
			'settings.profiles.racSection' => 'RAC sekcia',
			'settings.profiles.section' => 'Sekcia',
			'settings.search.clear' => 'Vymazať',
			'settings.search.hint' => 'Hľadať v nastaveniach',
			'settings.developer.developerModeDescription' => 'Povoliť upozornenia pre vývojárov, ladiace logy a nástroje.',
			'settings.developer.experiments' => 'Experimenty',
			'settings.developer.showIdleMetrics' => 'Zobraziť metriky nečinnosti',
			'settings.developer.showIdleMetricsDescription' => 'V stavovom riadku zobrazovať, ako veľmi bolo prostredie rozšírení za poslednú sekundu nečinné. Ťuknutím zobrazíte 10- a 60-sekundové priemery.',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '${percent}% nečinné',
			'settings.developer.idleMetricsAverages' => 'Priemer nečinnosti:',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}s ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} zapnutý', few: '${count} zapnuté', other: '${count} zapnutých', ), 
			'settings.developer.patchTrack' => 'Vetva aktualizácií kódu',
			'settings.developer.patchTrackDescription' => 'Vetva aktualizácií kódu cez internet, ktorú toto zariadenie sleduje. Odvážnejšie vetvy dostávajú opravy skôr, ale menej otestované. Aktualizácie kódu sa uplatnia pri ďalšom reštarte.',
			'settings.developer.trackStable' => 'Stabilná',
			'settings.developer.trackUnstable' => 'Nestabilná',
			'settings.developer.trackBleeding' => 'Najnovšie aktualizácie',
			'settings.developer.checkingTrack' => ({required Object track}) => 'Hľadá sa aktualizácia kódu vo vetve „${track}“…',
			'settings.developer.patchDownloaded' => 'Aktualizácia kódu stiahnutá — reštartujte aplikáciu, aby sa uplatnila.',
			'settings.developer.noNewPatch' => ({required Object track}) => 'Žiadna nová aktualizácia kódu vo vetve „${track}“.',
			'settings.developer.noPatchInstalled' => 'Nie je nainštalovaná žiadna aktualizácia kódu — beží vydaná binárka.',
			'settings.developer.runningPatch' => ({required Object patch}) => 'Beží aktualizácia kódu č. ${patch}.',
			'settings.developer.deepLinks' => 'Priame odkazy',
			'settings.developer.registerUrlSchemes' => 'Registrovať schémy URL',
			'settings.developer.registerUrlSchemesDescription' => 'Odkazy com.ham2k:// budú otvárať túto kópiu aplikácie',
			'settings.developer.registerUrlSchemesDone' => 'Táto kópia teraz otvára odkazy com.ham2k://',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => 'Nepodarilo sa zaregistrovať: ${error}',
			'settings.developer.diagnostics' => 'Diagnostika',
			'settings.developer.importExport' => 'Import / Export',
			'settings.developer.systemInformation' => 'Informácie o systéme',
			'settings.developer.appVersion' => 'Verzia aplikácie',
			'settings.developer.dataFolder' => 'Priečinok s údajmi',
			'settings.developer.worktree' => 'Worktree',
			'settings.developer.launchedAt' => 'Spustené',
			'settings.developer.loading' => '(načítavanie…)',
			'settings.developer.panelLoadFailed' => 'Tento panel nastavení sa nepodarilo načítať.',
			'settings.developer.extDevServer' => 'Vývojový server rozšírení',
			'settings.developer.extensionSettings' => 'Nastavenia rozšírení',
			'settings.developer.extDevServerDescription' => 'Načítavať rozšírenia z vývojového servera vo vašej sieti a znova ich načítať pri každom uložení.',
			'settings.developer.extDevServerAddress' => 'Adresa servera',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => 'Pripojiť',
			'settings.developer.extDevServerDisconnect' => 'Odpojiť',
			'settings.developer.extDevServerConnecting' => 'Pripája sa…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Poskytuje sa ${count} rozšírenie: ${keys}', few: 'Poskytujú sa ${count} rozšírenia: ${keys}', other: 'Poskytuje sa ${count} rozšírení: ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => 'Nepripojené',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => 'Posledné opätovné načítanie: ${key} o ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} rozšírenie sa nedá zostaviť', few: '${count} rozšírenia sa nedajú zostaviť', other: '${count} rozšírení sa nedá zostaviť', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'Nenačítané zo servera: ${reasons}',
			'settings.developer.extDevLink' => 'Vývojárske nástroje na tomto počítači',
			'settings.developer.extDevLinkListening' => ({required Object port}) => 'h2kext-dev, spustený v priečinku rozšírenia, tu žiada o jeho načítanie (port ${port}).',
			'settings.developer.extDevLinkStarting' => 'Príprava na počúvanie vývojárskych nástrojov…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => 'Vývojárske nástroje sa k tejto aplikácii nedostanú: porty ${ports} sú všetky obsadené.',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => 'Vývojárske nástroje sa k tejto aplikácii nedostanú: port ${port} je obsadený.',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => 'Vývojárske nástroje sa k tejto aplikácii nedostanú: ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => 'Spustiť rozšírenie z ${tool}?',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object keys, required Object dir}) => '${tool} žiada o načítanie ${keys} z ${dir} a o jeho opätovné načítanie pri každom uložení.',
			'settings.developer.extDevLinkWarning' => 'Beží, kým sa aplikácia neukončí, a smie robiť všetko, čo nainštalované rozšírenie. Povoľte to, iba ak ste ho spustili sami.',
			'settings.developer.extDevLinkAllow' => 'Povoliť',
			'settings.developer.extDevLinkDeny' => 'Nepovoliť',
			'settings.developer.catalog' => 'Katalóg rozšírení',
			'settings.developer.catalogSearchTracks' => 'Vetvy pri hľadaní v katalógu',
			'settings.developer.catalogSearchStable' => 'Iba stabilné',
			'settings.developer.catalogSearchUnstable' => 'Nestabilné alebo stabilnejšie',
			'settings.developer.catalogSearchBleeding' => 'Vývojové alebo stabilnejšie',
			'settings.about.notices' => 'Upozornenia a správy',
			'settings.about.noticesDescription' => 'Oznámenia a stavové správy',
			'settings.about.releaseNotes' => 'Poznámky k vydaniu',
			'settings.about.copiedVersion' => 'Podrobnosti o verzii skopírované do schránky',
			'settings.about.credits' => 'Aplikácia funguje zásluhou',
			'settings.about.creditsDescription' => 'Ľudia, ktorí vytvárajú túto aplikáciu',
			'settings.credits.title' => 'Aplikácia funguje zásluhou',
			'settings.credits.createdBy' => ({required Object callsign}) => 'Vytvoril ${callsign}',
			'settings.credits.openSource' => ({required Object app}) => '${app} je Open Source',
			'settings.credits.checkOutCode' => 'Pozrite si kód a prispejte na GitHub!',
			'settings.credits.teamPoLo' => 'Tím PoLo',
			'settings.credits.creator' => 'Tvorca & hlavný vývojár',
			'settings.credits.developer' => 'Vývojár',
			'settings.credits.leadSupport' => 'Hlavná podpora a dokumentácia',
			'settings.credits.moreContributors' => 'Viac prispievateľov',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'Code prispievateľ: ${contributions}',
			'settings.credits.documentation' => 'Dokumentácia',
			'settings.panels.settings' => 'Predvoľby aplikácie',
			'settings.panels.settingsDescription' => 'Prispôsobte si aplikáciu podľa seba',
			'settings.panels.commonSettings' => 'Bežné predvoľby',
			'settings.panels.syncDescription' => 'Zálohujte a synchronizujte svoje denníky medzi zariadeniami',
			'settings.panels.accountsDescription' => 'Prihlasovacie údaje k službám, offline dáta a ďalšie',
			'settings.panels.extensions' => 'Rozšírenia a funkcie',
			'settings.panels.extensionsDescription' => 'Aktivity, súťaže, panely prehľadu a ďalšie funkcie',
			'settings.panels.profilesDescription' => 'Volací znak operátora a profil stanice',
			'settings.panels.stationProfiles' => 'Profily stanice',
			'settings.panels.developerSettings' => 'Nastavenia pre vývojárov',
			'settings.panels.developerSettingsDescription' => 'Nástroje na ladenie a vývoj',
			'settings.panels.about' => 'O aplikácii',
			'settings.panels.aboutDescription' => 'Verzia, autori a právne informácie',
			'settings.panels.unavailableTitle' => 'Niektoré nastavenia nie sú k dispozícii',
			'settings.panels.unavailableText' => 'Prostredie rozšírení sa nepodarilo spustiť, preto chýbajú nastavenia pridané rozšíreniami.',
			'settings.panels.station' => 'Konfigurácia stanice',
			'settings.panels.stationDescription' => 'CAT ovládanie a ďalšie možnosti',
			'settings.panels.peers' => 'Iné zariadenia',
			'settings.panels.peersDescription' => 'Pripojiť sa k iným zariadeniam v blízkosti',
			'settings.showMoreSettings' => 'Zobraziť ďalšie nastavenia',
			'settings.gridPrecision' => 'Presnosť lokátora',
			'settings.gridPrecisionOpts.six' => '6 miest (FN31pr)',
			'settings.gridPrecisionOpts.eight' => '8 miest (FN31pr55)',
			'settings.gridPrecisionDescription.six' => '6 miest',
			'settings.gridPrecisionDescription.eight' => '8 miest',
			'settings.systemLists.currentRadio' => 'Aktuálne rádio',
			'settings.systemLists.radioForPosition' => ({required Object position}) => 'Rádio pre pozíciu ${position}',
			'settings.systemLists.currentRadioPhrase' => 'hlavné nastavené rádio',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => 'rádio vybrané pre pozíciu ${position}',
			'commands.enableSyncFirst' => 'Najprv zapnite synchronizáciu v Nastaveniach.',
			'commands.fullResyncStarted' => 'Úplná opätovná synchronizácia sa začala — lokálne údaje boli najprv zálohované.',
			'commands.noDataFilesMatched' => ({required Object target}) => '„${target}“ nezodpovedajú žiadne dátové súbory.',
			'commands.reloadFailed' => ({required Object error}) => 'Opätovné načítanie zlyhalo: ${error}',
			'commands.reloadingAll' => 'Znova sa načítavajú všetky dátové súbory…',
			'commands.reloadingTarget' => ({required Object target}) => 'Znova sa načítavajú dátové súbory ${target}…',
			'commands.updatingAllDataFiles' => 'Kontrola aktualizácií všetkých dátových súborov…',
			'commands.updatingDataFiles' => ({required Object names}) => 'Kontrola aktualizácií pre ${names}…',
			'commands.updateDataFilesFailed' => ({required Object error}) => 'Aktualizácia zlyhala: ${error}',
			'commands.appUpdatesNotChecked' => 'Tento build nekontroluje aktualizácie',
			'commands.appUpToDate' => 'Aplikácia je aktuálna',
			'commands.appUpdateCheckFailed' => 'Nepodarilo sa skontrolovať aktualizácie aplikácie',
			'commands.appUpdateNotOpened' => 'Aktualizácia je k dispozícii, ale jej stránka v obchode sa neotvorila',
			'commands.noCatalogExtensions' => 'Z katalógu nie sú nainštalované žiadne rozšírenia',
			'commands.extensionCheckFailed' => 'Nepodarilo sa pripojiť ku katalógu rozšírení',
			'commands.extensionCheckUnderWay' => 'Katalóg rozšírení sa už kontroluje — skúste to o chvíľu znova',
			'commands.extensionsUpToDate' => 'Rozšírenia sú aktuálne',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Nainštalované rozšírenie bolo nahradené — pozrite si jeho upozornenie', few: '${count} nainštalované rozšírenia boli nahradené — pozrite si ich upozornenia', other: '${count} nainštalovaných rozšírení bolo nahradených — pozrite si ich upozornenia', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Nájdená ${count} aktualizácia rozšírenia', few: 'Nájdené ${count} aktualizácie rozšírení', other: 'Nájdených ${count} aktualizácií rozšírení', ), 
			'commands.unknownExperiment' => ({required Object token}) => 'Neznámy experiment „${token}“',
			'commands.experimentEnabled' => ({required Object name}) => '${name} zapnutý',
			'commands.experimentDisabled' => ({required Object name}) => '${name} vypnutý',
			'commands.sentryTestSent' => 'Testovacie hlásenie chyby odoslané do Sentry',
			'commands.idleMetricsEnabled' => 'Metriky nečinnosti v stavovom riadku zapnuté',
			'commands.idleMetricsDisabled' => 'Metriky nečinnosti vypnuté',
			'commands.sentryTestLocalOnly' => 'Sentry je v tomto builde vypnuté — testovacia chyba bola zaznamenaná iba lokálne',
			'commands.noOperationOpen' => 'Tento príkaz potrebuje otvorenú prevádzku',
			'commands.notInChasing' => 'Lov zapisuje mimo akejkoľvek prevádzky, takže tento príkaz nemá čo zmeniť',
			'commands.operatorNotInChasing' => 'Lov zapisuje mimo akejkoľvek prevádzky: operátora nastavte v časti Stanica pre lov',
			'commands.unknownSegmentKind' => ({required Object kind}) => 'Nie je známe, ako označiť ‚${kind}’',
			'commands.goUnavailable' => ({required Object place}) => '${place} nie je v tejto aplikácii zapnuté',
			'commands.goUnknown' => ({required Object to}) => 'Nie je známe, ako prejsť na ‚${to}’',
			'commands.goBlocked' => 'Najprv zatvorte otvorený dialóg',
			'commands.operationAlreadyStarted' => 'Táto prevádzka už má značku začiatku',
			'commands.couldNotOpenLocation' => 'Prestávka bola pridaná, ale obrazovku polohy sa nepodarilo otvoriť',
			'commands.noTestOperations' => 'Žiadne testovacie prevádzky na vyčistenie',
			'commands.purgeTestsUnavailable' => 'PURGETESTS potrebuje zobraziť potvrdzovacie okno, ktoré tu nie je k dispozícii',
			'commands.syncAllUnavailable' => 'SYNCALL potrebuje zobraziť potvrdzovacie okno, ktoré tu nie je k dispozícii',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Vyčistená ${count} testovacia prevádzka', few: 'Vyčistené ${count} testovacie prevádzky', other: 'Vyčistených ${count} testovacích prevádzok', ), 
			'commands.purgeTestsSomeFailed' => ({required Object purged, required Object total}) => 'Vyčistených ${purged} z ${total} testovacích prevádzok — zvyšok zlyhal; skúste PURGETESTS znova',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Vyčistené ${count} testovacie spojenie bez prevádzky', few: 'Vyčistené ${count} testovacie spojenia bez prevádzky', other: 'Vyčistených ${count} testovacích spojení bez prevádzky', ), 
			'commands.purgeTestsContactsFailed' => 'Testovacie prevádzky boli vyčistené, ale vyčistenie testovacích spojení bez prevádzky zlyhalo; skúste PURGETESTS znova',
			'commands.purgeTestsNothingToDo' => 'Nič nebolo vyčistené',
			'commands.receivedPurgesSomeFailed' => ({required Object removed, required Object total}) => 'Odstránených ${removed} z ${total} testovacích prevádzok — zvyšok zlyhal; skúste Skontrolovať znova',
			'commands.receivedPurgesFailed' => 'Tieto testovacie prevádzky sa nepodarilo odstrániť — skúste Skontrolovať znova',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} testovacia prevádzka bola odstránená na inom zariadení', few: '${count} testovacie prevádzky boli odstránené na inom zariadení', other: '${count} testovacích prevádzok bolo odstránených na inom zariadení', ), 
			'commands.receivedPurgesReview' => 'Skontrolovať',
			'commands.settingOn' => 'Zapnuté',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'Vypnuté',
			'commands.settingEmpty' => '(prázdne)',
			'commands.settingSecretSet' => '(nastavené)',
			'commands.settingSecretUnset' => '(nenastavené)',
			'commands.settingSelectedCount' => ({required Object count}) => 'Vybrané: ${count}',
			'commands.settingExpectsOnOff' => 'on alebo off',
			'commands.settingExpectsOneOf' => ({required Object choices}) => 'jedno z: ${choices}',
			'commands.settingExpectsNumber' => 'číslo',
			'commands.settingVanished' => ({required Object label}) => '„${label}“ už nie je k dispozícii',
			'commands.noCwKeyer' => 'Žiadne pripojené rádio nedokáže kľúčovať CW',
			'commands.noKeyer' => 'Žiadne pripojené rádio nedokáže kľúčovať CW ani prehrávať hlasové pamäte',
			'commands.keyerNeedsOperation' => 'Na použitie CW kľúčovača otvorte prevádzku',
			'commands.esmExperimentOff' => 'Funkcia Enter odosiela správy je vypnutá — zapnite ju pomocou EXP ESM',
			'commands.cwSending' => ({required Object text}) => 'Odosiela sa CW: ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'CW správa F${n}: ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'CW správa F${n} nebola odoslaná: rozšírenia nie sú pripravené',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => 'Hlasová správa M${n}: ${error}',
			'commands.voiceMessageNotRendered' => 'rozšírenia nie sú pripravené',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => 'Nič sa neodoslalo: rádio ${radio} to nedokáže kľúčovať',
			'commands.opStyleUnknown' => ({required Object opStyle}) => 'Neznámy štýl prevádzky: ${opStyle}',
			'commands.opStyleTrackingOff' => 'Sledovanie Run/S&P je vypnuté — zapnite ho v Nastaveniach › Logovanie',
			'commands.opStyleNeedsOperation' => 'Na nastavenie Run alebo S&P otvorte prevádzku',
			'commands.so2rNoRadioB' => 'Nič sa neodoslalo: na kľúčovanie z tejto sady vyberte rádio B v Konfigurácii stanice',
			'commands.swapExperimentOff' => 'SO2R je vypnuté — zapnite ho pomocou EXP SO2R',
			'commands.swapNeedsOperation' => 'Na prehodenie rádií otvorte prevádzku',
			'commands.swapNoRadioB' => 'Nič sa neprehodilo: vyberte rádio B v Konfigurácii stanice',
			'commands.swapEditing' => 'Nič sa neprehodilo: najprv dokončite úpravu spojenia',
			'commands.swapOnAir' => ({required Object radio}) => 'Nič sa neprehodilo: rádio ${radio} vysiela',
			'commands.swapKeyerBusy' => ({required Object radio}) => 'Nič sa neprehodilo: rádio ${radio} odosiela správy alebo ich má v poradí',
			'commands.swapLocked' => 'Nič sa neprehodilo: táto prevádzka teraz nemôže prijať zmeny',
			'commands.swapDone' => 'Rádiá A a B prehodené',
			'commands.swapNotConnected' => ({required Object radio}) => 'Prehodené, ale rádio ${radio} nie je pripojené a nepreladilo sa',
			'commands.swapNoneConnected' => 'Prehodené, ale žiadne rádio nie je pripojené, takže sa ani jedno nepreladilo',
			'commands.swapSplitDone' => 'A a B prehodené',
			'commands.swapSplitOnAir' => 'Nič sa neprehodilo: rádio vysiela',
			'commands.swapNothing' => 'Nie je čo prehodiť: split je vypnutý',
			'commands.settingNotStored' => ({required Object label}) => '„${label}“ túto hodnotu neprijalo',
			'commandDialog.hint' => 'Hľadajte volacie znaky alebo zadajte príkaz',
			'commandDialog.noResults' => ({required Object text}) => 'Pre „${text}“ sa nič nenašlo',
			'commandDialog.sectionCommands' => 'Príkazy',
			'commandDialog.sectionGoTo' => 'Prejsť na',
			'commandDialog.sectionOperations' => 'Prevádzky',
			'commandDialog.goHome' => 'Domov',
			'commandDialog.goSettings' => 'Nastavenia',
			'commandDialog.goNewOperation' => 'Nová prevádzka',
			'commandDialog.sectionSuggestions' => 'Skúste',
			'commandDialog.lookingUp' => 'Vyhľadávanie volacieho znaku…',
			'commandDialog.blockedByPane' => 'Príkazy sa nedajú použiť, kým je otvorený panel alebo dialóg',
			'sets.newFolder' => 'Nový priečinok',
			'sets.deleteFolder' => 'Vymazať priečinok',
			'sets.deleteFolderConfirm' => ({required Object name}) => 'Vymazať priečinok ${name}? Jeho obsah sa presunie o úroveň vyššie.',
			'sets.rename' => 'Premenovať',
			'sets.duplicate' => 'Duplikovať',
			'sets.duplicateName' => ({required Object name}) => '${name} (kópia)',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => 'Nepodarilo sa duplikovať ${name}: ${error}',
			'sets.moveTo' => 'Presunúť do…',
			'sets.moveTitle' => ({required Object name}) => 'Presunúť ${name} do',
			'sets.topLevel' => 'Najvyššia úroveň',
			'sets.export' => 'Exportovať…',
			'sets.import' => 'Importovať…',
			'sets.delete' => 'Vymazať…',
			'sets.deleteSet' => 'Vymazať sadu',
			'sets.deleteConfirm' => ({required Object name}) => 'Vymazať ${name}? Toto sa nedá vrátiť späť.',
			'sets.deleteFailed' => ({required Object name, required Object error}) => 'Nepodarilo sa vymazať ${name}: ${error}',
			'sets.inUse' => 'Používa sa',
			'sets.actions' => ({required Object name}) => 'Akcie pre ${name}',
			'sets.empty' => 'Prázdny priečinok',
			'sets.exported' => ({required Object location}) => 'Uložené do ${location}',
			'sets.exportedNamed' => ({required Object names}) => 'Uložené: ${names}',
			'sets.exportFailed' => ({required Object error}) => 'Nepodarilo sa exportovať: ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'Nepodarilo sa otvoriť súbor: ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => 'Nepodarilo sa importovať ${filename}: ${error}',
			'sets.imported' => ({required Object name}) => 'Importované: ${name}',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} nie je sada, ktorú táto aplikácia dokáže prečítať: ${problem}',
			'sets.problemUnreadable' => 'nie je to súbor sady',
			'sets.problemWrongKind' => 'obsahuje iný druh sady',
			'sets.problemNewerVersion' => 'zapísala ho novšia verzia aplikácie',
			'sets.problemMalformed' => 'jeho časti sú poškodené',
			'sets.extensionsFolder' => 'Rozšírenia',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name} pochádza z rozšírenia ${extension}.\nAk ho chcete zmeniť, duplikujte ho v ${manage} a použite kópiu.',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Importované ${name} s ${n} problémom', few: 'Importované ${name} s ${n} problémami', other: 'Importované ${name} s ${n} problémami', ), 
			'sets.problems' => 'Problémy…',
			'sets.problemsTitle' => ({required Object name}) => 'Problémy v ${name}',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${n} problém', few: '${n} problémy', other: '${n} problémov', ), 
			'themes.label' => 'Farebná téma',
			'themes.title' => 'Témy',
			'themes.manage' => 'Spravovať témy…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'Moja téma',
			'themes.fileLabel' => 'Téma Ham2K',
			'themes.fileStem' => 'Téma',
			'themes.missing' => 'Táto téma nie je v tomto zariadení',
			'themes.modeFixed.light' => 'Táto téma je vždy vo svetlom režime',
			'themes.modeFixed.dark' => 'Táto téma je vždy v tmavom režime',
			'themes.replaceTitle' => 'Nahradiť tému',
			'themes.replaceText' => ({required Object name}) => '${name} už máte. Nahradiť ju týmto súborom, alebo ponechať obe?',
			'themes.replace' => 'Nahradiť',
			'themes.keepBoth' => 'Ponechať obe',
			'themes.allLayouts' => 'Farebná téma pre všetky rozloženia',
			'themes.overrideOption' => 'Prepísanie…',
			'themes.overrideEdit' => 'Upraviť prepísanie…',
			'themes.overrideTitle' => ({required Object name}) => 'Prepísanie témy ${name}',
			'themes.overrideColors' => 'Farby',
			'themes.overrideColorsHelp' => 'Nastavte a upravte farby rovnako ako v súbore témy; prepíšu tému a režim vybrané vyššie.',
			'themes.overrideUnreadable' => 'Z tohto textu sa nedá načítať prepísanie.',
			'keyboardShortcuts.title' => 'Klávesové skratky',
			'keyboardShortcuts.description' => 'Prispôsobte si priradenie kláves',
			'keyboardShortcuts.search' => 'Hľadať príkazy a klávesy',
			'keyboardShortcuts.sets.label' => 'Sada skratiek',
			'keyboardShortcuts.sets.title' => 'Sady klávesových skratiek',
			'keyboardShortcuts.sets.manage' => 'Spravovať sady skratiek…',
			'keyboardShortcuts.sets.appDefaults' => 'Predvolené skratky',
			'keyboardShortcuts.sets.carriedName' => 'Moje skratky',
			'keyboardShortcuts.sets.appDefaultsLocked' => 'Predvolené skratky sú vlastné klávesy aplikácie. Ak ich chcete zmeniť, duplikujte Predvolené skratky v časti Spravovať sady skratiek… a použite kópiu.',
			'keyboardShortcuts.sets.fileLabel' => 'Klávesové skratky Ham2K',
			'keyboardShortcuts.sets.fileStem' => 'Klávesové skratky',
			'keyboardShortcuts.resetAll' => 'Resetovať všetko',
			'keyboardShortcuts.resetAllTitle' => 'Resetovať všetky skratky?',
			'keyboardShortcuts.resetAllBody' => 'Každý príkaz sa vráti k svojim predvoleným klávesám a klávesy priradené textovým príkazom sa odstránia.',
			'keyboardShortcuts.resetAllKeepsMidi' => 'Príkazom zostanú priradené ovládacie prvky MIDI.',
			'keyboardShortcuts.reset' => 'Resetovať',
			'keyboardShortcuts.noKey' => 'Bez klávesy',
			'keyboardShortcuts.changed' => 'Zmenené',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} je priradené aj k ${commands}',
			'keyboardShortcuts.groupApp' => 'Aplikácia',
			'keyboardShortcuts.groupKeying' => 'Kľúčovanie',
			'keyboardShortcuts.groupStation' => 'Stanica',
			'keyboardShortcuts.groupLogging' => 'Logovanie',
			'keyboardShortcuts.groupCommands' => 'Príkazy',
			'keyboardShortcuts.groupFixed' => 'Pevné klávesy',
			'keyboardShortcuts.contextApp' => 'Kdekoľvek',
			'keyboardShortcuts.contextLogView' => 'Zobrazenia Prevádzka, Lov a Denníky',
			'keyboardShortcuts.contextOperation' => 'Zobrazenie Prevádzka, pri kľúčovaní CAT rádia',
			'keyboardShortcuts.contextLogging' => 'V logovacom paneli',
			'keyboardShortcuts.contextStation' => 'Zobrazenia Prevádzka a Lov',
			'keyboardShortcuts.addCommand' => 'Pridať príkaz…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => 'Neznámy príkaz: ${command}',
			'keyboardShortcuts.command.commandDialog' => 'Otvoriť dialóg príkazov',
			'keyboardShortcuts.command.toggleTheme' => 'Prepnúť medzi svetlým a tmavým režimom',
			'keyboardShortcuts.command.toggleLanguage' => 'Prepnúť medzi angličtinou a španielčinou',
			'keyboardShortcuts.command.fontScaleUp' => 'Väčšie písmo',
			'keyboardShortcuts.command.fontScaleDown' => 'Menšie písmo',
			'keyboardShortcuts.command.fontScaleReset' => 'Normálna veľkosť písma',
			'keyboardShortcuts.command.densityLooser' => 'Vzdušnejšie rozloženie',
			'keyboardShortcuts.command.densityDenser' => 'Hustejšie rozloženie',
			'keyboardShortcuts.command.densityAuto' => 'Automatická hustota rozloženia',
			'keyboardShortcuts.command.find' => 'Hľadať v denníku',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => 'Odoslať správu ${n}',
			'keyboardShortcuts.command.keyboardMode' => 'Zapnúť alebo vypnúť režim klávesnice',
			'keyboardShortcuts.command.stopKeying' => 'Zastaviť vysielanie',
			'keyboardShortcuts.command.toggleStyle' => 'Prepnúť medzi Run a S&P',
			'keyboardShortcuts.command.ptt' => 'Push to talk (PTT)',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R: počúvať obe rádiá alebo len to aktívne',
			'keyboardShortcuts.command.wipe' => 'Vyčistiť práve zapisované spojenie',
			'keyboardShortcuts.command.nextSuggestion' => 'Ďalší navrhovaný volací znak',
			'keyboardShortcuts.command.previousSuggestion' => 'Predchádzajúci navrhovaný volací znak',
			'keyboardShortcuts.command.vfoFineUp' => 'VFO o jeden jemný krok hore',
			'keyboardShortcuts.command.vfoFineDown' => 'VFO o jeden jemný krok dole',
			'keyboardShortcuts.command.vfoCoarseUp' => 'VFO o jeden hrubý krok hore',
			'keyboardShortcuts.command.vfoCoarseDown' => 'VFO o jeden hrubý krok dole',
			'keyboardShortcuts.command.spotsNext' => 'Ďalší spot vyššie v pásme',
			'keyboardShortcuts.command.spotsPrevious' => 'Ďalší spot nižšie v pásme',
			'keyboardShortcuts.command.spotsNextMult' => 'Ďalší nový násobič vyššie v pásme',
			'keyboardShortcuts.command.spotsPreviousMult' => 'Ďalší nový násobič nižšie v pásme',
			'keyboardShortcuts.fixed.callsign' => 'Písanie volacích znakov',
			'keyboardShortcuts.fixed.escape' => 'Zastaviť vysielanie, vrátiť sa o krok späť alebo zavrieť',
			'keyboardShortcuts.fixed.enter' => 'Zapísať spojenie',
			'keyboardShortcuts.fixed.space' => 'Ďalšie pole',
			'keyboardShortcuts.fixed.tab' => 'Ďalšie alebo predchádzajúce pole',
			'keyboardShortcuts.fixed.arrows' => 'Pohyb medzi poľami, ovládacími prvkami a denníkom',
			'keyboardShortcuts.fixed.walk' => 'Listovať denníkom alebo prejsť na jeho začiatok či koniec',
			'keyboardShortcuts.fixed.undo' => 'Vrátiť späť vyčistenie alebo vymazanie',
			'keyboardShortcuts.editor.addShortcut' => 'Pridať skratku',
			'keyboardShortcuts.editor.listening' => 'Stlačte klávesy pre skratku…',
			'keyboardShortcuts.editor.listeningHint' => 'Esc ukončí počúvanie',
			'keyboardShortcuts.editor.addMidi' => 'Pridať ovládací prvok MIDI',
			'keyboardShortcuts.editor.listeningMidi' => 'Stlačte tlačidlo na svojom MIDI kontroléri…',
			'keyboardShortcuts.editor.midiNoController' => 'Nie je pripojený žiadny MIDI kontrolér. Pridajte ho v Konfigurácii stanice.',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'Tento ovládací prvok je namapovaný vo vlastných nastaveniach ${controller}, ktoré majú prednosť pred skratkou.',
			'keyboardShortcuts.editor.midiAlready' => 'Tento ovládací prvok tu už je.',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => 'Spúšťal príkaz ${command}; uložením sa presunie sem.',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => 'Pridať',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} patrí logovacím poliam alebo dialógu a nedá sa zmeniť.',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => '${keys} slúži na písanie volacích znakov. Podržte s ním Cmd, Ctrl alebo Alt.',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => 'Systém môže ${keys} zachytiť skôr, než ho aplikácia uvidí.',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys} sa píše aj do poľa volacieho znaku, pri časových príkazoch a značkách pásma. Ak je priradená, skratka tam má prednosť.',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} už je jednou z kláves tohto príkazu.',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => 'Vziať ${keys} príkazu „${command}“',
			'keyboardShortcuts.editor.resetDefault' => 'Resetovať na predvolené',
			'keyboardShortcuts.editor.remove' => 'Odstrániť',
			'keyboardShortcuts.editor.commandLabel' => 'Príkaz',
			'keyboardShortcuts.editor.commandHint' => 'Zadajte ľubovoľný platný príkaz alebo viac príkazov oddelených „;“',
			'keyboardShortcuts.editor.removeCommand' => 'Odstrániť príkaz',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => 'Neexistuje príkaz „${text}“',
			'keyboardShortcuts.editor.noShortcuts' => 'Zatiaľ bez klávesy',
			'keyboardShortcuts.file.importTitle' => 'Importovať klávesové skratky',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => 'Vytvorené v systéme ${platform}.',
			'keyboardShortcuts.file.writtenOnUnknown' => 'Súbor neuvádza, na akej klávesnici bol vytvorený.',
			'keyboardShortcuts.file.translate' => 'Ktorá klávesa na tejto klávesnici zodpovedá každej z týchto kláves?',
			'keyboardShortcuts.file.leaveOut' => 'Vynechať tieto skratky',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'V tejto verzii neznáme, preto vynechané: ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'Nie sú to skratky, preto vynechané: ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'Klávesy, ktoré si aplikácia vyhradzuje pre seba, preto vynechané: ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'Po importe priradené viac ako jednému príkazu: ${keys}',
			'keyboardShortcuts.file.importAction' => 'Importovať',
			'keyboardShortcuts.modifier.cmd' => '⌘ Command',
			'keyboardShortcuts.modifier.ctrl' => 'Ctrl',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => 'Platnosť tohto buildu vypršala',
			'expiredBuild.body' => 'Navštívte ham2k.com a stiahnite si novšiu verziu.',
			'expiredBuild.visit' => 'Navštíviť ham2k.com',
			'expiredBuild.dismiss' => 'Napriek tomu pokračovať',
			'staleness.codePushFloorTitle' => 'Čaká dôležitá aktualizácia',
			'staleness.codePushFloorBody' => 'Táto verzia obsahuje opravu, ktorú ešte nemáte.',
			'staleness.restartToApply' => 'Reštartujte aplikáciu, aby sa oprava uplatnila.',
			'staleness.quitAndReopen' => 'Ukončite aplikáciu a znova ju otvorte, aby sa oprava uplatnila.',
			'staleness.reopenToApply' => 'Zatvorte aplikáciu a znova ju otvorte, aby sa oprava uplatnila.',
			'staleness.ignoreForNow' => 'Zatiaľ ignorovať',
			'spotting.noQsoYet' => 'Zatiaľ nie je zapísané žiadne QSO, ktoré by sa dalo spotovať.',
			'spotting.setFrequencyFirst' => 'Najprv nastavte frekvenciu.',
			'spotting.nothingToSpot' => 'Nie je čo spotovať — žiadne rozšírenie tu neponúka spotovanie.',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => 'Žiadny zdroj spotov nezodpovedá „${source}“ — nainštalované: ${sources}.',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '„${source}“ tu neponúka spotovanie — k dispozícii: ${sources}.',
			'spotting.selfSpotTo' => ({required Object sources}) => 'Poslať self-spot do ${sources}?',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => 'Poslať self-spot do ${sources} s komentárom „${comment}“?',
			'spotting.selfSpottingTo' => ({required Object sources}) => 'Self-spotovanie do ${sources}…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => 'Self-spotovanie do ${sources}: ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => 'Spotovať posledné zapísané QSO do ${sources}?',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => 'Spotovať posledné zapísané QSO do ${sources} s komentárom „${comment}“?',
			'spotting.spottingLastTo' => ({required Object sources}) => 'Spotovanie posledného QSO do ${sources}…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => 'Spotovanie posledného QSO do ${sources}: ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => 'Spotovať ${call} do ${sources}?',
			'spotting.spotCallToWithComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotovať ${call} do ${sources} s komentárom „${comment}“?',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => 'Spotovanie ${call} do ${sources}…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotovanie ${call} do ${sources}: ${comment}',
			'spotting.incompleteCall' => 'Neúplný volací znak sa nedá spotovať — najprv ho dopíšte.',
			'spotting.notACall' => ({required Object call}) => '${call} sa nedá spotovať — nie je to volací znak.',
			'spotting.needsLiveTime' => 'Spoty sa odosielajú iba v reálnom čase.',
			'spotting.spotFailed' => ({required Object source, required Object message}) => '${source} zlyhal: ${message}',
			'spotting.unknownError' => 'neznáma chyba',
			'spotting.notSent' => 'Spot nebol odoslaný.',
			'spotting.allSkipped' => 'Spot nebol odoslaný: každý zdroj spotov ho preskočil.',
			'spotting.notRefreshedOffline' => 'Bez pripojenia — spoty neboli obnovené',
			'spotting.noDestination' => 'Spot nebol odoslaný: žiadny cieľ ho neprijíma — pozrite Ciele v nastaveniach spotovania.',
			'spotting.noAutoDestination' => 'Žiadny cieľ neprijíma automatické re-spoty — pozrite Ciele v nastaveniach spotovania.',
			'dataFiles.downloading' => 'Sťahovanie…',
			'dataFiles.upToDate' => 'Už je aktuálne',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => 'Nepodarilo sa stiahnuť ${name}',
			'dataFiles.downloadFailedWebHint' => 'Môže ísť o problém so sieťou alebo hostiteľ tohto odkazu nemusí podporovať priame sťahovanie z webového prehliadača. Skúste desktopovú alebo mobilnú aplikáciu alebo iné umiestnenie súboru.',
			'dataFiles.downloadTimedOut' => 'Server neodpovedal včas. Skúste to neskôr znova.',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host} odpovedal chybou (HTTP ${status}). Skúste to neskôr znova.',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host} nedokázal poskytnúť tento súbor (HTTP ${status}). Skontrolujte, či je jeho adresa stále správna.',
			'dataFiles.downloadRefused' => ({required Object host}) => 'Z adresy ${host} toto rozšírenie nesmie sťahovať.',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host} neposlal súbor, ale niečo iné — často prihlasovaciu stránku Wi-Fi siete. Skúste to znova, keď budete online.',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'N1MM nemá súbor histórie volacích znakov pre ${stem}.',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => 'Sťahovanie histórie volacích znakov z N1MM pre ${stem} sa nepodarilo. Skúste to neskôr znova.',
			'dataFiles.processingFailedTitle' => ({required Object name}) => 'Nepodarilo sa spracovať ${name}',
			'dataFiles.importTooSmall' => ({required Object imported, required Object existing}) => 'Stiahnuté údaje obsahovali iba ${imported} z ${existing} záznamov v tomto zariadení, preto sa chýbajúce záznamy ponechali. Obnovenie v Nastaveniach › Offline dáta ich napriek tomu prijme.',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Importovaný ${count} záznam pre ${label}.', few: 'Importované ${count} záznamy pre ${label}.', other: 'Importovaných ${count} záznamov pre ${label}.', ), 
			'dataFiles.importedData' => ({required Object label}) => 'Importované údaje pre ${label}.',
			'dataFiles.cleanedUpTitle' => 'Údaje rozšírení vyčistené',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Odstránené údaje ${count} dátového súboru z rozšírení, ktoré už nie sú nainštalované.', few: 'Odstránené údaje ${count} dátových súborov z rozšírení, ktoré už nie sú nainštalované.', other: 'Odstránené údaje ${count} dátových súborov z rozšírení, ktoré už nie sú nainštalované.', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} záznamov',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} záznam', few: '${count} záznamy', other: '${count} záznamov', ), 
			'dataFiles.definitionUnavailable' => 'Zdroj súboru neposkytol definíciu — jeho rozšírenie sa možno práve reštartuje alebo je nesprávne nakonfigurované. Skúste to o chvíľu znova.',
			'updates.updateAvailable' => 'Aktualizácia k dispozícii',
			'updates.newVersionAvailable' => ({required Object version}) => 'K dispozícii je nová verzia (${version}).',
			'updates.getIt' => 'Stiahnuť',
			'updates.ok' => 'OK',
			'updates.updateReady' => 'Aktualizácia pripravená',
			'updates.restartToApply' => 'Aktualizácia bola stiahnutá. Reštartujte aplikáciu, aby sa uplatnila.',
			'updates.appliesNextLaunch' => 'Aktualizácia bola stiahnutá. Uplatní sa pri ďalšom otvorení aplikácie.',
			'updates.restartNow' => 'Reštartovať teraz',
			'updates.reloadToUpdate' => 'K dispozícii je novšia verzia tejto stránky. Získate ju opätovným načítaním.',
			'updates.reloadNow' => 'Znova načítať',
			'updates.checkForUpdates' => 'Skontrolovať aktualizácie',
			'updates.checkingForUpdates' => 'Kontrola aktualizácií…',
			'updates.upToDate' => 'Aktuálne',
			'updates.checkFailed' => 'Nepodarilo sa skontrolovať aktualizácie',
			'updates.automaticChecks' => 'Kontrolovať automaticky',
			'updates.automaticChecksDescription' => 'Hľadať nové verzie na pozadí, od ďalšieho spustenia aplikácie',
			'extensionService.runtimeNotReady' => 'Prostredie rozšírení nie je pripravené.',
			'extensionService.testFailed' => ({required Object error}) => 'Test zlyhal: ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => 'Pripojené ako ${identity}',
			'extensionService.invalidFieldConfiguration' => 'Neplatná konfigurácia poľa',
			'extensionService.invalidValue' => 'Neplatná hodnota',
			'extensionService.validationError' => ({required Object error}) => 'Chyba overenia: ${error}',
			'extensionService.actionFailed' => ({required Object error}) => 'Akcia zlyhala: ${error}',
			'extensionService.commandFailed' => 'Príkaz sa nepodarilo spustiť',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name} nemôže meniť nastavenia: pri inštalácii o to nepožiadalo',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name} nemôže ovládať rádio: pri inštalácii o to nepožiadalo',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name} to nemôže spustiť: je to jeden z vlastných vývojárskych príkazov aplikácie',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name} nastavilo ${setting} na ${value}',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name} prepolo na rozloženie ${layout}',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name} pridalo rozloženie ${layout}',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name} zmenilo rozloženie ${layout}',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name} odstránilo rozloženie ${layout}',
			'extensionService.changedTheme' => ({required Object name}) => '${name} zmenilo farby',
			'extensionService.restoredTheme' => ({required Object name}) => '${name} vrátilo vaše farby späť',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name} nedokázalo zmeniť nastavenie',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name} nedokázalo zmeniť rozloženia',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name} nedokázalo zmeniť farby',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => 'Hlásenia sa momentálne nedajú odoslať',
			'extensionService.stashUnavailable' => 'Ham2K úschovňa súborov je momentálne nedostupná',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => 'Hľadanie aktivít: bez odpovede od ${names}, preto môžu niektoré výsledky chýbať.',
			'extensionService.activitySearchSomeSourcesFailed' => 'Niektoré rozšírenia aktivít neodpovedali na hľadanie, preto môžu niektoré výsledky chýbať.',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name} strávilo vo svojich časovačoch príliš veľa času. Sú zastavené až do reštartu rozšírení.',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => 'Časovače ${name} opakovane zlyhávali. Sú zastavené až do reštartu rozšírení.',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => '${name} uviazlo v časovači. Jeho časovače sú zastavené až do reštartu rozšírení.',
			'gpsFollower.noPermissionTitle' => 'Priebežná GPS poloha je pozastavená',
			'gpsFollower.noPermission' => 'Polohu tohto zariadenia nemožno určiť. Povoľte prístup k polohe, aby sa poloha prevádzky priebežne aktualizovala.',
			'operationLocationScreen.title' => 'Poloha prevádzky',
			'operationLocationScreen.selectedLocation' => 'Vybraná lokalita',
			'operationLocationScreen.gridSquare' => 'Lokátor',
			'operationLocationScreen.gridInvalid' => 'Musí mať 4, 6, 8 alebo 10 znakov, napr. FN31pr',
			'operationLocationScreen.suggestedLocations' => 'Odporúčané lokality',
			'operationLocationScreen.deviceGps' => 'GPS zariadenia',
			'operationLocationScreen.peerGps' => ({required Object device}) => 'GPS z ${device}',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => 'GPS z ${receiver}',
			'operationLocationScreen.liveGps' => 'Priebežná GPS poloha',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => 'Teraz ${grid} — aktualizuje sa každých 5 minút',
			'operationLocationScreen.locating' => 'Lokalizácia…',
			'operationLocationScreen.gpsUnavailable' => 'Poloha nie je k dispozícii',
			'operationLocationScreen.permissionDenied' => 'Prístup k polohe bol zamietnutý',
			'operationLocationScreen.permissionBlocked' => 'Prístup k polohe je zablokovaný',
			'operationLocationScreen.moreDetails' => 'Ďalšie podrobnosti',
			'operationLocationScreen.stateOrProvince' => 'Štát alebo provincia (nepovinné)',
			'operationLocationScreen.controlsUnavailableTitle' => 'Ovládanie aktivít nie je k dispozícii',
			'operationLocationScreen.controlsUnavailableReason' => 'Tieto referencie sa dajú stále použiť; len ich aktivity neboli dostupné.',
			'operationLocationScreen.controlsUnavailableRetry' => 'Skúsiť znova',
			'operationLocationScreen.county' => 'Kraj (nepovinné)',
			'versionLabel.version' => ({required Object version}) => 'Verzia ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'Oprava ${patch}',
			'versionLabel.build' => ({required Object build}) => 'build ${build}',
			'notices.emptyHistory' => 'Zatiaľ žiadne upozornenia',
			'notices.webStorageInMemory' => 'Tento prehliadač nedokázal poskytnúť trvalé úložisko — denník je iba v pamäti a po zatvorení tejto karty sa STRATÍ. Použite aktuálny Chrome, Firefox, Safari alebo Edge.',
			'notices.webStorageUnreliable' => 'Tento prehliadač používa náhradné úložisko, ktoré nie je bezpečné pri viacerých kartách — nechajte otvorenú iba jednu kartu a nechajte zapnutú synchronizáciu.',
			'notices.logFromNewerBuildTitle' => 'Tento denník potrebuje novšiu verziu',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'Váš denník zapísala novšia verzia tejto aplikácie (verzia úložiska ${storage}; táto rozumie verzii ${understood}), preto sa nedá otvoriť a nové spojenia sa neuložia. Znova nainštalujte novšiu verziu — alebo, ak ste chceli spustiť tento build, nasmerujte ho na iný priečinok s údajmi. Denník je v ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'Váš denník zapísala novšia verzia tejto aplikácie (verzia úložiska ${storage}; táto rozumie verzii ${understood}), preto sa nedá otvoriť a nové spojenia sa neuložia. Otvorte tento denník radšej v tej novšej verzii.',
			'notices.uncleanQuit' => 'Táto aplikácia sa minule zatvorila skôr, než dokončila ukladanie, preto môžu vaše posledné zmeny chýbať.',
			'notices.unfinishedImportTitle' => 'Import sa nedokončil',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => 'Táto aplikácia sa zatvorila skôr, než dokončila import súboru ${filename}, preto môžu niektoré z jeho ${total} spojení chýbať. Zvyšok doplníte opätovným importom súboru: spojenia, ktoré už sú v denníku, sa rozpoznajú a nepridajú sa dvakrát.',
			'notices.quitDuringImportTitle' => 'Import stále prebieha',
			'notices.quitDuringImport' => ({required Object filename, required Object written, required Object total}) => '${filename} sa stále importuje (${written} z ${total} spojení). Ak aplikáciu teraz ukončíte, import sa zastaví v tomto bode.',
			'notices.quitDuringImportKeep' => 'Pokračovať v importe',
			'notices.quitDuringImportQuit' => 'Napriek tomu ukončiť',
			'notices.preferencesRestoredTitle' => 'Nastavenia obnovené zo zálohy',
			'notices.preferencesRestored' => 'Súbor nastavení sa nepodarilo prečítať, preto aplikácia obnovila jeho poslednú dobrú kópiu. Čokoľvek ste zmenili v predchádzajúcej relácii, bude možno treba nastaviť znova. Nečitateľný súbor je uložený vedľa neho pod názvom shared_preferences.corrupt-….json.',
			'notices.preferencesResetTitle' => 'Nastavenia obnovené na predvolené',
			'notices.preferencesReset' => 'Súbor nastavení sa nepodarilo prečítať a nebola k dispozícii žiadna záloha, preto aplikácia začala s predvolenými hodnotami. Nečitateľný súbor je uložený v priečinku s údajmi aplikácie pod názvom shared_preferences.corrupt-….json.',
			'notices.autoConnectHeldTitle' => ({required Object name}) => 'Rádio ${name} nebolo pripojené automaticky',
			'notices.autoConnectHeld' => ({required Object name}) => 'Táto aplikácia prestala odpovedať, keď sa naposledy začala pripájať k ${name}, preto ho tentoraz vynechala, aby to neriskovala znova. Skontrolujte, či je rádio zapnuté a kábel zapojený, a potom preň v Nastaveniach stlačte Pripojiť.',
			'notices.keychainMoveTitle' => 'Niektoré heslá sa nepodarilo presunúť',
			'notices.keychainMove' => 'Ham2K Power Logger teraz uchováva svoje heslá a prihlásenia v kľúčenke pod vlastným názvom, no niektoré z vašich sa tam zatiaľ nepodarilo presunúť. Kým sa nerozhodnete, bude ich naďalej používať tam, kde sú. Stlačte Skúsiť znova a presun sa zopakuje — macOS si môže vypýtať heslo k prihlasovacej kľúčenke — alebo pokračujte bez nich a zadajte ich znova tam, kde budú potrebné.',
			'notices.keychainMoveRetry' => 'Skúsiť znova',
			'notices.keychainMoveContinue' => 'Pokračovať bez nich',
			'notices.syncAccountReplacedTitle' => 'Tento Mac sa synchronizuje s novým účtom',
			'notices.so2rSplit' => ({required Object radio}) => 'Rádio ${radio} je pri SO2R v režime split.',
			'notices.so2rSplitEnd' => 'Ukončiť split',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'Aplikácia nedokázala preniesť synchronizačnú identitu tohto Macu pri presune hesiel v kľúčenke, preto ho synchronizačný server priradil k novému účtu (#${account}) a váš denník sa teraz synchronizuje tam. Ak chcete namiesto toho synchronizovať s predchádzajúcim účtom (#${previous}), znova s ním prepojte tento Mac v nastaveniach synchronizácie.',
			'syncAccount.anonymous' => ({required Object id}) => 'Anonymný účet (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email} (čaká na potvrdenie)',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email} (čaká na potvrdenie - #${id})',
			'deepLink.needsAnOperation' => 'Najprv spustite prevádzku a potom toto spojenie pošlite znova',
			'deepLink.waitingInOperation' => 'Toto spojenie čaká v prevádzke za touto obrazovkou',
			'deepLink.waitingInChasing' => 'Toto spojenie čaká v Love, za touto obrazovkou',
			'deepLink.unknownActivities' => ({required Object refs}) => 'Toto zariadenie nemá žiadnu aktivitu pre ${refs}, preto boli tieto referencie vynechané',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'Vaše aktivity neboli dostupné, preto bolo ${refs} vynechané — skúste tento odkaz znova',
			'deepLink.askTitle' => ({required Object sender}) => 'Odkaz od ${sender}',
			'deepLink.askTitleUnknown' => 'Odkaz z inej aplikácie',
			'deepLink.askTune' => ({required Object where}) => 'Naladiť rádio na ${where}?',
			'deepLink.askQso' => ({required Object calls}) => 'Vyplniť spojenie s ${calls}?',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => 'Vyplniť spojenie s ${calls} a naladiť rádio na ${where}?',
			'deepLink.askOperation' => ({required Object refs}) => 'Otvoriť prevádzku pre ${refs} a v prípade potreby ju spustiť?',
			'deepLink.askJoin' => 'Požiadať o pripojenie k zdieľanej prevádzke, pre ktorú je tento odkaz?',
			'deepLink.askRemember' => ({required Object sender}) => 'Nepýtať sa znova pri odkazoch od ${sender}',
			'deepLink.askRememberUnknown' => 'Nepýtať sa znova pri odkazoch od iných aplikácií',
			'deepLink.allow' => 'Povoliť',
			'deepLink.deny' => 'Zamietnuť',
			'confirmDevice.title' => 'Potvrdiť zariadenie',
			'confirmDevice.codePrompt' => 'Zadajte kód zobrazený na zariadení, ktoré sa chce pripojiť k tomuto účtu.',
			'confirmDevice.code' => 'Kód',
			'confirmDevice.lookUp' => 'Vyhľadať',
			'confirmDevice.codeNotFound' => 'Tomuto kódu nezodpovedá žiadna žiadosť. Kódy vypršia po 10 minútach — požiadajte druhé zariadenie o nový.',
			'confirmDevice.linkExpired' => 'Platnosť tohto odkazu vypršala. Požiadajte druhé zariadenie, aby zobrazilo nový QR kód.',
			'confirmDevice.areYouSure' => ({required Object device}) => 'Prepojiť ${device} s týmto účtom?',
			'confirmDevice.unnamedDevice' => 'nepomenované zariadenie',
			'confirmDevice.grantWarning' => 'Bude môcť čítať a meniť každú prevádzku a QSO v tomto účte.',
			'confirmDevice.needsSyncTitle' => 'Toto zariadenie sa ešte nesynchronizuje',
			'confirmDevice.needsSyncText' => 'Zapnite synchronizáciu Ham2K Log Filer a prepojte toto zariadenie s účtom, až potom môže pridať ďalšie.',
			'confirmDevice.malformedRequest' => 'Synchronizačný server poslal žiadosť, ktorú táto aplikácia nedokázala prečítať. Požiadajte druhé zariadenie, aby to skúsilo znova.',
			'confirmDevice.linkIt' => 'Prepojiť zariadenie',
			'switchAccounts.noAccountDetails' => 'Zatiaľ žiadne podrobnosti o účte',
			'switchAccounts.currentAccount' => 'Aktuálny účet',
			'switchAccounts.otherAccounts' => 'Iné účty',
			'switchAccounts.linkToAnother' => 'Prepojiť s iným účtom',
			'switchAccounts.linkWithSibling' => 'Prepojiť s inou aplikáciou Ham2K',
			'switchAccounts.linkWithPolo' => 'Prepojiť s účtom zo staršej verzie',
			'switchAccounts.linkWithSiblingDescription' => 'Máte nainštalovanú inú aplikáciu Ham2K. Prepojte sa s účtom, ktorý sa používa v nej.',
			'switchAccounts.siblingPrompt' => ({required Object app}) => 'Schváľte žiadosť v ${app} a potom sa vráťte sem.',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => 'Znova otvoriť ${app}',
			'switchAccounts.siblingNoGrant' => 'Nefungovalo to? Otvorte ju znova alebo sa vráťte a prepojte sa inak.',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => 'Nepodarilo sa otvoriť ${app}.',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'Platnosť odkazu vypršala a nový je pripravený — znova otvorte ${app}.',
			'switchAccounts.tryAgain' => 'Skúsiť znova',
			'switchAccounts.linkWithQr' => 'Prepojiť pomocou QR kódu',
			'switchAccounts.linkWithQrDescription' => 'Naskenujte ho zo zariadenia, ktoré už účet používa',
			'switchAccounts.linkWithEmail' => 'Prepojiť pomocou e-mailovej adresy',
			'switchAccounts.linkWithEmailDescription' => 'Potvrďte kódom alebo odkazom v e-maile',
			'switchAccounts.enterEmailPrompt' => 'Zadajte e-mailovú adresu účtu, ktorý má toto zariadenie používať.',
			'switchAccounts.emailAddress' => 'E-mailová adresa',
			'switchAccounts.linkAccount' => 'Prepojiť účet',
			'switchAccounts.copiedCode' => 'Kód skopírovaný do schránky',
			'switchAccounts.copyCode' => 'Kopírovať kód',
			'switchAccounts.codePrompt' => ({required Object email}) => 'Otvorte aplikáciu Ham2K na zariadení, ktoré je už prepojené s ${email}, a zadajte tento kód na schválenie žiadosti:',
			'switchAccounts.waitingForConfirmation' => 'Čaká sa na potvrdenie…',
			'switchAccounts.sendEmailInstead' => 'Namiesto toho poslať potvrdzovací e-mail',
			'switchAccounts.emailSent' => ({required Object email}) => 'Na ${email} bol odoslaný e-mail. Otvorte ho a potvrďte žiadosť o prepojenie tohto zariadenia.',
			'switchAccounts.resendEmail' => 'Znova odoslať e-mail',
			'switchAccounts.qrPrompt' => 'Naskenujte tento QR kód zo zariadenia, ktoré je už prepojené s požadovaným účtom — napríklad pomocou aplikácie Ham2K vo vašom telefóne.',
			'switchAccounts.serverUnreachable' => 'Synchronizačný server je nedostupný. Skúste to neskôr znova.',
			'switchAccounts.emailRequired' => 'Zadajte e-mailovú adresu na prepojenie.',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => 'Pre ${email} sa nenašiel žiadny účet.',
			'switchAccounts.serverRejected' => ({required Object error}) => 'Synchronizačný server žiadosť odmietol: ${error}',
			'switchAccounts.noLinkCode' => 'Synchronizačný server nevrátil kód na prepojenie. Skúste to neskôr znova.',
			'switchAccounts.noConfirmationCode' => 'Synchronizačný server neposlal potvrdzovací kód. Skúste to neskôr znova.',
			'switchAccounts.switchNotAccepted' => 'Tento účet prepnutie neprijal. Skúste ho namiesto toho prepojiť pomocou e-mailovej adresy.',
			'switchAccounts.requestFailed' => 'Pri komunikácii so synchronizačným serverom sa niečo pokazilo. Skúste to neskôr znova.',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} QSO', few: '${count} QSOs', other: '${count} QSOs', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} prevádzka', few: '${count} prevádzky', other: '${count} prevádzok', ), 
			'qsonImport.title' => 'Importovať prevádzku QSON',
			'qsonImport.description' => 'Vytvoriť novú prevádzku zo súboru QSON, aký exportuje režim vývojára tu alebo v PoLo.',
			'qsonImport.importing' => ({required Object filename}) => 'Importuje sa ${filename}…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => 'Nepodarilo sa importovať ${filename}: ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'Nepodarilo sa otvoriť súbor na import: ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} nie je text v UTF-8, takže to nie je súbor QSON',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} nie je súbor JSON, takže to nie je súbor QSON',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} neobsahuje prevádzku QSON',
			'qsonImport.busy' => 'Import už prebieha. Pred spustením ďalšieho počkajte, kým sa dokončí.',
			'adifImport.title' => 'Importovať QSOs z ADIF',
			'adifImport.reading' => ({required Object filename}) => 'Číta sa ${filename}…',
			'adifImport.comparing' => ({required Object filename}) => 'Porovnáva sa ${filename} s predchádzajúcimi importmi…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} záznam', few: '${formatted} záznamy', other: '${formatted} záznamov', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${total} záznamov, z toho ${unique} jedinečné QSO', few: '${total} záznamov, z toho ${unique} jedinečné QSOs', other: '${total} záznamov, z toho ${unique} jedinečných QSOs', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} už je vo vašom denníku', few: '${formatted} už sú vo vašom denníku', other: '${formatted} už je vo vašom denníku', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'Tento súbor už bol importovaný ${date}',
			'adifImport.downloadCopy' => 'Stiahnuť ho',
			'adifImport.copyUnavailable' => ({required Object filename}) => 'Kópiu súboru ${filename} sa nepodarilo stiahnuť.',
			'adifImport.noCopyKept' => ({required Object filename}) => 'Kópia súboru ${filename} sa neuchováva.',
			'adifImport.copySaved' => ({required Object location}) => 'Uložené do ${location}',
			'adifImport.copySavedNamed' => ({required Object names}) => 'Uložené: ${names}',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} vymazané z vášho denníka, preto sa znova neimportuje', few: '${formatted} vymazané z vášho denníka, preto sa znova neimportujú', other: '${formatted} vymazaných z vášho denníka, preto sa znova neimportuje', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} QSO neuvádza, s akým volacím znakom bolo urobené', few: '${formatted} QSOs neuvádzajú, s akým volacím znakom boli urobené', other: '${formatted} QSOs neuvádza, s akým volacím znakom boli urobené', ), 
			'adifImport.stationCallLabel' => 'Importovať ich ako',
			'adifImport.stationCallConfirm' => 'Pokračovať',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} sa importuje', few: '${formatted} sa importujú', other: '${formatted} sa importuje', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} nové spojenie', few: '${formatted} nové spojenia', other: '${formatted} nových spojení', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} sa zlúči s existujúcim spojením', few: '${formatted} sa zlúčia s existujúcimi spojeniami', other: '${formatted} sa zlúči s existujúcimi spojeniami', ), 
			'adifImport.showChanges' => 'Zobraziť zmeny',
			'adifImport.hideChanges' => 'Skryť zmeny',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}',
			'adifImport.emptyValue' => '(prázdne)',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} prázdne pole vyplnené', few: '${formatted} prázdne polia vyplnené', other: '${formatted} prázdnych polí vyplnených', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'a ${count} ďalšie spojenie', few: 'a ${formatted} ďalšie spojenia', other: 'a ${formatted} ďalších spojení', ), 
			'adifImport.noReplacements' => 'Nič vo vašom denníku sa nenahradí',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} sa nedá importovať (bez volacieho znaku)', few: '${formatted} sa nedajú importovať (bez volacieho znaku)', other: '${formatted} sa nedá importovať (bez volacieho znaku)', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} si vyžaduje bližšiu kontrolu', few: '${formatted} si vyžadujú bližšiu kontrolu', other: '${formatted} si vyžaduje bližšiu kontrolu', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Referencie a potvrdenia sa nepodarilo prečítať pre ${count} spojenie', few: 'Referencie a potvrdenia sa nepodarilo prečítať pre ${formatted} spojenia', other: 'Referencie a potvrdenia sa nepodarilo prečítať pre ${formatted} spojení', ), 
			'adifImport.partialRefs' => ({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Referencie alebo potvrdenia z ${programs} môžu byť neúplné pre ${count} spojenie', few: 'Referencie alebo potvrdenia z ${programs} môžu byť neúplné pre ${formatted} spojenia', other: 'Referencie alebo potvrdenia z ${programs} môžu byť neúplné pre ${formatted} spojení', ), 
			'adifImport.stackingTypesUnknown' => 'Zlúčené spojenia môžu prísť o referenciu — aktivity neuviedli, ktoré typy sa dajú kombinovať. Aby ste tomu predišli, zrušte import a skúste to znova.',
			'adifImport.nothingToImport' => 'Z tohto súboru sa nedá nič importovať',
			'adifImport.confirm' => 'Importovať',
			'adifImport.importing' => ({required Object filename}) => 'Importuje sa ${filename}…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Importované ${count} spojenie z ${filename}', few: 'Importované ${formatted} spojenia z ${filename}', other: 'Importovaných ${formatted} spojení z ${filename}', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => 'Nepodarilo sa importovať ${filename}: ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} nevyzerá ako súbor ADIF',
			'adifImport.needsManage' => 'Importovať súbory do tejto zdieľanej prevádzky môže iba jej vlastník alebo správca',
			'adifImport.needsAccountManage' => 'Importovať súbory do tohto účtu môže iba jeho vlastník alebo správca',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => 'Upozornenie: tento ADIF obsahuje QSOs od ${calls}, ale ak budete pokračovať, importujú sa ako ${station}.',
			'adifImport.stationCallJoin' => ' a ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} nemá dátum a nedá sa importovať', few: '${formatted} nemajú dátum a nedajú sa importovať', other: '${formatted} nemá dátum a nedá sa importovať', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'Tento súbor zaznamenáva aktiváciu ${refs}.',
			'adifImport.addActivation' => 'Pridať ju do tejto prevádzky',
			'adifImport.recordFailed' => ({required Object filename}) => 'Záznam o importe súboru ${filename} sa nepodarilo uložiť, preto pri opätovnom importe aplikácia neupozorní, že už bol importovaný.',
			'adifImport.shortfall' => ({required Object written, required Object planned}) => 'Uplatniť sa dalo iba ${written} z ${planned} — denník sa zmenil, kým ste sa rozhodovali.',
			'adifImport.busy' => 'Import už prebieha. Pred spustením ďalšieho počkajte, kým sa dokončí.',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename} obsahuje viac ako ${limit} QSOs, čo je maximum, ktoré môže prevádzka naraz importovať.',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename} obsahuje viac ako ${limit} QSOs. Import ADIF do prevádzky slúži na pridanie niekoľkých QSOs, nie na prenesenie veľkého denníka — na to použite zobrazenie Denníky. Ak ste si istí, režim vývojára vám ho umožní importovať aj tak.',
			'adifImport.importAnyway' => 'Napriek tomu importovať',
			'offline.statusOffline' => 'Internet: OFFLINE',
			'offline.statusOnline' => 'Internet: pripojený',
			'offline.noRoute' => 'Žiadne sieťové pripojenie.',
			'offline.unreachable' => 'Sieť funguje, ale žiadny server neodpovedá — často to znamená, že v prehliadači čaká prihlasovacia stránka.',
			'offline.reachable' => 'Všetky služby odpovedajú podľa očakávania.',
			'offline.whatStops' => 'Vyhľadávanie, spoty a súbory s údajmi sú pozastavené. Logovanie a synchronizácia v blízkosti nie.',
			'offline.servicesTitle' => 'Služby',
			'offline.noServices' => 'Zatiaľ sa neozvala žiadna služba.',
			'offline.lastSuccess' => ({required Object when}) => 'Naposledy odpovedala pred ${when}',
			'offline.neverSucceeded' => 'Zatiaľ neodpovedala',
			'offline.nextAttempt' => ({required Object when}) => 'Ďalší pokus za ${when}',
			'offline.nextAttemptNow' => 'Ďalší pokus je na rade',
			'offline.retry' => 'Skúsiť znova teraz',
			'offline.retrying' => 'Skúša sa…',
			'offline.retryReached' => 'Opäť online.',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'Stále bez odpovede.',
			'offline.retryNotAttempted' => 'Momentálne nie je čo odoslať.',
			'offline.retryThrottled' => 'Práve sa to skúšalo — chvíľu počkajte.',
			'offline.retryDisabled' => 'Synchronizácia je vypnutá, takže nie je čím overiť pripojenie.',
			'offline.syncService' => 'Ham2K LoFi Sync',
			'offline.retryInFlight' => 'Už sa to skúša — vydržte.',
			'exportSettings.defaultsDescription' => 'Základné nastavenia pre všetky exporty so samostatnými šablónami názvu súboru a titulu pre referenčné aktivity a ostatné aktivity. Každý typ exportu môže mať svoje predvolené hodnoty alebo vlastné nastavenia.',
			'exportSettings.referenceActivities' => 'Referenčné aktivity',
			'exportSettings.otherActivities' => 'Ostatné aktivity',
			'exportSettings.adifFields' => 'ADIF polia',
			'exportSettings.loadFailed' => 'Nastavenia exportu sa nepodarilo načítať.',
			'exportSettings.retry' => 'Skúsiť znova',
			'exportSettings.compactFileNamesDescriptionOn' => 'Používajú sa krátke názvy súborov, napríklad N0CALL@US-1234-20260715.adi.',
			'exportSettings.compactFileNamesDescriptionOff' => 'Používajú sa popisné názvy súborov, napríklad 2026-07-15 N0CALL at US-1234.adi.',
			'exportSettings.includePrivateDataDescriptionOn' => 'Do ADIF súborov sa zahŕňajú mená, adresy, e-maily, poznámky a presné polohy.',
			'exportSettings.includePrivateDataDescriptionOff' => 'Vynechávajú sa mená, adresy, e-maily a poznámky; polohy sa obmedzujú na 6-miestne lokátory.',
			'exportSettings.includeLookupDataDescriptionOn' => 'Zahŕňajú sa informácie zo služieb vyhľadávania volacích znakov.',
			'exportSettings.includeLookupDataDescriptionOff' => 'Vynechávajú sa informácie zo služieb vyhľadávania volacích znakov; ručne zadané hodnoty zostávajú.',
			'exportSettings.customTemplatesDescriptionOn' => 'Vaše vlastné šablóny sú aktívne a dajú sa upraviť nižšie.',
			'exportSettings.customTemplatesDescriptionOff' => 'Aktívne sú predvolené šablóny. Vaše vlastné šablóny zostávajú uložené na neskôr.',
			'exportSettings.type' => 'Typ exportu',
			'exportSettings.defaults' => 'Predvolené',
			'exportSettings.includeLookupData' => 'Zahrnúť údaje z vyhľadávania',
			'exportSettings.customTemplates' => 'Vlastné šablóny',
			'exportSettings.filenameTemplate' => 'Šablóna názvu súboru',
			'exportSettings.compactFilenameTemplate' => 'Šablóna krátkeho názvu súboru',
			'exportSettings.titleTemplate' => 'Šablóna titulu',
			'exportSettings.adifNotesTemplate' => 'ADIF QSO poznámky',
			'exportSettings.adifCommentTemplate' => 'ADIF QSO komentáre',
			'exportSettings.adifQslMessageTemplate' => 'ADIF QSL správa',
			'exportSettings.shared' => 'Nastavenia platia pre každé rozšírenie, ktoré používa tento typ exportu.',
			'templateEditor.previewLabel' => 'Náhľad:',
			'templateEditor.reset' => 'Resetovať',
			'templateEditor.docs' => 'Dokumentácia šablón',
			'templateEditor.preview' => 'Ukážkový náhľad',
			'templateEditor.reference' => 'Príručka šablón',
			'templateEditor.attributes' => 'Atribúty k dispozícii',
			'templateEditor.filters' => 'Filtre',
			'templateEditor.flowControl' => 'Riadenie toku',
			'templateEditor.unavailable' => 'Náhľad nie je k dispozícii, kým nie sú rozšírenia pripravené.',
			'templateEditor.empty' => '(prázdny výstup)',
			'fileOpen.dropHint' => 'Presuňte súbor sem',
			'fileOpen.chooseTitle' => ({required Object filename}) => 'Otvoriť ${filename}',
			'fileOpen.cannotOpen' => ({required Object filename}) => 'Nemožno otvoriť ${filename}',
			'fileOpen.cannotOpenDetail' => 'Obsah tohto súboru sme nerozpoznali',
			'fileOpen.installExtension' => 'Nainštalovať rozšírenie',
			'fileOpen.importKeyboardShortcuts' => 'Importovať ako sadu klávesových skratiek',
			'fileOpen.importCwMessages' => 'Importovať ako sadu CW správ',
			'fileOpen.importVoiceMessages' => 'Importovať ako sadu hlasových správ',
			'fileOpen.importTheme' => 'Importovať ako tému',
			'fileOpen.importIntoLogs' => 'Importovať do Denníkov',
			'fileOpen.importInto' => ({required Object name}) => 'Importovať do ${name}',
			'fileOpen.importAsOperation' => 'Importovať ako novú prevádzku',
			'fileOpen.importLayoutInto' => ({required Object view}) => 'Importovať ako rozloženie ${view}',
			'fileOpen.importChaseClaims' => 'Importovať do Lovu',
			'sharedOperations.joined' => 'Pripojili ste sa k zdieľanej prevádzke',
			'sharedOperations.joinedFor' => ({required Object owner}) => 'Pripojili ste sa k zdieľanej prevádzke pre ${owner}',
			'sharedOperations.asked' => 'Požiadali ste o pripojenie. Rozhodne vlastník alebo správca',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => 'Požiadali ste o pripojenie k ${title}. Rozhodne ${owner} alebo správca',
			'sharedOperations.unknownCode' => 'Žiadna zdieľaná prevádzka nemá tento kód na pripojenie',
			'sharedOperations.removed' => 'Toto zariadenie bolo z tejto prevádzky odstránené',
			'sharedOperations.rateLimited' => 'Príliš veľa pokusov. Skúste to neskôr znova',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Príliš veľa pokusov. Skúste to znova za ${count} minútu', few: 'Príliš veľa pokusov. Skúste to znova za ${count} minúty', other: 'Príliš veľa pokusov. Skúste to znova za ${count} minút', ), 
			'sharedOperations.ownOperation' => 'Toto je jedna z vašich prevádzok',
			'sharedOperations.unexpected' => 'Nepodarilo sa pripojiť: odpoveď nebola zrozumiteľná',
			'sharedOperations.noAccount' => 'Ak sa chcete pripojiť k zdieľanej prevádzke, zapnite synchronizáciu v Nastaveniach',
			'sharedOperations.failed' => ({required Object error}) => 'Nepodarilo sa pripojiť: ${error}',
			'sharedOperations.unavailable' => 'Na pripojenie sa nepodarilo spojiť so synchronizačným serverom',
			'sharedOperations.noNearby' => 'Žiadne zariadenie v blízkosti nemá tento kód na pripojenie a synchronizačný server je nedostupný',
			'sharedOperations.request' => ({required Object call}) => '${call} žiada o pripojenie',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call} žiada o pripojenie k ${title}',
			'sharedOperations.requestOpen' => 'Otvoriť',
			'sharedOperations.joinedTo' => ({required Object title}) => 'Pripojili ste sa k ${title}',
			'sharedOperations.declinedFor' => ({required Object owner}) => 'Vaša žiadosť o pripojenie k zdieľanej prevádzke ${owner} bola zamietnutá',
			'sharedOperations.declined' => 'Vaša žiadosť o pripojenie k zdieľanej prevádzke bola zamietnutá',
			'sharedOperations.recoverFrom' => ({required Object title, required Object device}) => 'Obnoviť ${title} zo zariadenia ${device}?',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => 'Obnoviť svoju zdieľanú prevádzku zo zariadenia ${device}?',
			'sharedOperations.recover' => 'Obnoviť',
			'sharedOperations.recoverLater' => 'Teraz nie',
			'sharedOperations.proposed.kept' => ({required Object title}) => 'Členovia uchovali ${title}, kým boli vaše zariadenia nedostupné',
			'sharedOperations.proposed.keptAny' => 'Členovia uchovali jednu z vašich zdieľaných prevádzok, kým boli vaše zariadenia nedostupné',
			'sharedOperations.proposed.review' => 'Skontrolovať',
			'sharedOperations.proposed.title' => 'Čo členovia uchovali',
			'sharedOperations.proposed.body' => 'Kým boli vaše zariadenia nedostupné, zariadenia členov uchovali túto zdieľanú prevádzku. Prijatím ju pridáte do svojich denníkov so všetkým, čo uchovali.',
			'sharedOperations.proposed.station' => ({required Object call}) => 'Stanica: ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${count} spojenie', few: '${count} spojenia', other: '${count} spojení', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => 'Uchovali ${calls}',
			'sharedOperations.proposed.accept' => 'Prijať',
			'sharedOperations.proposed.unreadable' => 'Nepodarilo sa načítať, čo členovia uchovali. Skúste to neskôr znova',
			'sharedOperations.proposed.gone' => 'Na túto prevádzku už nič nečaká',
			'sharedOperations.proposed.notTaken' => 'Túto prevádzku sa nepodarilo pridať do vašich denníkov',
			'sharedOperations.proposed.noRecord' => 'Členovia uchovali spojenia, ale nie samotnú prevádzku. Skúste to znova, keď sa zosynchronizujú',
			'sharedOperations.ended.offer' => ({required Object title}) => 'Skončila sa ${title}. Ponechať si kópiu vo svojich denníkoch?',
			'sharedOperations.ended.offerAny' => 'Zdieľaná prevádzka sa skončila. Ponechať si kópiu vo svojich denníkoch?',
			'sharedOperations.ended.keep' => 'Ponechať kópiu',
			'sharedOperations.ended.noThanks' => 'Nie, ďakujem',
			'sharedOperations.ended.notKept' => ({required Object title}) => 'Kópiu ${title} sa nepodarilo ponechať. Skúsiť znova?',
			'sharedOperations.ended.untitled' => 'zdieľaná prevádzka',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => 'Z tohto zariadenia bola odstránená ${title}: jej zdieľanie sa skončilo',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => 'Z tohto zariadenia bola odstránená ${title}: boli ste z nej odstránený',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => 'Z tohto zariadenia bola odstránená ${title}: opustili ste ju',
			'sharedOperations.noAnswer' => 'Zariadenie v blízkosti s týmto kódom na pripojenie neodpovedalo. Skúste to znova',
			'sharedOperations.refused.title' => 'Zmena nebola uložená',
			'sharedOperations.refused.sharingEnded' => 'Táto zdieľaná prevádzka sa skončila. Stále ju môžete čítať, ale nie meniť',
			'sharedOperations.refused.notAdmitted' => 'Toto zariadenie sa momentálne nezúčastňuje tejto zdieľanej prevádzky, takže ju nemôže meniť',
			'sharedOperations.refused.noMaker' => 'Na zapisovanie do tejto zdieľanej prevádzky musí byť synchronizácia zapnutá a pripojená k vášmu účtu',
			'sharedOperations.refused.viewOnly' => 'Túto zdieľanú prevádzku si môžete prezerať, ale nemôžete do nej zapisovať',
			'sharedOperations.refused.notOwnContact' => 'V tejto zdieľanej prevádzke môžete meniť iba spojenia zapísané týmto zariadením',
			'sharedOperations.refused.needsManage' => 'To môže zmeniť iba vlastník alebo správca tejto zdieľanej prevádzky',
			'sharedOperations.refused.needsOwner' => 'To môže zmeniť iba vlastník tejto zdieľanej prevádzky',
			'diagInfo.title' => 'Diagnostické informácie',
			'diagInfo.gathering' => 'Zhromažďovanie diagnostických informácií…',
			'diagInfo.copy' => 'Kopírovať',
			'diagInfo.copied' => 'Diagnostické informácie skopírované do schránky',
			'diagInfo.send' => 'Odoslať na server',
			'diagInfo.sent' => 'Odoslané. Ďakujeme!',
			'diagInfo.notSent' => 'Tento build nedokáže odosielať hlásenia. Namiesto toho skopírujte text a pošlite nám ho',
			'diagInfo.sendFailed' => 'Nepodarilo sa odoslať. Namiesto toho skopírujte text a pošlite nám ho',
			'diagInfo.offline' => 'Ste offline. Namiesto toho skopírujte text a pošlite nám ho',
			'diagInfo.copyFailed' => 'Nepodarilo sa skopírovať. Namiesto toho označte text a skopírujte ho',
			'wrapped.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.close' => 'Zavrieť Wrapped',
			'wrapped.previous' => 'Predchádzajúca snímka',
			'wrapped.next' => 'Ďalšia snímka',
			'wrapped.shareMessage' => ({required Object year}) => 'Môj rok ${year} v éteri s Ham2K Power Logger #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'Snímku sa nepodarilo zdieľať. Skúste to znova.',
			'wrapped.saveFailed' => ({required Object error}) => 'Snímku sa nepodarilo uložiť: ${error}',
			'wrapped.copyFailed' => 'Schránka obrázok neprijala. Skúste to znova.',
			'wrapped.footer.whose' => ({required Object call}) => '${call}',
			'wrapped.intro.kicker' => 'Váš rok',
			'wrapped.intro.onTheAir' => 'v éteri',
			'wrapped.intro.counting' => ({required Object percent}) => 'Ladenie… ${percent}%',
			'wrapped.intro.error' => 'Váš denník sa nepodarilo načítať',
			'wrapped.intro.notEnough' => ({required Object count, required Object year}) => 'Wrapped potrebuje ${count} QSOs v roku ${year}',
			'wrapped.intro.swipe' => 'Potiahnite nahor a rozbaľte svoj rok!',
			'wrapped.intro.swipeDesktop' => 'Posuňte nadol a rozbaľte svoj rok!',
			'wrapped.totals.kicker' => 'Tento rok ste zapísali',
			'wrapped.totals.qsos' => 'QSOs',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'v ${fmtCount} prevádzke', few: 'v ${fmtCount} prevádzkach', other: 'v ${fmtCount} prevádzkach', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'počas ${fmtCount} dňa', few: 'počas ${fmtCount} rôznych dní', other: 'počas ${fmtCount} rôznych dní', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'viac ako hodinu v éteri', few: 'viac ako ${fmtCount} hodiny v éteri', other: 'viac ako ${fmtCount} hodín v éteri', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'viac ako minútu v éteri', few: 'viac ako ${fmtCount} minúty v éteri', other: 'viac ako ${fmtCount} minút v éteri', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'každú minútu', few: 'každé ${fmtCount} minúty', other: 'každých ${fmtCount} minút', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'každú hodinu', few: 'každé ${fmtCount} hodiny', other: 'každých ${fmtCount} hodín', ), 
			'wrapped.totals.every' => ({required Object every}) => 'To je jedno QSO ${every},',
			'wrapped.totals.allYear' => 'celý rok.',
			'wrapped.bandsModes.kicker' => 'Vaším domovom na stupnici bolo',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${freq} · ${fmtCount} QSO', few: '${freq} · ${fmtCount} QSOs', other: '${freq} · ${fmtCount} QSOs', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${fmtCount} CW QSO z vás robí', few: '${fmtCount} CW QSOs z vás robia', other: '${fmtCount} CW QSOs z vás robí', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${fmtCount} Phone QSO z vás robí', few: '${fmtCount} Phone QSOs z vás robia', other: '${fmtCount} Phone QSOs z vás robí', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${fmtCount} digitálne QSO z vás robí', few: '${fmtCount} digitálne QSOs z vás robia', other: '${fmtCount} digitálnych QSOs z vás robí', ), 
			'wrapped.bandsModes.cwPersona' => 'znalca CW',
			'wrapped.bandsModes.phonePersona' => 'hlas éteru',
			'wrapped.bandsModes.dataPersona' => 'digitálneho zaklínača',
			'wrapped.activations.kicker' => 'Vyrazili ste von a aktivovali ste',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'v ${fmtCount} kompletnej aktivácii ${program}', few: 'v ${fmtCount} kompletných aktiváciách ${program}', other: 'v ${fmtCount} kompletných aktiváciách ${program}', ), 
			'wrapped.activations.favorite' => 'Vaše obľúbené miesto',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${fmtCount} aktivácia', few: '${fmtCount} aktivácie', other: '${fmtCount} aktivácií', ), 
			'wrapped.hunting.kicker' => 'Z druhej strany ste lovili',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'v ${fmtCount} ${program} QSO', few: 'v ${fmtCount} ${program} QSOs', other: 'v ${fmtCount} ${program} QSOs', ), 
			'wrapped.hunting.favorite' => 'Miesto, kam ste sa stále vracali',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${fmtCount} QSO', few: '${fmtCount} QSOs', other: '${fmtCount} QSOs', ), 
			'wrapped.programRefs' => ({required Object unit, required Object program}) => '${unit} ${program}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'park', few: 'parky', other: 'parkov', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'vrchol', few: 'vrcholy', other: 'vrcholov', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'chránené územie', few: 'chránené územia', other: 'chránených území', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'vrchol', few: 'vrcholy', other: 'vrcholov', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'bunker', few: 'bunkre', other: 'bunkrov', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'maják', few: 'majáky', other: 'majákov', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'maják', few: 'majáky', other: 'majákov', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'hrad', few: 'hrady', other: 'hradov', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'hrad', few: 'hrady', other: 'hradov', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'hrad', few: 'hrady', other: 'hradov', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'jazero', few: 'jazerá', other: 'jazier', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'silo', few: 'silá', other: 'síl', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'vežu', few: 'veže', other: 'veží', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'mlyn', few: 'mlyny', other: 'mlynov', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'miesto', few: 'miesta', other: 'miest', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'gminu', few: 'gminy', other: 'gmín', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'referenciu', few: 'referencie', other: 'referencií', ), 
			'wrapped.people.kicker' => 'Urobili ste',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'stanicu', few: 'rôzne stanice', other: 'rôznych staníc', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => '${fmtCount} z nich iba raz',
			'wrapped.people.bestie' => 'Váš najlepší kamarát v éteri',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${fmtCount} spoločné QSO', few: '${fmtCount} spoločné QSOs', other: '${fmtCount} spoločných QSOs', ), 
			'wrapped.people.regulars' => 'Aj na vašej rýchlej voľbe',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: '${fmtCount} QSO', few: '${fmtCount} QSOs', other: '${fmtCount} QSOs', ), 
			'wrapped.dxcc.kicker' => 'Vaše signály dosiahli',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'DXCC entitu', few: 'DXCC entity', other: 'DXCC entít', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'na ${fmtCount} kontinente', few: 'na ${fmtCount} kontinentoch', other: 'na ${fmtCount} kontinentoch', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => '${fmtCount} nových vo vašom denníku',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 'a ${fmtCount} ďalších',
			'wrapped.dxcc.mostWorked' => 'Najčastejšie urobené',
			'wrapped.map.kicker' => 'Kam dopadli vaše QSOs',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'lokátor', few: 'lokátory', other: 'lokátorov', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'v ${fmtCount} Maidenhead poli', few: 'v ${fmtCount} Maidenhead poliach', other: 'v ${fmtCount} Maidenhead poliach', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'a vysielali ste z ${fmtCount} lokátora', few: 'a vysielali ste z ${fmtCount} lokátorov', other: 'a vysielali ste z ${fmtCount} lokátorov', ), 
			'wrapped.distance.kicker' => 'Vaše signály precestovali',
			'wrapped.distance.km' => 'kilometrov',
			'wrapped.distance.miles' => 'míľ',
			'wrapped.distance.moon' => ({required Object fmtCount}) => 'To je ako ${fmtCount}-krát na Mesiac',
			'wrapped.distance.laps' => ({required Object fmtCount}) => 'To je ako ${fmtCount}-krát okolo Zeme',
			'wrapped.distance.partLap' => ({required Object percent}) => 'To je ${percent}% cesty okolo Zeme',
			'wrapped.distance.longest' => 'Vaše najdlhšie QSO dosiahlo',
			'wrapped.time.kicker' => 'Vaše prevádzkové hodiny prezrádzajú',
			'wrapped.time.nightOwl' => 'Nočná sova',
			'wrapped.time.nightOwlLine' => 'Po zotmení sú pásma lepšie',
			'wrapped.time.earlyBird' => 'Ranná hliadka',
			'wrapped.time.earlyBirdLine' => 'V éteri ešte pred raňajkami',
			'wrapped.time.lunchBreak' => 'Obedňajší operátor',
			'wrapped.time.lunchBreakLine' => 'Sendvič v jednej ruke, mikrofón v druhej',
			'wrapped.time.weekendWarrior' => 'Víkendový bojovník',
			'wrapped.time.weekendWarriorLine' => 'Soboty a nedele patria rádiu',
			'wrapped.time.anytime' => 'Nonstop operátor',
			'wrapped.time.anytimeLine' => 'Každá hodina je dobrá na rádio',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Najlepšia hodina: ${fmtCount} QSO, ${date} o ${time}', few: 'Najlepšia hodina: ${fmtCount} QSOs, ${date} o ${time}', other: 'Najlepšia hodina: ${fmtCount} QSOs, ${date} o ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(count, one: 'Najrušnejší deň: ${date}, ${fmtCount} QSO', few: 'Najrušnejší deň: ${date}, ${fmtCount} QSOs', other: 'Najrušnejší deň: ${date}, ${fmtCount} QSOs', ), 
			'wrapped.endings.kicker' => 'Urobili ste volacie znaky končiace na',
			'wrapped.endings.kickerAll' => 'Volacie znaky končiace na každé písmeno,',
			'wrapped.endings.aToZ' => 'od A po Z',
			'wrapped.endings.ofLetters' => ({required Object total}) => 'z ${total} písmen',
			'wrapped.endings.all' => 'Úplne všetky.',
			'wrapped.endings.missing' => ({required Object letters}) => 'Stále chýba: ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => 'Zostáva nájsť písmen: ${fmtCount}',
			'wrapped.endings.nextYear' => 'Je čo loviť aj budúci rok',
			'wrapped.support.weWantTo' => 'Chceme vám',
			'wrapped.support.thankYou' => 'Poďakovať',
			'wrapped.support.trusting' => 'za to, že ste Ham2K zverili všetky tie QSOs!',
			'wrapped.support.isSupporter' => ({required Object year}) => 'a ďakujeme, že ste podporovateľom v roku ${year}!',
			'wrapped.support.moreHelp' => 'Ďalšia pomoc nám však vždy príde vhod, aby tento projekt mohol pokračovať.',
			'wrapped.support.isSubscriber' => 'a ďakujeme, že máte predplatné!',
			'wrapped.support.badgeToo' => ({required Object year}) => 'Chcete aj odznak za rok ${year}?',
			'wrapped.support.lastChance' => ({required Object year}) => 'Toto je vaša posledná šanca získať odznak za rok ${year}',
			'wrapped.support.openSource' => 'Táto aplikácia je bezplatná a Open Source.',
			'wrapped.support.relyOnYou' => 'Spoliehame sa na podporu používateľov, ako ste vy, aby tento projekt mohol pokračovať!',
			'wrapped.support.sharingHelps' => 'Dnes nie? Pomôže aj zdieľanie vášho Wrapped.',
			'wrapped.support.become' => ({required Object year}) => 'Stať sa podporovateľom na rok ${year}',
			'wrapped.support.contributeMore' => 'Prispieť viac',
			'wrapped.notice.title' => 'Je čas zamyslieť sa',
			'wrapped.notice.text' => ({required Object year}) => 'nad vaším rokom ${year}',
			'wrapped.notice.go' => 'Poďme na to!',
			'wrapped.settingsRow.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.settingsRow.description' => 'Váš rádioamatérsky rok!',
			_ => null,
		};
	}
}
