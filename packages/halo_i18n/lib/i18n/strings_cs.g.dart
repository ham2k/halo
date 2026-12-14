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
class TranslationsCs extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsCs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.cs,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <cs>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsCs _root = this; // ignore: unused_field

	@override 
	TranslationsCs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsCs(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$cs common = _Translations$common$cs._(_root);
	@override late final _Translations$onboarding$cs onboarding = _Translations$onboarding$cs._(_root);
	@override late final _Translations$startScreen$cs startScreen = _Translations$startScreen$cs._(_root);
	@override late final _Translations$testerOverlay$cs testerOverlay = _Translations$testerOverlay$cs._(_root);
	@override late final _Translations$extensionsPanel$cs extensionsPanel = _Translations$extensionsPanel$cs._(_root);
	@override late final _Translations$home$cs home = _Translations$home$cs._(_root);
	@override late final _Translations$chase$cs chase = _Translations$chase$cs._(_root);
	@override late final _Translations$dialogs$cs dialogs = _Translations$dialogs$cs._(_root);
	@override late final _Translations$operation$cs operation = _Translations$operation$cs._(_root);
	@override late final _Translations$map$cs map = _Translations$map$cs._(_root);
	@override late final _Translations$mapsView$cs mapsView = _Translations$mapsView$cs._(_root);
	@override late final _Translations$activitiesView$cs activitiesView = _Translations$activitiesView$cs._(_root);
	@override late final _Translations$loggingControls$cs loggingControls = _Translations$loggingControls$cs._(_root);
	@override late final _Translations$formChrome$cs formChrome = _Translations$formChrome$cs._(_root);
	@override late final _Translations$qsoEditForm$cs qsoEditForm = _Translations$qsoEditForm$cs._(_root);
	@override late final _Translations$qsoList$cs qsoList = _Translations$qsoList$cs._(_root);
	@override late final _Translations$loggingPanel$cs loggingPanel = _Translations$loggingPanel$cs._(_root);
	@override late final _Translations$fyi$cs fyi = _Translations$fyi$cs._(_root);
	@override late final _Translations$callInfo$cs callInfo = _Translations$callInfo$cs._(_root);
	@override late final _Translations$settings$cs settings = _Translations$settings$cs._(_root);
	@override late final _Translations$commands$cs commands = _Translations$commands$cs._(_root);
	@override late final _Translations$commandDialog$cs commandDialog = _Translations$commandDialog$cs._(_root);
	@override late final _Translations$sets$cs sets = _Translations$sets$cs._(_root);
	@override late final _Translations$themes$cs themes = _Translations$themes$cs._(_root);
	@override late final _Translations$keyboardShortcuts$cs keyboardShortcuts = _Translations$keyboardShortcuts$cs._(_root);
	@override late final _Translations$expiredBuild$cs expiredBuild = _Translations$expiredBuild$cs._(_root);
	@override late final _Translations$staleness$cs staleness = _Translations$staleness$cs._(_root);
	@override late final _Translations$spotting$cs spotting = _Translations$spotting$cs._(_root);
	@override late final _Translations$dataFiles$cs dataFiles = _Translations$dataFiles$cs._(_root);
	@override late final _Translations$updates$cs updates = _Translations$updates$cs._(_root);
	@override late final _Translations$extensionService$cs extensionService = _Translations$extensionService$cs._(_root);
	@override late final _Translations$gpsFollower$cs gpsFollower = _Translations$gpsFollower$cs._(_root);
	@override late final _Translations$operationLocationScreen$cs operationLocationScreen = _Translations$operationLocationScreen$cs._(_root);
	@override late final _Translations$versionLabel$cs versionLabel = _Translations$versionLabel$cs._(_root);
	@override late final _Translations$notices$cs notices = _Translations$notices$cs._(_root);
	@override late final _Translations$syncAccount$cs syncAccount = _Translations$syncAccount$cs._(_root);
	@override late final _Translations$deepLink$cs deepLink = _Translations$deepLink$cs._(_root);
	@override late final _Translations$confirmDevice$cs confirmDevice = _Translations$confirmDevice$cs._(_root);
	@override late final _Translations$switchAccounts$cs switchAccounts = _Translations$switchAccounts$cs._(_root);
	@override late final _Translations$qsonImport$cs qsonImport = _Translations$qsonImport$cs._(_root);
	@override late final _Translations$adifImport$cs adifImport = _Translations$adifImport$cs._(_root);
	@override late final _Translations$offline$cs offline = _Translations$offline$cs._(_root);
	@override late final _Translations$exportSettings$cs exportSettings = _Translations$exportSettings$cs._(_root);
	@override late final _Translations$templateEditor$cs templateEditor = _Translations$templateEditor$cs._(_root);
	@override late final _Translations$fileOpen$cs fileOpen = _Translations$fileOpen$cs._(_root);
	@override late final _Translations$sharedOperations$cs sharedOperations = _Translations$sharedOperations$cs._(_root);
	@override late final _Translations$diagInfo$cs diagInfo = _Translations$diagInfo$cs._(_root);
	@override late final _Translations$wrapped$cs wrapped = _Translations$wrapped$cs._(_root);
}

// Path: common
class _Translations$common$cs extends Translations$common$en {
	_Translations$common$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get save => 'Uložit';
	@override String get ok => 'OK';
	@override String get cancel => 'Zrušit';
	@override String get delete => 'Smazat';
	@override String get create => 'Vytvořit';
	@override String get error => 'Chyba';
	@override String get close => 'Zavřít';
	@override String get done => 'Hotovo';
	@override String get revert => 'Vrátit zpět';
	@override String get callsign => 'Volací značka';
	@override String get clear => 'Vymazat';
	@override String get dismiss => 'Zavřít';
	@override String get copyDetails => 'Kopírovat podrobnosti';
	@override String get expand => 'Rozbalit';
	@override String get collapse => 'Sbalit';
	@override late final _Translations$common$list$cs list = _Translations$common$list$cs._(_root);
}

// Path: onboarding
class _Translations$onboarding$cs extends Translations$onboarding$en {
	_Translations$onboarding$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => 'Vítejte v Ham2K Power Logger!';
	@override String get welcomeBody => 'Máme několik otázek, které nám pomohou aplikaci lépe přizpůsobit vašim potřebám.';
	@override String get skip => 'Přeskočit';
	@override String get kContinue => 'Pokračovat';
	@override String get back => 'Zpět';
	@override String get next => 'Další';
	@override String get done => 'Hotovo';
	@override String get callsignTitle => 'Jaká je vaše volací značka?';
	@override String get callsignBody => 'Aby pro vás byla tato aplikace užitečná, potřebujete radioamatérskou koncesi';
	@override String get callsignLabel => 'Volací značka operátora';
	@override String get alreadyHaveAccount => 'Už máte účet?';
	@override String get foundSiblingTitle => 'Propojit existující účet?';
	@override String foundSiblingBody({required Object app}) => 'Na tomto zařízení jsme našli aplikaci ${app}. Propojte tuto aplikaci se stejným účtem a vaše volací značka i logy se přenesou.';
	@override String get foundPoloBody => 'Na tomto zařízení jsme našli starší verzi Ham2K Portable Logger. Propojte tuto aplikaci se stejným účtem a vaše volací značka i logy se přenesou.';
	@override String get foundSiblingsBody => 'Na tomto zařízení jsme našli další aplikace Ham2K. Propojte tuto aplikaci s účtem některé z nich a vaše volací značka i logy se přenesou.';
	@override String linkWithApp({required Object app}) => 'Propojit s aplikací ${app}';
	@override String get linkWithPolo => 'Propojit s účtem ve starší verzi';
	@override String get setUpFresh => 'Začít načisto';
	@override String get activitiesTitle => 'Oblíbené aktivity';
	@override String get activitiesBody => 'Zajímá vás některý z těchto oblíbených aktivačních programů?';
	@override String get activitiesFooter => '(Další možnosti najdete v Nastavení)';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'Synchronizace v cloudu';
	@override String get syncBody => 'Ham2K Log Filer uchovává zálohu vašich logů v cloudu a synchronizuje je mezi všemi zařízeními, na kterých používáte aplikace Ham2K.';
	@override String get syncPricing => 'Je to zdarma! S placeným předplatným to ale bude rychlejší.';
	@override String get syncLabel => 'Povolit synchronizaci v cloudu';
	@override String get syncOffWarning => 'VAROVÁNÍ: zvyšuje to riziko ztráty dat operací, například při selhání nebo ztrátě zařízení.';
	@override String get notNow => 'Teď ne';
	@override String get consentTitle => 'Data a soukromí';
	@override String get consentUsageBody => 'Abychom mohli aplikaci vylepšovat, rádi bychom sbírali údaje o výkonu, pádech a používání aplikace.';
	@override String get consentUsageLabel => 'Sdílet údaje o používání aplikace';
	@override String get consentOperationBody => 'Některé funkce mohou sdílet údaje o vašich operacích s ostatními uživateli. Kdykoli to můžete vypnout.';
	@override String get consentOperationLabel => 'Sdílet údaje o operacích';
	@override String get finishingSetupTitle => 'Dokončování nastavení…';
	@override String get finishingSetup => 'Stahování referenčních dat…';
}

// Path: startScreen
class _Translations$startScreen$cs extends Translations$startScreen$en {
	_Translations$startScreen$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get credits => 'od KI2D a přátel';
}

// Path: testerOverlay
class _Translations$testerOverlay$cs extends Translations$testerOverlay$en {
	_Translations$testerOverlay$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get tape => 'POZOR: VE VÝSTAVBĚ';
	@override String get warningTitle => 'Na této aplikaci se stále pracuje';
	@override String get warningBody => 'Většina funkcí má nerovný povrch a všude hrozí zakopnutí. Kontrolujte prosím pravidelně aktualizace.';
	@override String whatsNew({required Object build}) => 'Co je nového v buildu ${build}';
	@override String get thanks => 'Děkujeme, že riskujete svůj log, abyste nám pomohli tuto aplikaci vylepšit!';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$cs extends Translations$extensionsPanel$en {
	_Translations$extensionsPanel$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'Aktivity';
	@override String get categoryAward => 'Diplomy';
	@override String get categoryContest => 'Závody';
	@override String get categoryLookup => 'Vyhledávání volacích značek';
	@override String get categorySpots => 'Zdroje spotů';
	@override String get categoryDashboard => 'Panely přehledu';
	@override String get categoryIntegration => 'Integrace';
	@override String get categoryOther => 'Ostatní rozšíření';
	@override String get searchHint => 'Hledat rozšíření';
	@override String get applying => 'Aktivace změn rozšíření, chvíli to potrvá…';
	@override String get noMatches => 'Žádné rozšíření neodpovídá vašemu hledání';
	@override String get installFromFile => 'Nainstalovat ze souboru…';
	@override String installVersion({required Object version}) => 'Verze ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => 'Snímek obrazovky ${n} z ${count}';
	@override String get aboutSection => 'O tomto rozšíření';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => 'Předchozí snímek obrazovky';
	@override String get nextScreenshot => 'Další snímek obrazovky';
	@override String get screenshotUnavailable => 'Snímek obrazovky není k dispozici';
	@override String get canReach => 'Toto rozšíření může kontaktovat';
	@override String canHoldConnection({required Object host}) => '${host}, přes trvalé připojení';
	@override String get canHoldLocalConnection => 'Zařízení ve vaší místní síti, přes trvalé připojení';
	@override String canHearProgram({required Object program}) => 'Program ${program} ve vaší místní síti, aby naslouchalo tomu, co odesílá';
	@override String canSendProgram({required Object program}) => 'Program ${program} ve vaší místní síti, aby mu posílalo zprávy';
	@override String canHearAndSendProgram({required Object program}) => 'Program ${program} ve vaší místní síti, aby naslouchalo tomu, co odesílá, a posílalo mu zprávy';
	@override String get canUseLocation => 'Vaši polohu';
	@override String get canReadRadio => 'Vaše rádio, anténní přepínače a rotátory, aby četlo jejich nastavení';
	@override String get canControlRadio => 'Vaše rádio, anténní přepínače a rotátory, aby je ovládalo a vysílalo — ladění, výkon, CW, hlasové paměti, PTT, antény a natočení';
	@override String get canCommandRadioRaw => 'Vaše rádio, aby mu posílalo libovolné příkazy v jeho vlastním protokolu — včetně těch, které vysílají nebo mění jeho nastavení';
	@override String get canReadCluster => 'DX cluster, pod vaším přihlášením, aby četlo, co odesílá';
	@override String get canSpotCluster => 'DX cluster, pod vaším přihlášením, aby posílalo spoty vaším jménem';
	@override String get canCommandCluster => 'DX cluster, pod vaším přihlášením, aby mu vaším jménem posílalo libovolné příkazy';
	@override String get canSetUserAgent => 'Představovat se serverům pod vlastním jménem';
	@override String get canChangeSettings => 'Vaše nastavení, aby mohlo kterékoli z nich měnit, svými příkazy i samo od sebe; svými příkazy také režim vývojáře a experimenty';
	@override String get canControlLayouts => 'Vaše rozložení, aby mezi nimi přepínalo, přenášelo panel do popředí a přidávalo vlastní rozložení';
	@override String get canControlTheme => 'Barvy aplikace, aby je po dobu svého běhu měnilo namísto vašich v zobrazení, rozložení nebo panelu';
	@override String get canDownloadAnyUrl => 'Datové soubory z libovolné webové adresy, například z té, kterou mu zadáte';
	@override String get canChangeDraft => 'Spojení, které právě logujete, aby při psaní měnilo kterékoli jeho pole, včetně značky';
	@override String get canCapture => 'Vaše zachycená QSO, aby přidávalo spojení zalogovaná jinými programy, která se zařadí do operace, jež je přijímá, a měnilo je nebo mazalo stejně jako tyto programy';
	@override String get noCapabilities => 'Nepožaduje nic mimo aplikaci.';
	@override String get sandboxNote => 'Rozšíření běží v izolovaném prostředí: bez přístupu k vašim souborům a bez přístupu k síti nad rámec toho, co je zde uvedeno.';
	@override String get installAction => 'Nainstalovat';
	@override String get updateAction => 'Aktualizovat';
	@override String get installFailed => 'Toto rozšíření se nepodařilo nainstalovat';
	@override String get uninstallAction => 'Odstranit';
	@override String uninstallTitle({required Object name}) => 'Odstranit rozšíření ${name}?';
	@override String get uninstallBody => 'Toto rozšíření a jeho nastavení budou odstraněna. Vaše logy zůstanou nedotčené.';
	@override String installedMessage({required Object name}) => 'Rozšíření ${name} nainstalováno';
	@override String get installDownloading => 'Stahování…';
	@override String get installWaiting => 'Čekání na instalaci…';
	@override String get installInstalling => 'Instalace…';
	@override String get installAwaitingApproval => 'Čekání na vaše schválení…';
	@override String installAlreadyRunning({required Object name}) => 'Rozšíření ${name} se už instaluje.';
	@override String updatedTo({required Object version}) => 'Aktualizováno na verzi ${version}';
	@override String installIncomplete({required Object name}) => 'Instalace rozšíření ${name} nebyla dokončena. Možná ho bude potřeba nainstalovat znovu.';
	@override String uninstallFailed({required Object name}) => 'Nepodařilo se odstranit rozšíření ${name}';
	@override String installedFrom({required Object source}) => 'Zdroj stažení: ${source}';
	@override String secretsTitle({required Object name}) => 'Uložené přihlašovací údaje rozšíření ${name}';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => 'Instalujete rozšíření ${name} (zdroj: ${source}), ale verze, kterou máte, má jiný zdroj: ${installedSource}. Chcete mu dát přístup k přihlašovacím údajům a heslům, které jste pro tuto verzi uložili?';
	@override String get secretsAllow => 'Povolit';
	@override String get secretsRemove => 'Odstranit je';
	@override String get sourceHam2k => 'katalog Ham2K';
	@override String get sourceFile => 'soubor';
	@override String secretsNotRemoved({required Object name}) => 'Uložené přihlašovací údaje rozšíření ${name} se nepodařilo všechny odstranit, proto nebylo nainstalováno. Verze, kterou máte, zůstává beze změny.';
	@override String secretsNotCarried({required Object name}) => 'Uložené přihlašovací údaje se nepodařilo všechny zkopírovat do rozšíření ${name}, proto nebylo nainstalováno. Rozšíření, které nahrazuje, zůstává beze změny.';
	@override String installSourceUnknown({required Object name}) => 'Nepodařilo se zjistit, odkud nainstalované rozšíření ${name} pochází, proto nebylo aktualizováno.';
	@override String downloadFailed({required Object source, required Object status}) => 'Zdroj ${source} vrátil pro toto rozšíření stav ${status}.';
	@override String get downloadTooLarge => 'Stahovaný soubor je příliš velký na to, aby šlo o rozšíření.';
	@override String get downloadNotSecure => 'Stahování bylo přesměrováno na nezabezpečenou adresu.';
	@override String get catalogLoading => 'Načítání katalogu…';
	@override String get catalogUnreachable => 'Katalog je nedostupný';
	@override String get builtIn => 'Vestavěné';
	@override String get updateAvailableBadge => 'Aktualizace k dispozici';
	@override String get updatesAvailableTitle => 'Aktualizace rozšíření';
	@override String updateAvailableFor({required Object name}) => 'Pro rozšíření ${name} je k dispozici aktualizace.';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} a další (${count}) je třeba aktualizovat.';
	@override String updatesAvailableFor({required Object names}) => '${names} je třeba aktualizovat.';
	@override String get pendingUpdatesSection => 'Čekající aktualizace';
	@override String get updateAllAction => 'Aktualizovat vše';
	@override String get updatesUnderWay => 'Tyto aktualizace už probíhají.';
	@override String get updatesNothingLeft => 'Vaše rozšíření jsou aktuální.';
	@override String get updatesNoticeAction => 'Další informace';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Aktualizovat ${count} rozšíření?',
		few: 'Aktualizovat ${count} rozšíření?',
		other: 'Aktualizovat ${count} rozšíření?',
	);
	@override String get upgradeDoneTitle => 'Vaše rozšíření jsou připravena';
	@override String get upgradeDoneBody => 'Nyní pocházejí z katalogu rozšíření Ham2K, takže je lze aktualizovat bez čekání na novou verzi aplikace.';
	@override String upgradeDoneUnserved({required Object names}) => 'Nepřevedeno: ${names}.';
	@override String upgradeDoneRefused({required Object names}) => 'Nešlo spustit: ${names}.';
	@override String get upgradeDoneRefusedHint => 'Jsou stále nainstalována a označena v Nastavení › Rozšíření — když je tam aktualizujete, začnou zase fungovat.';
	@override String get upgradeDoneUnservedHint => 'Katalog za ně nemá přímou náhradu, podívejte se v něm tedy po rozšířeních, která pokryjí to, co jste používali.';
	@override String get retiredQp => 'QSO Party';
	@override String get retiredStateparks => 'Akce ve státních parcích';
	@override String upgradeDoneMissing({required Object count}) => 'Počet vašich rozšíření, která ještě nedorazila: ${count}. Stáhnou se, až bude katalog rozšíření příště dostupný.';
	@override String get runtimeDeadBody => 'Vaše rozšíření se nepodařilo spustit. Po restartu aplikace by měla zase fungovat.';
	@override String get refusedTitle => 'Některá rozšíření nešlo spustit';
	@override String get upgradeBusyTitle => 'Nastavování stále probíhá';
	@override String get upgradeRuntimeDeadTitle => 'Vaše rozšíření neběží';
	@override String get restoreTitle => 'Některá vaše rozšíření chybí';
	@override String get restoreBody => 'Tato rozšíření, která jste nainstalovali, na tomto zařízení nejsou. Můžeme je znovu stáhnout z katalogu rozšíření Ham2K:';
	@override String get restoreFromFile => 'Nainstalováno ze souboru. Nainstalujte je znovu z jejich souborů, nebo je zapomeňte:';
	@override String get restoreOtherCatalog => 'Nainstalováno z jiného katalogu rozšíření, proto zde nejsou k dispozici:';
	@override String get restoreForget => 'Zapomenout';
	@override String get restoreInstall => 'Nainstalovat';
	@override String get restoreLater => 'Později';
	@override String get restoreInstalling => 'Instalace vašich rozšíření…';
	@override String get restoreDoneTitle => 'Vaše rozšíření jsou zpět';
	@override String restoreDoneBody({required Object names}) => 'Znovu nainstalováno: ${names}.';
	@override String get restorePartialTitle => 'Některá rozšíření se nepodařilo nainstalovat';
	@override String restoreFailed({required Object names}) => 'Nepodařilo se nainstalovat: ${names}. Nabídneme je znovu, až aplikaci příště otevřete.';
	@override String get restoreBusyBody => 'Aplikace stále nastavuje vaše rozšíření. Tato vám nabídneme znovu, až aplikaci příště otevřete.';
	@override String get restoreRuntimeDeadBody => 'Znovu jsme je nainstalovali, ale vaše rozšíření se nepodařilo spustit. Po restartu aplikace by měla zase fungovat.';
	@override String revokedTitle({required Object name}) => 'Rozšíření ${name} bylo odvoláno';
	@override String get revokedBody => 'Katalog tuto verzi odvolal, proto bylo rozšíření vypnuto.';
	@override String forceDisabledTitle({required Object name}) => 'Rozšíření ${name} bylo vypnuto';
	@override String get forceDisabledBody => 'Ham2K toto rozšíření prozatím vypnul.';
	@override String replacedTitle({required Object name}) => 'Rozšíření ${name} bylo nahrazeno';
	@override String replacedBody({required Object replacement}) => 'Nahrazuje ho rozšíření ${replacement}. Přejít na něj můžete v části Rozšíření.';
	@override String replacedBy({required Object name}) => 'Nahrazeno rozšířením ${name}';
	@override String replacedByInstalled({required Object name}) => 'Nahrazeno rozšířením ${name}, které už máte';
	@override String get replaceAction => 'Nahradit';
	@override String replaceInstalledBody({required Object replacement}) => 'Jeho nastavení se přesune do rozšíření ${replacement}, které už máte. Vaše logy zůstanou nedotčené.';
	@override String get downloadHashMismatch => 'Stažený soubor není to rozšíření, které katalog popisuje.';
	@override String catalogVersionUnknown({required Object version, required Object key}) => 'Katalog nemá verzi ${version} rozšíření ${key}.';
	@override String get catalogLinkUnknown => 'Tento odkaz do katalogu neurčuje verzi rozšíření.';
	@override String catalogNoRelease({required Object key}) => 'Katalog nemá v této větvi žádné vydání rozšíření ${key}.';
	@override String get installFromLink => 'Nainstalovat z odkazu';
	@override String get unstableReleaseWarning => 'Toto je nestabilní vydání, které jeho vydavatel zatím neoznačil za hotové. Může se chovat chybně a bude dál dostávat nestabilní aktualizace.';
	@override String get assistantWarning => 'Toto je asistent: sleduje vše, co při provozu děláte, a jedná podle toho bez vyzvání. Asistenti mají přímý přístup k nastavení aplikace, mohou ovládat vaše rozložení a mohou vás během operace vyrušit. Instalujte jen takového, který pochází ze zdroje, jemuž opravdu důvěřujete.';
	@override String get bleedingReleaseWarning => 'Toto je experimentální vydání: rozpracovaná práce, která se může rozbít nebo přijít o své nastavení. Bude dál dostávat experimentální aktualizace.';
	@override String get channelUnstable => 'Nestabilní';
	@override String get channelBleeding => 'Experimentální';
	@override String get followsUnstable => 'Dostává nestabilní a stabilní vydání';
	@override String get followsBleeding => 'Dostává experimentální, nestabilní a stabilní vydání';
	@override String get followStableAction => 'Sledovat jen stabilní vydání';
	@override String get revokedBadge => 'Odvoláno';
	@override String get forceDisabledBadge => 'Vypnuto ze strany Ham2K';
	@override String get refusedBadge => 'Nenačteno';
	@override String get downloadNotHttps => 'Stahování neprobíhá přes zabezpečené připojení.';
	@override String downloadUnreachable({required Object source}) => 'Zdroj ${source} není pro toto rozšíření dostupný.';
	@override String get detailsAction => 'Podrobnosti';
	@override String get installedFromFile => 'Nainstalováno ze souboru';
	@override String get detailsWhatItDoes => 'Poskytuje podporu pro';
	@override String get installedPreloaded => 'Předinstalováno';
	@override String get hookAccount => 'Přihlášení k účtu';
	@override String get hookCallNotes => 'Poznámky ke značkám';
	@override String get hookDataFile => 'Offline data';
	@override String get hookExport => 'Export';
	@override String get hookLookup => 'Vyhledávání volacích značek';
	@override String get hookScoring => 'Bodování';
	@override String get hookSpots => 'Spoty';
	@override String hookHunting({required Object program}) => 'Lov ${program}';
	@override String hookActivating({required Object program}) => 'Aktivace ${program}';
	@override String get suggestedSection => 'Doporučené';
	@override String moreAvailableSection({required Object count}) => 'Další dostupná (${count})';
}

// Path: home
class _Translations$home$cs extends Translations$home$en {
	_Translations$home$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get newOperation => 'Nová operace';
	@override String get stationCallsign => 'Volací značka stanice';
	@override String get titleOptional => 'Název (volitelné)';
	@override String get emptyList => 'Zatím žádné operace. Vytvořte novou a začněte logovat.';
	@override String get quickLookup => 'Rychlé vyhledání';
	@override late final _Translations$home$nav$cs nav = _Translations$home$nav$cs._(_root);
	@override late final _Translations$home$panels$cs panels = _Translations$home$panels$cs._(_root);
	@override String get toggleNav => 'Zobrazit nebo skrýt popisky navigace';
	@override late final _Translations$home$logs$cs logs = _Translations$home$logs$cs._(_root);
}

// Path: chase
class _Translations$chase$cs extends Translations$chase$en {
	_Translations$chase$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'loví';
	@override String goalsTwo({required Object first, required Object second}) => '${first} a ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}, ${second} a další';
	@override late final _Translations$chase$station$cs station = _Translations$chase$station$cs._(_root);
	@override late final _Translations$chase$periodInline$cs periodInline = _Translations$chase$periodInline$cs._(_root);
	@override late final _Translations$chase$periodStats$cs periodStats = _Translations$chase$periodStats$cs._(_root);
	@override late final _Translations$chase$period$cs period = _Translations$chase$period$cs._(_root);
	@override late final _Translations$chase$goals$cs goals = _Translations$chase$goals$cs._(_root);
	@override late final _Translations$chase$panels$cs panels = _Translations$chase$panels$cs._(_root);
	@override late final _Translations$chase$claims$cs claims = _Translations$chase$claims$cs._(_root);
	@override late final _Translations$chase$notice$cs notice = _Translations$chase$notice$cs._(_root);
	@override late final _Translations$chase$alerts$cs alerts = _Translations$chase$alerts$cs._(_root);
	@override String get checklists => 'Postup lovu';
	@override late final _Translations$chase$imports$cs imports = _Translations$chase$imports$cs._(_root);
}

// Path: dialogs
class _Translations$dialogs$cs extends Translations$dialogs$en {
	_Translations$dialogs$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'Podrobnosti operace';
	@override String get activities => 'Aktivity';
	@override String get stationCallsign => 'Volací značka stanice';
	@override String get advanced => 'Pokročilé';
	@override String get operatingPosition => 'Pracoviště (více stanic)';
	@override String get stationOwnerCall => 'Volací značka vlastníka stanice';
	@override String get assistance => 'Asistence';
	@override String get assistanceDescription => 'Používat spotovací služby a další zdroje informací';
	@override String get selfSpotting => 'Self-spotting';
	@override String get selfSpottingDescription => 'Povolit funkce, které hlásí informace o vaší vlastní frekvenci';
	@override String disabledByRules({required Object rules}) => 'Vypnuto kvůli dodržení pravidel ${rules}';
	@override late final _Translations$dialogs$lookupDespiteAssistance$cs lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$cs._(_root);
	@override String get notes => 'Poznámky';
	@override String get deleteOperationTitle => 'Smazat operaci';
	@override String get purgeTestsTitle => 'Trvale smazat testovací operace';
	@override String get purgeTestsBody => 'Tímto trvale smažete tyto testovací operace i jejich QSO. Tuto akci nelze vrátit zpět.';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Navíc ${count} testovací spojení, které nepatří k žádné operaci.',
		few: 'Navíc ${count} testovací spojení, která nepatří k žádné operaci.',
		other: 'Navíc ${count} testovacích spojení, která nepatří k žádné operaci.',
	);
	@override String get purgeTestsAction => 'Trvale smazat';
	@override String get syncAllTitle => 'Nahradit log v tomto zařízení?';
	@override String syncAllBody({required Object qsos}) => 'SYNCALL zálohuje a vymaže z tohoto zařízení ${qsos} a poté znovu stáhne log účtu ze serveru. Záloha zůstane v databázi tohoto zařízení.';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} QSO ještě nebylo synchronizováno — server ho nikdy nepřijal a už se NEVRÁTÍ.',
		few: '${n} QSO ještě nebyla synchronizována — server je nikdy nepřijal a už se NEVRÁTÍ.',
		other: '${n} QSO ještě nebylo synchronizováno — server je nikdy nepřijal a už se NEVRÁTÍ.',
	);
	@override String get syncAllAction => 'Vymazat a znovu synchronizovat';
	@override String get receivedPurgesTitle => 'Testovací operace odstraněné jinde';
	@override String get receivedPurgesBody => 'Tyto operace byly na jiném zařízení smazány jako testovací. Odstranit je i zde? Tím je trvale smažete i s jejich QSO a tuto akci nelze vrátit zpět.';
	@override String get receivedPurgesAction => 'Odstranit';
	@override late final _Translations$dialogs$callChange$cs callChange = _Translations$dialogs$callChange$cs._(_root);
}

// Path: operation
class _Translations$operation$cs extends Translations$operation$en {
	_Translations$operation$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'Tato operace je smazaná. Chcete-li logovat nebo provádět změny, obnovte ji.';
	@override late final _Translations$operation$tabs$cs tabs = _Translations$operation$tabs$cs._(_root);
	@override late final _Translations$operation$positions$cs positions = _Translations$operation$positions$cs._(_root);
	@override String get deleteOperation => 'Smazat operaci';
	@override String get loggingControlsStale => 'Pole aktivit mohou být zastaralá — obnovíte je opětovným otevřením operace';
	@override String get scoringQsos => 'Bodování QSO';
	@override String get vfoKeysNoFrequency => 'Není od jaké frekvence ladit — zadejte ji, nebo připojte rádio';
	@override String get spotKeysNoneUp => 'Výše v pásmu už nejsou žádné spoty';
	@override String get spotKeysNoneDown => 'Níže v pásmu už nejsou žádné spoty';
	@override String get spotKeysNoMultUp => 'Výše v pásmu už nejsou žádné nové multiplikátory';
	@override String get spotKeysNoMultDown => 'Níže v pásmu už nejsou žádné nové multiplikátory';
	@override String get spotKeysWrappedUp => 'Přeskočeno na spodní konec pásma';
	@override String get spotKeysWrappedDown => 'Přeskočeno na horní konec pásma';
	@override String get generalOperation => 'Obecná operace';
	@override late final _Translations$operation$lifecycle$cs lifecycle = _Translations$operation$lifecycle$cs._(_root);
	@override String titleFor({required Object value}) => 'pro ${value}';
	@override String titleAt({required Object value}) => 'v ${value}';
	@override String segmentNow({required Object description}) => 'Nyní ${description}';
	@override String get testOperationSuffix => 'Testování';
	@override late final _Translations$operation$menu$cs menu = _Translations$operation$menu$cs._(_root);
	@override late final _Translations$operation$layout$cs layout = _Translations$operation$layout$cs._(_root);
	@override late final _Translations$operation$export$cs export = _Translations$operation$export$cs._(_root);
	@override late final _Translations$operation$spots$cs spots = _Translations$operation$spots$cs._(_root);
	@override late final _Translations$operation$import$cs import = _Translations$operation$import$cs._(_root);
}

// Path: map
class _Translations$map$cs extends Translations$map$en {
	_Translations$map$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$cs outlineIssue = _Translations$map$outlineIssue$cs._(_root);
	@override String get outlinesDisclaimer => 'Obrysy jsou pouze orientační. Ověřte si vše sami!';
	@override String outlinesCredit({required Object sources}) => 'Obrysy: ${sources}';
	@override String boundariesCredit({required Object sources}) => 'Hranice: ${sources}';
	@override String facilitiesCredit({required Object sources}) => 'Zařízení: ${sources}';
	@override String get fullCredits => 'Úplné zdroje dat';
	@override String get fewerCredits => 'Méně zdrojů';
	@override String get emptyState => 'Zatím žádné polohy QSO.\nZde se zobrazí QSO s lokátorem, státem nebo zemí.';
	@override String get unavailable => 'Mapa teď není k dispozici.';
	@override String qthPopupTitle({required Object grid}) => 'QTH: ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => 'Plochá';
	@override String get globe => 'Glóbus';
	@override String get zoomIn => 'Přiblížit';
	@override String get zoomOut => 'Oddálit';
	@override String get resetNorth => 'Otočit severem nahoru';
	@override late final _Translations$map$postcard$cs postcard = _Translations$map$postcard$cs._(_root);
}

// Path: mapsView
class _Translations$mapsView$cs extends Translations$mapsView$en {
	_Translations$mapsView$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapy';
	@override String get searchHint => 'Hledat parky, vrcholy a další';
	@override String get activities => 'Aktivity';
	@override String get layers => 'Vrstvy';
	@override String get baseMap => 'Podkladová mapa';
	@override String get satellite => 'Satelit (Esri)';
	@override String get facilities => 'Zařízení parků';
	@override String get boundaries => 'Hranice';
	@override String get currentLocation => 'Aktuální poloha';
	@override String noMatches({required Object text}) => 'Výrazu „${text}“ nic neodpovídá';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} reference v ${where}',
		few: '${count} reference v ${where}',
		other: '${count} referencí v ${where}',
	);
	@override String get startOperation => 'Zahájit operaci s těmito referencemi';
}

// Path: activitiesView
class _Translations$activitiesView$cs extends Translations$activitiesView$en {
	_Translations$activitiesView$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aktivity';
	@override String get activitiesCountZero => 'Nevybrány žádné aktivity';
	@override String get activitiesCountOne => '1 aktivita';
	@override String activitiesCountOther({required Object count}) => 'Aktivity: ${count}';
	@override String get empty => 'Zatím žádné aktivity — přidejte nějakou v části Návrhy a hledání níže';
	@override String get removeActivity => 'Odstranit';
	@override String openReferenceLink({required Object name}) => 'Otevřít ${name}';
	@override String get editActivity => 'Upravit aktivitu';
	@override String get chooseLocation => 'Vyberte, ve které z jejích poloh jste';
	@override String changeLocation({required Object location}) => 'V ${location}. Změnit polohu';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${location} (z ${count} polohy)',
		few: '${location} (z ${count} poloh)',
		other: '${location} (z ${count} poloh)',
	);
	@override String get manageExtensions => 'Spravovat rozšíření';
	@override String get manage => 'Spravovat';
	@override String activitiesTitle1({required Object first}) => 'Typy aktivit: ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'Typy aktivit: ${first} a ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'Typy aktivit: ${first}, ${second} a další (${more})';
	@override String get reference => 'Reference';
	@override String get invalidReference => 'Neplatná';
	@override String get duplicateReference => 'Už přidána';
	@override late final _Translations$activitiesView$gpsOrReference$cs gpsOrReference = _Translations$activitiesView$gpsOrReference$cs._(_root);
	@override String get searchHint => 'Hledat podle názvu, reference nebo čehokoli jiného…';
	@override String get noSuggestions => 'Žádné shody';
	@override String get noSuggestionsHint => 'Hledejte výše podle názvu nebo čísla reference';
	@override String get noSuggestionsExample => '(například ‚trail‘ nebo ‚4556‘)';
	@override String get allOptions => 'Typy aktivit';
	@override String get determiningLocation => 'Zjišťování aktuální polohy…\nČeká se na zaměření GPS kvůli hledání referencí v okolí';
	@override String get locationUnavailableTitle => 'Údaje o poloze nejsou k dispozici';
	@override String get locationDeniedTitle => 'Oprávnění k poloze zamítnuto';
	@override String get locationBlockedTitle => 'Oprávnění k poloze zablokováno';
	@override String get noNearbyReason => 'Nelze určit reference v okolí';
	@override String locationManualHint({required Object icon}) => 'Klepněte na ${icon} a zadejte polohu ručně,\nnebo hledejte reference podle názvu';
	@override String get locationGrantAction => 'Povolit přístup k poloze';
	@override String get locationSettingsAction => 'Otevřít Nastavení';
	@override String get locationSettingsUnavailable => 'Povolte přístup k poloze v nastavení systému';
	@override String get locationGrantRefused => 'Stále bez polohy — systém to znovu odmítl';
	@override String get searchUnavailableTitle => 'Hledání aktivit není k dispozici';
	@override String get searchUnavailableReason => 'Některé rozšíření aktivit nedokázalo na hledání odpovědět. Zkuste to za chvíli znovu.';
	@override String get emptySheet => 'Přidejte nějakou pomocí návrhů a hledání níže';
	@override String get exports => 'Exporty';
	@override String get exportLogs => 'Exportovat logy';
	@override String get tools => 'Nástroje';
	@override String get toolsTitle => 'Nástroje operace';
	@override String get operationDetails => 'Podrobnosti operace';
	@override String get share => 'Sdílet';
	@override String get shareOperation => 'Sdílet operaci…';
	@override String get sharingOperation => 'Sdílení…';
	@override String get sharedOperation => 'Sdílená operace';
	@override String get operatorTitle => 'Operátor';
	@override String get joinCode => 'Kód pro připojení';
	@override String get joinCodeHint => 'Ostatní se mohou k této operaci připojit pomocí tohoto kódu';
	@override String get joinCodeNotSynced => 'Zatím nesynchronizováno';
	@override String get joinCodeWaiting => 'Kód se zobrazí, jakmile se toto zařízení synchronizuje.';
	@override String get newJoinCode => 'Nový kód';
	@override String get copyJoinCode => 'Kopírovat kód';
	@override String get copiedJoinCode => 'Kód pro připojení zkopírován';
	@override String get sharingAutoAdmit => 'Přijímat všechny nové žádosti s rolí „Čtenář“';
	@override String get sharingAutoAdmitOn => 'Kdokoli s kódem pro připojení je bez ptaní přidán s rolí „Čtenář“';
	@override String get sharingAutoAdmitOff => 'Každého člena je nutné schválit ručně';
	@override String get shareFailed => 'Tuto operaci se nepodařilo sdílet';
	@override String get sharingRequests => 'Žádosti';
	@override String get sharingMembers => 'Členové';
	@override String get sharingRemoved => 'Odstranění';
	@override String sharingDevice({required Object id}) => 'Zařízení č. ${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'Zařízení č. ${id} - ${name}';
	@override String get sharingViewer => 'Čtenář';
	@override String get sharingLogger => 'Zapisovatel';
	@override String get sharingEditor => 'Editor';
	@override String get sharingManager => 'Správce';
	@override String get sharingDecline => 'Odmítnout';
	@override String get sharingRemove => 'Odstranit';
	@override String get sharingLetBackIn => 'Pustit zpět';
	@override String get sharingRefusedTitle => 'Člen nebyl změněn';
	@override String get sharingRefusedText => 'Dříve padlo jiné rozhodnutí o tomto členovi.';
	@override String get archive => 'Archivovat';
	@override String get deleteOperation => 'Smazat operaci';
	@override String get undeleteOperation => 'Obnovit operaci';
	@override String get alreadySelected => 'Už vybráno';
	@override String get selected => 'Vybráno';
	@override String pickPosition({required Object index, required Object count}) => '${index} z ${count}';
	@override String get previousPick => 'Předchozí shoda';
	@override String get nextPick => 'Další shoda';
	@override String get retiredReference => 'Vyřazená';
	@override String enableExtension({required Object name}) => 'Povolit ${name}';
	@override String get enableExtensionHint => 'Toto rozšíření odpovídá vašemu hledání, ale teď není zapnuté';
	@override String get enableExtensionForRefHint => 'Toto rozšíření obsluhuje jednu z referencí této operace, ale teď není zapnuté';
	@override String extensionNotRunning({required Object name}) => '${name} neběží';
	@override String get extensionNotRunningHint => 'Toto rozšíření bylo vypnuto, další informace najdete v Nastavení rozšíření';
	@override String installExtension({required Object name}) => 'Nainstalovat ${name}';
	@override String get installExtensionHint => 'Toto rozšíření odpovídá vašemu hledání, ale není nainstalováno';
	@override String get onlyCatalogMatches => 'Žádné shody\nNěkterá rozšíření v katalogu mohou mít výsledky.\nNainstalujte je v části Typy aktivit níže.';
	@override String get setupUnavailable => 'Nastavení této aktivity se nepodařilo načíst — zkuste to znovu přes Spravovat';
	@override String get controlsUnavailableTitle => 'Ovládací prvky aktivit nejsou k dispozici';
	@override String get controlsUnavailableReason => 'Vaše reference jsou v bezpečí, ale jejich úprava teď není k dispozici.';
	@override String get controlsUnavailableRetry => 'Zkusit znovu';
	@override String get onlyDisabledMatches => 'Žádné shody\nNěkterá dostupná rozšíření mohou mít výsledky.\nPovolte je v části Typy aktivit níže.';
	@override String get onlyNotRunningMatches => 'Žádné shody\nNěkterá rozšíření, která mohou mít výsledky, neběží.\nViz Typy aktivit níže.';
	@override String get mapToggle => 'Mapa';
	@override String get searchToggle => 'Hledat';
	@override String get addToOperation => 'Přidat do operace';
	@override String get addToOperationShort => 'Přidat do op.';
	@override String get mapEmptyState => 'Žádné výsledky k zobrazení na mapě';
	@override String get mapEmptyStateHint => 'Přepněte zpět na seznam, nebo hledejte něco jiného';
	@override String get integrations => 'Integrace';
}

// Path: loggingControls
class _Translations$loggingControls$cs extends Translations$loggingControls$en {
	_Translations$loggingControls$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => 'Čas (UTC)';
	@override String get timeInvalid => 'Neplatný čas: zadejte ho jako 0802 nebo 08:02';
	@override String get dateInvalid => 'Neplatné datum: zadejte ho jako 2026-12-12 nebo 20261212';
	@override String get date => 'Datum';
	@override String get now => 'Nyní';
	@override String get manualTimeSettings => 'Ruční čas';
	@override String get manualTimeIncrement => 'Přírůstek na QSO';
	@override String get manualTimeIncrementNone => 'Žádný';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} minuta',
		few: '${count} minuty',
		other: '${count} minut',
	);
	@override String get frequency => 'Frekvence';
	@override String get mode => 'Mód';
	@override String get theirCall => 'Značka protistanice';
	@override String get noteField => 'Poznámka';
	@override String get todoField => 'Úkol';
	@override String get sent => 'Odesláno';
	@override String get rcvd => 'Přijato';
	@override String get more => 'Více';
	@override String get revert => 'Vrátit zpět';
	@override String get undoDelete => 'Vrátit smazání';
	@override String get restore => 'Obnovit';
	@override String get wipe => 'Vymazat';
	@override String get undo => 'Zpět';
	@override String get pendingDeleteTapWarning => 'Klepněte na koš ještě jednou a QSO se smaže';
	@override String get pendingDeleteClickWarning => 'Klikněte na koš ještě jednou a QSO se smaže';
	@override String get deletedQsoWarning => 'Smazané QSO';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'Klepněte na koš ještě jednou a smažete tuto položku (${kind})';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'Klikněte na koš ještě jednou a smažete tuto položku (${kind})';
	@override String deletedEventWarning({required Object kind}) => 'Smazáno: ${kind}';
	@override String get timeControl => 'Čas';
	@override String get radioControl => 'Rádio';
	@override String get powerControl => 'Výkon';
	@override String get notesControl => 'Poznámky';
	@override String get operatorControl => 'Operátor';
	@override String get operatorField => 'Operátor';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} značka',
		few: '${count} značky',
		other: '${count} značek',
	);
	@override String get editStationCalls => 'Upravit seznam';
	@override String get stationCallsTitle => 'Volací značky stanice';
	@override String get stationCallsHint => 'Značky přidané zde platí od příštího spojení. Značka odstraněná zde si ponechá spojení, která už pod ní byla zalogována.';
	@override String get stationCallsAdd => 'Přidat volací značku';
	@override String get stationCallsAddButton => 'Přidat';
	@override String stationCallsRemove({required Object call}) => 'Odstranit ${call}';
	@override String stationSaveFailed({required Object error}) => 'Nepodařilo se změnit operátora nebo značky stanice: ${error}';
	@override String get power => 'Výkon';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'Ovládací prvky logování';
	@override String get spottingControl => 'Spotování';
	@override String get spottingSelfControl => 'Self-spotting';
	@override String spotSelfAt({required Object freq}) => 'Self-spot na ${freq}';
	@override String spotOtherAt({required Object call, required Object freq}) => 'Spotnout ${call} na ${freq}';
	@override String spotTooLate({required Object call}) => 'Příliš pozdě ke spotnutí ${call}';
	@override String get spotNoFreq => 'Nejprve nastavte frekvenci ke spotnutí';
	@override String get selfSpotDisabled => 'Self-spot vypnut';
	@override String get spotComment => 'Komentář';
	@override String get spottingAutoControl => 'Automatický respot';
	@override String spotAutoEvery({required Object minutes}) => 'Znovu spotnout každých ${minutes} min';
	@override String spotAutoNext({required Object time}) => 'Auto za ${time}. Zastavit?';
	@override String spotAutoInMinutes({required Object minutes}) => 'Auto za ${minutes} min';
	@override String spotAutoInSeconds({required Object seconds}) => 'Auto za ${seconds} s';
	@override String spotAutoInCount({required Object seconds}) => 'Auto za ${seconds}';
	@override String get spotAutoNotStarted => 'Automatický respot nebyl spuštěn: spot se neodeslal';
	@override String get spotAutoMoved => 'Automatický respot nebyl spuštěn: během spotování se změnila frekvence';
	@override String get spotAutoStopped => 'Automatický respot zastaven';
	@override String get spotAutoLeftFreq => 'Automatický respot zastaven: frekvence se změnila';
	@override String get spotAutoNoFreq => 'Automatický respot zastaven: rádio nehlásí žádnou frekvenci';
	@override String get spotBusy => 'Ještě se odesílá jiný spot';
	@override String get bandOrFreqRequired => 'Před logováním nastavte frekvenci nebo pásmo';
	@override String get modeRequired => 'Před logováním vyberte mód';
	@override String get localSpotNeedsFrequency => 'Místní spot potřebuje frekvenci';
	@override String get localSpotNeedsLiveTime => 'Místní spoty lze vytvářet jen při aktuálním čase';
	@override String get localSpotsOff => 'Místní spoty jsou vypnuté v Nastavení › Spotování';
	@override String incompleteExchange({required Object fields}) => 'Vyplňte ${fields}, nebo napište ? tam, kde jste nezachytili';
	@override String incompleteExchangeShift({required Object fields}) => 'Vyplňte ${fields}, nebo napište ? tam, kde jste nezachytili. Shift+Enter zaloguje spojení tak, jak je';
	@override String get missingBand => 'Bez pásma';
	@override String get missingMode => 'Bez módu';
	@override String saveFailed({required Object error}) => 'Nepodařilo se uložit: ${error}';
	@override String deleteFailed({required Object error}) => 'Nepodařilo se smazat: ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => 'Spojení s ${call} nezalogováno. ${reason}';
	@override String slideNotLoggedPlain({required Object call}) => 'Spojení s ${call} nezalogováno';
	@override String get slideNoCall => 'Spot nezalogován: nemá volací značku';
	@override String get slideEditOpen => 'Jedno spojení je otevřené k úpravám';
	@override String get slideEntryInProgress => 'Panel logování obsahuje rozepsaný záznam';
	@override late final _Translations$loggingControls$info$cs info = _Translations$loggingControls$info$cs._(_root);
}

// Path: formChrome
class _Translations$formChrome$cs extends Translations$formChrome$en {
	_Translations$formChrome$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get untitled => '(bez názvu)';
	@override String get showMore => 'Zobrazit více';
	@override String get showAll => 'Zobrazit vše';
	@override String get showFewer => 'Zobrazit méně';
	@override String get defaults => 'Výchozí';
	@override String get search => 'Hledat';
	@override String get clear => 'Vymazat';
	@override String get openPage => 'Otevřít stránku';
	@override String get connected => 'Připojeno';
	@override String get notConnected => 'Nepřipojeno';
	@override String get manage => 'Spravovat';
	@override String get connect => 'Připojit';
	@override String get formTitle => 'Formulář';
	@override String addItem({required Object label}) => 'Přidat ${label}';
	@override String editItem({required Object label}) => 'Upravit ${label}';
	@override String multiselectStatus({required Object shown, required Object total, required Object selected}) => 'Zobrazeno ${shown} z ${total} (vybráno ${selected})';
	@override String validationError({required Object error}) => 'Chyba ověření: ${error}';
	@override String transformationError({required Object error}) => 'Chyba převodu: ${error}';
	@override String get notANumber => 'Není číslo';
	@override String actionError({required Object error}) => 'Chyba: ${error}';
	@override String get removeItem => 'Smazat';
	@override String deleteItemTitle({required Object name}) => 'Smazat ${name}?';
	@override String get storageUnavailable => 'Přihlašovací údaje nejsou k dispozici';
	@override String get notSaved => 'Neuloženo: tuto změnu se nepodařilo uložit';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$cs extends Translations$qsoEditForm$en {
	_Translations$qsoEditForm$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Upravit QSO';
	@override String get operatorCall => 'Operátor';
	@override String get position => 'Pracoviště';
	@override String get ourGrid => 'Náš lokátor';
	@override String get theirName => 'Jméno';
	@override String get theirGrid => 'Lokátor';
	@override String get theirState => 'Stát';
	@override String get band => 'Pásmo';
	@override String get notes => 'Poznámky';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => 'Info protistanice';
	@override String get sectionOur => 'Naše info';
	@override String get sectionNotes => 'Poznámky';
	@override String get theirCity => 'Město';
	@override String get theirCounty => 'Okres';
	@override String get theirEntity => 'Entita';
	@override String get theirCqZone => 'CQ zóna';
	@override String get theirItuZone => 'ITU zóna';
	@override String get theirArrlSection => 'Sekce ARRL';
	@override String get theirLat => 'Zeměpisná šířka';
	@override String get theirLon => 'Zeměpisná délka';
	@override String get theirPower => 'Výkon protistanice';
}

// Path: qsoList
class _Translations$qsoList$cs extends Translations$qsoList$en {
	_Translations$qsoList$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Zatím žádné QSO — udělejte někoho!';
	@override String get bandOrModeWarning => 'Ověřte prosím, že máte správné pásmo a mód';
	@override String get today => 'Dnes';
	@override String get yesterday => 'Včera';
	@override String get tomorrow => 'Zítra';
	@override late final _Translations$qsoList$find$cs find = _Translations$qsoList$find$cs._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$cs extends Translations$loggingPanel$en {
	_Translations$loggingPanel$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get stats => 'Statistiky operace';
	@override String get scoring => 'Bodování';
	@override String get duplicates => 'Duplicity';
}

// Path: fyi
class _Translations$fyi$cs extends Translations$fyi$en {
	_Translations$fyi$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'Vysoké PSV ${swr}';
	@override String swrWarning({required Object swr}) => 'PSV ${swr}';
	@override String respotIn({required Object seconds}) => 'Respot za ${seconds} s';
	@override String spottedBy({required Object spotter}) => 'Spot od ${spotter}';
	@override String spottedByOn({required Object spotter, required Object freq}) => 'Spot od ${spotter} na ${freq}';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$cs extends Translations$callInfo$en {
	_Translations$callInfo$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => 'Zobrazit obrázek';
	@override String loadPhotoFrom({required Object host}) => 'Načíst fotografii z ${host}';
	@override String get imageUnavailable => 'Fotografie není k dispozici';
	@override String get photo => 'Fotografie';
	@override String get notes => 'Poznámky';
	@override String distanceTo({required Object distance}) => '${distance} k';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) k';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) k';
	@override String distanceAway({required Object distance}) => '${distance} daleko';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) daleko';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) daleko';
	@override String get awayPortable => 'Portable';
	@override String get awayMobile => 'Mobil';
	@override String get awayMaritimeMobile => 'Námořní mobil';
	@override String get awayAeronauticalMobile => 'Letecký mobil';
	@override String get awayParachuteMobile => 'Mobil na padáku';
	@override String withAway({required Object place, required Object away}) => '${place} (${away})';
	@override String get thisOpCountOne => '1 QSO v této operaci';
	@override String thisOpCountOther({required Object count}) => '${count} QSO v této operaci';
	@override String get otherOpsCountOne => '1 QSO v jiných operacích';
	@override String otherOpsCountOther({required Object count}) => '${count} QSO v jiných operacích';
	@override String andMore({required Object count}) => '… a ${count} další';
	@override String withCall({required Object call}) => 's ${call}';
	@override String fromOperation({required Object where}) => 'z ${where}';
	@override late final _Translations$callInfo$history$cs history = _Translations$callInfo$history$cs._(_root);
}

// Path: settings
class _Translations$settings$cs extends Translations$settings$en {
	_Translations$settings$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nastavení';
	@override String get language => 'Jazyk';
	@override String languageSystem({required Object language}) => 'Podle nastavení systému (${language})';
	@override late final _Translations$settings$theme$cs theme = _Translations$settings$theme$cs._(_root);
	@override late final _Translations$settings$themeDescription$cs themeDescription = _Translations$settings$themeDescription$cs._(_root);
	@override String get fontScale => 'Velikost písma';
	@override late final _Translations$settings$fontScaleOpts$cs fontScaleOpts = _Translations$settings$fontScaleOpts$cs._(_root);
	@override late final _Translations$settings$keepDeviceAwake$cs keepDeviceAwake = _Translations$settings$keepDeviceAwake$cs._(_root);
	@override String get layoutDensity => 'Hustota rozložení';
	@override late final _Translations$settings$layoutDensityOpts$cs layoutDensityOpts = _Translations$settings$layoutDensityOpts$cs._(_root);
	@override String layoutDensityClamped({required Object effective}) => 'okno je příliš nízké, používá se ${effective}';
	@override String get layoutDensityAtLimit => 'víc to nejde';
	@override String get distanceUnits => 'Jednotky vzdálenosti';
	@override late final _Translations$settings$distanceUnitsOpts$cs distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$cs._(_root);
	@override String get userInterface => 'Uživatelské rozhraní';
	@override late final _Translations$settings$logging$cs logging = _Translations$settings$logging$cs._(_root);
	@override late final _Translations$settings$catServer$cs catServer = _Translations$settings$catServer$cs._(_root);
	@override late final _Translations$settings$cluster$cs cluster = _Translations$settings$cluster$cs._(_root);
	@override late final _Translations$settings$spotting$cs spotting = _Translations$settings$spotting$cs._(_root);
	@override late final _Translations$settings$radio$cs radio = _Translations$settings$radio$cs._(_root);
	@override late final _Translations$settings$help$cs help = _Translations$settings$help$cs._(_root);
	@override late final _Translations$settings$exports$cs exports = _Translations$settings$exports$cs._(_root);
	@override late final _Translations$settings$assistants$cs assistants = _Translations$settings$assistants$cs._(_root);
	@override late final _Translations$settings$agentLink$cs agentLink = _Translations$settings$agentLink$cs._(_root);
	@override late final _Translations$settings$extensionSections$cs extensionSections = _Translations$settings$extensionSections$cs._(_root);
	@override late final _Translations$settings$map$cs map = _Translations$settings$map$cs._(_root);
	@override late final _Translations$settings$integrations$cs integrations = _Translations$settings$integrations$cs._(_root);
	@override late final _Translations$settings$linkSenders$cs linkSenders = _Translations$settings$linkSenders$cs._(_root);
	@override late final _Translations$settings$privacy$cs privacy = _Translations$settings$privacy$cs._(_root);
	@override String get operatorCall => 'Volací značka operátora';
	@override late final _Translations$settings$sync$cs sync = _Translations$settings$sync$cs._(_root);
	@override late final _Translations$settings$peers$cs peers = _Translations$settings$peers$cs._(_root);
	@override String get developerMode => 'Režim vývojáře';
	@override late final _Translations$settings$supporter$cs supporter = _Translations$settings$supporter$cs._(_root);
	@override late final _Translations$settings$syncPanel$cs syncPanel = _Translations$settings$syncPanel$cs._(_root);
	@override late final _Translations$settings$accounts$cs accounts = _Translations$settings$accounts$cs._(_root);
	@override late final _Translations$settings$station$cs station = _Translations$settings$station$cs._(_root);
	@override late final _Translations$settings$offlineData$cs offlineData = _Translations$settings$offlineData$cs._(_root);
	@override late final _Translations$settings$profiles$cs profiles = _Translations$settings$profiles$cs._(_root);
	@override late final _Translations$settings$search$cs search = _Translations$settings$search$cs._(_root);
	@override late final _Translations$settings$developer$cs developer = _Translations$settings$developer$cs._(_root);
	@override late final _Translations$settings$about$cs about = _Translations$settings$about$cs._(_root);
	@override late final _Translations$settings$credits$cs credits = _Translations$settings$credits$cs._(_root);
	@override late final _Translations$settings$panels$cs panels = _Translations$settings$panels$cs._(_root);
	@override String get showMoreSettings => 'Zobrazit více nastavení';
	@override String get gridPrecision => 'Přesnost lokátoru';
	@override late final _Translations$settings$gridPrecisionOpts$cs gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$cs._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$cs gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$cs._(_root);
	@override late final _Translations$settings$systemLists$cs systemLists = _Translations$settings$systemLists$cs._(_root);
}

// Path: commands
class _Translations$commands$cs extends Translations$commands$en {
	_Translations$commands$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => 'Nejprve povolte synchronizaci v Nastavení.';
	@override String get fullResyncStarted => 'Úplná resynchronizace spuštěna — místní data byla předtím zálohována.';
	@override String noDataFilesMatched({required Object target}) => 'Výrazu „${target}“ neodpovídají žádné datové soubory.';
	@override String reloadFailed({required Object error}) => 'Opětovné načtení selhalo: ${error}';
	@override String get reloadingAll => 'Opětovné načítání všech datových souborů…';
	@override String reloadingTarget({required Object target}) => 'Opětovné načítání datových souborů ${target}…';
	@override String get updatingAllDataFiles => 'Kontrola aktualizací všech datových souborů…';
	@override String updatingDataFiles({required Object names}) => 'Kontrola aktualizací pro ${names}…';
	@override String updateDataFilesFailed({required Object error}) => 'Aktualizace selhala: ${error}';
	@override String get appUpdatesNotChecked => 'Tento build aktualizace nekontroluje';
	@override String get appUpToDate => 'Aplikace je aktuální';
	@override String get appUpdateCheckFailed => 'Nepodařilo se zkontrolovat aktualizace aplikace';
	@override String get appUpdateNotOpened => 'Aktualizace je k dispozici, ale její stránku v obchodě se nepodařilo otevřít';
	@override String get noCatalogExtensions => 'Žádná rozšíření nainstalovaná z katalogu';
	@override String get extensionCheckFailed => 'Nepodařilo se spojit s katalogem rozšíření';
	@override String get extensionCheckUnderWay => 'Katalog rozšíření se už kontroluje — zkuste to za chvíli znovu';
	@override String get extensionsUpToDate => 'Rozšíření jsou aktuální';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Nainstalované rozšíření bylo nahrazeno — viz jeho oznámení',
		few: '${count} nainstalovaná rozšíření byla nahrazena — viz jejich oznámení',
		other: '${count} nainstalovaných rozšíření bylo nahrazeno — viz jejich oznámení',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Nalezena ${count} aktualizace rozšíření',
		few: 'Nalezeny ${count} aktualizace rozšíření',
		other: 'Nalezeno ${count} aktualizací rozšíření',
	);
	@override String unknownExperiment({required Object token}) => 'Neznámý experiment „${token}“';
	@override String experimentEnabled({required Object name}) => 'Experiment ${name} zapnut';
	@override String experimentDisabled({required Object name}) => 'Experiment ${name} vypnut';
	@override String get sentryTestSent => 'Testovací hlášení o chybě odesláno do Sentry';
	@override String get idleMetricsEnabled => 'Metriky nečinnosti zapnuty ve stavovém řádku';
	@override String get idleMetricsDisabled => 'Metriky nečinnosti vypnuty';
	@override String get sentryTestLocalOnly => 'Sentry je v tomto buildu vypnuté — testovací chyba zaznamenána jen místně';
	@override String get noOperationOpen => 'Tento příkaz potřebuje otevřenou operaci';
	@override String get notInChasing => 'Lov zapisuje mimo jakoukoli operaci, takže tento příkaz nemá co změnit';
	@override String get operatorNotInChasing => 'Lov zapisuje mimo jakoukoli operaci: operátora nastavte v sekci Stanice pro lov';
	@override String unknownSegmentKind({required Object kind}) => 'Nevím, jak označit ‚${kind}‘';
	@override String goUnavailable({required Object place}) => '${place}: v této aplikaci není zapnuto';
	@override String goUnknown({required Object to}) => 'Nevím, jak přejít na ‚${to}‘';
	@override String get goBlocked => 'Nejprve zavřete otevřený dialog';
	@override String get operationAlreadyStarted => 'Tato operace už má označený začátek';
	@override String get couldNotOpenLocation => 'Přestávka přidána, ale obrazovku polohy se nepodařilo otevřít';
	@override String get noTestOperations => 'Žádné testovací operace k trvalému smazání';
	@override String get purgeTestsUnavailable => 'PURGETESTS potřebuje zobrazit potvrzovací dialog, který zde není k dispozici';
	@override String get syncAllUnavailable => 'SYNCALL potřebuje zobrazit potvrzovací dialog, který zde není k dispozici';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Trvale smazána ${count} testovací operace',
		few: 'Trvale smazány ${count} testovací operace',
		other: 'Trvale smazáno ${count} testovacích operací',
	);
	@override String purgeTestsSomeFailed({required Object purged, required Object total}) => 'Trvale smazáno ${purged} z ${total} testovacích operací — u zbytku se to nepodařilo; zkuste PURGETESTS znovu';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Trvale smazáno ${count} testovací spojení bez operace',
		few: 'Trvale smazána ${count} testovací spojení bez operace',
		other: 'Trvale smazáno ${count} testovacích spojení bez operace',
	);
	@override String get purgeTestsContactsFailed => 'Testovací operace trvale smazány, ale testovací spojení bez operace se trvale smazat nepodařilo; zkuste PURGETESTS znovu';
	@override String get purgeTestsNothingToDo => 'Nic nebylo trvale smazáno';
	@override String receivedPurgesSomeFailed({required Object removed, required Object total}) => 'Odstraněno ${removed} z ${total} testovacích operací — u zbytku se to nepodařilo; zkuste znovu Zkontrolovat';
	@override String get receivedPurgesFailed => 'Tyto testovací operace se nepodařilo odstranit — zkuste znovu Zkontrolovat';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} testovací operace byla odstraněna na jiném zařízení',
		few: '${count} testovací operace byly odstraněny na jiném zařízení',
		other: '${count} testovacích operací bylo odstraněno na jiném zařízení',
	);
	@override String get receivedPurgesReview => 'Zkontrolovat';
	@override String get settingOn => 'Zapnuto';
	@override String get settingOff => 'Vypnuto';
	@override String get settingEmpty => '(prázdné)';
	@override String get settingSecretSet => '(nastaveno)';
	@override String get settingSecretUnset => '(nenastaveno)';
	@override String settingSelectedCount({required Object count}) => 'Vybráno: ${count}';
	@override String get settingExpectsOnOff => 'on nebo off';
	@override String settingExpectsOneOf({required Object choices}) => 'jedna z možností: ${choices}';
	@override String get settingExpectsNumber => 'číslo';
	@override String settingVanished({required Object label}) => '„${label}“ už není k dispozici';
	@override String get noCwKeyer => 'Žádné připojené rádio neumí klíčovat CW';
	@override String get noKeyer => 'Žádné připojené rádio neumí klíčovat CW ani přehrávat hlasové paměti';
	@override String get keyerNeedsOperation => 'Chcete-li použít CW klíčovač, otevřete operaci';
	@override String get esmExperimentOff => 'Funkce Enter odesílá zprávy je vypnutá — zapněte ji příkazem EXP ESM';
	@override String cwSending({required Object text}) => 'Vysílání CW: ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'Zpráva CW F${n}: ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'Zpráva CW F${n} nebyla odeslána: rozšíření nejsou připravena';
	@override String voiceMessageError({required Object n, required Object error}) => 'Hlasová zpráva M${n}: ${error}';
	@override String get voiceMessageNotRendered => 'rozšíření nejsou připravena';
	@override String so2rRadioCannotKey({required Object radio}) => 'Nic neodesláno: rádio ${radio} to klíčovat neumí';
	@override String opStyleUnknown({required Object opStyle}) => 'Toto není styl provozu: ${opStyle}';
	@override String get opStyleTrackingOff => 'Sledování Run/S&P je vypnuté — zapněte ho v Nastavení › Logování';
	@override String get opStyleNeedsOperation => 'Chcete-li nastavit Run nebo S&P, otevřete operaci';
	@override String get so2rNoRadioB => 'Nic neodesláno: chcete-li klíčovat z této sady, vyberte rádio B v Konfiguraci stanice';
	@override String get swapExperimentOff => 'SO2R je vypnuté — zapněte ho příkazem EXP SO2R';
	@override String get swapNeedsOperation => 'Chcete-li prohodit rádia, otevřete operaci';
	@override String get swapNoRadioB => 'Nic neprohozeno: vyberte rádio B v Konfiguraci stanice';
	@override String get swapEditing => 'Nic neprohozeno: nejprve dokončete úpravu spojení';
	@override String swapOnAir({required Object radio}) => 'Nic neprohozeno: rádio ${radio} právě vysílá';
	@override String swapKeyerBusy({required Object radio}) => 'Nic neprohozeno: rádio ${radio} má vysílané nebo čekající zprávy';
	@override String get swapLocked => 'Nic neprohozeno: tato operace teď nemůže přijímat změny';
	@override String get swapDone => 'Rádia A a B prohozena';
	@override String swapNotConnected({required Object radio}) => 'Prohozeno, ale rádio ${radio} není připojené a nepřeladilo se';
	@override String get swapNoneConnected => 'Prohozeno, ale ani jedno rádio není připojené, takže se žádné nepřeladilo';
	@override String get swapSplitDone => 'A a B prohozeny';
	@override String get swapSplitOnAir => 'Nic neprohozeno: rádio právě vysílá';
	@override String get swapNothing => 'Není co prohodit: split je vypnutý';
	@override String settingNotStored({required Object label}) => 'Nastavení „${label}“ tuto hodnotu nepřijalo';
}

// Path: commandDialog
class _Translations$commandDialog$cs extends Translations$commandDialog$en {
	_Translations$commandDialog$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Hledejte značky nebo zadejte příkaz';
	@override String noResults({required Object text}) => 'Výrazu „${text}“ nic neodpovídá';
	@override String get sectionCommands => 'Příkazy';
	@override String get sectionGoTo => 'Přejít na';
	@override String get sectionOperations => 'Operace';
	@override String get goHome => 'Domů';
	@override String get goSettings => 'Nastavení';
	@override String get goNewOperation => 'Nová operace';
	@override String get sectionSuggestions => 'Zkuste';
	@override String get lookingUp => 'Vyhledávání značky…';
	@override String get blockedByPane => 'Příkazy nelze používat, když je otevřený panel nebo dialog';
}

// Path: sets
class _Translations$sets$cs extends Translations$sets$en {
	_Translations$sets$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Nová složka';
	@override String get deleteFolder => 'Smazat složku';
	@override String deleteFolderConfirm({required Object name}) => 'Smazat složku ${name}? Její obsah se přesune o úroveň výš.';
	@override String get rename => 'Přejmenovat';
	@override String get duplicate => 'Duplikovat';
	@override String duplicateName({required Object name}) => '${name} kopie';
	@override String duplicateFailed({required Object name, required Object error}) => 'Nepodařilo se duplikovat ${name}: ${error}';
	@override String get moveTo => 'Přesunout do…';
	@override String moveTitle({required Object name}) => 'Přesunout ${name} do';
	@override String get topLevel => 'Nejvyšší úroveň';
	@override String get export => 'Exportovat…';
	@override String get import => 'Importovat…';
	@override String get delete => 'Smazat…';
	@override String get deleteSet => 'Smazat sadu';
	@override String deleteConfirm({required Object name}) => 'Smazat ${name}? Tuto akci nelze vrátit zpět.';
	@override String deleteFailed({required Object name, required Object error}) => 'Nepodařilo se smazat ${name}: ${error}';
	@override String get inUse => 'Používá se';
	@override String actions({required Object name}) => 'Akce pro ${name}';
	@override String get empty => 'Prázdná složka';
	@override String exported({required Object location}) => 'Uloženo do ${location}';
	@override String exportedNamed({required Object names}) => 'Uloženo: ${names}';
	@override String exportFailed({required Object error}) => 'Nepodařilo se exportovat: ${error}';
	@override String importPickerFailed({required Object error}) => 'Nepodařilo se otevřít soubor: ${error}';
	@override String importFailed({required Object filename, required Object error}) => 'Nepodařilo se importovat ${filename}: ${error}';
	@override String imported({required Object name}) => 'Importováno: ${name}';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} není sada, kterou tato aplikace umí přečíst: ${problem}';
	@override String get problemUnreadable => 'není to soubor sady';
	@override String get problemWrongKind => 'obsahuje jiný druh sady';
	@override String get problemNewerVersion => 'vytvořila ho novější verze aplikace';
	@override String get problemMalformed => 'jeho části jsou poškozené';
	@override String get extensionsFolder => 'Rozšíření';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name} pochází z rozšíření ${extension}.\nChcete-li provést změny, vytvořte duplikát v části ${manage} a použijte kopii.';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Importováno: ${name}, s ${n} problémem',
		few: 'Importováno: ${name}, s ${n} problémy',
		other: 'Importováno: ${name}, s ${n} problémy',
	);
	@override String get problems => 'Problémy…';
	@override String problemsTitle({required Object name}) => 'Problémy v ${name}';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} problém',
		few: '${n} problémy',
		other: '${n} problémů',
	);
}

// Path: themes
class _Translations$themes$cs extends Translations$themes$en {
	_Translations$themes$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get label => 'Barevné téma';
	@override String get title => 'Témata';
	@override String get manage => 'Spravovat témata…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'Moje téma';
	@override String get fileLabel => 'Téma Ham2K';
	@override String get fileStem => 'Téma';
	@override String get missing => 'Toto téma není na tomto zařízení';
	@override late final _Translations$themes$modeFixed$cs modeFixed = _Translations$themes$modeFixed$cs._(_root);
	@override String get replaceTitle => 'Nahradit téma';
	@override String replaceText({required Object name}) => 'Téma ${name} už máte. Nahradit ho tímto souborem, nebo ponechat obě?';
	@override String get replace => 'Nahradit';
	@override String get keepBoth => 'Ponechat obě';
	@override String get allLayouts => 'Barevné téma pro všechna rozložení';
	@override String get overrideOption => 'Přepsat…';
	@override String get overrideEdit => 'Upravit přepsání…';
	@override String overrideTitle({required Object name}) => 'Přepsání tématu: ${name}';
	@override String get overrideColors => 'Barvy';
	@override String get overrideColorsHelp => 'Nastavte barvy a upravte je stejně, jako to dělá soubor tématu; použijí se přes téma a režim vybrané výše.';
	@override String get overrideUnreadable => 'Z tohoto textu nelze přepsání načíst.';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$cs extends Translations$keyboardShortcuts$en {
	_Translations$keyboardShortcuts$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Klávesové zkratky';
	@override String get description => 'Přizpůsobte si přiřazení kláves';
	@override String get search => 'Hledat příkazy a klávesy';
	@override late final _Translations$keyboardShortcuts$sets$cs sets = _Translations$keyboardShortcuts$sets$cs._(_root);
	@override String get resetAll => 'Obnovit vše';
	@override String get resetAllTitle => 'Obnovit výchozí u všech zkratek?';
	@override String get resetAllBody => 'Každý příkaz se vrátí ke svým výchozím klávesám a klávesy přiřazené psaným příkazům se odstraní.';
	@override String get resetAllKeepsMidi => 'Příkazům zůstanou ovládací prvky MIDI, které k nim jsou přiřazené.';
	@override String get reset => 'Obnovit výchozí';
	@override String get noKey => 'Žádná klávesa';
	@override String get changed => 'Změněno';
	@override String conflict({required Object keys, required Object commands}) => '${keys} je přiřazeno také k: ${commands}';
	@override String get groupApp => 'Aplikace';
	@override String get groupKeying => 'Klíčování';
	@override String get groupStation => 'Stanice';
	@override String get groupLogging => 'Logování';
	@override String get groupCommands => 'Příkazy';
	@override String get groupFixed => 'Pevné klávesy';
	@override String get contextApp => 'Kdekoli';
	@override String get contextLogView => 'Zobrazení Operace, Lov a Logy';
	@override String get contextOperation => 'Zobrazení Operace, při klíčování rádia přes CAT';
	@override String get contextLogging => 'V panelu logování';
	@override String get contextStation => 'Zobrazení Operace a Lov';
	@override String get addCommand => 'Přidat příkaz…';
	@override String unknownCommand({required Object command}) => 'Neznámý příkaz: ${command}';
	@override late final _Translations$keyboardShortcuts$command$cs command = _Translations$keyboardShortcuts$command$cs._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$cs fixed = _Translations$keyboardShortcuts$fixed$cs._(_root);
	@override late final _Translations$keyboardShortcuts$editor$cs editor = _Translations$keyboardShortcuts$editor$cs._(_root);
	@override late final _Translations$keyboardShortcuts$file$cs file = _Translations$keyboardShortcuts$file$cs._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$cs modifier = _Translations$keyboardShortcuts$modifier$cs._(_root);
	@override late final _Translations$keyboardShortcuts$platform$cs platform = _Translations$keyboardShortcuts$platform$cs._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$cs extends Translations$expiredBuild$en {
	_Translations$expiredBuild$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Platnost tohoto buildu vypršela';
	@override String get body => 'Navštivte prosím ham2k.com a stáhněte si novější verzi.';
	@override String get visit => 'Navštívit ham2k.com';
	@override String get dismiss => 'Přesto pokračovat';
}

// Path: staleness
class _Translations$staleness$cs extends Translations$staleness$en {
	_Translations$staleness$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => 'Čeká na vás důležitá aktualizace';
	@override String get codePushFloorBody => 'Tato verze obsahuje opravu, kterou ještě nemáte.';
	@override String get restartToApply => 'Restartujte aplikaci, aby se použila.';
	@override String get quitAndReopen => 'Ukončete aplikaci a znovu ji otevřete, aby se použila.';
	@override String get reopenToApply => 'Zavřete aplikaci a znovu ji otevřete, aby se použila.';
	@override String get ignoreForNow => 'Zatím ignorovat';
}

// Path: spotting
class _Translations$spotting$cs extends Translations$spotting$en {
	_Translations$spotting$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'Zatím není zalogováno žádné QSO ke spotnutí.';
	@override String get setFrequencyFirst => 'Nejprve nastavte frekvenci.';
	@override String get nothingToSpot => 'Nic ke spotování — žádné rozšíření zde spotování nenabízí.';
	@override String noSuchSource({required Object source, required Object sources}) => 'Žádný zdroj spotů neodpovídá „${source}“ — nainstalované: ${sources}.';
	@override String sourceNotOffered({required Object source, required Object sources}) => '„${source}“ zde spotování nenabízí — k dispozici: ${sources}.';
	@override String selfSpotTo({required Object sources}) => 'Self-spot na ${sources}?';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => 'Self-spot na ${sources} s „${comment}“?';
	@override String selfSpottingTo({required Object sources}) => 'Self-spotování na ${sources}…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => 'Self-spotování na ${sources}: ${comment}';
	@override String spotLastTo({required Object sources}) => 'Spotnout poslední zalogované QSO na ${sources}?';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => 'Spotnout poslední zalogované QSO na ${sources} s „${comment}“?';
	@override String spottingLastTo({required Object sources}) => 'Spotování posledního QSO na ${sources}…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => 'Spotování posledního QSO na ${sources}: ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => 'Spotnout ${call} na ${sources}?';
	@override String spotCallToWithComment({required Object call, required Object sources, required Object comment}) => 'Spotnout ${call} na ${sources} s „${comment}“?';
	@override String spottingCallTo({required Object call, required Object sources}) => 'Spotování ${call} na ${sources}…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => 'Spotování ${call} na ${sources}: ${comment}';
	@override String get incompleteCall => 'Neúplnou značku nelze spotnout — nejprve ji dopište.';
	@override String notACall({required Object call}) => '${call} nelze spotnout — není to volací značka.';
	@override String get needsLiveTime => 'Spotovat lze jen v aktuálním čase.';
	@override String spotFailed({required Object source, required Object message}) => 'Chyba ${source}: ${message}';
	@override String get unknownError => 'neznámá chyba';
	@override String get notSent => 'Spot nebyl odeslán.';
	@override String get allSkipped => 'Spot nebyl odeslán: všechny zdroje spotů ho přeskočily.';
	@override String get notRefreshedOffline => 'Bez připojení — spoty nebyly obnoveny';
	@override String get noDestination => 'Spot nebyl odeslán: žádný cíl ho nepřijímá — viz Cíle v nastavení spotování.';
	@override String get noAutoDestination => 'Žádný cíl nepřijímá automatické respoty — viz Cíle v nastavení spotování.';
}

// Path: dataFiles
class _Translations$dataFiles$cs extends Translations$dataFiles$en {
	_Translations$dataFiles$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'Stahování…';
	@override String get upToDate => 'Již aktuální';
	@override String downloadFailedTitle({required Object name}) => 'Nepodařilo se stáhnout ${name}';
	@override String get downloadFailedWebHint => 'Může jít o problém se sítí, nebo server, na který odkaz vede, nepodporuje přímé stahování z webového prohlížeče. Zkuste aplikaci pro počítač nebo telefon, případně soubor umístěte jinam.';
	@override String get downloadTimedOut => 'Server neodpověděl včas. Zkuste to později.';
	@override String downloadServerError({required Object host, required Object status}) => 'Server ${host} odpověděl chybou (HTTP ${status}). Zkuste to později.';
	@override String downloadNotAvailable({required Object host, required Object status}) => 'Server ${host} nemohl tento soubor poskytnout (HTTP ${status}). Zkontrolujte, zda je jeho adresa stále správná.';
	@override String downloadRefused({required Object host}) => '${host} není adresa, ze které toto rozšíření smí stahovat.';
	@override String downloadNotADatabase({required Object host}) => 'Server ${host} odpověděl něčím jiným než souborem — často jde o přihlašovací stránku Wi-Fi sítě. Zkuste to znovu, až budete online.';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'N1MM nemá pro ${stem} žádný soubor Call History.';
	@override String n1mmHistoryUnavailable({required Object stem}) => 'Stažení souboru Call History z N1MM pro ${stem} se nezdařilo. Zkuste to později.';
	@override String processingFailedTitle({required Object name}) => 'Nepodařilo se zpracovat ${name}';
	@override String importTooSmall({required Object imported, required Object existing}) => 'Stažený soubor obsahoval jen ${imported} z ${existing} záznamů, které jsou na tomto zařízení, proto byly chybějící záznamy ponechány. Obnovením v Nastavení › Offline data ho přesto přijmete.';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Importován ${count} záznam pro ${label}.',
		few: 'Importovány ${count} záznamy pro ${label}.',
		other: 'Importováno ${count} záznamů pro ${label}.',
	);
	@override String importedData({required Object label}) => 'Importována data pro ${label}.';
	@override String get cleanedUpTitle => 'Data rozšíření vyčištěna';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Odstraněna data ${count} datového souboru z rozšíření, která už nejsou nainstalována.',
		few: 'Odstraněna data ${count} datových souborů z rozšíření, která už nejsou nainstalována.',
		other: 'Odstraněna data ${count} datových souborů z rozšíření, která už nejsou nainstalována.',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} záznamů';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} záznam',
		few: '${count} záznamy',
		other: '${count} záznamů',
	);
	@override String get definitionUnavailable => 'Zdroj souboru neposkytl definici — jeho rozšíření se možná právě restartuje nebo je špatně nastavené. Zkuste to za chvíli znovu.';
}

// Path: updates
class _Translations$updates$cs extends Translations$updates$en {
	_Translations$updates$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Aktualizace k dispozici';
	@override String newVersionAvailable({required Object version}) => 'Je k dispozici nová verze (${version}).';
	@override String get getIt => 'Stáhnout';
	@override String get ok => 'OK';
	@override String get updateReady => 'Aktualizace připravena';
	@override String get restartToApply => 'Aktualizace byla stažena. Restartujte aplikaci, aby se použila.';
	@override String get appliesNextLaunch => 'Aktualizace byla stažena. Použije se při příštím otevření aplikace.';
	@override String get restartNow => 'Restartovat nyní';
	@override String get reloadToUpdate => 'Je k dispozici novější verze této stránky. Načtěte stránku znovu a získáte ji.';
	@override String get reloadNow => 'Znovu načíst nyní';
	@override String get checkForUpdates => 'Zkontrolovat aktualizace';
	@override String get checkingForUpdates => 'Kontrola aktualizací…';
	@override String get upToDate => 'Aktuální';
	@override String get checkFailed => 'Nepodařilo se zkontrolovat aktualizace';
	@override String get automaticChecks => 'Kontrolovat automaticky';
	@override String get automaticChecksDescription => 'Nové verze se hledají na pozadí, od příštího spuštění aplikace';
}

// Path: extensionService
class _Translations$extensionService$cs extends Translations$extensionService$en {
	_Translations$extensionService$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => 'Běhové prostředí rozšíření není připraveno.';
	@override String testFailed({required Object error}) => 'Test selhal: ${error}';
	@override String connectedAs({required Object identity}) => 'Připojeno jako ${identity}';
	@override String get invalidFieldConfiguration => 'Neplatná konfigurace pole';
	@override String get invalidValue => 'Neplatná hodnota';
	@override String validationError({required Object error}) => 'Chyba ověření: ${error}';
	@override String actionFailed({required Object error}) => 'Akce selhala: ${error}';
	@override String get commandFailed => 'Příkaz se nepodařilo spustit';
	@override String commandMayNotChangeSettings({required Object name}) => 'Rozšíření ${name} nemůže měnit nastavení: při instalaci o to nepožádalo';
	@override String commandMayNotControlRadio({required Object name}) => 'Rozšíření ${name} nemůže ovládat rádio: při instalaci o to nepožádalo';
	@override String commandDeveloperOnly({required Object name}) => 'Rozšíření ${name} to nemůže spustit: je to jeden z vývojářských příkazů samotné aplikace';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => 'Rozšíření ${name} nastavilo ${setting} na ${value}';
	@override String switchedLayout({required Object name, required Object layout}) => 'Rozšíření ${name} přepnulo na rozložení ${layout}';
	@override String addedLayout({required Object name, required Object layout}) => 'Rozšíření ${name} přidalo rozložení ${layout}';
	@override String changedLayout({required Object name, required Object layout}) => 'Rozšíření ${name} změnilo rozložení ${layout}';
	@override String removedLayout({required Object name, required Object layout}) => 'Rozšíření ${name} odstranilo rozložení ${layout}';
	@override String changedTheme({required Object name}) => 'Rozšíření ${name} změnilo barvy';
	@override String restoredTheme({required Object name}) => 'Rozšíření ${name} vrátilo vaše barvy zpět';
	@override String settingChangeFailed({required Object name}) => 'Rozšíření ${name} nedokázalo změnit nastavení';
	@override String layoutChangeFailed({required Object name}) => 'Rozšíření ${name} nedokázalo změnit rozložení';
	@override String themeChangeFailed({required Object name}) => 'Rozšíření ${name} nedokázalo změnit barvy';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => 'Hlášení teď nelze odeslat';
	@override String get stashUnavailable => 'K Ham2K File Stash se teď nelze připojit';
	@override String activitySearchSourcesFailed({required Object names}) => 'Bez odpovědi na hledání aktivit: ${names}. Některé výsledky proto mohou chybět.';
	@override String get activitySearchSomeSourcesFailed => 'Některá rozšíření aktivit na hledání neodpověděla, takže některé výsledky mohou chybět.';
	@override String timersSuspendedBudget({required Object name}) => 'Rozšíření ${name} strávilo ve svých časovačích příliš mnoho času. Jsou zastaveny, dokud se rozšíření nerestartují.';
	@override String timersSuspendedFailures({required Object name}) => 'Časovače rozšíření ${name} opakovaně selhávaly. Jsou zastaveny, dokud se rozšíření nerestartují.';
	@override String timersSuspendedInterrupted({required Object name}) => 'Rozšíření ${name} se zaseklo v časovači. Jeho časovače jsou zastaveny, dokud se rozšíření nerestartují.';
}

// Path: gpsFollower
class _Translations$gpsFollower$cs extends Translations$gpsFollower$en {
	_Translations$gpsFollower$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'Průběžná poloha z GPS je pozastavena';
	@override String get noPermission => 'Polohu tohoto zařízení nelze určit. Povolte přístup k poloze, aby se poloha operace průběžně aktualizovala.';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$cs extends Translations$operationLocationScreen$en {
	_Translations$operationLocationScreen$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Poloha operace';
	@override String get selectedLocation => 'Vybraná poloha';
	@override String get gridSquare => 'Lokátor Maidenhead';
	@override String get gridInvalid => 'Musí mít 4, 6, 8 nebo 10 znaků, např. FN31pr';
	@override String get suggestedLocations => 'Navrhované polohy';
	@override String get deviceGps => 'GPS zařízení';
	@override String peerGps({required Object device}) => 'GPS z ${device}';
	@override String receiverGps({required Object receiver}) => 'GPS z ${receiver}';
	@override String get liveGps => 'Průběžná poloha z GPS';
	@override String liveGpsNow({required Object grid}) => 'Nyní ${grid} — aktualizuje se každých 5 minut';
	@override String get locating => 'Hledání polohy…';
	@override String get gpsUnavailable => 'Poloha není k dispozici';
	@override String get permissionDenied => 'Oprávnění k poloze zamítnuto';
	@override String get permissionBlocked => 'Oprávnění k poloze zablokováno';
	@override String get moreDetails => 'Další podrobnosti';
	@override String get stateOrProvince => 'Stát nebo provincie (volitelné)';
	@override String get controlsUnavailableTitle => 'Ovládací prvky aktivit nejsou k dispozici';
	@override String get controlsUnavailableReason => 'Tyto reference lze dál používat; jen se nepodařilo spojit s jejich aktivitami.';
	@override String get controlsUnavailableRetry => 'Zkusit znovu';
	@override String get county => 'Okres (volitelné)';
}

// Path: versionLabel
class _Translations$versionLabel$cs extends Translations$versionLabel$en {
	_Translations$versionLabel$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'Verze ${version}';
	@override String patch({required Object patch}) => 'Oprava ${patch}';
	@override String build({required Object build}) => 'build ${build}';
}

// Path: notices
class _Translations$notices$cs extends Translations$notices$en {
	_Translations$notices$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'Zatím žádná oznámení';
	@override String get webStorageInMemory => 'Tento prohlížeč nemohl poskytnout trvalé úložiště — log je jen v paměti a po zavření této karty bude ZTRACEN. Použijte aktuální verzi prohlížeče Chrome, Firefox, Safari nebo Edge.';
	@override String get webStorageUnreliable => 'Tento prohlížeč používá náhradní úložiště, které není bezpečné při více otevřených kartách — mějte otevřenou jen jednu kartu a nechte zapnutou synchronizaci.';
	@override String get logFromNewerBuildTitle => 'Tento log vyžaduje novější verzi';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'Váš log byl zapsán novější verzí této aplikace (verze úložiště ${storage}; tato rozumí verzi ${understood}), proto ho nelze otevřít a nová spojení se nebudou ukládat. Nainstalujte znovu novější verzi — nebo, pokud jste chtěli spustit tento build, nasměrujte ho na jinou datovou složku. Log je v ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'Váš log byl zapsán novější verzí této aplikace (verze úložiště ${storage}; tato rozumí verzi ${understood}), proto ho nelze otevřít a nová spojení se nebudou ukládat. Otevřete tento log raději v té novější verzi.';
	@override String get uncleanQuit => 'Aplikace se minule zavřela dřív, než dokončila ukládání, takže vaše poslední změny mohou chybět.';
	@override String get unfinishedImportTitle => 'Import nebyl dokončen';
	@override String unfinishedImport({required Object filename, required Object total}) => 'Aplikace se zavřela dřív, než dokončila import souboru ${filename}, takže některá z jeho ${total} spojení mohou chybět. Importujte soubor znovu a zbytek se doplní: spojení, která už v logu jsou, se spárují a nepřidají se podruhé.';
	@override String get quitDuringImportTitle => 'Import stále běží';
	@override String quitDuringImport({required Object filename, required Object written, required Object total}) => 'Soubor ${filename} se stále importuje (${written} z ${total} spojení). Pokud aplikaci teď ukončíte, import se v tomto místě zastaví.';
	@override String get quitDuringImportKeep => 'Pokračovat v importu';
	@override String get quitDuringImportQuit => 'Přesto ukončit';
	@override String get preferencesRestoredTitle => 'Nastavení obnoveno ze zálohy';
	@override String get preferencesRestored => 'Soubor nastavení se nepodařilo přečíst, proto aplikace obnovila jeho poslední dobrou kopii. Cokoli jste změnili v předchozí relaci, možná bude třeba nastavit znovu. Nečitelný soubor zůstává uložen vedle něj pod názvem shared_preferences.corrupt-….json.';
	@override String get preferencesResetTitle => 'Nastavení vráceno na výchozí';
	@override String get preferencesReset => 'Soubor nastavení se nepodařilo přečíst a nebyla k dispozici žádná záloha, proto aplikace začala s výchozím nastavením. Nečitelný soubor zůstává ve složce dat aplikace pod názvem shared_preferences.corrupt-….json.';
	@override String autoConnectHeldTitle({required Object name}) => 'Rádio ${name} nebylo připojeno automaticky';
	@override String autoConnectHeld({required Object name}) => 'Aplikace přestala reagovat, když se naposledy začala připojovat k rádiu ${name}, proto ho tentokrát nechala být, aby se to neopakovalo. Zkontrolujte, že je rádio zapnuté a jeho kabel zapojený, a pak u něj v Nastavení stiskněte Připojit.';
	@override String get keychainMoveTitle => 'Některá hesla se nepodařilo přesunout';
	@override String get keychainMove => 'Ham2K Power Logger teď ukládá hesla a přihlašovací údaje do klíčenky pod vlastním názvem, ale některé z vašich se tam zatím nepodařilo přesunout. Dokud se nerozhodnete, používá je dál tam, kde jsou. Můžete to zkusit znovu — macOS si možná vyžádá heslo k přihlašovací klíčence — nebo pokračovat bez nich a zadat je znovu tam, kde budou potřeba.';
	@override String get keychainMoveRetry => 'Zkusit znovu';
	@override String get keychainMoveContinue => 'Pokračovat bez nich';
	@override String get syncAccountReplacedTitle => 'Tento Mac se synchronizuje s novým účtem';
	@override String so2rSplit({required Object radio}) => 'Rádio ${radio} pracuje v SO2R se splitem.';
	@override String get so2rSplitEnd => 'Ukončit split';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'Při přesunu hesel v klíčence se aplikaci nepodařilo přenést synchronizační identitu tohoto Macu, proto ho synchronizační server zařadil pod nový účet (#${account}) a váš log se teď synchronizuje tam. Pokud chcete synchronizovat se svým předchozím účtem (#${previous}), propojte s ním tento Mac znovu v nastavení synchronizace.';
}

// Path: syncAccount
class _Translations$syncAccount$cs extends Translations$syncAccount$en {
	_Translations$syncAccount$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => 'Anonymní účet (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email} (čekající na potvrzení)';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email} (čekající na potvrzení - #${id})';
}

// Path: deepLink
class _Translations$deepLink$cs extends Translations$deepLink$en {
	_Translations$deepLink$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => 'Nejprve spusťte operaci a pak toto spojení odešlete znovu';
	@override String get waitingInOperation => 'Toto spojení čeká v operaci za touto obrazovkou';
	@override String get waitingInChasing => 'Toto spojení čeká v Lovu, za touto obrazovkou';
	@override String unknownActivities({required Object refs}) => 'Toto zařízení nemá aktivitu pro ${refs}, proto byly tyto reference vynechány';
	@override String activitiesUnavailable({required Object refs}) => 'Nepodařilo se spojit s vašimi aktivitami, proto bylo ${refs} vynecháno — zkuste ten odkaz znovu';
	@override String askTitle({required Object sender}) => 'Odkaz od ${sender}';
	@override String get askTitleUnknown => 'Odkaz z jiné aplikace';
	@override String askTune({required Object where}) => 'Naladit rádio na ${where}?';
	@override String askQso({required Object calls}) => 'Vyplnit spojení s ${calls}?';
	@override String askQsoTuned({required Object calls, required Object where}) => 'Vyplnit spojení s ${calls} a naladit rádio na ${where}?';
	@override String askOperation({required Object refs}) => 'Otevřít operaci pro ${refs} a případně spustit novou?';
	@override String get askJoin => 'Požádat o připojení ke sdílené operaci, na kterou tento odkaz vede?';
	@override String askRemember({required Object sender}) => 'Na odkazy od ${sender} se už neptat';
	@override String get askRememberUnknown => 'Na odkazy z žádných jiných aplikací se už neptat';
	@override String get allow => 'Povolit';
	@override String get deny => 'Zamítnout';
}

// Path: confirmDevice
class _Translations$confirmDevice$cs extends Translations$confirmDevice$en {
	_Translations$confirmDevice$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Potvrdit zařízení';
	@override String get codePrompt => 'Zadejte kód zobrazený na zařízení, které se chce připojit k tomuto účtu.';
	@override String get code => 'Kód';
	@override String get lookUp => 'Vyhledat';
	@override String get codeNotFound => 'Tomuto kódu neodpovídá žádná žádost. Platnost kódů vyprší po 10 minutách — požádejte druhé zařízení o nový.';
	@override String get linkExpired => 'Platnost tohoto odkazu vypršela. Požádejte druhé zařízení, aby zobrazilo nový QR kód.';
	@override String areYouSure({required Object device}) => 'Propojit ${device} s tímto účtem?';
	@override String get unnamedDevice => 'nepojmenované zařízení';
	@override String get grantWarning => 'Bude moci číst a měnit každou operaci a každé QSO v tomto účtu.';
	@override String get needsSyncTitle => 'Toto zařízení se zatím nesynchronizuje';
	@override String get needsSyncText => 'Než bude moci přijmout další zařízení, zapněte synchronizaci Ham2K Log Filer a propojte toto zařízení s účtem.';
	@override String get malformedRequest => 'Synchronizační server poslal žádost, kterou tato aplikace nedokázala přečíst. Požádejte druhé zařízení, aby to zkusilo znovu.';
	@override String get linkIt => 'Propojit zařízení';
}

// Path: switchAccounts
class _Translations$switchAccounts$cs extends Translations$switchAccounts$en {
	_Translations$switchAccounts$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'Zatím žádné údaje o účtu';
	@override String get currentAccount => 'Aktuální účet';
	@override String get otherAccounts => 'Ostatní účty';
	@override String get linkToAnother => 'Propojit s jiným účtem';
	@override String get linkWithSibling => 'Propojit s jinou aplikací Ham2K';
	@override String get linkWithPolo => 'Propojit s účtem ve starší verzi';
	@override String get linkWithSiblingDescription => 'Máte nainstalovanou další aplikaci Ham2K. Propojte se s účtem, který se používá v ní.';
	@override String siblingPrompt({required Object app}) => 'Schvalte žádost v aplikaci ${app} a pak se vraťte sem.';
	@override String openSiblingAgain({required Object app}) => 'Znovu otevřít ${app}';
	@override String get siblingNoGrant => 'Nefungovalo to? Otevřete ji znovu, nebo se vraťte zpět a použijte jiný způsob propojení.';
	@override String siblingOpenFailed({required Object app}) => 'Nepodařilo se otevřít ${app}.';
	@override String siblingLinkRenewed({required Object app}) => 'Platnost odkazu vypršela a je připraven nový — znovu otevřete ${app}.';
	@override String get tryAgain => 'Zkusit znovu';
	@override String get linkWithQr => 'Propojit pomocí QR kódu';
	@override String get linkWithQrDescription => 'Naskenujte ho zařízením, které už účet používá';
	@override String get linkWithEmail => 'Propojit pomocí e-mailové adresy';
	@override String get linkWithEmailDescription => 'Potvrďte kódem nebo odkazem v e-mailu';
	@override String get enterEmailPrompt => 'Zadejte e-mailovou adresu účtu, který má toto zařízení používat.';
	@override String get emailAddress => 'E-mailová adresa';
	@override String get linkAccount => 'Propojit účet';
	@override String get copiedCode => 'Kód zkopírován do schránky';
	@override String get copyCode => 'Kopírovat kód';
	@override String codePrompt({required Object email}) => 'Otevřete aplikaci Ham2K na zařízení, které již je propojeno s ${email}, a schvalte žádost zadáním tohoto kódu:';
	@override String get waitingForConfirmation => 'Čekání na potvrzení…';
	@override String get sendEmailInstead => 'Místo toho odeslat potvrzovací e-mail';
	@override String emailSent({required Object email}) => 'Na adresu ${email} byl odeslán e-mail. Otevřete ho a potvrďte žádost o propojení tohoto zařízení.';
	@override String get resendEmail => 'Znovu odeslat e-mail';
	@override String get qrPrompt => 'Naskenujte tento QR kód zařízením, které už je propojeno s požadovaným účtem — například aplikací Ham2K v telefonu.';
	@override String get serverUnreachable => 'Nepodařilo se spojit se synchronizačním serverem. Zkuste to později.';
	@override String get emailRequired => 'Pro propojení zadejte e-mailovou adresu.';
	@override String noAccountForEmail({required Object email}) => 'Pro adresu ${email} nebyl nalezen žádný účet.';
	@override String serverRejected({required Object error}) => 'Synchronizační server žádost odmítl: ${error}';
	@override String get noLinkCode => 'Synchronizační server nevrátil kód pro propojení. Zkuste to později.';
	@override String get noConfirmationCode => 'Synchronizační server neposlal potvrzovací kód. Zkuste to později.';
	@override String get switchNotAccepted => 'Tento účet přepnutí nepřijal. Zkuste ho místo toho propojit pomocí e-mailové adresy.';
	@override String get requestFailed => 'Při komunikaci se synchronizačním serverem se něco pokazilo. Zkuste to později.';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} QSO',
		few: '${count} QSO',
		other: '${count} QSO',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} operace',
		few: '${count} operace',
		other: '${count} operací',
	);
}

// Path: qsonImport
class _Translations$qsonImport$cs extends Translations$qsonImport$en {
	_Translations$qsonImport$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Import operace QSON';
	@override String get description => 'Vytvoří novou operaci ze souboru QSON, jaký exportuje vývojářský režim zde nebo v PoLo.';
	@override String importing({required Object filename}) => 'Import souboru ${filename}…';
	@override String failed({required Object filename, required Object error}) => 'Nepodařilo se importovat ${filename}: ${error}';
	@override String pickerFailed({required Object error}) => 'Nepodařilo se otevřít soubor k importu: ${error}';
	@override String notUtf8({required Object filename}) => '${filename} není text v UTF-8, takže to není soubor QSON';
	@override String notJson({required Object filename}) => '${filename} není soubor JSON, takže to není soubor QSON';
	@override String notOperation({required Object filename}) => '${filename} neobsahuje operaci QSON';
	@override String get busy => 'Import už běží. Než spustíte další, počkejte, až skončí.';
}

// Path: adifImport
class _Translations$adifImport$cs extends Translations$adifImport$en {
	_Translations$adifImport$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Import QSO z ADIF';
	@override String reading({required Object filename}) => 'Čtení souboru ${filename}…';
	@override String comparing({required Object filename}) => 'Porovnávání souboru ${filename} s dřívějšími importy…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} záznam',
		few: '${formatted} záznamy',
		other: '${formatted} záznamů',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Záznamů: ${total}, jedinečných QSO: ${unique}',
		few: 'Záznamů: ${total}, jedinečných QSO: ${unique}',
		other: 'Záznamů: ${total}, jedinečných QSO: ${unique}',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} už je ve vašem logu',
		few: '${formatted} už jsou ve vašem logu',
		other: '${formatted} už je ve vašem logu',
	);
	@override String importedBefore({required Object date}) => 'Tento soubor už byl importován ${date}';
	@override String get downloadCopy => 'Stáhnout';
	@override String copyUnavailable({required Object filename}) => 'Kopii souboru ${filename} se nepodařilo stáhnout.';
	@override String noCopyKept({required Object filename}) => 'Kopie souboru ${filename} není uložena.';
	@override String copySaved({required Object location}) => 'Uloženo do ${location}';
	@override String copySavedNamed({required Object names}) => 'Uloženo: ${names}';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} bylo z vašeho logu smazáno, proto se znovu neimportuje',
		few: '${formatted} byla z vašeho logu smazána, proto se znovu neimportují',
		other: '${formatted} bylo z vašeho logu smazáno, proto se znovu neimportuje',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} QSO neuvádí, pod jakou značkou bylo navázáno',
		few: '${formatted} QSO neuvádějí, pod jakou značkou byla navázána',
		other: '${formatted} QSO neuvádí, pod jakou značkou bylo navázáno',
	);
	@override String get stationCallLabel => 'Importovat je jako';
	@override String get stationCallConfirm => 'Pokračovat';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} bude importováno',
		few: '${formatted} budou importována',
		other: '${formatted} bude importováno',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} nové spojení',
		few: '${formatted} nová spojení',
		other: '${formatted} nových spojení',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} se sloučí s existujícím spojením',
		few: '${formatted} se sloučí s existujícími spojeními',
		other: '${formatted} se sloučí s existujícími spojeními',
	);
	@override String get showChanges => 'Zobrazit změny';
	@override String get hideChanges => 'Skrýt změny';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}';
	@override String get emptyValue => '(prázdné)';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Doplněno ${count} prázdné pole',
		few: 'Doplněna ${formatted} prázdná pole',
		other: 'Doplněno ${formatted} prázdných polí',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'a ${count} další spojení',
		few: 'a ${formatted} další spojení',
		other: 'a ${formatted} dalších spojení',
	);
	@override String get noReplacements => 'Ve vašem logu se nic nenahradí';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} nelze importovat (bez volací značky)',
		few: '${formatted} nelze importovat (bez volací značky)',
		other: '${formatted} nelze importovat (bez volací značky)',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} je třeba zkontrolovat',
		few: '${formatted} je třeba zkontrolovat',
		other: '${formatted} je třeba zkontrolovat',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'U ${count} spojení se nepodařilo přečíst reference a potvrzení',
		few: 'U ${formatted} spojení se nepodařilo přečíst reference a potvrzení',
		other: 'U ${formatted} spojení se nepodařilo přečíst reference a potvrzení',
	);
	@override String partialRefs({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Reference nebo potvrzení z ${programs} mohou být u ${count} spojení neúplné',
		few: 'Reference nebo potvrzení z ${programs} mohou být u ${formatted} spojení neúplné',
		other: 'Reference nebo potvrzení z ${programs} mohou být u ${formatted} spojení neúplné',
	);
	@override String get stackingTypesUnknown => 'Sloučená spojení mohou přijít o referenci — aktivity nedokázaly říct, které typy lze kombinovat. Abyste tomu předešli, zrušte import a zkuste to znovu.';
	@override String get nothingToImport => 'Z tohoto souboru nelze nic importovat';
	@override String get confirm => 'Importovat';
	@override String importing({required Object filename}) => 'Import souboru ${filename}…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Importováno ${count} spojení ze souboru ${filename}',
		few: 'Importována ${formatted} spojení ze souboru ${filename}',
		other: 'Importováno ${formatted} spojení ze souboru ${filename}',
	);
	@override String failed({required Object filename, required Object error}) => 'Nepodařilo se importovat ${filename}: ${error}';
	@override String notAdif({required Object filename}) => '${filename} nevypadá jako soubor ADIF';
	@override String get needsManage => 'Soubory do této sdílené operace může importovat jen její vlastník nebo správce';
	@override String get needsAccountManage => 'Soubory do tohoto účtu může importovat jen jeho vlastník nebo správce';
	@override String stationWarning({required Object calls, required Object station}) => 'Varování: tento ADIF obsahuje QSO od ${calls}, ale pokud budete pokračovat, budou importována jako ${station}.';
	@override String get stationCallJoin => ' a ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} nemá datum a nelze ho importovat',
		few: '${formatted} nemají datum a nelze je importovat',
		other: '${formatted} nemá datum a nelze je importovat',
	);
	@override String activationFound({required Object refs}) => 'Tento soubor zaznamenává aktivaci ${refs}.';
	@override String get addActivation => 'Přidat ji do této operace';
	@override String recordFailed({required Object filename}) => 'Záznam o importu souboru ${filename} se nepodařilo uložit, takže při jeho opětovném importu se nezobrazí, že už byl importován.';
	@override String shortfall({required Object written, required Object planned}) => 'Použít se podařilo jen ${written} z ${planned} — log se změnil, zatímco jste se rozhodovali.';
	@override String get busy => 'Import už běží. Než spustíte další, počkejte, až skončí.';
	@override String tooMany({required Object filename, required Object limit}) => 'Soubor ${filename} má více než ${limit} QSO, což je nejvíc, kolik může operace najednou importovat.';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => 'Soubor ${filename} má více než ${limit} QSO. Import ADIF do operace slouží k přidání několika QSO, ne k nahrání velkého logu — na to použijte zobrazení Logy. V režimu vývojáře ho přesto můžete importovat, pokud jste si jisti.';
	@override String get importAnyway => 'Přesto importovat';
}

// Path: offline
class _Translations$offline$cs extends Translations$offline$en {
	_Translations$offline$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'Internet: OFFLINE';
	@override String get statusOnline => 'Internet: připojeno';
	@override String get noRoute => 'Žádné připojení k síti.';
	@override String get unreachable => 'Síť funguje, ale žádný server neodpovídá — často to znamená, že v prohlížeči čeká přihlašovací stránka.';
	@override String get reachable => 'Všechny služby odpovídají podle očekávání.';
	@override String get whatStops => 'Vyhledávání, spoty a datové soubory jsou pozastaveny. Logování a synchronizace v okolí ne.';
	@override String get servicesTitle => 'Služby';
	@override String get noServices => 'Zatím se neozvala žádná služba.';
	@override String lastSuccess({required Object when}) => 'Naposledy odpověděla před ${when}';
	@override String get neverSucceeded => 'Zatím neodpověděla';
	@override String nextAttempt({required Object when}) => 'Další pokus za ${when}';
	@override String get nextAttemptNow => 'Další pokus je na řadě';
	@override String get retry => 'Zkusit hned';
	@override String get retrying => 'Zkouší se…';
	@override String get retryReached => 'Opět online.';
	@override String get retryUnreachable => 'Stále bez odpovědi.';
	@override String get retryNotAttempted => 'Teď není co odeslat.';
	@override String get retryThrottled => 'Právě jsme to zkusili — chvíli počkejte.';
	@override String get retryDisabled => 'Synchronizace je vypnutá, takže není čím spojení vyzkoušet.';
	@override String get syncService => 'Synchronizace Ham2K LoFi';
	@override String get retryInFlight => 'Už se zkouší — vydržte.';
}

// Path: exportSettings
class _Translations$exportSettings$cs extends Translations$exportSettings$en {
	_Translations$exportSettings$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'Základní nastavení pro všechny exporty, se samostatnými šablonami názvu souboru a titulku pro aktivity s referencemi a pro ostatní aktivity. Každý typ exportu může mít vlastní výchozí hodnoty nebo vlastní nastavení.';
	@override String get referenceActivities => 'Aktivity s referencemi';
	@override String get otherActivities => 'Ostatní aktivity';
	@override String get adifFields => 'Pole ADIF';
	@override String get loadFailed => 'Nastavení exportu se nepodařilo načíst.';
	@override String get retry => 'Zkusit znovu';
	@override String get compactFileNamesDescriptionOn => 'Kompaktní názvy souborů, např. N0CALL@US-1234-20260715.adi.';
	@override String get compactFileNamesDescriptionOff => 'Popisné názvy souborů, např. 2026-07-15 N0CALL at US-1234.adi.';
	@override String get includePrivateDataDescriptionOn => 'Včetně jmen, adres, e-mailů, poznámek a přesných poloh v souborech ADIF.';
	@override String get includePrivateDataDescriptionOff => 'Bez jmen, adres, e-mailů a poznámek; polohy jsou omezeny na šestiznakové lokátory.';
	@override String get includeLookupDataDescriptionOn => 'Včetně informací ze služeb vyhledávání značek.';
	@override String get includeLookupDataDescriptionOff => 'Bez informací ze služeb vyhledávání značek; ručně zadané hodnoty zůstávají.';
	@override String get customTemplatesDescriptionOn => 'Vaše vlastní šablony jsou aktivní a lze je upravit níže.';
	@override String get customTemplatesDescriptionOff => 'Aktivní jsou výchozí šablony. Vaše vlastní šablony zůstávají uloženy na později.';
	@override String get type => 'Typ exportu';
	@override String get defaults => 'Výchozí';
	@override String get includeLookupData => 'Zahrnout data z vyhledávání';
	@override String get customTemplates => 'Vlastní šablony';
	@override String get filenameTemplate => 'Šablona názvu souboru';
	@override String get compactFilenameTemplate => 'Šablona kompaktního názvu souboru';
	@override String get titleTemplate => 'Šablona titulku';
	@override String get adifNotesTemplate => 'ADIF QSO poznámky';
	@override String get adifCommentTemplate => 'ADIF QSO komentáře';
	@override String get adifQslMessageTemplate => 'ADIF QSL zpráva';
	@override String get shared => 'Nastavení platí pro všechna rozšíření, která používají tento typ exportu.';
}

// Path: templateEditor
class _Translations$templateEditor$cs extends Translations$templateEditor$en {
	_Translations$templateEditor$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'Náhled:';
	@override String get reset => 'Obnovit výchozí';
	@override String get docs => 'Dokumentace šablon';
	@override String get preview => 'Ukázkový náhled';
	@override String get reference => 'Nápověda k šablonám';
	@override String get attributes => 'Dostupné atributy';
	@override String get filters => 'Filtry';
	@override String get flowControl => 'Řízení toku';
	@override String get unavailable => 'Náhled není k dispozici, dokud nejsou rozšíření připravena.';
	@override String get empty => '(prázdný výstup)';
}

// Path: fileOpen
class _Translations$fileOpen$cs extends Translations$fileOpen$en {
	_Translations$fileOpen$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'Přetáhněte soubor sem';
	@override String chooseTitle({required Object filename}) => 'Otevřít ${filename}';
	@override String cannotOpen({required Object filename}) => 'Nelze otevřít ${filename}';
	@override String get cannotOpenDetail => 'Obsah tohoto souboru nerozpoznáváme';
	@override String get installExtension => 'Nainstalovat rozšíření';
	@override String get importKeyboardShortcuts => 'Importovat jako sadu klávesových zkratek';
	@override String get importCwMessages => 'Importovat jako sadu CW zpráv';
	@override String get importVoiceMessages => 'Importovat jako sadu hlasových zpráv';
	@override String get importTheme => 'Importovat jako téma';
	@override String get importIntoLogs => 'Importovat do zobrazení Logy';
	@override String importInto({required Object name}) => 'Importovat do ${name}';
	@override String get importAsOperation => 'Importovat jako novou operaci';
	@override String importLayoutInto({required Object view}) => 'Importovat jako rozložení zobrazení ${view}';
	@override String get importChaseClaims => 'Importovat do zobrazení Lov';
}

// Path: sharedOperations
class _Translations$sharedOperations$cs extends Translations$sharedOperations$en {
	_Translations$sharedOperations$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Připojili jste se ke sdílené operaci';
	@override String joinedFor({required Object owner}) => 'Připojili jste se ke sdílené operaci stanice ${owner}';
	@override String get asked => 'Požádali jste o připojení. Rozhodne vlastník nebo správce';
	@override String askedTo({required Object title, required Object owner}) => 'Požádali jste o připojení k operaci ${title}. Rozhodne ${owner} nebo správce';
	@override String get unknownCode => 'Žádná sdílená operace nemá tento kód pro připojení';
	@override String get removed => 'Toto zařízení bylo z této operace odebráno';
	@override String get rateLimited => 'Příliš mnoho pokusů. Zkuste to později';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Příliš mnoho pokusů. Zkuste to znovu za ${count} minutu',
		few: 'Příliš mnoho pokusů. Zkuste to znovu za ${count} minuty',
		other: 'Příliš mnoho pokusů. Zkuste to znovu za ${count} minut',
	);
	@override String get ownOperation => 'To je jedna z vašich operací';
	@override String get unexpected => 'Nepodařilo se připojit: odpovědi nebylo možné porozumět';
	@override String get noAccount => 'Pro připojení ke sdílené operaci zapněte synchronizaci v Nastavení';
	@override String failed({required Object error}) => 'Nepodařilo se připojit: ${error}';
	@override String get unavailable => 'Nepodařilo se spojit se synchronizačním serverem a připojit se';
	@override String get noNearby => 'Žádné zařízení v okolí nemá tento kód pro připojení a synchronizační server je nedostupný';
	@override String request({required Object call}) => '${call} žádá o připojení';
	@override String requestTo({required Object call, required Object title}) => '${call} žádá o připojení k operaci ${title}';
	@override String get requestOpen => 'Otevřít';
	@override String joinedTo({required Object title}) => 'Připojili jste se k operaci ${title}';
	@override String declinedFor({required Object owner}) => 'Vaše žádost o připojení ke sdílené operaci stanice ${owner} byla zamítnuta';
	@override String get declined => 'Vaše žádost o připojení ke sdílené operaci byla zamítnuta';
	@override String recoverFrom({required Object title, required Object device}) => 'Obnovit operaci ${title} ze zařízení ${device}?';
	@override String recoverAnyFrom({required Object device}) => 'Obnovit vaši sdílenou operaci ze zařízení ${device}?';
	@override String get recover => 'Obnovit';
	@override String get recoverLater => 'Teď ne';
	@override late final _Translations$sharedOperations$proposed$cs proposed = _Translations$sharedOperations$proposed$cs._(_root);
	@override late final _Translations$sharedOperations$ended$cs ended = _Translations$sharedOperations$ended$cs._(_root);
	@override String get noAnswer => 'Zařízení v okolí s tímto kódem pro připojení neodpovědělo. Zkuste to znovu';
	@override late final _Translations$sharedOperations$refused$cs refused = _Translations$sharedOperations$refused$cs._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$cs extends Translations$diagInfo$en {
	_Translations$diagInfo$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Diagnostické informace';
	@override String get gathering => 'Shromažďování diagnostických informací…';
	@override String get copy => 'Kopírovat';
	@override String get copied => 'Diagnostické informace zkopírovány do schránky';
	@override String get send => 'Odeslat na server';
	@override String get sent => 'Odesláno. Děkujeme!';
	@override String get notSent => 'Tento build neumí odesílat hlášení. Zkopírujte místo toho text a pošlete nám ho';
	@override String get sendFailed => 'Odeslání se nepodařilo. Zkopírujte místo toho text a pošlete nám ho';
	@override String get offline => 'Jste offline. Zkopírujte místo toho text a pošlete nám ho';
	@override String get copyFailed => 'Zkopírování se nepodařilo. Označte text a zkopírujte ho ručně';
}

// Path: wrapped
class _Translations$wrapped$cs extends Translations$wrapped$en {
	_Translations$wrapped$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get close => 'Zavřít Wrapped';
	@override String get previous => 'Předchozí snímek';
	@override String get next => 'Další snímek';
	@override String shareMessage({required Object year}) => 'Můj rok ${year} v éteru s Ham2K Power Logger #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'Snímek se nepodařilo sdílet. Zkuste to znovu.';
	@override String saveFailed({required Object error}) => 'Snímek se nepodařilo uložit: ${error}';
	@override String get copyFailed => 'Obrázek se nepodařilo vložit do schránky. Zkuste to znovu.';
	@override late final _Translations$wrapped$footer$cs footer = _Translations$wrapped$footer$cs._(_root);
	@override late final _Translations$wrapped$intro$cs intro = _Translations$wrapped$intro$cs._(_root);
	@override late final _Translations$wrapped$totals$cs totals = _Translations$wrapped$totals$cs._(_root);
	@override late final _Translations$wrapped$bandsModes$cs bandsModes = _Translations$wrapped$bandsModes$cs._(_root);
	@override late final _Translations$wrapped$activations$cs activations = _Translations$wrapped$activations$cs._(_root);
	@override late final _Translations$wrapped$hunting$cs hunting = _Translations$wrapped$hunting$cs._(_root);
	@override String programRefs({required Object unit, required Object program}) => '${unit} ${program}';
	@override late final _Translations$wrapped$programs$cs programs = _Translations$wrapped$programs$cs._(_root);
	@override late final _Translations$wrapped$people$cs people = _Translations$wrapped$people$cs._(_root);
	@override late final _Translations$wrapped$dxcc$cs dxcc = _Translations$wrapped$dxcc$cs._(_root);
	@override late final _Translations$wrapped$map$cs map = _Translations$wrapped$map$cs._(_root);
	@override late final _Translations$wrapped$distance$cs distance = _Translations$wrapped$distance$cs._(_root);
	@override late final _Translations$wrapped$time$cs time = _Translations$wrapped$time$cs._(_root);
	@override late final _Translations$wrapped$endings$cs endings = _Translations$wrapped$endings$cs._(_root);
	@override late final _Translations$wrapped$support$cs support = _Translations$wrapped$support$cs._(_root);
	@override late final _Translations$wrapped$notice$cs notice = _Translations$wrapped$notice$cs._(_root);
	@override late final _Translations$wrapped$settingsRow$cs settingsRow = _Translations$wrapped$settingsRow$cs._(_root);
}

// Path: common.list
class _Translations$common$list$cs extends Translations$common$list$en {
	_Translations$common$list$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} a ${second}';
	@override String more({required Object first, required Object rest}) => '${first}, ${rest}';
}

// Path: home.nav
class _Translations$home$nav$cs extends Translations$home$nav$en {
	_Translations$home$nav$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Operace';
	@override String get chase => 'Lov';
	@override String get logs => 'Logy';
	@override String get maps => 'Mapy';
	@override String get settings => 'Nastavení';
}

// Path: home.panels
class _Translations$home$panels$cs extends Translations$home$panels$en {
	_Translations$home$panels$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Seznam operací';
	@override String get operationsDescription => 'Vaše operace, od nejnovější.';
	@override String get version => 'Aktuální verze';
	@override String get versionDescription => 'Logo Ham2K, název této aplikace a build, který používáte.';
}

// Path: home.logs
class _Translations$home$logs$cs extends Translations$home$logs$en {
	_Translations$home$logs$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logy';
	@override String get titleFor => 'Logy pro';
	@override String get emptyCallsigns => 'Zatím žádné zalogované QSO';
	@override String emptyQsos({required Object call}) => 'Žádné QSO pro ${call}';
	@override String get mapNoSelection => 'Vyberte QSO a zobrazí se na mapě';
	@override String get searchHint => 'Hledat značku nebo jméno';
	@override String get noSearchMatches => 'Žádné QSO neodpovídá vašemu hledání';
	@override String get readFailed => 'Tento log se nepodařilo přečíst';
	@override String get refreshFailed => 'Tento log se nepodařilo obnovit, proto se zobrazuje tak, jak byl naposledy přečten';
	@override String get exportStale => 'Tento log se nepodařilo obnovit a v exportu by chybělo, co se od té doby změnilo';
	@override late final _Translations$home$logs$unreadable$cs unreadable = _Translations$home$logs$unreadable$cs._(_root);
	@override String get titleAll => 'Všechny logy';
	@override String get allCallsigns => 'Všechny volací značky';
	@override String get noOperation => 'Není součástí operace';
	@override String get unsavedTitle => 'Neuložené změny';
	@override String get unsavedBody => 'Toto QSO má změny, které jste neuložili.';
	@override String get pendingDeleteBody => 'Toto QSO je označeno ke smazání.';
	@override String get editGone => 'Neuloženo: toto QSO už v tomto logu není.';
	@override String get discard => 'Zahodit';
	@override late final _Translations$home$logs$sheet$cs sheet = _Translations$home$logs$sheet$cs._(_root);
	@override late final _Translations$home$logs$groupBy$cs groupBy = _Translations$home$logs$groupBy$cs._(_root);
	@override late final _Translations$home$logs$period$cs period = _Translations$home$logs$period$cs._(_root);
	@override late final _Translations$home$logs$periodTitle$cs periodTitle = _Translations$home$logs$periodTitle$cs._(_root);
	@override late final _Translations$home$logs$columns$cs columns = _Translations$home$logs$columns$cs._(_root);
	@override late final _Translations$home$logs$imports$cs imports = _Translations$home$logs$imports$cs._(_root);
	@override late final _Translations$home$logs$qsl$cs qsl = _Translations$home$logs$qsl$cs._(_root);
	@override late final _Translations$home$logs$panels$cs panels = _Translations$home$logs$panels$cs._(_root);
	@override late final _Translations$home$logs$import$cs import = _Translations$home$logs$import$cs._(_root);
	@override late final _Translations$home$logs$review$cs review = _Translations$home$logs$review$cs._(_root);
}

// Path: chase.station
class _Translations$chase$station$cs extends Translations$chase$station$en {
	_Translations$chase$station$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stanice pro lov';
	@override String get stationLabel => 'Stanice: ';
	@override String get operatorLabel => 'Op: ';
	@override String get noLocation => 'Žádná poloha';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$cs extends Translations$chase$periodInline$en {
	_Translations$chase$periodInline$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get today => 'dnes';
	@override String get thisWeek => 'tento týden';
	@override String get last14Days => 'za posledních 14 dní';
	@override String get thisMonth => 'tento měsíc';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$cs extends Translations$chase$periodStats$en {
	_Translations$chase$periodStats$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get today => 'Statistiky za dnešek';
	@override String get thisWeek => 'Statistiky za tento týden';
	@override String get last14Days => 'Statistiky za posledních 14 dní';
	@override String get thisMonth => 'Statistiky za tento měsíc';
}

// Path: chase.period
class _Translations$chase$period$cs extends Translations$chase$period$en {
	_Translations$chase$period$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get today => 'Dnes';
	@override String get thisWeek => 'Tento týden';
	@override String get last14Days => 'Posledních 14 dní';
	@override String get thisMonth => 'Tento měsíc';
}

// Path: chase.goals
class _Translations$chase$goals$cs extends Translations$chase$goals$en {
	_Translations$chase$goals$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cíle lovu';
	@override String remove({required Object name}) => 'Přestat lovit ${name}';
	@override String get extensionsTitle => 'Další programy pro lov';
	@override String setSetting({required Object label}) => 'Nastavit: ${label}';
	@override String settingTitle({required Object program, required Object label}) => '${program} ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} není lokátor';
}

// Path: chase.panels
class _Translations$chase$panels$cs extends Translations$chase$panels$en {
	_Translations$chase$panels$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSO';
	@override String get loggingDescription => 'Ovládací prvky logování nad QSO z lovu v daném období.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Právě logovaná značka, nebo statistiky za období.';
	@override String get spots => 'Spoty';
	@override String get spotsDescription => 'Stanice spotnuté v éteru, připravené k lovu.';
	@override String get map => 'Mapa';
	@override String get mapDescription => 'QSO z daného období a právě logovaná stanice.';
}

// Path: chase.claims
class _Translations$chase$claims$cs extends Translations$chase$claims$en {
	_Translations$chase$claims$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get checking => 'Kontrola QSO pro lov';
	@override String rebuilding({required Object program}) => 'Kontrola logu pro ${program}';
	@override String progress({required Object done, required Object total}) => '${done} z ${total} QSO';
}

// Path: chase.notice
class _Translations$chase$notice$cs extends Translations$chase$notice$en {
	_Translations$chase$notice$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => 'Nové ${program}';
	@override String newRefGuess({required Object program}) => 'Pravděpodobně nové ${program}';
	@override String newBand({required Object program}) => 'Nové pásmo ${program}';
	@override String newBandGuess({required Object program}) => 'Pravděpodobně nové pásmo ${program}';
	@override String newMode({required Object program}) => 'Nový mód ${program}';
	@override String newModeGuess({required Object program}) => 'Pravděpodobně nový mód ${program}';
	@override String unconfirmed({required Object program}) => '${program} nepotvrzeno';
	@override String programGuess({required Object notice}) => 'Pravděpodobně: ${notice}';
}

// Path: chase.alerts
class _Translations$chase$alerts$cs extends Translations$chase$alerts$en {
	_Translations$chase$alerts$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Upozornění';
	@override String get newRef => 'Nová reference';
	@override String get newBand => 'Nové pásmo';
	@override String get newMode => 'Nový mód';
	@override String get unconfirmed => 'Nepotvrzeno';
}

// Path: chase.imports
class _Translations$chase$imports$cs extends Translations$chase$imports$en {
	_Translations$chase$imports$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => 'Import: ${label}';
	@override String pickTitle({required Object file}) => 'Importovat soubor ${file} jako';
	@override String done({required Object program, required Object file, required Object count}) => 'Importováno položek ${program} ze souboru ${file}: ${count}';
	@override String doneSkipped({required Object program, required Object file, required Object count, required Object skipped}) => 'Importováno položek ${program} ze souboru ${file}: ${count}, přeskočeno nečitelných: ${skipped}';
	@override String nothing({required Object file, required Object program}) => 'Soubor ${file} neobsahuje nic, co lze importovat pro ${program}';
	@override String failed({required Object file, required Object program}) => 'Soubor ${file} se pro ${program} nepodařilo přečíst';
	@override String unreadable({required Object program, required Object skipped, required Object file}) => 'Pro ${program} se nepodařilo přečíst žádný z ${skipped} záznamů v souboru ${file}';
	@override String noProgram({required Object file}) => 'Žádný program pro lov neumí importovat soubor ${file}';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$cs extends Translations$dialogs$lookupDespiteAssistance$en {
	_Translations$dialogs$lookupDespiteAssistance$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vyhledat online?';
	@override String get body => 'Asistence je pro tuto operaci vypnutá. Vyhledání všech QSO použije pro tento jeden průchod online služby jako QRZ.';
	@override String bodyRules({required Object rules}) => 'Asistence je pro tuto operaci vypnutá kvůli dodržení pravidel ${rules}. Vyhledání všech QSO použije pro tento jeden průchod online služby jako QRZ.';
	@override String get action => 'Vyhledat online';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$cs extends Translations$dialogs$callChange$en {
	_Translations$dialogs$callChange$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => 'Neplatná volací značka: ${call}';
	@override String invalidCallsigns({required Object calls}) => 'Neplatné volací značky: ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => 'Dosud vysílal operátor ${previous}. U nových spojení bude zaznamenán operátor ${typed}.';
	@override String operatorNoneSoFar({required Object typed}) => 'Dosud nebyl zaznamenán žádný operátor. U nových spojení bude zaznamenán operátor ${typed}.';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'Tato operace už obsahuje spojení operátorů ${calls}. Operátor ${typed} bude zaznamenán jen u nových.';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Zaznamenat ${typed} jako operátora i u již zalogovaného spojení',
		few: 'Zaznamenat ${typed} jako operátora i u všech ${count} již zalogovaných spojení',
		other: 'Zaznamenat ${typed} jako operátora i u všech ${count} již zalogovaných spojení',
	);
	@override String get operatorSeveralStations => 'Při provozu s více stanicemi v éteru nejsou samostatní operátoři podporováni';
	@override String get contactsUnreadable => 'Spojení této operace se nepodařilo přečíst, proto se zde při změně volací značky nenabídne jejich aktualizace';
	@override String restampFailed({required Object error}) => 'Již zalogovaná spojení se nepodařilo aktualizovat, proto nebyly provedeny žádné změny: ${error}';
	@override String restampShortfall({required Object written, required Object planned}) => 'Aktualizováno ${written} z ${planned} spojení — zbytek už v této operaci není';
}

// Path: operation.tabs
class _Translations$operation$tabs$cs extends Translations$operation$tabs$en {
	_Translations$operation$tabs$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSO';
	@override String get info => 'INFO';
	@override String get spots => 'SPOTY';
	@override String get map => 'MAPA';
	@override String get qsosPlain => 'QSO';
	@override String get clock => 'Hodiny';
	@override String get weather => 'Počasí';
	@override String get website => 'Web';
	@override String get remoteScreen => 'Vzdálená obrazovka';
	@override String get solar => 'Sluneční aktivita';
	@override String get radio => 'Rádio';
	@override String get summaries => 'Souhrny operace';
}

// Path: operation.positions
class _Translations$operation$positions$cs extends Translations$operation$positions$en {
	_Translations$operation$positions$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'Tuto operaci zatím nesdílí žádná další pracoviště.';
	@override String positionLabel({required Object number}) => 'Prac.: ${number}';
	@override String operatorLabel({required Object call}) => 'Op: ${call}';
	@override String get unnamedPosition => 'Jiné pracoviště';
	@override String get thisDevice => 'Naše pracoviště';
	@override String get nameIn => ' v ';
	@override String get panelTitle => 'Pracoviště';
	@override String get panelDescription => 'Co právě teď loguje každé pracoviště, které sdílí tuto operaci.';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$cs extends Translations$operation$lifecycle$en {
	_Translations$operation$lifecycle$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get paused => 'Pozastaveno';
	@override String pausedFor({required Object time}) => 'Pozastaveno už ${time}';
	@override String get completed => 'Operace dokončena';
	@override String get start => 'Označit začátek';
	@override String get pause => 'Pozastavit';
	@override String get continueOperation => 'Pokračovat';
	@override String get restart => 'Spustit znovu';
	@override String get exports => 'Exporty';
	@override String get end => 'Dokončit operaci';
	@override String get moveFailed => 'Nepodařilo se změnit stav operace';
	@override String get started => 'Spuštěno';
	@override String get restarted => 'Spuštěno znovu';
	@override String restartedAfter({required Object name, required Object time}) => '${name} po ${time}';
	@override String get finished => 'Dokončeno';
	@override String finishedWith({required Object name, required Object qsos, required Object time}) => '${name}, ${qsos} za ${time}';
	@override String lastExportAgo({required Object time}) => 'Poslední export\n${time}';
	@override String lastExportOn({required Object date}) => 'Poslední export dne\n${date}';
	@override String get justNow => 'právě teď';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'před ${count} minutou',
		few: 'před ${count} minutami',
		other: 'před ${count} minutami',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'před ${count} hodinou',
		few: 'před ${count} hodinami',
		other: 'před ${count} hodinami',
	);
}

// Path: operation.menu
class _Translations$operation$menu$cs extends Translations$operation$menu$en {
	_Translations$operation$menu$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'Zobrazit pole RST';
	@override String get showStateField => 'Zobrazit pole Stát';
	@override String get showGridField => 'Zobrazit pole Lokátor';
	@override String get showOptionalFields => 'Zobrazit volitelná logovací pole';
	@override String get includeOurExchange => 'Zahrnout naši výměnu do logovacích polí';
	@override String get showDeletedQsos => 'Zobrazit smazaná QSO';
	@override String get showDeletedOps => 'Zobrazit smazané operace';
	@override String get showQsoNumbers => 'Zobrazit čísla QSO';
	@override String get lookupAllQsos => 'Vyhledat všechna QSO';
	@override String get loggingSettingsTitle => 'Nastavení logování';
	@override String get actionsSection => 'Akce';
}

// Path: operation.layout
class _Translations$operation$layout$cs extends Translations$operation$layout$en {
	_Translations$operation$layout$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Přidat panel';
	@override String get availableSection => 'Dostupné panely';
	@override String panelSettings({required Object panel}) => 'Nastavení panelu ${panel}';
	@override String get panelSettingsAction => 'Nastavení panelu';
	@override String get panelImportFile => 'Importovat ze souboru…';
	@override String get panelExportFile => 'Exportovat do souboru…';
	@override String panelFileSaved({required Object location}) => 'Uloženo do ${location}';
	@override String panelFileFailed({required Object error}) => 'Nepodařilo se uložit soubor: ${error}';
	@override String panelFileUnreadable({required Object error}) => 'Nepodařilo se přečíst soubor: ${error}';
	@override String panelImportFailed({required Object panel}) => 'Panel ${panel} tento soubor nepřijal';
	@override String panelMenuFailed({required Object panel, required Object entry}) => 'Panel ${panel} nemohl provést akci ${entry}';
	@override String panelSettingsFailed({required Object panel}) => 'Panelu ${panel} se nepodařilo uložit nastavení';
	@override String get viewName => 'Zobrazení operace';
	@override String get viewOptions => 'Možnosti rozložení zobrazení';
	@override String get viewTitleBuiltIn => 'Toto zobrazení je součástí aplikace, stejně jako jeho název';
	@override String get resetOptions => 'Obnovit výchozí';
	@override String get removePane => 'Odstranit';
	@override String resetPaneConfirm({required Object panel}) => 'Obnovit výchozí nastavení panelu ${panel}?';
	@override String get resetPaneConfirmBody => 'Jeho název, záhlaví a velikost se vrátí na výchozí. Zbytek rozložení zůstane beze změny.';
	@override String get resetViewConfirm => 'Obnovit výchozí rozložení tohoto zobrazení?';
	@override String get resetViewConfirmBody => 'Panely se vrátí do výchozího uspořádání a možnosti zobrazení i všech panelů se vrátí na výchozí.';
	@override String paneOptionsTitle({required Object panel}) => 'Nastavení rozložení panelu ${panel}';
	@override String get paneTitle => 'Název';
	@override String get paneShowHeader => 'Zobrazit záhlaví';
	@override String get paneShowHeaderTabset => 'Zobrazuje se vždy, když tento panel sdílí skupinu — přes záhlaví se dostanete k ostatním';
	@override String get paneInherit => 'Stejně jako v aplikaci';
	@override String get searchHint => 'Hledat panely';
	@override String get noPanelsMatch => 'Žádný panel neodpovídá hledání.';
	@override String get nothingToAdd => 'Toto zobrazení už obsahuje všechny možné panely';
	@override String addPanel({required Object panel}) => 'Přidat panel ${panel}';
	@override String showPreview({required Object panel}) => 'Náhled panelu ${panel}';
	@override String missingExtension({required Object name}) => 'Chybí rozšíření „${name}“';
	@override String get missingExtensionEnable => 'Povolit';
	@override String get missingExtensionInstall => 'Nainstalovat…';
	@override String get missingExtensionWontRun => 'Tato verze se nespustí. Aktualizujte ji v Nastavení › Rozšíření.';
	@override String get missingExtensionUnavailable => 'V této aplikaci není k dispozici';
	@override String get missingExtensionNotInCatalog => 'Není v katalogu';
	@override String get missingExtensionCatalogUnreachable => 'Nepodařilo se připojit ke katalogu. Zkuste to znovu';
	@override String get missingExtensionFailed => 'Nepovedlo se to. Zkuste to znovu';
	@override String get previewUnavailable => 'Náhled tohoto panelu se nepodařilo zobrazit.';
	@override String get nestedPaneTitle => 'Více';
	@override late final _Translations$operation$layout$layouts$cs layouts = _Translations$operation$layout$layouts$cs._(_root);
	@override String get editLayout => 'Upravit rozložení';
	@override String get editingLayout => 'Úprava rozložení';
	@override String get editingLayoutShort => 'Úprava';
	@override String get revertLayout => 'Zahodit změny rozložení';
	@override String get done => 'Hotovo';
	@override String get layoutUnreadableTitle => 'Rozložení se nepodařilo přečíst';
	@override String get layoutUnreadableBody => 'Vaše uložené rozložení se nepodařilo přečíst, proto se místo něj zobrazuje výchozí uspořádání. Původní rozložení se nepřepíše, dokud se nerozhodnete toto ponechat.';
	@override String get layoutUnreadableAction => 'Použít toto rozložení';
	@override String panelRenderFailed({required Object panel}) => 'Panel ${panel} se nepodařilo zobrazit';
	@override String panelOverCharacters({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: odeslal více než ${max} znaků';
	@override String panelOverElements({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: jeho grafika má více než ${max} prvků';
	@override String panelOverDepth({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: jeho grafika je vnořená do více než ${max} úrovní';
	@override String panelNotArtwork({required Object panel}) => 'Panel ${panel} se nepodařilo zobrazit: jeho grafika není soběstačná';
	@override String panelOverLayers({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: jeho scéna má více než ${max} vrstev';
	@override String panelOverControls({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: jeho scéna má více než ${max} ovládacích prvků';
	@override String panelOverItems({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: část jeho scény má více než ${max} položek';
	@override String panelOverStringLength({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: řetězec ve scéně je delší než ${max} znaků';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: jeho rozložení je vnořené do více než ${max} úrovní';
	@override String get panelRenderRetry => 'Zkusit znovu';
	@override String get panelActionFailed => 'Tato akce panelu selhala. Zkuste to znovu.';
	@override late final _Translations$operation$layout$panels$cs panels = _Translations$operation$layout$panels$cs._(_root);
	@override String get htmlPanelUnsupported => 'Tento panel potřebuje webové zobrazení, které tato platforma neposkytuje';
	@override String get htmlPanelUnsupportedOnWeb => 'Tento panel potřebuje izolované prostředí, které webová verze nemůže poskytnout';
}

// Path: operation.export
class _Translations$operation$export$cs extends Translations$operation$export$en {
	_Translations$operation$export$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exporty operace';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Exporty operace: ${n} QSO',
		few: 'Exporty operace: ${n} QSO',
		other: 'Exporty operace: ${n} QSO',
	);
	@override String get logTitle => 'Exporty logu';
	@override String get chaseTitle => 'Exporty lovu';
	@override String get filesTitle => 'Exporty souborů';
	@override String get cloudSync => 'Synchronizace v cloudu Ham2K';
	@override String get syncNow => 'Synchronizovat nyní';
	@override String get syncOff => 'Synchronizace je vypnutá';
	@override String syncFailed({required Object error}) => 'Synchronizace selhala: ${error}';
	@override String get syncNotRun => 'Synchronizace neproběhla. Zkontrolujte v Nastavení položku Synchronizace v cloudu Ham2K.';
	@override String get syncedOperation => 'Operace je synchronizována';
	@override String get unsyncedOperation => 'Operace má nesynchronizované změny';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} QSO v této operaci',
		few: '${n} QSO v této operaci',
		other: '${n} QSO v této operaci',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} QSO k exportu',
		few: '${n} QSO k exportu',
		other: '${n} QSO k exportu',
	);
	@override String get progressTitle => 'Exportování';
	@override String progressCount({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${done} z ${n} QSO',
		few: '${done} z ${n} QSO',
		other: '${done} z ${n} QSO',
	);
	@override String qsosSynced({required Object total}) => 'Všechna QSO (${total}) jsou synchronizována';
	@override String qsosPending({required Object pending, required Object total}) => '${pending} z ${total} QSO čeká na synchronizaci';
	@override String eventsSynced({required Object total}) => 'Synchronizované značky událostí: ${total}';
	@override String eventsPending({required Object pending, required Object total}) => '${pending} z ${total} značek událostí čeká';
	@override String get loading => 'Načítání možností exportu…';
	@override String get noOptions => 'Nejsou k dispozici žádné formáty exportu (rozšíření se ještě spouštějí?)';
	@override String get nothingLogged => 'Zatím není co exportovat — tato operace nemá žádné QSO.';
	@override String get share => 'Sdílet';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Uložit ${n} soubor',
		few: 'Uložit ${n} soubory',
		other: 'Uložit ${n} souborů',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Sdílet ${n} soubor',
		few: 'Sdílet ${n} soubory',
		other: 'Sdílet ${n} souborů',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Exportovat ${n} soubor',
		few: 'Exportovat ${n} soubory',
		other: 'Exportovat ${n} souborů',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Stáhnout ${n} soubor',
		few: 'Stáhnout ${n} soubory',
		other: 'Stáhnout ${n} souborů',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Uložit ${n} sloučený soubor',
		few: 'Uložit ${n} sloučené soubory',
		other: 'Uložit ${n} sloučených souborů',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Uložit ${n} soubor',
		few: 'Uložit všechny ${n} soubory',
		other: 'Uložit všech ${n} souborů',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Sdílet ${n} sloučený soubor',
		few: 'Sdílet ${n} sloučené soubory',
		other: 'Sdílet ${n} sloučených souborů',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Sdílet ${n} soubor',
		few: 'Sdílet všechny ${n} soubory',
		other: 'Sdílet všech ${n} souborů',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Exportovat ${n} sloučený soubor',
		few: 'Exportovat ${n} sloučené soubory',
		other: 'Exportovat ${n} sloučených souborů',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Exportovat ${n} soubor',
		few: 'Exportovat všechny ${n} soubory',
		other: 'Exportovat všech ${n} souborů',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Stáhnout ${n} sloučený soubor',
		few: 'Stáhnout ${n} sloučené soubory',
		other: 'Stáhnout ${n} sloučených souborů',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Stáhnout ${n} soubor',
		few: 'Stáhnout všechny ${n} soubory',
		other: 'Stáhnout všech ${n} souborů',
	);
	@override String saveOne({required Object name}) => 'Uložit ${name}';
	@override String shareOne({required Object name}) => 'Sdílet ${name}';
	@override String exportOne({required Object name}) => 'Exportovat ${name}';
	@override String downloadOne({required Object name}) => 'Stáhnout ${name}';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Uschovat ${n} soubor',
		few: 'Uschovat ${n} soubory',
		other: 'Uschovat ${n} souborů',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Uschovat ${n} sloučený soubor',
		few: 'Uschovat ${n} sloučené soubory',
		other: 'Uschovat ${n} sloučených souborů',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Uschovat ${n} soubor',
		few: 'Uschovat všechny ${n} soubory',
		other: 'Uschovat všech ${n} souborů',
	);
	@override String get settingsButton => 'Nastavení exportu';
	@override String get settingsTitle => 'Nastavení exportu';
	@override late final _Translations$operation$export$compactFileNames$cs compactFileNames = _Translations$operation$export$compactFileNames$cs._(_root);
	@override late final _Translations$operation$export$includePrivateData$cs includePrivateData = _Translations$operation$export$includePrivateData$cs._(_root);
	@override String get resultTitle => 'Export dokončen';
	@override String get resultFailedTitle => 'Export selhal';
	@override String get resultPartialTitle => 'Export neúplný';
	@override String get replaceTitle => 'Nahradit existující soubory?';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Soubor ${names} už v této složce je. Nahradit ho?',
		few: '${count} z těchto souborů už v této složce jsou: ${names}. Nahradit je?',
		other: '${count} z těchto souborů už v této složce je: ${names}. Nahradit je?',
	);
	@override String get replaceConfirm => 'Nahradit';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Tento soubor se nepodařilo vytvořit:',
		few: 'Tyto soubory se nepodařilo vytvořit:',
		other: 'Tyto soubory se nepodařilo vytvořit:',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Exportován ${n} soubor do ${path}',
		few: 'Exportovány ${n} soubory do ${path}',
		other: 'Exportováno ${n} souborů do ${path}',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Exportován ${n} soubor: ${path}',
		few: 'Exportovány ${n} soubory: ${path}',
		other: 'Exportováno ${n} souborů: ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Sdílen ${n} soubor',
		few: 'Sdíleny ${n} soubory',
		other: 'Sdíleno ${n} souborů',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Stažen ${n} soubor',
		few: 'Staženy ${n} soubory',
		other: 'Staženo ${n} souborů',
	);
	@override String exportFailed({required Object error}) => 'Export selhal: ${error}';
	@override late final _Translations$operation$export$stash$cs stash = _Translations$operation$export$stash$cs._(_root);
	@override late final _Translations$operation$export$push$cs push = _Translations$operation$export$push$cs._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$cs extends Translations$operation$spots$en {
	_Translations$operation$spots$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Vašim filtrům neodpovídají žádné spoty';
	@override String get disabledNoLocal => 'Spoty jsou pro tuto operaci vypnuté, žádné ručně zadané';
	@override String get disabledLocalOff => 'Spoty jsou pro tuto operaci vypnuté, povolte Místní spoty v Nastavení › Spotování';
	@override String error({required Object error}) => 'Nepodařilo se načíst spoty: ${error}';
	@override String get unknownBand => 'Jiné';
	@override String get auto => 'Automaticky';
	@override String autoValue({required Object value}) => 'Automaticky (nyní ${value})';
	@override String valueAuto({required Object value}) => '${value} (auto)';
	@override String get any => 'Libovolné';
	@override String get allBands => 'Všechna pásma';
	@override String get allModes => 'Všechny módy';
	@override String get phoneAndCw => 'Fónie a CW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} spot',
		few: '${count} spoty',
		other: '${count} spotů',
	);
	@override String spotsCountFiltered({required Object count, required Object total}) => 'Zobrazeno ${count} z ${total} spotů';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Obnovte pro zobrazení ${count} změny',
		few: 'Obnovte pro zobrazení ${count} změn',
		other: 'Obnovte pro zobrazení ${count} změn',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} min';
	@override String get callsOfNote => 'Zajímavé značky';
	@override String get yourSpots => 'Vaše spoty';
	@override String get picks => 'Výběr asistentů';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} spot skryt (${names})',
		few: '${count} spoty skryty (${names})',
		other: '${count} spotů skryto (${names})',
	);
	@override String get showHidden => 'Zobrazit';
	@override String get hideHidden => 'Skrýt';
	@override String get allSpots => 'Všechny spoty';
	@override late final _Translations$operation$spots$continents$cs continents = _Translations$operation$spots$continents$cs._(_root);
	@override late final _Translations$operation$spots$filters$cs filters = _Translations$operation$spots$filters$cs._(_root);
	@override String get unavailableTitle => 'Spoty nejsou k dispozici';
	@override String unavailableText({required Object sources}) => 'Bez odpovědi od ${sources}.';
	@override String get failedTitle => 'Chyba zdroje spotů';
	@override String failedText({required Object sources}) => 'Chyba od ${sources}.';
	@override String get slideLogIt => 'Zalogovat';
	@override String get slideIgnore => 'Ignorovat';
	@override String get slideRestore => 'Obnovit';
	@override late final _Translations$operation$spots$logConflict$cs logConflict = _Translations$operation$spots$logConflict$cs._(_root);
}

// Path: operation.import
class _Translations$operation$import$cs extends Translations$operation$import$en {
	_Translations$operation$import$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => 'Integrace';
	@override String integrationSettingsButton({required Object title}) => 'Nastavení ${title}';
	@override String get manageIntegrationExtensions => 'Spravovat integrační rozšíření…';
	@override String get importAdifAction => 'Importovat QSO z ADIF';
	@override String get protocolStatusReceiving => 'Data se přijímají';
	@override String get protocolStatusNoData => 'V poslední době nepřišla žádná data';
	@override String protocolBindError({required Object error}) => 'Nepodařilo se spustit naslouchání: ${error}';
	@override String get protocolPortShared => 'Port používá jiná aplikace';
	@override String captureFailed({required Object error}) => 'Příchozí QSO se nepodařilo uložit, ukládání se opakuje: ${error}';
	@override String listenFor({required Object program}) => 'Naslouchat programu ${program}';
	@override String listenerOffer({required Object program}) => 'Nainstalujte jeho rozšíření a zachytávejte QSO, která loguje ${program}';
	@override String get heardSectionTitle => 'Naslouchání QSO';
	@override String get senderThisComputer => 'Tento počítač';
	@override String get senderNetwork => 'Síť';
	@override String get senderNothingHeard => 'Zatím nic';
	@override String senderComputer({required Object name, required Object address}) => '${name} (${address})';
	@override String get thisDeviceNoAddress => '(tento počítač není v žádné síti)';
	@override String senderApps({required Object apps, required Object address}) => '${apps} na ${address}';
	@override String senderAppsThisComputer({required Object apps}) => '${apps} na tomto počítači';
	@override String senderAppsNetwork({required Object apps}) => '${apps} v síti';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} QSO přidáno',
		few: '${count} QSO přidána',
		other: '${count} QSO přidáno',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} QSO čeká',
		few: '${count} QSO čekají',
		other: '${count} QSO čeká',
	);
	@override String get senderAddToOperation => 'Přidat do operace';
	@override String get senderAddToChasing => 'Přidat do lovu';
	@override String get senderStopAdding => 'Přestat přidávat';
	@override String stationMismatch({required Object call}) => 'Zalogováno jako ${call}, ne jako stanice této operace';
	@override String stationMismatchChasing({required Object call}) => 'Zalogováno jako ${call}, ne jako stanice pro lov';
	@override String get discardAction => 'Zahodit';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} nové QSO z ${programs}',
		few: '${count} nová QSO z ${programs}',
		other: '${count} nových QSO z ${programs}',
	);
	@override String get gapDialogTitle => 'Zahrnout dřívější záznamy?';
	@override String gapDialogBody({required Object count}) => 'Dříve, před výpadkem dat, bylo zachyceno ještě ${count} QSO. Zahrnout i je?';
	@override String get gapDialogRecentOnly => 'Jen ty nedávné';
	@override String gapDialogIncludeAll({required Object count}) => 'Zahrnout všech ${count}';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$cs extends Translations$map$outlineIssue$en {
	_Translations$map$outlineIssue$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get link => 'Problémy?';
	@override String get title => 'Nahlásit problém s obrysem';
	@override String get reference => 'Který obrys';
	@override String get severity => 'Jak vážné to je?';
	@override String get minor => 'Drobnost';
	@override String get major => 'Velký problém';
	@override String get explanation => 'Co je na něm špatně?';
	@override String get explanationHint => 'Co obrys zachycuje špatně a kde';
	@override String get send => 'Odeslat';
	@override String get sending => 'Odesílání hlášení — děkujeme';
	@override String get copy => 'Kopírovat hlášení';
	@override String get notSent => 'Hlášení se nepodařilo odeslat';
	@override String get copied => 'Hlášení zkopírováno';
	@override String get notCopied => 'Hlášení se nepodařilo zkopírovat';
}

// Path: map.postcard
class _Translations$map$postcard$cs extends Translations$map$postcard$en {
	_Translations$map$postcard$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get button => 'Pohlednice z operace';
	@override String title({required Object title}) => 'Pohlednice pro ${title}';
	@override String get portrait => 'Na výšku';
	@override String get landscape => 'Na šířku';
	@override String get square => 'Čtverec';
	@override String get save => 'Uložit…';
	@override String get download => 'Stáhnout';
	@override String get share => 'Sdílet';
	@override String get copy => 'Kopírovat';
	@override String get copied => 'Zkopírováno do schránky';
	@override String saved({required Object path}) => 'Uloženo do ${path}';
	@override String downloaded({required Object name}) => 'Staženo: ${name}';
	@override String savedMany({required Object path, required Object count}) => 'Do ${path} uloženo obrázků: ${count}';
	@override String savedFiles({required Object names}) => 'Uloženo: ${names}';
	@override String savePartial({required Object error, required Object names}) => '${error} — už uloženo: ${names}';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${error} — první strana už byla uložena',
		few: '${error} — první ${count} strany už byly uloženy',
		other: '${error} — prvních ${count} stran už bylo uloženo',
	);
	@override String get saveToPhotos => 'Uložit do Fotek';
	@override String get saveToGallery => 'Uložit do Galerie';
	@override String get saveToFiles => 'Uložit do Souborů…';
	@override String get savedToPhotos => 'Uloženo do Fotek';
	@override String savedManyToPhotos({required Object count}) => 'Do Fotek uloženo obrázků: ${count}';
	@override String get savedToGallery => 'Uloženo do galerie';
	@override String savedManyToGallery({required Object count}) => 'Do galerie uloženo obrázků: ${count}';
	@override String get photosDenied => 'Přístup k Fotkám je pro tuto aplikaci vypnutý — povolte v Nastavení „Pouze přidávat fotky“';
	@override String get photosRestricted => 'Přidávání do Fotek je v tomto zařízení omezeno funkcí Čas u obrazovky nebo profilem zařízení';
	@override String downloadedMany({required Object count}) => 'Stahování obrázků (${count}) — pokud se prohlížeč zeptá, povolte to';
	@override String get mapLeftOut => 'Mapa se nenačetla, proto byla vynechána';
	@override String withMapLeftOut({required Object outcome}) => '${outcome} — mapa se nenačetla, proto byla vynechána';
	@override String continued({required Object title}) => '${title} (pokračování)';
	@override String get previousPage => 'Předchozí strana';
	@override String get nextPage => 'Další strana';
	@override String pageOf({required Object page, required Object count}) => 'Strana ${page} z ${count}';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} Q',
		few: '${count} Qs',
		other: '${count} Qs',
	);
	@override String get options => 'Možnosti pohlednice';
	@override String get bandLegend => 'Zobrazit legendu pásem';
	@override String get grayline => 'Zobrazit šedou linii';
	@override String get sectionsAndOrder => 'Sekce souhrnu a jejich pořadí';
	@override String get sectionDays => 'Jednotlivé dny';
	@override String get reset => 'Obnovit výchozí';
	@override String failed({required Object error}) => 'Pohlednici se nepodařilo vytvořit: ${error}';
	@override String get mapNotReady => 'Mapa se nedonačetla. Zkontrolujte připojení a zkuste to znovu.';
	@override String saveFailed({required Object error}) => 'Pohlednici se nepodařilo uložit: ${error}';
	@override String get copyFailed => 'Obrázek se nepodařilo vložit do schránky. Zkuste to znovu.';
	@override String get shareFailed => 'Pohlednici se nepodařilo sdílet. Zkuste to znovu.';
	@override String get fileName => 'pohlednice';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$cs extends Translations$activitiesView$gpsOrReference$en {
	_Translations$activitiesView$gpsOrReference$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kterou polohu máme použít?';
	@override String body({required Object distance, required Object ref}) => 'Vaše poloha z GPS je ${distance} od ${ref}';
	@override String refBody({required Object ref, required Object distance, required Object other}) => '${ref} je ${distance} od ${other}';
	@override String get gps => 'Poloha z GPS';
	@override String get currentGps => 'Aktuální poloha z GPS';
	@override String get liveGps => 'Průběžná poloha z GPS';
	@override String liveGpsNow({required Object grid}) => 'Nyní ${grid} — aktualizuje se každých 5 minut';
	@override String get liveGpsFailed => 'Průběžnou polohu z GPS se nepodařilo změnit';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$cs extends Translations$loggingControls$info$en {
	_Translations$loggingControls$info$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'Zatím žádná QSO… Vzhůru do éteru!';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSO';
	@override String qsosInTime({required Object count, required Object time}) => '${count} za ${time}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/h';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate} (pozastaveno ${paused}, aktivně ${active})';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/den';
	@override String sinceLast({required Object time}) => '${time} od posledního';
	@override String ratePer10({required Object rate}) => '${rate} Q/h za posledních 10';
	@override String ratePer100({required Object rate}) => '${rate} Q/h za posledních 100';
	@override String distanceTo({required Object distance}) => '${distance} k';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) k';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) k';
	@override String distanceAway({required Object distance}) => '${distance} daleko';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) daleko';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) daleko';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer}: ${notice}';
	@override String get noticeDupe => 'Duplicita!';
	@override String get noticeNewBand => 'Nové pásmo';
	@override String get noticeNewMode => 'Nový mód';
	@override String get noticeNewDXCC => 'Nové DXCC';
	@override String get noticeNewState => 'Nový stát';
	@override String get noticeNewProvince => 'Nová provincie';
	@override String get noticeNewDay => 'Nový den';
	@override String get noticeNewRef => 'Nová reference';
	@override String get noticeNewMult => 'Nový multiplikátor';
	@override String get noticeNewZone => 'Nová zóna';
	@override String get noticeInvalidMode => 'Špatný mód';
	@override String get noticeInvalidBand => 'Špatné pásmo';
	@override String get noticeInvalidCategory => 'Nelze navázat';
	@override String get noticeOverTime => 'Čas vypršel';
	@override String get noticeWorkedBefore => 'Už v logu';
	@override String get noticeNewPark => 'Nový park';
	@override String get noticeNewSection => 'Nová sekce';
	@override String get noticeBonusStation => 'Bonusová stanice!';
	@override String get noticeMissingExchange => 'Chybí výměna';
	@override String get noticeInvalidExchange => 'Chybná výměna';
	@override String get noticeUnknownEvent => 'Neznámá událost';
	@override String get noticeIncompleteCall => 'Neúplná značka — nebodováno';
	@override String get noticeOurGrid => 'Nastavte náš lokátor';
	@override String get noticeRareCounty => 'Vzácný okres!';
	@override String get noticeOurLocation => 'Nastavte náš okres';
	@override String get noticeShortGrid => 'Lokátor je příliš krátký';
}

// Path: qsoList.find
class _Translations$qsoList$find$cs extends Translations$qsoList$find$en {
	_Translations$qsoList$find$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'Najít v logu (${shortcut})';
	@override String get menuItemNoShortcut => 'Najít v logu';
	@override String get hint => 'Číslo QSO nebo značka';
	@override String get noMatches => 'Žádná shoda';
	@override String get noOperationQsos => 'Žádné QSO v této operaci';
	@override String get noPeriodQsos => 'Žádné QSO v tomto období';
	@override String get outsideQsosOne => '1 QSO mimo tuto operaci';
	@override String outsideQsosOther({required Object count}) => '${count} QSO mimo tuto operaci';
	@override String get pastQsosOne => '1 dřívější QSO';
	@override String pastQsosOther({required Object count}) => 'Dřívější QSO: ${count}';
}

// Path: callInfo.history
class _Translations$callInfo$history$cs extends Translations$callInfo$history$en {
	_Translations$callInfo$history$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '${n} za posledních 7 dní';
	@override String today({required Object n}) => '${n} dnes';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} QSO',
		few: '${n} QSO',
		other: '${n} QSO',
	);
}

// Path: settings.theme
class _Translations$settings$theme$cs extends Translations$settings$theme$en {
	_Translations$settings$theme$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Režim vzhledu';
	@override String get system => 'Podle nastavení systému';
	@override String get light => 'Světlý';
	@override String get dark => 'Tmavý';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$cs extends Translations$settings$themeDescription$en {
	_Translations$settings$themeDescription$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get system => 'Řídí se nastavením systému';
	@override String get light => 'Vždy ve světlém režimu';
	@override String get dark => 'Vždy v tmavém režimu';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$cs extends Translations$settings$fontScaleOpts$en {
	_Translations$settings$fontScaleOpts$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => 'Nejmenší--';
	@override String get smallestMinus => 'Nejmenší-';
	@override String get smallest => 'Nejmenší';
	@override String get smaller => 'Menší';
	@override String get normal => 'Normální';
	@override String get larger => 'Větší';
	@override String get largest => 'Největší';
	@override String get largestPlus => 'Největší+';
	@override String get largestPlusPlus => 'Největší++';
}

// Path: settings.keepDeviceAwake
class _Translations$settings$keepDeviceAwake$cs extends Translations$settings$keepDeviceAwake$en {
	_Translations$settings$keepDeviceAwake$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Udržovat zařízení aktivní';
	@override String get descriptionOn => 'Zařízení zůstává aktivní, když jste v zobrazení logování nebo probíhá synchronizace';
	@override String get descriptionOff => 'Zařízení usíná jako obvykle';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$cs extends Translations$settings$layoutDensityOpts$en {
	_Translations$settings$layoutDensityOpts$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Automatická';
	@override String get densest => 'Nejhustší';
	@override String get dense => 'Hustá';
	@override String get normal => 'Normální';
	@override String get sparse => 'Řídká';
	@override String get sparsest => 'Nejřidší';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$cs extends Translations$settings$distanceUnitsOpts$en {
	_Translations$settings$distanceUnitsOpts$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'Kilometry';
	@override String get miles => 'Míle';
}

// Path: settings.logging
class _Translations$settings$logging$cs extends Translations$settings$logging$en {
	_Translations$settings$logging$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logování';
	@override late final _Translations$settings$logging$leftieMode$cs leftieMode = _Translations$settings$logging$leftieMode$cs._(_root);
	@override late final _Translations$settings$logging$countryFlags$cs countryFlags = _Translations$settings$logging$countryFlags$cs._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$cs countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$cs._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$cs suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$cs._(_root);
	@override late final _Translations$settings$logging$showBearing$cs showBearing = _Translations$settings$logging$showBearing$cs._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$cs showReverseBearing = _Translations$settings$logging$showReverseBearing$cs._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$cs swapLoggingFields = _Translations$settings$logging$swapLoggingFields$cs._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$cs swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$cs._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$cs trackOpStyle = _Translations$settings$logging$trackOpStyle$cs._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$cs trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$cs._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$cs alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$cs._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$cs autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$cs._(_root);
	@override late final _Translations$settings$logging$defaultReport$cs defaultReport = _Translations$settings$logging$defaultReport$cs._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$cs defaultReportCW = _Translations$settings$logging$defaultReportCW$cs._(_root);
	@override String invalidReport({required Object example}) => 'Neúplný report: zadejte ho číslicemi, např. ${example}';
	@override late final _Translations$settings$logging$defaultReportFT8$cs defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$cs._(_root);
	@override late final _Translations$settings$logging$numbersRow$cs numbersRow = _Translations$settings$logging$numbersRow$cs._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$cs numbersRowExtra = _Translations$settings$logging$numbersRowExtra$cs._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$cs numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$cs._(_root);
	@override String get bands => 'Preferovaná pásma';
	@override String get modes => 'Preferované módy';
}

// Path: settings.catServer
class _Translations$settings$catServer$cs extends Translations$settings$catServer$en {
	_Translations$settings$catServer$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT server';
	@override String get description => 'Umožňuje jiným aplikacím (WSJT-X, logovacím programům atd.) ovládat rádio přes Ham2K Power Logger.';
	@override String get protocol => 'Protokol';
	@override late final _Translations$settings$catServer$protocolOpts$cs protocolOpts = _Translations$settings$catServer$protocolOpts$cs._(_root);
	@override String get port => 'Port';
	@override String get openAccess => 'Otevřený přístup';
	@override String get openAccessOn => 'Připojit se může libovolný počítač v místní síti.';
	@override String get openAccessOff => 'Připojit se mohou pouze aplikace na tomto počítači.';
	@override String get allowTransmit => 'Povolit aplikacím vysílat';
	@override String allowTransmitOn({required Object minutes}) => 'Aplikace mohou klíčovat PTT rádia, vždy nejvýše ${minutes} min v kuse.';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'Aplikace na libovolném počítači v místní síti mohou klíčovat PTT rádia, vždy nejvýše ${minutes} min v kuse.';
	@override String get allowTransmitOff => 'Aplikace nemohou rádio klíčovat. Použijte VOX nebo jejich vlastní nastavení PTT.';
	@override String get allowTransmitUnsupported => 'Rádio hlavního VFO nelze z aplikace Ham2K Power Logger klíčovat, aplikace přes něj tedy nemohou vysílat.';
	@override String get off => 'Vypnuto.';
	@override String starting({required Object protocol}) => '${protocol}, spouštění…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol} na portu ${port}. Připojení klienti: ${clients}.';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol} na portu ${port}, ale není připojeno žádné rádio hlavního VFO.';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol} nemůže naslouchat na portu ${port}: ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol} nemůže naslouchat na portu ${port}: používá ho jiný program, často samotný ${protocol}. Zavřete ten program nebo zvolte jiný port.';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol} nemůže naslouchat na portu ${port}: tento počítač to nepovoluje. Zvolte port nad 1024.';
	@override String stopped({required Object protocol, required Object port}) => '${protocol} přestal naslouchat na portu ${port}. Zkouší se znovu…';
}

// Path: settings.cluster
class _Translations$settings$cluster$cs extends Translations$settings$cluster$en {
	_Translations$settings$cluster$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'DX cluster';
	@override String get description => 'Server, kam rozšíření odesílají spoty a odkud je čtou; přihlašují se jako operátor.';
	@override String get connect => 'Připojovat se ke clusteru';
	@override String get connectOn => 'Rozšíření se ke clusteru připojují, když ho potřebují';
	@override String get connectOff => 'Ke clusteru se nic nepřipojuje';
	@override String get nodeFilters => 'Nastavovat filtry v clusteru';
	@override String get nodeFiltersOn => 'Rozšíření omezují, co vám cluster posílá, i pro vaše další clusterové programy';
	@override String get nodeFiltersOff => 'Cluster posílá vše, co propustí jeho filtry pro vaši značku';
	@override String get console => 'Zobrazit konzoli';
	@override String get consoleDescription => 'Co cluster posílá, a místo pro zadávání příkazů';
	@override String get consoleTitle => 'Konzole clusteru';
	@override String get consoleConnect => 'Připojit';
	@override String get consoleDisconnect => 'Odpojit';
	@override String get consoleCommand => 'Příkaz';
	@override String get consoleEmpty => 'Zatím nic. Připojte se, nebo počkejte, až cluster použije některé rozšíření.';
	@override String consoleRetry({required Object command}) => 'Odesílá se znovu: ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => 'Neodesláno: ${command} (${reason})';
	@override String get server => 'Server clusteru';
	@override String get selectServer => 'Vybrat server';
	@override String get serverOther => 'Jiný';
	@override String serverOtherIncomplete({required Object node}) => 'Zatím není zadán žádný server, spoty tedy jdou na ${node}';
	@override String get customHost => 'Server';
	@override String get customPort => 'Port';
	@override String get password => 'Heslo';
	@override String get passwordDescription => 'Jen pokud je potřeba';
	@override String passwordStored({required Object node}) => 'Heslo pro ${node} je uloženo';
	@override String get scrollback => 'Uchovávané řádky';
	@override String scrollbackOpt({required Object count}) => '${count} řádků';
	@override String get connection => 'Připojení';
	@override String get statusIdle => 'Nepřipojeno. Připojí se, když to některé rozšíření potřebuje. Klepnutím otestujete.';
	@override String statusConnecting({required Object node}) => 'Připojování k ${node}…';
	@override String statusConnected({required Object node, required Object call}) => 'Připojeno k ${node} jako ${call}.';
	@override String statusFailed({required Object node, required Object reason}) => 'Nepodařilo se připojit k uzlu ${node}: ${reason}';
	@override String get statusUnsupported => 'Ve webové verzi není k dispozici.';
	@override String get statusOff => 'Vypnuto. Chcete-li ho používat, zapněte volbu Připojovat se ke clusteru.';
	@override late final _Translations$settings$cluster$errors$cs errors = _Translations$settings$cluster$errors$cs._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$cs extends Translations$settings$spotting$en {
	_Translations$settings$spotting$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotování';
	@override String get respotInterval => 'Automatický respot každých';
	@override String minutes({required Object minutes}) => '${minutes} min';
	@override String get autoRespotByDefault => 'Automatický respot jako výchozí';
	@override String get autoRespotByDefaultOn => 'Automatický respot se zapíná po odeslání jakéhokoli spotu';
	@override String get autoRespotByDefaultOff => 'Automatický respot se zapíná jen ručně';
	@override String get pulseBeforeRespot => 'Pulzovat před každým automatickým respotem';
	@override String pulseBeforeRespotOn({required Object seconds}) => 'Štítek Spotování pulzuje modře ${seconds} sekund před každým respotem';
	@override String get pulseBeforeRespotOff => 'Před automatickým respotem se nepulzuje';
	@override String get localSpots => 'Povolit místní spoty';
	@override String get localSpotsDescription => 'Ukládat značky, které slyšíte, do seznamu spotů';
	@override String get destinations => 'Cíle';
	@override String get destinationAll => 'Všechny spoty';
	@override String get destinationQrvQrt => 'Jen QRV a QRT';
	@override String get destinationExceptAuto => 'Vše kromě automatických respotů';
	@override String get destinationNone => 'Neodesílat spoty';
}

// Path: settings.radio
class _Translations$settings$radio$cs extends Translations$settings$radio$en {
	_Translations$settings$radio$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ovládání přes CAT';
	@override String get loggingAndCat => 'Logování a CAT';
	@override String get tuningSection => 'Ladění';
	@override String get keyerSection => 'Klíčovač';
	@override String get servicesSection => 'Služby';
	@override String get stationConfigurationSection => 'Konfigurace stanice';
	@override String get moreSettings => 'Další nastavení konfigurace stanice';
	@override late final _Translations$settings$radio$units$cs units = _Translations$settings$radio$units$cs._(_root);
	@override late final _Translations$settings$radio$pttKey$cs pttKey = _Translations$settings$radio$pttKey$cs._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$cs smartVfoSnap = _Translations$settings$radio$smartVfoSnap$cs._(_root);
	@override late final _Translations$settings$radio$snapDebounce$cs snapDebounce = _Translations$settings$radio$snapDebounce$cs._(_root);
	@override late final _Translations$settings$radio$snapLongMove$cs snapLongMove = _Translations$settings$radio$snapLongMove$cs._(_root);
	@override late final _Translations$settings$radio$snapMinMove$cs snapMinMove = _Translations$settings$radio$snapMinMove$cs._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$cs snapMinSpeed = _Translations$settings$radio$snapMinSpeed$cs._(_root);
	@override late final _Translations$settings$radio$enterSends$cs enterSends = _Translations$settings$radio$enterSends$cs._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$cs keyerSpeed = _Translations$settings$radio$keyerSpeed$cs._(_root);
	@override late final _Translations$settings$radio$cwMessages$cs cwMessages = _Translations$settings$radio$cwMessages$cs._(_root);
	@override late final _Translations$settings$radio$keyerControl$cs keyerControl = _Translations$settings$radio$keyerControl$cs._(_root);
	@override late final _Translations$settings$radio$voiceMessages$cs voiceMessages = _Translations$settings$radio$voiceMessages$cs._(_root);
	@override late final _Translations$settings$radio$voiceWords$cs voiceWords = _Translations$settings$radio$voiceWords$cs._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$cs avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$cs._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$cs zeroBeatRange = _Translations$settings$radio$zeroBeatRange$cs._(_root);
}

// Path: settings.help
class _Translations$settings$help$cs extends Translations$settings$help$en {
	_Translations$settings$help$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nápověda a zdroje';
	@override String get description => 'Komunita a podpora';
	@override String get forums => 'Ham2K Fóra';
	@override String get forumsDescription => 'Najděte pomoc, dejte zpětnou vazbu, diskutujte o nápadech…';
	@override String get chat => 'Ham2K Chat';
	@override String get chatDescription => 'Discord server pro naši online komunitu';
	@override String get youtube => 'Ham2K YouTube';
	@override String get youtubeDescription => 'Videa a živé vysílání';
	@override String get instagram => 'Ham2K Instagram';
	@override String get instagramDescription => 'Protože nikdy nemůžete mít příliš mnoho fotografií…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => 'Sledujte nás pro novinky a aktualizace';
	@override String get contact => 'Kontaktujte nás';
	@override String get contactDescription => 'help@ham2k.com — ale nejprve zkuste fóra nebo chat!';
}

// Path: settings.exports
class _Translations$settings$exports$cs extends Translations$settings$exports$en {
	_Translations$settings$exports$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exporty a importy';
	@override String get fileOptions => 'Možnosti exportu souborů';
	@override String get services => 'Služby';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}: ${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$cs extends Translations$settings$assistants$en {
	_Translations$settings$assistants$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Asistenti';
	@override String get on => 'Sledují, dokud je otevřená operace';
	@override String get off => 'Vypnuto';
	@override String get connectedApps => 'Připojené aplikace';
	@override String get connectedAppsHint => 'Agentní aplikace v tomto počítači, například Claude nebo Gemini, se mohou s vaším souhlasem připojit k Ham2K Power Logger pomocí příkazu halo-mcp.';
	@override String get setupCommand => 'Příkaz halo-mcp';
	@override String get setupClaudeCode => 'Přidat do Claude Code';
	@override String get setupOtherApps => 'Přidat do jiné agentní aplikace';
	@override String get setupOtherAppsDescription => 'Zkopíruje položku mcpServers, kterou čtou Claude Desktop, Cursor, Gemini CLI a další';
	@override String get setupCopied => 'Zkopírováno do schránky';
	@override String get setupNoCommand => 'Tento build Ham2K Power Logger neobsahuje příkaz halo-mcp.';
	@override String get setupMoveApp => 'Ham2K Power Logger běží z dočasného umístění. Chcete-li nastavit agentní aplikaci, přesuňte ho do složky Aplikace a otevřete ho odtud.';
	@override String connectedAppsPortInUse({required Object port}) => 'Port ${port} používá jiný program nebo si ho vyhrazuje systém, takže se agentní aplikace nemohou připojit.';
	@override String connectedAppsCannotListen({required Object port}) => 'Aplikaci Ham2K Power Logger se nepodařilo začít naslouchat na portu ${port}, takže se agentní aplikace nemohou připojit. Zkouší to dál.';
	@override String get appWatch => 'Jen sledovat';
	@override String get appChange => 'Sledovat a provádět změny';
	@override String get appRemove => 'Odstranit';
	@override String appConnected({required Object access}) => '${access} · nyní připojeno';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}, spuštěno programem ${launcher}';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$cs extends Translations$settings$agentLink$en {
	_Translations$settings$agentLink$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => 'Povolit aplikaci ${name}?';
	@override String body({required Object name}) => 'Aplikace ${name} žádá o možnost používat Ham2K Power Logger.';
	@override String bodyLauncher({required Object name, required Object launcher}) => 'Aplikace ${name}, spuštěná programem ${launcher}, žádá o možnost používat Ham2K Power Logger.';
	@override String get watch => 'Sledovat';
	@override String get watchDetail => 'Číst vaše operace a jejich QSO, spoty, rádio a vaše vybavení, sledovat, co děláte při logování, a zobrazovat zprávy.';
	@override String get change => 'Provádět změny';
	@override String get changeDetail => 'Vyplňovat QSO, označovat spoty, ovládat rádio a vybavení a měnit nastavení a rozložení.';
	@override String stoppedWaiting({required Object name}) => 'Aplikace ${name} přestala čekat. Pokud ji povolíte, dostane se dovnitř při příštím připojení.';
	@override String get warning => 'Povolte jen aplikaci, kterou jste sami spustili. Název o sobě uvádí aplikace sama a to, co smí dělat, můžete změnit nebo odstranit v Nastavení v části Připojené aplikace.';
	@override String get deny => 'Nepovolit';
	@override String get allow => 'Povolit';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$cs extends Translations$settings$extensionSections$en {
	_Translations$settings$extensionSections$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get activities => 'Aktivity';
	@override String get hunting => 'Lov';
	@override String get contests => 'Závody';
	@override String get lookups => 'Vyhledávání';
	@override String get dashboard => 'Přehled';
}

// Path: settings.map
class _Translations$settings$map$cs extends Translations$settings$map$en {
	_Translations$settings$map$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapy';
	@override late final _Translations$settings$map$style$cs style = _Translations$settings$map$style$cs._(_root);
	@override late final _Translations$settings$map$showCallsigns$cs showCallsigns = _Translations$settings$map$showCallsigns$cs._(_root);
	@override late final _Translations$settings$map$showGrayline$cs showGrayline = _Translations$settings$map$showGrayline$cs._(_root);
	@override late final _Translations$settings$map$movement$cs movement = _Translations$settings$map$movement$cs._(_root);
	@override late final _Translations$settings$map$framing$cs framing = _Translations$settings$map$framing$cs._(_root);
	@override late final _Translations$settings$map$styleOpts$cs styleOpts = _Translations$settings$map$styleOpts$cs._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$cs extends Translations$settings$integrations$en {
	_Translations$settings$integrations$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Integrace';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$cs extends Translations$settings$linkSenders$en {
	_Translations$settings$linkSenders$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Odkazy z jiných aplikací';
	@override String get unknownSender => 'Jakékoli jiné aplikace';
	@override String get allowed => 'Povoleno';
	@override String get denied => 'Zakázáno';
	@override String get remove => 'Odstranit';
}

// Path: settings.privacy
class _Translations$settings$privacy$cs extends Translations$settings$privacy$en {
	_Translations$settings$privacy$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Soukromí';
	@override late final _Translations$settings$privacy$shareAppData$cs shareAppData = _Translations$settings$privacy$shareAppData$cs._(_root);
	@override late final _Translations$settings$privacy$shareOpData$cs shareOpData = _Translations$settings$privacy$shareOpData$cs._(_root);
	@override String get privacyPolicy => 'Zásady ochrany osobních údajů';
	@override String get termsOfService => 'Podmínky používání služby';
}

// Path: settings.sync
class _Translations$settings$sync$cs extends Translations$settings$sync$en {
	_Translations$settings$sync$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Synchronizace v cloudu';
	@override String get moreSettings => 'Další nastavení synchronizace';
	@override String get enable => 'Povolit synchronizaci';
	@override String get deviceKey => 'Klíč zařízení';
}

// Path: settings.peers
class _Translations$settings$peers$cs extends Translations$settings$peers$en {
	_Translations$settings$peers$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ostatní zařízení';
	@override String get enable => 'Připojovat se k ostatním zařízením';
	@override String get enableDescription => 'Povolit sdílení operací, logování, CAT a GPS s ostatními zařízeními v místní síti';
	@override String get bleEnable => 'Připojovat se přes Bluetooth';
	@override String get bleDescription => 'Použít Bluetooth LE k připojení, i když není k dispozici místní síť';
	@override String get thisDevice => 'Toto zařízení';
	@override String get deviceName => 'Název';
	@override String get deviceNameHint => 'Jak se toto zařízení zobrazuje ostatním zařízením';
	@override String get pairedDevices => 'Propojená zařízení';
	@override String get noPairedDevices => 'Zatím žádná propojená zařízení. Chcete-li je propojit, zapněte tuto volbu na jiném zařízení v této síti.';
	@override String deviceListProblem({required Object error}) => 'Nelze načíst vaše propojená zařízení: ${error}';
	@override String get nearby => 'V okolí';
	@override String get connected => 'Připojeno';
	@override String get viaBluetooth => 'přes Bluetooth';
	@override String get connecting => 'Připojování…';
	@override String get syncing => 'Synchronizace…';
	@override String get waitingForThem => 'Čeká se na druhé zařízení';
	@override String get notConnected => 'Nepřipojeno';
	@override String get wantsToPair => 'chce sdílet tuto operaci';
	@override String get allow => 'Povolit';
	@override String get link => 'Propojit';
	@override String get reject => 'Odmítnout';
	@override String get forget => 'Zapomenout';
	@override String forgetTitle({required Object name}) => 'Zapomenout zařízení ${name}?';
	@override String get forgetBody => 'Přestane se s tímto zařízením synchronizovat. Později ho můžete znovu povolit a již zalogovaná spojení zůstanou zachována.';
	@override String pairTitle({required Object name}) => 'Propojit se zařízením ${name}';
	@override String get pairBody => 'Toto zařízení je ve vaší místní síti a chce se připojit.';
	@override String get pairBodyBle => 'Toto zařízení je v okolí a chce se připojit přes Bluetooth LE.';
	@override String get pairIdLabel => 'ID zařízení';
	@override String get pairWarning => 'Propojujte se jen se zařízeními, která znáte. Žádost může poslat jakékoli zařízení v této síti.';
	@override String get pairWarningBle => 'Propojujte se jen se zařízeními, která znáte. Žádost může poslat jakékoli zařízení v okolí.';
	@override String problem({required Object error}) => 'Místní síť není dostupná: ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth: ${error}';
	@override String statusConnected({required Object device}) => 'Připojeno k zařízení ${device}';
	@override String statusLost({required Object device}) => 'Připojení k zařízení ${device} ztraceno';
	@override String statusLeft({required Object device}) => 'Zařízení ${device} se odpojilo';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '1 spojení ze zařízení ${device} se zde nepodařilo uložit. Bylo přeskočeno, aby se mohl synchronizovat zbytek logu.',
		few: '${formatted} spojení ze zařízení ${device} se zde nepodařilo uložit. Byla přeskočena, aby se mohl synchronizovat zbytek logu.',
		other: '${formatted} spojení ze zařízení ${device} se zde nepodařilo uložit. Bylo přeskočeno, aby se mohl synchronizovat zbytek logu.',
	);
	@override String statusPerma({required Object connected, required Object linked}) => 'Ostatní zařízení: připojeno ${connected} z ${linked}';
	@override String get screenEnable => 'Sdílet obrazovky a okna';
	@override String get screenDescription => 'Povolit ostatním zařízením zobrazovat obrazovky nebo okna z tohoto počítače';
	@override String get screenSources => 'Obrazovky a okna';
	@override String get screenRefresh => 'Obnovit seznam';
	@override String get screenUnsupportedPlatform => 'Toto zařízení nemůže sdílet svou obrazovku. macOS to umí; každé zařízení ale může zobrazit obrazovku sdílenou jiným.';
	@override String get screenUnsupportedVersion => 'Sdílení obrazovky vyžaduje macOS 12.3 nebo novější. Toto zařízení přesto může zobrazit obrazovku sdílenou jiným.';
	@override String get screenNeedsPermission => 'Než bude tato aplikace moci sdílet obrazovku, potřebuje macOS vaše oprávnění k nahrávání obrazovky.';
	@override String get screenGrantPermission => 'Požádat o oprávnění';
	@override String get screenRelaunchAfterGranting => 'Povolte to v Nastavení systému v části Soukromí a zabezpečení → Nahrávání obrazovky, pak tuto aplikaci ukončete a znovu otevřete — macOS aplikaci o změně informuje až při jejím dalším spuštění.';
	@override String screenProblem({required Object error}) => 'Sdílení obrazovky: ${error}';
	@override String get screenChooseTitle => 'Vyberte, co sdílet';
	@override String get screenChooseButton => 'Vybrat, co sdílet…';
	@override String get screenTabScreens => 'Obrazovky';
	@override String get screenTabApps => 'Aplikace';
	@override String get screenTabWindows => 'Okna';
	@override String get screenTabEmpty => 'Nic takového nebylo nalezeno.';
	@override String get screenSharedSummaryNone => 'Zatím není nic vybráno.';
	@override String get screenThisDevice => 'Toto zařízení';
	@override String screenSharedTo({required Object devices}) => 'Zobrazuje se na ${devices}';
	@override String get screenSharedToNobody => 'Nikde se nezobrazuje';
	@override String screenStopSharing({required Object name}) => 'Přestat sdílet ${name}';
}

// Path: settings.supporter
class _Translations$settings$supporter$cs extends Translations$settings$supporter$en {
	_Translations$settings$supporter$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} je podporovatelem Ham2K';
	@override String couldBeSupporter({required Object call}) => '${call} by mohl být podporovatelem Ham2K';
	@override String get contribute => 'Přispět';
	@override String badge({required Object year}) => 'Odznak podporovatele ${year}';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$cs extends Translations$settings$syncPanel$en {
	_Translations$settings$syncPanel$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'Předplatné';
	@override String get subscribe => 'Předplatit';
	@override String get subscribeDescription => 'Bezplatný tarif synchronizuje posledních 7 dní mezi dvěma zařízeními omezenou rychlostí. Předplatné synchronizuje všechny vaše operace mezi všemi vašimi zařízeními plnou rychlostí.';
	@override String get subscribed => 'Předplaceno';
	@override String get subscribedDescription => 'Děkujeme za předplatné! Vše se synchronizuje plnou rychlostí mezi všemi vašimi zařízeními. Klepněte pro správu.';
	@override String get purchasePending => 'Dokončete nákup v prohlížeči. Jakmile bude hotový, objeví se zde.';
	@override String subscriptionRefused({required Object error}) => 'Synchronizační server předplatné nepřijal: ${error}';
	@override String get purchaseUnavailable => 'Nákupy se připisují k vašemu synchronizačnímu účtu a s tím se nepodařilo spojit. Zkuste to znovu, až budete online.';
	@override String get manageUnavailable => 'Stránku pro správu vašeho předplatného teď nelze otevřít. Předplatné zakoupené v telefonu se spravuje v obchodě s aplikacemi daného telefonu.';
	@override String get configuration => 'Konfigurace synchronizace';
	@override String get enableTitle => 'Synchronizovat s Ham2K Log Filer';
	@override String get enabledDescription => 'Váš log se zálohuje a synchronizuje mezi zařízeními';
	@override String get disabledDescription => 'Vypnuto — log zůstává jen na tomto zařízení';
	@override String get syncing => 'Synchronizace';
	@override String get account => 'Účet';
	@override String get refresh => 'Obnovit';
	@override String get switchAccounts => 'Přepnout účet';
	@override String get switchAccountsDescription => 'Propojte toto zařízení s jiným účtem pomocí QR kódu nebo e-mailu';
	@override String get connectionRequests => 'Žádosti o připojení';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Jedno zařízení čeká na připojení k tomuto účtu',
		few: '${n} zařízení čekají na připojení k tomuto účtu',
		other: '${n} zařízení čeká na připojení k tomuto účtu',
	);
	@override String get accountEmailTitle => 'E-mail účtu';
	@override String accountEmailSent({required Object email}) => 'Potvrzení odesláno na ${email}. Změnu dokončíte otevřením odkazu v e-mailu.';
	@override String get resendConfirmation => 'Znovu odeslat potvrzovací e-mail';
	@override String resendConfirmationDescription({required Object email}) => 'Čeká se na ${email}';
	@override String accountEmailResent({required Object email}) => 'Znovu odesláno na ${email}.';
	@override String get deviceLinked => 'Dané zařízení je nyní propojeno s tímto účtem.';
	@override String get checking => 'Kontrola…';
	@override String get notLinked => 'Zatím nepropojeno';
	@override String linkedAccount({required Object account, required Object id}) => '${account} (#${id})';
	@override String get replaceDialogTitle => 'Nahradit místní data?';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} operace',
		few: '${n} operace',
		other: '${n} operací',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} QSO',
		few: '${n} QSO',
		other: '${n} QSO',
	);
	@override String get counts => 'Synchronizovaná data';
	@override String countsLocal({required Object qsos, required Object operations}) => 'Toto zařízení: ${qsos} · ${operations}';
	@override String countsPending({required Object items}) => 'Čeká na nahrání: ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'Toto zařízení: kontrola…';
	@override String get countsServerChecking => 'Server: kontrola…';
	@override String get countsServerUnavailable => 'Server: není k dispozici';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'Tímto se zálohuje a z tohoto zařízení vymaže ${operations} a ${qsos} a místo nich se stáhnou data účtu. Záloha zůstane v databázi tohoto zařízení.';
	@override String get replace => 'Nahradit';
	@override String get pendingBannerTitle => 'Zjištěn nový účet Ham2K Log Filer';
	@override String get pendingBannerBody => 'Ponechte stávající operace a QSO tohoto zařízení a slučte je s účtem, nebo je nahraďte daty účtu (záloha v obou případech zůstane na tomto zařízení).';
	@override String get combine => 'Sloučit';
	@override String get authIssueTitle => 'Synchronizace se nemůže připojit';
	@override String get authIssueText => 'Ham2K Log Filer toto zařízení opakovaně odmítá. Zkontrolujte svou volací značku v nastavení synchronizace.';
	@override String stuckTitle({required Object time}) => 'Log není zálohován od ${time}';
	@override String get stuckText => 'Synchronizace opakovaně selhává. Co zalogujete, zůstane na tomto zařízení, dokud se to nepodaří.';
	@override String get openSettings => 'Otevřít nastavení synchronizace';
}

// Path: settings.accounts
class _Translations$settings$accounts$cs extends Translations$settings$accounts$en {
	_Translations$settings$accounts$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Účty, služby a zdroje dat';
	@override String get none => 'Žádná aktivní rozšíření s účty';
	@override String get notConfigured => 'Nenakonfigurováno';
	@override String get connected => 'Připojeno';
	@override String get cancelLogin => 'Zrušit přihlášení';
	@override String get openInBrowser => 'Otevřít v prohlížeči';
	@override String loggedInAs({required Object identity}) => 'Přihlášeno jako ${identity}';
	@override String get pressSaveToKeep => 'Stiskněte Uložit, aby účet zůstal připojený.';
	@override String connectedTo({required Object label}) => 'Připojeno k ${label}';
	@override String get connect => 'Připojit';
	@override String signsInAt({required Object host, required Object extension}) => 'Přihlášení probíhá na ${host}, pro rozšíření ${extension}';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'Toto přihlášení je registrováno na ${owner}, takže ho rozšíření ${extension} nemůže použít';
	@override String oauthAnsweredByAnother({required Object extension}) => 'Na přihlášení rozšíření ${extension} odpověděla jiná služba, proto bylo zastaveno';
	@override String get disconnect => 'Odpojit';
	@override String get connectedAs => 'Připojeno jako';
	@override String get test => 'Otestovat';
	@override String get chooseFile => 'Vybrat soubor…';
	@override String get removeFile => 'Odstranit';
	@override String get noFileChosen => 'Není vybrán žádný soubor';
	@override String get fileChosen => 'Soubor vybrán';
	@override String fileTooLarge({required Object name, required Object size}) => 'Soubor ${name} je příliš velký: tento účet přijme soubor do ${size} KB';
	@override String fileTooLargeBytes({required Object name, required Object size}) => 'Soubor ${name} je příliš velký: tento účet přijme soubor do ${size} bajtů';
	@override String fileUnreadable({required Object error}) => 'Nepodařilo se přečíst soubor: ${error}';
	@override String fileEmpty({required Object name}) => 'Soubor ${name} je prázdný';
	@override String get certificatePassword => 'Heslo k tomuto souboru s certifikátem';
	@override String certificateWrongPassword({required Object name}) => 'Tímto heslem nelze soubor ${name} otevřít';
	@override String certificateNoKey({required Object name}) => 'Soubor ${name} neobsahuje soukromý klíč, takže jím nelze podepisovat. Uložte certifikát znovu, i s klíčem';
	@override String certificateNotPkcs12({required Object name}) => '${name} není soubor s certifikátem (.p12)';
	@override String certificateUnsupported({required Object name}) => 'Soubor ${name} obsahuje certifikát, kterým tato aplikace neumí podepisovat';
	@override String certificateNotOnDevice({required Object name}) => 'Toto zařízení nemá klíč pro ${name}. Chcete-li podepisovat odtud, vyberte soubor znovu';
	@override String saveFailed({required Object error}) => 'Uložení selhalo: ${error}';
	@override String loginFailed({required Object error}) => 'Přihlášení selhalo: ${error}';
	@override String get lookupFailed => 'Účty teď nejsou k dispozici — zkuste to za chvíli znovu';
	@override String get browserLoginTitle => 'Dokončete přihlášení ve webovém prohlížeči';
	@override String get relayLoginWaiting => 'Čeká se, až dokončíte přihlášení — poté se bude automaticky pokračovat.';
	@override String get loginNoResponse => 'Toto zařízení zatím nedostalo odpověď na přihlášení. Pokud jste ho už v prohlížeči dokončili, zrušte ho a zkuste se připojit znovu.';
	@override String get relayLoginNotOpened => 'Ham2K Power Logger nemohl automaticky otevřít váš prohlížeč. Přihlašovací stránku otevřete sami tlačítkem níže.';
	@override String get relayLoginUnavailable => 'Nepodařilo se spojit se synchronizačním serverem potřebným k dokončení tohoto přihlášení. Zkontrolujte připojení a zkuste to znovu.';
	@override String get loginIncompleteResponse => 'Tento pokus o přihlášení neproběhl správně. Zkuste se prosím připojit znovu.';
	@override String tokenExchangeFailed({required Object status}) => 'přihlašovací služba odmítla vyměnit kód (HTTP ${status})';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'přihlašovací služba odmítla vyměnit kód (HTTP ${status}: ${code})';
	@override String get tokenReplyUnreadable => 'přihlašovací služba odpověděla bez tokenů';
	@override String get noKeyringTitle => 'Přihlašovací údaje k účtům nelze uložit';
	@override String get noKeyringText => 'Ham2K Power Logger se na tomto počítači nemůže spojit se službou klíčenky, takže přihlašovací údaje k účtům nelze ukládat ani číst — připojení účtu bude selhávat, dokud se to nevyřeší. Nainstalujte a spusťte **gnome-keyring**, **KWallet** nebo **KeePassXC**, nebo odemkněte klíčenku, kterou už máte, a pak aplikaci restartujte. Logování, exportů a datových souborů se to netýká; synchronizace logu zůstane po tu dobu vypnutá.';
	@override String get noKeyringInline => 'Přihlašovací údaje nelze uložit: klíčenka tohoto počítače je nedostupná. Nainstalujte a spusťte gnome-keyring, KWallet nebo KeePassXC, nebo odemkněte tu, kterou máte.';
	@override String get noSecureStorageInline => 'Přihlašovací údaje nelze uložit: zabezpečené úložiště tohoto počítače je nedostupné.';
}

// Path: settings.station
class _Translations$settings$station$cs extends Translations$settings$station$en {
	_Translations$settings$station$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Konfigurace stanice a ovládání přes CAT';
	@override String get none => 'Není nakonfigurováno žádné vybavení';
	@override String get add => 'Přidat';
	@override String get addTitle => 'Přidat vybavení';
	@override String get searchHint => 'Hledat vybavení';
	@override String get noMatches => 'Žádné odpovídající vybavení';
	@override String get detectedEquipment => 'Nalezené vybavení';
	@override String discoveryUnavailable({required Object error}) => 'Nelze naslouchat rádiím: ${error}';
	@override String get edit => 'Upravit vybavení';
	@override String get name => 'Název';
	@override String get nameDescription => 'Jak mu říkáte — „Levé rádio“. Volitelné.';
	@override String get transport => 'Připojení';
	@override String get transportOther => 'Jiné…';
	@override String get speExpertNotes => '- **Nejprve zavřete program Term od SPE.** Port zesilovače obslouží vždy jen jeden program a jeho porty USB a RS-232 nelze používat současně.\n- **Povel Zapnout drží zesilovač zapnutý.** Aktivuje linku DTR portu a drží ji aktivní, stejně jako program od SPE, a u tohoto zesilovače se to pamatuje, takže ji každé připojení aktivuje znovu. Dokud je aktivní, nelze zesilovač vypnout jeho vlastním vypínačem. Povel Vypnout linku uvolní a zesilovač vypne. Vypnout ho může i ukončení aplikace nebo odpojení kabelu.\n- **Zesilovač si pásmo volí sám** podle CAT nebo pásmových dat z rádia, stejně jako bez aplikace. Pásmo dolů a Pásmo nahoru ho jen ručně přepínají po krocích.';
	@override String get serialTcpNotes => 'Síťový sériový most (ser2net, sériový server, socat) zpřístupní sériový port zařízení na TCP soketu a aplikace s ním přes most komunikuje jako po kabelu. Zadejte adresu a port mostu, ne zařízení.\n\n- **Pouze režim raw.** Most v režimu telnet nebo RFC 2217 přidává do datového toku vlastní bajty, které zařízení čte jako nesmysly. V ser2net nastavte accepter připojení na prostý `tcp`, bez `telnet`.\n- **Rychlost nastavuje most** a musí odpovídat rychlosti samotného zařízení, stejně jako u kabelu. Položku Rychlost v Pokročilých nastaveních nastavte na stejnou hodnotu, aby se aplikace přizpůsobila tempu této linky. Linku, kterou zařízení potřebuje mít drženou, například RTS u Kenwoodu nebo DTR u zesilovače SPE, musí držet také most: aplikace s ní pohnout nemůže.\n- **Vždy jen jeden klient.** Většina mostů přijme na jednom portu jedno připojení a každé další ihned zavěsí. Připojení pak selže s důvodem, který uvede most, nebo, pokud žádný neuvede, s hlášením, že port možná používá něco jiného, například logovací program, WSJT-X nebo rigctld na stanici.\n- **Aplikace po připojení půl sekundy čeká**, než cokoli odešle, zatímco most otevírá sériový port: co dorazí dřív, most zahodí.';
	@override String get serialTcpBaudRateDescription => 'Rychlost, jakou most provozuje sériový port rádia: rychlost CAT rádia. Určuje ji nastavení samotného mostu; tato hodnota jen říká aplikaci, jak rychlá ta linka je.';
	@override String get moreBand => 'Více';
	@override String get host => 'Adresa';
	@override String get hostDescription => 'Název hostitele nebo IP adresa rádia ve vaší síti.';
	@override String get port => 'Port';
	@override String get hostRequired => 'Adresa je povinná';
	@override String get portInvalid => 'Port musí být mezi 1 a 65535';
	@override String get listenPort => 'Naslouchat na portu';
	@override String get listenPortDescription => 'Port, na který má odesílat aplikace sdílející GPS.';
	@override String listeningOn({required Object port}) => 'Naslouchá se na portu ${port}';
	@override String get connect => 'Připojit';
	@override String get disconnect => 'Odpojit';
	@override String get stopConnecting => 'Zastavit připojování';
	@override String get remove => 'Odstranit';
	@override String removeTitle({required Object name}) => 'Odstranit ${name}?';
	@override String get removeMessage => 'Odstraní se pouze z aplikace. Nastavení samotného zařízení zůstane beze změny.';
	@override String unknownType({required Object typeKey}) => 'Nerozpoznaný typ vybavení „${typeKey}“';
	@override String get report => 'Nahlásit';
	@override String get reportTitle => 'Nahlásit toto rádio';
	@override String get reportIntro => 'Napište nám, o jaké rádio skutečně jde a jak to dopadlo. Z vašeho hlášení vznikne karta, kterou čte tým Ham2K, a to, co napíšete o zprovoznění, může pomoci dalšímu operátorovi se stejným rádiem.';
	@override String get reportManufacturer => 'Výrobce';
	@override String get reportManufacturerDescription => 'Kdo ho vyrábí — Icom, Yaesu, Kenwood, Elecraft…';
	@override String get reportManufacturerRequired => 'Výrobce je povinný';
	@override String get reportModel => 'Model';
	@override String get reportModelDescription => 'Model tak, jak ho uvádí samotné rádio — „IC-7300“, „FT-991A“.';
	@override String get reportModelRequired => 'Model je povinný';
	@override String get reportOutcome => 'Jak to dopadlo?';
	@override String get reportOutcomeWorks => 'Fungovalo dobře';
	@override String get reportOutcomeIssues => 'Fungovalo, s problémy';
	@override String get reportOutcomeFails => 'Vůbec nefungovalo';
	@override String get reportOutcomeRequired => 'Sdělte nám prosím, jak to dopadlo';
	@override String get reportComments => 'Komentáře';
	@override String get reportCommentsPlaceholder => 'Co fungovalo, co ne, cokoli, co vás překvapilo.';
	@override String get reportHints => 'Rady k řešení potíží';
	@override String get reportHintsPlaceholder => 'Chcete navrhnout rady k řešení potíží pro ostatní uživatele?';
	@override String get reportSend => 'Odeslat hlášení';
	@override String get reportSending => 'Odesílání hlášení…';
	@override String reportSent({required Object ref}) => 'Děkujeme — vaše hlášení bylo zaevidováno jako ${ref}.';
	@override String get reportSentNoRef => 'Děkujeme — vaše hlášení bylo odesláno.';
	@override String reportFailed({required Object error}) => 'Hlášení nebylo odesláno: ${error}';
	@override String get troubleshootingNotes => 'Poznámky k řešení potíží';
	@override String get mainVfo => 'Hlavní VFO';
	@override String get serialPort => 'Sériový port';
	@override String get serialPortDescription => 'Port, na kterém se objevuje CAT rozhraní rádia.';
	@override String get serialPortRequired => 'Vyberte sériový port';
	@override String serialPortOrdinal({required Object n, required Object total}) => 'port ${n} z ${total}';
	@override String get serialPortSuggested => 'doporučený';
	@override String get serialPortJustNow => 'Nedávno připojeno';
	@override String get serialPortNoDriver => 'bez ovladače';
	@override String get serialDeviceRequest => 'Přidat zařízení USB…';
	@override String get bleDevice => 'Zařízení Bluetooth LE';
	@override String get bleDeviceDescription => 'Sériový most, přes který je vaše rádio připojeno, například LiNK500MP v režimu Mode 4 nebo sériový adaptér BLE.';
	@override String get bleScan => 'Vyhledat zařízení Bluetooth LE…';
	@override String get bleScanNoneFound => 'Nenalezena žádná zařízení Bluetooth LE. Zkontrolujte, že je most zapnutý, v dosahu a v režimu Bluetooth LE (Mode 4 na LiNK500MP).';
	@override String bleScanFailed({required Object reason}) => 'Vyhledávání zařízení Bluetooth LE se nepodařilo spustit: ${reason}';
	@override String get bleOff => 'Bluetooth je vypnutý.';
	@override String get bleDenied => 'Oprávnění pro Bluetooth nebylo uděleno. Povolte ho v nastavení systému a zkuste to znovu.';
	@override String get bleUnsupported => 'Toto zařízení nemá Bluetooth LE.';
	@override String get bleStarting => 'Bluetooth se ještě spouští. Zkuste to za chvíli znovu.';
	@override String get bleConnectFailed => 'Nelze se spojit se zařízením Bluetooth LE. Zkontrolujte, že je zapnuté, v dosahu a není připojené k jiné aplikaci.';
	@override String bleNoSerialService({required Object services}) => 'Toto zařízení Bluetooth LE nemá žádnou sériovou službu, kterou aplikace zná. Nahlaste ho prosím i s jeho službami: ${services}';
	@override String get baudRate => 'Rychlost (baud)';
	@override String get baudRateDescription => 'Musí odpovídat nastavení v CAT menu rádia. Při neshodě rádio vrací nesmysly a žádnou chybu.';
	@override String get serialRtsHigh => 'Držet RTS aktivní';
	@override String get serialRtsHighDescription => 'Pouze pro rádio, které před odpovědí čeká na RTS, například Yaesu se zapnutým CAT RTS. U rozhraní Digirig, SignaLink a většiny podomácku vyrobených kabelů je RTS signálem PTT, a když se drží aktivní, rádio vysílá.';
	@override String get serialDtrHigh => 'Držet DTR aktivní';
	@override String get serialDtrHighDescription => 'Pouze pro CAT rozhraní napájené z DTR, například některé kabely RS-232 pro FT-817. U mnoha kabelů DTR klíčuje CW nebo PTT, a když se drží aktivní, rádio vysílá.';
	@override String get serialUsbDriver => 'Ovladač USB čipu';
	@override String get serialUsbDriverDescription => 'Volba Automaticky rozpozná většinu adaptérů. Čip vybírejte jen u adaptéru, u kterého seznam portů uvádí „bez ovladače“ — jaký čip to je, zjistíte z obalu nebo ze seznamu zařízení USB.';
	@override String get serialUsbDriverAuto => 'Automaticky';
	@override String get civAddress => 'CI-V adresa rádia';
	@override String get civAddressDescription => 'Hexadecimálně, jak ji ukazuje CI-V menu rádia. IC-705 má z výroby A4.';
	@override String get civAddressInvalid => 'CI-V adresa jsou dvě hexadecimální číslice, 01 až FF';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'Slice ${letter} v této aplikaci';
	@override String flexSliceOnApp({required Object letter, required Object app}) => 'Slice ${letter} v aplikaci ${app}';
	@override String flexSliceOnAppAt({required Object letter, required Object app, required Object station}) => 'Slice ${letter} v aplikaci ${app} na stanici ${station}';
	@override String flexSliceAt({required Object letter, required Object station}) => 'Slice ${letter} na stanici ${station}';
	@override String get flexNewSlice => 'Nový slice';
	@override String get flexNewSliceRefused => 'Rádio neotevřelo nový slice';
	@override String get flexCloseSliceRefused => 'Rádio slice nezavřelo';
	@override String get flexStationRefused => 'Rádio odmítlo tuto aplikaci jako stanici';
	@override String flexSliceOtherStation({required Object station}) => 'Nezaklíčováno: stále probíhá pokus o spojení se stanicí ${station}, která slice ovládá';
	@override String audioProblemOutput({required Object name}) => 'Tady nelze poslouchat: výstup ${name} není připojen';
	@override String get audioProblemOutputOpen => 'Tady nelze poslouchat: zvukový výstup se nepodařilo otevřít';
	@override String get audioProblemRoute => 'Tady nelze poslouchat: této aplikaci se nepodařilo nasměrovat zvuk';
	@override String audioProblemReceiveCard({required Object name}) => 'Tady nelze poslouchat: zvuková karta ${name} není připojena';
	@override String get audioProblemReceiveCardOpen => 'Tady nelze poslouchat: zvukovou kartu rádia se nepodařilo otevřít';
	@override String get audioProblemDaxChannels => 'Tady nelze poslouchat: všechny kanály DAX na rádiu jsou obsazené';
	@override String get audioProblemStream => 'Tady nelze poslouchat: rádio odmítlo zvukový stream';
	@override String get audioProblemStreamUnanswered => 'Tady nelze poslouchat: rádio na žádost o zvuk neodpovědělo';
	@override String audioProblemMicrophone({required Object name}) => 'Tady nelze mluvit: mikrofon ${name} není připojen';
	@override String get audioProblemMicrophoneOpen => 'Tady nelze mluvit: mikrofon se nepodařilo otevřít';
	@override String get audioProblemTalkStream => 'Tady nelze mluvit: rádio odmítlo stream z mikrofonu';
	@override String audioProblemTalkCard({required Object name}) => 'Tady nelze mluvit: zvuková karta ${name} není připojena';
	@override String get audioProblemTalkCardOpen => 'Tady nelze mluvit: zvukovou kartu rádia se nepodařilo otevřít';
	@override String get audioProblemTalkCardRefused => 'Nelze vysílat: rádio nepřijalo zvuk z počítače';
	@override String get audioProblemTalkNotReady => 'Tady zatím nelze mluvit: rádio ještě nepřevzalo stream z mikrofonu';
	@override String get audioProblemIpv4 => 'Zvuk nemůže jít přes tento počítač: připojte se k rádiu přes adresu IPv4';
	@override String get audioProblemEngine => 'Zvuk nemůže jít přes tento počítač: zvukové jádro této aplikace se nepodařilo spustit';
	@override String get flexStationNameComputer => 'Název tohoto počítače pro SmartSDR';
	@override String get flexStationNameDevice => 'Název tohoto zařízení pro SmartSDR';
	@override String get flexStationNameDescription => 'Název, pod kterým SmartSDR a ostatní stanice rádia uvádějí slice této aplikace. Zůstane-li pole prázdné, použije se název tohoto systému.';
	@override String get flexCloseSlice => 'Zavřít slice';
	@override String get flexSliceInvalid => 'Vyberte některý slice rádia, A až H';
	@override String flexSliceMissing({required Object letter}) => 'Slice ${letter} se na tomto rádiu nepoužívá — vyberte jiný slice, nebo ho vytvořte ve SmartSDR';
	@override String get listenToAudio => 'Poslouchat zvuk';
	@override String get fullDuplex => 'Plný duplex';
	@override String get fullDuplexOn => 'Ostatní slice rádia během vysílání dál přijímají';
	@override String get fullDuplexOff => 'Ostatní slice rádia jsou během vysílání ztlumené';
	@override String get fullDuplexRefused => 'Rádio odmítlo změnit plný duplex';
	@override String get audioMixing => 'Míchání zvuku';
	@override String get audioVolume => 'Hlasitost';
	@override String get audioOutput => 'Výstup';
	@override String get audioOutputDefault => 'Výchozí výstup systému';
	@override String audioDevicesUnlisted({required Object name}) => '${name} (zařízení se nepodařilo vypsat)';
	@override String get audioOnThisComputer => 'Na tomto počítači';
	@override String get audioOnThisDevice => 'Na tomto zařízení';
	@override String get audioOnTheRadio => 'Na rádiu';
	@override String audioThroughCard({required Object name}) => 'Přes ${name}';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}: ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'L';
	@override String get audioBalanceRightShort => 'P';
	@override String audioBalanceOf({required Object name}) => 'Vyvážení: ${name}';
	@override String get audioBalanceCentered => 'Na středu';
	@override String audioBalanceLeft({required Object percent}) => '${percent}% vlevo';
	@override String audioBalanceRight({required Object percent}) => '${percent}% vpravo';
	@override String audioMute({required Object name}) => 'Ztlumit ${name}';
	@override String audioUnmute({required Object name}) => 'Zrušit ztlumení ${name}';
	@override String get audioMixAllMuted => 'Ztlumeno';
	@override String audioMixMuted({required Object names}) => 'Ztlumeno: ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name} (nepřipojeno)';
	@override String get receiveAudioDelay => 'Max. vyrovnávací paměť přijímaného zvuku';
	@override String get receiveAudioDelayDescription => 'O kolik se zvuk může za rádiem zpozdit, aby překlenul vytíženou síť. Kratší znamená menší zpoždění, ale častější výpadky, hlavně přes Wi-Fi.';
	@override String get receiveAudioDelay40 => 'Krátká, do 40 ms (kabelová síť)';
	@override String get receiveAudioDelay100 => 'Střední, do 100 ms';
	@override String get receiveAudioDelay250 => 'Dlouhá, do 250 ms (Wi-Fi)';
	@override String get receiveAudioDelay500 => 'Nejdelší, do 500 ms';
	@override String get microphone => 'Mikrofon';
	@override String get microphoneDefault => 'Výchozí vstup systému';
	@override String get channelNotInUse => 'nepoužívá se';
	@override String get channelHeldByUnknown => 'používá ho jiný program';
	@override String get flexNoSlices => 'Toto rádio nenahlásilo žádné slice — zkontrolujte, že běží SmartSDR a že se tento klient smí přihlásit k odběru';
	@override String get spectrumUnsupported => 'Toto rádio přes CAT neposílá spektrum';
	@override String get spectrumRequiresBaud => 'Vyžaduje CAT na 115200 bps';
	@override String get spectrumNoRadio => 'Není připojeno žádné rádio';
	@override String get spectrumWaiting => 'Čekání na spektrum z rádia…';
	@override String get spectrumUnavailable => 'Zobrazení spektra není k dispozici';
	@override String get spectrumScopeUnavailable => 'Toto SDR není k dispozici';
	@override String spectrumScopeFollows({required Object radio}) => 'Toto SDR sleduje rádio ${radio}';
	@override String get spectrumFlexNoSlice => 'Flex nemá volný slice, na kterém by zobrazil pásmo tohoto rádia';
	@override String get spectrumFlexNotConnected => 'Flex není připojen';
	@override String get spectrumFlexRefused => 'Flex neotevřel slice pro zobrazení pásma tohoto rádia';
	@override String get spectrumFlexSliceDisconnected => 'Některý slice na Flexu je odpojený';
	@override String get spectrumFlexOwnSlice => 'Toto rádio je samo slice Flexu, s vlastním zobrazením spektra';
	@override String get spectrumNoDaxChannel => 'Všechny kanály DAX IQ na tomto rádiu se používají';
	@override String get spectrumNoPanadapter => 'Tento slice nemá na rádiu žádný panadaptér';
	@override String spectrumStreamRefused({required Object code}) => 'Rádio odmítlo stream DAX IQ (chyba ${code})';
	@override String get spectrumNoUdp => 'Data spektra z rádia se k tomuto zařízení nedostanou';
	@override String get spectrumTciNoIq => 'Ze serveru TCI nepřicházejí žádná IQ data. Thetis je posílá od verze 2.10.3.13.';
	@override String get spectrumK4Unavailable => 'Nelze přijímat spektrum z K4 přes LAN. Opakování pokusu…';
	@override String get spectrumK4RemoteUnavailable => 'Nelze přijímat vzdálené spektrum z K4';
	@override String get spectrumScopeRefused => 'Rádio odmítlo příkazy pro zobrazení spektra';
	@override String get spectrumOutOfRange => 'Zobrazení spektra na rádiu je nastaveno mimo rozsah, který dokáže ukázat';
	@override String get spectrumBandUnsupported => 'Spektrum z rádia nelze na tomto pásmu zobrazit';
	@override String spectrumCropped({required Object why}) => 'Oříznuto ze širšího rozmítání. ${why}';
	@override String spectrumCroppedCap({required Object max}) => 'Už běží maximum užších rozmítání tohoto rádia (${max})';
	@override String get spectrumNoSweepToSpare => 'Rádio nemá žádné další rozmítání nazbyt';
	@override String get spectrumSweepFailed => 'Toto užší rozmítání přestalo fungovat';
	@override String get civScopeAdjust => 'Automaticky upravovat zobrazení spektra';
	@override String get civScopeAdjustApp => 'Zobrazení spektra upravuje tato aplikace';
	@override String get civScopeAdjustRadio => 'Nastavení zobrazení spektra na rádiu se používá beze změny';
	@override String get spectrumSdrNoRadio => 'Čekání na frekvenci propojeného rádia…';
	@override String get spectrumSdrNotConnected => 'SDR není připojeno';
	@override String get spectrumSdrNoIf => 'Nastavte mezifrekvenci rádia v nastavení tohoto SDR';
	@override String get spectrumSdrUnreachable => 'SDR se nemůže naladit tam, kde je rádio, nebo ho jiný program má naladěné jinde';
	@override String get spectrumSdrServerClosed => 'Připojení k serveru SDR bylo ukončeno. Server může být obsazený, nemít připojený přijímač, nebo být mimo dosah';
	@override String get sdrTuning => 'Anténní vstup';
	@override String get sdrTuningDescription => 'Odkud přijímač bere signál. Na vlastní anténě se ladí sám podle rádia; na mezifrekvenčním výstupu rádia zůstává na mezifrekvenci.';
	@override String get sdrTuningIndependent => 'Vlastní anténa';
	@override String get sdrTuningIfTap => 'Mezifrekvenční výstup rádia';
	@override String get sdrIfHz => 'Mezifrekvence (Hz)';
	@override String get sdrIfHzDescription => 'Jen pro mezifrekvenční výstup: frekvence, na které na mezifrekvenci leží frekvence naladěná na rádiu, například 68330000 u FT-817.';
	@override String get sdrIfInverted => 'Mezifrekvence je invertovaná';
	@override String get sdrGainDb => 'Zisk (dB)';
	@override String get sdrGainDbDescription => 'Pro automatický zisk přijímače nechte prázdné.';
	@override String get sdrOffsetHz => 'Posun frekvence (Hz)';
	@override String get sdrOffsetHzDescription => 'Přičte se ke každé frekvenci odeslané do přijímače, pro upkonvertor: 125000000 u Ham It Up.';
	@override String get sdrPpm => 'Korekce frekvence (ppm)';
	@override String get rtlDirectSampling => 'Přímé vzorkování';
	@override String get rtlDirectSamplingDescription => 'Pro KV na RTL-SDR V3 bez upkonvertoru. RTL-SDR V4 dosáhne na KV i bez něj.';
	@override String get rtlDirectSamplingOff => 'Vypnuto';
	@override String get rtlDirectSamplingI => 'Větev I';
	@override String get rtlDirectSamplingQ => 'Větev Q';
	@override String get rtlTcpNotAServer => 'Toto není server rtl_tcp';
	@override String get rtlTcpNotes => 'Tato položka se připojuje k **serveru rtl_tcp, který si sami spustíte** na počítači, do kterého je dongle zapojený.\n\n- **Spusťte ho** příkazem `rtl_tcp -a 0.0.0.0`, aby se k němu dostaly i ostatní počítače; na stejném počítači stačí samotné `rtl_tcp`.\n- **Port** je 1234, pokud jste server nespustili s `-p`.\n- **Jen jeden program najednou:** rtl_tcp obsluhuje jediného klienta. Aplikace je připojená, jen dokud je otevřené zobrazení spektra, a pár sekund po jeho zavření se odpojí.\n- **Na Androidu** spouští stejný server přímo v telefonu aplikace *SDR driver*.';
	@override String get rspTcpNotes => 'Tato položka se připojuje k **serveru rsp_tcp, který si sami spustíte** na počítači, do kterého je RSP zapojený a kde je nainstalované API od SDRplay.\n\n- **Spusťte ho** příkazem `rsp_tcp -a 0.0.0.0`.\n- **Port** je 1234, pokud jste server nespustili s `-p`.\n- **Jen jeden program najednou:** server přijme jediného klienta. Aplikace je připojená, jen dokud je otevřené zobrazení spektra.';
	@override String get spyServerNoDevice => 'SpyServer nemá připojený žádný přijímač';
	@override String get spyServerNotAServer => 'Toto není SpyServer, nebo jde o verzi, se kterou tato aplikace neumí komunikovat';
	@override String get spyServerGarbled => 'Datový tok ze serveru SpyServer se nepodařilo přečíst';
	@override String get spyServerNoSpectrum => 'SpyServer neposílá spektrum';
	@override String get spyServerGain => 'Stupeň zisku';
	@override String get spyServerGainDescription => 'Od 0 po nejvyšší stupeň přijímače. Pro zachování vlastního zisku serveru nechte prázdné. Změnit ho může jen první program připojený k serveru.';
	@override String get sdrUsbSerial => 'Sériové číslo';
	@override String get sdrUsbSerialDescription => 'Který přijímač, pokud je jich zapojeno více. Pro použití prvního nalezeného nechte prázdné.';
	@override String get sdrUsbGain => 'Stupeň zisku';
	@override String get sdrUsbGainDescription => 'Od 0 do 21. Pro automatický zisk přijímače nechte prázdné.';
	@override String sdrUsbOpenFailed({required Object why}) => 'Přijímač se nepodařilo otevřít: ${why}';
	@override String get sdrUsbUnavailable => 'Tento build aplikace neumí používat přijímače na USB';
	@override String get sdrUsbSdrplayMissing => 'API od SDRplay není nainstalované. Nainstalujte software SDRplay pro tento počítač a zkuste to znovu';
	@override String get sdrUsbSdrplayOnMac => 'Na Macu se přijímač SDRplay připojuje přes rsp_tcp: přidejte ho jako SDRplay v síti';
	@override String get sdrUsbLost => 'Přijímač se zastavil. Je stále zapojený?';
	@override String get sdrUsbNotes => 'Tato položka otevírá přijímač přímo na USB tohoto počítače, bez dalšího spuštěného softwaru.\n\n- **Používat ho může vždy jen jeden program.** Nejprve zavřete SDR#, SDR++ nebo SpyServer.\n- **Ve Windows**, pokud se přijímač nenajde, potřebuje ovladač WinUSB: nainstalujte ho programem Zadig nebo instalátorem ovladačů dodávaným s SDR#.\n- **V Linuxu** potřebuje přijímač pravidlo udev, aby ho šlo otevřít bez práv roota, například v `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` pro Airspy R2 nebo Mini a `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` pro Airspy HF+. Potom ho odpojte a znovu zapojte.';
	@override String get sdrUsbSdrplayNotes => 'Tato položka otevírá přijímač SDRplay přes **API od SDRplay**, které je součástí vlastního softwaru SDRplay pro Windows a Linux: ten nejprve nainstalujte.\n\n- **Používat ho může vždy jen jeden program.** Nejprve zavřete SDRuno, SDRconnect nebo SDR++.\n- **Na Macu** připojte přijímač místo toho přes `rsp_tcp` a přidejte ho jako SDRplay v síti.\n- RSPduo se používá jako jeden přijímač, na svém prvním tuneru.';
	@override String get spyServerNotes => 'Tato položka se připojuje k **serveru SpyServer od Airspy**, který běží na počítači, do kterého je přijímač zapojený, nebo k některému veřejnému.\n\n- **Port** je 5555, pokud soubor `spyserver.config` na serveru neříká něco jiného.\n- **Spektrum počítá server** a posílá pár desítek kilobajtů za sekundu, takže to funguje i přes internet.\n- **Přeladit přijímač může jen první připojený program.** Dokud je připojený jiný, zobrazuje se jen to, na co je přijímač už naladěný.\n- **Pokud se připojí a hned zase odpojí,** je server plný, nebo nemá připojený přijímač.';
	@override String get n3fjpNoRig => 'N3FJP nemá nastavené rozhraní rádia, takže se sleduje to, co se zadává do N3FJP, ne rádio';
	@override String get winkeyerKeyPort => 'Výstup klíčování';
	@override String get winkeyerKeyPortDescription => 'Do kterého ze dvou výstupních konektorů klíčovače je zapojeno vaše rádio.';
	@override String winkeyerKeyPortLabel({required Object n}) => 'Port ${n}';
	@override String get winkeyerPtt => 'Použít PTT klíčovače';
	@override String get winkeyerPttDescription => 'Klíčuje linku PTT na stejném konektoru, pro zesilovač nebo rádio, které to potřebuje. U rádia klíčovaného přes konektor klíče nechte vypnuté.';
	@override String get winkeyerNoAnswer => 'Na tomto portu neodpověděl žádný WinKeyer';
	@override String get winkeyerStoppedAnswering => 'WinKeyer během vysílání přestal odpovídat; zpráva byla zahozena';
	@override String get icomControlPort => 'Ovládací port (UDP)';
	@override String get icomControlPortDescription => 'Control Port (UDP) rádia — 50001, pokud nebyl změněn v jeho síťovém nastavení nebo přesměrován na jiný.';
	@override String get icomSerialPort => 'Sériový port (UDP)';
	@override String get icomSerialPortDescription => 'Serial Port (UDP) rádia — 50002, pokud nebyl změněn v jeho síťovém nastavení nebo přesměrován na jiný.';
	@override String get icomPortsDiffer => 'Ovládací a sériový port se musí lišit';
	@override String get radioUser => 'Uživatelské jméno rádia';
	@override String get radioPass => 'Heslo rádia';
	@override String get radioLoginDescription => 'Přihlašovací údaje z menu rádia Network → Remote, ne vaše heslo k WiFi.';
	@override String get radioUserRequired => 'Uživatelské jméno pro vzdálené ovládání rádia je povinné';
	@override String get connectFailedBridgeClosed => 'Most připojení okamžitě ukončil. Port rádia může mít obsazený jiný program na stanici: logovací program, WSJT-X nebo rigctld.';
	@override String connectFailedBridgeSaid({required Object said}) => 'Most připojení okamžitě ukončil se slovy „${said}“.';
	@override String get connectFailedBusy => 'Zařízení se používá';
	@override String get connectFailedDenied => 'Přístup odepřen';
	@override String get connectFailedDevice => 'Zařízení nenalezeno';
	@override String get connectFailedUnsupported => 'Čip tohoto USB adaptéru nerozpoznal žádný ovladač. Pokud víte, o který čip jde, vyberte ho v položce Ovladač USB čipu v sekci Pokročilá nastavení.';
	@override String get connectFailedLines => 'RTS/DTR se nepodařilo udržet podle nastavení, proto byl port zavřen. Jiný program mohl nechat zapnuté hardwarové řízení toku — odpojte kabel a znovu ho zapojte.';
	@override String get connectFailedNetwork => 'Rádio nelze v síti najít. Zkontrolujte jeho adresu a také, že je zapnuté a dostupné.';
	@override String connectFailedListenPort({required Object port}) => 'Port ${port} na tomto zařízení se už používá. Zavřete vše ostatní, co na něm naslouchá, nebo port změňte.';
	@override String connectFailedListen({required Object port}) => 'Na portu ${port} se nepodařilo naslouchat. Vyberte port od 1024 do 65535.';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => 'Na portu ${port} se nepodařilo naslouchat: ${detail}';
	@override String get gpsdNoDevice => 'gpsd nemá žádný přijímač GPS';
	@override String gpsdSaid({required Object message}) => 'gpsd odmítl: ${message}';
	@override String get gpsWaiting => 'Čekání na data NMEA';
	@override String connectFailedReplyPort({required Object port}) => 'Port ${port} na tomto zařízení se už používá a právě na něj přicházejí odpovědi. Zavřete vše ostatní, co na něm naslouchá — včetně dalšího uzlu PstRotator — nebo port změňte.';
	@override String get connectFailedTimeout => 'Rádio neodpovědělo včas. Zkontrolujte, že je zapnuté a dostupné.';
	@override late final _Translations$settings$station$models$cs models = _Translations$settings$station$models$cs._(_root);
	@override late final _Translations$settings$station$transports$cs transports = _Translations$settings$station$transports$cs._(_root);
	@override String get troubleshootingTitle => 'Pokud se rádio připojí, ale nezobrazuje frekvenci';
	@override String get ft891Troubleshooting => 'Rádio dostává příkazy, ale neodpovídá. Téměř vždy jde o jednu z těchto příčin:\n\n- **CAT RTS vypnuté na rádiu, nebo zapnuté Držet RTS aktivní.** Se zapnutým **CAT RTS** (menu FT-891 **05-08**) rádio mlčí, dokud je RTS v úrovni low — může jednou odpovědět při otevření portu a pak už nic. Když vyberete vlastní USB port rádia, zapne se **Držet RTS aktivní** v sekci Pokročilá nastavení. U Digirigu, SignaLinku a většiny doma vyrobených kabelů je RTS signál PTT a jeho držení v úrovni high zaklíčuje váš vysílač: místo toho vypněte CAT RTS na rádiu.\n- **Rychlost musí odpovídat** nastavení CAT RATE na rádiu (menu **05-06**). Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.';
	@override String get yaesuBinaryTroubleshootingTitle => 'Pokud se rádio připojí, ale nezobrazuje frekvenci';
	@override String get yaesuBinaryTroubleshooting => 'Toto rádio používá starší pětibajtový CAT od Yaesu, a když něco není v pořádku, neodpovídá vůbec. Téměř vždy jde o jednu z těchto příčin:\n\n- **Kabel musí převádět úrovně.** Konektor CAT na zadní straně není RS-232 ani USB; potřebuje CT-62 nebo obdobný adaptér. Obyčejný zvukový nebo datový kabel pro CAT fungovat nebude.\n- **Rychlost musí odpovídat** menu CAT RATE na rádiu (**#14** u FT-817, **#19** u FT-857 nebo FT-897). Při neshodě rádio nevrací nic, a už vůbec ne chybu.\n- **Nikdy nedovolte, aby cokoli na tomto portu zvedlo RTS nebo DTR.** U většiny kabelů pro tato rádia tyto linky znamenají PTT a klíčování. Výjimkou je starší rozhraní napájené z DTR: pro ně zapněte **Držet DTR aktivní** v sekci Pokročilá nastavení.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n\nTento ovladač byl napsán podle tabulky příkazů CAT zveřejněné firmou Yaesu a na žádném z těchto rádií zatím nebyl vyzkoušen. Pokud funguje jen napůl, stojí za to to nahlásit.';
	@override String get tenTecTroubleshootingTitle => 'Pokud se rádio připojí, ale nezobrazuje frekvenci';
	@override String get tenTecEagleTroubleshooting => '- **CAT se připojuje přes port USB-B na zadní straně.** Rádio se hlásí jako sériový port USB; ve Windows potřebuje ovladač USB to UART od Ten-Tec, který se ve Správci zařízení zobrazí jako „USB to UART (COMx)“.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený, a stejně tak aktualizační program firmwaru od Ten-Tec.\n- **Když nastavíte šířku filtru z aplikace, přestane ji ovládat knoflík BW**, dokud rádio nevypnete a znovu nezapnete. Tak to rádio prostě funguje.\n\nTento ovladač byl napsán podle referenční příručky pro programátory od Ten-Tec. Pokud funguje jen napůl, stojí za to to nahlásit, i s verzí firmwaru z menu rádia.';
	@override String get tenTecOrionTroubleshooting => '- **Použijte přímý sériový kabel DB-9** do portu SERIAL DATA, ne křížený (null-modem).\n- **Tato položka drží RTS v úrovni high**, protože Orion používá RTS a CTS jako handshake. U rozhraní, které klíčuje PTT z RTS, například Digirig, vypněte Držet RTS aktivní v sekci Pokročilá nastavení, jinak rádio začne vysílat, jakmile se aplikace připojí.\n- **CW z aplikace vyžaduje zapnutý interní klíčovač rádia.** Když je vypnutý, rádio ignoruje, co aplikace posílá.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n\nTento ovladač byl napsán podle referenční příručky pro programátory od Ten-Tec a na Orionu zatím nebyl vyzkoušen. Pokud funguje jen napůl, stojí za to to nahlásit, i s verzí firmwaru z menu rádia.';
	@override String get tenTecNoCw => 'Firmware tohoto rádia nepřijímá CW z aplikace. Ten-Tec tuto možnost přidal ve firmwaru 1.366 pro Orion.';
	@override String get tenTecKeyerOff => 'Interní klíčovač rádia je vypnutý, rádio proto ignoruje CW posílané z aplikace. Zapněte klíčovač v menu rádia.';
	@override String get guohetecTroubleshootingTitle => 'Pokud se rádio připojí, ale nezobrazuje frekvenci';
	@override String get guohetecTroubleshooting => 'Q900 má dva protokoly CAT a tato položka používá jeho nativní protokol, ne napodobeninu FT-817. Vyberte zde **Guohetec Q900**, ne FT-817 — napodobenina podporuje méně příkazů a rádio neříká, který z protokolů používá.\n\n- **CAT jde přes kabel USB-C**, který připojuje i zvukovou kartu. Na rychlosti u něj nezáleží; port ignoruje, na co je nastavený.\n- **Nikdy nedovolte, aby cokoli na tomto portu zvedlo RTS nebo DTR.** U sériového kabelu tyto linky znamenají PTT a klíčování.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n- **Rádio druhé generace se chová jinak** než rádio první generace. Dlouze stiskněte Menu, pak About: HW 2.0 je druhá generace.\n\nTento ovladač byl napsán podle protokolu zveřejněného výrobcem a na žádném z těchto rádií zatím nebyl vyzkoušen. Pokud funguje jen napůl, stojí za to to nahlásit.';
	@override String get thetisTroubleshootingTitle => 'Pokud se rádio nepřipojí, nebo se připojí, ale aplikace ho nesleduje';
	@override String get thetisTroubleshooting => 'Tato položka se připojuje k programu **Thetis**, který rádio ovládá, ne k rádiu samotnému: ANAN vlastní CAT nemá.\n\n- **Server CAT v programu Thetis musí běžet.** V programu Thetis otevřete Setup → Serial/Network/Midi CAT → Network a zaškrtněte **Server Running**. Není to server TCI, to je něco jiného.\n- **Port** je 13013, pokud jste ho tam nezměnili.\n- **Z jiného počítače** musí server programu Thetis naslouchat na své síťové adrese místo 127.0.0.1 a jeho firewall musí port propouštět.\n- **Jmenovitý výkon** je to, co rádio dá při plném vybuzení: 100 W u většiny ANANů, 200 W u 8000DLE, 10 W u 10E. Aplikace nastavuje výkon jako jeho podíl.\n- **CW zprávy se vysílají přes klíčovač CWX programu Thetis.** Pokud některá neodejde, otevřete v programu Thetis okno CWX a zkuste to znovu.\n\nTato položka byla napsána podle zveřejněné referenční příručky CAT programu Thetis a na rádiu zatím nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.';
	@override String get tciTroubleshootingTitle => 'Pokud se rádio nepřipojí, nebo se připojí, ale aplikace ho nesleduje';
	@override String get thetisTciTroubleshooting => 'Tato položka se připojuje k programu **Thetis**, který rádio ovládá, přes **TCI**, ne k rádiu samotnému: ANAN vlastní CAT nemá. V programu Thetis musí běžet **server TCI**; nastavuje se v jeho Setupu, odděleně od jeho serveru CAT přes TCP/IP. Zobrazení spektra vyžaduje Thetis 2.10.3.13 nebo novější.';
	@override String get expertSdrTciTroubleshooting => 'Tato položka se připojuje k programu **ExpertSDR3**, který rádio ovládá, přes **TCI**. V nastavení ExpertSDR3 musí být zapnutý **server TCI**.';
	@override String get tciTroubleshooting => '- **Port** je 50001, pokud jste ho tam nezměnili. ExpertSDR2 používal 40001.\n- **Z jiného počítače** musí server naslouchat na své síťové adrese místo 127.0.0.1 a jeho firewall musí port propouštět.\n- **Jmenovitý výkon** je to, co rádio dá při plném vybuzení. Aplikace nastavuje výkon jako jeho podíl.\n\nTato položka byla napsána podle specifikace TCI a na rádiu zatím nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.';
	@override String get yaesuTroubleshootingTitle => 'Pokud se rádio připojí, ale nezobrazuje frekvenci';
	@override String get yaesuTroubleshooting => 'Rádio dostává příkazy, ale neodpovídá. Téměř vždy jde o jednu z těchto příčin:\n\n- **CAT RTS musí být na rádiu vypnuté (OFF).** Když je zapnuté, rádio čeká na handshake linku, kterou aplikace drží v úrovni low. U rozhraní Digirig, SignaLink a u většiny doma vyrobených kabelů je tatáž linka PTT, takže její zvednutí by zaklíčovalo váš vysílač. Na vlastním USB portu rádia je alternativou volba **Držet RTS aktivní** v sekci Pokročilá nastavení. Kde toto nastavení v rádiu najdete, se liší podle modelu (na FT-891 je to menu **05-08**).\n- **Rychlost musí odpovídat** položce CAT RATE v menu rádia. Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n- **Módy se řídí tabulkou FT-891.** Většina rádií Yaesu jí odpovídá, ale rádio, které čísluje módy jinak, u nich zobrazí a nastaví nesprávný mód. Frekvence se to netýká.';
	@override String get ftdx3000Troubleshooting => '**Menu 037 CAT SELECT musí být nastaveno na USB**, má-li CAT běžet přes USB port rádia; při nastavení RS232C je CAT na konektoru na zadním panelu.\n\nTato položka byla napsána podle zveřejněné dokumentace CAT a na FTDX3000 nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.';
	@override String get yaesuRs232Troubleshooting => 'Rádio dostává příkazy, ale neodpovídá. Téměř vždy jde o jednu z těchto příčin:\n\n- **Konektor CAT je RS-232.** Potřebuje převodník USB na sériový port a přímý (nekřížený) kabel DB-9 — křížený (null-modem) kabel linky prohodí a rádio nikdy nic nedostane.\n- **CAT RTS musí být na rádiu vypnuté (OFF).** Když je zapnuté, rádio čeká na handshake linku, kterou aplikace drží v úrovni low, pokud není v sekci Pokročilá nastavení zapnuto **Držet RTS aktivní**.\n- **Rychlost musí odpovídat** položce CAT RATE v menu rádia. Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n\nTato položka byla napsána podle zveřejněné dokumentace CAT a na žádném z těchto rádií nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.';
	@override String get yaesuUsbTroubleshooting => 'Rádio dostává příkazy, ale neodpovídá. Téměř vždy jde o jednu z těchto příčin:\n\n- **Použijte první ze dvou USB portů rádia.** CAT bývá na prvním (ve Windows COM port **Enhanced**); druhý (**Standard**) slouží pro PTT a klíčování. Výběr portu ukazuje na ten první všude, kde je dokáže rozlišit.\n- **Na rádiu vypněte CAT RTS, nebo zapněte Držet RTS aktivní.** Když je v menu rádia **CAT RTS** zapnuté, rádio mlčí, dokud je RTS v úrovni low — při otevření portu může jednou odpovědět a pak už nic. Výběr vlastního USB portu rádia zapne v sekci Pokročilá nastavení volbu **Držet RTS aktivní**. U rozhraní Digirig, SignaLink a u většiny doma vyrobených kabelů je RTS zároveň PTT a jeho držení v úrovni high zaklíčuje váš vysílač: v takovém případě raději vypněte CAT RTS na rádiu.\n- **Rychlost musí odpovídat** položce CAT RATE v menu rádia. Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.';
	@override String get k4SerialNotes => 'Připojte se do zadního konektoru USB-B (PC) na K4. Pro CAT lze použít USB-PC1 i USB-PC2; zvolte nepoužívaný port a rychlost nastavte podle položky Serial USB-PCn: Baud Rate v rádiu. Tato aplikace předvyplní 38400; v případě potřeby hodnotu změňte. Jiná aplikace musí použít druhý port nebo Ethernet.\n\nToto připojení ovládá rádio a jeho klíčovače; zvuk do této aplikace nepřenáší.';
	@override String get k4TcpNotes => 'Připojte ethernetový konektor K4 k místní síti. Zadejte název hostitele nebo IP adresu rádia a CAT port 9200. Když je zobrazen panadaptér nebo vodopád, používá tato aplikace stejného hostitele na pevném portu 9201; změna CAT portu port spektra nemění.\n\nSpektrum zobrazuje hlavní přijímač. Ovládací prvky přiblížení, referenční úrovně a rychlosti ovlivňují jen zobrazení v této aplikaci. Přenos zvuku není podporován.';
	@override String get k4PowerTimeout => 'Výkon K4 nebyl změněn, protože rádio nepotvrdilo svůj výstupní rozsah. Zkuste to znovu.';
	@override String get k4RemoteNotes => 'Povolte na K4 vzdálený přístup a zadejte jeho síťové heslo. Main a Sub sdílejí jedno šifrované připojení pro ovládání rádia i spektrum. Výchozí port je 9204; při připojení na dálku zadejte svůj přesměrovaný port.\n\nPřehrávání zvuku a přenos zvuku z mikrofonu nejsou podporovány.';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'Přijímač Sub na K4 je vypnutý';
	@override String get k4RemotePasswordRequired => 'Pro zabezpečené připojení zadejte síťové heslo K4.';
	@override String get k4RemoteHandshakeFailed => 'S K4 se nepodařilo navázat zabezpečené připojení. Zkontrolujte jeho síťové heslo a nastavení vzdáleného přístupu.';
	@override String get k4RemoteUnreachable => 'Zabezpečené připojení K4 je nedostupné. Zkontrolujte jeho adresu, port a nastavení vzdáleného přístupu.';
	@override String get k4PowerRange => 'Výkon K4 musí být 0,1–110 W, nebo 0,0001–0,01 W, když je aktivní miliwattový výstup transvertoru.';
	@override String get k3CwVoxOff => 'VOX je pro CW vypnutý, takže rádio generuje jen příposlech. Chcete-li vysílat do éteru, krátce stiskněte na rádiu VOX.';
	@override String get elecraftTroubleshootingTitle => 'Pokud se rádio připojí, ale nezobrazuje frekvenci';
	@override String get elecraftTroubleshooting => 'Rádia Elecraft komunikují protokolem Kenwood CAT a KX2 i KX3 takto byly vyzkoušeny — VFO oběma směry, přepínání módů i naladění na nulový zázněj v CW fungují.\n\nPokud rádio neodpovídá, téměř vždy jde o jednu z těchto příčin:\n\n- **Rychlost musí odpovídat** rychlosti nastavené v položce **RS232** v menu rádia. Z výroby je nastaveno 38400. Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n\n**Pokud je frekvence správně, ale mód špatně**, dejte nám vědět. Položky KX2 a KX3 čtou mód z pozice ve stavové odpovědi rádia, kterou jsme určili podle rádií, jež jsme měli k dispozici, a o firmwaru, který ho dává jinam, se dozvíme jen z hlášení.\n\nO K3 zatím nemáme žádné zprávy, takže pokud ho používáte, napište nám prosím, jak se chová. K4 má vlastní položku.';
	@override String get lab599TroubleshootingTitle => 'Pokud se rádio připojí, ale nezobrazuje frekvenci';
	@override String get lab599Troubleshooting => 'Řada TX-500 komunikuje protokolem Kenwood CAT. Frekvence a mód byly vyzkoušeny přes LiNK500MP; výkon a měřidla jsou napsány podle referenční příručky CAT od Lab599, proto prosím nahlaste, jak to dopadne, ať už to funguje, nebo ne.\n\n- **Rychlost musí odpovídat** nastavení CAT v rádiu, tedy 9600, pokud jste ho neměnili. Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Vyberte na rádiu protokol CAT.** TS-2000 pokrývá frekvenci, mód a výkon. LAB599 navíc aplikaci umožní přepnout rádio do DIG, vidět, že v DIG vysílá, a číst jeho napájecí napětí.\n- **Přes LiNK500MP**: stiskněte knoflík VFO a asi tři sekundy ho držte, tím předáte ovládání přes CAT tomuto rozhraní.\n- **Nastavte na LiNK500MP režim podle připojení**: Mode 3 pro Bluetooth, Mode 4 pro Bluetooth LE. V jiném režimu ho vyhledávání Bluetooth LE nenajde.\n- **Přes Bluetooth** se LiNK500MP spáruje jako dva sériové porty a CAT je jen na jednom z nich. Pokud rádio mlčí, vyberte ten druhý.';
	@override String get lab599TroubleshootingIos => 'Řada TX-500 komunikuje protokolem Kenwood CAT. Frekvence a mód byly vyzkoušeny přes LiNK500MP; výkon a měřidla jsou napsány podle referenční příručky CAT od Lab599, proto prosím nahlaste, jak to dopadne, ať už to funguje, nebo ne.\n\n- **Nastavte LiNK500MP do Mode 4**, jeho režimu Bluetooth LE, ještě než ho začnete vyhledávat. V jiném režimu ho iPhone ani iPad nenajde.\n- **Předejte ovládání přes CAT rozhraní LiNK500MP**: stiskněte knoflík VFO na rádiu a asi tři sekundy ho držte.\n- **Vyberte na rádiu protokol CAT.** TS-2000 pokrývá frekvenci, mód a výkon. LAB599 navíc aplikaci umožní přepnout rádio do DIG, vidět, že v DIG vysílá, a číst jeho napájecí napětí.';
	@override String get rgoTroubleshootingTitle => 'Pokud se rádio připojí, ale nezobrazuje frekvenci';
	@override String get rgoTroubleshooting => 'RGO ONE komunikuje protokolem Kenwood CAT přes svůj USB port, a to od firmwaru 1.11 (ten svůj zjistíte v menu 37). Frekvence, mód, vysílání, výkon, S-metr i klíčování CW byly na rádiu vyzkoušeny.\n\n- **Použijte USB port.** Hlásí se jako sériový port a odpovídá při jakékoli rychlosti: menu 22 nastavuje jen rychlost zadního TTL portu CAT.\n- **Volby Držet RTS aktivní a Držet DTR aktivní nechte vypnuté** (v Pokročilých nastaveních). Se zapnutými menu 32 a 33 rádio klíčuje CW linkou DTR a vysílá na RTS.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.';
	@override String get kenwoodTroubleshootingTitle => 'Pokud se rádio připojí, ale nezobrazuje frekvenci';
	@override String get kenwoodTroubleshooting => 'Tento ovladač je ověřen s rádii Kenwood TS-590SG a TS-480, QRP Labs QMX a QCX-mini a Elecraft KX2 a KX3. Zbytek řady je napsán podle zveřejněných referenčních příruček CAT, proto prosím nahlaste, jak to dopadne, ať už to funguje, nebo ne.\n\nPokud rádio neodpovídá, téměř vždy jde o jednu z těchto příčin:\n\n- **Rychlost musí odpovídat** nastavení CAT v menu rádia. Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n- **U některých rádií je třeba CAT povolit** v menu, jinak neodpovídají vůbec.\n- **Rádia Kenwood čekají na RTS**: jejich port CAT ho používá jako handshake, takže musí být zapnuto Držet RTS aktivní (v Pokročilých nastaveních). Připojení nastavené v době, kdy tato volba nebyla ve výchozím stavu zapnutá, ji může mít vypnutou. U rozhraní Digirig nebo u jiného kabelu, který klíčuje PTT linkou RTS, ji vypněte, jinak bude rádio vysílat.\n\n**Stejným protokolem komunikuje i několik SDR front-endů**, takže tuto položku stojí za to vyzkoušet i s nimi; rádia Elecraft jsou uvedena zvlášť, pod Elecraft. Pokud je frekvence správně, ale mód je špatně nebo chybí, je to právě ta část, která se v rámci řady liší — aplikace ho odvozuje z údajů rádia a v nouzi se zeptá přímo, takže se mód může jen opožďovat.';
	@override String get statusConnected => 'Připojeno';
	@override String get statusLost => 'Odpojeno';
	@override String get notConfigured => 'Nenakonfigurováno';
	@override String get currentConfiguration => 'Aktuální konfigurace';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => 'Zprávy se řadí do fronty místo přerušování';
	@override String get so2rQueueMessagesDescription => 'Při dvou rádiích zpráva pro jedno počká, dokud druhé vysílá, místo aby jeho vysílání přerušila.';
	@override String get so2rSwitch => 'Přepínač SO2R';
	@override String so2rSwitchBuiltIn({required Object radio}) => 'Vestavěný v rádiu ${radio}';
	@override String get so2rSwitchComputer => 'Tento počítač';
	@override String get so2rSwitchSettings => 'Nastavení přepínače SO2R';
	@override String get so2rStereo => 'Stereo: rádio A vlevo, rádio B vpravo';
	@override String get so2rListenWhileTransmitting => 'Poslouchat druhé rádio při vysílání';
	@override String get noRadioBSelected => 'Není vybráno rádio B';
	@override String get radioMode => 'Mód rádia';
	@override String get keyerNotSupported => 'Aktuální rádio nepodporuje';
	@override String get catControlPreferences => 'Předvolby ovládání přes CAT';
	@override String get chooseTransceiver => 'Vyberte rádio';
	@override String get configurationSection => 'Další podrobnosti';
	@override String get noTransceiverSelected => 'Není vybráno žádné rádio';
	@override String makeMainVfo({required Object name}) => 'Použít ${name} pro hlavní VFO';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		zero: 'Žádná rádia',
		one: '${count} rádio',
		few: '${count} rádia',
		other: '${count} rádií',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} anténa',
		few: '${count} antény',
		other: '${count} antén',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} další zařízení',
		few: '${count} další zařízení',
		other: '${count} dalších zařízení',
	);
	@override String get equipmentInventory => 'Seznam vybavení';
	@override String get equipmentInUse => 'Ovládání rádia';
	@override String get noTransceiver => 'Žádné';
	@override String get peerRadioNotAvailable => 'Není k dispozici';
	@override String peerRadioOnDevice({required Object device}) => 'Na zařízení ${device}';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} je na jiném zařízení';
	@override String peerRadioElsewhereMessage({required Object device}) => 'Toto rádio je připojeno k zařízení ${device}. Jeho připojení a nastavení se konfigurují na tom zařízení.';
	@override String get antennaInUse => 'Používaná anténa';
	@override String get loggedKey => 'Používaný klíč';
	@override String get chooseLocationSource => 'Vyberte, odkud se bere poloha';
	@override String locationFromThis({required Object name}) => 'Brát polohu z ${name}';
	@override late final _Translations$settings$station$systemLocation$cs systemLocation = _Translations$settings$station$systemLocation$cs._(_root);
	@override String get scopeInUse => 'Zdroj spektra';
	@override String get scopeRadiosOwn => 'Vlastní zobrazení spektra rádia';
	@override String get split => 'Split';
	@override String get splitSwap => 'Prohodit A/B';
	@override String get splitCopy => 'Kopírovat A do B';
	@override String get splitMode => 'Režim';
	@override String get splitNormal => 'Normální';
	@override String get splitNormalDetail => 'Normální (RX na A, TX a ladění na B)';
	@override String get splitRunning => 'Run';
	@override String get splitRunningDetail => 'Run (RX a ladění na A, TX na B)';
	@override String get secondReceiver => 'Druhý přijímač';
	@override String get secondReceiverFollows => 'Druhý přijímač sleduje';
	@override String get secondReceiverFollowsNothing => 'Nic, ladí se samostatně';
	@override String get secondReceiverFollowsReceive => 'Přijímací frekvenci';
	@override String get secondReceiverFollowsTransmit => 'Vysílací frekvenci';
	@override String get keyInUse => 'Klíčování CW';
	@override String get phoneKeying => 'Hlasové klíčování';
	@override String get phoneKeyingNone => 'Žádné';
	@override String phoneKeyingRadio({required Object radio}) => 'Paměti v rádiu ${radio}';
	@override String get phoneKeyingComputer => 'Zvuk v tomto počítači';
	@override String get phoneKeyingComputerWords => 'Zvuk a slova v tomto počítači';
	@override String get phoneKeyingOff => 'Hlasové klíčování je vypnuté';
	@override String get computerVoiceSettings => 'Zvuk počítače';
	@override String get cwKeyingOptions => 'Možnosti klíčování CW';
	@override String get noneSelected => 'Žádný';
	@override String get moreSettings => 'Další nastavení';
	@override String get icomCivTroubleshootingTitle => 'Pokud se pro stejné rádio objeví dva sériové porty';
	@override String get icomCivTroubleshooting => 'Některá rádia Icom, mezi nimi i IC-705, se hlásí **dvěma** sériovými porty USB najednou (Icom jim říká Port A a Port B) a oba jsou ve výchozím stavu nastaveny na CI-V. Tato aplikace ani váš operační systém je jinak nedokážou rozlišit: stejné USB vendor/product ID se prostě objeví dvakrát, zde někdy s příponou `#2`. **Správný je obvykle Port A** — zpravidla ten, který váš operační systém nebo prohlížeč uvádí jako první, a kde tato aplikace oba porty dokáže rozlišit, označí ho jako doporučený. Pokud příkazy odcházejí a rádio vůbec neodpovídá, zkuste jako další ten druhý port.';
	@override String get civAddressTroubleshootingTitle => 'Pokud rádio vůbec neodpovídá';
	@override String get civAddressTroubleshooting => '- **CI-V adresa musí odpovídat** nastavení v menu rádia. Tato položka předvyplní adresu, se kterou se model dodává, ale právě u rádia, které sdílí sběrnici CI-V s dalšími, se adresa mění. Rámec odeslaný na špatnou adresu je mlčky ignorován, což vypadá úplně stejně jako vadný kabel.\n- **Rychlost musí odpovídat** položce CI-V BAUD RATE v rádiu (u USB je to CI-V USB Baud Rate). Nastavte v rádiu stejné číslo, jaké je uvedeno zde, **ne Auto**. S nastavením Auto se některá rádia, mezi nimi i IC-7300, připojí a asi po minutě přestanou odpovídat.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **CI-V adresa musí odpovídat** nastavení v menu rádia. Tato položka předvyplní adresu, se kterou se model dodává, ale právě u rádia, které sdílí sběrnici CI-V s dalšími, se adresa mění. Rámec odeslaný na špatnou adresu je mlčky ignorován, což vypadá úplně stejně jako vadný kabel.\n${speed}\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.';
	@override String get icomUsbSpeedFollows => '- **Rychlost se nenastavuje.** Přes USB toto rádio komunikuje rychlostí, jakou používá počítač, a tato položka vždy používá 115200, tedy rychlost, kterou potřebuje zobrazení spektra.';
	@override String get ic7610UsbSpeed => '- **Nastavte CI-V USB Baud Rate na 115200**, tedy rychlost, kterou tato položka vždy používá, protože ji potřebuje zobrazení spektra — **ne Auto**. Rádio nastavené na jakoukoli jinou rychlost mlčí.';
	@override String get civTransceiveTitle => 'Pokud aplikace sleduje rádio se zpožděním';
	@override String get civTransceive => 'Pokud aplikaci trvá několik sekund, než ukáže změnu frekvence nebo módu provedenou na rádiu, zapněte v rádiu nastavení **CI-V Transceive** (u většiny současných modelů v SET > Connectors > CI-V). Když je zapnuté, rádio hlásí každou změnu v okamžiku, kdy k ní dojde. Když je vypnuté, aplikace změnu uvidí až při dalším dotazu, tedy jednou za několik sekund.';
	@override String get ic7300Mk2Note => '\n- **IC-7300 MK2** se dodává s adresou `B6`, ne s `94`, která je předvyplněna zde — vyberte raději položku IC-7300 MK2.';
	@override String get ic705PortNote => '\n- **IC-705** se hlásí dvěma sériovými porty USB, oba jsou pojmenované po rádiu. CI-V je na **prvním** z nich a na ten výběr portu ukazuje všude, kde je dokáže rozlišit.';
	@override String get ic7760PortNote => '\n- **IC-7760** komunikuje protokolem CI-V na **Portu A** ze dvou sériových portů USB, kterými se hlásí.';
	@override String get x6100PortNote => '\n- **X6100** komunikuje protokolem CI-V na portu **DEV** — druhém ze dvou sériových portů, kterými se hlásí, a právě na ten výběr portu ukazuje.';
	@override String get rigctldTroubleshootingTitle => 'Pokud se aplikace nemůže připojit';
	@override String get rigctldTroubleshooting => 'Tato položka se připojuje k **démonu rigctld, kterého si spouštíte sami**, ne přímo k rádiu — s rádiem komunikuje backend Hamlib, který podporuje stovky modelů.\n\n- **Démon už musí běžet**, např. `rigctld -m 1035 -r /dev/ttyUSB0`. Číslo modelu svého rádia zjistíte příkazem `rigctl -l`.\n- **Z jiného počítače** ho spusťte s `-T 0.0.0.0`: ve výchozím stavu rigctld přijímá připojení jen z počítače, na kterém běží.\n- **Port** je 4532, pokud jste démona nespustili s `-t`.\n- Pokud po připojení chybí frekvence, obvykle to znamená, že se s rádiem nedokáže spojit sám démon. Vyzkoušejte to příkazem `rigctl -m 2 f` na počítači, kde démon běží.';
	@override String get flrigTroubleshootingTitle => 'Pokud se aplikace nemůže připojit';
	@override String get flrigTroubleshooting => 'Tato položka se připojuje k **programu flrig, který si spouštíte sami**, ne přímo k rádiu — s rádiem komunikuje flrig, který podporuje většinu značek a modelů.\n\n- **flrig už musí běžet**, s nastaveným a připojeným rádiem.\n- **Port** je 12345, pokud jste ho nezměnili v konfiguraci programu flrig (Config → Setup → Server).\n- **Z jiného počítače** se ujistěte, že je server programu flrig dostupný. Naslouchá na všech rozhraních, ale váš firewall může být proti.\n- Když po připojení chybí frekvence, obvykle to znamená, že se k rádiu nedostane sám flrig. Zkontrolujte, že displej programu flrig sleduje ladění rádia.';
	@override String get hrdTroubleshootingTitle => 'Pokud se aplikace nemůže připojit';
	@override String get hrdTroubleshooting => 'Tato položka se připojuje k **programu Rig Control z Ham Radio Deluxe, který běží na vašem počítači**, ne přímo k rádiu — s rádiem komunikuje HRD.\n\n- **Rig Control už musí běžet** a být připojený k rádiu.\n- **Jeho IP server musí být povolený.** Rig Control komunikuje s jinými programy jen přes něj.\n- **Port** je 7809, pokud jste ho nezměnili v nastavení IP serveru.\n- **Z jiného počítače** se ujistěte, že váš firewall připojení propustí.\n\nTato položka vznikla podle zveřejněných popisů protokolu HRD a s HRD samotným nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.';
	@override String get n3fjpTroubleshootingTitle => 'Pokud se aplikace nemůže připojit';
	@override String get n3fjpTroubleshooting => 'Tato položka se připojuje k **logovacímu programu N3FJP, který běží na vašem počítači**, ne přímo k rádiu — s rádiem komunikuje N3FJP.\n\n- **API programu musí být zapnuté**: Settings → Application Program Interface, zaškrtněte **TCP API Enabled**.\n- **Port** je 1100, pokud jste ho tam nezměnili.\n- **N3FJP musí mít nastavené rozhraní k rádiu**, aby mohl rádio sledovat nebo ladit. Bez něj hlásí jen to, co je napsáno v jeho zadávacím okně.\n- N3FJP hlásí jen pásmo, mód a frekvenci: výkon ani stav vysílání ne.\n\nTato položka vznikla podle zveřejněného API programu N3FJP a s N3FJP samotným nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.';
	@override String get commanderTroubleshootingTitle => 'Pokud se aplikace nemůže připojit';
	@override String get commanderTroubleshooting => 'Tato položka se připojuje k **programu DXLab Commander, který běží na vašem počítači**, ne přímo k rádiu — s rádiem komunikuje Commander.\n\n- **Commander už musí běžet** a být připojený k rádiu.\n- **Jeho síťová služba musí být zapnutá**: tlačítko **Net Serv** v panelu Radio v okně Configuration programu Commander.\n- **Port** je 52002, třetí port bloku začínajícího na **Base Port** služby Net Serv (52000, pokud jste ho nezměnili).\n- **Z jiného počítače** se ujistěte, že váš firewall připojení propustí.\n\nTato položka vznikla podle zveřejněných TCP zpráv programu Commander a s programem Commander samotným nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.';
	@override String get ic705TroubleshootingTitle => 'Pokud rádio vůbec neodpovídá';
	@override String get ic705Troubleshooting => 'Rádio má **jedinou** relaci vzdáleného ovládání. Když přihlášení ignoruje, téměř vždy ji používá něco jiného.\n\n- **Zavřete všechny ostatní klienty.** Program wfview nebo RS-BA1 připojený ke stejnému rádiu drží tuto jedinou relaci a přihlášení odsud je po tu dobu prostě ignorováno.\n- **Zkontrolujte síťová nastavení rádia.** WLAN musí být zapnutá, rádio musí být ve stejné síti a jeho funkce vzdáleného ovládání (Network) musí být povolená.\n- **Porty musí odpovídat** portům Control Port a Serial Port (UDP) rádia, nebo portům, které jsou na ně přesměrované. Na špatném portu je jen ticho, stejně jako u vypnutého rádia.\n- **Vypněte a znovu zapněte WLAN rádia**, pokud zůstává zaseknuté. Tím se relace zaseknutá v rádiu spolehlivě uvolní.\n\n**Špatné heslo rádio výslovně odmítne**, neodpoví na ně tichem. Pokud jste se dostali sem, a ne ke zprávě „odmítnuto“, heslem to není.';
	@override String get icomLanTroubleshooting => 'Rádio má **jedinou** relaci vzdáleného ovládání. Když přihlášení ignoruje, téměř vždy ji používá něco jiného.\n\n- **Zavřete všechny ostatní klienty.** Program wfview, RS-BA1 nebo Remote Utility od Icomu připojený ke stejnému rádiu drží tuto jedinou relaci a přihlášení odsud je po tu dobu prostě ignorováno.\n- **Zkontrolujte síťová nastavení rádia.** Jeho port LAN musí být připojen do stejné sítě jako toto zařízení, musí být zapnuté **Network Control** a uživatelské jméno a heslo musí být v rádiu nastavené jako síťový uživatel.\n- **Porty musí odpovídat** portům Control Port a Serial Port (UDP) rádia, nebo portům, které jsou na ně přesměrované. Na špatném portu je jen ticho, stejně jako u vypnutého rádia.\n- **Pokud se připojí, ale vůbec neodpovídá**, musí zdejší CI-V adresa odpovídat menu CI-V ADDRESS rádia. Tato položka předvyplňuje adresu, se kterou se model dodává.\n- **Rádio vypněte a zapněte**, pokud zůstává zaseknuté.';
	@override String get statusStale => 'Neodpovídá';
	@override String get statusDisconnected => 'Nepřipojeno';
	@override String get statusConnecting => 'Připojování…';
	@override String get statusDisconnecting => 'Odpojování…';
	@override String get statusError => 'Připojení selhalo';
	@override String get currentRadioSettings => 'Aktuální nastavení rádia';
	@override String get antennaBands => 'Pásma';
	@override String get antennaType => 'Typ antény';
	@override String get antennaTypeRequired => 'Vyberte typ antény';
	@override late final _Translations$settings$station$antennaTypes$cs antennaTypes = _Translations$settings$station$antennaTypes$cs._(_root);
	@override String get keyType => 'Typ klíče';
	@override String get keyTypeRequired => 'Vyberte typ klíče';
	@override late final _Translations$settings$station$keyTypes$cs keyTypes = _Translations$settings$station$keyTypes$cs._(_root);
	@override String get softwareIntermediaries => 'Zprostředkující programy';
	@override String get otherBrands => 'Ostatní výrobci';
	@override String get otherEquipment => 'Další vybavení (antény, klíče atd.)';
	@override String get developmentTools => 'Vývojářské nástroje';
	@override String get newAntenna => 'Nová anténa';
	@override String get newKey => 'Nový klíč';
	@override String get newKeyer => 'WinKeyer (K1EL nebo kompatibilní)';
	@override String get newMidiController => 'MIDI kontrolér';
	@override String get newGpsReceiver => 'GPS přijímač (USB, sériový nebo síťový)';
	@override String get newGpsd => 'gpsd (GPS démon)';
	@override late final _Translations$settings$station$midi$cs midi = _Translations$settings$station$midi$cs._(_root);
	@override String keyViaRadio({required Object radio}) => 'CAT klíčovač v rádiu ${radio}';
	@override String keyOnDevice({required Object device}) => 'Klíč na zařízení ${device}';
	@override String get trackStationInfo => 'Zaznamenávat informace o stanici u každého QSO';
	@override String get includeStationInfoInAdif => 'Zahrnout do exportů ADIF';
	@override String get whatToTrack => 'Co zaznamenávat?';
	@override String get trackFieldRig => 'Rádio';
	@override String get trackFieldPower => 'Výkon';
	@override String get watts => 'Watty';
	@override String get trackFieldAntenna => 'Anténa';
	@override String get trackFieldKey => 'CW klíč';
	@override String get placeholderConnectDelay => 'Zpoždění připojení (ms)';
	@override String get placeholderConnectDelayDescription => 'Jak dlouho trvá simulované navázání spojení. Při prázdném poli nebo 0 se připojí okamžitě.';
	@override String get placeholderDropAfter => 'Odpojit po (sekundy)';
	@override String get placeholderDropAfterDescription => 'Zařízení samo ukončí připojení, aby se vyzkoušelo opětovné připojení. Při prázdném poli nebo 0 se neodpojí nikdy.';
	@override String get placeholderFailConnect => 'Připojení vždy selže';
	@override String get placeholderConnectFailure => 'Toto zařízení má nastaveno připojení odmítnout';
	@override String get placeholderFreq => 'Frekvence (kHz)';
	@override String get placeholderFreqDescription => 'Kde toto rádio začíná. Potom hlásí zpět to, na co ho aplikace naladí.';
	@override String get placeholderMode => 'Mód';
	@override String get placeholderModeDescription => 'Mód, ve kterém toto rádio začíná, např. USB, CW, FT8.';
	@override String get placeholderPower => 'Výkon (watty)';
	@override String get placeholderPurpose => 'Toto rádio slouží k tomu, abyste si v logu vedli, které rádio používáte';
	@override String get placeholderReplyDelay => 'Zpoždění odpovědi (ms)';
	@override String get placeholderReplyDelayDescription => 'Jak dlouho tomuto rádiu trvá, než ohlásí změnu zpět. Při prázdném poli nebo 0 odpoví ihned.';
	@override String get cwKeyerField => 'CAT CW klíčovač';
	@override String get cwKeyerFieldDescription => 'Zda toto rádio klíčuje CW z textu přes CAT. Vypnuto u rádia, které aplikace nezná.';
	@override String get voiceMemories => 'Hlasové paměti';
	@override String get voiceMemoriesDescription => 'Kolik hlasových pamětí rádio přehrává přes CAT. 0 znamená žádné.';
	@override String get voiceMemoriesInvalid => 'Celé číslo, 0 nebo více';
	@override String get provides => 'Poskytuje';
	@override String get providesScope => 'Zobrazení spektra';
	@override String get providesKeyer => 'CW klíčovač';
	@override String get providesVoice => 'Hlasový klíčovač';
	@override String get providesSwitch => 'Anténní přepínač';
	@override String get providesRotator => 'Rotátor';
	@override String get providesAudioMixer => 'Zvukový mixér';
	@override String get providesSo2rController => 'SO2R kontrolér';
	@override String get providesAntenna => 'Anténa';
	@override String get providesKey => 'CW klíč';
	@override String get yaesuMeterCapture => 'Zachytávat hodnoty měřidel';
	@override String get yaesuBinaryMeterCaptureDescription => 'Při vysílání čte měřidlo výstupního výkonu rádia a příznak vysokého PSV a vypisuje surové hodnoty do logu. Slouží k sestavení stupnice, kterou Yaesu nezveřejňuje — hodnoty se nezobrazují jako měřidla.';
	@override String get kenwoodMeterCaptureDescription => 'Při příjmu čte S-metr rádia a při vysílání jeho měřidla výkonu, PSV, COMP a ALC a vypisuje surové hodnoty do logu. Slouží k sestavení stupnic, které Kenwood nezveřejňuje.';
	@override String get yaesuMeterCaptureDescription => 'Při vysílání čte měřidla PO, SWR a ALC rádia a vypisuje surové hodnoty do logu. Slouží k sestavení stupnice, kterou Yaesu nezveřejňuje — hodnoty se nezobrazují jako měřidla.';
	@override String get telemetryInterval => 'Interval čtení měřidel (ms)';
	@override String get telemetryIntervalDescription => 'Jak často číst měřidla rádia, když vysílá. Ponechte prázdné pro nejrychlejší čtení, jaké toto připojení zvládne, až do 200 ms.';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => 'Celý počet milisekund, ${min} až ${max}';
	@override String get pollInterval => 'Interval dotazování v klidu (ms)';
	@override String pollIntervalDescription({required Object fallback}) => 'Jak často se ptát rádia na frekvenci a mód, když se ani jedno nemění. Ponechte prázdné pro ${fallback} ms.';
	@override String pollIntervalInvalid({required Object min, required Object max}) => 'Celý počet milisekund, ${min} až ${max}';
	@override String get ratedPower => 'Jmenovitý výkon (W)';
	@override String get ratedPowerDescription => 'Kolik toto rádio dává při plném vybuzení. Jeho SDR program nastavuje výkon jako podíl z této hodnoty. Ponechte prázdné pro 100 W.';
	@override String ratedPowerInvalid({required Object max}) => 'Celý počet wattů, 1 až ${max}';
	@override String get advancedSettings => 'Pokročilá nastavení';
	@override String get placeholderSwr => 'Hodnota PSV';
	@override String get placeholderSwrDescription => 'Co toto rádio při vysílání hlásí na měřidle PSV. Nad 1,8 panel varuje.';
	@override String get placeholderSwrInvalid => 'Číslo, 1 nebo více';
	@override String get keyerNone => 'Žádný';
	@override String get cwDialect => 'Dialekt klíčování CW';
	@override String get cwDialectDescription => 'Jakou podobu příkazu KY toto rádio přijímá. Žádný znamená žádné klíčování CW přes CAT.';
	@override String get cwDialectKenwood => 'Kenwood (KY, doplněno na 24)';
	@override String get cwDialectElecraft => 'Elecraft (KY text)';
	@override String get voiceDialect => 'Dialekt hlasového klíčovače';
	@override String get voiceDialectDescription => 'Jak toto rádio přehrává své hlasové paměti přes CAT. Žádný znamená žádné hlasové paměti přes CAT. S dialektem, ale bez počtu platí výchozí počet daného dialektu.';
	@override String get voiceDialectPb => 'Kenwood (PB, jako TS-590)';
	@override String get voiceDialectK4 => 'Elecraft K4 (PB a DA)';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3 (stisky tlačítek)';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S s KDVR3 (stisky tlačítek)';
	@override String get placeholderDiagnostic => 'Simulováno';
	@override String get placeholderWholeNumberInvalid => 'Musí to být celé číslo, 0 nebo více';
	@override String get placeholderFreqInvalid => 'Musí to být frekvence v kHz větší než nula';
	@override String get placeholderModeInvalid => 'Musí to být název módu, např. USB, CW, FT8';
	@override String get simulatedSwitchAntennas => 'Antény';
	@override String get simulatedSwitchRadios => 'Porty pro rádia';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => 'Celé číslo, ${min} až ${max}';
	@override String get switchLayout => 'Rozložení';
	@override String get switchLayoutDescription => 'Na které straně přepínače jsou zapojena vaše rádia.';
	@override String get switchLayoutRequired => 'Vyberte, jak je přepínač zapojen';
	@override String switchCommandRefused({required Object command, required Object code}) => 'Přepínač odmítl „${command}“ (chyba ${code})';
	@override String get switchBusyTransmitting => 'Tento port vysílá — anténa nezměněna';
	@override String get switchNoAntenna => 'Žádná';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => 'Antény: ${antennas}, rádia: ${radios}';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => 'Antény: ${antennas}, 1 rádio';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 anténa, rádia: ${radios}';
	@override String get switchCommonPort => 'Společný';
	@override String get dcnAddress => 'Adresa zařízení';
	@override String get dcnAddressDescription => 'Adresa nastavená DIP přepínači na modulu. Modul koaxiálního relé má z výroby adresu 2.';
	@override String get dcnAddressRequired => 'Musí to být adresa zařízení od 1 do 99';
	@override String switchPortLabel({required Object port}) => 'Port ${port}';
	@override String get switchPortAutoHint => 'řídí se daty o pásmu';
	@override String get switchPortTransmittingHint => 'vysílá — teď nelze změnit';
	@override String get switchCurrentStateHeader => 'Aktuální stav';
	@override String get switchCurrentStateDescription => 'Na které anténě je právě teď každý port pro rádio. Změny se projeví okamžitě.';
	@override String get switchWiringHeader => 'Zapojení';
	@override String get switchWiringDescription => 'Pojmenujte každý anténní port tak, jak ho znáte, a vyberte, která z vašich antén je na něm připojená.';
	@override String get switchPortNamePlaceholder => 'Vaše pojmenování';
	@override String get switchPortAntenna => 'Anténa';
	@override String get switchPortInhibitedHint => 'vysílání zablokováno';
	@override String get rotatorAxes => 'Osy';
	@override String get rotatorAxesDescription => 'Zda se rotátor otáčí jen v azimutu, nebo i v elevaci (G-5500 a podobné).';
	@override String get rotatorAxesAzimuth => 'Jen azimut';
	@override String get rotatorAxesAzimuthElevation => 'Azimut a elevace';
	@override String get rotatorAzimuthOffset => 'Posun azimutu';
	@override String get rotatorAzimuthOffsetDescription => 'Stupně, které se přičtou k údaji kontroléru, když jeho nula není skutečný sever. Otáčení se podle toho opraví.';
	@override String get rotatorElevationOffset => 'Posun elevace';
	@override String get rotatorAzimuthMin => 'Nejnižší azimut';
	@override String get rotatorAzimuthMax => 'Nejvyšší azimut';
	@override String get rotatorAzimuthMaxDescription => 'Ve stupních, jak je udává kontrolér. Nad 360 u rotátoru s přesahem, který pak volí kratší otočení.';
	@override String get rotatorElevationMin => 'Nejnižší elevace';
	@override String get rotatorElevationMax => 'Nejvyšší elevace';
	@override String get rotatorElevationMaxDescription => 'Ve stupních, jak je udává kontrolér. Nad 90 u rotátoru, který se překlápí.';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => 'Celé stupně, ${min} až ${max}';
	@override String get rotatorLimitsInvalid => 'Dolní mez musí být nižší než horní';
	@override String get rotatorPollInterval => 'Interval dotazování (ms)';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'Jak často se ptát rotátoru, kam míří. Ponechte prázdné pro ${fallback} ms.';
	@override String get rotatorAxesRequired => 'Vyberte, ve kterých osách se rotátor otáčí';
	@override String get rotatorRefused => 'Kontrolér odmítl příkaz. Zkontrolujte, že je nastaven do režimu GS-232.';
	@override String get buddihexStuck => 'Stožár se přestal otáčet dřív, než dojel tam, kam byl naposledy poslán. Zkontrolujte, zda mu něco nepřekáží, a pak ho otočte o více než 5° od místa, kde právě je, tím se tato chyba zruší.';
	@override String get buddihexCompassMissing => 'Kontrolér rotátoru nemůže najít svůj kompas. Zkontrolujte zapojení kompasu k desce kontroléru.';
	@override String get buddihexCompassNotReady => 'Kompas rotátoru ještě není připraven. Pokud to nepřejde, vypněte a zapněte kontrolér.';
	@override String get buddihexCompassCalibration => 'Kompas rotátoru neprošel při startu kontroléru kontrolou kalibrace. Vypněte a zapněte kontrolér, aby se zkontrolovala znovu.';
	@override String get buddihexFault => 'Kontrolér rotátoru hlásí závadu svého kompasu.';
	@override String get buddihexTroubleshooting => 'Kontrolér rotátoru BuddiHex odpovídá přes WiFi na UDP portu 4210:\n\n- **Ve vlastní WiFi síti**, kterou vytváří, dokud není nastaven (jmenuje se ESP- a šest písmen a číslic), má adresu 192.168.4.1. Nejprve se k této síti připojte na tomto zařízení.\n- **Ve vaší WiFi**, jakmile ji zadáte na webové stránce kontroléru, použijte adresu, kterou mu přidělil váš router: v jeho seznamu zařízení se kontrolér jmenuje ESP- a stejných šest písmen a číslic.\n- **Po každém zapnutí zkalibrujte jeho směr**: namiřte anténu na skutečný sever a pak na webové stránce kontroléru stiskněte Calibrate North. Po vypnutí kalibraci zapomene a do té doby hlásí magnetický směr kompasu.\n- **Na Macu, iPhonu nebo iPadu** potřebuje Ham2K Power Logger přístup k místní síti (Nastavení → Soukromí a zabezpečení → Místní síť).';
	@override String rotctldRefused({required Object code}) => 'rotctld odmítl příkaz (chyba Hamlib ${code}).';
	@override String rotctldReadFailed({required Object code}) => 'Programu rotctld se nepodařilo zjistit, kam rotátor míří (chyba Hamlib ${code}).';
	@override String rotctldPastLimits({required Object code}) => 'rotctld odmítl tento směr, protože je mimo meze rotátoru (chyba Hamlib ${code}). Zkontrolujte meze, se kterými byl rotctld spuštěn.';
	@override String rotctldTimedOut({required Object code}) => 'rotctld nedostal od rotátoru žádnou odpověď (chyba Hamlib ${code}). Zkontrolujte připojení rotátoru k počítači, na kterém běží rotctld.';
	@override String get rotctldUnreadable => 'Na tomto portu něco odpovídá, ale ne tak jako rotctld. Zkontrolujte hostitele a port.';
	@override String get rotctldTroubleshooting => 'Tato položka se připojuje k **démonu rotctld, který si spouštíte sami**, ne přímo k rotátoru — s kontrolérem komunikuje backend knihovny Hamlib, který většinu z nich podporuje.\n\n- **Démon už musí běžet**, např. `rotctld -m 601 -r /dev/ttyUSB0` pro GS-232A. Číslo modelu svého kontroléru zjistíte příkazem `rotctl -l`.\n- **Z jiného počítače** povolte port 4533 ve firewallu toho počítače. rotctld naslouchá na všech adresách, pokud nebyl spuštěn s `-T`.\n- **Port** je 4533, pokud jste démona nespustili s `-t`.\n- **PstRotator** odpovídá také, když je v něm jako tracker vybrán **Gpredict** a je zapnuté Tracking.\n- Otáčení jde jen po meze, které vynucuje rotctld a které sám hlásí — nastavte je při jeho spuštění pomocí `-C min_az=…,max_az=…`. Zdejší posuny jsou pro kontrolér, jehož nula není skutečný sever.';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} zařízení',
		few: '${count} zařízení',
		other: '${count} zařízení',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => 'Hledání satelitů';
	@override String gpsSearchingWith({required Object satellites}) => 'Hledání · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} satelit',
		few: '${count} satelity',
		other: '${count} satelitů',
	);
	@override String get everywareUser => 'Uživatel';
	@override String get everywareUserDescription => 'Jen když server vyžaduje přihlášení. Jinak ponechte prázdné.';
	@override String get everywarePassword => 'Heslo';
	@override String get everywareNeedsLogin => 'Tento server vyžaduje uživatele a heslo.';
	@override String get everywareLoginRefused => 'Server tohoto uživatele a heslo odmítl.';
	@override String get everywareServerOffline => 'Nejprve připojte jeho server Everyware.';
	@override String get everywareRotorUnreachable => 'Server se nemůže spojit s kontrolérem tohoto rotátoru.';
	@override String get everywareDeviceGone => 'Server už toto zařízení nemá.';
	@override String get everywareNoDirectionOpen => 'Všechny směry jsou zablokované jiným přepínačem.';
	@override String everywarePositionLocked({required Object position}) => 'Pozice ${position} je zablokovaná jiným přepínačem.';
	@override String get everywareDevicesHeader => 'Zařízení';
	@override String get everywareDevicesDescription => 'Každé zapnuté zařízení se stane samostatným vybavením v tomto seznamu i ve všech panelech. Vypnutím se odstraní.';
	@override String get everywareDevicesDisconnected => 'Připojte se, abyste viděli rotátory a přepínače tohoto serveru.';
	@override String get everywareDevicesLastSeen => 'Nepřipojeno: toto jsou zařízení, která server měl při posledním připojení.';
	@override String get everywareKindRotor => 'Rotátor';
	@override String get everywareKindSwitch => 'Přepínač';
	@override String get everywareKindMap => 'Směrový přepínač';
	@override String get everywareKindBand => 'Pásmový přepínač';
	@override String get everywareKindBank => 'Sada vypínačů, zatím není podporována';
	@override String get everywareKindStack => 'Stack, zatím nepodporováno';
	@override String get everywareFollowHeader => 'Automatické přepínání';
	@override String get everywareFollowRadio => 'Sleduje';
	@override String get everywareFollowRadioA => 'Rádio A';
	@override String get everywareFollowRadioB => 'Rádio B (SO2R)';
	@override String get everywareFollowBand => 'Sledovat pásmo rádia';
	@override String get everywareFollowBandDescription => 'Při každé změně frekvence hlavního rádia vybere pozici, která ji pokrývá. Ostatní, kdo stanici sdílejí, uvidí přepnutí také.';
	@override String get everywareFollowBearing => 'Směrovat na protistanici';
	@override String get everywareFollowBearingDescription => 'Při každé změně stanice v poli značky vybere směr, který je k ní nejblíž. Ostatní, kdo stanici sdílejí, uvidí přepnutí také.';
	@override String get everywareTroubleshooting => 'Tato položka se připojuje k **serveru GH Everyware**, programu, který po síti sdílí rotátory a přepínače Green Heron dané stanice.\n\n- **Port** je 17220, pokud server nebyl nastaven na jiný. Při připojení odjinud než ze sítě stanice musí router tento port přesměrovat na počítač se serverem.\n- **Uživatel a heslo** jen tehdy, má-li server zapnuté ověřování uživatelů. Jinak nechte obojí prázdné.\n- **Server přijímá omezený počet klientů**, čtyři, není-li nastaveno jinak. Když je plný, zavřete jiného klienta a připojte se znovu.\n- Po připojení zaškrtněte v části **Zařízení** rotátory a přepínače, které chcete. Každý z nich se stane samostatnou položkou vybavení, v tomto seznamu i v každém panelu.\n- **Stanici mohou sdílet další operátoři.** Když zde otočíte rotátor nebo přepnete anténu, změní se to pro všechny.';
	@override String get pstRotatorTroubleshooting => 'PstRotator odpovídá, až když je na to nastavený, jinak neříká vůbec nic:\n\n- **Zapněte UDP Control** v menu Setup programu PstRotator.\n- **Nastavte stejný port**: Communication → UDP Control Port, 12000, pokud nebyl změněn. PstRotator odpovídá na následujícím portu (12001), který musí být na tomto zařízení volný.\n- **Připojte PstRotator k jeho kontroléru.** Dokud není připojený, přes UDP neodpovídá nic.\n- **Povolte ho ve firewallu** na PC s PstRotatorem i na tomto zařízení, které naslouchá odpovědím.\n- **Na Macu, iPhonu nebo iPadu** potřebuje Ham2K Power Logger přístup k místní síti (Nastavení → Soukromí a zabezpečení → Místní síť).';
	@override String rotatorCurrentStateHeader({required Object position}) => 'Aktuální stav: ${position}';
	@override String get rotatorDisconnected => 'odpojeno';
	@override String rotatorAzimuthReading({required Object degrees}) => '${degrees}° azimut';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '${degrees}° az';
	@override String rotatorElevationReading({required Object degrees}) => '${degrees}° elevace';
	@override String rotatorElevationReadingShort({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNoReading => 'Čekání, až kontrolér ohlásí svou polohu…';
	@override String get rotatorNotResponding => 'neodpovídá';
	@override String rotatorHeldAtLimit({required Object heading}) => 'Otáčí se na ${heading}, kam až limity tohoto rotátoru dovolí';
	@override String get rotatorTargetAzimuth => 'Otočit na azimut';
	@override String get rotatorTargetAzimuthShort => 'Otočit na az';
	@override String get rotatorTargetElevation => 'Otočit na elevaci';
	@override String get rotatorTargetElevationShort => 'Otočit na el';
	@override String get rotatorAzimuthInvalid => 'Musí být 0 až 360';
	@override String get rotatorElevationInvalid => 'Musí být 0 až 180';
	@override String get rotatorTurn => 'Otočit';
	@override String get rotatorStop => 'Zastavit';
	@override String get amplifierDisconnected => 'Odpojeno';
	@override String get amplifierOperate => 'Provoz';
	@override String get amplifierStandby => 'Standby';
	@override String amplifierAntenna({required Object port}) => 'Ant ${port}';
	@override String get amplifierLevelLow => 'Nízká';
	@override String get amplifierLevelMid => 'Střední';
	@override String get amplifierLevelHigh => 'Vysoká';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W, PSV ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => 'žádné pásmo';
	@override String amplifierAlarmLine({required Object alarm}) => 'Alarm: ${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model}: ${reading}';
	@override String get amplifierOff => 'Vypnuto, nebo neodpovídá';
	@override String get amplifierWaiting => 'Čekání, až se zesilovač ozve…';
	@override String get amplifierHeldOn => 'Tento počítač ho drží zapnutý. Dokud to trvá, jeho vlastním vypínačem ho vypnout nelze: použijte Vypnout.';
	@override String get amplifierKeyOperate => 'Provoz';
	@override String get amplifierKeyStandby => 'Standby';
	@override String get amplifierKeyTune => 'Ladit';
	@override String get amplifierKeyAntenna => 'Anténa';
	@override String get amplifierKeyInput => 'Vstup';
	@override String get amplifierKeyLevel => 'Úroveň výkonu';
	@override String get amplifierKeyBandDown => 'Pásmo dolů';
	@override String get amplifierKeyBandUp => 'Pásmo nahoru';
	@override String get amplifierPowerOn => 'Zapnout';
	@override String get amplifierPowerOff => 'Vypnout';
	@override String get amplifierPowerUnsupported => 'Toto připojení zesilovač zapnout neumí. Je k tomu potřeba linka DTR na vlastním portu zesilovače, a to na počítači.';
	@override String get amplifierPowerFailed => 'Port odmítl změnit stav své linky DTR.';
	@override String get amplifierPowerDisconnected => 'Nepřipojeno, takže zesilovači nebylo nic odesláno.';
	@override late final _Translations$settings$station$amplifierWarnings$cs amplifierWarnings = _Translations$settings$station$amplifierWarnings$cs._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$cs amplifierAlarms = _Translations$settings$station$amplifierAlarms$cs._(_root);
	@override String get configUnreadable => 'Uložené nastavení tohoto rádia se nepodařilo přečíst. Otevřete jeho nastavení a zadejte je znovu, nebo rádio odstraňte a přidejte zpět.';
	@override String get serialUnavailableHere => 'Sériové porty nejsou na iPhonu ani iPadu k dispozici. Připojte toto rádio přes Bluetooth nebo po síti.';
	@override String get transportUnavailableHere => 'Připojení tohoto rádia není na tomto zařízení k dispozici.';
	@override String get autoConnectHeld => 'Tato aplikace přestala odpovídat, když se k tomuto rádiu naposledy připojovala, proto se tentokrát nepřipojila sama. Stiskněte Připojit a zkuste to znovu.';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$cs extends Translations$settings$offlineData$en {
	_Translations$settings$offlineData$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Offline data';
	@override String get noFiles => 'Žádné datové soubory';
	@override String get noFilesDescription => 'Povolte rozšíření aktivit nebo vyhledávání, abyste zde mohli stáhnout jejich offline data.';
	@override String get refresh => 'Obnovit';
	@override String get refreshing => 'Obnovování…';
	@override String get updateAll => 'Aktualizovat vše';
	@override String get updatingAll => 'Aktualizace všech datových souborů…';
	@override String get neverDownloaded => 'Nikdy nestaženo';
	@override String get updatedJustNow => 'Aktualizováno právě teď';
	@override String updatedDaysAgo({required Object days}) => 'Aktualizováno před ${days}d';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => 'Aktualizováno před ${days}d ${hours}h';
	@override String updatedHoursAgo({required Object hours}) => 'Aktualizováno před ${hours}h';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => 'Aktualizováno před ${hours}h ${minutes}m';
	@override String updatedMinutesAgo({required Object minutes}) => 'Aktualizováno před ${minutes}m';
	@override String lastDownloadRefused({required Object imported, required Object existing}) => 'Poslední stažení obsahovalo jen ${imported} z ${existing} záznamů a nebylo použito. Chcete-li ho přijmout, použijte Obnovit.';
	@override String get extensionsSection => 'Rozšíření';
}

// Path: settings.profiles
class _Translations$settings$profiles$cs extends Translations$settings$profiles$en {
	_Translations$settings$profiles$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get notSet => 'Nenastaveno';
	@override String get personalInfo => 'Osobní údaje';
	@override String get personalInfoNote => 'Tyto údaje mohou být zahrnuty do generovaných logů, pokud je to důležité pro jejich odeslání';
	@override String get name => 'Jméno';
	@override String get email => 'E-mail';
	@override String get club => 'Klub';
	@override String get arrlSection => 'Sekce ARRL';
	@override String get racSection => 'Sekce RAC';
	@override String get section => 'Sekce';
}

// Path: settings.search
class _Translations$settings$search$cs extends Translations$settings$search$en {
	_Translations$settings$search$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get clear => 'Vymazat';
	@override String get hint => 'Hledat v předvolbách';
}

// Path: settings.developer
class _Translations$settings$developer$cs extends Translations$settings$developer$en {
	_Translations$settings$developer$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => 'Povolit varování pro vývojáře, ladicí logy a nástroje.';
	@override String get experiments => 'Experimenty';
	@override String get showIdleMetrics => 'Zobrazit metriky nečinnosti';
	@override String get showIdleMetricsDescription => 'Zobrazit ve stavovém řádku, jak nečinný byl engine rozšíření za poslední sekundu. Klepnutím zobrazíte průměry za 10 a 60 sekund.';
	@override String idleMetricsReadout({required Object percent}) => '${percent}% nečinný';
	@override String get idleMetricsAverages => 'Prům. nečinnost:';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}s ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} zapnutý',
		few: '${count} zapnuté',
		other: '${count} zapnutých',
	);
	@override String get patchTrack => 'Větev aktualizací kódu';
	@override String get patchTrackDescription => 'Kterou větev aktualizací kódu stahovaných přes internet toto zařízení sleduje. Odvážnější větve dostávají opravy dříve, ale méně otestované. Aktualizace kódu se použijí při příštím restartu.';
	@override String get trackStable => 'Stabilní';
	@override String get trackUnstable => 'Nestabilní';
	@override String get trackBleeding => 'Experimentální';
	@override String checkingTrack({required Object track}) => 'Kontrola aktualizace kódu ve větvi „${track}“…';
	@override String get patchDownloaded => 'Aktualizace kódu stažena — restartujte aplikaci, aby se použila.';
	@override String noNewPatch({required Object track}) => 'Ve větvi „${track}“ není žádná nová aktualizace kódu.';
	@override String get noPatchInstalled => 'Není nainstalována žádná aktualizace kódu — běží binárka vydání.';
	@override String runningPatch({required Object patch}) => 'Běží aktualizace kódu č. ${patch}.';
	@override String get deepLinks => 'Přímé odkazy';
	@override String get registerUrlSchemes => 'Registrovat schémata URL';
	@override String get registerUrlSchemesDescription => 'Nechat odkazy com.ham2k:// otevírat tuto kopii aplikace';
	@override String get registerUrlSchemesDone => 'Tato kopie nyní otevírá odkazy com.ham2k://';
	@override String registerUrlSchemesFailed({required Object error}) => 'Nepodařilo se zaregistrovat: ${error}';
	@override String get diagnostics => 'Diagnostika';
	@override String get importExport => 'Import / Export';
	@override String get systemInformation => 'Informace o systému';
	@override String get appVersion => 'Verze aplikace';
	@override String get dataFolder => 'Složka s daty';
	@override String get worktree => 'Worktree';
	@override String get launchedAt => 'Spuštěno';
	@override String get loading => '(načítání…)';
	@override String get panelLoadFailed => 'Tento panel nastavení se nepodařilo načíst.';
	@override String get extDevServer => 'Vývojový server rozšíření';
	@override String get extensionSettings => 'Nastavení rozšíření';
	@override String get extDevServerDescription => 'Načítat rozšíření z vývojového serveru ve vaší síti a při každém uložení je načíst znovu.';
	@override String get extDevServerAddress => 'Adresa serveru';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => 'Připojit';
	@override String get extDevServerDisconnect => 'Odpojit';
	@override String get extDevServerConnecting => 'Připojování…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Poskytuje ${count} rozšíření: ${keys}',
		few: 'Poskytuje ${count} rozšíření: ${keys}',
		other: 'Poskytuje ${count} rozšíření: ${keys}',
	);
	@override String get extDevServerDisconnected => 'Nepřipojeno';
	@override String extDevServerLastReload({required Object key, required Object time}) => 'Poslední opětovné načtení: ${key} v ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} rozšíření se nedaří sestavit',
		few: '${count} rozšíření se nedaří sestavit',
		other: '${count} rozšíření se nedaří sestavit',
	);
	@override String extDevServerRefused({required Object reasons}) => 'Nenačteno ze serveru: ${reasons}';
	@override String get extDevLink => 'Vývojářské nástroje na tomto počítači';
	@override String extDevLinkListening({required Object port}) => 'Nástroj h2kext-dev spuštěný ve složce rozšíření zde požádá o jeho načtení (port ${port}).';
	@override String get extDevLinkStarting => 'Příprava na naslouchání vývojářským nástrojům…';
	@override String extDevLinkUnavailable({required Object ports}) => 'Vývojářské nástroje se k této aplikaci nedostanou: porty ${ports} jsou všechny obsazené.';
	@override String extDevLinkPortTaken({required Object port}) => 'Vývojářské nástroje se k této aplikaci nedostanou: port ${port} je obsazený.';
	@override String extDevLinkFailed({required Object error}) => 'Vývojářské nástroje se k této aplikaci nedostanou: ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => 'Spustit rozšíření z nástroje ${tool}?';
	@override String extDevLinkBody({required Object tool, required Object keys, required Object dir}) => 'Nástroj ${tool} žádá o načtení ${keys} ze složky ${dir} a o opětovné načtení při každém uložení.';
	@override String get extDevLinkWarning => 'Poběží až do ukončení aplikace a smí vše, co smí nainstalované rozšíření. Povolte to jen tehdy, pokud jste to spustili sami.';
	@override String get extDevLinkAllow => 'Povolit';
	@override String get extDevLinkDeny => 'Nepovolit';
	@override String get catalog => 'Katalog rozšíření';
	@override String get catalogSearchTracks => 'Větve prohledávané v katalogu';
	@override String get catalogSearchStable => 'Pouze stabilní';
	@override String get catalogSearchUnstable => 'Nestabilní nebo lepší';
	@override String get catalogSearchBleeding => 'Experimentální nebo lepší';
}

// Path: settings.about
class _Translations$settings$about$cs extends Translations$settings$about$en {
	_Translations$settings$about$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get notices => 'Oznámení a zprávy';
	@override String get noticesDescription => 'Novinky a stavové zprávy';
	@override String get releaseNotes => 'Poznámky k vydání';
	@override String get copiedVersion => 'Podrobnosti o verzi zkopírovány do schránky';
	@override String get credits => 'Autoři';
	@override String get creditsDescription => 'Lidé, kteří tuto aplikaci tvoří';
}

// Path: settings.credits
class _Translations$settings$credits$cs extends Translations$settings$credits$en {
	_Translations$settings$credits$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Autoři';
	@override String createdBy({required Object callsign}) => 'Vytvořil ${callsign}';
	@override String openSource({required Object app}) => '${app} je Open Source';
	@override String get checkOutCode => 'Podívejte se na kód a přispějte na GitHubu!';
	@override String get teamPoLo => 'Tým PoLo';
	@override String get creator => 'Tvůrce a hlavní vývojář';
	@override String get developer => 'Vývojář';
	@override String get leadSupport => 'Hlavní podpora a dokumentace';
	@override String get moreContributors => 'Další přispěvatelé';
	@override String codeContributor({required Object contributions}) => 'Přispěvatel kódu: ${contributions}';
	@override String get documentation => 'Dokumentace';
}

// Path: settings.panels
class _Translations$settings$panels$cs extends Translations$settings$panels$en {
	_Translations$settings$panels$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Předvolby aplikace';
	@override String get settingsDescription => 'Nastavte si aplikaci podle sebe';
	@override String get commonSettings => 'Běžné předvolby';
	@override String get syncDescription => 'Zálohujte a synchronizujte své logy mezi zařízeními';
	@override String get accountsDescription => 'Přihlašovací údaje ke službám, offline data a další';
	@override String get extensions => 'Rozšíření a funkce';
	@override String get extensionsDescription => 'Aktivity, závody, panely přehledu a další funkce';
	@override String get profilesDescription => 'Volací značka operátora a profil stanice';
	@override String get stationProfiles => 'Profily stanice';
	@override String get developerSettings => 'Nastavení pro vývojáře';
	@override String get developerSettingsDescription => 'Ladicí a vývojové nástroje';
	@override String get about => 'O aplikaci';
	@override String get aboutDescription => 'Verze, autoři a právní informace';
	@override String get unavailableTitle => 'Některá nastavení nejsou k dispozici';
	@override String get unavailableText => 'Běhové prostředí rozšíření se nepodařilo spustit, proto chybí nastavení, která přidávají rozšíření.';
	@override String get station => 'Konfigurace stanice';
	@override String get stationDescription => 'Ovládání přes CAT a další možnosti';
	@override String get peers => 'Ostatní zařízení';
	@override String get peersDescription => 'Připojte se k dalším zařízením v okolí';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$cs extends Translations$settings$gridPrecisionOpts$en {
	_Translations$settings$gridPrecisionOpts$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get six => '6 znaků (FN31pr)';
	@override String get eight => '8 znaků (FN31pr55)';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$cs extends Translations$settings$gridPrecisionDescription$en {
	_Translations$settings$gridPrecisionDescription$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get six => '6 znaků';
	@override String get eight => '8 znaků';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$cs extends Translations$settings$systemLists$en {
	_Translations$settings$systemLists$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => 'Aktuální rádio';
	@override String radioForPosition({required Object position}) => 'Rádio pro pozici ${position}';
	@override String get currentRadioPhrase => 'hlavní nastavené rádio';
	@override String radioForPositionPhrase({required Object position}) => 'rádio vybrané pro pozici ${position}';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$cs extends Translations$themes$modeFixed$en {
	_Translations$themes$modeFixed$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get light => 'Toto téma je vždy ve světlém režimu';
	@override String get dark => 'Toto téma je vždy v tmavém režimu';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$cs extends Translations$keyboardShortcuts$sets$en {
	_Translations$keyboardShortcuts$sets$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get label => 'Sada zkratek';
	@override String get title => 'Sady klávesových zkratek';
	@override String get manage => 'Spravovat sady zkratek…';
	@override String get appDefaults => 'Výchozí zkratky aplikace';
	@override String get carriedName => 'Moje zkratky';
	@override String get appDefaultsLocked => 'Výchozí zkratky aplikace jsou vlastní klávesy aplikace. Chcete-li je změnit, duplikujte Výchozí zkratky aplikace v části Spravovat sady zkratek… a použijte kopii.';
	@override String get fileLabel => 'Klávesové zkratky Ham2K';
	@override String get fileStem => 'Klávesové zkratky';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$cs extends Translations$keyboardShortcuts$command$en {
	_Translations$keyboardShortcuts$command$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'Otevřít dialog příkazů';
	@override String get toggleTheme => 'Přepnout mezi světlým a tmavým režimem';
	@override String get toggleLanguage => 'Přepnout mezi angličtinou a španělštinou';
	@override String get fontScaleUp => 'Větší písmo';
	@override String get fontScaleDown => 'Menší písmo';
	@override String get fontScaleReset => 'Normální velikost písma';
	@override String get densityLooser => 'Vzdušnější rozložení';
	@override String get densityDenser => 'Hustší rozložení';
	@override String get densityAuto => 'Automatická hustota rozložení';
	@override String get find => 'Hledat v logu';
	@override String keyerMessage({required Object n}) => 'Odeslat zprávu ${n}';
	@override String get keyboardMode => 'Zapnout nebo vypnout režim klávesnice';
	@override String get stopKeying => 'Zastavit vysílání';
	@override String get toggleStyle => 'Přepnout mezi Run a S&P';
	@override String get ptt => 'PTT';
	@override String get so2rStereo => 'SO2R: poslouchat obě rádia, nebo jen to aktivní';
	@override String get wipe => 'Vymazat zadávané spojení';
	@override String get nextSuggestion => 'Další navrhovaná značka';
	@override String get previousSuggestion => 'Předchozí navrhovaná značka';
	@override String get vfoFineUp => 'VFO o jemný krok nahoru';
	@override String get vfoFineDown => 'VFO o jemný krok dolů';
	@override String get vfoCoarseUp => 'VFO o hrubý krok nahoru';
	@override String get vfoCoarseDown => 'VFO o hrubý krok dolů';
	@override String get spotsNext => 'Další spot výš na pásmu';
	@override String get spotsPrevious => 'Další spot níž na pásmu';
	@override String get spotsNextMult => 'Další nový multiplikátor výš na pásmu';
	@override String get spotsPreviousMult => 'Další nový multiplikátor níž na pásmu';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$cs extends Translations$keyboardShortcuts$fixed$en {
	_Translations$keyboardShortcuts$fixed$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'Psaní značek';
	@override String get escape => 'Zastavit vysílání, vrátit se o krok, nebo zavřít';
	@override String get enter => 'Zalogovat spojení';
	@override String get space => 'Další pole';
	@override String get tab => 'Další nebo předchozí pole';
	@override String get arrows => 'Pohyb mezi poli, ovládacími prvky a logem';
	@override String get walk => 'Listovat logem, nebo přejít na jeho začátek či konec';
	@override String get undo => 'Vrátit zpět vymazání nebo smazání';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$cs extends Translations$keyboardShortcuts$editor$en {
	_Translations$keyboardShortcuts$editor$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'Přidat zkratku';
	@override String get listening => 'Stiskněte klávesy zkratky…';
	@override String get listeningHint => 'Esc ukončí zadávání';
	@override String get addMidi => 'Přidat ovládací prvek MIDI';
	@override String get listeningMidi => 'Stiskněte tlačítko na svém MIDI kontroléru…';
	@override String get midiNoController => 'Není připojen žádný MIDI kontrolér. Přidejte ho v Konfiguraci stanice.';
	@override String midiMappedInController({required Object controller}) => 'Tento ovládací prvek je přiřazen ve vlastním nastavení kontroléru ${controller}, které má před zkratkou přednost.';
	@override String get midiAlready => 'Tento ovládací prvek tu už je.';
	@override String midiMoves({required Object command}) => 'Dosud spouštěl ${command}; uložením se přesune sem.';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => 'Přidat';
	@override String refusedFixed({required Object keys}) => '${keys} patří polím logování nebo dialogu a nelze to změnit.';
	@override String refusedCallsign({required Object keys}) => '${keys} slouží k psaní značek. Podržte k tomu Cmd, Ctrl nebo Alt.';
	@override String reserved({required Object keys}) => 'Systém může ${keys} zachytit dřív, než se dostane k aplikaci.';
	@override String callField({required Object keys}) => '${keys} se píše také do pole značky, v časových příkazech a tazích pásem. Po přiřazení tam má zkratka přednost.';
	@override String already({required Object keys}) => '${keys} už je jednou z kláves tohoto příkazu.';
	@override String takeIt({required Object keys, required Object command}) => 'Převzít ${keys} od příkazu „${command}“';
	@override String get resetDefault => 'Obnovit výchozí';
	@override String get remove => 'Odstranit';
	@override String get commandLabel => 'Příkaz';
	@override String get commandHint => 'Zadejte libovolný platný příkaz, nebo více příkazů oddělených „;“';
	@override String get removeCommand => 'Odstranit příkaz';
	@override String commandUnknown({required Object text}) => 'Žádný příkaz neodpovídá textu „${text}“';
	@override String get noShortcuts => 'Zatím žádná klávesa';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$cs extends Translations$keyboardShortcuts$file$en {
	_Translations$keyboardShortcuts$file$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'Import zkratek';
	@override String writtenOn({required Object platform}) => 'Zapsáno v systému ${platform}.';
	@override String get writtenOnUnknown => 'Soubor neuvádí, na jaké klávesnici byl zapsán.';
	@override String get translate => 'Čemu má každá z těchto kláves odpovídat na této klávesnici?';
	@override String get leaveOut => 'Tyto zkratky vynechat';
	@override String unknown({required Object commands}) => 'V této verzi neznámé, proto vynechány: ${commands}';
	@override String unreadableChords({required Object chords}) => 'Nejsou to zkratky, proto vynechány: ${chords}';
	@override String refusedChords({required Object chords}) => 'Klávesy, které si aplikace vyhrazuje pro sebe, proto vynechány: ${chords}';
	@override String conflicts({required Object keys}) => 'Po importu přiřazeny více než jednomu příkazu: ${keys}';
	@override String get importAction => 'Importovat';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$cs extends Translations$keyboardShortcuts$modifier$en {
	_Translations$keyboardShortcuts$modifier$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Command';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$cs extends Translations$keyboardShortcuts$platform$en {
	_Translations$keyboardShortcuts$platform$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$cs extends Translations$sharedOperations$proposed$en {
	_Translations$sharedOperations$proposed$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => 'Členové uchovali operaci ${title}, zatímco vaše zařízení byla mimo';
	@override String get keptAny => 'Členové uchovali jednu z vašich sdílených operací, zatímco vaše zařízení byla mimo';
	@override String get review => 'Zkontrolovat';
	@override String get title => 'Co členové uchovali';
	@override String get body => 'Zatímco vaše zařízení byla mimo, zařízení členů uchovala tuto sdílenou operaci. Přijetím ji přidáte do svých logů se vším, co uchovali.';
	@override String station({required Object call}) => 'Stanice: ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${count} spojení',
		few: '${count} spojení',
		other: '${count} spojení',
	);
	@override String members({required Object calls}) => 'Uchovali ${calls}';
	@override String get accept => 'Přijmout';
	@override String get unreadable => 'Nepodařilo se načíst, co členové uchovali. Zkuste to později';
	@override String get gone => 'Na tuto operaci už nic nečeká';
	@override String get notTaken => 'Tuto operaci se nepodařilo přidat do vašich logů';
	@override String get noRecord => 'Členové uchovali spojení, ale ne samotnou operaci. Zkuste to znovu, až se synchronizují';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$cs extends Translations$sharedOperations$ended$en {
	_Translations$sharedOperations$ended$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => 'Operace ${title} skončila. Uložit si kopii do svých logů?';
	@override String get offerAny => 'Sdílená operace skončila. Uložit si kopii do svých logů?';
	@override String get keep => 'Uložit kopii';
	@override String get noThanks => 'Ne, děkuji';
	@override String notKept({required Object title}) => 'Kopii operace ${title} se nepodařilo uložit. Zkusit znovu?';
	@override String get untitled => 'bez názvu';
	@override String purgedEnded({required Object title}) => 'Operace ${title} byla odstraněna z tohoto zařízení: její sdílení skončilo';
	@override String purgedRemoved({required Object title}) => 'Operace ${title} byla odstraněna z tohoto zařízení: byli jste z ní odebráni';
	@override String purgedLeft({required Object title}) => 'Operace ${title} byla odstraněna z tohoto zařízení: opustili jste ji';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$cs extends Translations$sharedOperations$refused$en {
	_Translations$sharedOperations$refused$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Změna neuložena';
	@override String get sharingEnded => 'Tato sdílená operace skončila. Stále ji můžete číst, ale ne měnit';
	@override String get notAdmitted => 'Toto zařízení se teď této sdílené operace neúčastní, takže ji nemůže měnit';
	@override String get noMaker => 'Pro logování do této sdílené operace musí být synchronizace zapnutá a připojená k vašemu účtu';
	@override String get viewOnly => 'Tuto sdílenou operaci můžete zobrazit, ale ne do ní logovat';
	@override String get notOwnContact => 'V této sdílené operaci můžete měnit jen spojení zalogovaná tímto zařízením';
	@override String get needsManage => 'To může změnit jen vlastník nebo správce této sdílené operace';
	@override String get needsOwner => 'To může změnit jen vlastník této sdílené operace';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$cs extends Translations$wrapped$footer$en {
	_Translations$wrapped$footer$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call}';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$cs extends Translations$wrapped$intro$en {
	_Translations$wrapped$intro$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Váš';
	@override String get onTheAir => 'v éteru';
	@override String counting({required Object percent}) => 'Ladění… ${percent}%';
	@override String get error => 'Váš log se nepodařilo načíst';
	@override String notEnough({required Object count, required Object year}) => 'Wrapped potřebuje ${count} QSO v roce ${year}';
	@override String get swipe => 'Přejeďte nahoru a rozbalte svůj rok!';
	@override String get swipeDesktop => 'Posuňte se dolů a rozbalte svůj rok!';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$cs extends Translations$wrapped$totals$en {
	_Translations$wrapped$totals$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Letos jste zalogovali';
	@override String get qsos => 'QSO';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'v ${fmtCount} operaci',
		few: 'v ${fmtCount} operacích',
		other: 'v ${fmtCount} operacích',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'během ${fmtCount} dne',
		few: 'během ${fmtCount} různých dnů',
		other: 'během ${fmtCount} různých dnů',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'přes hodinu v éteru',
		few: 'přes ${fmtCount} hodiny v éteru',
		other: 'přes ${fmtCount} hodin v éteru',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'přes minutu v éteru',
		few: 'přes ${fmtCount} minuty v éteru',
		other: 'přes ${fmtCount} minut v éteru',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${fmtCount} minutu',
		few: '${fmtCount} minuty',
		other: '${fmtCount} minut',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${fmtCount} hodinu',
		few: '${fmtCount} hodiny',
		other: '${fmtCount} hodin',
	);
	@override String every({required Object every}) => 'To je jedno QSO za ${every},';
	@override String get allYear => 'po celý rok.';
}

// Path: wrapped.bandsModes
class _Translations$wrapped$bandsModes$cs extends Translations$wrapped$bandsModes$en {
	_Translations$wrapped$bandsModes$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vaším domovem na stupnici bylo';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${freq} · ${fmtCount} QSO',
		few: '${freq} · ${fmtCount} QSO',
		other: '${freq} · ${fmtCount} QSO',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${fmtCount} CW QSO z vás dělá',
		few: '${fmtCount} CW QSO z vás dělají',
		other: '${fmtCount} CW QSO z vás dělá',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${fmtCount} QSO na fónii z vás dělá',
		few: '${fmtCount} QSO na fónii z vás dělají',
		other: '${fmtCount} QSO na fónii z vás dělá',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${fmtCount} digitální QSO z vás dělá',
		few: '${fmtCount} digitální QSO z vás dělají',
		other: '${fmtCount} digitálních QSO z vás dělá',
	);
	@override String get cwPersona => 'znalce CW';
	@override String get phonePersona => 'hlas éteru';
	@override String get dataPersona => 'zaklínače digitálu';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$cs extends Translations$wrapped$activations$en {
	_Translations$wrapped$activations$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vyrazili jste ven a aktivovali';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'v ${fmtCount} úplné aktivaci ${program}',
		few: 'v ${fmtCount} úplných aktivacích ${program}',
		other: 'v ${fmtCount} úplných aktivacích ${program}',
	);
	@override String get favorite => 'Vaše oblíbené místo';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${fmtCount} aktivace',
		few: '${fmtCount} aktivace',
		other: '${fmtCount} aktivací',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$cs extends Translations$wrapped$hunting$en {
	_Translations$wrapped$hunting$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Z druhé strany jste lovili';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'v ${fmtCount} ${program} QSO',
		few: 'v ${fmtCount} ${program} QSO',
		other: 'v ${fmtCount} ${program} QSO',
	);
	@override String get favorite => 'Kam jste se pořád vraceli';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${fmtCount} QSO',
		few: '${fmtCount} QSO',
		other: '${fmtCount} QSO',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$cs extends Translations$wrapped$programs$en {
	_Translations$wrapped$programs$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'park',
		few: 'parky',
		other: 'parků',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'vrchol',
		few: 'vrcholy',
		other: 'vrcholů',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'chráněné území',
		few: 'chráněná území',
		other: 'chráněných území',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'vrchol',
		few: 'vrcholy',
		other: 'vrcholů',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'bunkr',
		few: 'bunkry',
		other: 'bunkrů',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'maják',
		few: 'majáky',
		other: 'majáků',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'maják',
		few: 'majáky',
		other: 'majáků',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'hrad',
		few: 'hrady',
		other: 'hradů',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'hrad',
		few: 'hrady',
		other: 'hradů',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'hrad',
		few: 'hrady',
		other: 'hradů',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'jezero',
		few: 'jezera',
		other: 'jezer',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'silo',
		few: 'sila',
		other: 'sil',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'věž',
		few: 'věže',
		other: 'věží',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'mlýn',
		few: 'mlýny',
		other: 'mlýnů',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'místo',
		few: 'místa',
		other: 'míst',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'gmina',
		few: 'gminy',
		other: 'gmin',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'referenci',
		few: 'reference',
		other: 'referencí',
	);
}

// Path: wrapped.people
class _Translations$wrapped$people$cs extends Translations$wrapped$people$en {
	_Translations$wrapped$people$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Udělali jste';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'stanici',
		few: 'různé stanice',
		other: 'různých stanic',
	);
	@override String once({required Object fmtCount}) => '${fmtCount} z nich jen jednou';
	@override String get bestie => 'Váš nejlepší kamarád v éteru';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${fmtCount} společné QSO',
		few: '${fmtCount} společná QSO',
		other: '${fmtCount} společných QSO',
	);
	@override String get regulars => 'Také na vaší rychlé volbě';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${fmtCount} QSO',
		few: '${fmtCount} QSO',
		other: '${fmtCount} QSO',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$cs extends Translations$wrapped$dxcc$en {
	_Translations$wrapped$dxcc$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vaše signály doletěly do';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'entity DXCC',
		few: 'entit DXCC',
		other: 'entit DXCC',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'na ${fmtCount} kontinentu',
		few: 'na ${fmtCount} kontinentech',
		other: 'na ${fmtCount} kontinentech',
	);
	@override String newToLog({required Object fmtCount}) => 'Nových ve vašem logu: ${fmtCount}';
	@override String andMore({required Object fmtCount}) => 'a ${fmtCount} dalších';
	@override String get mostWorked => 'Nejčastěji udělané';
}

// Path: wrapped.map
class _Translations$wrapped$map$cs extends Translations$wrapped$map$en {
	_Translations$wrapped$map$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Kam dopadla vaše QSO';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'lokátor',
		few: 'lokátory',
		other: 'lokátorů',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'v ${fmtCount} poli Maidenhead',
		few: 'v ${fmtCount} polích Maidenhead',
		other: 'v ${fmtCount} polích Maidenhead',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'a vysílali jste z ${fmtCount} lokátoru',
		few: 'a vysílali jste z ${fmtCount} lokátorů',
		other: 'a vysílali jste z ${fmtCount} lokátorů',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$cs extends Translations$wrapped$distance$en {
	_Translations$wrapped$distance$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vaše signály urazily';
	@override String get km => 'kilometrů';
	@override String get miles => 'mil';
	@override String moon({required Object fmtCount}) => 'To je ${fmtCount}× cesta na Měsíc';
	@override String laps({required Object fmtCount}) => 'To je ${fmtCount}× kolem Země';
	@override String partLap({required Object percent}) => 'To je ${percent}% cesty kolem Země';
	@override String get longest => 'Vaše nejdelší QSO dosáhlo';
}

// Path: wrapped.time
class _Translations$wrapped$time$cs extends Translations$wrapped$time$en {
	_Translations$wrapped$time$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vaše provozní hodiny říkají';
	@override String get nightOwl => 'Noční sova';
	@override String get nightOwlLine => 'Pásma jsou lepší po setmění';
	@override String get earlyBird => 'Ranní hlídka';
	@override String get earlyBirdLine => 'V éteru už před snídaní';
	@override String get lunchBreak => 'Operátor o polední pauze';
	@override String get lunchBreakLine => 'Svačina v jedné ruce, mikrofon ve druhé';
	@override String get weekendWarrior => 'Víkendový bojovník';
	@override String get weekendWarriorLine => 'Soboty a neděle patří rádiu';
	@override String get anytime => 'Operátor kdykoli';
	@override String get anytimeLine => 'Každá hodina je dobrá na rádio';
	@override String bestHour({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Nejlepší hodina: ${fmtCount} QSO, ${date} v ${time}',
		few: 'Nejlepší hodina: ${fmtCount} QSO, ${date} v ${time}',
		other: 'Nejlepší hodina: ${fmtCount} QSO, ${date} v ${time}',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Nejrušnější den: ${date}, ${fmtCount} QSO',
		few: 'Nejrušnější den: ${date}, ${fmtCount} QSO',
		other: 'Nejrušnější den: ${date}, ${fmtCount} QSO',
	);
}

// Path: wrapped.endings
class _Translations$wrapped$endings$cs extends Translations$wrapped$endings$en {
	_Translations$wrapped$endings$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Udělali jste značky končící na';
	@override String get kickerAll => 'Značky končící na každé písmeno,';
	@override String get aToZ => 'A až Z';
	@override String ofLetters({required Object total}) => 'z ${total} písmen';
	@override String get all => 'Úplně všechna.';
	@override String missing({required Object letters}) => 'Ještě chybí: ${letters}';
	@override String missingCount({required Object fmtCount}) => 'Písmen, která zbývá najít: ${fmtCount}';
	@override String get nextYear => 'Je co lovit příští rok';
}

// Path: wrapped.support
class _Translations$wrapped$support$cs extends Translations$wrapped$support$en {
	_Translations$wrapped$support$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => 'Chceme vám';
	@override String get thankYou => 'Poděkovat';
	@override String get trusting => 'za to, že jste Ham2K svěřili všechna ta QSO!';
	@override String isSupporter({required Object year}) => 'a děkujeme, že nás v roce ${year} podporujete!';
	@override String get moreHelp => 'Další pomoc ale vždycky přijde vhod, aby tento projekt mohl pokračovat.';
	@override String get isSubscriber => 'a děkujeme za vaše předplatné!';
	@override String badgeToo({required Object year}) => 'Chcete i odznak ${year}?';
	@override String lastChance({required Object year}) => 'Toto je vaše poslední šance získat odznak ${year}';
	@override String get openSource => 'Tato aplikace je zdarma a open source.';
	@override String get relyOnYou => 'Spoléháme na podporu uživatelů, jako jste vy, aby tento projekt mohl pokračovat!';
	@override String get sharingHelps => 'Dnes ne? Pomůže i sdílení vašeho Wrapped.';
	@override String become({required Object year}) => 'Stát se podporovatelem ${year}';
	@override String get contributeMore => 'Přispět víc';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$cs extends Translations$wrapped$notice$en {
	_Translations$wrapped$notice$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Je čas ohlédnout se';
	@override String text({required Object year}) => 'za vaším rokem ${year}';
	@override String get go => 'Jdeme na to!';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$cs extends Translations$wrapped$settingsRow$en {
	_Translations$wrapped$settingsRow$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get description => 'Váš radioamatérský rok!';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$cs extends Translations$home$logs$unreadable$en {
	_Translations$home$logs$unreadable$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} QSO v tomto logu se nepodařilo přečíst',
		few: '${n} QSO v tomto logu se nepodařilo přečíst',
		other: '${n} QSO v tomto logu se nepodařilo přečíst',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} QSO v tomto logu se nepodařilo přečíst a v exportu by chybělo',
		few: '${n} QSO v tomto logu se nepodařilo přečíst a v exportu by chyběla',
		other: '${n} QSO v tomto logu se nepodařilo přečíst a v exportu by chybělo',
	);
	@override String get details => 'Podrobnosti…';
	@override String get title => 'QSO, která se nepodařilo přečíst';
	@override String get intro => 'Tato QSO jsou uložena v tomto zařízení, ale jejich data jsou poškozená, proto je log vynechává. Zkopírujte podrobnosti a pošlete je s žádostí o podporu.';
	@override String notJson({required Object detail}) => 'Neplatný JSON: ${detail}';
	@override String notAnObject({required Object detail}) => 'Nejde o záznam QSO: data jsou JSON ${detail}';
	@override String operation({required Object title}) => 'Operace: ${title}';
	@override String get unknownOperation => 'Operace nebyla v tomto zařízení nalezena';
	@override String get operationLookupFailed => 'Operaci se nepodařilo vyhledat';
	@override String storedData({required Object count}) => 'Uložená data (znaků: ${count})';
	@override String get copied => 'Podrobnosti zkopírovány do schránky';
	@override String get notCopied => 'Podrobnosti se nepodařilo zkopírovat';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$cs extends Translations$home$logs$sheet$en {
	_Translations$home$logs$sheet$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'Volací značky stanice';
	@override String get groupBy => 'Seskupit podle';
	@override String get period => 'Období';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$cs extends Translations$home$logs$groupBy$en {
	_Translations$home$logs$groupBy$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get none => 'Neseskupeno';
	@override String get date => 'Datum';
	@override String get dx => 'DX';
	@override String get unknownContinent => 'Neznámý kontinent';
	@override String get unknownEntity => 'Neznámá entita';
	@override String get unknownDate => 'Bez data';
}

// Path: home.logs.period
class _Translations$home$logs$period$cs extends Translations$home$logs$period$en {
	_Translations$home$logs$period$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => 'Tento měsíc';
	@override String get last3Months => 'Poslední 3 měsíce';
	@override String get thisYear => 'Tento rok';
	@override String get lastYear => 'Minulý rok';
	@override String get allTime => 'Za celou dobu';
	@override String get custom => 'Vlastní období';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$cs extends Translations$home$logs$periodTitle$en {
	_Translations$home$logs$periodTitle$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => 'za období ${span}';
	@override String get custom => 'Vlastní období';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$cs extends Translations$home$logs$columns$en {
	_Translations$home$logs$columns$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get date => 'Datum';
	@override String get time => 'Čas';
	@override String get freq => 'Frekvence';
	@override String get mode => 'Mód';
	@override String get call => 'Značka';
	@override String get name => 'Jméno';
	@override String get station => 'Stanice';
	@override String get band => 'Pásmo';
	@override String get sent => 'Odesláno';
	@override String get rcvd => 'Přijato';
	@override String get grid => 'Lokátor';
	@override String get state => 'Stát';
	@override String get country => 'Země';
	@override String get refs => 'Ref.';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class _Translations$home$logs$imports$cs extends Translations$home$logs$imports$en {
	_Translations$home$logs$imports$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importy';
	@override String get adif => 'Importovat ADIF…';
	@override String get adifDescription => 'Přidat spojení ze souboru ADIF do vašich logů';
	@override String get pullSection => 'Stažení ze služeb';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => 'Naposledy staženo ${date}';
	@override String get neverPulled => 'Zatím nestaženo: první stažení přinese vše';
	@override String get pullEverything => 'Stáhnout vše';
	@override String pulling({required Object service}) => 'Stahování ze služby ${service}…';
	@override String pullFailed({required Object service, required Object error}) => 'Nepodařilo se stáhnout ze služby ${service}: ${error}';
	@override String get pullsUnavailable => 'Služby jsou momentálně nedostupné';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$cs extends Translations$home$logs$qsl$en {
	_Translations$home$logs$qsl$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'QSL lístek';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$cs extends Translations$home$logs$panels$en {
	_Translations$home$logs$panels$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'Log QSO';
	@override String get qsosDescription => 'QSO vybrané volací značky napříč všemi operacemi.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Celkový počet QSO, nebo vyhledání značky u vybraného QSO.';
	@override String get map => 'Mapa';
	@override String get mapDescription => 'Poloha vybraného QSO.';
}

// Path: home.logs.import
class _Translations$home$logs$import$cs extends Translations$home$logs$import$en {
	_Translations$home$logs$import$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Volací značka: ${calls}',
		few: 'Volací značky: ${calls}',
		other: 'Volací značky: ${calls}',
	);
	@override String get noStationCall => 'Žádná volací značka stanice';
	@override String date({required Object date}) => 'Datum: ${date}';
	@override String dateRange({required Object range}) => 'Období: ${range}';
	@override String get skippedOne => '1 záznam se nepodařilo přečíst';
	@override String skippedOther({required Object count}) => 'Záznamy, které se nepodařilo přečíst: ${count}';
	@override String get readingTitle => 'Čtení souboru ADIF…';
	@override String get parsingTitle => 'Zpracování záznamů…';
	@override String get comparingTitle => 'Porovnávání s dřívějšími importy…';
	@override String get checkingTitle => 'Kontrola duplicit…';
	@override String get importingTitle => 'Import QSO…';
	@override String readingDetail({required Object kb}) => '${kb} Kb';
	@override String checkingDetail({required Object done, required Object total}) => 'Zkontrolováno ${done} z ${total}';
	@override String parsingDetail({required Object done, required Object total}) => '${done} z ${total} Kb';
	@override String comparingDetail({required Object done, required Object total}) => 'Porovnáno ${done} z ${total}';
	@override String importingDetail({required Object imported, required Object total}) => 'Importováno ${imported} z ${total}';
}

// Path: home.logs.review
class _Translations$home$logs$review$cs extends Translations$home$logs$review$en {
	_Translations$home$logs$review$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'Sady ke kontrole';
	@override String get title => 'Kontrola';
	@override String get column => 'Problém';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} QSO ke kontrole',
		few: '${n} QSO ke kontrole',
		other: '${n} QSO ke kontrole',
	);
	@override String get pin => 'Ponechat na později';
	@override String get unpin => 'Už neponechávat';
	@override String get dismissAll => 'Ignorovat vše';
	@override String get close => 'Zpět do logu';
	@override String get dismiss => 'Ignorovat';
	@override String get restore => 'Obnovit';
	@override String get edited => 'Od té doby upraveno';
	@override String get empty => 'Tady už není co kontrolovat';
	@override String get gone => 'Tato sada ke kontrole už neexistuje';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$cs extends Translations$operation$layout$layouts$en {
	_Translations$operation$layout$layouts$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Výchozí';
	@override String untitledName({required Object number}) => 'Rozložení ${number}';
	@override String switcherLabel({required Object name}) => 'Rozložení: ${name}';
	@override String get menuNew => 'Nové…';
	@override String get menuExport => 'Exportovat…';
	@override String get menuImport => 'Importovat…';
	@override String get menuTitle => 'Rozložení';
	@override String get newTitle => 'Nové rozložení';
	@override String get editTitle => 'Upravit rozložení';
	@override String get edit => 'Upravit';
	@override String get duplicateCurrent => 'Duplikovat aktuální rozložení';
	@override String get startFromDefault => 'Začít z výchozího rozložení';
	@override String get nameLabel => 'Název';
	@override String get descriptionLabel => 'Popis';
	@override String get create => 'Vytvořit';
	@override String leaveEditTitle({required Object name}) => 'Uložit změny v rozložení „${name}“?';
	@override String get leaveEditBody => 'Toto rozložení má neuložené změny.';
	@override String get discard => 'Zahodit';
	@override String get deleteTitle => 'Smazat toto rozložení?';
	@override String deleteBody({required Object name}) => 'Jste si jisti, že chcete smazat rozložení „${name}“?';
	@override String get exportTitle => 'Exportovat rozložení';
	@override String get exportPick => 'Panely k exportu';
	@override String get tabSet => 'Sada záložek';
	@override String get exportAction => 'Exportovat';
	@override String exported({required Object location}) => 'Rozložení uloženo do ${location}';
	@override String exportFailed({required Object error}) => 'Nepodařilo se exportovat rozložení: ${error}';
	@override String get importTitle => 'Importovat rozložení';
	@override String importFromOtherView({required Object view}) => 'Vytvořeno pro zobrazení ${view}: panely, které má jen ono, jsou vynechány.';
	@override String get viewHome => 'Domů';
	@override String get viewOperation => 'Operace';
	@override String get viewLogs => 'Logy';
	@override String get viewChase => 'Lov';
	@override String get importAsNew => 'Jako nové rozložení';
	@override String get importReplace => 'Místo tohoto rozložení';
	@override String get importAdd => 'Přidat do tohoto rozložení';
	@override String get importAddHint => 'Panely se objeví v novém sloupci vpravo.';
	@override String get importPick => 'Panely k importu';
	@override String get importReplaceSettings => 'Nahradit nastavení panelů, které už jsou zde nastavené';
	@override String get importAction => 'Importovat';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} není rozložení, které tato aplikace umí přečíst: ${problem}';
	@override String problemNotYaml({required Object line}) => 'text není platný YAML (řádek ${line})';
	@override String get problemNotLayoutFile => 'není to soubor rozložení Ham2K';
	@override String get problemNewerVersion => 'vytvořila ho novější verze aplikace';
	@override String get problemNoArrangement => 'neobsahuje žádné uspořádání';
	@override String get problemMalformed => 'jeho část neodpovídá formátu rozložení';
	@override String get problemTooLarge => 'je příliš velký';
	@override String importPickerFailed({required Object error}) => 'Nepodařilo se otevřít soubor: ${error}';
	@override String importFailed({required Object error}) => 'Nepodařilo se importovat rozložení: ${error}';
	@override String duplicateFailed({required Object error}) => 'Nepodařilo se zkopírovat rozložení: ${error}';
	@override String get importNothing => 'Nebyl vybrán žádný panel, takže se nic neimportovalo.';
	@override String importSkipped({required Object panels}) => 'Vynecháno: ${panels}';
	@override String importKeptPinned({required Object panels}) => 'Panel ${panels} zůstává: uspořádání pro malé obrazovky se bez něj neobejde.';
	@override String get notOffered => 'V tomto zobrazení není k dispozici';
	@override String get alreadyPlaced => 'Už je v tomto rozložení';
	@override String needsExtension({required Object name}) => 'Vyžaduje rozšíření ${name}';
	@override String get listRecoveredTitle => 'Nepodařilo se přečíst názvy rozložení';
	@override String get listRecoveredBody => 'Seznam rozložení tohoto zobrazení se nepodařilo přečíst. Všechna rozložení tu stále jsou, jen s číslem místo názvu.';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$cs extends Translations$operation$layout$panels$en {
	_Translations$operation$layout$panels$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'Log a zadávací pole';
	@override String get infoDescription => 'Co víme o protistanici';
	@override String get infoTheme => 'Téma';
	@override String get infoThemeApp => 'Automatické';
	@override String get infoThemeGray => 'Šedé';
	@override String get infoThemeMuted => 'Tlumené';
	@override String get infoThemeContrast => 'Kontrastní';
	@override String get infoThemeTeal => 'Modrozelené';
	@override String get infoChecklistStyle => 'Styl kontrolního seznamu';
	@override String get infoHighlightPending => 'Zvýraznit čekající';
	@override String get infoHighlightWorked => 'Zvýraznit udělané';
	@override String get spotsDescription => 'Spoty z clusterů a programů aktivit';
	@override String get mapDescription => 'Spojení na mapě';
	@override String get summariesDescription => 'Statistiky a skóre operace, v sekcích a pořadí podle vašeho výběru';
	@override String get summariesSections => 'Sekce a pořadí';
	@override String get summariesDays => 'Jednotlivé dny';
	@override String get summariesReset => 'Obnovit výchozí seznam';
	@override String get summariesAllHidden => 'Všechny sekce jsou skryté. V nastavení tohoto panelu vyberte, které se mají zobrazit.';
	@override String get clockDescription => 'Hodiny v libovolném časovém pásmu';
	@override String get clockFace => 'Vzhled';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'Analogový';
	@override String get clockZone => 'Časové pásmo';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'Toto zařízení';
	@override String get clockShowSeconds => 'Zobrazit sekundy';
	@override String get weatherDescription => 'Aktuální podmínky a předpověď na příštích osm hodin v místě vašeho provozu';
	@override String get weatherUseOperationLocation => 'Použít polohu operace';
	@override String get weatherLocation => 'Poloha';
	@override String get weatherLocationDescription => 'Lokátor (FN31pr) nebo šířka,délka. Ignoruje se, je-li zaškrtnuto ‚Použít polohu operace‘.';
	@override String get weatherNoLocation => 'Poloha není nastavena. Zadejte ji v nastavení tohoto panelu, nebo panel umístěte do operace, která polohu má.';
	@override String weatherBadLocation({required Object location}) => 'Nepodařilo se přečíst polohu ${location}. Použijte lokátor, např. FN31pr, nebo souřadnice 42.36,-71.06.';
	@override String get weatherUnreachable => 'Nepodařilo se připojit k Open-Meteo — chybí síť? Za chvíli to zkusíme znovu.';
	@override String get weatherUnreadable => 'Služba Open-Meteo odpověděla, ale odpověď se nedala přečíst. Za chvíli to zkusíme znovu.';
	@override String weatherGusts({required Object speed}) => 'nárazy ${speed}';
	@override String get panelAgeNow => 'právě teď';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'před ${count} min',
		few: 'před ${count} min',
		other: 'před ${count} min',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'před ${count} h',
		few: 'před ${count} h',
		other: 'před ${count} h',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$cs weatherConditions = _Translations$operation$layout$panels$weatherConditions$cs._(_root);
	@override String get websiteDescription => 'Vámi vybraná webová stránka v panelu';
	@override String get websiteUrl => 'Adresa';
	@override String get websiteRefresh => 'Obnovování';
	@override String get websiteRefreshNever => 'Nikdy';
	@override String get websiteRefresh1 => 'Každou minutu';
	@override String get websiteRefresh5 => 'Každých 5 minut';
	@override String get websiteRefresh15 => 'Každých 15 minut';
	@override String get websiteTitle => 'Název panelu';
	@override String get websiteRefreshNow => 'Obnovit nyní';
	@override String get websiteNoUrl => 'Zatím žádná adresa. Otevřete nastavení tohoto panelu a vyberte stránku.';
	@override String get websiteBadUrl => 'To nevypadá jako webová adresa. Musí začínat na https://';
	@override String get websiteNotHttps => 'Jiné adresy než https:// zde zobrazit nelze.';
	@override String get websiteUnsupported => 'V tomto systému nelze webové stránky v panelu zobrazit.';
	@override String get websiteOpenExternally => 'Otevřít v prohlížeči';
	@override String websiteLoadFailed({required Object reason}) => 'Nepodařilo se načíst stránku: ${reason}';
	@override String websiteBack({required Object site}) => 'Zpět na ${site}';
	@override String get remoteScreenDescription => 'Obrazovka, aplikace nebo okno sdílené jiným z vašich zařízení.';
	@override String get remoteScreenTarget => 'Obrazovka';
	@override String get remoteScreenChoose => 'Vybrat obrazovku…';
	@override String get remoteScreenPickerTitle => 'Sdílené obrazovky';
	@override String get remoteScreenPickerEmpty => 'Žádné z vašich zařízení nesdílí obrazovku. Na zařízení, které chcete vidět, zapněte v Nastavení → Ostatní zařízení volbu Sdílet obrazovky a okna.';
	@override String get remoteScreenUnset => 'Není vybrána žádná obrazovka. Otevřete nastavení tohoto panelu a vyberte některou z těch, které sdílejí vaše ostatní zařízení.';
	@override String get remoteScreenConnecting => 'Připojování…';
	@override String get remoteScreenPeerAway => 'Druhé zařízení teď není připojeno.';
	@override String get remoteScreenNotOffered => 'Druhé zařízení přestalo tuto obrazovku sdílet.';
	@override String get remoteScreenNoListener => 'Druhé zařízení nemůže přijímat připojení — zkontrolujte jeho firewall.';
	@override String get remoteScreenNoLan => 'Obrazovky se sdílejí jen přes místní síť, ne přes Bluetooth.';
	@override String get remoteScreenRefused => 'Druhé zařízení odmítlo tuto obrazovku sdílet.';
	@override String get remoteScreenAdjust => 'Upravit zobrazení';
	@override String get remoteScreenDetail => 'Detail';
	@override String get remoteScreenDetailStandard => 'Standardní';
	@override String get remoteScreenDetailHigh => 'Vysoký';
	@override String get remoteScreenDetailMaximum => 'Maximální';
	@override String get remoteScreenAdjustDone => 'OK';
	@override String get remoteScreenZoomIn => 'Přiblížit';
	@override String get remoteScreenZoomOut => 'Oddálit';
	@override String get remoteScreenStopped => 'Tato obrazovka nebo toto okno se už nezobrazuje.';
	@override String get remoteScreenCaptureFailed => 'Druhému zařízení se nepodařilo tuto obrazovku zachytit — možná potřebuje oprávnění k nahrávání obrazovky.';
	@override String get remoteScreenNoAnswer => 'Druhé zařízení neodpovědělo. Možná nemá zapnuté sdílení obrazovky.';
	@override String get remoteScreenNoMedia => 'Nepodařilo se otevřít připojení pro obraz. Zkontrolujte firewall na tomto zařízení.';
	@override String get remoteScreenWrongAddress => 'Druhé zařízení odmítlo připojení pro obraz, protože přišlo z jiné síťové adresy. Pokud je toto zařízení ve více sítích, používejte jen jednu.';
	@override String get solarDescription => 'Sluneční a geomagnetické podmínky a šíření na jednotlivých pásmech';
	@override String get solarUnreachable => 'Nepodařilo se připojit k hamqsl.com — chybí síť? Za chvíli to zkusíme znovu.';
	@override String get solarUnreadable => 'Server hamqsl.com odpověděl, ale ne údaji, které bychom mohli použít. Za chvíli to zkusíme znovu.';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => 'Den';
	@override String get solarBandNight => 'Noc';
	@override String get solarBandGood => 'Dobré';
	@override String get solarBandFair => 'Průměrné';
	@override String get solarBandPoor => 'Špatné';
	@override String solarSources({required Object primary, required Object secondary}) => 'Zdroje: ${primary}, ${secondary}';
	@override String get remoteScreenDegraded => 'Připojení nestíhá — snímky se vynechávají.';
	@override String get remoteScreenStalled => 'Snímky přestaly procházet — připojení je možná příliš pomalé.';
	@override String get radioDescription => 'Přední panel rádia — frekvence, mód a výkon, ovládané přes CAT';
	@override String get radioStyle => 'Styl';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'Moderní';
	@override String get radioRadio => 'Rádio';
	@override String radioAutoNamed({required Object name}) => 'VFO A — ${name}';
	@override String get radioAutoNone => 'VFO A — není určeno žádné rádio';
	@override String get radioNoRadio => 'Žádné rádio k zobrazení. Vyberte ho v nastavení tohoto panelu, nebo ho přidejte v části Konfigurace stanice.';
	@override String get radioNotConfigured => 'Toto rádio zatím není nastaveno. Vyberte jeho port nebo adresu v části Konfigurace stanice.';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => 'Rádio není připojeno';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'Připojit toto rádio';
	@override String get radioDisconnect => 'Odpojit toto rádio';
	@override String get radioStopConnecting => 'Zastavit připojování tohoto rádia';
	@override String get radioStale => 'BEZ DAT';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'PSV';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'vysoké PSV';
	@override String get rotatorNoRotator => 'Žádný rotátor k zobrazení. Vyberte ho v nastavení tohoto panelu, nebo ho přidejte v části Konfigurace stanice.';
	@override String get rotatorNoLocation => 'Chybí poloha, na kterou by se mapa vystředila. Nastavte ji v nastavení tohoto panelu.';
	@override String get rotatorDisconnected => 'odpojeno';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => 'neodpovídá';
	@override String get rotatorResetView => 'Znovu zobrazit celou mapu';
	@override String get mapResetView => 'Zpět na vlastní pohled panelu';
	@override String rotatorElevation({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNorth => 'S';
	@override String get rotatorEast => 'V';
	@override String get rotatorSouth => 'J';
	@override String get rotatorWest => 'Z';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$cs extends Translations$operation$export$compactFileNames$en {
	_Translations$operation$export$compactFileNames$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Použít kompaktní názvy souborů';
	@override String get descriptionOn => 'Krátké názvy určené pro nahrávání, např. N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => 'Čitelné názvy, např. 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$cs extends Translations$operation$export$includePrivateData$en {
	_Translations$operation$export$includePrivateData$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zahrnout soukromé údaje';
	@override String get descriptionOn => 'Jména, adresy, e-maily, lokátory a poznámky se zahrnují';
	@override String get descriptionOff => 'Jména, adresy, e-maily, lokátory a poznámky se vynechávají';
	@override String get note => 'Úplný export ADIF vždy zahrnuje vše';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$cs extends Translations$operation$export$stash$en {
	_Translations$operation$export$stash$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => 'Nejprve přidejte e-mailovou adresu';
	@override String get needsEmailBody => 'Ham2K File Stash posílá vaše soubory na e-mailovou adresu vašeho účtu LoFi a stejnou adresou se přihlašujete na stash.ham2k.net. Váš účet zatím potvrzenou adresu nemá — přidejte ji v Nastavení › Synchronizace v cloudu.';
	@override String get openSyncSettings => 'Otevřít synchronizaci v cloudu';
	@override String get replaceTitle => 'Nedávná úschovna bude nahrazena';
	@override String replaceBody({required Object name}) => 'Odeslali jste „${name}“ před méně než 6 hodinami a zatím nebylo staženo. Bezplatné účty mohou mít najednou pouze jednu úschovnu, takže odesláním ji teď nahradíte.';
	@override String get replaceConfirm => 'Přesto odeslat';
	@override String get failedTitle => 'Nepodařilo se odeslat do Ham2K File Stash';
	@override String get sentTitle => 'Odesláno do Ham2K File Stash';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Tento soubor můžete získat návštěvou **[stash.ham2k.net](https://stash.ham2k.net)** v libovolném prohlížeči.',
		few: 'Tyto soubory můžete získat návštěvou **[stash.ham2k.net](https://stash.ham2k.net)** v libovolném prohlížeči.',
		other: 'Tyto soubory můžete získat návštěvou **[stash.ham2k.net](https://stash.ham2k.net)** v libovolném prohlížeči.',
	);
	@override String get mayHaveArrived => 'Úschovna neodpověděla — soubor možná přesto dorazil. Před dalším odesláním zkontrolujte stash.ham2k.net';
	@override String get notSent => 'neodesláno';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Tento soubor nedorazil:',
		few: 'Tyto ${n} soubory nedorazily:',
		other: 'Těchto ${n} souborů nedorazilo:',
	);
	@override String get emailOffer => 'Nebo vám pro vaše pohodlí můžeme poslat e-mail s přímým odkazem.';
	@override String get emailMe => 'Poslat mi odkaz e-mailem';
	@override String get emailSent => 'Poslali jsme vám e-mailem odkaz ke stažení.';
	@override String emailFailed({required Object error}) => 'E-mail se nepodařilo odeslat: ${error}';
	@override String get freeTier => 'Bezplatné účty mohou mít najednou pouze jednu úschovnu. Předplatitelé jich mohou mít, kolik chtějí.';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Odeslán ${n} soubor do Ham2K File Stash (stash.ham2k.net)',
		few: 'Odeslány ${n} soubory do Ham2K File Stash (stash.ham2k.net)',
		other: 'Odesláno ${n} souborů do Ham2K File Stash (stash.ham2k.net)',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$cs extends Translations$operation$export$push$en {
	_Translations$operation$export$push$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Synchronizace a odeslání do služeb';
	@override String get pushOnlyTitle => 'Odeslání do služeb';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} QSO k odeslání',
		few: '${n} QSO k odeslání',
		other: '${n} QSO k odeslání',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} k odstranění',
		few: '${n} k odstranění',
		other: '${n} k odstranění',
	);
	@override String toSendTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} QSO k odeslání do ${destination}',
		few: '${n} QSO k odeslání do ${destination}',
		other: '${n} QSO k odeslání do ${destination}',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Odesláno ${n} QSO',
		few: 'Odeslána všechna ${n} QSO',
		other: 'Odesláno všech ${n} QSO',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Odesláno ${n} QSO do ${destination}',
		few: 'Odeslána všechna ${n} QSO do ${destination}',
		other: 'Odesláno všech ${n} QSO do ${destination}',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: 'Odesláno ${n} QSO',
		few: 'Odeslána ${n} QSO',
		other: 'Odesláno ${n} QSO',
	);
	@override String get nothingToSend => 'Nic k odeslání';
	@override String get done => 'Hotovo';
	@override String pending({required Object count}) => 'Čekající: ${count}';
	@override String completed({required Object count}) => 'Dokončené: ${count}';
	@override String get button => 'Odeslat';
	@override String buttonFor({required Object name}) => 'Odeslat: ${name}';
	@override String progress({required Object done, required Object total}) => 'Odesílání ${done} z ${total}…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count,
		one: '${n} selhalo: ${error}',
		few: '${n} selhala, první chyba: ${error}',
		other: '${n} selhalo, první chyba: ${error}',
	);
	@override String pushFailed({required Object error}) => 'Odeslání selhalo: ${error}';
	@override String get timedOut => 'Služba odpovídala příliš dlouho, takže se odesílání zastavilo. Pro dokončení odešlete znovu.';
	@override String loadFailed({required Object error}) => 'Nepodařilo se zkontrolovat služby: ${error}';
	@override String get checkFailed => 'Nepodařilo se zkontrolovat';
	@override String get review => 'Zkontrolovat';
	@override String reviewFor({required Object name}) => 'Zkontrolovat QSO, která služba ${name} nepřijala';
	@override String get reviewNotKept => 'Z neočekávaných důvodů se nepodařilo připravit seznam chyb a dalších problémů k projití. Zkuste to znovu dalším odesláním.';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$cs extends Translations$operation$spots$continents$en {
	_Translations$operation$spots$continents$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get af => 'Afrika';
	@override String get as => 'Asie';
	@override String get eu => 'Evropa';
	@override String get na => 'Severní Amerika';
	@override String get oc => 'Oceánie';
	@override String get sa => 'Jižní Amerika';
	@override String get an => 'Antarktida';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$cs extends Translations$operation$spots$filters$en {
	_Translations$operation$spots$filters$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtrovat spoty';
	@override String get band => 'Pásmo';
	@override String get mode => 'Mód';
	@override String get age => 'Stáří';
	@override String get sources => 'Zdroje';
	@override String get continent => 'Kontinent';
	@override String get sorting => 'Řazení';
	@override String get sortByTime => 'Podle času';
	@override String get sortByFrequency => 'Podle frekvence';
	@override String get sortByWanted => 'Nejžádanější';
	@override String get groupByBand => 'Seskupit podle pásma';
	@override String get groupCallsWithNotes => 'Seskupit značky s poznámkami';
	@override String get alertingOnly => 'Jen spoty s upozorněním';
	@override String get sourceNoReply => 'Bez odpovědi';
	@override String get sourceError => 'Chyba';
	@override String get sourceLocal => 'Zadané zde';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$cs extends Translations$operation$spots$logConflict$en {
	_Translations$operation$spots$logConflict$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Panel logování je zaneprázdněný';
	@override String get editingBody => 'Upravujete zalogované spojení. Zalogovat místo toho tento spot, nebo se vrátit a dokončit úpravu?';
	@override String get composingBody => 'Začali jste zadávat spojení. Zalogovat místo toho tento spot, nebo se vrátit a dokončit, co jste psali?';
	@override String get goBack => 'Vrátit se';
	@override String get clearAndLog => 'Vymazat a zalogovat spot';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$cs extends Translations$settings$logging$leftieMode$en {
	_Translations$settings$logging$leftieMode$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Režim pro leváky';
	@override String get descriptionOn => 'Používá se rozložení pro leváky';
	@override String get descriptionOff => 'Používá se rozložení pro praváky';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$cs extends Translations$settings$logging$countryFlags$en {
	_Translations$settings$logging$countryFlags$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vlajky zemí';
	@override String get dx => 'Zobrazit pouze pro DX spojení';
	@override String get all => 'Zobrazit vlajky pro všechna spojení';
	@override String get none => 'Nezobrazovat žádné vlajky';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$cs extends Translations$settings$logging$countryFlagsDescription$en {
	_Translations$settings$logging$countryFlagsDescription$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get dx => 'Vlajky se zobrazují pouze pro DX spojení';
	@override String get all => 'Zobrazují se vlajky pro všechna spojení';
	@override String get none => 'Nezobrazují se žádné vlajky';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$cs extends Translations$settings$logging$suggestDefaultOperator$en {
	_Translations$settings$logging$suggestDefaultOperator$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Navrhovat operátora';
	@override String get descriptionOn => 'Vaše značka se nabízí jako operátor, když operace probíhá pod jinou značkou stanice';
	@override String get descriptionOff => 'Operátor zůstává prázdný, dokud ho nevyplníte';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$cs extends Translations$settings$logging$showBearing$en {
	_Translations$settings$logging$showBearing$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zobrazit azimut';
	@override String get descriptionOn => 'Zobrazuje se odhadovaný azimut k protistanici';
	@override String get descriptionOff => 'Informace o azimutu se nezobrazují';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$cs extends Translations$settings$logging$showReverseBearing$en {
	_Translations$settings$logging$showReverseBearing$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zobrazit také zpětný azimut';
	@override String get descriptionOn => 'Zobrazuje se také azimut od protistanice, jako „45° / 225°“';
	@override String get descriptionOff => 'Zobrazuje se pouze azimut k protistanici';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$cs extends Translations$settings$logging$swapLoggingFields$en {
	_Translations$settings$logging$swapLoggingFields$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Prohodit pole logování';
	@override String get oursFirst => 'Naše první';
	@override String get theirsFirst => 'Protistanice první';
	@override String get byStyle => 'Podle Run / S&P';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$cs extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	_Translations$settings$logging$swapLoggingFieldsDescription$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => 'Vždy se zobrazují nejprve naše pole';
	@override String get theirsFirst => 'Vždy se zobrazují nejprve pole protistanice';
	@override String get byStyle => 'Při provozu S&P se zobrazují nejprve pole protistanice';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$cs extends Translations$settings$logging$trackOpStyle$en {
	_Translations$settings$logging$trackOpStyle$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sledovat styl provozu Run / S&P';
	@override String get never => 'Nikdy';
	@override String get keyer => 'Při použití klíčovače';
	@override String get always => 'Vždy';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$cs extends Translations$settings$logging$trackOpStyleDescription$en {
	_Translations$settings$logging$trackOpStyleDescription$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get never => 'Nesleduje se, zda jedete Run, nebo S&P';
	@override String get keyer => 'Sleduje se, jakmile v operaci odvysíláte zprávu klíčovačem nebo sami zvolíte Run či S&P';
	@override String get always => 'Sleduje se, zda jedete Run, nebo S&P, a zaznamenává se to u každého spojení';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$cs extends Translations$settings$logging$alwaysShowStyle$en {
	_Translations$settings$logging$alwaysShowStyle$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vždy zobrazovat indikátor Run/S&P';
	@override String get descriptionOn => 'Zobrazuje se při Run i S&P';
	@override String get descriptionOff => 'Zobrazuje se jen při Run';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$cs extends Translations$settings$logging$autoAdvanceFields$en {
	_Translations$settings$logging$autoAdvanceFields$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Automatický přechod mezi poli';
	@override String get description => 'Po zadání úplné hodnoty přejít automaticky dál, jen u některých polí (označených *)';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$cs extends Translations$settings$logging$defaultReport$en {
	_Translations$settings$logging$defaultReport$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Výchozí report — fónie';
	@override String get description => 'Použije se, když u SSB, FM nebo AM zůstane Odesláno nebo Přijato prázdné';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$cs extends Translations$settings$logging$defaultReportCW$en {
	_Translations$settings$logging$defaultReportCW$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Výchozí report — CW a data';
	@override String get description => 'Použije se, když u CW, RTTY a dalších datových módů zůstane Odesláno nebo Přijato prázdné';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$cs extends Translations$settings$logging$defaultReportFT8$en {
	_Translations$settings$logging$defaultReportFT8$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Výchozí report — FT8 a módy pro slabé signály';
	@override String get description => 'Použije se, když u FT8, FT4, JS8, Q65 a módů JT zůstane Odesláno nebo Přijato prázdné';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$cs extends Translations$settings$logging$numbersRow$en {
	_Translations$settings$logging$numbersRow$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Řada čísel';
	@override String get description => 'Při logování zobrazovat nad klávesnicí řadu číselných kláves';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$cs extends Translations$settings$logging$numbersRowExtra$en {
	_Translations$settings$logging$numbersRowExtra$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Klávesa lomítka a tečky';
	@override String get description => 'Přidá kontextovou klávesu: „/“ pro značky, „.“ pro čísla';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$cs extends Translations$settings$logging$numbersRowVibrate$en {
	_Translations$settings$logging$numbersRowVibrate$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vibrovat při stisku klávesy';
	@override String get description => 'Hmatová odezva při klepnutí na číselnou klávesu';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$cs extends Translations$settings$catServer$protocolOpts$en {
	_Translations$settings$catServer$protocolOpts$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get off => 'Vypnuto';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$cs extends Translations$settings$cluster$errors$en {
	_Translations$settings$cluster$errors$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'chybí volací značka operátora pro přihlášení';
	@override String get connectFailed => 'uzel je nedostupný';
	@override String get needsPassword => 'uzel vyžaduje heslo a žádné není uloženo';
	@override String get loginFailed => 'uzel přihlášení nepřijal';
	@override String get disconnected => 'uzel ukončil připojení';
	@override String get timeout => 'uzel neodpověděl';
	@override String get off => 'Připojovat se ke clusteru je vypnuto';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$cs extends Translations$settings$radio$units$en {
	_Translations$settings$radio$units$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$cs extends Translations$settings$radio$pttKey$en {
	_Translations$settings$radio$pttKey$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ovládat PTT klávesnicí';
	@override late final _Translations$settings$radio$pttKey$modes$cs modes = _Translations$settings$radio$pttKey$modes$cs._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$cs descriptions = _Translations$settings$radio$pttKey$descriptions$cs._(_root);
	@override String get key => 'Klávesa PTT';
	@override String get pill => 'TX';
	@override String get transmitting => 'Vysílání';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$cs extends Translations$settings$radio$smartVfoSnap$en {
	_Translations$settings$radio$smartVfoSnap$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Chytré zaokrouhlení VFO';
	@override String get descriptionOn => 'Když přestanete otáčet ladicím knoflíkem, frekvence se zaokrouhluje na rozumný krok. Jen ve fónických módech.';
	@override String get descriptionOff => 'Frekvence zůstává přesně tam, kam jste naladili.';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$cs extends Translations$settings$radio$snapDebounce$en {
	_Translations$settings$radio$snapDebounce$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Chytré zaokrouhlení: prodleva ustálení';
	@override String get description => 'Jak dlouho musí ladicí knoflík stát, než se frekvence zaokrouhlí. Kratší prodleva působí okamžitě, delší nechává prostor pro pomalý pohyb.';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$cs extends Translations$settings$radio$snapLongMove$en {
	_Translations$settings$radio$snapLongMove$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Chytré zaokrouhlení: dlouhý posun';
	@override String get description => 'Při posunu alespoň o tolik se frekvence zaokrouhlí na celé kHz, ať jste skončili jakkoli pomalu.';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$cs extends Translations$settings$radio$snapMinMove$en {
	_Translations$settings$radio$snapMinMove$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Chytré zaokrouhlení: nejmenší posun';
	@override String get description => 'Při posunu o méně se frekvence nezaokrouhlí, takže jemné ladění zůstane beze změny.';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$cs extends Translations$settings$radio$snapMinSpeed$en {
	_Translations$settings$radio$snapMinSpeed$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Chytré zaokrouhlení: nejpomalejší posun';
	@override String get description => 'Při pomalejším otáčení ladicím knoflíkem se frekvence nezaokrouhlí, pokud nešlo o dlouhý posun.';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$cs extends Translations$settings$radio$enterSends$en {
	_Translations$settings$radio$enterSends$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESM vyp.';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Enter odesílá zprávy';
	@override String get off => 'Vypnuto';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Enter odesílá zprávy: ${state}. Klepněte pro změnu.';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$cs extends Translations$settings$radio$keyerSpeed$en {
	_Translations$settings$radio$keyerSpeed$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rychlost klíčovače';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$cs extends Translations$settings$radio$cwMessages$en {
	_Translations$settings$radio$cwMessages$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zprávy CW klíčovače';
	@override String get notSupported => 'Aktuální rádio nepodporuje klíčování CW';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'Zpráva ${n}';
	@override String get labelField => 'Popisek';
	@override String labelKey({required Object n}) => 'Popisek F${n}';
	@override String get details => 'Podrobnosti';
	@override String get empty => '(prázdná)';
	@override String get sets => 'Sada zpráv';
	@override String get setDefault => 'Výchozí';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'Zprávy ESM';
	@override String get setSaved => 'Moje zprávy';
	@override String get setsTitle => 'Sady CW zpráv';
	@override String get manageSets => 'Spravovat sady CW…';
	@override String get fileLabel => 'Sada CW zpráv Ham2K';
	@override String get fileStem => 'CW zprávy';
	@override String get repeat => 'Opakovat zprávu 1';
	@override String get repeatShort => 'Opakovat M1';
	@override String get cooldown => 'Prodleva před opakováním';
	@override String cooldownSeconds({required Object n}) => '${n} s';
	@override String get repeatWait => 'Opakování';
	@override String get keyboard => 'Pište a odesílejte';
	@override String get keyboardField => 'Pište a odesílejte';
	@override String get help => 'Nápověda';
	@override String get helpTitle => 'Psaní CW zpráv';
	@override String get helpIntro => 'Zprávy mohou používat šablony s těmito hodnotami:';
	@override String get helpOpCall => 'Vaše volací značka';
	@override String get helpQsoCall => 'Volací značka protistanice — v zásobníku // značka, která bude zalogována';
	@override String get helpQsoFullCall => 'Volací značka protistanice, pokud je platná; prázdné u částečné značky';
	@override String get helpQsoPartial => 'Částečná značka; prázdné, pokud je zadána úplná platná značka';
	@override String get helpQsoNextCall => 'V zásobníku // značka, která bude vybrána k zalogování jako další, pokud je úplná a platná';
	@override String get helpQsoNextPartial => 'V zásobníku // další částečná značka po zalogování aktuálního spojení';
	@override String get helpQsoName => 'Křestní jméno protistanice, jak bylo zadáno, jinak z vyhledávání';
	@override String get helpQsoState => 'Stát protistanice, jak byl zadán, jinak z vyhledávání';
	@override String get helpKeyerMsg => 'Zpráva 1 tak, jak by byla odeslána, uvnitř jiné zprávy. Platí pro zprávy 1 až 8';
	@override String get helpQsoRst => 'Report, který odesíláte';
	@override String get helpQsoSerial => 'Vaše pořadové číslo v závodě, kde se odesílá';
	@override String get helpPad => 'Doplní nulami na daný počet číslic: 7 se odešle jako 007';
	@override String get helpCut => 'Zkrácené číslice, T místo 0 a N místo 9: 599 se odešle jako 5NN';
	@override String get helpCutDigits => 'Určí číslice ke zkrácení, v uvozovkách — 0 je T, 1 je A, 5 je E, 9 je N';
	@override String get helpFullExample => 'Úplný příklad:';
	@override String get helpExample => 'Odešle W1AW 5NN TT7';
	@override String get helpEsmIntro => 'Když je zapnuto Enter odesílá zprávy, klávesa Enter odesílá zprávy podle jejich funkční klávesy, stejně jako v N1MM. Sada Zprávy ESM začíná těmito:';
	@override String get helpEsmCq => 'V režimu Run volá Enter s prázdným polem značky výzvu CQ';
	@override String get helpEsmExchange => 'Vaše výměna: v režimu Run po značce protistanice, v S&P po její odpovědi';
	@override String get helpEsmThanks => 'Poděkování po zalogování spojení: qso je zalogované spojení, next to následující';
	@override String get helpEsmMyCall => 'V S&P vaše značka pro stanici, které odpovídáte';
	@override String get helpEsmHisCall => 'V režimu Run značka protistanice před vaší výměnou';
	@override String get helpEsmAgain => 'Žádá o opakování, když se z výměny protistanice nepodařilo nic přijmout';
	@override String get helpEsmStackThanks => 'Doporučená F3 pro zásobníky //: poděkuje, pak zavolá další stanici v zásobníku a odešle vaši výměnu, nebo se zeptá na částečnou značku (TU KR?); když už nic nezbývá, jen TU';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$cs extends Translations$settings$radio$keyerControl$en {
	_Translations$settings$radio$keyerControl$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get label => 'Klíčovač';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'Hlas';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$cs extends Translations$settings$radio$voiceMessages$en {
	_Translations$settings$radio$voiceMessages$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zprávy hlasového klíčovače';
	@override String get notSupported => 'Aktuální rádio nepodporuje hlasové zprávy';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'Zpráva ${n}';
	@override String messageTitle({required Object n}) => 'Hlasová paměť ${n}';
	@override String get labelField => 'Popisek';
	@override String labelKey({required Object n}) => 'Popisek hlasové paměti ${n}';
	@override String durationSeconds({required Object n}) => '${n} s';
	@override String get emptyOnRadio => 'Prázdná';
	@override String get notMeasured => 'Neznámá délka';
	@override String get recordButton => 'Nahrát';
	@override String get stopButton => 'Stop';
	@override String get repeat => 'Opakovat zprávu 1';
	@override String recordHelpTitle({required Object model}) => 'Poznámky k rádiu ${model}:';
	@override String namedOnDevice({required Object device}) => 'Tyto paměti jsou v rádiu zařízení ${device}. Jejich názvy a délky patří tomuto zařízení.';
	@override String get namedOnRadio => 'Uloženo v rádiu, kde to vidí i jeho ostatní klienti.';
	@override String get recordHelpYaesuDvs => 'Počkejte na indikátor [REC] na rádiu, pak podržte tlačítko PTT a nahrajte zprávu. Ukončete ji stisknutím tlačítka STOP zde v aplikaci ještě před uvolněním PTT, abyste se vyhnuli nechtěnému cvaknutí.';
	@override String get recordHelpFt891 => 'Počkejte, až indikátor [REC] alespoň čtyřikrát blikne, pak podržte tlačítko PTT a nahrajte zprávu. Ukončete ji stisknutím tlačítka STOP zde v aplikaci ještě před uvolněním PTT, abyste se vyhnuli nechtěnému cvaknutí.';
	@override String get recordHelpK3 => 'Nastavte zisk MIC tak, aby ALC ve špičkách hlasu ukazovalo 5 dílků. Krátce stiskněte REC (nikdy PTT), pak M1–M4, mluvte a dalším stiskem REC nahrávání ukončete. Podržením REC přepnete mezi dvěma bankami rádia.';
	@override String get pill => 'Hlas';
	@override String play({required Object n}) => 'Přehrát paměť ${n}';
	@override String get stop => 'Stop';
	@override String record({required Object n}) => 'Nahrát paměť ${n}';
	@override String get stopRecording => 'Zastavit nahrávání';
	@override String get playing => 'Přehrávání…';
	@override String get recording => 'Nahrávání…';
	@override String recordingMemory({required Object label}) => 'Nahrává se ${label}';
	@override String get doubtful => 'Přehrálo to rádio? Hned hlásilo, že je nečinné.';
	@override String get recordOnRadio => 'Paměti musíte nahrát přímo na rádiu.';
	@override String get sets => 'Sada zpráv';
	@override String get soundFilesSet => 'Zvukové soubory v tomto počítači';
	@override String get openFileButton => 'Otevřít soubor';
	@override String deleteSetConfirm({required Object name}) => 'Smazat sadu ${name} a její nahrávky? Tuto akci nelze vrátit zpět.';
	@override String get setsTitle => 'Sady hlasových zpráv';
	@override String get manageSets => 'Spravovat hlasové sady…';
	@override String get fileLabel => 'Sada hlasových zpráv Ham2K';
	@override String get fileStem => 'Hlasové zprávy';
	@override String get output => 'Odesílat zvuk do';
	@override String outputFor({required Object radio}) => 'Odesílat zvuk pro rádio ${radio} do';
	@override String get input => 'Nahrávat z';
	@override String get outputRadio => 'Odesílat do rádia po síti';
	@override String get inputDefault => 'Výchozí zařízení systému';
	@override String get pickDevice => 'Vyberte zvukové zařízení';
	@override String deviceMissing({required Object name}) => '${name} (nepřipojeno)';
	@override String get lead => 'Prodleva po zaklíčování';
	@override String get tail => 'Prodleva před odklíčováním';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => 'Poslechnout';
	@override String get notRecorded => 'Nenahráno';
	@override String get unplayable => 'Tento soubor nelze přehrát';
	@override String get problemNoOutput => 'Před přehráním zprávy vyberte zvukové zařízení, které vede do rádia.';
	@override String get problemOutputMissing => 'Zvukové zařízení, které vede do rádia, není připojeno.';
	@override String get problemInputMissing => 'Nahrávací zařízení není připojeno.';
	@override String get problemDeviceFailed => 'Zvukové zařízení se nepodařilo otevřít.';
	@override String get problemNotRecorded => 'Tato zpráva zatím nemá nahrávku.';
	@override String get problemRecordingSilent => 'Nahrávací zařízení nezachytilo žádný zvuk, zpráva proto zůstala beze změny. Zkontrolujte vstup a to, že aplikace smí používat mikrofon.';
	@override String get problemRadioAudioUnavailable => 'Rádio teď zvuk z aplikace nepřijímá. Je k tomu potřeba síťové připojení k rádiu.';
	@override String get problemSourceRefused => 'Rádio nepřepnulo vysílaný zvuk na aplikaci, zpráva se proto zastavila. Nastavte rádio tak, aby vysílalo zvuk z aplikace.';
	@override String get problemCannotKey => 'Toto rádio nelze klíčovat přes CAT, počítač do něj tedy nemůže přehrávat zprávy.';
	@override String get problemUnplayable => 'Soubor této zprávy není zvukový soubor, který aplikace umí přehrát. Použijte soubor WAV, FLAC nebo MP3, nebo zprávu nahrajte znovu.';
	@override String get problemRecordingFailed => 'Nahrávání bylo předčasně ukončeno, zpráva proto zůstala beze změny. Zkontrolujte, že je nahrávací zařízení stále připojeno a že je na disku místo.';
	@override String get problemFileFailed => 'Nahrávku se nepodařilo uložit na místo zprávy, zpráva proto zůstala beze změny.';
	@override String problemWordsMissing({required Object words}) => 'Tato zpráva potřebuje slova, která jste nenahráli: ${words}.';
	@override String problemTemplateFailed({required Object error}) => 'Šablona této zprávy má problém: ${error}';
	@override String get problemNoOperation => 'Zprávy říkané vašimi slovy se přehrávají v operaci nebo v Lovu, kde je spojení, pro které se mají říct.';
	@override String get problemNothingSaid => 'Tato zpráva pro toto spojení nic neříká.';
	@override String get templateField => 'Říct mými slovy';
	@override String get templateHelp => 'Nechte prázdné, aby se přehrála nahrávka. Jinak se zpráva řekne slovy, která jste nahráli, doplněnými pro každé spojení podle těchto hodnot:';
	@override String get help => 'Nápověda';
	@override String get helpTitle => 'Zprávy říkané vašimi slovy';
	@override String get helpFullExample => 'Celá zpráva:';
	@override String get helpExample => 'Značka protistanice, její report a vaše nahrávka „QSL?“';
	@override String get playOnRadio => 'Přehrát na rádiu';
	@override String get templateHelpCall => 'Volací značka protistanice';
	@override String get templateHelpReport => 'Report, který protistanici dáváte';
	@override String get templateHelpMessage => 'Nahrávka zprávy 2, přehraná tak, jak byla nahrána';
	@override String get voiced => 'Řečeno vašimi slovy';
	@override String willSay({required Object words}) => 'Řekne: ${words}';
	@override String willSayMissing({required Object words}) => 'Zatím nenahráno: ${words}';
	@override String get previewNoOperation => 'Otevřete operaci a uvidíte, co zpráva řekne.';
	@override String get wordsDescription => 'Použijte vlastní hlas pro značky, čísla a další.';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$cs extends Translations$settings$radio$voiceWords$en {
	_Translations$settings$radio$voiceWords$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nahrávky slov';
	@override String get callField => 'Slova pro operátora';
	@override String get intro => 'Každé slovo nebo číslo nahrajte třikrát rychle za sebou, tak jak ho říkáte ve volací značce. Delší fráze se nahrávají jen jednou. Pořiďte další nahrávku, nejvýše pět, a zprávy je budou střídat, takže nikdy nezazní dvakrát stejně.';
	@override String get recordAnother => 'Nahrát další';
	@override String reading({required Object n}) => 'Nahrávka ${n}';
	@override String takeOpening({required Object n}) => 'První opakování ${n}';
	@override String takeMiddle({required Object n}) => 'Prostřední opakování ${n}';
	@override String takeClosing({required Object n}) => 'Poslední opakování ${n}';
	@override String get deleteReading => 'Smazat nahrávku';
	@override String deleteReadingTitle({required Object word}) => 'Smazat tuto nahrávku „${word}“?';
	@override String get recordAll => 'Nahrát vše';
	@override String get deleteAll => 'Smazat vše';
	@override String deleteAllTitle({required Object call}) => 'Smazat všechny nahrávky pro ${call}?';
	@override String get recordAllIntro => 'Každou položku přečtěte tak, jak byste ji řekli v éteru, a pak nahrávání zastavte. Každé slovo, které jste řekli, se přehraje samostatně: přijměte ho a pokračujte dalším, nebo ho nahrajte znovu.';
	@override String recordAllSet({required Object n, required Object missing, required Object total}) => 'Sada ${n}: zbývá nahrát ${missing} z ${total}';
	@override String get recordAllDone => 'Každé slovo má od každého opakování všech pět nahrávek.';
	@override String get reRecord => 'Nahrát znovu (Backspace)';
	@override String get acceptNext => 'Další (mezerník)';
	@override String get recordSpace => 'Nahrát (mezerník)';
	@override String get stopSpace => 'Stop (mezerník)';
	@override String get skip => 'Přeskočit';
	@override String get splitWordCount => 'Nepodařilo se v ní najít všechna slova. Přečtěte ji znovu, trochu zřetelněji.';
	@override String recordingOne({required Object word}) => 'Řekněte „${word} ${word} ${word}“ a pak stiskněte Stop.';
	@override String recordingOnce({required Object words}) => 'Řekněte „${words}“ a pak stiskněte Stop.';
	@override String get notRecorded => 'Nenahráno';
	@override String get addPhrase => 'Přidat frázi';
	@override String get phraseField => 'Fráze tak, jak ji píšete ve zprávě';
	@override String get deletePhrase => 'Smazat frázi';
	@override String get tryField => 'Zkuste říct';
	@override String get pauseLetters => 'Pauza mezi písmeny';
	@override String get pauseWords => 'Pauza mezi slovy';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => 'Rychlost';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => 'Pokročilá nastavení';
	@override String get splitSilent => 'V nahrávce není nic slyšet.';
	@override String get splitNotThreeTakes => 'Nepodařilo se najít tři opakování. Řekněte slovo třikrát rychle za sebou a zkuste to znovu.';
	@override String get splitLineCount => 'V nahrávce se nepodařilo najít všechna slova. Každé přečtěte třikrát, s nádechem mezi slovy.';
	@override String get splitLinesTooClose => 'Slova se nepodařilo od sebe rozeznat. Nechte mezi slovy delší nádech.';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$cs extends Translations$settings$radio$avoidZeroBeat$en {
	_Translations$settings$radio$avoidZeroBeat$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vyhýbat se nulovému zázněji na spotech';
	@override String get descriptionOn => 'S připojeným rádiem se ladí pár Hz vedle CW spotu, aby všichni, kdo na něj odpovídají, nevolali na stejném tónu.';
	@override String get descriptionOff => 'Ladí se přesně na frekvenci spotu.';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$cs extends Translations$settings$radio$zeroBeatRange$en {
	_Translations$settings$radio$zeroBeatRange$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nulový zázněj: rozsah odladění';
	@override String get description => 'Jak daleko od frekvence spotu se naladit, na kteroukoli stranu. Odladění není nikdy blízko nuly — to by byl zase nulový zázněj.';
}

// Path: settings.map.style
class _Translations$settings$map$style$cs extends Translations$settings$map$style$en {
	_Translations$settings$map$style$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Styl mapy';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$cs extends Translations$settings$map$showCallsigns$en {
	_Translations$settings$map$showCallsigns$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zobrazit značky';
	@override String get description => 'Každé spojení je štítek se značkou v barvě svého pásma';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$cs extends Translations$settings$map$showGrayline$en {
	_Translations$settings$map$showGrayline$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zobrazit šedou linii';
	@override String get description => 'Stínuje noční stranu Země, soumrak jako plynulý přechod';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$cs extends Translations$settings$map$movement$en {
	_Translations$settings$map$movement$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pohyby mapy';
	@override String get zoomLine => 'Přiblížit na linii aktuálního QSO';
	@override String get zoomLocation => 'Přiblížit na polohu aktuálního QSO';
	@override String get centerLine => 'Vystředit na linii aktuálního QSO';
	@override String get centerLocation => 'Vystředit na polohu aktuálního QSO';
	@override String get none => 'Neměnit zobrazení mapy';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$cs extends Translations$settings$map$framing$en {
	_Translations$settings$map$framing$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Výřez mapy';
	@override String get allQsos => 'Výřez na všechna QSO';
	@override String get country => 'Výřez na naši zemi';
	@override String get continent => 'Výřez na náš kontinent';
	@override String get world => 'Výřez na celý svět';
	@override String get none => 'Neměnit zobrazení mapy';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$cs extends Translations$settings$map$styleOpts$en {
	_Translations$settings$map$styleOpts$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get automatic => 'Automatický';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$cs extends Translations$settings$privacy$shareAppData$en {
	_Translations$settings$privacy$shareAppData$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sdílet údaje o používání aplikace';
	@override String get descriptionOn => 'Pomáháte nám vylepšovat aplikaci sdílením údajů o používání, konfiguraci, pádech a výkonu';
	@override String get descriptionOff => 'Údaje o používání aplikace zůstávají soukromé.\nTým Ham2K nebude moci detekovat pády ani jiné problémy.';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$cs extends Translations$settings$privacy$shareOpData$en {
	_Translations$settings$privacy$shareOpData$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sdílet údaje o operaci';
	@override String get descriptionOn => 'Některé údaje o operaci se sdílejí veřejně a s ostatními uživateli';
	@override String get descriptionOff => 'Údaje o operaci zůstávají soukromé';
}

// Path: settings.station.models
class _Translations$settings$station$models$cs extends Translations$settings$station$models$en {
	_Translations$settings$station$models$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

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
	@override String get yaesuGeneric => 'Yaesu - obecné';
	@override String get icomGeneric => 'Icom - obecné';
	@override String get kenwoodGeneric => 'Kenwood - obecné';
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
	@override String get elecraftGeneric => 'Elecraft - obecné';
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
	@override String get rigctld => 'Rádio ovládané přes rigctld';
	@override String get rigctldNodeName => 'Moje rádio (přes rigctld)';
	@override String get flrig => 'Rádio ovládané přes flrig';
	@override String get flrigNodeName => 'Moje rádio (přes flrig)';
	@override String get hrd => 'Rádio ovládané přes Ham Radio Deluxe®';
	@override String get hrdNodeName => 'Moje rádio (přes HRD)';
	@override String get n3fjp => 'Rádio ovládané přes N3FJP';
	@override String get n3fjpNodeName => 'Moje rádio (přes N3FJP)';
	@override String get commander => 'Rádio ovládané přes DXLab Commander';
	@override String get commanderNodeName => 'Moje rádio (přes Commander)';
	@override String get antenna => 'Anténa';
	@override String get key => 'CW klíč';
	@override String get midiController => 'MIDI kontrolér';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'Přijímač GPS';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'Simulované rádio';
	@override String get placeholderRadioNodeName => 'Simulované rádio';
	@override String get simulatedRotator => 'Simulovaný rotátor';
	@override String get simulatedSwitch => 'Simulovaný anténní přepínač';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Koaxiální přepínač Sierra Radio CX-1';
	@override String get gs232a => 'Rozhraní rotátoru Yaesu GS-232A';
	@override String get pstRotator => 'PstRotator (ovládání přes UDP)';
	@override String get buddihex => 'Stožárový rotátor BuddiHex (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Server Green Heron Everyware';
	@override String get everywareRotor => 'Rotátor Green Heron Everyware';
	@override String get everywareSwitch => 'Přepínač Green Heron Everyware';
	@override String get everywareDirectional => 'Směrový přepínač Green Heron Everyware';
	@override String get otrsp => 'Přepínač SO2R (OTRSP)';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer (libovolný přijímač)';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$cs extends Translations$settings$station$transports$en {
	_Translations$settings$station$transports$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get network => 'Síť/WiFi';
	@override String get networkListen => 'Síť/WiFi (příchozí)';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'Zabezpečená síť/WiFi';
	@override String get usbSerial => 'Sériový port USB';
	@override String get wifi => 'Síť/WiFi';
	@override String get bluetoothSerial => 'Sériový port Bluetooth';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'Sériový port přes TCP';
	@override String get placeholder => 'Zástupné připojení';
	@override String get usb => 'USB';
	@override String get everywareServer => 'Přes jeho server Everyware';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$cs extends Translations$settings$station$systemLocation$en {
	_Translations$settings$station$systemLocation$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Polohové služby Windows';
	@override String get macos => 'Polohové služby macOS';
	@override String get linux => 'Polohové služby Linuxu';
	@override String get browser => 'Poloha z prohlížeče';
	@override String get device => 'Poloha zařízení';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$cs extends Translations$settings$station$antennaTypes$en {
	_Translations$settings$station$antennaTypes$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'Dipól';
	@override String get vertical => 'Vertikál';
	@override String get yagiBeam => 'Yagi / směrovka';
	@override String get loop => 'Smyčka';
	@override String get longWire => 'Dlouhý drát / EFHW';
	@override String get otherType => 'Jiné';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$cs extends Translations$settings$station$keyTypes$en {
	_Translations$settings$station$keyTypes$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get straight => 'Ruční klíč';
	@override String get sideswiper => 'Pilka (sideswiper)';
	@override String get bug => 'Bug (mechanický poloautomat)';
	@override String get fullyAutomatic => 'Plně automatický klíčovač';
	@override String get singlePaddle => 'Jednopádlová pastička';
	@override String get dualPaddle => 'Dvoupádlová pastička';
	@override String get computerDriven => 'Klíčování počítačem';
	@override String get otherType => 'Jiné';
}

// Path: settings.station.midi
class _Translations$settings$station$midi$cs extends Translations$settings$station$midi$en {
	_Translations$settings$station$midi$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get name => 'Název';
	@override String get device => 'Zařízení';
	@override String get deviceNone => 'Vyberte zařízení';
	@override String deviceMissing({required Object name}) => '${name} (nepřipojeno)';
	@override String get statusConnected => 'Připojeno';
	@override String get statusWaiting => 'Nepřipojeno — zapojte ho nebo zapněte';
	@override String get statusNoDevice => 'Vyberte, které zařízení je tento kontrolér';
	@override String get statusUnavailable => 'MIDI není na tomto zařízení k dispozici';
	@override String statusFailed({required Object message}) => 'Nepodařilo se ho otevřít: ${message}';
	@override String get lastMessage => 'Poslední zpráva';
	@override String get lastNone => 'Pohněte ovládacím prvkem a uvidíte, co posílá';
	@override String get notMapped => 'nepřiřazeno';
	@override String shortcut({required Object command}) => 'zkratka ${command}';
	@override String get sectionRadioA => 'Rádio A';
	@override String get sectionRadioB => 'Rádio B';
	@override String get radioBNeedsSo2r => 'Ovládací prvky rádia B fungují jen při zapnutém SO2R.';
	@override String get sectionKeying => 'Zprávy';
	@override String get learn => 'Naučit';
	@override String get learning => 'Pohněte ovládacím prvkem…';
	@override String get clear => 'Vymazat';
	@override String get unmapped => '—';
	@override String get needsButton => 'Je potřeba tlačítko nebo pad — zkuste jiný prvek';
	@override String get needsEncoder => 'Je potřeba knoflík posílající CC — zkuste jiný prvek';
	@override String get needsFader => 'Je potřeba knoflík nebo jezdec — zkuste jiný prvek';
	@override String get coding => 'Kódování';
	@override late final _Translations$settings$station$midi$codings$cs codings = _Translations$settings$station$midi$codings$cs._(_root);
	@override String get step => 'Krok';
	@override String get stepCw => 'Krok pro CW';
	@override String get pttHold => 'Držet';
	@override String get pttToggle => 'Přepínat';
	@override String get pttMode => 'Režim PTT';
	@override String settingsFor({required Object target}) => 'Nastavení: ${target}';
	@override late final _Translations$settings$station$midi$control$cs control = _Translations$settings$station$midi$control$cs._(_root);
	@override late final _Translations$settings$station$midi$targets$cs targets = _Translations$settings$station$midi$targets$cs._(_root);
	@override late final _Translations$settings$station$midi$ignored$cs ignored = _Translations$settings$station$midi$ignored$cs._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$cs extends Translations$settings$station$amplifierWarnings$en {
	_Translations$settings$station$amplifierWarnings$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'Alarm zesilovače';
	@override String get noAntenna => 'Není vybrána žádná anténa';
	@override String get antennaSwr => 'Vysoké PSV antény';
	@override String get noBand => 'Žádné platné pásmo';
	@override String get powerLimit => 'Překročen limit výkonu';
	@override String get overheating => 'Přehřívání';
	@override String get tunerUnavailable => 'Tuner není k dispozici';
	@override String get tuningWithoutPower => 'Ladění bez výkonu';
	@override String get tunerBypassed => 'Tuner přemostěn';
	@override String get heldByRemote => 'Držen zapnutý na dálku';
	@override String get combinerOverheating => 'Přehřívání slučovače';
	@override String get combinerFault => 'Porucha slučovače';
	@override String get generic => 'Varování';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$cs extends Translations$settings$station$amplifierAlarms$en {
	_Translations$settings$station$amplifierAlarms$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get swr => 'PSV nad limitem';
	@override String get protection => 'Zasáhla ochrana';
	@override String get overdrive => 'Přebuzený vstup';
	@override String get overheating => 'Přehřívání';
	@override String get combinerFault => 'Porucha slučovače';
	@override String get generic => 'Výpadek';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$cs extends Translations$operation$layout$panels$weatherConditions$en {
	_Translations$operation$layout$panels$weatherConditions$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Neznámé';
	@override String get sunny => 'Slunečno';
	@override String get clear => 'Jasno';
	@override String get mainlySunny => 'Převážně slunečno';
	@override String get mainlyClear => 'Skoro jasno';
	@override String get partlyCloudy => 'Polojasno';
	@override String get cloudy => 'Zataženo';
	@override String get foggy => 'Mlha';
	@override String get rimeFog => 'Mrznoucí mlha';
	@override String get lightDrizzle => 'Slabé mrholení';
	@override String get drizzle => 'Mrholení';
	@override String get heavyDrizzle => 'Silné mrholení';
	@override String get lightFreezingDrizzle => 'Slabé mrznoucí mrholení';
	@override String get freezingDrizzle => 'Mrznoucí mrholení';
	@override String get lightRain => 'Slabý déšť';
	@override String get rain => 'Déšť';
	@override String get heavyRain => 'Silný déšť';
	@override String get lightFreezingRain => 'Slabý mrznoucí déšť';
	@override String get freezingRain => 'Mrznoucí déšť';
	@override String get lightSnow => 'Slabé sněžení';
	@override String get snow => 'Sněžení';
	@override String get heavySnow => 'Silné sněžení';
	@override String get snowGrains => 'Sněhová zrna';
	@override String get lightShowers => 'Slabé přeháňky';
	@override String get showers => 'Přeháňky';
	@override String get heavyShowers => 'Silné přeháňky';
	@override String get lightSnowShowers => 'Slabé sněhové přeháňky';
	@override String get snowShowers => 'Sněhové přeháňky';
	@override String get thunderstorm => 'Bouřka';
	@override String get lightThunderstormsWithHail => 'Slabé bouřky s krupobitím';
	@override String get thunderstormWithHail => 'Bouřka s krupobitím';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$cs extends Translations$settings$radio$pttKey$modes$en {
	_Translations$settings$radio$pttKey$modes$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get off => 'Ne';
	@override String get toggle => 'Přepínat';
	@override String get hold => 'Držet';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$cs extends Translations$settings$radio$pttKey$descriptions$en {
	_Translations$settings$radio$pttKey$descriptions$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get off => 'Klávesnice rádio neklíčuje.';
	@override String get toggle => 'Ve fónických módech klávesa PTT rádio zaklíčuje a dalším stiskem ho odklíčuje. Po minutě se odklíčuje samo.';
	@override String get hold => 'Ve fónických módech rádio vysílá, dokud držíte klávesu PTT, nejdéle minutu.';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$cs extends Translations$settings$station$midi$codings$en {
	_Translations$settings$station$midi$codings$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get relative => 'Relativní (automaticky)';
	@override String get twos => 'Relativní (dvojkový doplněk)';
	@override String get offset64 => 'Relativní (posun 64)';
	@override String get sign => 'Relativní (znaménkový bit)';
	@override String get absolute => 'Absolutní knoflík';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$cs extends Translations$settings$station$midi$control$en {
	_Translations$settings$station$midi$control$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · kan. ${channel}';
	@override String note({required Object number, required Object channel}) => 'Nota ${number} · kan. ${channel}';
	@override String pb({required Object channel}) => 'Pitch bend · kan. ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$cs extends Translations$settings$station$midi$targets$en {
	_Translations$settings$station$midi$targets$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO hrubě';
	@override String get vfoFine => 'VFO jemně';
	@override String get ptt => 'PTT';
	@override String get power => 'Výkon';
	@override String get wpm => 'Rychlost klíčovače';
	@override String get bandUp => 'Pásmo nahoru';
	@override String get bandDown => 'Pásmo dolů';
	@override String get modeNext => 'Další mód';
	@override String get passbandLow => 'Dolní hrana propustného pásma';
	@override String get passbandHigh => 'Horní hrana propustného pásma';
	@override String get afGain => 'AF zesílení';
	@override String get rfGain => 'RF zesílení';
	@override String get mute => 'Ztlumit';
	@override String message({required Object n}) => 'Zpráva ${n}';
	@override String get stop => 'Zastavit vysílání';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$cs extends Translations$settings$station$midi$ignored$en {
	_Translations$settings$station$midi$ignored$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get noRadio => 'žádné rádio';
	@override String get so2rOff => 'SO2R je vypnuté';
	@override String get dataMode => 'v digitálním módu se neladí';
	@override String get noPtt => 'toto rádio nemá PTT, které by aplikace mohla klíčovat';
	@override String get notPhone => 'PTT klíčuje jen ve fónických módech';
	@override String get keyedElsewhere => 'už zaklíčováno odjinud — ponecháno beze změny';
	@override String get unsupported => 'rádio to nehlásí';
	@override String get noMovement => 'žádný pohyb';
	@override String get muteNeedsAf => 'toto rádio se ztlumuje AF zesílením — nejdřív jednou pohněte prvkem AF zesílení';
}

/// The flat map containing all translations for locale <cs>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsCs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => 'Uložit',
			'common.ok' => 'OK',
			'common.cancel' => 'Zrušit',
			'common.delete' => 'Smazat',
			'common.create' => 'Vytvořit',
			'common.error' => 'Chyba',
			'common.close' => 'Zavřít',
			'common.done' => 'Hotovo',
			'common.revert' => 'Vrátit zpět',
			'common.callsign' => 'Volací značka',
			'common.clear' => 'Vymazat',
			'common.dismiss' => 'Zavřít',
			'common.copyDetails' => 'Kopírovat podrobnosti',
			'common.expand' => 'Rozbalit',
			'common.collapse' => 'Sbalit',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} a ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}, ${rest}',
			'onboarding.welcomeHeading' => 'Vítejte v Ham2K Power Logger!',
			'onboarding.welcomeBody' => 'Máme několik otázek, které nám pomohou aplikaci lépe přizpůsobit vašim potřebám.',
			'onboarding.skip' => 'Přeskočit',
			'onboarding.kContinue' => 'Pokračovat',
			'onboarding.back' => 'Zpět',
			'onboarding.next' => 'Další',
			'onboarding.done' => 'Hotovo',
			'onboarding.callsignTitle' => 'Jaká je vaše volací značka?',
			'onboarding.callsignBody' => 'Aby pro vás byla tato aplikace užitečná, potřebujete radioamatérskou koncesi',
			'onboarding.callsignLabel' => 'Volací značka operátora',
			'onboarding.alreadyHaveAccount' => 'Už máte účet?',
			'onboarding.foundSiblingTitle' => 'Propojit existující účet?',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'Na tomto zařízení jsme našli aplikaci ${app}. Propojte tuto aplikaci se stejným účtem a vaše volací značka i logy se přenesou.',
			'onboarding.foundPoloBody' => 'Na tomto zařízení jsme našli starší verzi Ham2K Portable Logger. Propojte tuto aplikaci se stejným účtem a vaše volací značka i logy se přenesou.',
			'onboarding.foundSiblingsBody' => 'Na tomto zařízení jsme našli další aplikace Ham2K. Propojte tuto aplikaci s účtem některé z nich a vaše volací značka i logy se přenesou.',
			'onboarding.linkWithApp' => ({required Object app}) => 'Propojit s aplikací ${app}',
			'onboarding.linkWithPolo' => 'Propojit s účtem ve starší verzi',
			'onboarding.setUpFresh' => 'Začít načisto',
			'onboarding.activitiesTitle' => 'Oblíbené aktivity',
			'onboarding.activitiesBody' => 'Zajímá vás některý z těchto oblíbených aktivačních programů?',
			'onboarding.activitiesFooter' => '(Další možnosti najdete v Nastavení)',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'Synchronizace v cloudu',
			'onboarding.syncBody' => 'Ham2K Log Filer uchovává zálohu vašich logů v cloudu a synchronizuje je mezi všemi zařízeními, na kterých používáte aplikace Ham2K.',
			'onboarding.syncPricing' => 'Je to zdarma! S placeným předplatným to ale bude rychlejší.',
			'onboarding.syncLabel' => 'Povolit synchronizaci v cloudu',
			'onboarding.syncOffWarning' => 'VAROVÁNÍ: zvyšuje to riziko ztráty dat operací, například při selhání nebo ztrátě zařízení.',
			'onboarding.notNow' => 'Teď ne',
			'onboarding.consentTitle' => 'Data a soukromí',
			'onboarding.consentUsageBody' => 'Abychom mohli aplikaci vylepšovat, rádi bychom sbírali údaje o výkonu, pádech a používání aplikace.',
			'onboarding.consentUsageLabel' => 'Sdílet údaje o používání aplikace',
			'onboarding.consentOperationBody' => 'Některé funkce mohou sdílet údaje o vašich operacích s ostatními uživateli. Kdykoli to můžete vypnout.',
			'onboarding.consentOperationLabel' => 'Sdílet údaje o operacích',
			'onboarding.finishingSetupTitle' => 'Dokončování nastavení…',
			'onboarding.finishingSetup' => 'Stahování referenčních dat…',
			'startScreen.credits' => 'od KI2D a přátel',
			'testerOverlay.tape' => 'POZOR: VE VÝSTAVBĚ',
			'testerOverlay.warningTitle' => 'Na této aplikaci se stále pracuje',
			'testerOverlay.warningBody' => 'Většina funkcí má nerovný povrch a všude hrozí zakopnutí. Kontrolujte prosím pravidelně aktualizace.',
			'testerOverlay.whatsNew' => ({required Object build}) => 'Co je nového v buildu ${build}',
			'testerOverlay.thanks' => 'Děkujeme, že riskujete svůj log, abyste nám pomohli tuto aplikaci vylepšit!',
			'extensionsPanel.categoryActivity' => 'Aktivity',
			'extensionsPanel.categoryAward' => 'Diplomy',
			'extensionsPanel.categoryContest' => 'Závody',
			'extensionsPanel.categoryLookup' => 'Vyhledávání volacích značek',
			'extensionsPanel.categorySpots' => 'Zdroje spotů',
			'extensionsPanel.categoryDashboard' => 'Panely přehledu',
			'extensionsPanel.categoryIntegration' => 'Integrace',
			'extensionsPanel.categoryOther' => 'Ostatní rozšíření',
			'extensionsPanel.searchHint' => 'Hledat rozšíření',
			'extensionsPanel.applying' => 'Aktivace změn rozšíření, chvíli to potrvá…',
			'extensionsPanel.noMatches' => 'Žádné rozšíření neodpovídá vašemu hledání',
			'extensionsPanel.installFromFile' => 'Nainstalovat ze souboru…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'Verze ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => 'Snímek obrazovky ${n} z ${count}',
			'extensionsPanel.aboutSection' => 'O tomto rozšíření',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => 'Předchozí snímek obrazovky',
			'extensionsPanel.nextScreenshot' => 'Další snímek obrazovky',
			'extensionsPanel.screenshotUnavailable' => 'Snímek obrazovky není k dispozici',
			'extensionsPanel.canReach' => 'Toto rozšíření může kontaktovat',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}, přes trvalé připojení',
			'extensionsPanel.canHoldLocalConnection' => 'Zařízení ve vaší místní síti, přes trvalé připojení',
			'extensionsPanel.canHearProgram' => ({required Object program}) => 'Program ${program} ve vaší místní síti, aby naslouchalo tomu, co odesílá',
			'extensionsPanel.canSendProgram' => ({required Object program}) => 'Program ${program} ve vaší místní síti, aby mu posílalo zprávy',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => 'Program ${program} ve vaší místní síti, aby naslouchalo tomu, co odesílá, a posílalo mu zprávy',
			'extensionsPanel.canUseLocation' => 'Vaši polohu',
			'extensionsPanel.canReadRadio' => 'Vaše rádio, anténní přepínače a rotátory, aby četlo jejich nastavení',
			'extensionsPanel.canControlRadio' => 'Vaše rádio, anténní přepínače a rotátory, aby je ovládalo a vysílalo — ladění, výkon, CW, hlasové paměti, PTT, antény a natočení',
			'extensionsPanel.canCommandRadioRaw' => 'Vaše rádio, aby mu posílalo libovolné příkazy v jeho vlastním protokolu — včetně těch, které vysílají nebo mění jeho nastavení',
			'extensionsPanel.canReadCluster' => 'DX cluster, pod vaším přihlášením, aby četlo, co odesílá',
			'extensionsPanel.canSpotCluster' => 'DX cluster, pod vaším přihlášením, aby posílalo spoty vaším jménem',
			'extensionsPanel.canCommandCluster' => 'DX cluster, pod vaším přihlášením, aby mu vaším jménem posílalo libovolné příkazy',
			'extensionsPanel.canSetUserAgent' => 'Představovat se serverům pod vlastním jménem',
			'extensionsPanel.canChangeSettings' => 'Vaše nastavení, aby mohlo kterékoli z nich měnit, svými příkazy i samo od sebe; svými příkazy také režim vývojáře a experimenty',
			'extensionsPanel.canControlLayouts' => 'Vaše rozložení, aby mezi nimi přepínalo, přenášelo panel do popředí a přidávalo vlastní rozložení',
			'extensionsPanel.canControlTheme' => 'Barvy aplikace, aby je po dobu svého běhu měnilo namísto vašich v zobrazení, rozložení nebo panelu',
			'extensionsPanel.canDownloadAnyUrl' => 'Datové soubory z libovolné webové adresy, například z té, kterou mu zadáte',
			'extensionsPanel.canChangeDraft' => 'Spojení, které právě logujete, aby při psaní měnilo kterékoli jeho pole, včetně značky',
			'extensionsPanel.canCapture' => 'Vaše zachycená QSO, aby přidávalo spojení zalogovaná jinými programy, která se zařadí do operace, jež je přijímá, a měnilo je nebo mazalo stejně jako tyto programy',
			'extensionsPanel.noCapabilities' => 'Nepožaduje nic mimo aplikaci.',
			'extensionsPanel.sandboxNote' => 'Rozšíření běží v izolovaném prostředí: bez přístupu k vašim souborům a bez přístupu k síti nad rámec toho, co je zde uvedeno.',
			'extensionsPanel.installAction' => 'Nainstalovat',
			'extensionsPanel.updateAction' => 'Aktualizovat',
			'extensionsPanel.installFailed' => 'Toto rozšíření se nepodařilo nainstalovat',
			'extensionsPanel.uninstallAction' => 'Odstranit',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => 'Odstranit rozšíření ${name}?',
			'extensionsPanel.uninstallBody' => 'Toto rozšíření a jeho nastavení budou odstraněna. Vaše logy zůstanou nedotčené.',
			'extensionsPanel.installedMessage' => ({required Object name}) => 'Rozšíření ${name} nainstalováno',
			'extensionsPanel.installDownloading' => 'Stahování…',
			'extensionsPanel.installWaiting' => 'Čekání na instalaci…',
			'extensionsPanel.installInstalling' => 'Instalace…',
			'extensionsPanel.installAwaitingApproval' => 'Čekání na vaše schválení…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => 'Rozšíření ${name} se už instaluje.',
			'extensionsPanel.updatedTo' => ({required Object version}) => 'Aktualizováno na verzi ${version}',
			'extensionsPanel.installIncomplete' => ({required Object name}) => 'Instalace rozšíření ${name} nebyla dokončena. Možná ho bude potřeba nainstalovat znovu.',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => 'Nepodařilo se odstranit rozšíření ${name}',
			'extensionsPanel.installedFrom' => ({required Object source}) => 'Zdroj stažení: ${source}',
			'extensionsPanel.secretsTitle' => ({required Object name}) => 'Uložené přihlašovací údaje rozšíření ${name}',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => 'Instalujete rozšíření ${name} (zdroj: ${source}), ale verze, kterou máte, má jiný zdroj: ${installedSource}. Chcete mu dát přístup k přihlašovacím údajům a heslům, které jste pro tuto verzi uložili?',
			'extensionsPanel.secretsAllow' => 'Povolit',
			'extensionsPanel.secretsRemove' => 'Odstranit je',
			'extensionsPanel.sourceHam2k' => 'katalog Ham2K',
			'extensionsPanel.sourceFile' => 'soubor',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => 'Uložené přihlašovací údaje rozšíření ${name} se nepodařilo všechny odstranit, proto nebylo nainstalováno. Verze, kterou máte, zůstává beze změny.',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => 'Uložené přihlašovací údaje se nepodařilo všechny zkopírovat do rozšíření ${name}, proto nebylo nainstalováno. Rozšíření, které nahrazuje, zůstává beze změny.',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'Nepodařilo se zjistit, odkud nainstalované rozšíření ${name} pochází, proto nebylo aktualizováno.',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => 'Zdroj ${source} vrátil pro toto rozšíření stav ${status}.',
			'extensionsPanel.downloadTooLarge' => 'Stahovaný soubor je příliš velký na to, aby šlo o rozšíření.',
			'extensionsPanel.downloadNotSecure' => 'Stahování bylo přesměrováno na nezabezpečenou adresu.',
			'extensionsPanel.catalogLoading' => 'Načítání katalogu…',
			'extensionsPanel.catalogUnreachable' => 'Katalog je nedostupný',
			'extensionsPanel.builtIn' => 'Vestavěné',
			'extensionsPanel.updateAvailableBadge' => 'Aktualizace k dispozici',
			'extensionsPanel.updatesAvailableTitle' => 'Aktualizace rozšíření',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => 'Pro rozšíření ${name} je k dispozici aktualizace.',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} a další (${count}) je třeba aktualizovat.',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} je třeba aktualizovat.',
			'extensionsPanel.pendingUpdatesSection' => 'Čekající aktualizace',
			'extensionsPanel.updateAllAction' => 'Aktualizovat vše',
			'extensionsPanel.updatesUnderWay' => 'Tyto aktualizace už probíhají.',
			'extensionsPanel.updatesNothingLeft' => 'Vaše rozšíření jsou aktuální.',
			'extensionsPanel.updatesNoticeAction' => 'Další informace',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Aktualizovat ${count} rozšíření?', few: 'Aktualizovat ${count} rozšíření?', other: 'Aktualizovat ${count} rozšíření?', ), 
			'extensionsPanel.upgradeDoneTitle' => 'Vaše rozšíření jsou připravena',
			'extensionsPanel.upgradeDoneBody' => 'Nyní pocházejí z katalogu rozšíření Ham2K, takže je lze aktualizovat bez čekání na novou verzi aplikace.',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'Nepřevedeno: ${names}.',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => 'Nešlo spustit: ${names}.',
			'extensionsPanel.upgradeDoneRefusedHint' => 'Jsou stále nainstalována a označena v Nastavení › Rozšíření — když je tam aktualizujete, začnou zase fungovat.',
			'extensionsPanel.upgradeDoneUnservedHint' => 'Katalog za ně nemá přímou náhradu, podívejte se v něm tedy po rozšířeních, která pokryjí to, co jste používali.',
			'extensionsPanel.retiredQp' => 'QSO Party',
			'extensionsPanel.retiredStateparks' => 'Akce ve státních parcích',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => 'Počet vašich rozšíření, která ještě nedorazila: ${count}. Stáhnou se, až bude katalog rozšíření příště dostupný.',
			'extensionsPanel.runtimeDeadBody' => 'Vaše rozšíření se nepodařilo spustit. Po restartu aplikace by měla zase fungovat.',
			'extensionsPanel.refusedTitle' => 'Některá rozšíření nešlo spustit',
			'extensionsPanel.upgradeBusyTitle' => 'Nastavování stále probíhá',
			'extensionsPanel.upgradeRuntimeDeadTitle' => 'Vaše rozšíření neběží',
			'extensionsPanel.restoreTitle' => 'Některá vaše rozšíření chybí',
			'extensionsPanel.restoreBody' => 'Tato rozšíření, která jste nainstalovali, na tomto zařízení nejsou. Můžeme je znovu stáhnout z katalogu rozšíření Ham2K:',
			'extensionsPanel.restoreFromFile' => 'Nainstalováno ze souboru. Nainstalujte je znovu z jejich souborů, nebo je zapomeňte:',
			'extensionsPanel.restoreOtherCatalog' => 'Nainstalováno z jiného katalogu rozšíření, proto zde nejsou k dispozici:',
			'extensionsPanel.restoreForget' => 'Zapomenout',
			'extensionsPanel.restoreInstall' => 'Nainstalovat',
			'extensionsPanel.restoreLater' => 'Později',
			'extensionsPanel.restoreInstalling' => 'Instalace vašich rozšíření…',
			'extensionsPanel.restoreDoneTitle' => 'Vaše rozšíření jsou zpět',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => 'Znovu nainstalováno: ${names}.',
			'extensionsPanel.restorePartialTitle' => 'Některá rozšíření se nepodařilo nainstalovat',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'Nepodařilo se nainstalovat: ${names}. Nabídneme je znovu, až aplikaci příště otevřete.',
			'extensionsPanel.restoreBusyBody' => 'Aplikace stále nastavuje vaše rozšíření. Tato vám nabídneme znovu, až aplikaci příště otevřete.',
			'extensionsPanel.restoreRuntimeDeadBody' => 'Znovu jsme je nainstalovali, ale vaše rozšíření se nepodařilo spustit. Po restartu aplikace by měla zase fungovat.',
			'extensionsPanel.revokedTitle' => ({required Object name}) => 'Rozšíření ${name} bylo odvoláno',
			'extensionsPanel.revokedBody' => 'Katalog tuto verzi odvolal, proto bylo rozšíření vypnuto.',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => 'Rozšíření ${name} bylo vypnuto',
			'extensionsPanel.forceDisabledBody' => 'Ham2K toto rozšíření prozatím vypnul.',
			'extensionsPanel.replacedTitle' => ({required Object name}) => 'Rozšíření ${name} bylo nahrazeno',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => 'Nahrazuje ho rozšíření ${replacement}. Přejít na něj můžete v části Rozšíření.',
			'extensionsPanel.replacedBy' => ({required Object name}) => 'Nahrazeno rozšířením ${name}',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'Nahrazeno rozšířením ${name}, které už máte',
			'extensionsPanel.replaceAction' => 'Nahradit',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => 'Jeho nastavení se přesune do rozšíření ${replacement}, které už máte. Vaše logy zůstanou nedotčené.',
			'extensionsPanel.downloadHashMismatch' => 'Stažený soubor není to rozšíření, které katalog popisuje.',
			'extensionsPanel.catalogVersionUnknown' => ({required Object version, required Object key}) => 'Katalog nemá verzi ${version} rozšíření ${key}.',
			'extensionsPanel.catalogLinkUnknown' => 'Tento odkaz do katalogu neurčuje verzi rozšíření.',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'Katalog nemá v této větvi žádné vydání rozšíření ${key}.',
			'extensionsPanel.installFromLink' => 'Nainstalovat z odkazu',
			'extensionsPanel.unstableReleaseWarning' => 'Toto je nestabilní vydání, které jeho vydavatel zatím neoznačil za hotové. Může se chovat chybně a bude dál dostávat nestabilní aktualizace.',
			'extensionsPanel.assistantWarning' => 'Toto je asistent: sleduje vše, co při provozu děláte, a jedná podle toho bez vyzvání. Asistenti mají přímý přístup k nastavení aplikace, mohou ovládat vaše rozložení a mohou vás během operace vyrušit. Instalujte jen takového, který pochází ze zdroje, jemuž opravdu důvěřujete.',
			'extensionsPanel.bleedingReleaseWarning' => 'Toto je experimentální vydání: rozpracovaná práce, která se může rozbít nebo přijít o své nastavení. Bude dál dostávat experimentální aktualizace.',
			'extensionsPanel.channelUnstable' => 'Nestabilní',
			'extensionsPanel.channelBleeding' => 'Experimentální',
			'extensionsPanel.followsUnstable' => 'Dostává nestabilní a stabilní vydání',
			'extensionsPanel.followsBleeding' => 'Dostává experimentální, nestabilní a stabilní vydání',
			'extensionsPanel.followStableAction' => 'Sledovat jen stabilní vydání',
			'extensionsPanel.revokedBadge' => 'Odvoláno',
			'extensionsPanel.forceDisabledBadge' => 'Vypnuto ze strany Ham2K',
			'extensionsPanel.refusedBadge' => 'Nenačteno',
			'extensionsPanel.downloadNotHttps' => 'Stahování neprobíhá přes zabezpečené připojení.',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => 'Zdroj ${source} není pro toto rozšíření dostupný.',
			'extensionsPanel.detailsAction' => 'Podrobnosti',
			'extensionsPanel.installedFromFile' => 'Nainstalováno ze souboru',
			'extensionsPanel.detailsWhatItDoes' => 'Poskytuje podporu pro',
			'extensionsPanel.installedPreloaded' => 'Předinstalováno',
			'extensionsPanel.hookAccount' => 'Přihlášení k účtu',
			'extensionsPanel.hookCallNotes' => 'Poznámky ke značkám',
			'extensionsPanel.hookDataFile' => 'Offline data',
			'extensionsPanel.hookExport' => 'Export',
			'extensionsPanel.hookLookup' => 'Vyhledávání volacích značek',
			'extensionsPanel.hookScoring' => 'Bodování',
			'extensionsPanel.hookSpots' => 'Spoty',
			'extensionsPanel.hookHunting' => ({required Object program}) => 'Lov ${program}',
			'extensionsPanel.hookActivating' => ({required Object program}) => 'Aktivace ${program}',
			'extensionsPanel.suggestedSection' => 'Doporučené',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => 'Další dostupná (${count})',
			'home.newOperation' => 'Nová operace',
			'home.stationCallsign' => 'Volací značka stanice',
			'home.titleOptional' => 'Název (volitelné)',
			'home.emptyList' => 'Zatím žádné operace. Vytvořte novou a začněte logovat.',
			'home.quickLookup' => 'Rychlé vyhledání',
			'home.nav.operations' => 'Operace',
			'home.nav.chase' => 'Lov',
			'home.nav.logs' => 'Logy',
			'home.nav.maps' => 'Mapy',
			'home.nav.settings' => 'Nastavení',
			'home.panels.operations' => 'Seznam operací',
			'home.panels.operationsDescription' => 'Vaše operace, od nejnovější.',
			'home.panels.version' => 'Aktuální verze',
			'home.panels.versionDescription' => 'Logo Ham2K, název této aplikace a build, který používáte.',
			'home.toggleNav' => 'Zobrazit nebo skrýt popisky navigace',
			'home.logs.title' => 'Logy',
			'home.logs.titleFor' => 'Logy pro',
			'home.logs.emptyCallsigns' => 'Zatím žádné zalogované QSO',
			'home.logs.emptyQsos' => ({required Object call}) => 'Žádné QSO pro ${call}',
			'home.logs.mapNoSelection' => 'Vyberte QSO a zobrazí se na mapě',
			'home.logs.searchHint' => 'Hledat značku nebo jméno',
			'home.logs.noSearchMatches' => 'Žádné QSO neodpovídá vašemu hledání',
			'home.logs.readFailed' => 'Tento log se nepodařilo přečíst',
			'home.logs.refreshFailed' => 'Tento log se nepodařilo obnovit, proto se zobrazuje tak, jak byl naposledy přečten',
			'home.logs.exportStale' => 'Tento log se nepodařilo obnovit a v exportu by chybělo, co se od té doby změnilo',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} QSO v tomto logu se nepodařilo přečíst', few: '${n} QSO v tomto logu se nepodařilo přečíst', other: '${n} QSO v tomto logu se nepodařilo přečíst', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} QSO v tomto logu se nepodařilo přečíst a v exportu by chybělo', few: '${n} QSO v tomto logu se nepodařilo přečíst a v exportu by chyběla', other: '${n} QSO v tomto logu se nepodařilo přečíst a v exportu by chybělo', ), 
			'home.logs.unreadable.details' => 'Podrobnosti…',
			'home.logs.unreadable.title' => 'QSO, která se nepodařilo přečíst',
			'home.logs.unreadable.intro' => 'Tato QSO jsou uložena v tomto zařízení, ale jejich data jsou poškozená, proto je log vynechává. Zkopírujte podrobnosti a pošlete je s žádostí o podporu.',
			'home.logs.unreadable.notJson' => ({required Object detail}) => 'Neplatný JSON: ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'Nejde o záznam QSO: data jsou JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => 'Operace: ${title}',
			'home.logs.unreadable.unknownOperation' => 'Operace nebyla v tomto zařízení nalezena',
			'home.logs.unreadable.operationLookupFailed' => 'Operaci se nepodařilo vyhledat',
			'home.logs.unreadable.storedData' => ({required Object count}) => 'Uložená data (znaků: ${count})',
			'home.logs.unreadable.copied' => 'Podrobnosti zkopírovány do schránky',
			'home.logs.unreadable.notCopied' => 'Podrobnosti se nepodařilo zkopírovat',
			'home.logs.titleAll' => 'Všechny logy',
			'home.logs.allCallsigns' => 'Všechny volací značky',
			'home.logs.noOperation' => 'Není součástí operace',
			'home.logs.unsavedTitle' => 'Neuložené změny',
			'home.logs.unsavedBody' => 'Toto QSO má změny, které jste neuložili.',
			'home.logs.pendingDeleteBody' => 'Toto QSO je označeno ke smazání.',
			'home.logs.editGone' => 'Neuloženo: toto QSO už v tomto logu není.',
			'home.logs.discard' => 'Zahodit',
			'home.logs.sheet.callsigns' => 'Volací značky stanice',
			'home.logs.sheet.groupBy' => 'Seskupit podle',
			'home.logs.sheet.period' => 'Období',
			'home.logs.groupBy.none' => 'Neseskupeno',
			'home.logs.groupBy.date' => 'Datum',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => 'Neznámý kontinent',
			'home.logs.groupBy.unknownEntity' => 'Neznámá entita',
			'home.logs.groupBy.unknownDate' => 'Bez data',
			'home.logs.period.thisMonth' => 'Tento měsíc',
			'home.logs.period.last3Months' => 'Poslední 3 měsíce',
			'home.logs.period.thisYear' => 'Tento rok',
			'home.logs.period.lastYear' => 'Minulý rok',
			'home.logs.period.allTime' => 'Za celou dobu',
			'home.logs.period.custom' => 'Vlastní období',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => 'za období ${span}',
			'home.logs.periodTitle.custom' => 'Vlastní období',
			'home.logs.columns.date' => 'Datum',
			'home.logs.columns.time' => 'Čas',
			'home.logs.columns.freq' => 'Frekvence',
			'home.logs.columns.mode' => 'Mód',
			'home.logs.columns.call' => 'Značka',
			'home.logs.columns.name' => 'Jméno',
			'home.logs.columns.station' => 'Stanice',
			'home.logs.columns.band' => 'Pásmo',
			'home.logs.columns.sent' => 'Odesláno',
			'home.logs.columns.rcvd' => 'Přijato',
			'home.logs.columns.grid' => 'Lokátor',
			'home.logs.columns.state' => 'Stát',
			'home.logs.columns.country' => 'Země',
			'home.logs.columns.refs' => 'Ref.',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => 'Importy',
			'home.logs.imports.adif' => 'Importovat ADIF…',
			'home.logs.imports.adifDescription' => 'Přidat spojení ze souboru ADIF do vašich logů',
			'home.logs.imports.pullSection' => 'Stažení ze služeb',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => 'Naposledy staženo ${date}',
			'home.logs.imports.neverPulled' => 'Zatím nestaženo: první stažení přinese vše',
			'home.logs.imports.pullEverything' => 'Stáhnout vše',
			'home.logs.imports.pulling' => ({required Object service}) => 'Stahování ze služby ${service}…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => 'Nepodařilo se stáhnout ze služby ${service}: ${error}',
			'home.logs.imports.pullsUnavailable' => 'Služby jsou momentálně nedostupné',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'QSL lístek',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'Log QSO',
			'home.logs.panels.qsosDescription' => 'QSO vybrané volací značky napříč všemi operacemi.',
			'home.logs.panels.info' => 'Info',
			'home.logs.panels.infoDescription' => 'Celkový počet QSO, nebo vyhledání značky u vybraného QSO.',
			'home.logs.panels.map' => 'Mapa',
			'home.logs.panels.mapDescription' => 'Poloha vybraného QSO.',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Volací značka: ${calls}', few: 'Volací značky: ${calls}', other: 'Volací značky: ${calls}', ), 
			'home.logs.import.noStationCall' => 'Žádná volací značka stanice',
			'home.logs.import.date' => ({required Object date}) => 'Datum: ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => 'Období: ${range}',
			'home.logs.import.skippedOne' => '1 záznam se nepodařilo přečíst',
			'home.logs.import.skippedOther' => ({required Object count}) => 'Záznamy, které se nepodařilo přečíst: ${count}',
			'home.logs.import.readingTitle' => 'Čtení souboru ADIF…',
			'home.logs.import.parsingTitle' => 'Zpracování záznamů…',
			'home.logs.import.comparingTitle' => 'Porovnávání s dřívějšími importy…',
			'home.logs.import.checkingTitle' => 'Kontrola duplicit…',
			'home.logs.import.importingTitle' => 'Import QSO…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Kb',
			'home.logs.import.checkingDetail' => ({required Object done, required Object total}) => 'Zkontrolováno ${done} z ${total}',
			'home.logs.import.parsingDetail' => ({required Object done, required Object total}) => '${done} z ${total} Kb',
			'home.logs.import.comparingDetail' => ({required Object done, required Object total}) => 'Porovnáno ${done} z ${total}',
			'home.logs.import.importingDetail' => ({required Object imported, required Object total}) => 'Importováno ${imported} z ${total}',
			'home.logs.review.sheet' => 'Sady ke kontrole',
			'home.logs.review.title' => 'Kontrola',
			'home.logs.review.column' => 'Problém',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} QSO ke kontrole', few: '${n} QSO ke kontrole', other: '${n} QSO ke kontrole', ), 
			'home.logs.review.pin' => 'Ponechat na později',
			'home.logs.review.unpin' => 'Už neponechávat',
			'home.logs.review.dismissAll' => 'Ignorovat vše',
			'home.logs.review.close' => 'Zpět do logu',
			'home.logs.review.dismiss' => 'Ignorovat',
			'home.logs.review.restore' => 'Obnovit',
			'home.logs.review.edited' => 'Od té doby upraveno',
			'home.logs.review.empty' => 'Tady už není co kontrolovat',
			'home.logs.review.gone' => 'Tato sada ke kontrole už neexistuje',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'loví',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} a ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}, ${second} a další',
			'chase.station.title' => 'Stanice pro lov',
			'chase.station.stationLabel' => 'Stanice: ',
			'chase.station.operatorLabel' => 'Op: ',
			'chase.station.noLocation' => 'Žádná poloha',
			'chase.periodInline.today' => 'dnes',
			'chase.periodInline.thisWeek' => 'tento týden',
			'chase.periodInline.last14Days' => 'za posledních 14 dní',
			'chase.periodInline.thisMonth' => 'tento měsíc',
			'chase.periodStats.today' => 'Statistiky za dnešek',
			'chase.periodStats.thisWeek' => 'Statistiky za tento týden',
			'chase.periodStats.last14Days' => 'Statistiky za posledních 14 dní',
			'chase.periodStats.thisMonth' => 'Statistiky za tento měsíc',
			'chase.period.today' => 'Dnes',
			'chase.period.thisWeek' => 'Tento týden',
			'chase.period.last14Days' => 'Posledních 14 dní',
			'chase.period.thisMonth' => 'Tento měsíc',
			'chase.goals.title' => 'Cíle lovu',
			'chase.goals.remove' => ({required Object name}) => 'Přestat lovit ${name}',
			'chase.goals.extensionsTitle' => 'Další programy pro lov',
			'chase.goals.setSetting' => ({required Object label}) => 'Nastavit: ${label}',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} není lokátor',
			'chase.panels.logging' => 'QSO',
			'chase.panels.loggingDescription' => 'Ovládací prvky logování nad QSO z lovu v daném období.',
			'chase.panels.info' => 'Info',
			'chase.panels.infoDescription' => 'Právě logovaná značka, nebo statistiky za období.',
			'chase.panels.spots' => 'Spoty',
			'chase.panels.spotsDescription' => 'Stanice spotnuté v éteru, připravené k lovu.',
			'chase.panels.map' => 'Mapa',
			'chase.panels.mapDescription' => 'QSO z daného období a právě logovaná stanice.',
			'chase.claims.checking' => 'Kontrola QSO pro lov',
			'chase.claims.rebuilding' => ({required Object program}) => 'Kontrola logu pro ${program}',
			'chase.claims.progress' => ({required Object done, required Object total}) => '${done} z ${total} QSO',
			'chase.notice.newRef' => ({required Object program}) => 'Nové ${program}',
			'chase.notice.newRefGuess' => ({required Object program}) => 'Pravděpodobně nové ${program}',
			'chase.notice.newBand' => ({required Object program}) => 'Nové pásmo ${program}',
			'chase.notice.newBandGuess' => ({required Object program}) => 'Pravděpodobně nové pásmo ${program}',
			'chase.notice.newMode' => ({required Object program}) => 'Nový mód ${program}',
			'chase.notice.newModeGuess' => ({required Object program}) => 'Pravděpodobně nový mód ${program}',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program} nepotvrzeno',
			'chase.notice.programGuess' => ({required Object notice}) => 'Pravděpodobně: ${notice}',
			'chase.alerts.title' => 'Upozornění',
			'chase.alerts.newRef' => 'Nová reference',
			'chase.alerts.newBand' => 'Nové pásmo',
			'chase.alerts.newMode' => 'Nový mód',
			'chase.alerts.unconfirmed' => 'Nepotvrzeno',
			'chase.checklists' => 'Postup lovu',
			'chase.imports.importFrom' => ({required Object label}) => 'Import: ${label}',
			'chase.imports.pickTitle' => ({required Object file}) => 'Importovat soubor ${file} jako',
			'chase.imports.done' => ({required Object program, required Object file, required Object count}) => 'Importováno položek ${program} ze souboru ${file}: ${count}',
			'chase.imports.doneSkipped' => ({required Object program, required Object file, required Object count, required Object skipped}) => 'Importováno položek ${program} ze souboru ${file}: ${count}, přeskočeno nečitelných: ${skipped}',
			'chase.imports.nothing' => ({required Object file, required Object program}) => 'Soubor ${file} neobsahuje nic, co lze importovat pro ${program}',
			'chase.imports.failed' => ({required Object file, required Object program}) => 'Soubor ${file} se pro ${program} nepodařilo přečíst',
			'chase.imports.unreadable' => ({required Object program, required Object skipped, required Object file}) => 'Pro ${program} se nepodařilo přečíst žádný z ${skipped} záznamů v souboru ${file}',
			'chase.imports.noProgram' => ({required Object file}) => 'Žádný program pro lov neumí importovat soubor ${file}',
			'dialogs.operationDetails' => 'Podrobnosti operace',
			'dialogs.activities' => 'Aktivity',
			'dialogs.stationCallsign' => 'Volací značka stanice',
			'dialogs.advanced' => 'Pokročilé',
			'dialogs.operatingPosition' => 'Pracoviště (více stanic)',
			'dialogs.stationOwnerCall' => 'Volací značka vlastníka stanice',
			'dialogs.assistance' => 'Asistence',
			'dialogs.assistanceDescription' => 'Používat spotovací služby a další zdroje informací',
			'dialogs.selfSpotting' => 'Self-spotting',
			'dialogs.selfSpottingDescription' => 'Povolit funkce, které hlásí informace o vaší vlastní frekvenci',
			'dialogs.disabledByRules' => ({required Object rules}) => 'Vypnuto kvůli dodržení pravidel ${rules}',
			'dialogs.lookupDespiteAssistance.title' => 'Vyhledat online?',
			'dialogs.lookupDespiteAssistance.body' => 'Asistence je pro tuto operaci vypnutá. Vyhledání všech QSO použije pro tento jeden průchod online služby jako QRZ.',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'Asistence je pro tuto operaci vypnutá kvůli dodržení pravidel ${rules}. Vyhledání všech QSO použije pro tento jeden průchod online služby jako QRZ.',
			'dialogs.lookupDespiteAssistance.action' => 'Vyhledat online',
			'dialogs.notes' => 'Poznámky',
			'dialogs.deleteOperationTitle' => 'Smazat operaci',
			'dialogs.purgeTestsTitle' => 'Trvale smazat testovací operace',
			'dialogs.purgeTestsBody' => 'Tímto trvale smažete tyto testovací operace i jejich QSO. Tuto akci nelze vrátit zpět.',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Navíc ${count} testovací spojení, které nepatří k žádné operaci.', few: 'Navíc ${count} testovací spojení, která nepatří k žádné operaci.', other: 'Navíc ${count} testovacích spojení, která nepatří k žádné operaci.', ), 
			'dialogs.purgeTestsAction' => 'Trvale smazat',
			'dialogs.syncAllTitle' => 'Nahradit log v tomto zařízení?',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALL zálohuje a vymaže z tohoto zařízení ${qsos} a poté znovu stáhne log účtu ze serveru. Záloha zůstane v databázi tohoto zařízení.',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} QSO ještě nebylo synchronizováno — server ho nikdy nepřijal a už se NEVRÁTÍ.', few: '${n} QSO ještě nebyla synchronizována — server je nikdy nepřijal a už se NEVRÁTÍ.', other: '${n} QSO ještě nebylo synchronizováno — server je nikdy nepřijal a už se NEVRÁTÍ.', ), 
			'dialogs.syncAllAction' => 'Vymazat a znovu synchronizovat',
			'dialogs.receivedPurgesTitle' => 'Testovací operace odstraněné jinde',
			'dialogs.receivedPurgesBody' => 'Tyto operace byly na jiném zařízení smazány jako testovací. Odstranit je i zde? Tím je trvale smažete i s jejich QSO a tuto akci nelze vrátit zpět.',
			'dialogs.receivedPurgesAction' => 'Odstranit',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => 'Neplatná volací značka: ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => 'Neplatné volací značky: ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => 'Dosud vysílal operátor ${previous}. U nových spojení bude zaznamenán operátor ${typed}.',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'Dosud nebyl zaznamenán žádný operátor. U nových spojení bude zaznamenán operátor ${typed}.',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'Tato operace už obsahuje spojení operátorů ${calls}. Operátor ${typed} bude zaznamenán jen u nových.',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Zaznamenat ${typed} jako operátora i u již zalogovaného spojení', few: 'Zaznamenat ${typed} jako operátora i u všech ${count} již zalogovaných spojení', other: 'Zaznamenat ${typed} jako operátora i u všech ${count} již zalogovaných spojení', ), 
			'dialogs.callChange.operatorSeveralStations' => 'Při provozu s více stanicemi v éteru nejsou samostatní operátoři podporováni',
			'dialogs.callChange.contactsUnreadable' => 'Spojení této operace se nepodařilo přečíst, proto se zde při změně volací značky nenabídne jejich aktualizace',
			'dialogs.callChange.restampFailed' => ({required Object error}) => 'Již zalogovaná spojení se nepodařilo aktualizovat, proto nebyly provedeny žádné změny: ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object written, required Object planned}) => 'Aktualizováno ${written} z ${planned} spojení — zbytek už v této operaci není',
			'operation.deletedReadOnly' => 'Tato operace je smazaná. Chcete-li logovat nebo provádět změny, obnovte ji.',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSO',
			'operation.tabs.info' => 'INFO',
			'operation.tabs.spots' => 'SPOTY',
			'operation.tabs.map' => 'MAPA',
			'operation.tabs.qsosPlain' => 'QSO',
			'operation.tabs.clock' => 'Hodiny',
			'operation.tabs.weather' => 'Počasí',
			'operation.tabs.website' => 'Web',
			'operation.tabs.remoteScreen' => 'Vzdálená obrazovka',
			'operation.tabs.solar' => 'Sluneční aktivita',
			'operation.tabs.radio' => 'Rádio',
			'operation.tabs.summaries' => 'Souhrny operace',
			'operation.positions.nobodyYet' => 'Tuto operaci zatím nesdílí žádná další pracoviště.',
			'operation.positions.positionLabel' => ({required Object number}) => 'Prac.: ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op: ${call}',
			'operation.positions.unnamedPosition' => 'Jiné pracoviště',
			'operation.positions.thisDevice' => 'Naše pracoviště',
			'operation.positions.nameIn' => ' v ',
			'operation.positions.panelTitle' => 'Pracoviště',
			'operation.positions.panelDescription' => 'Co právě teď loguje každé pracoviště, které sdílí tuto operaci.',
			'operation.deleteOperation' => 'Smazat operaci',
			'operation.loggingControlsStale' => 'Pole aktivit mohou být zastaralá — obnovíte je opětovným otevřením operace',
			'operation.scoringQsos' => 'Bodování QSO',
			'operation.vfoKeysNoFrequency' => 'Není od jaké frekvence ladit — zadejte ji, nebo připojte rádio',
			'operation.spotKeysNoneUp' => 'Výše v pásmu už nejsou žádné spoty',
			'operation.spotKeysNoneDown' => 'Níže v pásmu už nejsou žádné spoty',
			'operation.spotKeysNoMultUp' => 'Výše v pásmu už nejsou žádné nové multiplikátory',
			'operation.spotKeysNoMultDown' => 'Níže v pásmu už nejsou žádné nové multiplikátory',
			'operation.spotKeysWrappedUp' => 'Přeskočeno na spodní konec pásma',
			'operation.spotKeysWrappedDown' => 'Přeskočeno na horní konec pásma',
			'operation.generalOperation' => 'Obecná operace',
			'operation.lifecycle.paused' => 'Pozastaveno',
			'operation.lifecycle.pausedFor' => ({required Object time}) => 'Pozastaveno už ${time}',
			'operation.lifecycle.completed' => 'Operace dokončena',
			'operation.lifecycle.start' => 'Označit začátek',
			'operation.lifecycle.pause' => 'Pozastavit',
			'operation.lifecycle.continueOperation' => 'Pokračovat',
			'operation.lifecycle.restart' => 'Spustit znovu',
			'operation.lifecycle.exports' => 'Exporty',
			'operation.lifecycle.end' => 'Dokončit operaci',
			'operation.lifecycle.moveFailed' => 'Nepodařilo se změnit stav operace',
			'operation.lifecycle.started' => 'Spuštěno',
			'operation.lifecycle.restarted' => 'Spuštěno znovu',
			'operation.lifecycle.restartedAfter' => ({required Object name, required Object time}) => '${name} po ${time}',
			'operation.lifecycle.finished' => 'Dokončeno',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object qsos, required Object time}) => '${name}, ${qsos} za ${time}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => 'Poslední export\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => 'Poslední export dne\n${date}',
			'operation.lifecycle.justNow' => 'právě teď',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'před ${count} minutou', few: 'před ${count} minutami', other: 'před ${count} minutami', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'před ${count} hodinou', few: 'před ${count} hodinami', other: 'před ${count} hodinami', ), 
			'operation.titleFor' => ({required Object value}) => 'pro ${value}',
			'operation.titleAt' => ({required Object value}) => 'v ${value}',
			'operation.segmentNow' => ({required Object description}) => 'Nyní ${description}',
			'operation.testOperationSuffix' => 'Testování',
			'operation.menu.showRstFields' => 'Zobrazit pole RST',
			'operation.menu.showStateField' => 'Zobrazit pole Stát',
			'operation.menu.showGridField' => 'Zobrazit pole Lokátor',
			'operation.menu.showOptionalFields' => 'Zobrazit volitelná logovací pole',
			'operation.menu.includeOurExchange' => 'Zahrnout naši výměnu do logovacích polí',
			'operation.menu.showDeletedQsos' => 'Zobrazit smazaná QSO',
			'operation.menu.showDeletedOps' => 'Zobrazit smazané operace',
			'operation.menu.showQsoNumbers' => 'Zobrazit čísla QSO',
			'operation.menu.lookupAllQsos' => 'Vyhledat všechna QSO',
			'operation.menu.loggingSettingsTitle' => 'Nastavení logování',
			'operation.menu.actionsSection' => 'Akce',
			'operation.layout.title' => 'Přidat panel',
			'operation.layout.availableSection' => 'Dostupné panely',
			'operation.layout.panelSettings' => ({required Object panel}) => 'Nastavení panelu ${panel}',
			'operation.layout.panelSettingsAction' => 'Nastavení panelu',
			'operation.layout.panelImportFile' => 'Importovat ze souboru…',
			'operation.layout.panelExportFile' => 'Exportovat do souboru…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => 'Uloženo do ${location}',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'Nepodařilo se uložit soubor: ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'Nepodařilo se přečíst soubor: ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => 'Panel ${panel} tento soubor nepřijal',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => 'Panel ${panel} nemohl provést akci ${entry}',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => 'Panelu ${panel} se nepodařilo uložit nastavení',
			'operation.layout.viewName' => 'Zobrazení operace',
			'operation.layout.viewOptions' => 'Možnosti rozložení zobrazení',
			'operation.layout.viewTitleBuiltIn' => 'Toto zobrazení je součástí aplikace, stejně jako jeho název',
			'operation.layout.resetOptions' => 'Obnovit výchozí',
			'operation.layout.removePane' => 'Odstranit',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => 'Obnovit výchozí nastavení panelu ${panel}?',
			'operation.layout.resetPaneConfirmBody' => 'Jeho název, záhlaví a velikost se vrátí na výchozí. Zbytek rozložení zůstane beze změny.',
			'operation.layout.resetViewConfirm' => 'Obnovit výchozí rozložení tohoto zobrazení?',
			'operation.layout.resetViewConfirmBody' => 'Panely se vrátí do výchozího uspořádání a možnosti zobrazení i všech panelů se vrátí na výchozí.',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => 'Nastavení rozložení panelu ${panel}',
			'operation.layout.paneTitle' => 'Název',
			'operation.layout.paneShowHeader' => 'Zobrazit záhlaví',
			'operation.layout.paneShowHeaderTabset' => 'Zobrazuje se vždy, když tento panel sdílí skupinu — přes záhlaví se dostanete k ostatním',
			'operation.layout.paneInherit' => 'Stejně jako v aplikaci',
			'operation.layout.searchHint' => 'Hledat panely',
			'operation.layout.noPanelsMatch' => 'Žádný panel neodpovídá hledání.',
			'operation.layout.nothingToAdd' => 'Toto zobrazení už obsahuje všechny možné panely',
			'operation.layout.addPanel' => ({required Object panel}) => 'Přidat panel ${panel}',
			'operation.layout.showPreview' => ({required Object panel}) => 'Náhled panelu ${panel}',
			'operation.layout.missingExtension' => ({required Object name}) => 'Chybí rozšíření „${name}“',
			'operation.layout.missingExtensionEnable' => 'Povolit',
			'operation.layout.missingExtensionInstall' => 'Nainstalovat…',
			'operation.layout.missingExtensionWontRun' => 'Tato verze se nespustí. Aktualizujte ji v Nastavení › Rozšíření.',
			'operation.layout.missingExtensionUnavailable' => 'V této aplikaci není k dispozici',
			'operation.layout.missingExtensionNotInCatalog' => 'Není v katalogu',
			'operation.layout.missingExtensionCatalogUnreachable' => 'Nepodařilo se připojit ke katalogu. Zkuste to znovu',
			'operation.layout.missingExtensionFailed' => 'Nepovedlo se to. Zkuste to znovu',
			'operation.layout.previewUnavailable' => 'Náhled tohoto panelu se nepodařilo zobrazit.',
			'operation.layout.nestedPaneTitle' => 'Více',
			'operation.layout.layouts.defaultName' => 'Výchozí',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'Rozložení ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'Rozložení: ${name}',
			'operation.layout.layouts.menuNew' => 'Nové…',
			'operation.layout.layouts.menuExport' => 'Exportovat…',
			'operation.layout.layouts.menuImport' => 'Importovat…',
			'operation.layout.layouts.menuTitle' => 'Rozložení',
			'operation.layout.layouts.newTitle' => 'Nové rozložení',
			'operation.layout.layouts.editTitle' => 'Upravit rozložení',
			'operation.layout.layouts.edit' => 'Upravit',
			'operation.layout.layouts.duplicateCurrent' => 'Duplikovat aktuální rozložení',
			'operation.layout.layouts.startFromDefault' => 'Začít z výchozího rozložení',
			'operation.layout.layouts.nameLabel' => 'Název',
			'operation.layout.layouts.descriptionLabel' => 'Popis',
			'operation.layout.layouts.create' => 'Vytvořit',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => 'Uložit změny v rozložení „${name}“?',
			'operation.layout.layouts.leaveEditBody' => 'Toto rozložení má neuložené změny.',
			'operation.layout.layouts.discard' => 'Zahodit',
			'operation.layout.layouts.deleteTitle' => 'Smazat toto rozložení?',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => 'Jste si jisti, že chcete smazat rozložení „${name}“?',
			'operation.layout.layouts.exportTitle' => 'Exportovat rozložení',
			'operation.layout.layouts.exportPick' => 'Panely k exportu',
			'operation.layout.layouts.tabSet' => 'Sada záložek',
			'operation.layout.layouts.exportAction' => 'Exportovat',
			'operation.layout.layouts.exported' => ({required Object location}) => 'Rozložení uloženo do ${location}',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'Nepodařilo se exportovat rozložení: ${error}',
			'operation.layout.layouts.importTitle' => 'Importovat rozložení',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => 'Vytvořeno pro zobrazení ${view}: panely, které má jen ono, jsou vynechány.',
			'operation.layout.layouts.viewHome' => 'Domů',
			'operation.layout.layouts.viewOperation' => 'Operace',
			'operation.layout.layouts.viewLogs' => 'Logy',
			'operation.layout.layouts.viewChase' => 'Lov',
			'operation.layout.layouts.importAsNew' => 'Jako nové rozložení',
			'operation.layout.layouts.importReplace' => 'Místo tohoto rozložení',
			'operation.layout.layouts.importAdd' => 'Přidat do tohoto rozložení',
			'operation.layout.layouts.importAddHint' => 'Panely se objeví v novém sloupci vpravo.',
			'operation.layout.layouts.importPick' => 'Panely k importu',
			'operation.layout.layouts.importReplaceSettings' => 'Nahradit nastavení panelů, které už jsou zde nastavené',
			'operation.layout.layouts.importAction' => 'Importovat',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} není rozložení, které tato aplikace umí přečíst: ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'text není platný YAML (řádek ${line})',
			'operation.layout.layouts.problemNotLayoutFile' => 'není to soubor rozložení Ham2K',
			'operation.layout.layouts.problemNewerVersion' => 'vytvořila ho novější verze aplikace',
			'operation.layout.layouts.problemNoArrangement' => 'neobsahuje žádné uspořádání',
			'operation.layout.layouts.problemMalformed' => 'jeho část neodpovídá formátu rozložení',
			'operation.layout.layouts.problemTooLarge' => 'je příliš velký',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'Nepodařilo se otevřít soubor: ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'Nepodařilo se importovat rozložení: ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'Nepodařilo se zkopírovat rozložení: ${error}',
			'operation.layout.layouts.importNothing' => 'Nebyl vybrán žádný panel, takže se nic neimportovalo.',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => 'Vynecháno: ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => 'Panel ${panels} zůstává: uspořádání pro malé obrazovky se bez něj neobejde.',
			'operation.layout.layouts.notOffered' => 'V tomto zobrazení není k dispozici',
			'operation.layout.layouts.alreadyPlaced' => 'Už je v tomto rozložení',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => 'Vyžaduje rozšíření ${name}',
			'operation.layout.layouts.listRecoveredTitle' => 'Nepodařilo se přečíst názvy rozložení',
			'operation.layout.layouts.listRecoveredBody' => 'Seznam rozložení tohoto zobrazení se nepodařilo přečíst. Všechna rozložení tu stále jsou, jen s číslem místo názvu.',
			'operation.layout.editLayout' => 'Upravit rozložení',
			'operation.layout.editingLayout' => 'Úprava rozložení',
			'operation.layout.editingLayoutShort' => 'Úprava',
			'operation.layout.revertLayout' => 'Zahodit změny rozložení',
			'operation.layout.done' => 'Hotovo',
			'operation.layout.layoutUnreadableTitle' => 'Rozložení se nepodařilo přečíst',
			'operation.layout.layoutUnreadableBody' => 'Vaše uložené rozložení se nepodařilo přečíst, proto se místo něj zobrazuje výchozí uspořádání. Původní rozložení se nepřepíše, dokud se nerozhodnete toto ponechat.',
			'operation.layout.layoutUnreadableAction' => 'Použít toto rozložení',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => 'Panel ${panel} se nepodařilo zobrazit',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: odeslal více než ${max} znaků',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: jeho grafika má více než ${max} prvků',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: jeho grafika je vnořená do více než ${max} úrovní',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => 'Panel ${panel} se nepodařilo zobrazit: jeho grafika není soběstačná',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: jeho scéna má více než ${max} vrstev',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: jeho scéna má více než ${max} ovládacích prvků',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: část jeho scény má více než ${max} položek',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: řetězec ve scéně je delší než ${max} znaků',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => 'Panel ${panel} se nepodařilo zobrazit: jeho rozložení je vnořené do více než ${max} úrovní',
			'operation.layout.panelRenderRetry' => 'Zkusit znovu',
			'operation.layout.panelActionFailed' => 'Tato akce panelu selhala. Zkuste to znovu.',
			'operation.layout.panels.loggingDescription' => 'Log a zadávací pole',
			'operation.layout.panels.infoDescription' => 'Co víme o protistanici',
			'operation.layout.panels.infoTheme' => 'Téma',
			'operation.layout.panels.infoThemeApp' => 'Automatické',
			'operation.layout.panels.infoThemeGray' => 'Šedé',
			'operation.layout.panels.infoThemeMuted' => 'Tlumené',
			'operation.layout.panels.infoThemeContrast' => 'Kontrastní',
			'operation.layout.panels.infoThemeTeal' => 'Modrozelené',
			'operation.layout.panels.infoChecklistStyle' => 'Styl kontrolního seznamu',
			'operation.layout.panels.infoHighlightPending' => 'Zvýraznit čekající',
			'operation.layout.panels.infoHighlightWorked' => 'Zvýraznit udělané',
			'operation.layout.panels.spotsDescription' => 'Spoty z clusterů a programů aktivit',
			'operation.layout.panels.mapDescription' => 'Spojení na mapě',
			'operation.layout.panels.summariesDescription' => 'Statistiky a skóre operace, v sekcích a pořadí podle vašeho výběru',
			'operation.layout.panels.summariesSections' => 'Sekce a pořadí',
			'operation.layout.panels.summariesDays' => 'Jednotlivé dny',
			'operation.layout.panels.summariesReset' => 'Obnovit výchozí seznam',
			'operation.layout.panels.summariesAllHidden' => 'Všechny sekce jsou skryté. V nastavení tohoto panelu vyberte, které se mají zobrazit.',
			'operation.layout.panels.clockDescription' => 'Hodiny v libovolném časovém pásmu',
			'operation.layout.panels.clockFace' => 'Vzhled',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'Analogový',
			'operation.layout.panels.clockZone' => 'Časové pásmo',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'Toto zařízení',
			'operation.layout.panels.clockShowSeconds' => 'Zobrazit sekundy',
			'operation.layout.panels.weatherDescription' => 'Aktuální podmínky a předpověď na příštích osm hodin v místě vašeho provozu',
			'operation.layout.panels.weatherUseOperationLocation' => 'Použít polohu operace',
			'operation.layout.panels.weatherLocation' => 'Poloha',
			'operation.layout.panels.weatherLocationDescription' => 'Lokátor (FN31pr) nebo šířka,délka. Ignoruje se, je-li zaškrtnuto ‚Použít polohu operace‘.',
			'operation.layout.panels.weatherNoLocation' => 'Poloha není nastavena. Zadejte ji v nastavení tohoto panelu, nebo panel umístěte do operace, která polohu má.',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => 'Nepodařilo se přečíst polohu ${location}. Použijte lokátor, např. FN31pr, nebo souřadnice 42.36,-71.06.',
			'operation.layout.panels.weatherUnreachable' => 'Nepodařilo se připojit k Open-Meteo — chybí síť? Za chvíli to zkusíme znovu.',
			'operation.layout.panels.weatherUnreadable' => 'Služba Open-Meteo odpověděla, ale odpověď se nedala přečíst. Za chvíli to zkusíme znovu.',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => 'nárazy ${speed}',
			'operation.layout.panels.panelAgeNow' => 'právě teď',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'před ${count} min', few: 'před ${count} min', other: 'před ${count} min', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'před ${count} h', few: 'před ${count} h', other: 'před ${count} h', ), 
			'operation.layout.panels.weatherConditions.unknown' => 'Neznámé',
			'operation.layout.panels.weatherConditions.sunny' => 'Slunečno',
			'operation.layout.panels.weatherConditions.clear' => 'Jasno',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'Převážně slunečno',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'Skoro jasno',
			'operation.layout.panels.weatherConditions.partlyCloudy' => 'Polojasno',
			'operation.layout.panels.weatherConditions.cloudy' => 'Zataženo',
			'operation.layout.panels.weatherConditions.foggy' => 'Mlha',
			'operation.layout.panels.weatherConditions.rimeFog' => 'Mrznoucí mlha',
			'operation.layout.panels.weatherConditions.lightDrizzle' => 'Slabé mrholení',
			'operation.layout.panels.weatherConditions.drizzle' => 'Mrholení',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => 'Silné mrholení',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => 'Slabé mrznoucí mrholení',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => 'Mrznoucí mrholení',
			'operation.layout.panels.weatherConditions.lightRain' => 'Slabý déšť',
			'operation.layout.panels.weatherConditions.rain' => 'Déšť',
			'operation.layout.panels.weatherConditions.heavyRain' => 'Silný déšť',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => 'Slabý mrznoucí déšť',
			'operation.layout.panels.weatherConditions.freezingRain' => 'Mrznoucí déšť',
			'operation.layout.panels.weatherConditions.lightSnow' => 'Slabé sněžení',
			'operation.layout.panels.weatherConditions.snow' => 'Sněžení',
			'operation.layout.panels.weatherConditions.heavySnow' => 'Silné sněžení',
			'operation.layout.panels.weatherConditions.snowGrains' => 'Sněhová zrna',
			'operation.layout.panels.weatherConditions.lightShowers' => 'Slabé přeháňky',
			'operation.layout.panels.weatherConditions.showers' => 'Přeháňky',
			'operation.layout.panels.weatherConditions.heavyShowers' => 'Silné přeháňky',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => 'Slabé sněhové přeháňky',
			'operation.layout.panels.weatherConditions.snowShowers' => 'Sněhové přeháňky',
			'operation.layout.panels.weatherConditions.thunderstorm' => 'Bouřka',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'Slabé bouřky s krupobitím',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'Bouřka s krupobitím',
			'operation.layout.panels.websiteDescription' => 'Vámi vybraná webová stránka v panelu',
			'operation.layout.panels.websiteUrl' => 'Adresa',
			'operation.layout.panels.websiteRefresh' => 'Obnovování',
			'operation.layout.panels.websiteRefreshNever' => 'Nikdy',
			'operation.layout.panels.websiteRefresh1' => 'Každou minutu',
			'operation.layout.panels.websiteRefresh5' => 'Každých 5 minut',
			'operation.layout.panels.websiteRefresh15' => 'Každých 15 minut',
			'operation.layout.panels.websiteTitle' => 'Název panelu',
			'operation.layout.panels.websiteRefreshNow' => 'Obnovit nyní',
			'operation.layout.panels.websiteNoUrl' => 'Zatím žádná adresa. Otevřete nastavení tohoto panelu a vyberte stránku.',
			'operation.layout.panels.websiteBadUrl' => 'To nevypadá jako webová adresa. Musí začínat na https://',
			'operation.layout.panels.websiteNotHttps' => 'Jiné adresy než https:// zde zobrazit nelze.',
			'operation.layout.panels.websiteUnsupported' => 'V tomto systému nelze webové stránky v panelu zobrazit.',
			'operation.layout.panels.websiteOpenExternally' => 'Otevřít v prohlížeči',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'Nepodařilo se načíst stránku: ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => 'Zpět na ${site}',
			'operation.layout.panels.remoteScreenDescription' => 'Obrazovka, aplikace nebo okno sdílené jiným z vašich zařízení.',
			'operation.layout.panels.remoteScreenTarget' => 'Obrazovka',
			'operation.layout.panels.remoteScreenChoose' => 'Vybrat obrazovku…',
			'operation.layout.panels.remoteScreenPickerTitle' => 'Sdílené obrazovky',
			'operation.layout.panels.remoteScreenPickerEmpty' => 'Žádné z vašich zařízení nesdílí obrazovku. Na zařízení, které chcete vidět, zapněte v Nastavení → Ostatní zařízení volbu Sdílet obrazovky a okna.',
			'operation.layout.panels.remoteScreenUnset' => 'Není vybrána žádná obrazovka. Otevřete nastavení tohoto panelu a vyberte některou z těch, které sdílejí vaše ostatní zařízení.',
			'operation.layout.panels.remoteScreenConnecting' => 'Připojování…',
			'operation.layout.panels.remoteScreenPeerAway' => 'Druhé zařízení teď není připojeno.',
			'operation.layout.panels.remoteScreenNotOffered' => 'Druhé zařízení přestalo tuto obrazovku sdílet.',
			'operation.layout.panels.remoteScreenNoListener' => 'Druhé zařízení nemůže přijímat připojení — zkontrolujte jeho firewall.',
			'operation.layout.panels.remoteScreenNoLan' => 'Obrazovky se sdílejí jen přes místní síť, ne přes Bluetooth.',
			'operation.layout.panels.remoteScreenRefused' => 'Druhé zařízení odmítlo tuto obrazovku sdílet.',
			'operation.layout.panels.remoteScreenAdjust' => 'Upravit zobrazení',
			'operation.layout.panels.remoteScreenDetail' => 'Detail',
			'operation.layout.panels.remoteScreenDetailStandard' => 'Standardní',
			'operation.layout.panels.remoteScreenDetailHigh' => 'Vysoký',
			'operation.layout.panels.remoteScreenDetailMaximum' => 'Maximální',
			'operation.layout.panels.remoteScreenAdjustDone' => 'OK',
			'operation.layout.panels.remoteScreenZoomIn' => 'Přiblížit',
			'operation.layout.panels.remoteScreenZoomOut' => 'Oddálit',
			'operation.layout.panels.remoteScreenStopped' => 'Tato obrazovka nebo toto okno se už nezobrazuje.',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'Druhému zařízení se nepodařilo tuto obrazovku zachytit — možná potřebuje oprávnění k nahrávání obrazovky.',
			'operation.layout.panels.remoteScreenNoAnswer' => 'Druhé zařízení neodpovědělo. Možná nemá zapnuté sdílení obrazovky.',
			'operation.layout.panels.remoteScreenNoMedia' => 'Nepodařilo se otevřít připojení pro obraz. Zkontrolujte firewall na tomto zařízení.',
			'operation.layout.panels.remoteScreenWrongAddress' => 'Druhé zařízení odmítlo připojení pro obraz, protože přišlo z jiné síťové adresy. Pokud je toto zařízení ve více sítích, používejte jen jednu.',
			'operation.layout.panels.solarDescription' => 'Sluneční a geomagnetické podmínky a šíření na jednotlivých pásmech',
			'operation.layout.panels.solarUnreachable' => 'Nepodařilo se připojit k hamqsl.com — chybí síť? Za chvíli to zkusíme znovu.',
			'operation.layout.panels.solarUnreadable' => 'Server hamqsl.com odpověděl, ale ne údaji, které bychom mohli použít. Za chvíli to zkusíme znovu.',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => 'Den',
			'operation.layout.panels.solarBandNight' => 'Noc',
			'operation.layout.panels.solarBandGood' => 'Dobré',
			'operation.layout.panels.solarBandFair' => 'Průměrné',
			'operation.layout.panels.solarBandPoor' => 'Špatné',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => 'Zdroje: ${primary}, ${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => 'Připojení nestíhá — snímky se vynechávají.',
			'operation.layout.panels.remoteScreenStalled' => 'Snímky přestaly procházet — připojení je možná příliš pomalé.',
			'operation.layout.panels.radioDescription' => 'Přední panel rádia — frekvence, mód a výkon, ovládané přes CAT',
			'operation.layout.panels.radioStyle' => 'Styl',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'Moderní',
			'operation.layout.panels.radioRadio' => 'Rádio',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A — ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A — není určeno žádné rádio',
			'operation.layout.panels.radioNoRadio' => 'Žádné rádio k zobrazení. Vyberte ho v nastavení tohoto panelu, nebo ho přidejte v části Konfigurace stanice.',
			'operation.layout.panels.radioNotConfigured' => 'Toto rádio zatím není nastaveno. Vyberte jeho port nebo adresu v části Konfigurace stanice.',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => 'Rádio není připojeno',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'Připojit toto rádio',
			'operation.layout.panels.radioDisconnect' => 'Odpojit toto rádio',
			'operation.layout.panels.radioStopConnecting' => 'Zastavit připojování tohoto rádia',
			'operation.layout.panels.radioStale' => 'BEZ DAT',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'PSV',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'vysoké PSV',
			'operation.layout.panels.rotatorNoRotator' => 'Žádný rotátor k zobrazení. Vyberte ho v nastavení tohoto panelu, nebo ho přidejte v části Konfigurace stanice.',
			'operation.layout.panels.rotatorNoLocation' => 'Chybí poloha, na kterou by se mapa vystředila. Nastavte ji v nastavení tohoto panelu.',
			'operation.layout.panels.rotatorDisconnected' => 'odpojeno',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => 'neodpovídá',
			'operation.layout.panels.rotatorResetView' => 'Znovu zobrazit celou mapu',
			'operation.layout.panels.mapResetView' => 'Zpět na vlastní pohled panelu',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '${degrees}° el',
			'operation.layout.panels.rotatorNorth' => 'S',
			'operation.layout.panels.rotatorEast' => 'V',
			'operation.layout.panels.rotatorSouth' => 'J',
			'operation.layout.panels.rotatorWest' => 'Z',
			'operation.layout.htmlPanelUnsupported' => 'Tento panel potřebuje webové zobrazení, které tato platforma neposkytuje',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'Tento panel potřebuje izolované prostředí, které webová verze nemůže poskytnout',
			'operation.export.title' => 'Exporty operace',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Exporty operace: ${n} QSO', few: 'Exporty operace: ${n} QSO', other: 'Exporty operace: ${n} QSO', ), 
			'operation.export.logTitle' => 'Exporty logu',
			'operation.export.chaseTitle' => 'Exporty lovu',
			'operation.export.filesTitle' => 'Exporty souborů',
			'operation.export.cloudSync' => 'Synchronizace v cloudu Ham2K',
			'operation.export.syncNow' => 'Synchronizovat nyní',
			'operation.export.syncOff' => 'Synchronizace je vypnutá',
			'operation.export.syncFailed' => ({required Object error}) => 'Synchronizace selhala: ${error}',
			'operation.export.syncNotRun' => 'Synchronizace neproběhla. Zkontrolujte v Nastavení položku Synchronizace v cloudu Ham2K.',
			'operation.export.syncedOperation' => 'Operace je synchronizována',
			'operation.export.unsyncedOperation' => 'Operace má nesynchronizované změny',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} QSO v této operaci', few: '${n} QSO v této operaci', other: '${n} QSO v této operaci', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} QSO k exportu', few: '${n} QSO k exportu', other: '${n} QSO k exportu', ), 
			'operation.export.progressTitle' => 'Exportování',
			'operation.export.progressCount' => ({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${done} z ${n} QSO', few: '${done} z ${n} QSO', other: '${done} z ${n} QSO', ), 
			'operation.export.qsosSynced' => ({required Object total}) => 'Všechna QSO (${total}) jsou synchronizována',
			'operation.export.qsosPending' => ({required Object pending, required Object total}) => '${pending} z ${total} QSO čeká na synchronizaci',
			'operation.export.eventsSynced' => ({required Object total}) => 'Synchronizované značky událostí: ${total}',
			'operation.export.eventsPending' => ({required Object pending, required Object total}) => '${pending} z ${total} značek událostí čeká',
			'operation.export.loading' => 'Načítání možností exportu…',
			'operation.export.noOptions' => 'Nejsou k dispozici žádné formáty exportu (rozšíření se ještě spouštějí?)',
			'operation.export.nothingLogged' => 'Zatím není co exportovat — tato operace nemá žádné QSO.',
			'operation.export.share' => 'Sdílet',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Uložit ${n} soubor', few: 'Uložit ${n} soubory', other: 'Uložit ${n} souborů', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Sdílet ${n} soubor', few: 'Sdílet ${n} soubory', other: 'Sdílet ${n} souborů', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Exportovat ${n} soubor', few: 'Exportovat ${n} soubory', other: 'Exportovat ${n} souborů', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Stáhnout ${n} soubor', few: 'Stáhnout ${n} soubory', other: 'Stáhnout ${n} souborů', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Uložit ${n} sloučený soubor', few: 'Uložit ${n} sloučené soubory', other: 'Uložit ${n} sloučených souborů', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Uložit ${n} soubor', few: 'Uložit všechny ${n} soubory', other: 'Uložit všech ${n} souborů', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Sdílet ${n} sloučený soubor', few: 'Sdílet ${n} sloučené soubory', other: 'Sdílet ${n} sloučených souborů', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Sdílet ${n} soubor', few: 'Sdílet všechny ${n} soubory', other: 'Sdílet všech ${n} souborů', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Exportovat ${n} sloučený soubor', few: 'Exportovat ${n} sloučené soubory', other: 'Exportovat ${n} sloučených souborů', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Exportovat ${n} soubor', few: 'Exportovat všechny ${n} soubory', other: 'Exportovat všech ${n} souborů', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Stáhnout ${n} sloučený soubor', few: 'Stáhnout ${n} sloučené soubory', other: 'Stáhnout ${n} sloučených souborů', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Stáhnout ${n} soubor', few: 'Stáhnout všechny ${n} soubory', other: 'Stáhnout všech ${n} souborů', ), 
			'operation.export.saveOne' => ({required Object name}) => 'Uložit ${name}',
			'operation.export.shareOne' => ({required Object name}) => 'Sdílet ${name}',
			'operation.export.exportOne' => ({required Object name}) => 'Exportovat ${name}',
			'operation.export.downloadOne' => ({required Object name}) => 'Stáhnout ${name}',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Uschovat ${n} soubor', few: 'Uschovat ${n} soubory', other: 'Uschovat ${n} souborů', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Uschovat ${n} sloučený soubor', few: 'Uschovat ${n} sloučené soubory', other: 'Uschovat ${n} sloučených souborů', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Uschovat ${n} soubor', few: 'Uschovat všechny ${n} soubory', other: 'Uschovat všech ${n} souborů', ), 
			'operation.export.settingsButton' => 'Nastavení exportu',
			'operation.export.settingsTitle' => 'Nastavení exportu',
			'operation.export.compactFileNames.title' => 'Použít kompaktní názvy souborů',
			'operation.export.compactFileNames.descriptionOn' => 'Krátké názvy určené pro nahrávání, např. N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => 'Čitelné názvy, např. 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => 'Zahrnout soukromé údaje',
			'operation.export.includePrivateData.descriptionOn' => 'Jména, adresy, e-maily, lokátory a poznámky se zahrnují',
			'operation.export.includePrivateData.descriptionOff' => 'Jména, adresy, e-maily, lokátory a poznámky se vynechávají',
			'operation.export.includePrivateData.note' => 'Úplný export ADIF vždy zahrnuje vše',
			'operation.export.resultTitle' => 'Export dokončen',
			'operation.export.resultFailedTitle' => 'Export selhal',
			'operation.export.resultPartialTitle' => 'Export neúplný',
			'operation.export.replaceTitle' => 'Nahradit existující soubory?',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Soubor ${names} už v této složce je. Nahradit ho?', few: '${count} z těchto souborů už v této složce jsou: ${names}. Nahradit je?', other: '${count} z těchto souborů už v této složce je: ${names}. Nahradit je?', ), 
			'operation.export.replaceConfirm' => 'Nahradit',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Tento soubor se nepodařilo vytvořit:', few: 'Tyto soubory se nepodařilo vytvořit:', other: 'Tyto soubory se nepodařilo vytvořit:', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Exportován ${n} soubor do ${path}', few: 'Exportovány ${n} soubory do ${path}', other: 'Exportováno ${n} souborů do ${path}', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Exportován ${n} soubor: ${path}', few: 'Exportovány ${n} soubory: ${path}', other: 'Exportováno ${n} souborů: ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Sdílen ${n} soubor', few: 'Sdíleny ${n} soubory', other: 'Sdíleno ${n} souborů', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Stažen ${n} soubor', few: 'Staženy ${n} soubory', other: 'Staženo ${n} souborů', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'Export selhal: ${error}',
			'operation.export.stash.needsEmailTitle' => 'Nejprve přidejte e-mailovou adresu',
			'operation.export.stash.needsEmailBody' => 'Ham2K File Stash posílá vaše soubory na e-mailovou adresu vašeho účtu LoFi a stejnou adresou se přihlašujete na stash.ham2k.net. Váš účet zatím potvrzenou adresu nemá — přidejte ji v Nastavení › Synchronizace v cloudu.',
			'operation.export.stash.openSyncSettings' => 'Otevřít synchronizaci v cloudu',
			'operation.export.stash.replaceTitle' => 'Nedávná úschovna bude nahrazena',
			'operation.export.stash.replaceBody' => ({required Object name}) => 'Odeslali jste „${name}“ před méně než 6 hodinami a zatím nebylo staženo. Bezplatné účty mohou mít najednou pouze jednu úschovnu, takže odesláním ji teď nahradíte.',
			'operation.export.stash.replaceConfirm' => 'Přesto odeslat',
			'operation.export.stash.failedTitle' => 'Nepodařilo se odeslat do Ham2K File Stash',
			'operation.export.stash.sentTitle' => 'Odesláno do Ham2K File Stash',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Tento soubor můžete získat návštěvou **[stash.ham2k.net](https://stash.ham2k.net)** v libovolném prohlížeči.', few: 'Tyto soubory můžete získat návštěvou **[stash.ham2k.net](https://stash.ham2k.net)** v libovolném prohlížeči.', other: 'Tyto soubory můžete získat návštěvou **[stash.ham2k.net](https://stash.ham2k.net)** v libovolném prohlížeči.', ), 
			'operation.export.stash.mayHaveArrived' => 'Úschovna neodpověděla — soubor možná přesto dorazil. Před dalším odesláním zkontrolujte stash.ham2k.net',
			'operation.export.stash.notSent' => 'neodesláno',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Tento soubor nedorazil:', few: 'Tyto ${n} soubory nedorazily:', other: 'Těchto ${n} souborů nedorazilo:', ), 
			'operation.export.stash.emailOffer' => 'Nebo vám pro vaše pohodlí můžeme poslat e-mail s přímým odkazem.',
			'operation.export.stash.emailMe' => 'Poslat mi odkaz e-mailem',
			'operation.export.stash.emailSent' => 'Poslali jsme vám e-mailem odkaz ke stažení.',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'E-mail se nepodařilo odeslat: ${error}',
			'operation.export.stash.freeTier' => 'Bezplatné účty mohou mít najednou pouze jednu úschovnu. Předplatitelé jich mohou mít, kolik chtějí.',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Odeslán ${n} soubor do Ham2K File Stash (stash.ham2k.net)', few: 'Odeslány ${n} soubory do Ham2K File Stash (stash.ham2k.net)', other: 'Odesláno ${n} souborů do Ham2K File Stash (stash.ham2k.net)', ), 
			'operation.export.push.title' => 'Synchronizace a odeslání do služeb',
			'operation.export.push.pushOnlyTitle' => 'Odeslání do služeb',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} QSO k odeslání', few: '${n} QSO k odeslání', other: '${n} QSO k odeslání', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} k odstranění', few: '${n} k odstranění', other: '${n} k odstranění', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} QSO k odeslání do ${destination}', few: '${n} QSO k odeslání do ${destination}', other: '${n} QSO k odeslání do ${destination}', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Odesláno ${n} QSO', few: 'Odeslána všechna ${n} QSO', other: 'Odesláno všech ${n} QSO', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Odesláno ${n} QSO do ${destination}', few: 'Odeslána všechna ${n} QSO do ${destination}', other: 'Odesláno všech ${n} QSO do ${destination}', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Odesláno ${n} QSO', few: 'Odeslána ${n} QSO', other: 'Odesláno ${n} QSO', ), 
			'operation.export.push.nothingToSend' => 'Nic k odeslání',
			'operation.export.push.done' => 'Hotovo',
			'operation.export.push.pending' => ({required Object count}) => 'Čekající: ${count}',
			'operation.export.push.completed' => ({required Object count}) => 'Dokončené: ${count}',
			'operation.export.push.button' => 'Odeslat',
			'operation.export.push.buttonFor' => ({required Object name}) => 'Odeslat: ${name}',
			'operation.export.push.progress' => ({required Object done, required Object total}) => 'Odesílání ${done} z ${total}…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} selhalo: ${error}', few: '${n} selhala, první chyba: ${error}', other: '${n} selhalo, první chyba: ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => 'Odeslání selhalo: ${error}',
			'operation.export.push.timedOut' => 'Služba odpovídala příliš dlouho, takže se odesílání zastavilo. Pro dokončení odešlete znovu.',
			'operation.export.push.loadFailed' => ({required Object error}) => 'Nepodařilo se zkontrolovat služby: ${error}',
			'operation.export.push.checkFailed' => 'Nepodařilo se zkontrolovat',
			'operation.export.push.review' => 'Zkontrolovat',
			'operation.export.push.reviewFor' => ({required Object name}) => 'Zkontrolovat QSO, která služba ${name} nepřijala',
			'operation.export.push.reviewNotKept' => 'Z neočekávaných důvodů se nepodařilo připravit seznam chyb a dalších problémů k projití. Zkuste to znovu dalším odesláním.',
			'operation.spots.empty' => 'Vašim filtrům neodpovídají žádné spoty',
			'operation.spots.disabledNoLocal' => 'Spoty jsou pro tuto operaci vypnuté, žádné ručně zadané',
			'operation.spots.disabledLocalOff' => 'Spoty jsou pro tuto operaci vypnuté, povolte Místní spoty v Nastavení › Spotování',
			'operation.spots.error' => ({required Object error}) => 'Nepodařilo se načíst spoty: ${error}',
			'operation.spots.unknownBand' => 'Jiné',
			'operation.spots.auto' => 'Automaticky',
			'operation.spots.autoValue' => ({required Object value}) => 'Automaticky (nyní ${value})',
			'operation.spots.valueAuto' => ({required Object value}) => '${value} (auto)',
			'operation.spots.any' => 'Libovolné',
			'operation.spots.allBands' => 'Všechna pásma',
			'operation.spots.allModes' => 'Všechny módy',
			'operation.spots.phoneAndCw' => 'Fónie a CW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} spot', few: '${count} spoty', other: '${count} spotů', ), 
			'operation.spots.spotsCountFiltered' => ({required Object count, required Object total}) => 'Zobrazeno ${count} z ${total} spotů',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Obnovte pro zobrazení ${count} změny', few: 'Obnovte pro zobrazení ${count} změn', other: 'Obnovte pro zobrazení ${count} změn', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} min',
			'operation.spots.callsOfNote' => 'Zajímavé značky',
			'operation.spots.yourSpots' => 'Vaše spoty',
			'operation.spots.picks' => 'Výběr asistentů',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} spot skryt (${names})', few: '${count} spoty skryty (${names})', other: '${count} spotů skryto (${names})', ), 
			'operation.spots.showHidden' => 'Zobrazit',
			'operation.spots.hideHidden' => 'Skrýt',
			'operation.spots.allSpots' => 'Všechny spoty',
			'operation.spots.continents.af' => 'Afrika',
			'operation.spots.continents.as' => 'Asie',
			'operation.spots.continents.eu' => 'Evropa',
			'operation.spots.continents.na' => 'Severní Amerika',
			'operation.spots.continents.oc' => 'Oceánie',
			'operation.spots.continents.sa' => 'Jižní Amerika',
			'operation.spots.continents.an' => 'Antarktida',
			'operation.spots.filters.title' => 'Filtrovat spoty',
			'operation.spots.filters.band' => 'Pásmo',
			'operation.spots.filters.mode' => 'Mód',
			'operation.spots.filters.age' => 'Stáří',
			'operation.spots.filters.sources' => 'Zdroje',
			'operation.spots.filters.continent' => 'Kontinent',
			'operation.spots.filters.sorting' => 'Řazení',
			'operation.spots.filters.sortByTime' => 'Podle času',
			'operation.spots.filters.sortByFrequency' => 'Podle frekvence',
			'operation.spots.filters.sortByWanted' => 'Nejžádanější',
			'operation.spots.filters.groupByBand' => 'Seskupit podle pásma',
			'operation.spots.filters.groupCallsWithNotes' => 'Seskupit značky s poznámkami',
			'operation.spots.filters.alertingOnly' => 'Jen spoty s upozorněním',
			'operation.spots.filters.sourceNoReply' => 'Bez odpovědi',
			'operation.spots.filters.sourceError' => 'Chyba',
			'operation.spots.filters.sourceLocal' => 'Zadané zde',
			'operation.spots.unavailableTitle' => 'Spoty nejsou k dispozici',
			'operation.spots.unavailableText' => ({required Object sources}) => 'Bez odpovědi od ${sources}.',
			'operation.spots.failedTitle' => 'Chyba zdroje spotů',
			'operation.spots.failedText' => ({required Object sources}) => 'Chyba od ${sources}.',
			'operation.spots.slideLogIt' => 'Zalogovat',
			'operation.spots.slideIgnore' => 'Ignorovat',
			'operation.spots.slideRestore' => 'Obnovit',
			'operation.spots.logConflict.title' => 'Panel logování je zaneprázdněný',
			'operation.spots.logConflict.editingBody' => 'Upravujete zalogované spojení. Zalogovat místo toho tento spot, nebo se vrátit a dokončit úpravu?',
			'operation.spots.logConflict.composingBody' => 'Začali jste zadávat spojení. Zalogovat místo toho tento spot, nebo se vrátit a dokončit, co jste psali?',
			'operation.spots.logConflict.goBack' => 'Vrátit se',
			'operation.spots.logConflict.clearAndLog' => 'Vymazat a zalogovat spot',
			'operation.import.integrationsTitle' => 'Integrace',
			'operation.import.integrationSettingsButton' => ({required Object title}) => 'Nastavení ${title}',
			'operation.import.manageIntegrationExtensions' => 'Spravovat integrační rozšíření…',
			'operation.import.importAdifAction' => 'Importovat QSO z ADIF',
			'operation.import.protocolStatusReceiving' => 'Data se přijímají',
			'operation.import.protocolStatusNoData' => 'V poslední době nepřišla žádná data',
			'operation.import.protocolBindError' => ({required Object error}) => 'Nepodařilo se spustit naslouchání: ${error}',
			'operation.import.protocolPortShared' => 'Port používá jiná aplikace',
			'operation.import.captureFailed' => ({required Object error}) => 'Příchozí QSO se nepodařilo uložit, ukládání se opakuje: ${error}',
			'operation.import.listenFor' => ({required Object program}) => 'Naslouchat programu ${program}',
			'operation.import.listenerOffer' => ({required Object program}) => 'Nainstalujte jeho rozšíření a zachytávejte QSO, která loguje ${program}',
			'operation.import.heardSectionTitle' => 'Naslouchání QSO',
			'operation.import.senderThisComputer' => 'Tento počítač',
			'operation.import.senderNetwork' => 'Síť',
			'operation.import.senderNothingHeard' => 'Zatím nic',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name} (${address})',
			'operation.import.thisDeviceNoAddress' => '(tento počítač není v žádné síti)',
			'operation.import.senderApps' => ({required Object apps, required Object address}) => '${apps} na ${address}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => '${apps} na tomto počítači',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => '${apps} v síti',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} QSO přidáno', few: '${count} QSO přidána', other: '${count} QSO přidáno', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} QSO čeká', few: '${count} QSO čekají', other: '${count} QSO čeká', ), 
			'operation.import.senderAddToOperation' => 'Přidat do operace',
			'operation.import.senderAddToChasing' => 'Přidat do lovu',
			'operation.import.senderStopAdding' => 'Přestat přidávat',
			'operation.import.stationMismatch' => ({required Object call}) => 'Zalogováno jako ${call}, ne jako stanice této operace',
			'operation.import.stationMismatchChasing' => ({required Object call}) => 'Zalogováno jako ${call}, ne jako stanice pro lov',
			'operation.import.discardAction' => 'Zahodit',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} nové QSO z ${programs}', few: '${count} nová QSO z ${programs}', other: '${count} nových QSO z ${programs}', ), 
			'operation.import.gapDialogTitle' => 'Zahrnout dřívější záznamy?',
			'operation.import.gapDialogBody' => ({required Object count}) => 'Dříve, před výpadkem dat, bylo zachyceno ještě ${count} QSO. Zahrnout i je?',
			'operation.import.gapDialogRecentOnly' => 'Jen ty nedávné',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => 'Zahrnout všech ${count}',
			'map.outlineIssue.link' => 'Problémy?',
			'map.outlineIssue.title' => 'Nahlásit problém s obrysem',
			'map.outlineIssue.reference' => 'Který obrys',
			'map.outlineIssue.severity' => 'Jak vážné to je?',
			'map.outlineIssue.minor' => 'Drobnost',
			'map.outlineIssue.major' => 'Velký problém',
			'map.outlineIssue.explanation' => 'Co je na něm špatně?',
			'map.outlineIssue.explanationHint' => 'Co obrys zachycuje špatně a kde',
			'map.outlineIssue.send' => 'Odeslat',
			'map.outlineIssue.sending' => 'Odesílání hlášení — děkujeme',
			'map.outlineIssue.copy' => 'Kopírovat hlášení',
			'map.outlineIssue.notSent' => 'Hlášení se nepodařilo odeslat',
			'map.outlineIssue.copied' => 'Hlášení zkopírováno',
			'map.outlineIssue.notCopied' => 'Hlášení se nepodařilo zkopírovat',
			'map.outlinesDisclaimer' => 'Obrysy jsou pouze orientační. Ověřte si vše sami!',
			'map.outlinesCredit' => ({required Object sources}) => 'Obrysy: ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => 'Hranice: ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => 'Zařízení: ${sources}',
			'map.fullCredits' => 'Úplné zdroje dat',
			'map.fewerCredits' => 'Méně zdrojů',
			'map.emptyState' => 'Zatím žádné polohy QSO.\nZde se zobrazí QSO s lokátorem, státem nebo zemí.',
			'map.unavailable' => 'Mapa teď není k dispozici.',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH: ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => 'Plochá',
			'map.globe' => 'Glóbus',
			'map.zoomIn' => 'Přiblížit',
			'map.zoomOut' => 'Oddálit',
			'map.resetNorth' => 'Otočit severem nahoru',
			'map.postcard.button' => 'Pohlednice z operace',
			'map.postcard.title' => ({required Object title}) => 'Pohlednice pro ${title}',
			'map.postcard.portrait' => 'Na výšku',
			'map.postcard.landscape' => 'Na šířku',
			'map.postcard.square' => 'Čtverec',
			'map.postcard.save' => 'Uložit…',
			'map.postcard.download' => 'Stáhnout',
			'map.postcard.share' => 'Sdílet',
			'map.postcard.copy' => 'Kopírovat',
			'map.postcard.copied' => 'Zkopírováno do schránky',
			'map.postcard.saved' => ({required Object path}) => 'Uloženo do ${path}',
			'map.postcard.downloaded' => ({required Object name}) => 'Staženo: ${name}',
			'map.postcard.savedMany' => ({required Object path, required Object count}) => 'Do ${path} uloženo obrázků: ${count}',
			'map.postcard.savedFiles' => ({required Object names}) => 'Uloženo: ${names}',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error} — už uloženo: ${names}',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${error} — první strana už byla uložena', few: '${error} — první ${count} strany už byly uloženy', other: '${error} — prvních ${count} stran už bylo uloženo', ), 
			'map.postcard.saveToPhotos' => 'Uložit do Fotek',
			'map.postcard.saveToGallery' => 'Uložit do Galerie',
			'map.postcard.saveToFiles' => 'Uložit do Souborů…',
			'map.postcard.savedToPhotos' => 'Uloženo do Fotek',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => 'Do Fotek uloženo obrázků: ${count}',
			'map.postcard.savedToGallery' => 'Uloženo do galerie',
			'map.postcard.savedManyToGallery' => ({required Object count}) => 'Do galerie uloženo obrázků: ${count}',
			'map.postcard.photosDenied' => 'Přístup k Fotkám je pro tuto aplikaci vypnutý — povolte v Nastavení „Pouze přidávat fotky“',
			'map.postcard.photosRestricted' => 'Přidávání do Fotek je v tomto zařízení omezeno funkcí Čas u obrazovky nebo profilem zařízení',
			'map.postcard.downloadedMany' => ({required Object count}) => 'Stahování obrázků (${count}) — pokud se prohlížeč zeptá, povolte to',
			'map.postcard.mapLeftOut' => 'Mapa se nenačetla, proto byla vynechána',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome} — mapa se nenačetla, proto byla vynechána',
			'map.postcard.continued' => ({required Object title}) => '${title} (pokračování)',
			'map.postcard.previousPage' => 'Předchozí strana',
			'map.postcard.nextPage' => 'Další strana',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => 'Strana ${page} z ${count}',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} Q', few: '${count} Qs', other: '${count} Qs', ), 
			'map.postcard.options' => 'Možnosti pohlednice',
			'map.postcard.bandLegend' => 'Zobrazit legendu pásem',
			'map.postcard.grayline' => 'Zobrazit šedou linii',
			'map.postcard.sectionsAndOrder' => 'Sekce souhrnu a jejich pořadí',
			'map.postcard.sectionDays' => 'Jednotlivé dny',
			'map.postcard.reset' => 'Obnovit výchozí',
			'map.postcard.failed' => ({required Object error}) => 'Pohlednici se nepodařilo vytvořit: ${error}',
			'map.postcard.mapNotReady' => 'Mapa se nedonačetla. Zkontrolujte připojení a zkuste to znovu.',
			'map.postcard.saveFailed' => ({required Object error}) => 'Pohlednici se nepodařilo uložit: ${error}',
			'map.postcard.copyFailed' => 'Obrázek se nepodařilo vložit do schránky. Zkuste to znovu.',
			'map.postcard.shareFailed' => 'Pohlednici se nepodařilo sdílet. Zkuste to znovu.',
			'map.postcard.fileName' => 'pohlednice',
			'mapsView.title' => 'Mapy',
			'mapsView.searchHint' => 'Hledat parky, vrcholy a další',
			'mapsView.activities' => 'Aktivity',
			'mapsView.layers' => 'Vrstvy',
			'mapsView.baseMap' => 'Podkladová mapa',
			'mapsView.satellite' => 'Satelit (Esri)',
			'mapsView.facilities' => 'Zařízení parků',
			'mapsView.boundaries' => 'Hranice',
			'mapsView.currentLocation' => 'Aktuální poloha',
			'mapsView.noMatches' => ({required Object text}) => 'Výrazu „${text}“ nic neodpovídá',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} reference v ${where}', few: '${count} reference v ${where}', other: '${count} referencí v ${where}', ), 
			'mapsView.startOperation' => 'Zahájit operaci s těmito referencemi',
			'activitiesView.title' => 'Aktivity',
			'activitiesView.activitiesCountZero' => 'Nevybrány žádné aktivity',
			'activitiesView.activitiesCountOne' => '1 aktivita',
			'activitiesView.activitiesCountOther' => ({required Object count}) => 'Aktivity: ${count}',
			'activitiesView.empty' => 'Zatím žádné aktivity — přidejte nějakou v části Návrhy a hledání níže',
			'activitiesView.removeActivity' => 'Odstranit',
			'activitiesView.openReferenceLink' => ({required Object name}) => 'Otevřít ${name}',
			'activitiesView.editActivity' => 'Upravit aktivitu',
			'activitiesView.chooseLocation' => 'Vyberte, ve které z jejích poloh jste',
			'activitiesView.changeLocation' => ({required Object location}) => 'V ${location}. Změnit polohu',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${location} (z ${count} polohy)', few: '${location} (z ${count} poloh)', other: '${location} (z ${count} poloh)', ), 
			'activitiesView.manageExtensions' => 'Spravovat rozšíření',
			'activitiesView.manage' => 'Spravovat',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'Typy aktivit: ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'Typy aktivit: ${first} a ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'Typy aktivit: ${first}, ${second} a další (${more})',
			'activitiesView.reference' => 'Reference',
			'activitiesView.invalidReference' => 'Neplatná',
			'activitiesView.duplicateReference' => 'Už přidána',
			'activitiesView.gpsOrReference.title' => 'Kterou polohu máme použít?',
			'activitiesView.gpsOrReference.body' => ({required Object distance, required Object ref}) => 'Vaše poloha z GPS je ${distance} od ${ref}',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object distance, required Object other}) => '${ref} je ${distance} od ${other}',
			'activitiesView.gpsOrReference.gps' => 'Poloha z GPS',
			'activitiesView.gpsOrReference.currentGps' => 'Aktuální poloha z GPS',
			'activitiesView.gpsOrReference.liveGps' => 'Průběžná poloha z GPS',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => 'Nyní ${grid} — aktualizuje se každých 5 minut',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'Průběžnou polohu z GPS se nepodařilo změnit',
			'activitiesView.searchHint' => 'Hledat podle názvu, reference nebo čehokoli jiného…',
			'activitiesView.noSuggestions' => 'Žádné shody',
			'activitiesView.noSuggestionsHint' => 'Hledejte výše podle názvu nebo čísla reference',
			'activitiesView.noSuggestionsExample' => '(například ‚trail‘ nebo ‚4556‘)',
			'activitiesView.allOptions' => 'Typy aktivit',
			'activitiesView.determiningLocation' => 'Zjišťování aktuální polohy…\nČeká se na zaměření GPS kvůli hledání referencí v okolí',
			'activitiesView.locationUnavailableTitle' => 'Údaje o poloze nejsou k dispozici',
			'activitiesView.locationDeniedTitle' => 'Oprávnění k poloze zamítnuto',
			'activitiesView.locationBlockedTitle' => 'Oprávnění k poloze zablokováno',
			'activitiesView.noNearbyReason' => 'Nelze určit reference v okolí',
			'activitiesView.locationManualHint' => ({required Object icon}) => 'Klepněte na ${icon} a zadejte polohu ručně,\nnebo hledejte reference podle názvu',
			'activitiesView.locationGrantAction' => 'Povolit přístup k poloze',
			'activitiesView.locationSettingsAction' => 'Otevřít Nastavení',
			'activitiesView.locationSettingsUnavailable' => 'Povolte přístup k poloze v nastavení systému',
			'activitiesView.locationGrantRefused' => 'Stále bez polohy — systém to znovu odmítl',
			'activitiesView.searchUnavailableTitle' => 'Hledání aktivit není k dispozici',
			'activitiesView.searchUnavailableReason' => 'Některé rozšíření aktivit nedokázalo na hledání odpovědět. Zkuste to za chvíli znovu.',
			'activitiesView.emptySheet' => 'Přidejte nějakou pomocí návrhů a hledání níže',
			'activitiesView.exports' => 'Exporty',
			'activitiesView.exportLogs' => 'Exportovat logy',
			'activitiesView.tools' => 'Nástroje',
			'activitiesView.toolsTitle' => 'Nástroje operace',
			'activitiesView.operationDetails' => 'Podrobnosti operace',
			'activitiesView.share' => 'Sdílet',
			'activitiesView.shareOperation' => 'Sdílet operaci…',
			'activitiesView.sharingOperation' => 'Sdílení…',
			'activitiesView.sharedOperation' => 'Sdílená operace',
			'activitiesView.operatorTitle' => 'Operátor',
			'activitiesView.joinCode' => 'Kód pro připojení',
			'activitiesView.joinCodeHint' => 'Ostatní se mohou k této operaci připojit pomocí tohoto kódu',
			'activitiesView.joinCodeNotSynced' => 'Zatím nesynchronizováno',
			'activitiesView.joinCodeWaiting' => 'Kód se zobrazí, jakmile se toto zařízení synchronizuje.',
			'activitiesView.newJoinCode' => 'Nový kód',
			'activitiesView.copyJoinCode' => 'Kopírovat kód',
			'activitiesView.copiedJoinCode' => 'Kód pro připojení zkopírován',
			'activitiesView.sharingAutoAdmit' => 'Přijímat všechny nové žádosti s rolí „Čtenář“',
			'activitiesView.sharingAutoAdmitOn' => 'Kdokoli s kódem pro připojení je bez ptaní přidán s rolí „Čtenář“',
			'activitiesView.sharingAutoAdmitOff' => 'Každého člena je nutné schválit ručně',
			'activitiesView.shareFailed' => 'Tuto operaci se nepodařilo sdílet',
			'activitiesView.sharingRequests' => 'Žádosti',
			'activitiesView.sharingMembers' => 'Členové',
			'activitiesView.sharingRemoved' => 'Odstranění',
			'activitiesView.sharingDevice' => ({required Object id}) => 'Zařízení č. ${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'Zařízení č. ${id} - ${name}',
			'activitiesView.sharingViewer' => 'Čtenář',
			'activitiesView.sharingLogger' => 'Zapisovatel',
			'activitiesView.sharingEditor' => 'Editor',
			'activitiesView.sharingManager' => 'Správce',
			'activitiesView.sharingDecline' => 'Odmítnout',
			'activitiesView.sharingRemove' => 'Odstranit',
			'activitiesView.sharingLetBackIn' => 'Pustit zpět',
			'activitiesView.sharingRefusedTitle' => 'Člen nebyl změněn',
			'activitiesView.sharingRefusedText' => 'Dříve padlo jiné rozhodnutí o tomto členovi.',
			'activitiesView.archive' => 'Archivovat',
			'activitiesView.deleteOperation' => 'Smazat operaci',
			'activitiesView.undeleteOperation' => 'Obnovit operaci',
			'activitiesView.alreadySelected' => 'Už vybráno',
			'activitiesView.selected' => 'Vybráno',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} z ${count}',
			'activitiesView.previousPick' => 'Předchozí shoda',
			'activitiesView.nextPick' => 'Další shoda',
			'activitiesView.retiredReference' => 'Vyřazená',
			'activitiesView.enableExtension' => ({required Object name}) => 'Povolit ${name}',
			'activitiesView.enableExtensionHint' => 'Toto rozšíření odpovídá vašemu hledání, ale teď není zapnuté',
			'activitiesView.enableExtensionForRefHint' => 'Toto rozšíření obsluhuje jednu z referencí této operace, ale teď není zapnuté',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} neběží',
			'activitiesView.extensionNotRunningHint' => 'Toto rozšíření bylo vypnuto, další informace najdete v Nastavení rozšíření',
			'activitiesView.installExtension' => ({required Object name}) => 'Nainstalovat ${name}',
			'activitiesView.installExtensionHint' => 'Toto rozšíření odpovídá vašemu hledání, ale není nainstalováno',
			'activitiesView.onlyCatalogMatches' => 'Žádné shody\nNěkterá rozšíření v katalogu mohou mít výsledky.\nNainstalujte je v části Typy aktivit níže.',
			'activitiesView.setupUnavailable' => 'Nastavení této aktivity se nepodařilo načíst — zkuste to znovu přes Spravovat',
			'activitiesView.controlsUnavailableTitle' => 'Ovládací prvky aktivit nejsou k dispozici',
			'activitiesView.controlsUnavailableReason' => 'Vaše reference jsou v bezpečí, ale jejich úprava teď není k dispozici.',
			'activitiesView.controlsUnavailableRetry' => 'Zkusit znovu',
			'activitiesView.onlyDisabledMatches' => 'Žádné shody\nNěkterá dostupná rozšíření mohou mít výsledky.\nPovolte je v části Typy aktivit níže.',
			'activitiesView.onlyNotRunningMatches' => 'Žádné shody\nNěkterá rozšíření, která mohou mít výsledky, neběží.\nViz Typy aktivit níže.',
			'activitiesView.mapToggle' => 'Mapa',
			'activitiesView.searchToggle' => 'Hledat',
			'activitiesView.addToOperation' => 'Přidat do operace',
			'activitiesView.addToOperationShort' => 'Přidat do op.',
			'activitiesView.mapEmptyState' => 'Žádné výsledky k zobrazení na mapě',
			'activitiesView.mapEmptyStateHint' => 'Přepněte zpět na seznam, nebo hledejte něco jiného',
			'activitiesView.integrations' => 'Integrace',
			'loggingControls.timeUtc' => 'Čas (UTC)',
			'loggingControls.timeInvalid' => 'Neplatný čas: zadejte ho jako 0802 nebo 08:02',
			'loggingControls.dateInvalid' => 'Neplatné datum: zadejte ho jako 2026-12-12 nebo 20261212',
			'loggingControls.date' => 'Datum',
			'loggingControls.now' => 'Nyní',
			'loggingControls.manualTimeSettings' => 'Ruční čas',
			'loggingControls.manualTimeIncrement' => 'Přírůstek na QSO',
			'loggingControls.manualTimeIncrementNone' => 'Žádný',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} minuta', few: '${count} minuty', other: '${count} minut', ), 
			'loggingControls.frequency' => 'Frekvence',
			'loggingControls.mode' => 'Mód',
			'loggingControls.theirCall' => 'Značka protistanice',
			'loggingControls.noteField' => 'Poznámka',
			'loggingControls.todoField' => 'Úkol',
			'loggingControls.sent' => 'Odesláno',
			'loggingControls.rcvd' => 'Přijato',
			'loggingControls.more' => 'Více',
			'loggingControls.revert' => 'Vrátit zpět',
			'loggingControls.undoDelete' => 'Vrátit smazání',
			'loggingControls.restore' => 'Obnovit',
			'loggingControls.wipe' => 'Vymazat',
			'loggingControls.undo' => 'Zpět',
			'loggingControls.pendingDeleteTapWarning' => 'Klepněte na koš ještě jednou a QSO se smaže',
			'loggingControls.pendingDeleteClickWarning' => 'Klikněte na koš ještě jednou a QSO se smaže',
			'loggingControls.deletedQsoWarning' => 'Smazané QSO',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'Klepněte na koš ještě jednou a smažete tuto položku (${kind})',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'Klikněte na koš ještě jednou a smažete tuto položku (${kind})',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => 'Smazáno: ${kind}',
			'loggingControls.timeControl' => 'Čas',
			'loggingControls.radioControl' => 'Rádio',
			'loggingControls.powerControl' => 'Výkon',
			'loggingControls.notesControl' => 'Poznámky',
			'loggingControls.operatorControl' => 'Operátor',
			'loggingControls.operatorField' => 'Operátor',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} značka', few: '${count} značky', other: '${count} značek', ), 
			'loggingControls.editStationCalls' => 'Upravit seznam',
			'loggingControls.stationCallsTitle' => 'Volací značky stanice',
			'loggingControls.stationCallsHint' => 'Značky přidané zde platí od příštího spojení. Značka odstraněná zde si ponechá spojení, která už pod ní byla zalogována.',
			'loggingControls.stationCallsAdd' => 'Přidat volací značku',
			'loggingControls.stationCallsAddButton' => 'Přidat',
			'loggingControls.stationCallsRemove' => ({required Object call}) => 'Odstranit ${call}',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'Nepodařilo se změnit operátora nebo značky stanice: ${error}',
			'loggingControls.power' => 'Výkon',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'Ovládací prvky logování',
			'loggingControls.spottingControl' => 'Spotování',
			'loggingControls.spottingSelfControl' => 'Self-spotting',
			'loggingControls.spotSelfAt' => ({required Object freq}) => 'Self-spot na ${freq}',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => 'Spotnout ${call} na ${freq}',
			'loggingControls.spotTooLate' => ({required Object call}) => 'Příliš pozdě ke spotnutí ${call}',
			'loggingControls.spotNoFreq' => 'Nejprve nastavte frekvenci ke spotnutí',
			'loggingControls.selfSpotDisabled' => 'Self-spot vypnut',
			'loggingControls.spotComment' => 'Komentář',
			'loggingControls.spottingAutoControl' => 'Automatický respot',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => 'Znovu spotnout každých ${minutes} min',
			'loggingControls.spotAutoNext' => ({required Object time}) => 'Auto za ${time}. Zastavit?',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => 'Auto za ${minutes} min',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => 'Auto za ${seconds} s',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => 'Auto za ${seconds}',
			'loggingControls.spotAutoNotStarted' => 'Automatický respot nebyl spuštěn: spot se neodeslal',
			'loggingControls.spotAutoMoved' => 'Automatický respot nebyl spuštěn: během spotování se změnila frekvence',
			'loggingControls.spotAutoStopped' => 'Automatický respot zastaven',
			'loggingControls.spotAutoLeftFreq' => 'Automatický respot zastaven: frekvence se změnila',
			'loggingControls.spotAutoNoFreq' => 'Automatický respot zastaven: rádio nehlásí žádnou frekvenci',
			'loggingControls.spotBusy' => 'Ještě se odesílá jiný spot',
			'loggingControls.bandOrFreqRequired' => 'Před logováním nastavte frekvenci nebo pásmo',
			'loggingControls.modeRequired' => 'Před logováním vyberte mód',
			'loggingControls.localSpotNeedsFrequency' => 'Místní spot potřebuje frekvenci',
			'loggingControls.localSpotNeedsLiveTime' => 'Místní spoty lze vytvářet jen při aktuálním čase',
			'loggingControls.localSpotsOff' => 'Místní spoty jsou vypnuté v Nastavení › Spotování',
			'loggingControls.incompleteExchange' => ({required Object fields}) => 'Vyplňte ${fields}, nebo napište ? tam, kde jste nezachytili',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => 'Vyplňte ${fields}, nebo napište ? tam, kde jste nezachytili. Shift+Enter zaloguje spojení tak, jak je',
			'loggingControls.missingBand' => 'Bez pásma',
			'loggingControls.missingMode' => 'Bez módu',
			'loggingControls.saveFailed' => ({required Object error}) => 'Nepodařilo se uložit: ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => 'Nepodařilo se smazat: ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => 'Spojení s ${call} nezalogováno. ${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => 'Spojení s ${call} nezalogováno',
			'loggingControls.slideNoCall' => 'Spot nezalogován: nemá volací značku',
			'loggingControls.slideEditOpen' => 'Jedno spojení je otevřené k úpravám',
			'loggingControls.slideEntryInProgress' => 'Panel logování obsahuje rozepsaný záznam',
			'loggingControls.info.noQsos' => 'Zatím žádná QSO… Vzhůru do éteru!',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSO',
			'loggingControls.info.qsosInTime' => ({required Object count, required Object time}) => '${count} za ${time}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/h',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate} (pozastaveno ${paused}, aktivně ${active})',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/den',
			'loggingControls.info.sinceLast' => ({required Object time}) => '${time} od posledního',
			'loggingControls.info.ratePer10' => ({required Object rate}) => '${rate} Q/h za posledních 10',
			'loggingControls.info.ratePer100' => ({required Object rate}) => '${rate} Q/h za posledních 100',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '${distance} k',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) k',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) k',
			'loggingControls.info.distanceAway' => ({required Object distance}) => '${distance} daleko',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) daleko',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) daleko',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer}: ${notice}',
			'loggingControls.info.noticeDupe' => 'Duplicita!',
			'loggingControls.info.noticeNewBand' => 'Nové pásmo',
			'loggingControls.info.noticeNewMode' => 'Nový mód',
			'loggingControls.info.noticeNewDXCC' => 'Nové DXCC',
			'loggingControls.info.noticeNewState' => 'Nový stát',
			'loggingControls.info.noticeNewProvince' => 'Nová provincie',
			'loggingControls.info.noticeNewDay' => 'Nový den',
			'loggingControls.info.noticeNewRef' => 'Nová reference',
			'loggingControls.info.noticeNewMult' => 'Nový multiplikátor',
			'loggingControls.info.noticeNewZone' => 'Nová zóna',
			'loggingControls.info.noticeInvalidMode' => 'Špatný mód',
			'loggingControls.info.noticeInvalidBand' => 'Špatné pásmo',
			'loggingControls.info.noticeInvalidCategory' => 'Nelze navázat',
			'loggingControls.info.noticeOverTime' => 'Čas vypršel',
			'loggingControls.info.noticeWorkedBefore' => 'Už v logu',
			'loggingControls.info.noticeNewPark' => 'Nový park',
			'loggingControls.info.noticeNewSection' => 'Nová sekce',
			'loggingControls.info.noticeBonusStation' => 'Bonusová stanice!',
			'loggingControls.info.noticeMissingExchange' => 'Chybí výměna',
			'loggingControls.info.noticeInvalidExchange' => 'Chybná výměna',
			'loggingControls.info.noticeUnknownEvent' => 'Neznámá událost',
			'loggingControls.info.noticeIncompleteCall' => 'Neúplná značka — nebodováno',
			'loggingControls.info.noticeOurGrid' => 'Nastavte náš lokátor',
			'loggingControls.info.noticeRareCounty' => 'Vzácný okres!',
			'loggingControls.info.noticeOurLocation' => 'Nastavte náš okres',
			'loggingControls.info.noticeShortGrid' => 'Lokátor je příliš krátký',
			'formChrome.untitled' => '(bez názvu)',
			'formChrome.showMore' => 'Zobrazit více',
			'formChrome.showAll' => 'Zobrazit vše',
			'formChrome.showFewer' => 'Zobrazit méně',
			'formChrome.defaults' => 'Výchozí',
			'formChrome.search' => 'Hledat',
			'formChrome.clear' => 'Vymazat',
			'formChrome.openPage' => 'Otevřít stránku',
			'formChrome.connected' => 'Připojeno',
			'formChrome.notConnected' => 'Nepřipojeno',
			'formChrome.manage' => 'Spravovat',
			'formChrome.connect' => 'Připojit',
			'formChrome.formTitle' => 'Formulář',
			'formChrome.addItem' => ({required Object label}) => 'Přidat ${label}',
			'formChrome.editItem' => ({required Object label}) => 'Upravit ${label}',
			'formChrome.multiselectStatus' => ({required Object shown, required Object total, required Object selected}) => 'Zobrazeno ${shown} z ${total} (vybráno ${selected})',
			'formChrome.validationError' => ({required Object error}) => 'Chyba ověření: ${error}',
			'formChrome.transformationError' => ({required Object error}) => 'Chyba převodu: ${error}',
			'formChrome.notANumber' => 'Není číslo',
			'formChrome.actionError' => ({required Object error}) => 'Chyba: ${error}',
			'formChrome.removeItem' => 'Smazat',
			'formChrome.deleteItemTitle' => ({required Object name}) => 'Smazat ${name}?',
			'formChrome.storageUnavailable' => 'Přihlašovací údaje nejsou k dispozici',
			'formChrome.notSaved' => 'Neuloženo: tuto změnu se nepodařilo uložit',
			'qsoEditForm.title' => 'Upravit QSO',
			'qsoEditForm.operatorCall' => 'Operátor',
			'qsoEditForm.position' => 'Pracoviště',
			'qsoEditForm.ourGrid' => 'Náš lokátor',
			'qsoEditForm.theirName' => 'Jméno',
			'qsoEditForm.theirGrid' => 'Lokátor',
			'qsoEditForm.theirState' => 'Stát',
			'qsoEditForm.band' => 'Pásmo',
			'qsoEditForm.notes' => 'Poznámky',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => 'Info protistanice',
			'qsoEditForm.sectionOur' => 'Naše info',
			'qsoEditForm.sectionNotes' => 'Poznámky',
			'qsoEditForm.theirCity' => 'Město',
			'qsoEditForm.theirCounty' => 'Okres',
			'qsoEditForm.theirEntity' => 'Entita',
			'qsoEditForm.theirCqZone' => 'CQ zóna',
			'qsoEditForm.theirItuZone' => 'ITU zóna',
			'qsoEditForm.theirArrlSection' => 'Sekce ARRL',
			'qsoEditForm.theirLat' => 'Zeměpisná šířka',
			'qsoEditForm.theirLon' => 'Zeměpisná délka',
			'qsoEditForm.theirPower' => 'Výkon protistanice',
			'qsoList.empty' => 'Zatím žádné QSO — udělejte někoho!',
			'qsoList.bandOrModeWarning' => 'Ověřte prosím, že máte správné pásmo a mód',
			'qsoList.today' => 'Dnes',
			'qsoList.yesterday' => 'Včera',
			'qsoList.tomorrow' => 'Zítra',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'Najít v logu (${shortcut})',
			'qsoList.find.menuItemNoShortcut' => 'Najít v logu',
			'qsoList.find.hint' => 'Číslo QSO nebo značka',
			'qsoList.find.noMatches' => 'Žádná shoda',
			'qsoList.find.noOperationQsos' => 'Žádné QSO v této operaci',
			'qsoList.find.noPeriodQsos' => 'Žádné QSO v tomto období',
			'qsoList.find.outsideQsosOne' => '1 QSO mimo tuto operaci',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => '${count} QSO mimo tuto operaci',
			'qsoList.find.pastQsosOne' => '1 dřívější QSO',
			'qsoList.find.pastQsosOther' => ({required Object count}) => 'Dřívější QSO: ${count}',
			'loggingPanel.stats' => 'Statistiky operace',
			'loggingPanel.scoring' => 'Bodování',
			'loggingPanel.duplicates' => 'Duplicity',
			'fyi.swrAlert' => ({required Object swr}) => 'Vysoké PSV ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'PSV ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => 'Respot za ${seconds} s',
			'fyi.spottedBy' => ({required Object spotter}) => 'Spot od ${spotter}',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => 'Spot od ${spotter} na ${freq}',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => 'Zobrazit obrázek',
			'callInfo.loadPhotoFrom' => ({required Object host}) => 'Načíst fotografii z ${host}',
			'callInfo.imageUnavailable' => 'Fotografie není k dispozici',
			'callInfo.photo' => 'Fotografie',
			'callInfo.notes' => 'Poznámky',
			'callInfo.distanceTo' => ({required Object distance}) => '${distance} k',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) k',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) k',
			'callInfo.distanceAway' => ({required Object distance}) => '${distance} daleko',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) daleko',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) daleko',
			'callInfo.awayPortable' => 'Portable',
			'callInfo.awayMobile' => 'Mobil',
			'callInfo.awayMaritimeMobile' => 'Námořní mobil',
			'callInfo.awayAeronauticalMobile' => 'Letecký mobil',
			'callInfo.awayParachuteMobile' => 'Mobil na padáku',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place} (${away})',
			'callInfo.thisOpCountOne' => '1 QSO v této operaci',
			'callInfo.thisOpCountOther' => ({required Object count}) => '${count} QSO v této operaci',
			'callInfo.otherOpsCountOne' => '1 QSO v jiných operacích',
			'callInfo.otherOpsCountOther' => ({required Object count}) => '${count} QSO v jiných operacích',
			'callInfo.andMore' => ({required Object count}) => '… a ${count} další',
			'callInfo.withCall' => ({required Object call}) => 's ${call}',
			'callInfo.fromOperation' => ({required Object where}) => 'z ${where}',
			'callInfo.history.last7days' => ({required Object n}) => '${n} za posledních 7 dní',
			'callInfo.history.today' => ({required Object n}) => '${n} dnes',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} QSO', few: '${n} QSO', other: '${n} QSO', ), 
			'settings.title' => 'Nastavení',
			'settings.language' => 'Jazyk',
			'settings.languageSystem' => ({required Object language}) => 'Podle nastavení systému (${language})',
			'settings.theme.title' => 'Režim vzhledu',
			'settings.theme.system' => 'Podle nastavení systému',
			'settings.theme.light' => 'Světlý',
			'settings.theme.dark' => 'Tmavý',
			'settings.themeDescription.system' => 'Řídí se nastavením systému',
			'settings.themeDescription.light' => 'Vždy ve světlém režimu',
			'settings.themeDescription.dark' => 'Vždy v tmavém režimu',
			'settings.fontScale' => 'Velikost písma',
			'settings.fontScaleOpts.smallestMinusMinus' => 'Nejmenší--',
			'settings.fontScaleOpts.smallestMinus' => 'Nejmenší-',
			'settings.fontScaleOpts.smallest' => 'Nejmenší',
			'settings.fontScaleOpts.smaller' => 'Menší',
			'settings.fontScaleOpts.normal' => 'Normální',
			'settings.fontScaleOpts.larger' => 'Větší',
			'settings.fontScaleOpts.largest' => 'Největší',
			'settings.fontScaleOpts.largestPlus' => 'Největší+',
			'settings.fontScaleOpts.largestPlusPlus' => 'Největší++',
			'settings.keepDeviceAwake.title' => 'Udržovat zařízení aktivní',
			'settings.keepDeviceAwake.descriptionOn' => 'Zařízení zůstává aktivní, když jste v zobrazení logování nebo probíhá synchronizace',
			'settings.keepDeviceAwake.descriptionOff' => 'Zařízení usíná jako obvykle',
			'settings.layoutDensity' => 'Hustota rozložení',
			'settings.layoutDensityOpts.auto' => 'Automatická',
			'settings.layoutDensityOpts.densest' => 'Nejhustší',
			'settings.layoutDensityOpts.dense' => 'Hustá',
			'settings.layoutDensityOpts.normal' => 'Normální',
			'settings.layoutDensityOpts.sparse' => 'Řídká',
			'settings.layoutDensityOpts.sparsest' => 'Nejřidší',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'okno je příliš nízké, používá se ${effective}',
			'settings.layoutDensityAtLimit' => 'víc to nejde',
			'settings.distanceUnits' => 'Jednotky vzdálenosti',
			'settings.distanceUnitsOpts.kilometers' => 'Kilometry',
			'settings.distanceUnitsOpts.miles' => 'Míle',
			'settings.userInterface' => 'Uživatelské rozhraní',
			'settings.logging.title' => 'Logování',
			'settings.logging.leftieMode.title' => 'Režim pro leváky',
			'settings.logging.leftieMode.descriptionOn' => 'Používá se rozložení pro leváky',
			'settings.logging.leftieMode.descriptionOff' => 'Používá se rozložení pro praváky',
			'settings.logging.countryFlags.title' => 'Vlajky zemí',
			'settings.logging.countryFlags.dx' => 'Zobrazit pouze pro DX spojení',
			'settings.logging.countryFlags.all' => 'Zobrazit vlajky pro všechna spojení',
			'settings.logging.countryFlags.none' => 'Nezobrazovat žádné vlajky',
			'settings.logging.countryFlagsDescription.dx' => 'Vlajky se zobrazují pouze pro DX spojení',
			'settings.logging.countryFlagsDescription.all' => 'Zobrazují se vlajky pro všechna spojení',
			'settings.logging.countryFlagsDescription.none' => 'Nezobrazují se žádné vlajky',
			'settings.logging.suggestDefaultOperator.title' => 'Navrhovat operátora',
			'settings.logging.suggestDefaultOperator.descriptionOn' => 'Vaše značka se nabízí jako operátor, když operace probíhá pod jinou značkou stanice',
			'settings.logging.suggestDefaultOperator.descriptionOff' => 'Operátor zůstává prázdný, dokud ho nevyplníte',
			'settings.logging.showBearing.title' => 'Zobrazit azimut',
			'settings.logging.showBearing.descriptionOn' => 'Zobrazuje se odhadovaný azimut k protistanici',
			'settings.logging.showBearing.descriptionOff' => 'Informace o azimutu se nezobrazují',
			'settings.logging.showReverseBearing.title' => 'Zobrazit také zpětný azimut',
			'settings.logging.showReverseBearing.descriptionOn' => 'Zobrazuje se také azimut od protistanice, jako „45° / 225°“',
			'settings.logging.showReverseBearing.descriptionOff' => 'Zobrazuje se pouze azimut k protistanici',
			'settings.logging.swapLoggingFields.title' => 'Prohodit pole logování',
			'settings.logging.swapLoggingFields.oursFirst' => 'Naše první',
			'settings.logging.swapLoggingFields.theirsFirst' => 'Protistanice první',
			'settings.logging.swapLoggingFields.byStyle' => 'Podle Run / S&P',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => 'Vždy se zobrazují nejprve naše pole',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => 'Vždy se zobrazují nejprve pole protistanice',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => 'Při provozu S&P se zobrazují nejprve pole protistanice',
			'settings.logging.trackOpStyle.title' => 'Sledovat styl provozu Run / S&P',
			'settings.logging.trackOpStyle.never' => 'Nikdy',
			'settings.logging.trackOpStyle.keyer' => 'Při použití klíčovače',
			'settings.logging.trackOpStyle.always' => 'Vždy',
			'settings.logging.trackOpStyleDescription.never' => 'Nesleduje se, zda jedete Run, nebo S&P',
			'settings.logging.trackOpStyleDescription.keyer' => 'Sleduje se, jakmile v operaci odvysíláte zprávu klíčovačem nebo sami zvolíte Run či S&P',
			'settings.logging.trackOpStyleDescription.always' => 'Sleduje se, zda jedete Run, nebo S&P, a zaznamenává se to u každého spojení',
			'settings.logging.alwaysShowStyle.title' => 'Vždy zobrazovat indikátor Run/S&P',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'Zobrazuje se při Run i S&P',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'Zobrazuje se jen při Run',
			'settings.logging.autoAdvanceFields.title' => 'Automatický přechod mezi poli',
			'settings.logging.autoAdvanceFields.description' => 'Po zadání úplné hodnoty přejít automaticky dál, jen u některých polí (označených *)',
			'settings.logging.defaultReport.title' => 'Výchozí report — fónie',
			'settings.logging.defaultReport.description' => 'Použije se, když u SSB, FM nebo AM zůstane Odesláno nebo Přijato prázdné',
			'settings.logging.defaultReportCW.title' => 'Výchozí report — CW a data',
			'settings.logging.defaultReportCW.description' => 'Použije se, když u CW, RTTY a dalších datových módů zůstane Odesláno nebo Přijato prázdné',
			'settings.logging.invalidReport' => ({required Object example}) => 'Neúplný report: zadejte ho číslicemi, např. ${example}',
			'settings.logging.defaultReportFT8.title' => 'Výchozí report — FT8 a módy pro slabé signály',
			'settings.logging.defaultReportFT8.description' => 'Použije se, když u FT8, FT4, JS8, Q65 a módů JT zůstane Odesláno nebo Přijato prázdné',
			'settings.logging.numbersRow.title' => 'Řada čísel',
			'settings.logging.numbersRow.description' => 'Při logování zobrazovat nad klávesnicí řadu číselných kláves',
			'settings.logging.numbersRowExtra.title' => 'Klávesa lomítka a tečky',
			'settings.logging.numbersRowExtra.description' => 'Přidá kontextovou klávesu: „/“ pro značky, „.“ pro čísla',
			'settings.logging.numbersRowVibrate.title' => 'Vibrovat při stisku klávesy',
			'settings.logging.numbersRowVibrate.description' => 'Hmatová odezva při klepnutí na číselnou klávesu',
			'settings.logging.bands' => 'Preferovaná pásma',
			'settings.logging.modes' => 'Preferované módy',
			'settings.catServer.title' => 'CAT server',
			'settings.catServer.description' => 'Umožňuje jiným aplikacím (WSJT-X, logovacím programům atd.) ovládat rádio přes Ham2K Power Logger.',
			'settings.catServer.protocol' => 'Protokol',
			'settings.catServer.protocolOpts.off' => 'Vypnuto',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'Port',
			'settings.catServer.openAccess' => 'Otevřený přístup',
			'settings.catServer.openAccessOn' => 'Připojit se může libovolný počítač v místní síti.',
			'settings.catServer.openAccessOff' => 'Připojit se mohou pouze aplikace na tomto počítači.',
			'settings.catServer.allowTransmit' => 'Povolit aplikacím vysílat',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'Aplikace mohou klíčovat PTT rádia, vždy nejvýše ${minutes} min v kuse.',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'Aplikace na libovolném počítači v místní síti mohou klíčovat PTT rádia, vždy nejvýše ${minutes} min v kuse.',
			'settings.catServer.allowTransmitOff' => 'Aplikace nemohou rádio klíčovat. Použijte VOX nebo jejich vlastní nastavení PTT.',
			'settings.catServer.allowTransmitUnsupported' => 'Rádio hlavního VFO nelze z aplikace Ham2K Power Logger klíčovat, aplikace přes něj tedy nemohou vysílat.',
			'settings.catServer.off' => 'Vypnuto.',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}, spouštění…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol} na portu ${port}. Připojení klienti: ${clients}.',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol} na portu ${port}, ale není připojeno žádné rádio hlavního VFO.',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol} nemůže naslouchat na portu ${port}: ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol} nemůže naslouchat na portu ${port}: používá ho jiný program, často samotný ${protocol}. Zavřete ten program nebo zvolte jiný port.',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol} nemůže naslouchat na portu ${port}: tento počítač to nepovoluje. Zvolte port nad 1024.',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol} přestal naslouchat na portu ${port}. Zkouší se znovu…',
			'settings.cluster.title' => 'DX cluster',
			'settings.cluster.description' => 'Server, kam rozšíření odesílají spoty a odkud je čtou; přihlašují se jako operátor.',
			'settings.cluster.connect' => 'Připojovat se ke clusteru',
			'settings.cluster.connectOn' => 'Rozšíření se ke clusteru připojují, když ho potřebují',
			'settings.cluster.connectOff' => 'Ke clusteru se nic nepřipojuje',
			'settings.cluster.nodeFilters' => 'Nastavovat filtry v clusteru',
			'settings.cluster.nodeFiltersOn' => 'Rozšíření omezují, co vám cluster posílá, i pro vaše další clusterové programy',
			'settings.cluster.nodeFiltersOff' => 'Cluster posílá vše, co propustí jeho filtry pro vaši značku',
			'settings.cluster.console' => 'Zobrazit konzoli',
			'settings.cluster.consoleDescription' => 'Co cluster posílá, a místo pro zadávání příkazů',
			'settings.cluster.consoleTitle' => 'Konzole clusteru',
			'settings.cluster.consoleConnect' => 'Připojit',
			'settings.cluster.consoleDisconnect' => 'Odpojit',
			'settings.cluster.consoleCommand' => 'Příkaz',
			'settings.cluster.consoleEmpty' => 'Zatím nic. Připojte se, nebo počkejte, až cluster použije některé rozšíření.',
			'settings.cluster.consoleRetry' => ({required Object command}) => 'Odesílá se znovu: ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => 'Neodesláno: ${command} (${reason})',
			'settings.cluster.server' => 'Server clusteru',
			'settings.cluster.selectServer' => 'Vybrat server',
			'settings.cluster.serverOther' => 'Jiný',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'Zatím není zadán žádný server, spoty tedy jdou na ${node}',
			'settings.cluster.customHost' => 'Server',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'Port',
			'settings.cluster.password' => 'Heslo',
			'settings.cluster.passwordDescription' => 'Jen pokud je potřeba',
			'settings.cluster.passwordStored' => ({required Object node}) => 'Heslo pro ${node} je uloženo',
			'settings.cluster.scrollback' => 'Uchovávané řádky',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} řádků',
			'settings.cluster.connection' => 'Připojení',
			'settings.cluster.statusIdle' => 'Nepřipojeno. Připojí se, když to některé rozšíření potřebuje. Klepnutím otestujete.',
			'settings.cluster.statusConnecting' => ({required Object node}) => 'Připojování k ${node}…',
			'settings.cluster.statusConnected' => ({required Object node, required Object call}) => 'Připojeno k ${node} jako ${call}.',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => 'Nepodařilo se připojit k uzlu ${node}: ${reason}',
			'settings.cluster.statusUnsupported' => 'Ve webové verzi není k dispozici.',
			'settings.cluster.statusOff' => 'Vypnuto. Chcete-li ho používat, zapněte volbu Připojovat se ke clusteru.',
			'settings.cluster.errors.noCall' => 'chybí volací značka operátora pro přihlášení',
			'settings.cluster.errors.connectFailed' => 'uzel je nedostupný',
			'settings.cluster.errors.needsPassword' => 'uzel vyžaduje heslo a žádné není uloženo',
			'settings.cluster.errors.loginFailed' => 'uzel přihlášení nepřijal',
			'settings.cluster.errors.disconnected' => 'uzel ukončil připojení',
			'settings.cluster.errors.timeout' => 'uzel neodpověděl',
			'settings.cluster.errors.off' => 'Připojovat se ke clusteru je vypnuto',
			'settings.spotting.title' => 'Spotování',
			'settings.spotting.respotInterval' => 'Automatický respot každých',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} min',
			'settings.spotting.autoRespotByDefault' => 'Automatický respot jako výchozí',
			'settings.spotting.autoRespotByDefaultOn' => 'Automatický respot se zapíná po odeslání jakéhokoli spotu',
			'settings.spotting.autoRespotByDefaultOff' => 'Automatický respot se zapíná jen ručně',
			'settings.spotting.pulseBeforeRespot' => 'Pulzovat před každým automatickým respotem',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => 'Štítek Spotování pulzuje modře ${seconds} sekund před každým respotem',
			'settings.spotting.pulseBeforeRespotOff' => 'Před automatickým respotem se nepulzuje',
			'settings.spotting.localSpots' => 'Povolit místní spoty',
			'settings.spotting.localSpotsDescription' => 'Ukládat značky, které slyšíte, do seznamu spotů',
			'settings.spotting.destinations' => 'Cíle',
			'settings.spotting.destinationAll' => 'Všechny spoty',
			'settings.spotting.destinationQrvQrt' => 'Jen QRV a QRT',
			'settings.spotting.destinationExceptAuto' => 'Vše kromě automatických respotů',
			'settings.spotting.destinationNone' => 'Neodesílat spoty',
			'settings.radio.title' => 'Ovládání přes CAT',
			'settings.radio.loggingAndCat' => 'Logování a CAT',
			'settings.radio.tuningSection' => 'Ladění',
			'settings.radio.keyerSection' => 'Klíčovač',
			'settings.radio.servicesSection' => 'Služby',
			'settings.radio.stationConfigurationSection' => 'Konfigurace stanice',
			'settings.radio.moreSettings' => 'Další nastavení konfigurace stanice',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'Ovládat PTT klávesnicí',
			'settings.radio.pttKey.modes.off' => 'Ne',
			'settings.radio.pttKey.modes.toggle' => 'Přepínat',
			'settings.radio.pttKey.modes.hold' => 'Držet',
			'settings.radio.pttKey.descriptions.off' => 'Klávesnice rádio neklíčuje.',
			'settings.radio.pttKey.descriptions.toggle' => 'Ve fónických módech klávesa PTT rádio zaklíčuje a dalším stiskem ho odklíčuje. Po minutě se odklíčuje samo.',
			'settings.radio.pttKey.descriptions.hold' => 'Ve fónických módech rádio vysílá, dokud držíte klávesu PTT, nejdéle minutu.',
			'settings.radio.pttKey.key' => 'Klávesa PTT',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => 'Vysílání',
			'settings.radio.smartVfoSnap.title' => 'Chytré zaokrouhlení VFO',
			'settings.radio.smartVfoSnap.descriptionOn' => 'Když přestanete otáčet ladicím knoflíkem, frekvence se zaokrouhluje na rozumný krok. Jen ve fónických módech.',
			'settings.radio.smartVfoSnap.descriptionOff' => 'Frekvence zůstává přesně tam, kam jste naladili.',
			'settings.radio.snapDebounce.title' => 'Chytré zaokrouhlení: prodleva ustálení',
			'settings.radio.snapDebounce.description' => 'Jak dlouho musí ladicí knoflík stát, než se frekvence zaokrouhlí. Kratší prodleva působí okamžitě, delší nechává prostor pro pomalý pohyb.',
			'settings.radio.snapLongMove.title' => 'Chytré zaokrouhlení: dlouhý posun',
			'settings.radio.snapLongMove.description' => 'Při posunu alespoň o tolik se frekvence zaokrouhlí na celé kHz, ať jste skončili jakkoli pomalu.',
			'settings.radio.snapMinMove.title' => 'Chytré zaokrouhlení: nejmenší posun',
			'settings.radio.snapMinMove.description' => 'Při posunu o méně se frekvence nezaokrouhlí, takže jemné ladění zůstane beze změny.',
			'settings.radio.snapMinSpeed.title' => 'Chytré zaokrouhlení: nejpomalejší posun',
			'settings.radio.snapMinSpeed.description' => 'Při pomalejším otáčení ladicím knoflíkem se frekvence nezaokrouhlí, pokud nešlo o dlouhý posun.',
			'settings.radio.enterSends.pillOff' => 'ESM vyp.',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Enter odesílá zprávy',
			'settings.radio.enterSends.off' => 'Vypnuto',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Enter odesílá zprávy: ${state}. Klepněte pro změnu.',
			'settings.radio.keyerSpeed.title' => 'Rychlost klíčovače',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'Zprávy CW klíčovače',
			'settings.radio.cwMessages.notSupported' => 'Aktuální rádio nepodporuje klíčování CW',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'Zpráva ${n}',
			'settings.radio.cwMessages.labelField' => 'Popisek',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'Popisek F${n}',
			'settings.radio.cwMessages.details' => 'Podrobnosti',
			'settings.radio.cwMessages.empty' => '(prázdná)',
			'settings.radio.cwMessages.sets' => 'Sada zpráv',
			'settings.radio.cwMessages.setDefault' => 'Výchozí',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'Zprávy ESM',
			'settings.radio.cwMessages.setSaved' => 'Moje zprávy',
			'settings.radio.cwMessages.setsTitle' => 'Sady CW zpráv',
			'settings.radio.cwMessages.manageSets' => 'Spravovat sady CW…',
			'settings.radio.cwMessages.fileLabel' => 'Sada CW zpráv Ham2K',
			'settings.radio.cwMessages.fileStem' => 'CW zprávy',
			'settings.radio.cwMessages.repeat' => 'Opakovat zprávu 1',
			'settings.radio.cwMessages.repeatShort' => 'Opakovat M1',
			'settings.radio.cwMessages.cooldown' => 'Prodleva před opakováním',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.cwMessages.repeatWait' => 'Opakování',
			'settings.radio.cwMessages.keyboard' => 'Pište a odesílejte',
			'settings.radio.cwMessages.keyboardField' => 'Pište a odesílejte',
			'settings.radio.cwMessages.help' => 'Nápověda',
			'settings.radio.cwMessages.helpTitle' => 'Psaní CW zpráv',
			'settings.radio.cwMessages.helpIntro' => 'Zprávy mohou používat šablony s těmito hodnotami:',
			'settings.radio.cwMessages.helpOpCall' => 'Vaše volací značka',
			'settings.radio.cwMessages.helpQsoCall' => 'Volací značka protistanice — v zásobníku // značka, která bude zalogována',
			'settings.radio.cwMessages.helpQsoFullCall' => 'Volací značka protistanice, pokud je platná; prázdné u částečné značky',
			'settings.radio.cwMessages.helpQsoPartial' => 'Částečná značka; prázdné, pokud je zadána úplná platná značka',
			'settings.radio.cwMessages.helpQsoNextCall' => 'V zásobníku // značka, která bude vybrána k zalogování jako další, pokud je úplná a platná',
			'settings.radio.cwMessages.helpQsoNextPartial' => 'V zásobníku // další částečná značka po zalogování aktuálního spojení',
			'settings.radio.cwMessages.helpQsoName' => 'Křestní jméno protistanice, jak bylo zadáno, jinak z vyhledávání',
			'settings.radio.cwMessages.helpQsoState' => 'Stát protistanice, jak byl zadán, jinak z vyhledávání',
			'settings.radio.cwMessages.helpKeyerMsg' => 'Zpráva 1 tak, jak by byla odeslána, uvnitř jiné zprávy. Platí pro zprávy 1 až 8',
			'settings.radio.cwMessages.helpQsoRst' => 'Report, který odesíláte',
			'settings.radio.cwMessages.helpQsoSerial' => 'Vaše pořadové číslo v závodě, kde se odesílá',
			'settings.radio.cwMessages.helpPad' => 'Doplní nulami na daný počet číslic: 7 se odešle jako 007',
			'settings.radio.cwMessages.helpCut' => 'Zkrácené číslice, T místo 0 a N místo 9: 599 se odešle jako 5NN',
			'settings.radio.cwMessages.helpCutDigits' => 'Určí číslice ke zkrácení, v uvozovkách — 0 je T, 1 je A, 5 je E, 9 je N',
			'settings.radio.cwMessages.helpFullExample' => 'Úplný příklad:',
			'settings.radio.cwMessages.helpExample' => 'Odešle W1AW 5NN TT7',
			'settings.radio.cwMessages.helpEsmIntro' => 'Když je zapnuto Enter odesílá zprávy, klávesa Enter odesílá zprávy podle jejich funkční klávesy, stejně jako v N1MM. Sada Zprávy ESM začíná těmito:',
			'settings.radio.cwMessages.helpEsmCq' => 'V režimu Run volá Enter s prázdným polem značky výzvu CQ',
			'settings.radio.cwMessages.helpEsmExchange' => 'Vaše výměna: v režimu Run po značce protistanice, v S&P po její odpovědi',
			'settings.radio.cwMessages.helpEsmThanks' => 'Poděkování po zalogování spojení: qso je zalogované spojení, next to následující',
			'settings.radio.cwMessages.helpEsmMyCall' => 'V S&P vaše značka pro stanici, které odpovídáte',
			'settings.radio.cwMessages.helpEsmHisCall' => 'V režimu Run značka protistanice před vaší výměnou',
			'settings.radio.cwMessages.helpEsmAgain' => 'Žádá o opakování, když se z výměny protistanice nepodařilo nic přijmout',
			'settings.radio.cwMessages.helpEsmStackThanks' => 'Doporučená F3 pro zásobníky //: poděkuje, pak zavolá další stanici v zásobníku a odešle vaši výměnu, nebo se zeptá na částečnou značku (TU KR?); když už nic nezbývá, jen TU',
			'settings.radio.keyerControl.label' => 'Klíčovač',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'Hlas',
			'settings.radio.voiceMessages.title' => 'Zprávy hlasového klíčovače',
			'settings.radio.voiceMessages.notSupported' => 'Aktuální rádio nepodporuje hlasové zprávy',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'Zpráva ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'Hlasová paměť ${n}',
			'settings.radio.voiceMessages.labelField' => 'Popisek',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'Popisek hlasové paměti ${n}',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.voiceMessages.emptyOnRadio' => 'Prázdná',
			'settings.radio.voiceMessages.notMeasured' => 'Neznámá délka',
			'settings.radio.voiceMessages.recordButton' => 'Nahrát',
			'settings.radio.voiceMessages.stopButton' => 'Stop',
			'settings.radio.voiceMessages.repeat' => 'Opakovat zprávu 1',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => 'Poznámky k rádiu ${model}:',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'Tyto paměti jsou v rádiu zařízení ${device}. Jejich názvy a délky patří tomuto zařízení.',
			'settings.radio.voiceMessages.namedOnRadio' => 'Uloženo v rádiu, kde to vidí i jeho ostatní klienti.',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => 'Počkejte na indikátor [REC] na rádiu, pak podržte tlačítko PTT a nahrajte zprávu. Ukončete ji stisknutím tlačítka STOP zde v aplikaci ještě před uvolněním PTT, abyste se vyhnuli nechtěnému cvaknutí.',
			'settings.radio.voiceMessages.recordHelpFt891' => 'Počkejte, až indikátor [REC] alespoň čtyřikrát blikne, pak podržte tlačítko PTT a nahrajte zprávu. Ukončete ji stisknutím tlačítka STOP zde v aplikaci ještě před uvolněním PTT, abyste se vyhnuli nechtěnému cvaknutí.',
			'settings.radio.voiceMessages.recordHelpK3' => 'Nastavte zisk MIC tak, aby ALC ve špičkách hlasu ukazovalo 5 dílků. Krátce stiskněte REC (nikdy PTT), pak M1–M4, mluvte a dalším stiskem REC nahrávání ukončete. Podržením REC přepnete mezi dvěma bankami rádia.',
			'settings.radio.voiceMessages.pill' => 'Hlas',
			'settings.radio.voiceMessages.play' => ({required Object n}) => 'Přehrát paměť ${n}',
			'settings.radio.voiceMessages.stop' => 'Stop',
			'settings.radio.voiceMessages.record' => ({required Object n}) => 'Nahrát paměť ${n}',
			'settings.radio.voiceMessages.stopRecording' => 'Zastavit nahrávání',
			'settings.radio.voiceMessages.playing' => 'Přehrávání…',
			'settings.radio.voiceMessages.recording' => 'Nahrávání…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => 'Nahrává se ${label}',
			'settings.radio.voiceMessages.doubtful' => 'Přehrálo to rádio? Hned hlásilo, že je nečinné.',
			'settings.radio.voiceMessages.recordOnRadio' => 'Paměti musíte nahrát přímo na rádiu.',
			'settings.radio.voiceMessages.sets' => 'Sada zpráv',
			'settings.radio.voiceMessages.soundFilesSet' => 'Zvukové soubory v tomto počítači',
			'settings.radio.voiceMessages.openFileButton' => 'Otevřít soubor',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => 'Smazat sadu ${name} a její nahrávky? Tuto akci nelze vrátit zpět.',
			'settings.radio.voiceMessages.setsTitle' => 'Sady hlasových zpráv',
			'settings.radio.voiceMessages.manageSets' => 'Spravovat hlasové sady…',
			'settings.radio.voiceMessages.fileLabel' => 'Sada hlasových zpráv Ham2K',
			'settings.radio.voiceMessages.fileStem' => 'Hlasové zprávy',
			'settings.radio.voiceMessages.output' => 'Odesílat zvuk do',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => 'Odesílat zvuk pro rádio ${radio} do',
			'settings.radio.voiceMessages.input' => 'Nahrávat z',
			'settings.radio.voiceMessages.outputRadio' => 'Odesílat do rádia po síti',
			'settings.radio.voiceMessages.inputDefault' => 'Výchozí zařízení systému',
			'settings.radio.voiceMessages.pickDevice' => 'Vyberte zvukové zařízení',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name} (nepřipojeno)',
			'settings.radio.voiceMessages.lead' => 'Prodleva po zaklíčování',
			'settings.radio.voiceMessages.tail' => 'Prodleva před odklíčováním',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => 'Poslechnout',
			'settings.radio.voiceMessages.notRecorded' => 'Nenahráno',
			'settings.radio.voiceMessages.unplayable' => 'Tento soubor nelze přehrát',
			'settings.radio.voiceMessages.problemNoOutput' => 'Před přehráním zprávy vyberte zvukové zařízení, které vede do rádia.',
			'settings.radio.voiceMessages.problemOutputMissing' => 'Zvukové zařízení, které vede do rádia, není připojeno.',
			'settings.radio.voiceMessages.problemInputMissing' => 'Nahrávací zařízení není připojeno.',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'Zvukové zařízení se nepodařilo otevřít.',
			'settings.radio.voiceMessages.problemNotRecorded' => 'Tato zpráva zatím nemá nahrávku.',
			'settings.radio.voiceMessages.problemRecordingSilent' => 'Nahrávací zařízení nezachytilo žádný zvuk, zpráva proto zůstala beze změny. Zkontrolujte vstup a to, že aplikace smí používat mikrofon.',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => 'Rádio teď zvuk z aplikace nepřijímá. Je k tomu potřeba síťové připojení k rádiu.',
			'settings.radio.voiceMessages.problemSourceRefused' => 'Rádio nepřepnulo vysílaný zvuk na aplikaci, zpráva se proto zastavila. Nastavte rádio tak, aby vysílalo zvuk z aplikace.',
			'settings.radio.voiceMessages.problemCannotKey' => 'Toto rádio nelze klíčovat přes CAT, počítač do něj tedy nemůže přehrávat zprávy.',
			'settings.radio.voiceMessages.problemUnplayable' => 'Soubor této zprávy není zvukový soubor, který aplikace umí přehrát. Použijte soubor WAV, FLAC nebo MP3, nebo zprávu nahrajte znovu.',
			'settings.radio.voiceMessages.problemRecordingFailed' => 'Nahrávání bylo předčasně ukončeno, zpráva proto zůstala beze změny. Zkontrolujte, že je nahrávací zařízení stále připojeno a že je na disku místo.',
			'settings.radio.voiceMessages.problemFileFailed' => 'Nahrávku se nepodařilo uložit na místo zprávy, zpráva proto zůstala beze změny.',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'Tato zpráva potřebuje slova, která jste nenahráli: ${words}.',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'Šablona této zprávy má problém: ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => 'Zprávy říkané vašimi slovy se přehrávají v operaci nebo v Lovu, kde je spojení, pro které se mají říct.',
			'settings.radio.voiceMessages.problemNothingSaid' => 'Tato zpráva pro toto spojení nic neříká.',
			'settings.radio.voiceMessages.templateField' => 'Říct mými slovy',
			'settings.radio.voiceMessages.templateHelp' => 'Nechte prázdné, aby se přehrála nahrávka. Jinak se zpráva řekne slovy, která jste nahráli, doplněnými pro každé spojení podle těchto hodnot:',
			'settings.radio.voiceMessages.help' => 'Nápověda',
			'settings.radio.voiceMessages.helpTitle' => 'Zprávy říkané vašimi slovy',
			'settings.radio.voiceMessages.helpFullExample' => 'Celá zpráva:',
			'settings.radio.voiceMessages.helpExample' => 'Značka protistanice, její report a vaše nahrávka „QSL?“',
			'settings.radio.voiceMessages.playOnRadio' => 'Přehrát na rádiu',
			'settings.radio.voiceMessages.templateHelpCall' => 'Volací značka protistanice',
			'settings.radio.voiceMessages.templateHelpReport' => 'Report, který protistanici dáváte',
			'settings.radio.voiceMessages.templateHelpMessage' => 'Nahrávka zprávy 2, přehraná tak, jak byla nahrána',
			'settings.radio.voiceMessages.voiced' => 'Řečeno vašimi slovy',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => 'Řekne: ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => 'Zatím nenahráno: ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => 'Otevřete operaci a uvidíte, co zpráva řekne.',
			'settings.radio.voiceMessages.wordsDescription' => 'Použijte vlastní hlas pro značky, čísla a další.',
			'settings.radio.voiceWords.title' => 'Nahrávky slov',
			'settings.radio.voiceWords.callField' => 'Slova pro operátora',
			'settings.radio.voiceWords.intro' => 'Každé slovo nebo číslo nahrajte třikrát rychle za sebou, tak jak ho říkáte ve volací značce. Delší fráze se nahrávají jen jednou. Pořiďte další nahrávku, nejvýše pět, a zprávy je budou střídat, takže nikdy nezazní dvakrát stejně.',
			'settings.radio.voiceWords.recordAnother' => 'Nahrát další',
			'settings.radio.voiceWords.reading' => ({required Object n}) => 'Nahrávka ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => 'První opakování ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => 'Prostřední opakování ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => 'Poslední opakování ${n}',
			'settings.radio.voiceWords.deleteReading' => 'Smazat nahrávku',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => 'Smazat tuto nahrávku „${word}“?',
			'settings.radio.voiceWords.recordAll' => 'Nahrát vše',
			'settings.radio.voiceWords.deleteAll' => 'Smazat vše',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => 'Smazat všechny nahrávky pro ${call}?',
			'settings.radio.voiceWords.recordAllIntro' => 'Každou položku přečtěte tak, jak byste ji řekli v éteru, a pak nahrávání zastavte. Každé slovo, které jste řekli, se přehraje samostatně: přijměte ho a pokračujte dalším, nebo ho nahrajte znovu.',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object missing, required Object total}) => 'Sada ${n}: zbývá nahrát ${missing} z ${total}',
			'settings.radio.voiceWords.recordAllDone' => 'Každé slovo má od každého opakování všech pět nahrávek.',
			'settings.radio.voiceWords.reRecord' => 'Nahrát znovu (Backspace)',
			'settings.radio.voiceWords.acceptNext' => 'Další (mezerník)',
			'settings.radio.voiceWords.recordSpace' => 'Nahrát (mezerník)',
			'settings.radio.voiceWords.stopSpace' => 'Stop (mezerník)',
			'settings.radio.voiceWords.skip' => 'Přeskočit',
			'settings.radio.voiceWords.splitWordCount' => 'Nepodařilo se v ní najít všechna slova. Přečtěte ji znovu, trochu zřetelněji.',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => 'Řekněte „${word} ${word} ${word}“ a pak stiskněte Stop.',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => 'Řekněte „${words}“ a pak stiskněte Stop.',
			'settings.radio.voiceWords.notRecorded' => 'Nenahráno',
			'settings.radio.voiceWords.addPhrase' => 'Přidat frázi',
			'settings.radio.voiceWords.phraseField' => 'Fráze tak, jak ji píšete ve zprávě',
			'settings.radio.voiceWords.deletePhrase' => 'Smazat frázi',
			'settings.radio.voiceWords.tryField' => 'Zkuste říct',
			'settings.radio.voiceWords.pauseLetters' => 'Pauza mezi písmeny',
			'settings.radio.voiceWords.pauseWords' => 'Pauza mezi slovy',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => 'Rychlost',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => 'Pokročilá nastavení',
			'settings.radio.voiceWords.splitSilent' => 'V nahrávce není nic slyšet.',
			'settings.radio.voiceWords.splitNotThreeTakes' => 'Nepodařilo se najít tři opakování. Řekněte slovo třikrát rychle za sebou a zkuste to znovu.',
			'settings.radio.voiceWords.splitLineCount' => 'V nahrávce se nepodařilo najít všechna slova. Každé přečtěte třikrát, s nádechem mezi slovy.',
			'settings.radio.voiceWords.splitLinesTooClose' => 'Slova se nepodařilo od sebe rozeznat. Nechte mezi slovy delší nádech.',
			'settings.radio.avoidZeroBeat.title' => 'Vyhýbat se nulovému zázněji na spotech',
			'settings.radio.avoidZeroBeat.descriptionOn' => 'S připojeným rádiem se ladí pár Hz vedle CW spotu, aby všichni, kdo na něj odpovídají, nevolali na stejném tónu.',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'Ladí se přesně na frekvenci spotu.',
			'settings.radio.zeroBeatRange.title' => 'Nulový zázněj: rozsah odladění',
			'settings.radio.zeroBeatRange.description' => 'Jak daleko od frekvence spotu se naladit, na kteroukoli stranu. Odladění není nikdy blízko nuly — to by byl zase nulový zázněj.',
			'settings.help.title' => 'Nápověda a zdroje',
			'settings.help.description' => 'Komunita a podpora',
			'settings.help.forums' => 'Ham2K Fóra',
			'settings.help.forumsDescription' => 'Najděte pomoc, dejte zpětnou vazbu, diskutujte o nápadech…',
			'settings.help.chat' => 'Ham2K Chat',
			'settings.help.chatDescription' => 'Discord server pro naši online komunitu',
			'settings.help.youtube' => 'Ham2K YouTube',
			'settings.help.youtubeDescription' => 'Videa a živé vysílání',
			'settings.help.instagram' => 'Ham2K Instagram',
			'settings.help.instagramDescription' => 'Protože nikdy nemůžete mít příliš mnoho fotografií…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => 'Sledujte nás pro novinky a aktualizace',
			'settings.help.contact' => 'Kontaktujte nás',
			'settings.help.contactDescription' => 'help@ham2k.com — ale nejprve zkuste fóra nebo chat!',
			'settings.exports.title' => 'Exporty a importy',
			'settings.exports.fileOptions' => 'Možnosti exportu souborů',
			'settings.exports.services' => 'Služby',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}: ${identity}',
			'settings.assistants.title' => 'Asistenti',
			'settings.assistants.on' => 'Sledují, dokud je otevřená operace',
			'settings.assistants.off' => 'Vypnuto',
			'settings.assistants.connectedApps' => 'Připojené aplikace',
			'settings.assistants.connectedAppsHint' => 'Agentní aplikace v tomto počítači, například Claude nebo Gemini, se mohou s vaším souhlasem připojit k Ham2K Power Logger pomocí příkazu halo-mcp.',
			'settings.assistants.setupCommand' => 'Příkaz halo-mcp',
			'settings.assistants.setupClaudeCode' => 'Přidat do Claude Code',
			'settings.assistants.setupOtherApps' => 'Přidat do jiné agentní aplikace',
			'settings.assistants.setupOtherAppsDescription' => 'Zkopíruje položku mcpServers, kterou čtou Claude Desktop, Cursor, Gemini CLI a další',
			'settings.assistants.setupCopied' => 'Zkopírováno do schránky',
			'settings.assistants.setupNoCommand' => 'Tento build Ham2K Power Logger neobsahuje příkaz halo-mcp.',
			'settings.assistants.setupMoveApp' => 'Ham2K Power Logger běží z dočasného umístění. Chcete-li nastavit agentní aplikaci, přesuňte ho do složky Aplikace a otevřete ho odtud.',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => 'Port ${port} používá jiný program nebo si ho vyhrazuje systém, takže se agentní aplikace nemohou připojit.',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'Aplikaci Ham2K Power Logger se nepodařilo začít naslouchat na portu ${port}, takže se agentní aplikace nemohou připojit. Zkouší to dál.',
			'settings.assistants.appWatch' => 'Jen sledovat',
			'settings.assistants.appChange' => 'Sledovat a provádět změny',
			'settings.assistants.appRemove' => 'Odstranit',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · nyní připojeno',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}, spuštěno programem ${launcher}',
			'settings.agentLink.title' => ({required Object name}) => 'Povolit aplikaci ${name}?',
			'settings.agentLink.body' => ({required Object name}) => 'Aplikace ${name} žádá o možnost používat Ham2K Power Logger.',
			'settings.agentLink.bodyLauncher' => ({required Object name, required Object launcher}) => 'Aplikace ${name}, spuštěná programem ${launcher}, žádá o možnost používat Ham2K Power Logger.',
			'settings.agentLink.watch' => 'Sledovat',
			'settings.agentLink.watchDetail' => 'Číst vaše operace a jejich QSO, spoty, rádio a vaše vybavení, sledovat, co děláte při logování, a zobrazovat zprávy.',
			'settings.agentLink.change' => 'Provádět změny',
			'settings.agentLink.changeDetail' => 'Vyplňovat QSO, označovat spoty, ovládat rádio a vybavení a měnit nastavení a rozložení.',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => 'Aplikace ${name} přestala čekat. Pokud ji povolíte, dostane se dovnitř při příštím připojení.',
			'settings.agentLink.warning' => 'Povolte jen aplikaci, kterou jste sami spustili. Název o sobě uvádí aplikace sama a to, co smí dělat, můžete změnit nebo odstranit v Nastavení v části Připojené aplikace.',
			'settings.agentLink.deny' => 'Nepovolit',
			'settings.agentLink.allow' => 'Povolit',
			'settings.extensionSections.activities' => 'Aktivity',
			'settings.extensionSections.hunting' => 'Lov',
			'settings.extensionSections.contests' => 'Závody',
			'settings.extensionSections.lookups' => 'Vyhledávání',
			'settings.extensionSections.dashboard' => 'Přehled',
			'settings.map.title' => 'Mapy',
			'settings.map.style.title' => 'Styl mapy',
			'settings.map.showCallsigns.title' => 'Zobrazit značky',
			'settings.map.showCallsigns.description' => 'Každé spojení je štítek se značkou v barvě svého pásma',
			'settings.map.showGrayline.title' => 'Zobrazit šedou linii',
			'settings.map.showGrayline.description' => 'Stínuje noční stranu Země, soumrak jako plynulý přechod',
			'settings.map.movement.title' => 'Pohyby mapy',
			'settings.map.movement.zoomLine' => 'Přiblížit na linii aktuálního QSO',
			'settings.map.movement.zoomLocation' => 'Přiblížit na polohu aktuálního QSO',
			'settings.map.movement.centerLine' => 'Vystředit na linii aktuálního QSO',
			'settings.map.movement.centerLocation' => 'Vystředit na polohu aktuálního QSO',
			'settings.map.movement.none' => 'Neměnit zobrazení mapy',
			'settings.map.framing.title' => 'Výřez mapy',
			'settings.map.framing.allQsos' => 'Výřez na všechna QSO',
			'settings.map.framing.country' => 'Výřez na naši zemi',
			'settings.map.framing.continent' => 'Výřez na náš kontinent',
			'settings.map.framing.world' => 'Výřez na celý svět',
			'settings.map.framing.none' => 'Neměnit zobrazení mapy',
			'settings.map.styleOpts.automatic' => 'Automatický',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => 'Integrace',
			'settings.linkSenders.title' => 'Odkazy z jiných aplikací',
			'settings.linkSenders.unknownSender' => 'Jakékoli jiné aplikace',
			'settings.linkSenders.allowed' => 'Povoleno',
			'settings.linkSenders.denied' => 'Zakázáno',
			'settings.linkSenders.remove' => 'Odstranit',
			'settings.privacy.title' => 'Soukromí',
			'settings.privacy.shareAppData.title' => 'Sdílet údaje o používání aplikace',
			'settings.privacy.shareAppData.descriptionOn' => 'Pomáháte nám vylepšovat aplikaci sdílením údajů o používání, konfiguraci, pádech a výkonu',
			'settings.privacy.shareAppData.descriptionOff' => 'Údaje o používání aplikace zůstávají soukromé.\nTým Ham2K nebude moci detekovat pády ani jiné problémy.',
			'settings.privacy.shareOpData.title' => 'Sdílet údaje o operaci',
			'settings.privacy.shareOpData.descriptionOn' => 'Některé údaje o operaci se sdílejí veřejně a s ostatními uživateli',
			'settings.privacy.shareOpData.descriptionOff' => 'Údaje o operaci zůstávají soukromé',
			'settings.privacy.privacyPolicy' => 'Zásady ochrany osobních údajů',
			'settings.privacy.termsOfService' => 'Podmínky používání služby',
			'settings.operatorCall' => 'Volací značka operátora',
			'settings.sync.title' => 'Synchronizace v cloudu',
			'settings.sync.moreSettings' => 'Další nastavení synchronizace',
			'settings.sync.enable' => 'Povolit synchronizaci',
			'settings.sync.deviceKey' => 'Klíč zařízení',
			'settings.peers.title' => 'Ostatní zařízení',
			'settings.peers.enable' => 'Připojovat se k ostatním zařízením',
			'settings.peers.enableDescription' => 'Povolit sdílení operací, logování, CAT a GPS s ostatními zařízeními v místní síti',
			'settings.peers.bleEnable' => 'Připojovat se přes Bluetooth',
			'settings.peers.bleDescription' => 'Použít Bluetooth LE k připojení, i když není k dispozici místní síť',
			'settings.peers.thisDevice' => 'Toto zařízení',
			'settings.peers.deviceName' => 'Název',
			'settings.peers.deviceNameHint' => 'Jak se toto zařízení zobrazuje ostatním zařízením',
			'settings.peers.pairedDevices' => 'Propojená zařízení',
			'settings.peers.noPairedDevices' => 'Zatím žádná propojená zařízení. Chcete-li je propojit, zapněte tuto volbu na jiném zařízení v této síti.',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'Nelze načíst vaše propojená zařízení: ${error}',
			'settings.peers.nearby' => 'V okolí',
			'settings.peers.connected' => 'Připojeno',
			'settings.peers.viaBluetooth' => 'přes Bluetooth',
			'settings.peers.connecting' => 'Připojování…',
			'settings.peers.syncing' => 'Synchronizace…',
			'settings.peers.waitingForThem' => 'Čeká se na druhé zařízení',
			'settings.peers.notConnected' => 'Nepřipojeno',
			'settings.peers.wantsToPair' => 'chce sdílet tuto operaci',
			'settings.peers.allow' => 'Povolit',
			'settings.peers.link' => 'Propojit',
			'settings.peers.reject' => 'Odmítnout',
			'settings.peers.forget' => 'Zapomenout',
			'settings.peers.forgetTitle' => ({required Object name}) => 'Zapomenout zařízení ${name}?',
			'settings.peers.forgetBody' => 'Přestane se s tímto zařízením synchronizovat. Později ho můžete znovu povolit a již zalogovaná spojení zůstanou zachována.',
			'settings.peers.pairTitle' => ({required Object name}) => 'Propojit se zařízením ${name}',
			'settings.peers.pairBody' => 'Toto zařízení je ve vaší místní síti a chce se připojit.',
			'settings.peers.pairBodyBle' => 'Toto zařízení je v okolí a chce se připojit přes Bluetooth LE.',
			'settings.peers.pairIdLabel' => 'ID zařízení',
			'settings.peers.pairWarning' => 'Propojujte se jen se zařízeními, která znáte. Žádost může poslat jakékoli zařízení v této síti.',
			'settings.peers.pairWarningBle' => 'Propojujte se jen se zařízeními, která znáte. Žádost může poslat jakékoli zařízení v okolí.',
			'settings.peers.problem' => ({required Object error}) => 'Místní síť není dostupná: ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth: ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => 'Připojeno k zařízení ${device}',
			'settings.peers.statusLost' => ({required Object device}) => 'Připojení k zařízení ${device} ztraceno',
			'settings.peers.statusLeft' => ({required Object device}) => 'Zařízení ${device} se odpojilo',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '1 spojení ze zařízení ${device} se zde nepodařilo uložit. Bylo přeskočeno, aby se mohl synchronizovat zbytek logu.', few: '${formatted} spojení ze zařízení ${device} se zde nepodařilo uložit. Byla přeskočena, aby se mohl synchronizovat zbytek logu.', other: '${formatted} spojení ze zařízení ${device} se zde nepodařilo uložit. Bylo přeskočeno, aby se mohl synchronizovat zbytek logu.', ), 
			'settings.peers.statusPerma' => ({required Object connected, required Object linked}) => 'Ostatní zařízení: připojeno ${connected} z ${linked}',
			'settings.peers.screenEnable' => 'Sdílet obrazovky a okna',
			'settings.peers.screenDescription' => 'Povolit ostatním zařízením zobrazovat obrazovky nebo okna z tohoto počítače',
			'settings.peers.screenSources' => 'Obrazovky a okna',
			'settings.peers.screenRefresh' => 'Obnovit seznam',
			'settings.peers.screenUnsupportedPlatform' => 'Toto zařízení nemůže sdílet svou obrazovku. macOS to umí; každé zařízení ale může zobrazit obrazovku sdílenou jiným.',
			'settings.peers.screenUnsupportedVersion' => 'Sdílení obrazovky vyžaduje macOS 12.3 nebo novější. Toto zařízení přesto může zobrazit obrazovku sdílenou jiným.',
			'settings.peers.screenNeedsPermission' => 'Než bude tato aplikace moci sdílet obrazovku, potřebuje macOS vaše oprávnění k nahrávání obrazovky.',
			'settings.peers.screenGrantPermission' => 'Požádat o oprávnění',
			'settings.peers.screenRelaunchAfterGranting' => 'Povolte to v Nastavení systému v části Soukromí a zabezpečení → Nahrávání obrazovky, pak tuto aplikaci ukončete a znovu otevřete — macOS aplikaci o změně informuje až při jejím dalším spuštění.',
			'settings.peers.screenProblem' => ({required Object error}) => 'Sdílení obrazovky: ${error}',
			'settings.peers.screenChooseTitle' => 'Vyberte, co sdílet',
			'settings.peers.screenChooseButton' => 'Vybrat, co sdílet…',
			'settings.peers.screenTabScreens' => 'Obrazovky',
			'settings.peers.screenTabApps' => 'Aplikace',
			'settings.peers.screenTabWindows' => 'Okna',
			'settings.peers.screenTabEmpty' => 'Nic takového nebylo nalezeno.',
			'settings.peers.screenSharedSummaryNone' => 'Zatím není nic vybráno.',
			'settings.peers.screenThisDevice' => 'Toto zařízení',
			'settings.peers.screenSharedTo' => ({required Object devices}) => 'Zobrazuje se na ${devices}',
			'settings.peers.screenSharedToNobody' => 'Nikde se nezobrazuje',
			'settings.peers.screenStopSharing' => ({required Object name}) => 'Přestat sdílet ${name}',
			'settings.developerMode' => 'Režim vývojáře',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} je podporovatelem Ham2K',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} by mohl být podporovatelem Ham2K',
			'settings.supporter.contribute' => 'Přispět',
			'settings.supporter.badge' => ({required Object year}) => 'Odznak podporovatele ${year}',
			'settings.syncPanel.subscription' => 'Předplatné',
			'settings.syncPanel.subscribe' => 'Předplatit',
			'settings.syncPanel.subscribeDescription' => 'Bezplatný tarif synchronizuje posledních 7 dní mezi dvěma zařízeními omezenou rychlostí. Předplatné synchronizuje všechny vaše operace mezi všemi vašimi zařízeními plnou rychlostí.',
			'settings.syncPanel.subscribed' => 'Předplaceno',
			'settings.syncPanel.subscribedDescription' => 'Děkujeme za předplatné! Vše se synchronizuje plnou rychlostí mezi všemi vašimi zařízeními. Klepněte pro správu.',
			'settings.syncPanel.purchasePending' => 'Dokončete nákup v prohlížeči. Jakmile bude hotový, objeví se zde.',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => 'Synchronizační server předplatné nepřijal: ${error}',
			'settings.syncPanel.purchaseUnavailable' => 'Nákupy se připisují k vašemu synchronizačnímu účtu a s tím se nepodařilo spojit. Zkuste to znovu, až budete online.',
			'settings.syncPanel.manageUnavailable' => 'Stránku pro správu vašeho předplatného teď nelze otevřít. Předplatné zakoupené v telefonu se spravuje v obchodě s aplikacemi daného telefonu.',
			'settings.syncPanel.configuration' => 'Konfigurace synchronizace',
			'settings.syncPanel.enableTitle' => 'Synchronizovat s Ham2K Log Filer',
			'settings.syncPanel.enabledDescription' => 'Váš log se zálohuje a synchronizuje mezi zařízeními',
			'settings.syncPanel.disabledDescription' => 'Vypnuto — log zůstává jen na tomto zařízení',
			'settings.syncPanel.syncing' => 'Synchronizace',
			'settings.syncPanel.account' => 'Účet',
			'settings.syncPanel.refresh' => 'Obnovit',
			'settings.syncPanel.switchAccounts' => 'Přepnout účet',
			'settings.syncPanel.switchAccountsDescription' => 'Propojte toto zařízení s jiným účtem pomocí QR kódu nebo e-mailu',
			'settings.syncPanel.connectionRequests' => 'Žádosti o připojení',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Jedno zařízení čeká na připojení k tomuto účtu', few: '${n} zařízení čekají na připojení k tomuto účtu', other: '${n} zařízení čeká na připojení k tomuto účtu', ), 
			'settings.syncPanel.accountEmailTitle' => 'E-mail účtu',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => 'Potvrzení odesláno na ${email}. Změnu dokončíte otevřením odkazu v e-mailu.',
			'settings.syncPanel.resendConfirmation' => 'Znovu odeslat potvrzovací e-mail',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => 'Čeká se na ${email}',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => 'Znovu odesláno na ${email}.',
			'settings.syncPanel.deviceLinked' => 'Dané zařízení je nyní propojeno s tímto účtem.',
			'settings.syncPanel.checking' => 'Kontrola…',
			'settings.syncPanel.notLinked' => 'Zatím nepropojeno',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => 'Nahradit místní data?',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} operace', few: '${n} operace', other: '${n} operací', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} QSO', few: '${n} QSO', other: '${n} QSO', ), 
			'settings.syncPanel.counts' => 'Synchronizovaná data',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'Toto zařízení: ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'Čeká na nahrání: ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'Toto zařízení: kontrola…',
			'settings.syncPanel.countsServerChecking' => 'Server: kontrola…',
			'settings.syncPanel.countsServerUnavailable' => 'Server: není k dispozici',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'Tímto se zálohuje a z tohoto zařízení vymaže ${operations} a ${qsos} a místo nich se stáhnou data účtu. Záloha zůstane v databázi tohoto zařízení.',
			'settings.syncPanel.replace' => 'Nahradit',
			'settings.syncPanel.pendingBannerTitle' => 'Zjištěn nový účet Ham2K Log Filer',
			'settings.syncPanel.pendingBannerBody' => 'Ponechte stávající operace a QSO tohoto zařízení a slučte je s účtem, nebo je nahraďte daty účtu (záloha v obou případech zůstane na tomto zařízení).',
			'settings.syncPanel.combine' => 'Sloučit',
			'settings.syncPanel.authIssueTitle' => 'Synchronizace se nemůže připojit',
			'settings.syncPanel.authIssueText' => 'Ham2K Log Filer toto zařízení opakovaně odmítá. Zkontrolujte svou volací značku v nastavení synchronizace.',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => 'Log není zálohován od ${time}',
			'settings.syncPanel.stuckText' => 'Synchronizace opakovaně selhává. Co zalogujete, zůstane na tomto zařízení, dokud se to nepodaří.',
			'settings.syncPanel.openSettings' => 'Otevřít nastavení synchronizace',
			'settings.accounts.title' => 'Účty, služby a zdroje dat',
			'settings.accounts.none' => 'Žádná aktivní rozšíření s účty',
			'settings.accounts.notConfigured' => 'Nenakonfigurováno',
			'settings.accounts.connected' => 'Připojeno',
			'settings.accounts.cancelLogin' => 'Zrušit přihlášení',
			'settings.accounts.openInBrowser' => 'Otevřít v prohlížeči',
			'settings.accounts.loggedInAs' => ({required Object identity}) => 'Přihlášeno jako ${identity}',
			'settings.accounts.pressSaveToKeep' => 'Stiskněte Uložit, aby účet zůstal připojený.',
			'settings.accounts.connectedTo' => ({required Object label}) => 'Připojeno k ${label}',
			'settings.accounts.connect' => 'Připojit',
			'settings.accounts.signsInAt' => ({required Object host, required Object extension}) => 'Přihlášení probíhá na ${host}, pro rozšíření ${extension}',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'Toto přihlášení je registrováno na ${owner}, takže ho rozšíření ${extension} nemůže použít',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => 'Na přihlášení rozšíření ${extension} odpověděla jiná služba, proto bylo zastaveno',
			'settings.accounts.disconnect' => 'Odpojit',
			'settings.accounts.connectedAs' => 'Připojeno jako',
			'settings.accounts.test' => 'Otestovat',
			'settings.accounts.chooseFile' => 'Vybrat soubor…',
			'settings.accounts.removeFile' => 'Odstranit',
			'settings.accounts.noFileChosen' => 'Není vybrán žádný soubor',
			'settings.accounts.fileChosen' => 'Soubor vybrán',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => 'Soubor ${name} je příliš velký: tento účet přijme soubor do ${size} KB',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => 'Soubor ${name} je příliš velký: tento účet přijme soubor do ${size} bajtů',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'Nepodařilo se přečíst soubor: ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => 'Soubor ${name} je prázdný',
			'settings.accounts.certificatePassword' => 'Heslo k tomuto souboru s certifikátem',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'Tímto heslem nelze soubor ${name} otevřít',
			'settings.accounts.certificateNoKey' => ({required Object name}) => 'Soubor ${name} neobsahuje soukromý klíč, takže jím nelze podepisovat. Uložte certifikát znovu, i s klíčem',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} není soubor s certifikátem (.p12)',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => 'Soubor ${name} obsahuje certifikát, kterým tato aplikace neumí podepisovat',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'Toto zařízení nemá klíč pro ${name}. Chcete-li podepisovat odtud, vyberte soubor znovu',
			'settings.accounts.saveFailed' => ({required Object error}) => 'Uložení selhalo: ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'Přihlášení selhalo: ${error}',
			'settings.accounts.lookupFailed' => 'Účty teď nejsou k dispozici — zkuste to za chvíli znovu',
			'settings.accounts.browserLoginTitle' => 'Dokončete přihlášení ve webovém prohlížeči',
			'settings.accounts.relayLoginWaiting' => 'Čeká se, až dokončíte přihlášení — poté se bude automaticky pokračovat.',
			'settings.accounts.loginNoResponse' => 'Toto zařízení zatím nedostalo odpověď na přihlášení. Pokud jste ho už v prohlížeči dokončili, zrušte ho a zkuste se připojit znovu.',
			'settings.accounts.relayLoginNotOpened' => 'Ham2K Power Logger nemohl automaticky otevřít váš prohlížeč. Přihlašovací stránku otevřete sami tlačítkem níže.',
			'settings.accounts.relayLoginUnavailable' => 'Nepodařilo se spojit se synchronizačním serverem potřebným k dokončení tohoto přihlášení. Zkontrolujte připojení a zkuste to znovu.',
			'settings.accounts.loginIncompleteResponse' => 'Tento pokus o přihlášení neproběhl správně. Zkuste se prosím připojit znovu.',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'přihlašovací služba odmítla vyměnit kód (HTTP ${status})',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'přihlašovací služba odmítla vyměnit kód (HTTP ${status}: ${code})',
			'settings.accounts.tokenReplyUnreadable' => 'přihlašovací služba odpověděla bez tokenů',
			'settings.accounts.noKeyringTitle' => 'Přihlašovací údaje k účtům nelze uložit',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'Ham2K Power Logger se na tomto počítači nemůže spojit se službou klíčenky, takže přihlašovací údaje k účtům nelze ukládat ani číst — připojení účtu bude selhávat, dokud se to nevyřeší. Nainstalujte a spusťte **gnome-keyring**, **KWallet** nebo **KeePassXC**, nebo odemkněte klíčenku, kterou už máte, a pak aplikaci restartujte. Logování, exportů a datových souborů se to netýká; synchronizace logu zůstane po tu dobu vypnutá.',
			'settings.accounts.noKeyringInline' => 'Přihlašovací údaje nelze uložit: klíčenka tohoto počítače je nedostupná. Nainstalujte a spusťte gnome-keyring, KWallet nebo KeePassXC, nebo odemkněte tu, kterou máte.',
			'settings.accounts.noSecureStorageInline' => 'Přihlašovací údaje nelze uložit: zabezpečené úložiště tohoto počítače je nedostupné.',
			'settings.station.title' => 'Konfigurace stanice a ovládání přes CAT',
			'settings.station.none' => 'Není nakonfigurováno žádné vybavení',
			'settings.station.add' => 'Přidat',
			'settings.station.addTitle' => 'Přidat vybavení',
			'settings.station.searchHint' => 'Hledat vybavení',
			'settings.station.noMatches' => 'Žádné odpovídající vybavení',
			'settings.station.detectedEquipment' => 'Nalezené vybavení',
			'settings.station.discoveryUnavailable' => ({required Object error}) => 'Nelze naslouchat rádiím: ${error}',
			'settings.station.edit' => 'Upravit vybavení',
			'settings.station.name' => 'Název',
			'settings.station.nameDescription' => 'Jak mu říkáte — „Levé rádio“. Volitelné.',
			'settings.station.transport' => 'Připojení',
			'settings.station.transportOther' => 'Jiné…',
			'settings.station.speExpertNotes' => '- **Nejprve zavřete program Term od SPE.** Port zesilovače obslouží vždy jen jeden program a jeho porty USB a RS-232 nelze používat současně.\n- **Povel Zapnout drží zesilovač zapnutý.** Aktivuje linku DTR portu a drží ji aktivní, stejně jako program od SPE, a u tohoto zesilovače se to pamatuje, takže ji každé připojení aktivuje znovu. Dokud je aktivní, nelze zesilovač vypnout jeho vlastním vypínačem. Povel Vypnout linku uvolní a zesilovač vypne. Vypnout ho může i ukončení aplikace nebo odpojení kabelu.\n- **Zesilovač si pásmo volí sám** podle CAT nebo pásmových dat z rádia, stejně jako bez aplikace. Pásmo dolů a Pásmo nahoru ho jen ručně přepínají po krocích.',
			'settings.station.serialTcpNotes' => 'Síťový sériový most (ser2net, sériový server, socat) zpřístupní sériový port zařízení na TCP soketu a aplikace s ním přes most komunikuje jako po kabelu. Zadejte adresu a port mostu, ne zařízení.\n\n- **Pouze režim raw.** Most v režimu telnet nebo RFC 2217 přidává do datového toku vlastní bajty, které zařízení čte jako nesmysly. V ser2net nastavte accepter připojení na prostý `tcp`, bez `telnet`.\n- **Rychlost nastavuje most** a musí odpovídat rychlosti samotného zařízení, stejně jako u kabelu. Položku Rychlost v Pokročilých nastaveních nastavte na stejnou hodnotu, aby se aplikace přizpůsobila tempu této linky. Linku, kterou zařízení potřebuje mít drženou, například RTS u Kenwoodu nebo DTR u zesilovače SPE, musí držet také most: aplikace s ní pohnout nemůže.\n- **Vždy jen jeden klient.** Většina mostů přijme na jednom portu jedno připojení a každé další ihned zavěsí. Připojení pak selže s důvodem, který uvede most, nebo, pokud žádný neuvede, s hlášením, že port možná používá něco jiného, například logovací program, WSJT-X nebo rigctld na stanici.\n- **Aplikace po připojení půl sekundy čeká**, než cokoli odešle, zatímco most otevírá sériový port: co dorazí dřív, most zahodí.',
			'settings.station.serialTcpBaudRateDescription' => 'Rychlost, jakou most provozuje sériový port rádia: rychlost CAT rádia. Určuje ji nastavení samotného mostu; tato hodnota jen říká aplikaci, jak rychlá ta linka je.',
			'settings.station.moreBand' => 'Více',
			'settings.station.host' => 'Adresa',
			'settings.station.hostDescription' => 'Název hostitele nebo IP adresa rádia ve vaší síti.',
			'settings.station.port' => 'Port',
			'settings.station.hostRequired' => 'Adresa je povinná',
			'settings.station.portInvalid' => 'Port musí být mezi 1 a 65535',
			'settings.station.listenPort' => 'Naslouchat na portu',
			'settings.station.listenPortDescription' => 'Port, na který má odesílat aplikace sdílející GPS.',
			'settings.station.listeningOn' => ({required Object port}) => 'Naslouchá se na portu ${port}',
			'settings.station.connect' => 'Připojit',
			'settings.station.disconnect' => 'Odpojit',
			'settings.station.stopConnecting' => 'Zastavit připojování',
			'settings.station.remove' => 'Odstranit',
			'settings.station.removeTitle' => ({required Object name}) => 'Odstranit ${name}?',
			'settings.station.removeMessage' => 'Odstraní se pouze z aplikace. Nastavení samotného zařízení zůstane beze změny.',
			'settings.station.unknownType' => ({required Object typeKey}) => 'Nerozpoznaný typ vybavení „${typeKey}“',
			'settings.station.report' => 'Nahlásit',
			'settings.station.reportTitle' => 'Nahlásit toto rádio',
			'settings.station.reportIntro' => 'Napište nám, o jaké rádio skutečně jde a jak to dopadlo. Z vašeho hlášení vznikne karta, kterou čte tým Ham2K, a to, co napíšete o zprovoznění, může pomoci dalšímu operátorovi se stejným rádiem.',
			'settings.station.reportManufacturer' => 'Výrobce',
			'settings.station.reportManufacturerDescription' => 'Kdo ho vyrábí — Icom, Yaesu, Kenwood, Elecraft…',
			'settings.station.reportManufacturerRequired' => 'Výrobce je povinný',
			'settings.station.reportModel' => 'Model',
			'settings.station.reportModelDescription' => 'Model tak, jak ho uvádí samotné rádio — „IC-7300“, „FT-991A“.',
			'settings.station.reportModelRequired' => 'Model je povinný',
			'settings.station.reportOutcome' => 'Jak to dopadlo?',
			'settings.station.reportOutcomeWorks' => 'Fungovalo dobře',
			'settings.station.reportOutcomeIssues' => 'Fungovalo, s problémy',
			'settings.station.reportOutcomeFails' => 'Vůbec nefungovalo',
			'settings.station.reportOutcomeRequired' => 'Sdělte nám prosím, jak to dopadlo',
			'settings.station.reportComments' => 'Komentáře',
			'settings.station.reportCommentsPlaceholder' => 'Co fungovalo, co ne, cokoli, co vás překvapilo.',
			'settings.station.reportHints' => 'Rady k řešení potíží',
			'settings.station.reportHintsPlaceholder' => 'Chcete navrhnout rady k řešení potíží pro ostatní uživatele?',
			'settings.station.reportSend' => 'Odeslat hlášení',
			'settings.station.reportSending' => 'Odesílání hlášení…',
			'settings.station.reportSent' => ({required Object ref}) => 'Děkujeme — vaše hlášení bylo zaevidováno jako ${ref}.',
			'settings.station.reportSentNoRef' => 'Děkujeme — vaše hlášení bylo odesláno.',
			'settings.station.reportFailed' => ({required Object error}) => 'Hlášení nebylo odesláno: ${error}',
			'settings.station.troubleshootingNotes' => 'Poznámky k řešení potíží',
			'settings.station.mainVfo' => 'Hlavní VFO',
			'settings.station.serialPort' => 'Sériový port',
			'settings.station.serialPortDescription' => 'Port, na kterém se objevuje CAT rozhraní rádia.',
			'settings.station.serialPortRequired' => 'Vyberte sériový port',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => 'port ${n} z ${total}',
			'settings.station.serialPortSuggested' => 'doporučený',
			'settings.station.serialPortJustNow' => 'Nedávno připojeno',
			'settings.station.serialPortNoDriver' => 'bez ovladače',
			'settings.station.serialDeviceRequest' => 'Přidat zařízení USB…',
			'settings.station.bleDevice' => 'Zařízení Bluetooth LE',
			'settings.station.bleDeviceDescription' => 'Sériový most, přes který je vaše rádio připojeno, například LiNK500MP v režimu Mode 4 nebo sériový adaptér BLE.',
			'settings.station.bleScan' => 'Vyhledat zařízení Bluetooth LE…',
			'settings.station.bleScanNoneFound' => 'Nenalezena žádná zařízení Bluetooth LE. Zkontrolujte, že je most zapnutý, v dosahu a v režimu Bluetooth LE (Mode 4 na LiNK500MP).',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'Vyhledávání zařízení Bluetooth LE se nepodařilo spustit: ${reason}',
			'settings.station.bleOff' => 'Bluetooth je vypnutý.',
			'settings.station.bleDenied' => 'Oprávnění pro Bluetooth nebylo uděleno. Povolte ho v nastavení systému a zkuste to znovu.',
			'settings.station.bleUnsupported' => 'Toto zařízení nemá Bluetooth LE.',
			'settings.station.bleStarting' => 'Bluetooth se ještě spouští. Zkuste to za chvíli znovu.',
			'settings.station.bleConnectFailed' => 'Nelze se spojit se zařízením Bluetooth LE. Zkontrolujte, že je zapnuté, v dosahu a není připojené k jiné aplikaci.',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'Toto zařízení Bluetooth LE nemá žádnou sériovou službu, kterou aplikace zná. Nahlaste ho prosím i s jeho službami: ${services}',
			'settings.station.baudRate' => 'Rychlost (baud)',
			'settings.station.baudRateDescription' => 'Musí odpovídat nastavení v CAT menu rádia. Při neshodě rádio vrací nesmysly a žádnou chybu.',
			'settings.station.serialRtsHigh' => 'Držet RTS aktivní',
			'settings.station.serialRtsHighDescription' => 'Pouze pro rádio, které před odpovědí čeká na RTS, například Yaesu se zapnutým CAT RTS. U rozhraní Digirig, SignaLink a většiny podomácku vyrobených kabelů je RTS signálem PTT, a když se drží aktivní, rádio vysílá.',
			'settings.station.serialDtrHigh' => 'Držet DTR aktivní',
			'settings.station.serialDtrHighDescription' => 'Pouze pro CAT rozhraní napájené z DTR, například některé kabely RS-232 pro FT-817. U mnoha kabelů DTR klíčuje CW nebo PTT, a když se drží aktivní, rádio vysílá.',
			'settings.station.serialUsbDriver' => 'Ovladač USB čipu',
			'settings.station.serialUsbDriverDescription' => 'Volba Automaticky rozpozná většinu adaptérů. Čip vybírejte jen u adaptéru, u kterého seznam portů uvádí „bez ovladače“ — jaký čip to je, zjistíte z obalu nebo ze seznamu zařízení USB.',
			'settings.station.serialUsbDriverAuto' => 'Automaticky',
			'settings.station.civAddress' => 'CI-V adresa rádia',
			'settings.station.civAddressDescription' => 'Hexadecimálně, jak ji ukazuje CI-V menu rádia. IC-705 má z výroby A4.',
			'settings.station.civAddressInvalid' => 'CI-V adresa jsou dvě hexadecimální číslice, 01 až FF',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'Slice ${letter} v této aplikaci',
			'settings.station.flexSliceOnApp' => ({required Object letter, required Object app}) => 'Slice ${letter} v aplikaci ${app}',
			'settings.station.flexSliceOnAppAt' => ({required Object letter, required Object app, required Object station}) => 'Slice ${letter} v aplikaci ${app} na stanici ${station}',
			'settings.station.flexSliceAt' => ({required Object letter, required Object station}) => 'Slice ${letter} na stanici ${station}',
			'settings.station.flexNewSlice' => 'Nový slice',
			'settings.station.flexNewSliceRefused' => 'Rádio neotevřelo nový slice',
			'settings.station.flexCloseSliceRefused' => 'Rádio slice nezavřelo',
			'settings.station.flexStationRefused' => 'Rádio odmítlo tuto aplikaci jako stanici',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'Nezaklíčováno: stále probíhá pokus o spojení se stanicí ${station}, která slice ovládá',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'Tady nelze poslouchat: výstup ${name} není připojen',
			'settings.station.audioProblemOutputOpen' => 'Tady nelze poslouchat: zvukový výstup se nepodařilo otevřít',
			'settings.station.audioProblemRoute' => 'Tady nelze poslouchat: této aplikaci se nepodařilo nasměrovat zvuk',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'Tady nelze poslouchat: zvuková karta ${name} není připojena',
			'settings.station.audioProblemReceiveCardOpen' => 'Tady nelze poslouchat: zvukovou kartu rádia se nepodařilo otevřít',
			'settings.station.audioProblemDaxChannels' => 'Tady nelze poslouchat: všechny kanály DAX na rádiu jsou obsazené',
			'settings.station.audioProblemStream' => 'Tady nelze poslouchat: rádio odmítlo zvukový stream',
			'settings.station.audioProblemStreamUnanswered' => 'Tady nelze poslouchat: rádio na žádost o zvuk neodpovědělo',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'Tady nelze mluvit: mikrofon ${name} není připojen',
			'settings.station.audioProblemMicrophoneOpen' => 'Tady nelze mluvit: mikrofon se nepodařilo otevřít',
			'settings.station.audioProblemTalkStream' => 'Tady nelze mluvit: rádio odmítlo stream z mikrofonu',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'Tady nelze mluvit: zvuková karta ${name} není připojena',
			'settings.station.audioProblemTalkCardOpen' => 'Tady nelze mluvit: zvukovou kartu rádia se nepodařilo otevřít',
			'settings.station.audioProblemTalkCardRefused' => 'Nelze vysílat: rádio nepřijalo zvuk z počítače',
			'settings.station.audioProblemTalkNotReady' => 'Tady zatím nelze mluvit: rádio ještě nepřevzalo stream z mikrofonu',
			'settings.station.audioProblemIpv4' => 'Zvuk nemůže jít přes tento počítač: připojte se k rádiu přes adresu IPv4',
			'settings.station.audioProblemEngine' => 'Zvuk nemůže jít přes tento počítač: zvukové jádro této aplikace se nepodařilo spustit',
			'settings.station.flexStationNameComputer' => 'Název tohoto počítače pro SmartSDR',
			'settings.station.flexStationNameDevice' => 'Název tohoto zařízení pro SmartSDR',
			'settings.station.flexStationNameDescription' => 'Název, pod kterým SmartSDR a ostatní stanice rádia uvádějí slice této aplikace. Zůstane-li pole prázdné, použije se název tohoto systému.',
			'settings.station.flexCloseSlice' => 'Zavřít slice',
			'settings.station.flexSliceInvalid' => 'Vyberte některý slice rádia, A až H',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'Slice ${letter} se na tomto rádiu nepoužívá — vyberte jiný slice, nebo ho vytvořte ve SmartSDR',
			'settings.station.listenToAudio' => 'Poslouchat zvuk',
			'settings.station.fullDuplex' => 'Plný duplex',
			'settings.station.fullDuplexOn' => 'Ostatní slice rádia během vysílání dál přijímají',
			'settings.station.fullDuplexOff' => 'Ostatní slice rádia jsou během vysílání ztlumené',
			'settings.station.fullDuplexRefused' => 'Rádio odmítlo změnit plný duplex',
			'settings.station.audioMixing' => 'Míchání zvuku',
			'settings.station.audioVolume' => 'Hlasitost',
			'settings.station.audioOutput' => 'Výstup',
			'settings.station.audioOutputDefault' => 'Výchozí výstup systému',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name} (zařízení se nepodařilo vypsat)',
			'settings.station.audioOnThisComputer' => 'Na tomto počítači',
			'settings.station.audioOnThisDevice' => 'Na tomto zařízení',
			'settings.station.audioOnTheRadio' => 'Na rádiu',
			'settings.station.audioThroughCard' => ({required Object name}) => 'Přes ${name}',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}: ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'L',
			'settings.station.audioBalanceRightShort' => 'P',
			'settings.station.audioBalanceOf' => ({required Object name}) => 'Vyvážení: ${name}',
			'settings.station.audioBalanceCentered' => 'Na středu',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '${percent}% vlevo',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '${percent}% vpravo',
			'settings.station.audioMute' => ({required Object name}) => 'Ztlumit ${name}',
			'settings.station.audioUnmute' => ({required Object name}) => 'Zrušit ztlumení ${name}',
			'settings.station.audioMixAllMuted' => 'Ztlumeno',
			'settings.station.audioMixMuted' => ({required Object names}) => 'Ztlumeno: ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name} (nepřipojeno)',
			'settings.station.receiveAudioDelay' => 'Max. vyrovnávací paměť přijímaného zvuku',
			'settings.station.receiveAudioDelayDescription' => 'O kolik se zvuk může za rádiem zpozdit, aby překlenul vytíženou síť. Kratší znamená menší zpoždění, ale častější výpadky, hlavně přes Wi-Fi.',
			'settings.station.receiveAudioDelay40' => 'Krátká, do 40 ms (kabelová síť)',
			'settings.station.receiveAudioDelay100' => 'Střední, do 100 ms',
			'settings.station.receiveAudioDelay250' => 'Dlouhá, do 250 ms (Wi-Fi)',
			'settings.station.receiveAudioDelay500' => 'Nejdelší, do 500 ms',
			'settings.station.microphone' => 'Mikrofon',
			'settings.station.microphoneDefault' => 'Výchozí vstup systému',
			'settings.station.channelNotInUse' => 'nepoužívá se',
			'settings.station.channelHeldByUnknown' => 'používá ho jiný program',
			'settings.station.flexNoSlices' => 'Toto rádio nenahlásilo žádné slice — zkontrolujte, že běží SmartSDR a že se tento klient smí přihlásit k odběru',
			'settings.station.spectrumUnsupported' => 'Toto rádio přes CAT neposílá spektrum',
			'settings.station.spectrumRequiresBaud' => 'Vyžaduje CAT na 115200 bps',
			'settings.station.spectrumNoRadio' => 'Není připojeno žádné rádio',
			'settings.station.spectrumWaiting' => 'Čekání na spektrum z rádia…',
			'settings.station.spectrumUnavailable' => 'Zobrazení spektra není k dispozici',
			'settings.station.spectrumScopeUnavailable' => 'Toto SDR není k dispozici',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'Toto SDR sleduje rádio ${radio}',
			'settings.station.spectrumFlexNoSlice' => 'Flex nemá volný slice, na kterém by zobrazil pásmo tohoto rádia',
			'settings.station.spectrumFlexNotConnected' => 'Flex není připojen',
			'settings.station.spectrumFlexRefused' => 'Flex neotevřel slice pro zobrazení pásma tohoto rádia',
			'settings.station.spectrumFlexSliceDisconnected' => 'Některý slice na Flexu je odpojený',
			'settings.station.spectrumFlexOwnSlice' => 'Toto rádio je samo slice Flexu, s vlastním zobrazením spektra',
			'settings.station.spectrumNoDaxChannel' => 'Všechny kanály DAX IQ na tomto rádiu se používají',
			'settings.station.spectrumNoPanadapter' => 'Tento slice nemá na rádiu žádný panadaptér',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => 'Rádio odmítlo stream DAX IQ (chyba ${code})',
			'settings.station.spectrumNoUdp' => 'Data spektra z rádia se k tomuto zařízení nedostanou',
			'settings.station.spectrumTciNoIq' => 'Ze serveru TCI nepřicházejí žádná IQ data. Thetis je posílá od verze 2.10.3.13.',
			'settings.station.spectrumK4Unavailable' => 'Nelze přijímat spektrum z K4 přes LAN. Opakování pokusu…',
			'settings.station.spectrumK4RemoteUnavailable' => 'Nelze přijímat vzdálené spektrum z K4',
			'settings.station.spectrumScopeRefused' => 'Rádio odmítlo příkazy pro zobrazení spektra',
			'settings.station.spectrumOutOfRange' => 'Zobrazení spektra na rádiu je nastaveno mimo rozsah, který dokáže ukázat',
			'settings.station.spectrumBandUnsupported' => 'Spektrum z rádia nelze na tomto pásmu zobrazit',
			'settings.station.spectrumCropped' => ({required Object why}) => 'Oříznuto ze širšího rozmítání. ${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => 'Už běží maximum užších rozmítání tohoto rádia (${max})',
			'settings.station.spectrumNoSweepToSpare' => 'Rádio nemá žádné další rozmítání nazbyt',
			'settings.station.spectrumSweepFailed' => 'Toto užší rozmítání přestalo fungovat',
			'settings.station.civScopeAdjust' => 'Automaticky upravovat zobrazení spektra',
			'settings.station.civScopeAdjustApp' => 'Zobrazení spektra upravuje tato aplikace',
			'settings.station.civScopeAdjustRadio' => 'Nastavení zobrazení spektra na rádiu se používá beze změny',
			'settings.station.spectrumSdrNoRadio' => 'Čekání na frekvenci propojeného rádia…',
			'settings.station.spectrumSdrNotConnected' => 'SDR není připojeno',
			'settings.station.spectrumSdrNoIf' => 'Nastavte mezifrekvenci rádia v nastavení tohoto SDR',
			'settings.station.spectrumSdrUnreachable' => 'SDR se nemůže naladit tam, kde je rádio, nebo ho jiný program má naladěné jinde',
			'settings.station.spectrumSdrServerClosed' => 'Připojení k serveru SDR bylo ukončeno. Server může být obsazený, nemít připojený přijímač, nebo být mimo dosah',
			'settings.station.sdrTuning' => 'Anténní vstup',
			'settings.station.sdrTuningDescription' => 'Odkud přijímač bere signál. Na vlastní anténě se ladí sám podle rádia; na mezifrekvenčním výstupu rádia zůstává na mezifrekvenci.',
			'settings.station.sdrTuningIndependent' => 'Vlastní anténa',
			'settings.station.sdrTuningIfTap' => 'Mezifrekvenční výstup rádia',
			'settings.station.sdrIfHz' => 'Mezifrekvence (Hz)',
			'settings.station.sdrIfHzDescription' => 'Jen pro mezifrekvenční výstup: frekvence, na které na mezifrekvenci leží frekvence naladěná na rádiu, například 68330000 u FT-817.',
			'settings.station.sdrIfInverted' => 'Mezifrekvence je invertovaná',
			'settings.station.sdrGainDb' => 'Zisk (dB)',
			'settings.station.sdrGainDbDescription' => 'Pro automatický zisk přijímače nechte prázdné.',
			'settings.station.sdrOffsetHz' => 'Posun frekvence (Hz)',
			'settings.station.sdrOffsetHzDescription' => 'Přičte se ke každé frekvenci odeslané do přijímače, pro upkonvertor: 125000000 u Ham It Up.',
			'settings.station.sdrPpm' => 'Korekce frekvence (ppm)',
			'settings.station.rtlDirectSampling' => 'Přímé vzorkování',
			'settings.station.rtlDirectSamplingDescription' => 'Pro KV na RTL-SDR V3 bez upkonvertoru. RTL-SDR V4 dosáhne na KV i bez něj.',
			'settings.station.rtlDirectSamplingOff' => 'Vypnuto',
			'settings.station.rtlDirectSamplingI' => 'Větev I',
			'settings.station.rtlDirectSamplingQ' => 'Větev Q',
			'settings.station.rtlTcpNotAServer' => 'Toto není server rtl_tcp',
			'settings.station.rtlTcpNotes' => 'Tato položka se připojuje k **serveru rtl_tcp, který si sami spustíte** na počítači, do kterého je dongle zapojený.\n\n- **Spusťte ho** příkazem `rtl_tcp -a 0.0.0.0`, aby se k němu dostaly i ostatní počítače; na stejném počítači stačí samotné `rtl_tcp`.\n- **Port** je 1234, pokud jste server nespustili s `-p`.\n- **Jen jeden program najednou:** rtl_tcp obsluhuje jediného klienta. Aplikace je připojená, jen dokud je otevřené zobrazení spektra, a pár sekund po jeho zavření se odpojí.\n- **Na Androidu** spouští stejný server přímo v telefonu aplikace *SDR driver*.',
			'settings.station.rspTcpNotes' => 'Tato položka se připojuje k **serveru rsp_tcp, který si sami spustíte** na počítači, do kterého je RSP zapojený a kde je nainstalované API od SDRplay.\n\n- **Spusťte ho** příkazem `rsp_tcp -a 0.0.0.0`.\n- **Port** je 1234, pokud jste server nespustili s `-p`.\n- **Jen jeden program najednou:** server přijme jediného klienta. Aplikace je připojená, jen dokud je otevřené zobrazení spektra.',
			'settings.station.spyServerNoDevice' => 'SpyServer nemá připojený žádný přijímač',
			'settings.station.spyServerNotAServer' => 'Toto není SpyServer, nebo jde o verzi, se kterou tato aplikace neumí komunikovat',
			'settings.station.spyServerGarbled' => 'Datový tok ze serveru SpyServer se nepodařilo přečíst',
			'settings.station.spyServerNoSpectrum' => 'SpyServer neposílá spektrum',
			'settings.station.spyServerGain' => 'Stupeň zisku',
			'settings.station.spyServerGainDescription' => 'Od 0 po nejvyšší stupeň přijímače. Pro zachování vlastního zisku serveru nechte prázdné. Změnit ho může jen první program připojený k serveru.',
			'settings.station.sdrUsbSerial' => 'Sériové číslo',
			'settings.station.sdrUsbSerialDescription' => 'Který přijímač, pokud je jich zapojeno více. Pro použití prvního nalezeného nechte prázdné.',
			'settings.station.sdrUsbGain' => 'Stupeň zisku',
			'settings.station.sdrUsbGainDescription' => 'Od 0 do 21. Pro automatický zisk přijímače nechte prázdné.',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => 'Přijímač se nepodařilo otevřít: ${why}',
			'settings.station.sdrUsbUnavailable' => 'Tento build aplikace neumí používat přijímače na USB',
			'settings.station.sdrUsbSdrplayMissing' => 'API od SDRplay není nainstalované. Nainstalujte software SDRplay pro tento počítač a zkuste to znovu',
			'settings.station.sdrUsbSdrplayOnMac' => 'Na Macu se přijímač SDRplay připojuje přes rsp_tcp: přidejte ho jako SDRplay v síti',
			'settings.station.sdrUsbLost' => 'Přijímač se zastavil. Je stále zapojený?',
			'settings.station.sdrUsbNotes' => 'Tato položka otevírá přijímač přímo na USB tohoto počítače, bez dalšího spuštěného softwaru.\n\n- **Používat ho může vždy jen jeden program.** Nejprve zavřete SDR#, SDR++ nebo SpyServer.\n- **Ve Windows**, pokud se přijímač nenajde, potřebuje ovladač WinUSB: nainstalujte ho programem Zadig nebo instalátorem ovladačů dodávaným s SDR#.\n- **V Linuxu** potřebuje přijímač pravidlo udev, aby ho šlo otevřít bez práv roota, například v `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` pro Airspy R2 nebo Mini a `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` pro Airspy HF+. Potom ho odpojte a znovu zapojte.',
			'settings.station.sdrUsbSdrplayNotes' => 'Tato položka otevírá přijímač SDRplay přes **API od SDRplay**, které je součástí vlastního softwaru SDRplay pro Windows a Linux: ten nejprve nainstalujte.\n\n- **Používat ho může vždy jen jeden program.** Nejprve zavřete SDRuno, SDRconnect nebo SDR++.\n- **Na Macu** připojte přijímač místo toho přes `rsp_tcp` a přidejte ho jako SDRplay v síti.\n- RSPduo se používá jako jeden přijímač, na svém prvním tuneru.',
			'settings.station.spyServerNotes' => 'Tato položka se připojuje k **serveru SpyServer od Airspy**, který běží na počítači, do kterého je přijímač zapojený, nebo k některému veřejnému.\n\n- **Port** je 5555, pokud soubor `spyserver.config` na serveru neříká něco jiného.\n- **Spektrum počítá server** a posílá pár desítek kilobajtů za sekundu, takže to funguje i přes internet.\n- **Přeladit přijímač může jen první připojený program.** Dokud je připojený jiný, zobrazuje se jen to, na co je přijímač už naladěný.\n- **Pokud se připojí a hned zase odpojí,** je server plný, nebo nemá připojený přijímač.',
			'settings.station.n3fjpNoRig' => 'N3FJP nemá nastavené rozhraní rádia, takže se sleduje to, co se zadává do N3FJP, ne rádio',
			'settings.station.winkeyerKeyPort' => 'Výstup klíčování',
			'settings.station.winkeyerKeyPortDescription' => 'Do kterého ze dvou výstupních konektorů klíčovače je zapojeno vaše rádio.',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'Port ${n}',
			'settings.station.winkeyerPtt' => 'Použít PTT klíčovače',
			'settings.station.winkeyerPttDescription' => 'Klíčuje linku PTT na stejném konektoru, pro zesilovač nebo rádio, které to potřebuje. U rádia klíčovaného přes konektor klíče nechte vypnuté.',
			'settings.station.winkeyerNoAnswer' => 'Na tomto portu neodpověděl žádný WinKeyer',
			'settings.station.winkeyerStoppedAnswering' => 'WinKeyer během vysílání přestal odpovídat; zpráva byla zahozena',
			'settings.station.icomControlPort' => 'Ovládací port (UDP)',
			'settings.station.icomControlPortDescription' => 'Control Port (UDP) rádia — 50001, pokud nebyl změněn v jeho síťovém nastavení nebo přesměrován na jiný.',
			'settings.station.icomSerialPort' => 'Sériový port (UDP)',
			'settings.station.icomSerialPortDescription' => 'Serial Port (UDP) rádia — 50002, pokud nebyl změněn v jeho síťovém nastavení nebo přesměrován na jiný.',
			'settings.station.icomPortsDiffer' => 'Ovládací a sériový port se musí lišit',
			'settings.station.radioUser' => 'Uživatelské jméno rádia',
			'settings.station.radioPass' => 'Heslo rádia',
			'settings.station.radioLoginDescription' => 'Přihlašovací údaje z menu rádia Network → Remote, ne vaše heslo k WiFi.',
			'settings.station.radioUserRequired' => 'Uživatelské jméno pro vzdálené ovládání rádia je povinné',
			'settings.station.connectFailedBridgeClosed' => 'Most připojení okamžitě ukončil. Port rádia může mít obsazený jiný program na stanici: logovací program, WSJT-X nebo rigctld.',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'Most připojení okamžitě ukončil se slovy „${said}“.',
			'settings.station.connectFailedBusy' => 'Zařízení se používá',
			'settings.station.connectFailedDenied' => 'Přístup odepřen',
			'settings.station.connectFailedDevice' => 'Zařízení nenalezeno',
			'settings.station.connectFailedUnsupported' => 'Čip tohoto USB adaptéru nerozpoznal žádný ovladač. Pokud víte, o který čip jde, vyberte ho v položce Ovladač USB čipu v sekci Pokročilá nastavení.',
			'settings.station.connectFailedLines' => 'RTS/DTR se nepodařilo udržet podle nastavení, proto byl port zavřen. Jiný program mohl nechat zapnuté hardwarové řízení toku — odpojte kabel a znovu ho zapojte.',
			'settings.station.connectFailedNetwork' => 'Rádio nelze v síti najít. Zkontrolujte jeho adresu a také, že je zapnuté a dostupné.',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'Port ${port} na tomto zařízení se už používá. Zavřete vše ostatní, co na něm naslouchá, nebo port změňte.',
			'settings.station.connectFailedListen' => ({required Object port}) => 'Na portu ${port} se nepodařilo naslouchat. Vyberte port od 1024 do 65535.',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => 'Na portu ${port} se nepodařilo naslouchat: ${detail}',
			'settings.station.gpsdNoDevice' => 'gpsd nemá žádný přijímač GPS',
			'settings.station.gpsdSaid' => ({required Object message}) => 'gpsd odmítl: ${message}',
			'settings.station.gpsWaiting' => 'Čekání na data NMEA',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'Port ${port} na tomto zařízení se už používá a právě na něj přicházejí odpovědi. Zavřete vše ostatní, co na něm naslouchá — včetně dalšího uzlu PstRotator — nebo port změňte.',
			'settings.station.connectFailedTimeout' => 'Rádio neodpovědělo včas. Zkontrolujte, že je zapnuté a dostupné.',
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
			'settings.station.models.yaesuGeneric' => 'Yaesu - obecné',
			'settings.station.models.icomGeneric' => 'Icom - obecné',
			'settings.station.models.kenwoodGeneric' => 'Kenwood - obecné',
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
			'settings.station.models.elecraftGeneric' => 'Elecraft - obecné',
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
			'settings.station.models.rigctld' => 'Rádio ovládané přes rigctld',
			'settings.station.models.rigctldNodeName' => 'Moje rádio (přes rigctld)',
			'settings.station.models.flrig' => 'Rádio ovládané přes flrig',
			'settings.station.models.flrigNodeName' => 'Moje rádio (přes flrig)',
			'settings.station.models.hrd' => 'Rádio ovládané přes Ham Radio Deluxe®',
			'settings.station.models.hrdNodeName' => 'Moje rádio (přes HRD)',
			'settings.station.models.n3fjp' => 'Rádio ovládané přes N3FJP',
			'settings.station.models.n3fjpNodeName' => 'Moje rádio (přes N3FJP)',
			'settings.station.models.commander' => 'Rádio ovládané přes DXLab Commander',
			'settings.station.models.commanderNodeName' => 'Moje rádio (přes Commander)',
			'settings.station.models.antenna' => 'Anténa',
			'settings.station.models.key' => 'CW klíč',
			'settings.station.models.midiController' => 'MIDI kontrolér',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'Přijímač GPS',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'Simulované rádio',
			'settings.station.models.placeholderRadioNodeName' => 'Simulované rádio',
			'settings.station.models.simulatedRotator' => 'Simulovaný rotátor',
			'settings.station.models.simulatedSwitch' => 'Simulovaný anténní přepínač',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Koaxiální přepínač Sierra Radio CX-1',
			'settings.station.models.gs232a' => 'Rozhraní rotátoru Yaesu GS-232A',
			'settings.station.models.pstRotator' => 'PstRotator (ovládání přes UDP)',
			'settings.station.models.buddihex' => 'Stožárový rotátor BuddiHex (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Server Green Heron Everyware',
			'settings.station.models.everywareRotor' => 'Rotátor Green Heron Everyware',
			'settings.station.models.everywareSwitch' => 'Přepínač Green Heron Everyware',
			'settings.station.models.everywareDirectional' => 'Směrový přepínač Green Heron Everyware',
			'settings.station.models.otrsp' => 'Přepínač SO2R (OTRSP)',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer (libovolný přijímač)',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'Síť/WiFi',
			'settings.station.transports.networkListen' => 'Síť/WiFi (příchozí)',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'Zabezpečená síť/WiFi',
			'settings.station.transports.usbSerial' => 'Sériový port USB',
			'settings.station.transports.wifi' => 'Síť/WiFi',
			'settings.station.transports.bluetoothSerial' => 'Sériový port Bluetooth',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'Sériový port přes TCP',
			'settings.station.transports.placeholder' => 'Zástupné připojení',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'Přes jeho server Everyware',
			'settings.station.troubleshootingTitle' => 'Pokud se rádio připojí, ale nezobrazuje frekvenci',
			'settings.station.ft891Troubleshooting' => 'Rádio dostává příkazy, ale neodpovídá. Téměř vždy jde o jednu z těchto příčin:\n\n- **CAT RTS vypnuté na rádiu, nebo zapnuté Držet RTS aktivní.** Se zapnutým **CAT RTS** (menu FT-891 **05-08**) rádio mlčí, dokud je RTS v úrovni low — může jednou odpovědět při otevření portu a pak už nic. Když vyberete vlastní USB port rádia, zapne se **Držet RTS aktivní** v sekci Pokročilá nastavení. U Digirigu, SignaLinku a většiny doma vyrobených kabelů je RTS signál PTT a jeho držení v úrovni high zaklíčuje váš vysílač: místo toho vypněte CAT RTS na rádiu.\n- **Rychlost musí odpovídat** nastavení CAT RATE na rádiu (menu **05-06**). Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.',
			'settings.station.yaesuBinaryTroubleshootingTitle' => 'Pokud se rádio připojí, ale nezobrazuje frekvenci',
			'settings.station.yaesuBinaryTroubleshooting' => 'Toto rádio používá starší pětibajtový CAT od Yaesu, a když něco není v pořádku, neodpovídá vůbec. Téměř vždy jde o jednu z těchto příčin:\n\n- **Kabel musí převádět úrovně.** Konektor CAT na zadní straně není RS-232 ani USB; potřebuje CT-62 nebo obdobný adaptér. Obyčejný zvukový nebo datový kabel pro CAT fungovat nebude.\n- **Rychlost musí odpovídat** menu CAT RATE na rádiu (**#14** u FT-817, **#19** u FT-857 nebo FT-897). Při neshodě rádio nevrací nic, a už vůbec ne chybu.\n- **Nikdy nedovolte, aby cokoli na tomto portu zvedlo RTS nebo DTR.** U většiny kabelů pro tato rádia tyto linky znamenají PTT a klíčování. Výjimkou je starší rozhraní napájené z DTR: pro ně zapněte **Držet DTR aktivní** v sekci Pokročilá nastavení.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n\nTento ovladač byl napsán podle tabulky příkazů CAT zveřejněné firmou Yaesu a na žádném z těchto rádií zatím nebyl vyzkoušen. Pokud funguje jen napůl, stojí za to to nahlásit.',
			'settings.station.tenTecTroubleshootingTitle' => 'Pokud se rádio připojí, ale nezobrazuje frekvenci',
			'settings.station.tenTecEagleTroubleshooting' => '- **CAT se připojuje přes port USB-B na zadní straně.** Rádio se hlásí jako sériový port USB; ve Windows potřebuje ovladač USB to UART od Ten-Tec, který se ve Správci zařízení zobrazí jako „USB to UART (COMx)“.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený, a stejně tak aktualizační program firmwaru od Ten-Tec.\n- **Když nastavíte šířku filtru z aplikace, přestane ji ovládat knoflík BW**, dokud rádio nevypnete a znovu nezapnete. Tak to rádio prostě funguje.\n\nTento ovladač byl napsán podle referenční příručky pro programátory od Ten-Tec. Pokud funguje jen napůl, stojí za to to nahlásit, i s verzí firmwaru z menu rádia.',
			'settings.station.tenTecOrionTroubleshooting' => '- **Použijte přímý sériový kabel DB-9** do portu SERIAL DATA, ne křížený (null-modem).\n- **Tato položka drží RTS v úrovni high**, protože Orion používá RTS a CTS jako handshake. U rozhraní, které klíčuje PTT z RTS, například Digirig, vypněte Držet RTS aktivní v sekci Pokročilá nastavení, jinak rádio začne vysílat, jakmile se aplikace připojí.\n- **CW z aplikace vyžaduje zapnutý interní klíčovač rádia.** Když je vypnutý, rádio ignoruje, co aplikace posílá.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n\nTento ovladač byl napsán podle referenční příručky pro programátory od Ten-Tec a na Orionu zatím nebyl vyzkoušen. Pokud funguje jen napůl, stojí za to to nahlásit, i s verzí firmwaru z menu rádia.',
			'settings.station.tenTecNoCw' => 'Firmware tohoto rádia nepřijímá CW z aplikace. Ten-Tec tuto možnost přidal ve firmwaru 1.366 pro Orion.',
			'settings.station.tenTecKeyerOff' => 'Interní klíčovač rádia je vypnutý, rádio proto ignoruje CW posílané z aplikace. Zapněte klíčovač v menu rádia.',
			'settings.station.guohetecTroubleshootingTitle' => 'Pokud se rádio připojí, ale nezobrazuje frekvenci',
			'settings.station.guohetecTroubleshooting' => 'Q900 má dva protokoly CAT a tato položka používá jeho nativní protokol, ne napodobeninu FT-817. Vyberte zde **Guohetec Q900**, ne FT-817 — napodobenina podporuje méně příkazů a rádio neříká, který z protokolů používá.\n\n- **CAT jde přes kabel USB-C**, který připojuje i zvukovou kartu. Na rychlosti u něj nezáleží; port ignoruje, na co je nastavený.\n- **Nikdy nedovolte, aby cokoli na tomto portu zvedlo RTS nebo DTR.** U sériového kabelu tyto linky znamenají PTT a klíčování.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n- **Rádio druhé generace se chová jinak** než rádio první generace. Dlouze stiskněte Menu, pak About: HW 2.0 je druhá generace.\n\nTento ovladač byl napsán podle protokolu zveřejněného výrobcem a na žádném z těchto rádií zatím nebyl vyzkoušen. Pokud funguje jen napůl, stojí za to to nahlásit.',
			'settings.station.thetisTroubleshootingTitle' => 'Pokud se rádio nepřipojí, nebo se připojí, ale aplikace ho nesleduje',
			'settings.station.thetisTroubleshooting' => 'Tato položka se připojuje k programu **Thetis**, který rádio ovládá, ne k rádiu samotnému: ANAN vlastní CAT nemá.\n\n- **Server CAT v programu Thetis musí běžet.** V programu Thetis otevřete Setup → Serial/Network/Midi CAT → Network a zaškrtněte **Server Running**. Není to server TCI, to je něco jiného.\n- **Port** je 13013, pokud jste ho tam nezměnili.\n- **Z jiného počítače** musí server programu Thetis naslouchat na své síťové adrese místo 127.0.0.1 a jeho firewall musí port propouštět.\n- **Jmenovitý výkon** je to, co rádio dá při plném vybuzení: 100 W u většiny ANANů, 200 W u 8000DLE, 10 W u 10E. Aplikace nastavuje výkon jako jeho podíl.\n- **CW zprávy se vysílají přes klíčovač CWX programu Thetis.** Pokud některá neodejde, otevřete v programu Thetis okno CWX a zkuste to znovu.\n\nTato položka byla napsána podle zveřejněné referenční příručky CAT programu Thetis a na rádiu zatím nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.',
			'settings.station.tciTroubleshootingTitle' => 'Pokud se rádio nepřipojí, nebo se připojí, ale aplikace ho nesleduje',
			'settings.station.thetisTciTroubleshooting' => 'Tato položka se připojuje k programu **Thetis**, který rádio ovládá, přes **TCI**, ne k rádiu samotnému: ANAN vlastní CAT nemá. V programu Thetis musí běžet **server TCI**; nastavuje se v jeho Setupu, odděleně od jeho serveru CAT přes TCP/IP. Zobrazení spektra vyžaduje Thetis 2.10.3.13 nebo novější.',
			'settings.station.expertSdrTciTroubleshooting' => 'Tato položka se připojuje k programu **ExpertSDR3**, který rádio ovládá, přes **TCI**. V nastavení ExpertSDR3 musí být zapnutý **server TCI**.',
			'settings.station.tciTroubleshooting' => '- **Port** je 50001, pokud jste ho tam nezměnili. ExpertSDR2 používal 40001.\n- **Z jiného počítače** musí server naslouchat na své síťové adrese místo 127.0.0.1 a jeho firewall musí port propouštět.\n- **Jmenovitý výkon** je to, co rádio dá při plném vybuzení. Aplikace nastavuje výkon jako jeho podíl.\n\nTato položka byla napsána podle specifikace TCI a na rádiu zatím nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.',
			'settings.station.yaesuTroubleshootingTitle' => 'Pokud se rádio připojí, ale nezobrazuje frekvenci',
			'settings.station.yaesuTroubleshooting' => 'Rádio dostává příkazy, ale neodpovídá. Téměř vždy jde o jednu z těchto příčin:\n\n- **CAT RTS musí být na rádiu vypnuté (OFF).** Když je zapnuté, rádio čeká na handshake linku, kterou aplikace drží v úrovni low. U rozhraní Digirig, SignaLink a u většiny doma vyrobených kabelů je tatáž linka PTT, takže její zvednutí by zaklíčovalo váš vysílač. Na vlastním USB portu rádia je alternativou volba **Držet RTS aktivní** v sekci Pokročilá nastavení. Kde toto nastavení v rádiu najdete, se liší podle modelu (na FT-891 je to menu **05-08**).\n- **Rychlost musí odpovídat** položce CAT RATE v menu rádia. Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n- **Módy se řídí tabulkou FT-891.** Většina rádií Yaesu jí odpovídá, ale rádio, které čísluje módy jinak, u nich zobrazí a nastaví nesprávný mód. Frekvence se to netýká.',
			'settings.station.ftdx3000Troubleshooting' => '**Menu 037 CAT SELECT musí být nastaveno na USB**, má-li CAT běžet přes USB port rádia; při nastavení RS232C je CAT na konektoru na zadním panelu.\n\nTato položka byla napsána podle zveřejněné dokumentace CAT a na FTDX3000 nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.',
			'settings.station.yaesuRs232Troubleshooting' => 'Rádio dostává příkazy, ale neodpovídá. Téměř vždy jde o jednu z těchto příčin:\n\n- **Konektor CAT je RS-232.** Potřebuje převodník USB na sériový port a přímý (nekřížený) kabel DB-9 — křížený (null-modem) kabel linky prohodí a rádio nikdy nic nedostane.\n- **CAT RTS musí být na rádiu vypnuté (OFF).** Když je zapnuté, rádio čeká na handshake linku, kterou aplikace drží v úrovni low, pokud není v sekci Pokročilá nastavení zapnuto **Držet RTS aktivní**.\n- **Rychlost musí odpovídat** položce CAT RATE v menu rádia. Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n\nTato položka byla napsána podle zveřejněné dokumentace CAT a na žádném z těchto rádií nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.',
			'settings.station.yaesuUsbTroubleshooting' => 'Rádio dostává příkazy, ale neodpovídá. Téměř vždy jde o jednu z těchto příčin:\n\n- **Použijte první ze dvou USB portů rádia.** CAT bývá na prvním (ve Windows COM port **Enhanced**); druhý (**Standard**) slouží pro PTT a klíčování. Výběr portu ukazuje na ten první všude, kde je dokáže rozlišit.\n- **Na rádiu vypněte CAT RTS, nebo zapněte Držet RTS aktivní.** Když je v menu rádia **CAT RTS** zapnuté, rádio mlčí, dokud je RTS v úrovni low — při otevření portu může jednou odpovědět a pak už nic. Výběr vlastního USB portu rádia zapne v sekci Pokročilá nastavení volbu **Držet RTS aktivní**. U rozhraní Digirig, SignaLink a u většiny doma vyrobených kabelů je RTS zároveň PTT a jeho držení v úrovni high zaklíčuje váš vysílač: v takovém případě raději vypněte CAT RTS na rádiu.\n- **Rychlost musí odpovídat** položce CAT RATE v menu rádia. Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.',
			'settings.station.k4SerialNotes' => 'Připojte se do zadního konektoru USB-B (PC) na K4. Pro CAT lze použít USB-PC1 i USB-PC2; zvolte nepoužívaný port a rychlost nastavte podle položky Serial USB-PCn: Baud Rate v rádiu. Tato aplikace předvyplní 38400; v případě potřeby hodnotu změňte. Jiná aplikace musí použít druhý port nebo Ethernet.\n\nToto připojení ovládá rádio a jeho klíčovače; zvuk do této aplikace nepřenáší.',
			'settings.station.k4TcpNotes' => 'Připojte ethernetový konektor K4 k místní síti. Zadejte název hostitele nebo IP adresu rádia a CAT port 9200. Když je zobrazen panadaptér nebo vodopád, používá tato aplikace stejného hostitele na pevném portu 9201; změna CAT portu port spektra nemění.\n\nSpektrum zobrazuje hlavní přijímač. Ovládací prvky přiblížení, referenční úrovně a rychlosti ovlivňují jen zobrazení v této aplikaci. Přenos zvuku není podporován.',
			'settings.station.k4PowerTimeout' => 'Výkon K4 nebyl změněn, protože rádio nepotvrdilo svůj výstupní rozsah. Zkuste to znovu.',
			'settings.station.k4RemoteNotes' => 'Povolte na K4 vzdálený přístup a zadejte jeho síťové heslo. Main a Sub sdílejí jedno šifrované připojení pro ovládání rádia i spektrum. Výchozí port je 9204; při připojení na dálku zadejte svůj přesměrovaný port.\n\nPřehrávání zvuku a přenos zvuku z mikrofonu nejsou podporovány.',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'Přijímač Sub na K4 je vypnutý',
			'settings.station.k4RemotePasswordRequired' => 'Pro zabezpečené připojení zadejte síťové heslo K4.',
			'settings.station.k4RemoteHandshakeFailed' => 'S K4 se nepodařilo navázat zabezpečené připojení. Zkontrolujte jeho síťové heslo a nastavení vzdáleného přístupu.',
			'settings.station.k4RemoteUnreachable' => 'Zabezpečené připojení K4 je nedostupné. Zkontrolujte jeho adresu, port a nastavení vzdáleného přístupu.',
			'settings.station.k4PowerRange' => 'Výkon K4 musí být 0,1–110 W, nebo 0,0001–0,01 W, když je aktivní miliwattový výstup transvertoru.',
			'settings.station.k3CwVoxOff' => 'VOX je pro CW vypnutý, takže rádio generuje jen příposlech. Chcete-li vysílat do éteru, krátce stiskněte na rádiu VOX.',
			'settings.station.elecraftTroubleshootingTitle' => 'Pokud se rádio připojí, ale nezobrazuje frekvenci',
			'settings.station.elecraftTroubleshooting' => 'Rádia Elecraft komunikují protokolem Kenwood CAT a KX2 i KX3 takto byly vyzkoušeny — VFO oběma směry, přepínání módů i naladění na nulový zázněj v CW fungují.\n\nPokud rádio neodpovídá, téměř vždy jde o jednu z těchto příčin:\n\n- **Rychlost musí odpovídat** rychlosti nastavené v položce **RS232** v menu rádia. Z výroby je nastaveno 38400. Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n\n**Pokud je frekvence správně, ale mód špatně**, dejte nám vědět. Položky KX2 a KX3 čtou mód z pozice ve stavové odpovědi rádia, kterou jsme určili podle rádií, jež jsme měli k dispozici, a o firmwaru, který ho dává jinam, se dozvíme jen z hlášení.\n\nO K3 zatím nemáme žádné zprávy, takže pokud ho používáte, napište nám prosím, jak se chová. K4 má vlastní položku.',
			'settings.station.lab599TroubleshootingTitle' => 'Pokud se rádio připojí, ale nezobrazuje frekvenci',
			'settings.station.lab599Troubleshooting' => 'Řada TX-500 komunikuje protokolem Kenwood CAT. Frekvence a mód byly vyzkoušeny přes LiNK500MP; výkon a měřidla jsou napsány podle referenční příručky CAT od Lab599, proto prosím nahlaste, jak to dopadne, ať už to funguje, nebo ne.\n\n- **Rychlost musí odpovídat** nastavení CAT v rádiu, tedy 9600, pokud jste ho neměnili. Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Vyberte na rádiu protokol CAT.** TS-2000 pokrývá frekvenci, mód a výkon. LAB599 navíc aplikaci umožní přepnout rádio do DIG, vidět, že v DIG vysílá, a číst jeho napájecí napětí.\n- **Přes LiNK500MP**: stiskněte knoflík VFO a asi tři sekundy ho držte, tím předáte ovládání přes CAT tomuto rozhraní.\n- **Nastavte na LiNK500MP režim podle připojení**: Mode 3 pro Bluetooth, Mode 4 pro Bluetooth LE. V jiném režimu ho vyhledávání Bluetooth LE nenajde.\n- **Přes Bluetooth** se LiNK500MP spáruje jako dva sériové porty a CAT je jen na jednom z nich. Pokud rádio mlčí, vyberte ten druhý.',
			'settings.station.lab599TroubleshootingIos' => 'Řada TX-500 komunikuje protokolem Kenwood CAT. Frekvence a mód byly vyzkoušeny přes LiNK500MP; výkon a měřidla jsou napsány podle referenční příručky CAT od Lab599, proto prosím nahlaste, jak to dopadne, ať už to funguje, nebo ne.\n\n- **Nastavte LiNK500MP do Mode 4**, jeho režimu Bluetooth LE, ještě než ho začnete vyhledávat. V jiném režimu ho iPhone ani iPad nenajde.\n- **Předejte ovládání přes CAT rozhraní LiNK500MP**: stiskněte knoflík VFO na rádiu a asi tři sekundy ho držte.\n- **Vyberte na rádiu protokol CAT.** TS-2000 pokrývá frekvenci, mód a výkon. LAB599 navíc aplikaci umožní přepnout rádio do DIG, vidět, že v DIG vysílá, a číst jeho napájecí napětí.',
			'settings.station.rgoTroubleshootingTitle' => 'Pokud se rádio připojí, ale nezobrazuje frekvenci',
			'settings.station.rgoTroubleshooting' => 'RGO ONE komunikuje protokolem Kenwood CAT přes svůj USB port, a to od firmwaru 1.11 (ten svůj zjistíte v menu 37). Frekvence, mód, vysílání, výkon, S-metr i klíčování CW byly na rádiu vyzkoušeny.\n\n- **Použijte USB port.** Hlásí se jako sériový port a odpovídá při jakékoli rychlosti: menu 22 nastavuje jen rychlost zadního TTL portu CAT.\n- **Volby Držet RTS aktivní a Držet DTR aktivní nechte vypnuté** (v Pokročilých nastaveních). Se zapnutými menu 32 a 33 rádio klíčuje CW linkou DTR a vysílá na RTS.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.',
			'settings.station.kenwoodTroubleshootingTitle' => 'Pokud se rádio připojí, ale nezobrazuje frekvenci',
			'settings.station.kenwoodTroubleshooting' => 'Tento ovladač je ověřen s rádii Kenwood TS-590SG a TS-480, QRP Labs QMX a QCX-mini a Elecraft KX2 a KX3. Zbytek řady je napsán podle zveřejněných referenčních příruček CAT, proto prosím nahlaste, jak to dopadne, ať už to funguje, nebo ne.\n\nPokud rádio neodpovídá, téměř vždy jde o jednu z těchto příčin:\n\n- **Rychlost musí odpovídat** nastavení CAT v menu rádia. Při neshodě rádio vrací nesmysly nebo nic, ale nikdy chybu.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.\n- **U některých rádií je třeba CAT povolit** v menu, jinak neodpovídají vůbec.\n- **Rádia Kenwood čekají na RTS**: jejich port CAT ho používá jako handshake, takže musí být zapnuto Držet RTS aktivní (v Pokročilých nastaveních). Připojení nastavené v době, kdy tato volba nebyla ve výchozím stavu zapnutá, ji může mít vypnutou. U rozhraní Digirig nebo u jiného kabelu, který klíčuje PTT linkou RTS, ji vypněte, jinak bude rádio vysílat.\n\n**Stejným protokolem komunikuje i několik SDR front-endů**, takže tuto položku stojí za to vyzkoušet i s nimi; rádia Elecraft jsou uvedena zvlášť, pod Elecraft. Pokud je frekvence správně, ale mód je špatně nebo chybí, je to právě ta část, která se v rámci řady liší — aplikace ho odvozuje z údajů rádia a v nouzi se zeptá přímo, takže se mód může jen opožďovat.',
			'settings.station.statusConnected' => 'Připojeno',
			'settings.station.statusLost' => 'Odpojeno',
			'settings.station.notConfigured' => 'Nenakonfigurováno',
			'settings.station.currentConfiguration' => 'Aktuální konfigurace',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => 'Zprávy se řadí do fronty místo přerušování',
			'settings.station.so2rQueueMessagesDescription' => 'Při dvou rádiích zpráva pro jedno počká, dokud druhé vysílá, místo aby jeho vysílání přerušila.',
			'settings.station.so2rSwitch' => 'Přepínač SO2R',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => 'Vestavěný v rádiu ${radio}',
			'settings.station.so2rSwitchComputer' => 'Tento počítač',
			'settings.station.so2rSwitchSettings' => 'Nastavení přepínače SO2R',
			'settings.station.so2rStereo' => 'Stereo: rádio A vlevo, rádio B vpravo',
			'settings.station.so2rListenWhileTransmitting' => 'Poslouchat druhé rádio při vysílání',
			'settings.station.noRadioBSelected' => 'Není vybráno rádio B',
			'settings.station.radioMode' => 'Mód rádia',
			'settings.station.keyerNotSupported' => 'Aktuální rádio nepodporuje',
			'settings.station.catControlPreferences' => 'Předvolby ovládání přes CAT',
			'settings.station.chooseTransceiver' => 'Vyberte rádio',
			'settings.station.configurationSection' => 'Další podrobnosti',
			'settings.station.noTransceiverSelected' => 'Není vybráno žádné rádio',
			'settings.station.makeMainVfo' => ({required Object name}) => 'Použít ${name} pro hlavní VFO',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, zero: 'Žádná rádia', one: '${count} rádio', few: '${count} rádia', other: '${count} rádií', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} anténa', few: '${count} antény', other: '${count} antén', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} další zařízení', few: '${count} další zařízení', other: '${count} dalších zařízení', ), 
			'settings.station.equipmentInventory' => 'Seznam vybavení',
			'settings.station.equipmentInUse' => 'Ovládání rádia',
			'settings.station.noTransceiver' => 'Žádné',
			'settings.station.peerRadioNotAvailable' => 'Není k dispozici',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => 'Na zařízení ${device}',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} je na jiném zařízení',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'Toto rádio je připojeno k zařízení ${device}. Jeho připojení a nastavení se konfigurují na tom zařízení.',
			'settings.station.antennaInUse' => 'Používaná anténa',
			'settings.station.loggedKey' => 'Používaný klíč',
			'settings.station.chooseLocationSource' => 'Vyberte, odkud se bere poloha',
			'settings.station.locationFromThis' => ({required Object name}) => 'Brát polohu z ${name}',
			'settings.station.systemLocation.windows' => 'Polohové služby Windows',
			'settings.station.systemLocation.macos' => 'Polohové služby macOS',
			'settings.station.systemLocation.linux' => 'Polohové služby Linuxu',
			'settings.station.systemLocation.browser' => 'Poloha z prohlížeče',
			'settings.station.systemLocation.device' => 'Poloha zařízení',
			'settings.station.scopeInUse' => 'Zdroj spektra',
			'settings.station.scopeRadiosOwn' => 'Vlastní zobrazení spektra rádia',
			'settings.station.split' => 'Split',
			'settings.station.splitSwap' => 'Prohodit A/B',
			'settings.station.splitCopy' => 'Kopírovat A do B',
			'settings.station.splitMode' => 'Režim',
			'settings.station.splitNormal' => 'Normální',
			'settings.station.splitNormalDetail' => 'Normální (RX na A, TX a ladění na B)',
			'settings.station.splitRunning' => 'Run',
			'settings.station.splitRunningDetail' => 'Run (RX a ladění na A, TX na B)',
			'settings.station.secondReceiver' => 'Druhý přijímač',
			'settings.station.secondReceiverFollows' => 'Druhý přijímač sleduje',
			'settings.station.secondReceiverFollowsNothing' => 'Nic, ladí se samostatně',
			'settings.station.secondReceiverFollowsReceive' => 'Přijímací frekvenci',
			'settings.station.secondReceiverFollowsTransmit' => 'Vysílací frekvenci',
			'settings.station.keyInUse' => 'Klíčování CW',
			'settings.station.phoneKeying' => 'Hlasové klíčování',
			'settings.station.phoneKeyingNone' => 'Žádné',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => 'Paměti v rádiu ${radio}',
			'settings.station.phoneKeyingComputer' => 'Zvuk v tomto počítači',
			'settings.station.phoneKeyingComputerWords' => 'Zvuk a slova v tomto počítači',
			'settings.station.phoneKeyingOff' => 'Hlasové klíčování je vypnuté',
			'settings.station.computerVoiceSettings' => 'Zvuk počítače',
			'settings.station.cwKeyingOptions' => 'Možnosti klíčování CW',
			'settings.station.noneSelected' => 'Žádný',
			'settings.station.moreSettings' => 'Další nastavení',
			'settings.station.icomCivTroubleshootingTitle' => 'Pokud se pro stejné rádio objeví dva sériové porty',
			'settings.station.icomCivTroubleshooting' => 'Některá rádia Icom, mezi nimi i IC-705, se hlásí **dvěma** sériovými porty USB najednou (Icom jim říká Port A a Port B) a oba jsou ve výchozím stavu nastaveny na CI-V. Tato aplikace ani váš operační systém je jinak nedokážou rozlišit: stejné USB vendor/product ID se prostě objeví dvakrát, zde někdy s příponou `#2`. **Správný je obvykle Port A** — zpravidla ten, který váš operační systém nebo prohlížeč uvádí jako první, a kde tato aplikace oba porty dokáže rozlišit, označí ho jako doporučený. Pokud příkazy odcházejí a rádio vůbec neodpovídá, zkuste jako další ten druhý port.',
			'settings.station.civAddressTroubleshootingTitle' => 'Pokud rádio vůbec neodpovídá',
			'settings.station.civAddressTroubleshooting' => '- **CI-V adresa musí odpovídat** nastavení v menu rádia. Tato položka předvyplní adresu, se kterou se model dodává, ale právě u rádia, které sdílí sběrnici CI-V s dalšími, se adresa mění. Rámec odeslaný na špatnou adresu je mlčky ignorován, což vypadá úplně stejně jako vadný kabel.\n- **Rychlost musí odpovídat** položce CI-V BAUD RATE v rádiu (u USB je to CI-V USB Baud Rate). Nastavte v rádiu stejné číslo, jaké je uvedeno zde, **ne Auto**. S nastavením Auto se některá rádia, mezi nimi i IC-7300, připojí a asi po minutě přestanou odpovídat.\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **CI-V adresa musí odpovídat** nastavení v menu rádia. Tato položka předvyplní adresu, se kterou se model dodává, ale právě u rádia, které sdílí sběrnici CI-V s dalšími, se adresa mění. Rámec odeslaný na špatnou adresu je mlčky ignorován, což vypadá úplně stejně jako vadný kabel.\n${speed}\n- **Port může držet jiná aplikace**: WSJT-X, fldigi i rigctld ho nechávají otevřený.',
			'settings.station.icomUsbSpeedFollows' => '- **Rychlost se nenastavuje.** Přes USB toto rádio komunikuje rychlostí, jakou používá počítač, a tato položka vždy používá 115200, tedy rychlost, kterou potřebuje zobrazení spektra.',
			'settings.station.ic7610UsbSpeed' => '- **Nastavte CI-V USB Baud Rate na 115200**, tedy rychlost, kterou tato položka vždy používá, protože ji potřebuje zobrazení spektra — **ne Auto**. Rádio nastavené na jakoukoli jinou rychlost mlčí.',
			'settings.station.civTransceiveTitle' => 'Pokud aplikace sleduje rádio se zpožděním',
			'settings.station.civTransceive' => 'Pokud aplikaci trvá několik sekund, než ukáže změnu frekvence nebo módu provedenou na rádiu, zapněte v rádiu nastavení **CI-V Transceive** (u většiny současných modelů v SET > Connectors > CI-V). Když je zapnuté, rádio hlásí každou změnu v okamžiku, kdy k ní dojde. Když je vypnuté, aplikace změnu uvidí až při dalším dotazu, tedy jednou za několik sekund.',
			'settings.station.ic7300Mk2Note' => '\n- **IC-7300 MK2** se dodává s adresou `B6`, ne s `94`, která je předvyplněna zde — vyberte raději položku IC-7300 MK2.',
			'settings.station.ic705PortNote' => '\n- **IC-705** se hlásí dvěma sériovými porty USB, oba jsou pojmenované po rádiu. CI-V je na **prvním** z nich a na ten výběr portu ukazuje všude, kde je dokáže rozlišit.',
			'settings.station.ic7760PortNote' => '\n- **IC-7760** komunikuje protokolem CI-V na **Portu A** ze dvou sériových portů USB, kterými se hlásí.',
			'settings.station.x6100PortNote' => '\n- **X6100** komunikuje protokolem CI-V na portu **DEV** — druhém ze dvou sériových portů, kterými se hlásí, a právě na ten výběr portu ukazuje.',
			'settings.station.rigctldTroubleshootingTitle' => 'Pokud se aplikace nemůže připojit',
			'settings.station.rigctldTroubleshooting' => 'Tato položka se připojuje k **démonu rigctld, kterého si spouštíte sami**, ne přímo k rádiu — s rádiem komunikuje backend Hamlib, který podporuje stovky modelů.\n\n- **Démon už musí běžet**, např. `rigctld -m 1035 -r /dev/ttyUSB0`. Číslo modelu svého rádia zjistíte příkazem `rigctl -l`.\n- **Z jiného počítače** ho spusťte s `-T 0.0.0.0`: ve výchozím stavu rigctld přijímá připojení jen z počítače, na kterém běží.\n- **Port** je 4532, pokud jste démona nespustili s `-t`.\n- Pokud po připojení chybí frekvence, obvykle to znamená, že se s rádiem nedokáže spojit sám démon. Vyzkoušejte to příkazem `rigctl -m 2 f` na počítači, kde démon běží.',
			'settings.station.flrigTroubleshootingTitle' => 'Pokud se aplikace nemůže připojit',
			'settings.station.flrigTroubleshooting' => 'Tato položka se připojuje k **programu flrig, který si spouštíte sami**, ne přímo k rádiu — s rádiem komunikuje flrig, který podporuje většinu značek a modelů.\n\n- **flrig už musí běžet**, s nastaveným a připojeným rádiem.\n- **Port** je 12345, pokud jste ho nezměnili v konfiguraci programu flrig (Config → Setup → Server).\n- **Z jiného počítače** se ujistěte, že je server programu flrig dostupný. Naslouchá na všech rozhraních, ale váš firewall může být proti.\n- Když po připojení chybí frekvence, obvykle to znamená, že se k rádiu nedostane sám flrig. Zkontrolujte, že displej programu flrig sleduje ladění rádia.',
			'settings.station.hrdTroubleshootingTitle' => 'Pokud se aplikace nemůže připojit',
			'settings.station.hrdTroubleshooting' => 'Tato položka se připojuje k **programu Rig Control z Ham Radio Deluxe, který běží na vašem počítači**, ne přímo k rádiu — s rádiem komunikuje HRD.\n\n- **Rig Control už musí běžet** a být připojený k rádiu.\n- **Jeho IP server musí být povolený.** Rig Control komunikuje s jinými programy jen přes něj.\n- **Port** je 7809, pokud jste ho nezměnili v nastavení IP serveru.\n- **Z jiného počítače** se ujistěte, že váš firewall připojení propustí.\n\nTato položka vznikla podle zveřejněných popisů protokolu HRD a s HRD samotným nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.',
			'settings.station.n3fjpTroubleshootingTitle' => 'Pokud se aplikace nemůže připojit',
			'settings.station.n3fjpTroubleshooting' => 'Tato položka se připojuje k **logovacímu programu N3FJP, který běží na vašem počítači**, ne přímo k rádiu — s rádiem komunikuje N3FJP.\n\n- **API programu musí být zapnuté**: Settings → Application Program Interface, zaškrtněte **TCP API Enabled**.\n- **Port** je 1100, pokud jste ho tam nezměnili.\n- **N3FJP musí mít nastavené rozhraní k rádiu**, aby mohl rádio sledovat nebo ladit. Bez něj hlásí jen to, co je napsáno v jeho zadávacím okně.\n- N3FJP hlásí jen pásmo, mód a frekvenci: výkon ani stav vysílání ne.\n\nTato položka vznikla podle zveřejněného API programu N3FJP a s N3FJP samotným nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.',
			'settings.station.commanderTroubleshootingTitle' => 'Pokud se aplikace nemůže připojit',
			'settings.station.commanderTroubleshooting' => 'Tato položka se připojuje k **programu DXLab Commander, který běží na vašem počítači**, ne přímo k rádiu — s rádiem komunikuje Commander.\n\n- **Commander už musí běžet** a být připojený k rádiu.\n- **Jeho síťová služba musí být zapnutá**: tlačítko **Net Serv** v panelu Radio v okně Configuration programu Commander.\n- **Port** je 52002, třetí port bloku začínajícího na **Base Port** služby Net Serv (52000, pokud jste ho nezměnili).\n- **Z jiného počítače** se ujistěte, že váš firewall připojení propustí.\n\nTato položka vznikla podle zveřejněných TCP zpráv programu Commander a s programem Commander samotným nebyla vyzkoušena. Pokud funguje jen napůl, stojí za to to nahlásit.',
			'settings.station.ic705TroubleshootingTitle' => 'Pokud rádio vůbec neodpovídá',
			'settings.station.ic705Troubleshooting' => 'Rádio má **jedinou** relaci vzdáleného ovládání. Když přihlášení ignoruje, téměř vždy ji používá něco jiného.\n\n- **Zavřete všechny ostatní klienty.** Program wfview nebo RS-BA1 připojený ke stejnému rádiu drží tuto jedinou relaci a přihlášení odsud je po tu dobu prostě ignorováno.\n- **Zkontrolujte síťová nastavení rádia.** WLAN musí být zapnutá, rádio musí být ve stejné síti a jeho funkce vzdáleného ovládání (Network) musí být povolená.\n- **Porty musí odpovídat** portům Control Port a Serial Port (UDP) rádia, nebo portům, které jsou na ně přesměrované. Na špatném portu je jen ticho, stejně jako u vypnutého rádia.\n- **Vypněte a znovu zapněte WLAN rádia**, pokud zůstává zaseknuté. Tím se relace zaseknutá v rádiu spolehlivě uvolní.\n\n**Špatné heslo rádio výslovně odmítne**, neodpoví na ně tichem. Pokud jste se dostali sem, a ne ke zprávě „odmítnuto“, heslem to není.',
			'settings.station.icomLanTroubleshooting' => 'Rádio má **jedinou** relaci vzdáleného ovládání. Když přihlášení ignoruje, téměř vždy ji používá něco jiného.\n\n- **Zavřete všechny ostatní klienty.** Program wfview, RS-BA1 nebo Remote Utility od Icomu připojený ke stejnému rádiu drží tuto jedinou relaci a přihlášení odsud je po tu dobu prostě ignorováno.\n- **Zkontrolujte síťová nastavení rádia.** Jeho port LAN musí být připojen do stejné sítě jako toto zařízení, musí být zapnuté **Network Control** a uživatelské jméno a heslo musí být v rádiu nastavené jako síťový uživatel.\n- **Porty musí odpovídat** portům Control Port a Serial Port (UDP) rádia, nebo portům, které jsou na ně přesměrované. Na špatném portu je jen ticho, stejně jako u vypnutého rádia.\n- **Pokud se připojí, ale vůbec neodpovídá**, musí zdejší CI-V adresa odpovídat menu CI-V ADDRESS rádia. Tato položka předvyplňuje adresu, se kterou se model dodává.\n- **Rádio vypněte a zapněte**, pokud zůstává zaseknuté.',
			'settings.station.statusStale' => 'Neodpovídá',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => 'Nepřipojeno',
			'settings.station.statusConnecting' => 'Připojování…',
			'settings.station.statusDisconnecting' => 'Odpojování…',
			'settings.station.statusError' => 'Připojení selhalo',
			'settings.station.currentRadioSettings' => 'Aktuální nastavení rádia',
			'settings.station.antennaBands' => 'Pásma',
			'settings.station.antennaType' => 'Typ antény',
			'settings.station.antennaTypeRequired' => 'Vyberte typ antény',
			'settings.station.antennaTypes.dipole' => 'Dipól',
			'settings.station.antennaTypes.vertical' => 'Vertikál',
			'settings.station.antennaTypes.yagiBeam' => 'Yagi / směrovka',
			'settings.station.antennaTypes.loop' => 'Smyčka',
			'settings.station.antennaTypes.longWire' => 'Dlouhý drát / EFHW',
			'settings.station.antennaTypes.otherType' => 'Jiné',
			'settings.station.keyType' => 'Typ klíče',
			'settings.station.keyTypeRequired' => 'Vyberte typ klíče',
			'settings.station.keyTypes.straight' => 'Ruční klíč',
			'settings.station.keyTypes.sideswiper' => 'Pilka (sideswiper)',
			'settings.station.keyTypes.bug' => 'Bug (mechanický poloautomat)',
			'settings.station.keyTypes.fullyAutomatic' => 'Plně automatický klíčovač',
			'settings.station.keyTypes.singlePaddle' => 'Jednopádlová pastička',
			'settings.station.keyTypes.dualPaddle' => 'Dvoupádlová pastička',
			'settings.station.keyTypes.computerDriven' => 'Klíčování počítačem',
			'settings.station.keyTypes.otherType' => 'Jiné',
			'settings.station.softwareIntermediaries' => 'Zprostředkující programy',
			'settings.station.otherBrands' => 'Ostatní výrobci',
			'settings.station.otherEquipment' => 'Další vybavení (antény, klíče atd.)',
			'settings.station.developmentTools' => 'Vývojářské nástroje',
			'settings.station.newAntenna' => 'Nová anténa',
			'settings.station.newKey' => 'Nový klíč',
			'settings.station.newKeyer' => 'WinKeyer (K1EL nebo kompatibilní)',
			'settings.station.newMidiController' => 'MIDI kontrolér',
			'settings.station.newGpsReceiver' => 'GPS přijímač (USB, sériový nebo síťový)',
			'settings.station.newGpsd' => 'gpsd (GPS démon)',
			'settings.station.midi.name' => 'Název',
			'settings.station.midi.device' => 'Zařízení',
			'settings.station.midi.deviceNone' => 'Vyberte zařízení',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name} (nepřipojeno)',
			'settings.station.midi.statusConnected' => 'Připojeno',
			'settings.station.midi.statusWaiting' => 'Nepřipojeno — zapojte ho nebo zapněte',
			'settings.station.midi.statusNoDevice' => 'Vyberte, které zařízení je tento kontrolér',
			'settings.station.midi.statusUnavailable' => 'MIDI není na tomto zařízení k dispozici',
			'settings.station.midi.statusFailed' => ({required Object message}) => 'Nepodařilo se ho otevřít: ${message}',
			'settings.station.midi.lastMessage' => 'Poslední zpráva',
			'settings.station.midi.lastNone' => 'Pohněte ovládacím prvkem a uvidíte, co posílá',
			'settings.station.midi.notMapped' => 'nepřiřazeno',
			'settings.station.midi.shortcut' => ({required Object command}) => 'zkratka ${command}',
			'settings.station.midi.sectionRadioA' => 'Rádio A',
			'settings.station.midi.sectionRadioB' => 'Rádio B',
			'settings.station.midi.radioBNeedsSo2r' => 'Ovládací prvky rádia B fungují jen při zapnutém SO2R.',
			'settings.station.midi.sectionKeying' => 'Zprávy',
			'settings.station.midi.learn' => 'Naučit',
			'settings.station.midi.learning' => 'Pohněte ovládacím prvkem…',
			'settings.station.midi.clear' => 'Vymazat',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'Je potřeba tlačítko nebo pad — zkuste jiný prvek',
			'settings.station.midi.needsEncoder' => 'Je potřeba knoflík posílající CC — zkuste jiný prvek',
			'settings.station.midi.needsFader' => 'Je potřeba knoflík nebo jezdec — zkuste jiný prvek',
			'settings.station.midi.coding' => 'Kódování',
			'settings.station.midi.codings.relative' => 'Relativní (automaticky)',
			'settings.station.midi.codings.twos' => 'Relativní (dvojkový doplněk)',
			'settings.station.midi.codings.offset64' => 'Relativní (posun 64)',
			'settings.station.midi.codings.sign' => 'Relativní (znaménkový bit)',
			'settings.station.midi.codings.absolute' => 'Absolutní knoflík',
			'settings.station.midi.step' => 'Krok',
			'settings.station.midi.stepCw' => 'Krok pro CW',
			'settings.station.midi.pttHold' => 'Držet',
			'settings.station.midi.pttToggle' => 'Přepínat',
			'settings.station.midi.pttMode' => 'Režim PTT',
			'settings.station.midi.settingsFor' => ({required Object target}) => 'Nastavení: ${target}',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · kan. ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => 'Nota ${number} · kan. ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => 'Pitch bend · kan. ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO hrubě',
			'settings.station.midi.targets.vfoFine' => 'VFO jemně',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => 'Výkon',
			'settings.station.midi.targets.wpm' => 'Rychlost klíčovače',
			'settings.station.midi.targets.bandUp' => 'Pásmo nahoru',
			'settings.station.midi.targets.bandDown' => 'Pásmo dolů',
			'settings.station.midi.targets.modeNext' => 'Další mód',
			'settings.station.midi.targets.passbandLow' => 'Dolní hrana propustného pásma',
			'settings.station.midi.targets.passbandHigh' => 'Horní hrana propustného pásma',
			'settings.station.midi.targets.afGain' => 'AF zesílení',
			'settings.station.midi.targets.rfGain' => 'RF zesílení',
			'settings.station.midi.targets.mute' => 'Ztlumit',
			'settings.station.midi.targets.message' => ({required Object n}) => 'Zpráva ${n}',
			'settings.station.midi.targets.stop' => 'Zastavit vysílání',
			'settings.station.midi.ignored.noRadio' => 'žádné rádio',
			'settings.station.midi.ignored.so2rOff' => 'SO2R je vypnuté',
			'settings.station.midi.ignored.dataMode' => 'v digitálním módu se neladí',
			'settings.station.midi.ignored.noPtt' => 'toto rádio nemá PTT, které by aplikace mohla klíčovat',
			'settings.station.midi.ignored.notPhone' => 'PTT klíčuje jen ve fónických módech',
			'settings.station.midi.ignored.keyedElsewhere' => 'už zaklíčováno odjinud — ponecháno beze změny',
			'settings.station.midi.ignored.unsupported' => 'rádio to nehlásí',
			'settings.station.midi.ignored.noMovement' => 'žádný pohyb',
			'settings.station.midi.ignored.muteNeedsAf' => 'toto rádio se ztlumuje AF zesílením — nejdřív jednou pohněte prvkem AF zesílení',
			'settings.station.keyViaRadio' => ({required Object radio}) => 'CAT klíčovač v rádiu ${radio}',
			'settings.station.keyOnDevice' => ({required Object device}) => 'Klíč na zařízení ${device}',
			'settings.station.trackStationInfo' => 'Zaznamenávat informace o stanici u každého QSO',
			'settings.station.includeStationInfoInAdif' => 'Zahrnout do exportů ADIF',
			'settings.station.whatToTrack' => 'Co zaznamenávat?',
			'settings.station.trackFieldRig' => 'Rádio',
			'settings.station.trackFieldPower' => 'Výkon',
			'settings.station.watts' => 'Watty',
			'settings.station.trackFieldAntenna' => 'Anténa',
			'settings.station.trackFieldKey' => 'CW klíč',
			'settings.station.placeholderConnectDelay' => 'Zpoždění připojení (ms)',
			'settings.station.placeholderConnectDelayDescription' => 'Jak dlouho trvá simulované navázání spojení. Při prázdném poli nebo 0 se připojí okamžitě.',
			'settings.station.placeholderDropAfter' => 'Odpojit po (sekundy)',
			'settings.station.placeholderDropAfterDescription' => 'Zařízení samo ukončí připojení, aby se vyzkoušelo opětovné připojení. Při prázdném poli nebo 0 se neodpojí nikdy.',
			'settings.station.placeholderFailConnect' => 'Připojení vždy selže',
			'settings.station.placeholderConnectFailure' => 'Toto zařízení má nastaveno připojení odmítnout',
			'settings.station.placeholderFreq' => 'Frekvence (kHz)',
			'settings.station.placeholderFreqDescription' => 'Kde toto rádio začíná. Potom hlásí zpět to, na co ho aplikace naladí.',
			'settings.station.placeholderMode' => 'Mód',
			'settings.station.placeholderModeDescription' => 'Mód, ve kterém toto rádio začíná, např. USB, CW, FT8.',
			'settings.station.placeholderPower' => 'Výkon (watty)',
			'settings.station.placeholderPurpose' => 'Toto rádio slouží k tomu, abyste si v logu vedli, které rádio používáte',
			'settings.station.placeholderReplyDelay' => 'Zpoždění odpovědi (ms)',
			'settings.station.placeholderReplyDelayDescription' => 'Jak dlouho tomuto rádiu trvá, než ohlásí změnu zpět. Při prázdném poli nebo 0 odpoví ihned.',
			'settings.station.cwKeyerField' => 'CAT CW klíčovač',
			'settings.station.cwKeyerFieldDescription' => 'Zda toto rádio klíčuje CW z textu přes CAT. Vypnuto u rádia, které aplikace nezná.',
			'settings.station.voiceMemories' => 'Hlasové paměti',
			'settings.station.voiceMemoriesDescription' => 'Kolik hlasových pamětí rádio přehrává přes CAT. 0 znamená žádné.',
			'settings.station.voiceMemoriesInvalid' => 'Celé číslo, 0 nebo více',
			'settings.station.provides' => 'Poskytuje',
			'settings.station.providesScope' => 'Zobrazení spektra',
			'settings.station.providesKeyer' => 'CW klíčovač',
			'settings.station.providesVoice' => 'Hlasový klíčovač',
			'settings.station.providesSwitch' => 'Anténní přepínač',
			'settings.station.providesRotator' => 'Rotátor',
			'settings.station.providesAudioMixer' => 'Zvukový mixér',
			'settings.station.providesSo2rController' => 'SO2R kontrolér',
			'settings.station.providesAntenna' => 'Anténa',
			'settings.station.providesKey' => 'CW klíč',
			'settings.station.yaesuMeterCapture' => 'Zachytávat hodnoty měřidel',
			'settings.station.yaesuBinaryMeterCaptureDescription' => 'Při vysílání čte měřidlo výstupního výkonu rádia a příznak vysokého PSV a vypisuje surové hodnoty do logu. Slouží k sestavení stupnice, kterou Yaesu nezveřejňuje — hodnoty se nezobrazují jako měřidla.',
			'settings.station.kenwoodMeterCaptureDescription' => 'Při příjmu čte S-metr rádia a při vysílání jeho měřidla výkonu, PSV, COMP a ALC a vypisuje surové hodnoty do logu. Slouží k sestavení stupnic, které Kenwood nezveřejňuje.',
			'settings.station.yaesuMeterCaptureDescription' => 'Při vysílání čte měřidla PO, SWR a ALC rádia a vypisuje surové hodnoty do logu. Slouží k sestavení stupnice, kterou Yaesu nezveřejňuje — hodnoty se nezobrazují jako měřidla.',
			'settings.station.telemetryInterval' => 'Interval čtení měřidel (ms)',
			'settings.station.telemetryIntervalDescription' => 'Jak často číst měřidla rádia, když vysílá. Ponechte prázdné pro nejrychlejší čtení, jaké toto připojení zvládne, až do 200 ms.',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => 'Celý počet milisekund, ${min} až ${max}',
			'settings.station.pollInterval' => 'Interval dotazování v klidu (ms)',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => 'Jak často se ptát rádia na frekvenci a mód, když se ani jedno nemění. Ponechte prázdné pro ${fallback} ms.',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => 'Celý počet milisekund, ${min} až ${max}',
			'settings.station.ratedPower' => 'Jmenovitý výkon (W)',
			'settings.station.ratedPowerDescription' => 'Kolik toto rádio dává při plném vybuzení. Jeho SDR program nastavuje výkon jako podíl z této hodnoty. Ponechte prázdné pro 100 W.',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => 'Celý počet wattů, 1 až ${max}',
			'settings.station.advancedSettings' => 'Pokročilá nastavení',
			'settings.station.placeholderSwr' => 'Hodnota PSV',
			'settings.station.placeholderSwrDescription' => 'Co toto rádio při vysílání hlásí na měřidle PSV. Nad 1,8 panel varuje.',
			'settings.station.placeholderSwrInvalid' => 'Číslo, 1 nebo více',
			'settings.station.keyerNone' => 'Žádný',
			'settings.station.cwDialect' => 'Dialekt klíčování CW',
			'settings.station.cwDialectDescription' => 'Jakou podobu příkazu KY toto rádio přijímá. Žádný znamená žádné klíčování CW přes CAT.',
			'settings.station.cwDialectKenwood' => 'Kenwood (KY, doplněno na 24)',
			'settings.station.cwDialectElecraft' => 'Elecraft (KY text)',
			'settings.station.voiceDialect' => 'Dialekt hlasového klíčovače',
			'settings.station.voiceDialectDescription' => 'Jak toto rádio přehrává své hlasové paměti přes CAT. Žádný znamená žádné hlasové paměti přes CAT. S dialektem, ale bez počtu platí výchozí počet daného dialektu.',
			'settings.station.voiceDialectPb' => 'Kenwood (PB, jako TS-590)',
			'settings.station.voiceDialectK4' => 'Elecraft K4 (PB a DA)',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3 (stisky tlačítek)',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S s KDVR3 (stisky tlačítek)',
			'settings.station.placeholderDiagnostic' => 'Simulováno',
			'settings.station.placeholderWholeNumberInvalid' => 'Musí to být celé číslo, 0 nebo více',
			'settings.station.placeholderFreqInvalid' => 'Musí to být frekvence v kHz větší než nula',
			'settings.station.placeholderModeInvalid' => 'Musí to být název módu, např. USB, CW, FT8',
			'settings.station.simulatedSwitchAntennas' => 'Antény',
			'settings.station.simulatedSwitchRadios' => 'Porty pro rádia',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => 'Celé číslo, ${min} až ${max}',
			'settings.station.switchLayout' => 'Rozložení',
			'settings.station.switchLayoutDescription' => 'Na které straně přepínače jsou zapojena vaše rádia.',
			'settings.station.switchLayoutRequired' => 'Vyberte, jak je přepínač zapojen',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => 'Přepínač odmítl „${command}“ (chyba ${code})',
			'settings.station.switchBusyTransmitting' => 'Tento port vysílá — anténa nezměněna',
			'settings.station.switchNoAntenna' => 'Žádná',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => 'Antény: ${antennas}, rádia: ${radios}',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => 'Antény: ${antennas}, 1 rádio',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 anténa, rádia: ${radios}',
			'settings.station.switchCommonPort' => 'Společný',
			'settings.station.dcnAddress' => 'Adresa zařízení',
			'settings.station.dcnAddressDescription' => 'Adresa nastavená DIP přepínači na modulu. Modul koaxiálního relé má z výroby adresu 2.',
			'settings.station.dcnAddressRequired' => 'Musí to být adresa zařízení od 1 do 99',
			'settings.station.switchPortLabel' => ({required Object port}) => 'Port ${port}',
			'settings.station.switchPortAutoHint' => 'řídí se daty o pásmu',
			'settings.station.switchPortTransmittingHint' => 'vysílá — teď nelze změnit',
			'settings.station.switchCurrentStateHeader' => 'Aktuální stav',
			'settings.station.switchCurrentStateDescription' => 'Na které anténě je právě teď každý port pro rádio. Změny se projeví okamžitě.',
			'settings.station.switchWiringHeader' => 'Zapojení',
			'settings.station.switchWiringDescription' => 'Pojmenujte každý anténní port tak, jak ho znáte, a vyberte, která z vašich antén je na něm připojená.',
			'settings.station.switchPortNamePlaceholder' => 'Vaše pojmenování',
			'settings.station.switchPortAntenna' => 'Anténa',
			'settings.station.switchPortInhibitedHint' => 'vysílání zablokováno',
			'settings.station.rotatorAxes' => 'Osy',
			'settings.station.rotatorAxesDescription' => 'Zda se rotátor otáčí jen v azimutu, nebo i v elevaci (G-5500 a podobné).',
			'settings.station.rotatorAxesAzimuth' => 'Jen azimut',
			'settings.station.rotatorAxesAzimuthElevation' => 'Azimut a elevace',
			'settings.station.rotatorAzimuthOffset' => 'Posun azimutu',
			'settings.station.rotatorAzimuthOffsetDescription' => 'Stupně, které se přičtou k údaji kontroléru, když jeho nula není skutečný sever. Otáčení se podle toho opraví.',
			'settings.station.rotatorElevationOffset' => 'Posun elevace',
			'settings.station.rotatorAzimuthMin' => 'Nejnižší azimut',
			'settings.station.rotatorAzimuthMax' => 'Nejvyšší azimut',
			'settings.station.rotatorAzimuthMaxDescription' => 'Ve stupních, jak je udává kontrolér. Nad 360 u rotátoru s přesahem, který pak volí kratší otočení.',
			'settings.station.rotatorElevationMin' => 'Nejnižší elevace',
			'settings.station.rotatorElevationMax' => 'Nejvyšší elevace',
			'settings.station.rotatorElevationMaxDescription' => 'Ve stupních, jak je udává kontrolér. Nad 90 u rotátoru, který se překlápí.',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => 'Celé stupně, ${min} až ${max}',
			'settings.station.rotatorLimitsInvalid' => 'Dolní mez musí být nižší než horní',
			'settings.station.rotatorPollInterval' => 'Interval dotazování (ms)',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'Jak často se ptát rotátoru, kam míří. Ponechte prázdné pro ${fallback} ms.',
			'settings.station.rotatorAxesRequired' => 'Vyberte, ve kterých osách se rotátor otáčí',
			'settings.station.rotatorRefused' => 'Kontrolér odmítl příkaz. Zkontrolujte, že je nastaven do režimu GS-232.',
			'settings.station.buddihexStuck' => 'Stožár se přestal otáčet dřív, než dojel tam, kam byl naposledy poslán. Zkontrolujte, zda mu něco nepřekáží, a pak ho otočte o více než 5° od místa, kde právě je, tím se tato chyba zruší.',
			'settings.station.buddihexCompassMissing' => 'Kontrolér rotátoru nemůže najít svůj kompas. Zkontrolujte zapojení kompasu k desce kontroléru.',
			'settings.station.buddihexCompassNotReady' => 'Kompas rotátoru ještě není připraven. Pokud to nepřejde, vypněte a zapněte kontrolér.',
			'settings.station.buddihexCompassCalibration' => 'Kompas rotátoru neprošel při startu kontroléru kontrolou kalibrace. Vypněte a zapněte kontrolér, aby se zkontrolovala znovu.',
			'settings.station.buddihexFault' => 'Kontrolér rotátoru hlásí závadu svého kompasu.',
			'settings.station.buddihexTroubleshooting' => 'Kontrolér rotátoru BuddiHex odpovídá přes WiFi na UDP portu 4210:\n\n- **Ve vlastní WiFi síti**, kterou vytváří, dokud není nastaven (jmenuje se ESP- a šest písmen a číslic), má adresu 192.168.4.1. Nejprve se k této síti připojte na tomto zařízení.\n- **Ve vaší WiFi**, jakmile ji zadáte na webové stránce kontroléru, použijte adresu, kterou mu přidělil váš router: v jeho seznamu zařízení se kontrolér jmenuje ESP- a stejných šest písmen a číslic.\n- **Po každém zapnutí zkalibrujte jeho směr**: namiřte anténu na skutečný sever a pak na webové stránce kontroléru stiskněte Calibrate North. Po vypnutí kalibraci zapomene a do té doby hlásí magnetický směr kompasu.\n- **Na Macu, iPhonu nebo iPadu** potřebuje Ham2K Power Logger přístup k místní síti (Nastavení → Soukromí a zabezpečení → Místní síť).',
			'settings.station.rotctldRefused' => ({required Object code}) => 'rotctld odmítl příkaz (chyba Hamlib ${code}).',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'Programu rotctld se nepodařilo zjistit, kam rotátor míří (chyba Hamlib ${code}).',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'rotctld odmítl tento směr, protože je mimo meze rotátoru (chyba Hamlib ${code}). Zkontrolujte meze, se kterými byl rotctld spuštěn.',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'rotctld nedostal od rotátoru žádnou odpověď (chyba Hamlib ${code}). Zkontrolujte připojení rotátoru k počítači, na kterém běží rotctld.',
			'settings.station.rotctldUnreadable' => 'Na tomto portu něco odpovídá, ale ne tak jako rotctld. Zkontrolujte hostitele a port.',
			'settings.station.rotctldTroubleshooting' => 'Tato položka se připojuje k **démonu rotctld, který si spouštíte sami**, ne přímo k rotátoru — s kontrolérem komunikuje backend knihovny Hamlib, který většinu z nich podporuje.\n\n- **Démon už musí běžet**, např. `rotctld -m 601 -r /dev/ttyUSB0` pro GS-232A. Číslo modelu svého kontroléru zjistíte příkazem `rotctl -l`.\n- **Z jiného počítače** povolte port 4533 ve firewallu toho počítače. rotctld naslouchá na všech adresách, pokud nebyl spuštěn s `-T`.\n- **Port** je 4533, pokud jste démona nespustili s `-t`.\n- **PstRotator** odpovídá také, když je v něm jako tracker vybrán **Gpredict** a je zapnuté Tracking.\n- Otáčení jde jen po meze, které vynucuje rotctld a které sám hlásí — nastavte je při jeho spuštění pomocí `-C min_az=…,max_az=…`. Zdejší posuny jsou pro kontrolér, jehož nula není skutečný sever.',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} zařízení', few: '${count} zařízení', other: '${count} zařízení', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => 'Hledání satelitů',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => 'Hledání · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} satelit', few: '${count} satelity', other: '${count} satelitů', ), 
			'settings.station.everywareUser' => 'Uživatel',
			'settings.station.everywareUserDescription' => 'Jen když server vyžaduje přihlášení. Jinak ponechte prázdné.',
			'settings.station.everywarePassword' => 'Heslo',
			'settings.station.everywareNeedsLogin' => 'Tento server vyžaduje uživatele a heslo.',
			'settings.station.everywareLoginRefused' => 'Server tohoto uživatele a heslo odmítl.',
			'settings.station.everywareServerOffline' => 'Nejprve připojte jeho server Everyware.',
			'settings.station.everywareRotorUnreachable' => 'Server se nemůže spojit s kontrolérem tohoto rotátoru.',
			'settings.station.everywareDeviceGone' => 'Server už toto zařízení nemá.',
			'settings.station.everywareNoDirectionOpen' => 'Všechny směry jsou zablokované jiným přepínačem.',
			'settings.station.everywarePositionLocked' => ({required Object position}) => 'Pozice ${position} je zablokovaná jiným přepínačem.',
			'settings.station.everywareDevicesHeader' => 'Zařízení',
			'settings.station.everywareDevicesDescription' => 'Každé zapnuté zařízení se stane samostatným vybavením v tomto seznamu i ve všech panelech. Vypnutím se odstraní.',
			'settings.station.everywareDevicesDisconnected' => 'Připojte se, abyste viděli rotátory a přepínače tohoto serveru.',
			'settings.station.everywareDevicesLastSeen' => 'Nepřipojeno: toto jsou zařízení, která server měl při posledním připojení.',
			'settings.station.everywareKindRotor' => 'Rotátor',
			'settings.station.everywareKindSwitch' => 'Přepínač',
			'settings.station.everywareKindMap' => 'Směrový přepínač',
			'settings.station.everywareKindBand' => 'Pásmový přepínač',
			'settings.station.everywareKindBank' => 'Sada vypínačů, zatím není podporována',
			'settings.station.everywareKindStack' => 'Stack, zatím nepodporováno',
			'settings.station.everywareFollowHeader' => 'Automatické přepínání',
			'settings.station.everywareFollowRadio' => 'Sleduje',
			'settings.station.everywareFollowRadioA' => 'Rádio A',
			'settings.station.everywareFollowRadioB' => 'Rádio B (SO2R)',
			'settings.station.everywareFollowBand' => 'Sledovat pásmo rádia',
			'settings.station.everywareFollowBandDescription' => 'Při každé změně frekvence hlavního rádia vybere pozici, která ji pokrývá. Ostatní, kdo stanici sdílejí, uvidí přepnutí také.',
			'settings.station.everywareFollowBearing' => 'Směrovat na protistanici',
			'settings.station.everywareFollowBearingDescription' => 'Při každé změně stanice v poli značky vybere směr, který je k ní nejblíž. Ostatní, kdo stanici sdílejí, uvidí přepnutí také.',
			'settings.station.everywareTroubleshooting' => 'Tato položka se připojuje k **serveru GH Everyware**, programu, který po síti sdílí rotátory a přepínače Green Heron dané stanice.\n\n- **Port** je 17220, pokud server nebyl nastaven na jiný. Při připojení odjinud než ze sítě stanice musí router tento port přesměrovat na počítač se serverem.\n- **Uživatel a heslo** jen tehdy, má-li server zapnuté ověřování uživatelů. Jinak nechte obojí prázdné.\n- **Server přijímá omezený počet klientů**, čtyři, není-li nastaveno jinak. Když je plný, zavřete jiného klienta a připojte se znovu.\n- Po připojení zaškrtněte v části **Zařízení** rotátory a přepínače, které chcete. Každý z nich se stane samostatnou položkou vybavení, v tomto seznamu i v každém panelu.\n- **Stanici mohou sdílet další operátoři.** Když zde otočíte rotátor nebo přepnete anténu, změní se to pro všechny.',
			'settings.station.pstRotatorTroubleshooting' => 'PstRotator odpovídá, až když je na to nastavený, jinak neříká vůbec nic:\n\n- **Zapněte UDP Control** v menu Setup programu PstRotator.\n- **Nastavte stejný port**: Communication → UDP Control Port, 12000, pokud nebyl změněn. PstRotator odpovídá na následujícím portu (12001), který musí být na tomto zařízení volný.\n- **Připojte PstRotator k jeho kontroléru.** Dokud není připojený, přes UDP neodpovídá nic.\n- **Povolte ho ve firewallu** na PC s PstRotatorem i na tomto zařízení, které naslouchá odpovědím.\n- **Na Macu, iPhonu nebo iPadu** potřebuje Ham2K Power Logger přístup k místní síti (Nastavení → Soukromí a zabezpečení → Místní síť).',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => 'Aktuální stav: ${position}',
			'settings.station.rotatorDisconnected' => 'odpojeno',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '${degrees}° azimut',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '${degrees}° az',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '${degrees}° elevace',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '${degrees}° el',
			'settings.station.rotatorNoReading' => 'Čekání, až kontrolér ohlásí svou polohu…',
			'settings.station.rotatorNotResponding' => 'neodpovídá',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => 'Otáčí se na ${heading}, kam až limity tohoto rotátoru dovolí',
			'settings.station.rotatorTargetAzimuth' => 'Otočit na azimut',
			'settings.station.rotatorTargetAzimuthShort' => 'Otočit na az',
			'settings.station.rotatorTargetElevation' => 'Otočit na elevaci',
			'settings.station.rotatorTargetElevationShort' => 'Otočit na el',
			'settings.station.rotatorAzimuthInvalid' => 'Musí být 0 až 360',
			'settings.station.rotatorElevationInvalid' => 'Musí být 0 až 180',
			'settings.station.rotatorTurn' => 'Otočit',
			'settings.station.rotatorStop' => 'Zastavit',
			'settings.station.amplifierDisconnected' => 'Odpojeno',
			'settings.station.amplifierOperate' => 'Provoz',
			'settings.station.amplifierStandby' => 'Standby',
			'settings.station.amplifierAntenna' => ({required Object port}) => 'Ant ${port}',
			'settings.station.amplifierLevelLow' => 'Nízká',
			'settings.station.amplifierLevelMid' => 'Střední',
			'settings.station.amplifierLevelHigh' => 'Vysoká',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W, PSV ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => 'žádné pásmo',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => 'Alarm: ${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model}: ${reading}',
			'settings.station.amplifierOff' => 'Vypnuto, nebo neodpovídá',
			'settings.station.amplifierWaiting' => 'Čekání, až se zesilovač ozve…',
			'settings.station.amplifierHeldOn' => 'Tento počítač ho drží zapnutý. Dokud to trvá, jeho vlastním vypínačem ho vypnout nelze: použijte Vypnout.',
			'settings.station.amplifierKeyOperate' => 'Provoz',
			'settings.station.amplifierKeyStandby' => 'Standby',
			'settings.station.amplifierKeyTune' => 'Ladit',
			'settings.station.amplifierKeyAntenna' => 'Anténa',
			'settings.station.amplifierKeyInput' => 'Vstup',
			'settings.station.amplifierKeyLevel' => 'Úroveň výkonu',
			'settings.station.amplifierKeyBandDown' => 'Pásmo dolů',
			'settings.station.amplifierKeyBandUp' => 'Pásmo nahoru',
			'settings.station.amplifierPowerOn' => 'Zapnout',
			'settings.station.amplifierPowerOff' => 'Vypnout',
			'settings.station.amplifierPowerUnsupported' => 'Toto připojení zesilovač zapnout neumí. Je k tomu potřeba linka DTR na vlastním portu zesilovače, a to na počítači.',
			'settings.station.amplifierPowerFailed' => 'Port odmítl změnit stav své linky DTR.',
			'settings.station.amplifierPowerDisconnected' => 'Nepřipojeno, takže zesilovači nebylo nic odesláno.',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'Alarm zesilovače',
			'settings.station.amplifierWarnings.noAntenna' => 'Není vybrána žádná anténa',
			'settings.station.amplifierWarnings.antennaSwr' => 'Vysoké PSV antény',
			'settings.station.amplifierWarnings.noBand' => 'Žádné platné pásmo',
			'settings.station.amplifierWarnings.powerLimit' => 'Překročen limit výkonu',
			'settings.station.amplifierWarnings.overheating' => 'Přehřívání',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'Tuner není k dispozici',
			'settings.station.amplifierWarnings.tuningWithoutPower' => 'Ladění bez výkonu',
			'settings.station.amplifierWarnings.tunerBypassed' => 'Tuner přemostěn',
			'settings.station.amplifierWarnings.heldByRemote' => 'Držen zapnutý na dálku',
			'settings.station.amplifierWarnings.combinerOverheating' => 'Přehřívání slučovače',
			'settings.station.amplifierWarnings.combinerFault' => 'Porucha slučovače',
			'settings.station.amplifierWarnings.generic' => 'Varování',
			'settings.station.amplifierAlarms.swr' => 'PSV nad limitem',
			'settings.station.amplifierAlarms.protection' => 'Zasáhla ochrana',
			'settings.station.amplifierAlarms.overdrive' => 'Přebuzený vstup',
			'settings.station.amplifierAlarms.overheating' => 'Přehřívání',
			'settings.station.amplifierAlarms.combinerFault' => 'Porucha slučovače',
			'settings.station.amplifierAlarms.generic' => 'Výpadek',
			'settings.station.configUnreadable' => 'Uložené nastavení tohoto rádia se nepodařilo přečíst. Otevřete jeho nastavení a zadejte je znovu, nebo rádio odstraňte a přidejte zpět.',
			'settings.station.serialUnavailableHere' => 'Sériové porty nejsou na iPhonu ani iPadu k dispozici. Připojte toto rádio přes Bluetooth nebo po síti.',
			'settings.station.transportUnavailableHere' => 'Připojení tohoto rádia není na tomto zařízení k dispozici.',
			'settings.station.autoConnectHeld' => 'Tato aplikace přestala odpovídat, když se k tomuto rádiu naposledy připojovala, proto se tentokrát nepřipojila sama. Stiskněte Připojit a zkuste to znovu.',
			'settings.offlineData.title' => 'Offline data',
			'settings.offlineData.noFiles' => 'Žádné datové soubory',
			'settings.offlineData.noFilesDescription' => 'Povolte rozšíření aktivit nebo vyhledávání, abyste zde mohli stáhnout jejich offline data.',
			'settings.offlineData.refresh' => 'Obnovit',
			'settings.offlineData.refreshing' => 'Obnovování…',
			'settings.offlineData.updateAll' => 'Aktualizovat vše',
			'settings.offlineData.updatingAll' => 'Aktualizace všech datových souborů…',
			'settings.offlineData.neverDownloaded' => 'Nikdy nestaženo',
			'settings.offlineData.updatedJustNow' => 'Aktualizováno právě teď',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => 'Aktualizováno před ${days}d',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => 'Aktualizováno před ${days}d ${hours}h',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => 'Aktualizováno před ${hours}h',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => 'Aktualizováno před ${hours}h ${minutes}m',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => 'Aktualizováno před ${minutes}m',
			'settings.offlineData.lastDownloadRefused' => ({required Object imported, required Object existing}) => 'Poslední stažení obsahovalo jen ${imported} z ${existing} záznamů a nebylo použito. Chcete-li ho přijmout, použijte Obnovit.',
			'settings.offlineData.extensionsSection' => 'Rozšíření',
			'settings.profiles.notSet' => 'Nenastaveno',
			'settings.profiles.personalInfo' => 'Osobní údaje',
			'settings.profiles.personalInfoNote' => 'Tyto údaje mohou být zahrnuty do generovaných logů, pokud je to důležité pro jejich odeslání',
			'settings.profiles.name' => 'Jméno',
			'settings.profiles.email' => 'E-mail',
			'settings.profiles.club' => 'Klub',
			'settings.profiles.arrlSection' => 'Sekce ARRL',
			'settings.profiles.racSection' => 'Sekce RAC',
			'settings.profiles.section' => 'Sekce',
			'settings.search.clear' => 'Vymazat',
			'settings.search.hint' => 'Hledat v předvolbách',
			'settings.developer.developerModeDescription' => 'Povolit varování pro vývojáře, ladicí logy a nástroje.',
			'settings.developer.experiments' => 'Experimenty',
			'settings.developer.showIdleMetrics' => 'Zobrazit metriky nečinnosti',
			'settings.developer.showIdleMetricsDescription' => 'Zobrazit ve stavovém řádku, jak nečinný byl engine rozšíření za poslední sekundu. Klepnutím zobrazíte průměry za 10 a 60 sekund.',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '${percent}% nečinný',
			'settings.developer.idleMetricsAverages' => 'Prům. nečinnost:',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}s ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} zapnutý', few: '${count} zapnuté', other: '${count} zapnutých', ), 
			'settings.developer.patchTrack' => 'Větev aktualizací kódu',
			'settings.developer.patchTrackDescription' => 'Kterou větev aktualizací kódu stahovaných přes internet toto zařízení sleduje. Odvážnější větve dostávají opravy dříve, ale méně otestované. Aktualizace kódu se použijí při příštím restartu.',
			'settings.developer.trackStable' => 'Stabilní',
			'settings.developer.trackUnstable' => 'Nestabilní',
			'settings.developer.trackBleeding' => 'Experimentální',
			'settings.developer.checkingTrack' => ({required Object track}) => 'Kontrola aktualizace kódu ve větvi „${track}“…',
			'settings.developer.patchDownloaded' => 'Aktualizace kódu stažena — restartujte aplikaci, aby se použila.',
			'settings.developer.noNewPatch' => ({required Object track}) => 'Ve větvi „${track}“ není žádná nová aktualizace kódu.',
			'settings.developer.noPatchInstalled' => 'Není nainstalována žádná aktualizace kódu — běží binárka vydání.',
			'settings.developer.runningPatch' => ({required Object patch}) => 'Běží aktualizace kódu č. ${patch}.',
			'settings.developer.deepLinks' => 'Přímé odkazy',
			'settings.developer.registerUrlSchemes' => 'Registrovat schémata URL',
			'settings.developer.registerUrlSchemesDescription' => 'Nechat odkazy com.ham2k:// otevírat tuto kopii aplikace',
			'settings.developer.registerUrlSchemesDone' => 'Tato kopie nyní otevírá odkazy com.ham2k://',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => 'Nepodařilo se zaregistrovat: ${error}',
			'settings.developer.diagnostics' => 'Diagnostika',
			'settings.developer.importExport' => 'Import / Export',
			'settings.developer.systemInformation' => 'Informace o systému',
			'settings.developer.appVersion' => 'Verze aplikace',
			'settings.developer.dataFolder' => 'Složka s daty',
			'settings.developer.worktree' => 'Worktree',
			'settings.developer.launchedAt' => 'Spuštěno',
			'settings.developer.loading' => '(načítání…)',
			'settings.developer.panelLoadFailed' => 'Tento panel nastavení se nepodařilo načíst.',
			'settings.developer.extDevServer' => 'Vývojový server rozšíření',
			'settings.developer.extensionSettings' => 'Nastavení rozšíření',
			'settings.developer.extDevServerDescription' => 'Načítat rozšíření z vývojového serveru ve vaší síti a při každém uložení je načíst znovu.',
			'settings.developer.extDevServerAddress' => 'Adresa serveru',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => 'Připojit',
			'settings.developer.extDevServerDisconnect' => 'Odpojit',
			'settings.developer.extDevServerConnecting' => 'Připojování…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Poskytuje ${count} rozšíření: ${keys}', few: 'Poskytuje ${count} rozšíření: ${keys}', other: 'Poskytuje ${count} rozšíření: ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => 'Nepřipojeno',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => 'Poslední opětovné načtení: ${key} v ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} rozšíření se nedaří sestavit', few: '${count} rozšíření se nedaří sestavit', other: '${count} rozšíření se nedaří sestavit', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'Nenačteno ze serveru: ${reasons}',
			'settings.developer.extDevLink' => 'Vývojářské nástroje na tomto počítači',
			'settings.developer.extDevLinkListening' => ({required Object port}) => 'Nástroj h2kext-dev spuštěný ve složce rozšíření zde požádá o jeho načtení (port ${port}).',
			'settings.developer.extDevLinkStarting' => 'Příprava na naslouchání vývojářským nástrojům…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => 'Vývojářské nástroje se k této aplikaci nedostanou: porty ${ports} jsou všechny obsazené.',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => 'Vývojářské nástroje se k této aplikaci nedostanou: port ${port} je obsazený.',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => 'Vývojářské nástroje se k této aplikaci nedostanou: ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => 'Spustit rozšíření z nástroje ${tool}?',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object keys, required Object dir}) => 'Nástroj ${tool} žádá o načtení ${keys} ze složky ${dir} a o opětovné načtení při každém uložení.',
			'settings.developer.extDevLinkWarning' => 'Poběží až do ukončení aplikace a smí vše, co smí nainstalované rozšíření. Povolte to jen tehdy, pokud jste to spustili sami.',
			'settings.developer.extDevLinkAllow' => 'Povolit',
			'settings.developer.extDevLinkDeny' => 'Nepovolit',
			'settings.developer.catalog' => 'Katalog rozšíření',
			'settings.developer.catalogSearchTracks' => 'Větve prohledávané v katalogu',
			'settings.developer.catalogSearchStable' => 'Pouze stabilní',
			'settings.developer.catalogSearchUnstable' => 'Nestabilní nebo lepší',
			'settings.developer.catalogSearchBleeding' => 'Experimentální nebo lepší',
			'settings.about.notices' => 'Oznámení a zprávy',
			'settings.about.noticesDescription' => 'Novinky a stavové zprávy',
			'settings.about.releaseNotes' => 'Poznámky k vydání',
			'settings.about.copiedVersion' => 'Podrobnosti o verzi zkopírovány do schránky',
			'settings.about.credits' => 'Autoři',
			'settings.about.creditsDescription' => 'Lidé, kteří tuto aplikaci tvoří',
			'settings.credits.title' => 'Autoři',
			'settings.credits.createdBy' => ({required Object callsign}) => 'Vytvořil ${callsign}',
			'settings.credits.openSource' => ({required Object app}) => '${app} je Open Source',
			'settings.credits.checkOutCode' => 'Podívejte se na kód a přispějte na GitHubu!',
			'settings.credits.teamPoLo' => 'Tým PoLo',
			'settings.credits.creator' => 'Tvůrce a hlavní vývojář',
			'settings.credits.developer' => 'Vývojář',
			'settings.credits.leadSupport' => 'Hlavní podpora a dokumentace',
			'settings.credits.moreContributors' => 'Další přispěvatelé',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'Přispěvatel kódu: ${contributions}',
			'settings.credits.documentation' => 'Dokumentace',
			'settings.panels.settings' => 'Předvolby aplikace',
			'settings.panels.settingsDescription' => 'Nastavte si aplikaci podle sebe',
			'settings.panels.commonSettings' => 'Běžné předvolby',
			'settings.panels.syncDescription' => 'Zálohujte a synchronizujte své logy mezi zařízeními',
			'settings.panels.accountsDescription' => 'Přihlašovací údaje ke službám, offline data a další',
			'settings.panels.extensions' => 'Rozšíření a funkce',
			'settings.panels.extensionsDescription' => 'Aktivity, závody, panely přehledu a další funkce',
			'settings.panels.profilesDescription' => 'Volací značka operátora a profil stanice',
			'settings.panels.stationProfiles' => 'Profily stanice',
			'settings.panels.developerSettings' => 'Nastavení pro vývojáře',
			'settings.panels.developerSettingsDescription' => 'Ladicí a vývojové nástroje',
			'settings.panels.about' => 'O aplikaci',
			'settings.panels.aboutDescription' => 'Verze, autoři a právní informace',
			'settings.panels.unavailableTitle' => 'Některá nastavení nejsou k dispozici',
			'settings.panels.unavailableText' => 'Běhové prostředí rozšíření se nepodařilo spustit, proto chybí nastavení, která přidávají rozšíření.',
			'settings.panels.station' => 'Konfigurace stanice',
			'settings.panels.stationDescription' => 'Ovládání přes CAT a další možnosti',
			'settings.panels.peers' => 'Ostatní zařízení',
			'settings.panels.peersDescription' => 'Připojte se k dalším zařízením v okolí',
			'settings.showMoreSettings' => 'Zobrazit více nastavení',
			'settings.gridPrecision' => 'Přesnost lokátoru',
			'settings.gridPrecisionOpts.six' => '6 znaků (FN31pr)',
			'settings.gridPrecisionOpts.eight' => '8 znaků (FN31pr55)',
			'settings.gridPrecisionDescription.six' => '6 znaků',
			'settings.gridPrecisionDescription.eight' => '8 znaků',
			'settings.systemLists.currentRadio' => 'Aktuální rádio',
			'settings.systemLists.radioForPosition' => ({required Object position}) => 'Rádio pro pozici ${position}',
			'settings.systemLists.currentRadioPhrase' => 'hlavní nastavené rádio',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => 'rádio vybrané pro pozici ${position}',
			'commands.enableSyncFirst' => 'Nejprve povolte synchronizaci v Nastavení.',
			'commands.fullResyncStarted' => 'Úplná resynchronizace spuštěna — místní data byla předtím zálohována.',
			'commands.noDataFilesMatched' => ({required Object target}) => 'Výrazu „${target}“ neodpovídají žádné datové soubory.',
			'commands.reloadFailed' => ({required Object error}) => 'Opětovné načtení selhalo: ${error}',
			'commands.reloadingAll' => 'Opětovné načítání všech datových souborů…',
			'commands.reloadingTarget' => ({required Object target}) => 'Opětovné načítání datových souborů ${target}…',
			'commands.updatingAllDataFiles' => 'Kontrola aktualizací všech datových souborů…',
			'commands.updatingDataFiles' => ({required Object names}) => 'Kontrola aktualizací pro ${names}…',
			'commands.updateDataFilesFailed' => ({required Object error}) => 'Aktualizace selhala: ${error}',
			'commands.appUpdatesNotChecked' => 'Tento build aktualizace nekontroluje',
			'commands.appUpToDate' => 'Aplikace je aktuální',
			'commands.appUpdateCheckFailed' => 'Nepodařilo se zkontrolovat aktualizace aplikace',
			'commands.appUpdateNotOpened' => 'Aktualizace je k dispozici, ale její stránku v obchodě se nepodařilo otevřít',
			'commands.noCatalogExtensions' => 'Žádná rozšíření nainstalovaná z katalogu',
			'commands.extensionCheckFailed' => 'Nepodařilo se spojit s katalogem rozšíření',
			'commands.extensionCheckUnderWay' => 'Katalog rozšíření se už kontroluje — zkuste to za chvíli znovu',
			'commands.extensionsUpToDate' => 'Rozšíření jsou aktuální',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Nainstalované rozšíření bylo nahrazeno — viz jeho oznámení', few: '${count} nainstalovaná rozšíření byla nahrazena — viz jejich oznámení', other: '${count} nainstalovaných rozšíření bylo nahrazeno — viz jejich oznámení', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Nalezena ${count} aktualizace rozšíření', few: 'Nalezeny ${count} aktualizace rozšíření', other: 'Nalezeno ${count} aktualizací rozšíření', ), 
			'commands.unknownExperiment' => ({required Object token}) => 'Neznámý experiment „${token}“',
			'commands.experimentEnabled' => ({required Object name}) => 'Experiment ${name} zapnut',
			'commands.experimentDisabled' => ({required Object name}) => 'Experiment ${name} vypnut',
			'commands.sentryTestSent' => 'Testovací hlášení o chybě odesláno do Sentry',
			'commands.idleMetricsEnabled' => 'Metriky nečinnosti zapnuty ve stavovém řádku',
			'commands.idleMetricsDisabled' => 'Metriky nečinnosti vypnuty',
			'commands.sentryTestLocalOnly' => 'Sentry je v tomto buildu vypnuté — testovací chyba zaznamenána jen místně',
			'commands.noOperationOpen' => 'Tento příkaz potřebuje otevřenou operaci',
			'commands.notInChasing' => 'Lov zapisuje mimo jakoukoli operaci, takže tento příkaz nemá co změnit',
			'commands.operatorNotInChasing' => 'Lov zapisuje mimo jakoukoli operaci: operátora nastavte v sekci Stanice pro lov',
			'commands.unknownSegmentKind' => ({required Object kind}) => 'Nevím, jak označit ‚${kind}‘',
			'commands.goUnavailable' => ({required Object place}) => '${place}: v této aplikaci není zapnuto',
			'commands.goUnknown' => ({required Object to}) => 'Nevím, jak přejít na ‚${to}‘',
			'commands.goBlocked' => 'Nejprve zavřete otevřený dialog',
			'commands.operationAlreadyStarted' => 'Tato operace už má označený začátek',
			'commands.couldNotOpenLocation' => 'Přestávka přidána, ale obrazovku polohy se nepodařilo otevřít',
			'commands.noTestOperations' => 'Žádné testovací operace k trvalému smazání',
			'commands.purgeTestsUnavailable' => 'PURGETESTS potřebuje zobrazit potvrzovací dialog, který zde není k dispozici',
			'commands.syncAllUnavailable' => 'SYNCALL potřebuje zobrazit potvrzovací dialog, který zde není k dispozici',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Trvale smazána ${count} testovací operace', few: 'Trvale smazány ${count} testovací operace', other: 'Trvale smazáno ${count} testovacích operací', ), 
			'commands.purgeTestsSomeFailed' => ({required Object purged, required Object total}) => 'Trvale smazáno ${purged} z ${total} testovacích operací — u zbytku se to nepodařilo; zkuste PURGETESTS znovu',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Trvale smazáno ${count} testovací spojení bez operace', few: 'Trvale smazána ${count} testovací spojení bez operace', other: 'Trvale smazáno ${count} testovacích spojení bez operace', ), 
			'commands.purgeTestsContactsFailed' => 'Testovací operace trvale smazány, ale testovací spojení bez operace se trvale smazat nepodařilo; zkuste PURGETESTS znovu',
			'commands.purgeTestsNothingToDo' => 'Nic nebylo trvale smazáno',
			'commands.receivedPurgesSomeFailed' => ({required Object removed, required Object total}) => 'Odstraněno ${removed} z ${total} testovacích operací — u zbytku se to nepodařilo; zkuste znovu Zkontrolovat',
			'commands.receivedPurgesFailed' => 'Tyto testovací operace se nepodařilo odstranit — zkuste znovu Zkontrolovat',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} testovací operace byla odstraněna na jiném zařízení', few: '${count} testovací operace byly odstraněny na jiném zařízení', other: '${count} testovacích operací bylo odstraněno na jiném zařízení', ), 
			'commands.receivedPurgesReview' => 'Zkontrolovat',
			'commands.settingOn' => 'Zapnuto',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'Vypnuto',
			'commands.settingEmpty' => '(prázdné)',
			'commands.settingSecretSet' => '(nastaveno)',
			'commands.settingSecretUnset' => '(nenastaveno)',
			'commands.settingSelectedCount' => ({required Object count}) => 'Vybráno: ${count}',
			'commands.settingExpectsOnOff' => 'on nebo off',
			'commands.settingExpectsOneOf' => ({required Object choices}) => 'jedna z možností: ${choices}',
			'commands.settingExpectsNumber' => 'číslo',
			'commands.settingVanished' => ({required Object label}) => '„${label}“ už není k dispozici',
			'commands.noCwKeyer' => 'Žádné připojené rádio neumí klíčovat CW',
			'commands.noKeyer' => 'Žádné připojené rádio neumí klíčovat CW ani přehrávat hlasové paměti',
			'commands.keyerNeedsOperation' => 'Chcete-li použít CW klíčovač, otevřete operaci',
			'commands.esmExperimentOff' => 'Funkce Enter odesílá zprávy je vypnutá — zapněte ji příkazem EXP ESM',
			'commands.cwSending' => ({required Object text}) => 'Vysílání CW: ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'Zpráva CW F${n}: ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'Zpráva CW F${n} nebyla odeslána: rozšíření nejsou připravena',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => 'Hlasová zpráva M${n}: ${error}',
			'commands.voiceMessageNotRendered' => 'rozšíření nejsou připravena',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => 'Nic neodesláno: rádio ${radio} to klíčovat neumí',
			'commands.opStyleUnknown' => ({required Object opStyle}) => 'Toto není styl provozu: ${opStyle}',
			'commands.opStyleTrackingOff' => 'Sledování Run/S&P je vypnuté — zapněte ho v Nastavení › Logování',
			'commands.opStyleNeedsOperation' => 'Chcete-li nastavit Run nebo S&P, otevřete operaci',
			'commands.so2rNoRadioB' => 'Nic neodesláno: chcete-li klíčovat z této sady, vyberte rádio B v Konfiguraci stanice',
			'commands.swapExperimentOff' => 'SO2R je vypnuté — zapněte ho příkazem EXP SO2R',
			'commands.swapNeedsOperation' => 'Chcete-li prohodit rádia, otevřete operaci',
			'commands.swapNoRadioB' => 'Nic neprohozeno: vyberte rádio B v Konfiguraci stanice',
			'commands.swapEditing' => 'Nic neprohozeno: nejprve dokončete úpravu spojení',
			'commands.swapOnAir' => ({required Object radio}) => 'Nic neprohozeno: rádio ${radio} právě vysílá',
			'commands.swapKeyerBusy' => ({required Object radio}) => 'Nic neprohozeno: rádio ${radio} má vysílané nebo čekající zprávy',
			'commands.swapLocked' => 'Nic neprohozeno: tato operace teď nemůže přijímat změny',
			'commands.swapDone' => 'Rádia A a B prohozena',
			'commands.swapNotConnected' => ({required Object radio}) => 'Prohozeno, ale rádio ${radio} není připojené a nepřeladilo se',
			'commands.swapNoneConnected' => 'Prohozeno, ale ani jedno rádio není připojené, takže se žádné nepřeladilo',
			'commands.swapSplitDone' => 'A a B prohozeny',
			'commands.swapSplitOnAir' => 'Nic neprohozeno: rádio právě vysílá',
			'commands.swapNothing' => 'Není co prohodit: split je vypnutý',
			'commands.settingNotStored' => ({required Object label}) => 'Nastavení „${label}“ tuto hodnotu nepřijalo',
			'commandDialog.hint' => 'Hledejte značky nebo zadejte příkaz',
			'commandDialog.noResults' => ({required Object text}) => 'Výrazu „${text}“ nic neodpovídá',
			'commandDialog.sectionCommands' => 'Příkazy',
			'commandDialog.sectionGoTo' => 'Přejít na',
			'commandDialog.sectionOperations' => 'Operace',
			'commandDialog.goHome' => 'Domů',
			'commandDialog.goSettings' => 'Nastavení',
			'commandDialog.goNewOperation' => 'Nová operace',
			'commandDialog.sectionSuggestions' => 'Zkuste',
			'commandDialog.lookingUp' => 'Vyhledávání značky…',
			'commandDialog.blockedByPane' => 'Příkazy nelze používat, když je otevřený panel nebo dialog',
			'sets.newFolder' => 'Nová složka',
			'sets.deleteFolder' => 'Smazat složku',
			'sets.deleteFolderConfirm' => ({required Object name}) => 'Smazat složku ${name}? Její obsah se přesune o úroveň výš.',
			'sets.rename' => 'Přejmenovat',
			'sets.duplicate' => 'Duplikovat',
			'sets.duplicateName' => ({required Object name}) => '${name} kopie',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => 'Nepodařilo se duplikovat ${name}: ${error}',
			'sets.moveTo' => 'Přesunout do…',
			'sets.moveTitle' => ({required Object name}) => 'Přesunout ${name} do',
			'sets.topLevel' => 'Nejvyšší úroveň',
			'sets.export' => 'Exportovat…',
			'sets.import' => 'Importovat…',
			'sets.delete' => 'Smazat…',
			'sets.deleteSet' => 'Smazat sadu',
			'sets.deleteConfirm' => ({required Object name}) => 'Smazat ${name}? Tuto akci nelze vrátit zpět.',
			'sets.deleteFailed' => ({required Object name, required Object error}) => 'Nepodařilo se smazat ${name}: ${error}',
			'sets.inUse' => 'Používá se',
			'sets.actions' => ({required Object name}) => 'Akce pro ${name}',
			'sets.empty' => 'Prázdná složka',
			'sets.exported' => ({required Object location}) => 'Uloženo do ${location}',
			'sets.exportedNamed' => ({required Object names}) => 'Uloženo: ${names}',
			'sets.exportFailed' => ({required Object error}) => 'Nepodařilo se exportovat: ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'Nepodařilo se otevřít soubor: ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => 'Nepodařilo se importovat ${filename}: ${error}',
			'sets.imported' => ({required Object name}) => 'Importováno: ${name}',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} není sada, kterou tato aplikace umí přečíst: ${problem}',
			'sets.problemUnreadable' => 'není to soubor sady',
			'sets.problemWrongKind' => 'obsahuje jiný druh sady',
			'sets.problemNewerVersion' => 'vytvořila ho novější verze aplikace',
			'sets.problemMalformed' => 'jeho části jsou poškozené',
			'sets.extensionsFolder' => 'Rozšíření',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name} pochází z rozšíření ${extension}.\nChcete-li provést změny, vytvořte duplikát v části ${manage} a použijte kopii.',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Importováno: ${name}, s ${n} problémem', few: 'Importováno: ${name}, s ${n} problémy', other: 'Importováno: ${name}, s ${n} problémy', ), 
			'sets.problems' => 'Problémy…',
			'sets.problemsTitle' => ({required Object name}) => 'Problémy v ${name}',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${n} problém', few: '${n} problémy', other: '${n} problémů', ), 
			'themes.label' => 'Barevné téma',
			'themes.title' => 'Témata',
			'themes.manage' => 'Spravovat témata…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'Moje téma',
			'themes.fileLabel' => 'Téma Ham2K',
			'themes.fileStem' => 'Téma',
			'themes.missing' => 'Toto téma není na tomto zařízení',
			'themes.modeFixed.light' => 'Toto téma je vždy ve světlém režimu',
			'themes.modeFixed.dark' => 'Toto téma je vždy v tmavém režimu',
			'themes.replaceTitle' => 'Nahradit téma',
			'themes.replaceText' => ({required Object name}) => 'Téma ${name} už máte. Nahradit ho tímto souborem, nebo ponechat obě?',
			'themes.replace' => 'Nahradit',
			'themes.keepBoth' => 'Ponechat obě',
			'themes.allLayouts' => 'Barevné téma pro všechna rozložení',
			'themes.overrideOption' => 'Přepsat…',
			'themes.overrideEdit' => 'Upravit přepsání…',
			'themes.overrideTitle' => ({required Object name}) => 'Přepsání tématu: ${name}',
			'themes.overrideColors' => 'Barvy',
			'themes.overrideColorsHelp' => 'Nastavte barvy a upravte je stejně, jako to dělá soubor tématu; použijí se přes téma a režim vybrané výše.',
			'themes.overrideUnreadable' => 'Z tohoto textu nelze přepsání načíst.',
			'keyboardShortcuts.title' => 'Klávesové zkratky',
			'keyboardShortcuts.description' => 'Přizpůsobte si přiřazení kláves',
			'keyboardShortcuts.search' => 'Hledat příkazy a klávesy',
			'keyboardShortcuts.sets.label' => 'Sada zkratek',
			'keyboardShortcuts.sets.title' => 'Sady klávesových zkratek',
			'keyboardShortcuts.sets.manage' => 'Spravovat sady zkratek…',
			'keyboardShortcuts.sets.appDefaults' => 'Výchozí zkratky aplikace',
			'keyboardShortcuts.sets.carriedName' => 'Moje zkratky',
			'keyboardShortcuts.sets.appDefaultsLocked' => 'Výchozí zkratky aplikace jsou vlastní klávesy aplikace. Chcete-li je změnit, duplikujte Výchozí zkratky aplikace v části Spravovat sady zkratek… a použijte kopii.',
			'keyboardShortcuts.sets.fileLabel' => 'Klávesové zkratky Ham2K',
			'keyboardShortcuts.sets.fileStem' => 'Klávesové zkratky',
			'keyboardShortcuts.resetAll' => 'Obnovit vše',
			'keyboardShortcuts.resetAllTitle' => 'Obnovit výchozí u všech zkratek?',
			'keyboardShortcuts.resetAllBody' => 'Každý příkaz se vrátí ke svým výchozím klávesám a klávesy přiřazené psaným příkazům se odstraní.',
			'keyboardShortcuts.resetAllKeepsMidi' => 'Příkazům zůstanou ovládací prvky MIDI, které k nim jsou přiřazené.',
			'keyboardShortcuts.reset' => 'Obnovit výchozí',
			'keyboardShortcuts.noKey' => 'Žádná klávesa',
			'keyboardShortcuts.changed' => 'Změněno',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} je přiřazeno také k: ${commands}',
			'keyboardShortcuts.groupApp' => 'Aplikace',
			'keyboardShortcuts.groupKeying' => 'Klíčování',
			'keyboardShortcuts.groupStation' => 'Stanice',
			'keyboardShortcuts.groupLogging' => 'Logování',
			'keyboardShortcuts.groupCommands' => 'Příkazy',
			'keyboardShortcuts.groupFixed' => 'Pevné klávesy',
			'keyboardShortcuts.contextApp' => 'Kdekoli',
			'keyboardShortcuts.contextLogView' => 'Zobrazení Operace, Lov a Logy',
			'keyboardShortcuts.contextOperation' => 'Zobrazení Operace, při klíčování rádia přes CAT',
			'keyboardShortcuts.contextLogging' => 'V panelu logování',
			'keyboardShortcuts.contextStation' => 'Zobrazení Operace a Lov',
			'keyboardShortcuts.addCommand' => 'Přidat příkaz…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => 'Neznámý příkaz: ${command}',
			'keyboardShortcuts.command.commandDialog' => 'Otevřít dialog příkazů',
			'keyboardShortcuts.command.toggleTheme' => 'Přepnout mezi světlým a tmavým režimem',
			'keyboardShortcuts.command.toggleLanguage' => 'Přepnout mezi angličtinou a španělštinou',
			'keyboardShortcuts.command.fontScaleUp' => 'Větší písmo',
			'keyboardShortcuts.command.fontScaleDown' => 'Menší písmo',
			'keyboardShortcuts.command.fontScaleReset' => 'Normální velikost písma',
			'keyboardShortcuts.command.densityLooser' => 'Vzdušnější rozložení',
			'keyboardShortcuts.command.densityDenser' => 'Hustší rozložení',
			'keyboardShortcuts.command.densityAuto' => 'Automatická hustota rozložení',
			'keyboardShortcuts.command.find' => 'Hledat v logu',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => 'Odeslat zprávu ${n}',
			'keyboardShortcuts.command.keyboardMode' => 'Zapnout nebo vypnout režim klávesnice',
			'keyboardShortcuts.command.stopKeying' => 'Zastavit vysílání',
			'keyboardShortcuts.command.toggleStyle' => 'Přepnout mezi Run a S&P',
			'keyboardShortcuts.command.ptt' => 'PTT',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R: poslouchat obě rádia, nebo jen to aktivní',
			'keyboardShortcuts.command.wipe' => 'Vymazat zadávané spojení',
			'keyboardShortcuts.command.nextSuggestion' => 'Další navrhovaná značka',
			'keyboardShortcuts.command.previousSuggestion' => 'Předchozí navrhovaná značka',
			'keyboardShortcuts.command.vfoFineUp' => 'VFO o jemný krok nahoru',
			'keyboardShortcuts.command.vfoFineDown' => 'VFO o jemný krok dolů',
			'keyboardShortcuts.command.vfoCoarseUp' => 'VFO o hrubý krok nahoru',
			'keyboardShortcuts.command.vfoCoarseDown' => 'VFO o hrubý krok dolů',
			'keyboardShortcuts.command.spotsNext' => 'Další spot výš na pásmu',
			'keyboardShortcuts.command.spotsPrevious' => 'Další spot níž na pásmu',
			'keyboardShortcuts.command.spotsNextMult' => 'Další nový multiplikátor výš na pásmu',
			'keyboardShortcuts.command.spotsPreviousMult' => 'Další nový multiplikátor níž na pásmu',
			'keyboardShortcuts.fixed.callsign' => 'Psaní značek',
			'keyboardShortcuts.fixed.escape' => 'Zastavit vysílání, vrátit se o krok, nebo zavřít',
			'keyboardShortcuts.fixed.enter' => 'Zalogovat spojení',
			'keyboardShortcuts.fixed.space' => 'Další pole',
			'keyboardShortcuts.fixed.tab' => 'Další nebo předchozí pole',
			'keyboardShortcuts.fixed.arrows' => 'Pohyb mezi poli, ovládacími prvky a logem',
			'keyboardShortcuts.fixed.walk' => 'Listovat logem, nebo přejít na jeho začátek či konec',
			'keyboardShortcuts.fixed.undo' => 'Vrátit zpět vymazání nebo smazání',
			'keyboardShortcuts.editor.addShortcut' => 'Přidat zkratku',
			'keyboardShortcuts.editor.listening' => 'Stiskněte klávesy zkratky…',
			'keyboardShortcuts.editor.listeningHint' => 'Esc ukončí zadávání',
			'keyboardShortcuts.editor.addMidi' => 'Přidat ovládací prvek MIDI',
			'keyboardShortcuts.editor.listeningMidi' => 'Stiskněte tlačítko na svém MIDI kontroléru…',
			'keyboardShortcuts.editor.midiNoController' => 'Není připojen žádný MIDI kontrolér. Přidejte ho v Konfiguraci stanice.',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'Tento ovládací prvek je přiřazen ve vlastním nastavení kontroléru ${controller}, které má před zkratkou přednost.',
			'keyboardShortcuts.editor.midiAlready' => 'Tento ovládací prvek tu už je.',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => 'Dosud spouštěl ${command}; uložením se přesune sem.',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => 'Přidat',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} patří polím logování nebo dialogu a nelze to změnit.',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => '${keys} slouží k psaní značek. Podržte k tomu Cmd, Ctrl nebo Alt.',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => 'Systém může ${keys} zachytit dřív, než se dostane k aplikaci.',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys} se píše také do pole značky, v časových příkazech a tazích pásem. Po přiřazení tam má zkratka přednost.',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} už je jednou z kláves tohoto příkazu.',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => 'Převzít ${keys} od příkazu „${command}“',
			'keyboardShortcuts.editor.resetDefault' => 'Obnovit výchozí',
			'keyboardShortcuts.editor.remove' => 'Odstranit',
			'keyboardShortcuts.editor.commandLabel' => 'Příkaz',
			'keyboardShortcuts.editor.commandHint' => 'Zadejte libovolný platný příkaz, nebo více příkazů oddělených „;“',
			'keyboardShortcuts.editor.removeCommand' => 'Odstranit příkaz',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => 'Žádný příkaz neodpovídá textu „${text}“',
			'keyboardShortcuts.editor.noShortcuts' => 'Zatím žádná klávesa',
			'keyboardShortcuts.file.importTitle' => 'Import zkratek',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => 'Zapsáno v systému ${platform}.',
			'keyboardShortcuts.file.writtenOnUnknown' => 'Soubor neuvádí, na jaké klávesnici byl zapsán.',
			'keyboardShortcuts.file.translate' => 'Čemu má každá z těchto kláves odpovídat na této klávesnici?',
			'keyboardShortcuts.file.leaveOut' => 'Tyto zkratky vynechat',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'V této verzi neznámé, proto vynechány: ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'Nejsou to zkratky, proto vynechány: ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'Klávesy, které si aplikace vyhrazuje pro sebe, proto vynechány: ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'Po importu přiřazeny více než jednomu příkazu: ${keys}',
			'keyboardShortcuts.file.importAction' => 'Importovat',
			'keyboardShortcuts.modifier.cmd' => '⌘ Command',
			'keyboardShortcuts.modifier.ctrl' => 'Ctrl',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => 'Platnost tohoto buildu vypršela',
			'expiredBuild.body' => 'Navštivte prosím ham2k.com a stáhněte si novější verzi.',
			'expiredBuild.visit' => 'Navštívit ham2k.com',
			'expiredBuild.dismiss' => 'Přesto pokračovat',
			'staleness.codePushFloorTitle' => 'Čeká na vás důležitá aktualizace',
			'staleness.codePushFloorBody' => 'Tato verze obsahuje opravu, kterou ještě nemáte.',
			'staleness.restartToApply' => 'Restartujte aplikaci, aby se použila.',
			'staleness.quitAndReopen' => 'Ukončete aplikaci a znovu ji otevřete, aby se použila.',
			'staleness.reopenToApply' => 'Zavřete aplikaci a znovu ji otevřete, aby se použila.',
			'staleness.ignoreForNow' => 'Zatím ignorovat',
			'spotting.noQsoYet' => 'Zatím není zalogováno žádné QSO ke spotnutí.',
			'spotting.setFrequencyFirst' => 'Nejprve nastavte frekvenci.',
			'spotting.nothingToSpot' => 'Nic ke spotování — žádné rozšíření zde spotování nenabízí.',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => 'Žádný zdroj spotů neodpovídá „${source}“ — nainstalované: ${sources}.',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '„${source}“ zde spotování nenabízí — k dispozici: ${sources}.',
			'spotting.selfSpotTo' => ({required Object sources}) => 'Self-spot na ${sources}?',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => 'Self-spot na ${sources} s „${comment}“?',
			'spotting.selfSpottingTo' => ({required Object sources}) => 'Self-spotování na ${sources}…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => 'Self-spotování na ${sources}: ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => 'Spotnout poslední zalogované QSO na ${sources}?',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => 'Spotnout poslední zalogované QSO na ${sources} s „${comment}“?',
			'spotting.spottingLastTo' => ({required Object sources}) => 'Spotování posledního QSO na ${sources}…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => 'Spotování posledního QSO na ${sources}: ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => 'Spotnout ${call} na ${sources}?',
			'spotting.spotCallToWithComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotnout ${call} na ${sources} s „${comment}“?',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => 'Spotování ${call} na ${sources}…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotování ${call} na ${sources}: ${comment}',
			'spotting.incompleteCall' => 'Neúplnou značku nelze spotnout — nejprve ji dopište.',
			'spotting.notACall' => ({required Object call}) => '${call} nelze spotnout — není to volací značka.',
			'spotting.needsLiveTime' => 'Spotovat lze jen v aktuálním čase.',
			'spotting.spotFailed' => ({required Object source, required Object message}) => 'Chyba ${source}: ${message}',
			'spotting.unknownError' => 'neznámá chyba',
			'spotting.notSent' => 'Spot nebyl odeslán.',
			'spotting.allSkipped' => 'Spot nebyl odeslán: všechny zdroje spotů ho přeskočily.',
			'spotting.notRefreshedOffline' => 'Bez připojení — spoty nebyly obnoveny',
			'spotting.noDestination' => 'Spot nebyl odeslán: žádný cíl ho nepřijímá — viz Cíle v nastavení spotování.',
			'spotting.noAutoDestination' => 'Žádný cíl nepřijímá automatické respoty — viz Cíle v nastavení spotování.',
			'dataFiles.downloading' => 'Stahování…',
			'dataFiles.upToDate' => 'Již aktuální',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => 'Nepodařilo se stáhnout ${name}',
			'dataFiles.downloadFailedWebHint' => 'Může jít o problém se sítí, nebo server, na který odkaz vede, nepodporuje přímé stahování z webového prohlížeče. Zkuste aplikaci pro počítač nebo telefon, případně soubor umístěte jinam.',
			'dataFiles.downloadTimedOut' => 'Server neodpověděl včas. Zkuste to později.',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => 'Server ${host} odpověděl chybou (HTTP ${status}). Zkuste to později.',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => 'Server ${host} nemohl tento soubor poskytnout (HTTP ${status}). Zkontrolujte, zda je jeho adresa stále správná.',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host} není adresa, ze které toto rozšíření smí stahovat.',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => 'Server ${host} odpověděl něčím jiným než souborem — často jde o přihlašovací stránku Wi-Fi sítě. Zkuste to znovu, až budete online.',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'N1MM nemá pro ${stem} žádný soubor Call History.',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => 'Stažení souboru Call History z N1MM pro ${stem} se nezdařilo. Zkuste to později.',
			'dataFiles.processingFailedTitle' => ({required Object name}) => 'Nepodařilo se zpracovat ${name}',
			'dataFiles.importTooSmall' => ({required Object imported, required Object existing}) => 'Stažený soubor obsahoval jen ${imported} z ${existing} záznamů, které jsou na tomto zařízení, proto byly chybějící záznamy ponechány. Obnovením v Nastavení › Offline data ho přesto přijmete.',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Importován ${count} záznam pro ${label}.', few: 'Importovány ${count} záznamy pro ${label}.', other: 'Importováno ${count} záznamů pro ${label}.', ), 
			'dataFiles.importedData' => ({required Object label}) => 'Importována data pro ${label}.',
			'dataFiles.cleanedUpTitle' => 'Data rozšíření vyčištěna',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Odstraněna data ${count} datového souboru z rozšíření, která už nejsou nainstalována.', few: 'Odstraněna data ${count} datových souborů z rozšíření, která už nejsou nainstalována.', other: 'Odstraněna data ${count} datových souborů z rozšíření, která už nejsou nainstalována.', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} záznamů',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} záznam', few: '${count} záznamy', other: '${count} záznamů', ), 
			'dataFiles.definitionUnavailable' => 'Zdroj souboru neposkytl definici — jeho rozšíření se možná právě restartuje nebo je špatně nastavené. Zkuste to za chvíli znovu.',
			'updates.updateAvailable' => 'Aktualizace k dispozici',
			'updates.newVersionAvailable' => ({required Object version}) => 'Je k dispozici nová verze (${version}).',
			'updates.getIt' => 'Stáhnout',
			'updates.ok' => 'OK',
			'updates.updateReady' => 'Aktualizace připravena',
			'updates.restartToApply' => 'Aktualizace byla stažena. Restartujte aplikaci, aby se použila.',
			'updates.appliesNextLaunch' => 'Aktualizace byla stažena. Použije se při příštím otevření aplikace.',
			'updates.restartNow' => 'Restartovat nyní',
			'updates.reloadToUpdate' => 'Je k dispozici novější verze této stránky. Načtěte stránku znovu a získáte ji.',
			'updates.reloadNow' => 'Znovu načíst nyní',
			'updates.checkForUpdates' => 'Zkontrolovat aktualizace',
			'updates.checkingForUpdates' => 'Kontrola aktualizací…',
			'updates.upToDate' => 'Aktuální',
			'updates.checkFailed' => 'Nepodařilo se zkontrolovat aktualizace',
			'updates.automaticChecks' => 'Kontrolovat automaticky',
			'updates.automaticChecksDescription' => 'Nové verze se hledají na pozadí, od příštího spuštění aplikace',
			'extensionService.runtimeNotReady' => 'Běhové prostředí rozšíření není připraveno.',
			'extensionService.testFailed' => ({required Object error}) => 'Test selhal: ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => 'Připojeno jako ${identity}',
			'extensionService.invalidFieldConfiguration' => 'Neplatná konfigurace pole',
			'extensionService.invalidValue' => 'Neplatná hodnota',
			'extensionService.validationError' => ({required Object error}) => 'Chyba ověření: ${error}',
			'extensionService.actionFailed' => ({required Object error}) => 'Akce selhala: ${error}',
			'extensionService.commandFailed' => 'Příkaz se nepodařilo spustit',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => 'Rozšíření ${name} nemůže měnit nastavení: při instalaci o to nepožádalo',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => 'Rozšíření ${name} nemůže ovládat rádio: při instalaci o to nepožádalo',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => 'Rozšíření ${name} to nemůže spustit: je to jeden z vývojářských příkazů samotné aplikace',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => 'Rozšíření ${name} nastavilo ${setting} na ${value}',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => 'Rozšíření ${name} přepnulo na rozložení ${layout}',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => 'Rozšíření ${name} přidalo rozložení ${layout}',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => 'Rozšíření ${name} změnilo rozložení ${layout}',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => 'Rozšíření ${name} odstranilo rozložení ${layout}',
			'extensionService.changedTheme' => ({required Object name}) => 'Rozšíření ${name} změnilo barvy',
			'extensionService.restoredTheme' => ({required Object name}) => 'Rozšíření ${name} vrátilo vaše barvy zpět',
			'extensionService.settingChangeFailed' => ({required Object name}) => 'Rozšíření ${name} nedokázalo změnit nastavení',
			'extensionService.layoutChangeFailed' => ({required Object name}) => 'Rozšíření ${name} nedokázalo změnit rozložení',
			'extensionService.themeChangeFailed' => ({required Object name}) => 'Rozšíření ${name} nedokázalo změnit barvy',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => 'Hlášení teď nelze odeslat',
			'extensionService.stashUnavailable' => 'K Ham2K File Stash se teď nelze připojit',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => 'Bez odpovědi na hledání aktivit: ${names}. Některé výsledky proto mohou chybět.',
			'extensionService.activitySearchSomeSourcesFailed' => 'Některá rozšíření aktivit na hledání neodpověděla, takže některé výsledky mohou chybět.',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => 'Rozšíření ${name} strávilo ve svých časovačích příliš mnoho času. Jsou zastaveny, dokud se rozšíření nerestartují.',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => 'Časovače rozšíření ${name} opakovaně selhávaly. Jsou zastaveny, dokud se rozšíření nerestartují.',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => 'Rozšíření ${name} se zaseklo v časovači. Jeho časovače jsou zastaveny, dokud se rozšíření nerestartují.',
			'gpsFollower.noPermissionTitle' => 'Průběžná poloha z GPS je pozastavena',
			'gpsFollower.noPermission' => 'Polohu tohoto zařízení nelze určit. Povolte přístup k poloze, aby se poloha operace průběžně aktualizovala.',
			'operationLocationScreen.title' => 'Poloha operace',
			'operationLocationScreen.selectedLocation' => 'Vybraná poloha',
			'operationLocationScreen.gridSquare' => 'Lokátor Maidenhead',
			'operationLocationScreen.gridInvalid' => 'Musí mít 4, 6, 8 nebo 10 znaků, např. FN31pr',
			'operationLocationScreen.suggestedLocations' => 'Navrhované polohy',
			'operationLocationScreen.deviceGps' => 'GPS zařízení',
			'operationLocationScreen.peerGps' => ({required Object device}) => 'GPS z ${device}',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => 'GPS z ${receiver}',
			'operationLocationScreen.liveGps' => 'Průběžná poloha z GPS',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => 'Nyní ${grid} — aktualizuje se každých 5 minut',
			'operationLocationScreen.locating' => 'Hledání polohy…',
			'operationLocationScreen.gpsUnavailable' => 'Poloha není k dispozici',
			'operationLocationScreen.permissionDenied' => 'Oprávnění k poloze zamítnuto',
			'operationLocationScreen.permissionBlocked' => 'Oprávnění k poloze zablokováno',
			'operationLocationScreen.moreDetails' => 'Další podrobnosti',
			'operationLocationScreen.stateOrProvince' => 'Stát nebo provincie (volitelné)',
			'operationLocationScreen.controlsUnavailableTitle' => 'Ovládací prvky aktivit nejsou k dispozici',
			'operationLocationScreen.controlsUnavailableReason' => 'Tyto reference lze dál používat; jen se nepodařilo spojit s jejich aktivitami.',
			'operationLocationScreen.controlsUnavailableRetry' => 'Zkusit znovu',
			'operationLocationScreen.county' => 'Okres (volitelné)',
			'versionLabel.version' => ({required Object version}) => 'Verze ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'Oprava ${patch}',
			'versionLabel.build' => ({required Object build}) => 'build ${build}',
			'notices.emptyHistory' => 'Zatím žádná oznámení',
			'notices.webStorageInMemory' => 'Tento prohlížeč nemohl poskytnout trvalé úložiště — log je jen v paměti a po zavření této karty bude ZTRACEN. Použijte aktuální verzi prohlížeče Chrome, Firefox, Safari nebo Edge.',
			'notices.webStorageUnreliable' => 'Tento prohlížeč používá náhradní úložiště, které není bezpečné při více otevřených kartách — mějte otevřenou jen jednu kartu a nechte zapnutou synchronizaci.',
			'notices.logFromNewerBuildTitle' => 'Tento log vyžaduje novější verzi',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'Váš log byl zapsán novější verzí této aplikace (verze úložiště ${storage}; tato rozumí verzi ${understood}), proto ho nelze otevřít a nová spojení se nebudou ukládat. Nainstalujte znovu novější verzi — nebo, pokud jste chtěli spustit tento build, nasměrujte ho na jinou datovou složku. Log je v ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'Váš log byl zapsán novější verzí této aplikace (verze úložiště ${storage}; tato rozumí verzi ${understood}), proto ho nelze otevřít a nová spojení se nebudou ukládat. Otevřete tento log raději v té novější verzi.',
			'notices.uncleanQuit' => 'Aplikace se minule zavřela dřív, než dokončila ukládání, takže vaše poslední změny mohou chybět.',
			'notices.unfinishedImportTitle' => 'Import nebyl dokončen',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => 'Aplikace se zavřela dřív, než dokončila import souboru ${filename}, takže některá z jeho ${total} spojení mohou chybět. Importujte soubor znovu a zbytek se doplní: spojení, která už v logu jsou, se spárují a nepřidají se podruhé.',
			'notices.quitDuringImportTitle' => 'Import stále běží',
			'notices.quitDuringImport' => ({required Object filename, required Object written, required Object total}) => 'Soubor ${filename} se stále importuje (${written} z ${total} spojení). Pokud aplikaci teď ukončíte, import se v tomto místě zastaví.',
			'notices.quitDuringImportKeep' => 'Pokračovat v importu',
			'notices.quitDuringImportQuit' => 'Přesto ukončit',
			'notices.preferencesRestoredTitle' => 'Nastavení obnoveno ze zálohy',
			'notices.preferencesRestored' => 'Soubor nastavení se nepodařilo přečíst, proto aplikace obnovila jeho poslední dobrou kopii. Cokoli jste změnili v předchozí relaci, možná bude třeba nastavit znovu. Nečitelný soubor zůstává uložen vedle něj pod názvem shared_preferences.corrupt-….json.',
			'notices.preferencesResetTitle' => 'Nastavení vráceno na výchozí',
			'notices.preferencesReset' => 'Soubor nastavení se nepodařilo přečíst a nebyla k dispozici žádná záloha, proto aplikace začala s výchozím nastavením. Nečitelný soubor zůstává ve složce dat aplikace pod názvem shared_preferences.corrupt-….json.',
			'notices.autoConnectHeldTitle' => ({required Object name}) => 'Rádio ${name} nebylo připojeno automaticky',
			'notices.autoConnectHeld' => ({required Object name}) => 'Aplikace přestala reagovat, když se naposledy začala připojovat k rádiu ${name}, proto ho tentokrát nechala být, aby se to neopakovalo. Zkontrolujte, že je rádio zapnuté a jeho kabel zapojený, a pak u něj v Nastavení stiskněte Připojit.',
			'notices.keychainMoveTitle' => 'Některá hesla se nepodařilo přesunout',
			'notices.keychainMove' => 'Ham2K Power Logger teď ukládá hesla a přihlašovací údaje do klíčenky pod vlastním názvem, ale některé z vašich se tam zatím nepodařilo přesunout. Dokud se nerozhodnete, používá je dál tam, kde jsou. Můžete to zkusit znovu — macOS si možná vyžádá heslo k přihlašovací klíčence — nebo pokračovat bez nich a zadat je znovu tam, kde budou potřeba.',
			'notices.keychainMoveRetry' => 'Zkusit znovu',
			'notices.keychainMoveContinue' => 'Pokračovat bez nich',
			'notices.syncAccountReplacedTitle' => 'Tento Mac se synchronizuje s novým účtem',
			'notices.so2rSplit' => ({required Object radio}) => 'Rádio ${radio} pracuje v SO2R se splitem.',
			'notices.so2rSplitEnd' => 'Ukončit split',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'Při přesunu hesel v klíčence se aplikaci nepodařilo přenést synchronizační identitu tohoto Macu, proto ho synchronizační server zařadil pod nový účet (#${account}) a váš log se teď synchronizuje tam. Pokud chcete synchronizovat se svým předchozím účtem (#${previous}), propojte s ním tento Mac znovu v nastavení synchronizace.',
			'syncAccount.anonymous' => ({required Object id}) => 'Anonymní účet (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email} (čekající na potvrzení)',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email} (čekající na potvrzení - #${id})',
			'deepLink.needsAnOperation' => 'Nejprve spusťte operaci a pak toto spojení odešlete znovu',
			'deepLink.waitingInOperation' => 'Toto spojení čeká v operaci za touto obrazovkou',
			'deepLink.waitingInChasing' => 'Toto spojení čeká v Lovu, za touto obrazovkou',
			'deepLink.unknownActivities' => ({required Object refs}) => 'Toto zařízení nemá aktivitu pro ${refs}, proto byly tyto reference vynechány',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'Nepodařilo se spojit s vašimi aktivitami, proto bylo ${refs} vynecháno — zkuste ten odkaz znovu',
			'deepLink.askTitle' => ({required Object sender}) => 'Odkaz od ${sender}',
			'deepLink.askTitleUnknown' => 'Odkaz z jiné aplikace',
			'deepLink.askTune' => ({required Object where}) => 'Naladit rádio na ${where}?',
			'deepLink.askQso' => ({required Object calls}) => 'Vyplnit spojení s ${calls}?',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => 'Vyplnit spojení s ${calls} a naladit rádio na ${where}?',
			'deepLink.askOperation' => ({required Object refs}) => 'Otevřít operaci pro ${refs} a případně spustit novou?',
			'deepLink.askJoin' => 'Požádat o připojení ke sdílené operaci, na kterou tento odkaz vede?',
			'deepLink.askRemember' => ({required Object sender}) => 'Na odkazy od ${sender} se už neptat',
			'deepLink.askRememberUnknown' => 'Na odkazy z žádných jiných aplikací se už neptat',
			'deepLink.allow' => 'Povolit',
			'deepLink.deny' => 'Zamítnout',
			'confirmDevice.title' => 'Potvrdit zařízení',
			'confirmDevice.codePrompt' => 'Zadejte kód zobrazený na zařízení, které se chce připojit k tomuto účtu.',
			'confirmDevice.code' => 'Kód',
			'confirmDevice.lookUp' => 'Vyhledat',
			'confirmDevice.codeNotFound' => 'Tomuto kódu neodpovídá žádná žádost. Platnost kódů vyprší po 10 minutách — požádejte druhé zařízení o nový.',
			'confirmDevice.linkExpired' => 'Platnost tohoto odkazu vypršela. Požádejte druhé zařízení, aby zobrazilo nový QR kód.',
			'confirmDevice.areYouSure' => ({required Object device}) => 'Propojit ${device} s tímto účtem?',
			'confirmDevice.unnamedDevice' => 'nepojmenované zařízení',
			'confirmDevice.grantWarning' => 'Bude moci číst a měnit každou operaci a každé QSO v tomto účtu.',
			'confirmDevice.needsSyncTitle' => 'Toto zařízení se zatím nesynchronizuje',
			'confirmDevice.needsSyncText' => 'Než bude moci přijmout další zařízení, zapněte synchronizaci Ham2K Log Filer a propojte toto zařízení s účtem.',
			'confirmDevice.malformedRequest' => 'Synchronizační server poslal žádost, kterou tato aplikace nedokázala přečíst. Požádejte druhé zařízení, aby to zkusilo znovu.',
			'confirmDevice.linkIt' => 'Propojit zařízení',
			'switchAccounts.noAccountDetails' => 'Zatím žádné údaje o účtu',
			'switchAccounts.currentAccount' => 'Aktuální účet',
			'switchAccounts.otherAccounts' => 'Ostatní účty',
			'switchAccounts.linkToAnother' => 'Propojit s jiným účtem',
			'switchAccounts.linkWithSibling' => 'Propojit s jinou aplikací Ham2K',
			'switchAccounts.linkWithPolo' => 'Propojit s účtem ve starší verzi',
			'switchAccounts.linkWithSiblingDescription' => 'Máte nainstalovanou další aplikaci Ham2K. Propojte se s účtem, který se používá v ní.',
			'switchAccounts.siblingPrompt' => ({required Object app}) => 'Schvalte žádost v aplikaci ${app} a pak se vraťte sem.',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => 'Znovu otevřít ${app}',
			'switchAccounts.siblingNoGrant' => 'Nefungovalo to? Otevřete ji znovu, nebo se vraťte zpět a použijte jiný způsob propojení.',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => 'Nepodařilo se otevřít ${app}.',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'Platnost odkazu vypršela a je připraven nový — znovu otevřete ${app}.',
			'switchAccounts.tryAgain' => 'Zkusit znovu',
			'switchAccounts.linkWithQr' => 'Propojit pomocí QR kódu',
			'switchAccounts.linkWithQrDescription' => 'Naskenujte ho zařízením, které už účet používá',
			'switchAccounts.linkWithEmail' => 'Propojit pomocí e-mailové adresy',
			'switchAccounts.linkWithEmailDescription' => 'Potvrďte kódem nebo odkazem v e-mailu',
			'switchAccounts.enterEmailPrompt' => 'Zadejte e-mailovou adresu účtu, který má toto zařízení používat.',
			'switchAccounts.emailAddress' => 'E-mailová adresa',
			'switchAccounts.linkAccount' => 'Propojit účet',
			'switchAccounts.copiedCode' => 'Kód zkopírován do schránky',
			'switchAccounts.copyCode' => 'Kopírovat kód',
			'switchAccounts.codePrompt' => ({required Object email}) => 'Otevřete aplikaci Ham2K na zařízení, které již je propojeno s ${email}, a schvalte žádost zadáním tohoto kódu:',
			'switchAccounts.waitingForConfirmation' => 'Čekání na potvrzení…',
			'switchAccounts.sendEmailInstead' => 'Místo toho odeslat potvrzovací e-mail',
			'switchAccounts.emailSent' => ({required Object email}) => 'Na adresu ${email} byl odeslán e-mail. Otevřete ho a potvrďte žádost o propojení tohoto zařízení.',
			'switchAccounts.resendEmail' => 'Znovu odeslat e-mail',
			'switchAccounts.qrPrompt' => 'Naskenujte tento QR kód zařízením, které už je propojeno s požadovaným účtem — například aplikací Ham2K v telefonu.',
			'switchAccounts.serverUnreachable' => 'Nepodařilo se spojit se synchronizačním serverem. Zkuste to později.',
			'switchAccounts.emailRequired' => 'Pro propojení zadejte e-mailovou adresu.',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => 'Pro adresu ${email} nebyl nalezen žádný účet.',
			'switchAccounts.serverRejected' => ({required Object error}) => 'Synchronizační server žádost odmítl: ${error}',
			'switchAccounts.noLinkCode' => 'Synchronizační server nevrátil kód pro propojení. Zkuste to později.',
			'switchAccounts.noConfirmationCode' => 'Synchronizační server neposlal potvrzovací kód. Zkuste to později.',
			'switchAccounts.switchNotAccepted' => 'Tento účet přepnutí nepřijal. Zkuste ho místo toho propojit pomocí e-mailové adresy.',
			'switchAccounts.requestFailed' => 'Při komunikaci se synchronizačním serverem se něco pokazilo. Zkuste to později.',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} QSO', few: '${count} QSO', other: '${count} QSO', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} operace', few: '${count} operace', other: '${count} operací', ), 
			'qsonImport.title' => 'Import operace QSON',
			'qsonImport.description' => 'Vytvoří novou operaci ze souboru QSON, jaký exportuje vývojářský režim zde nebo v PoLo.',
			'qsonImport.importing' => ({required Object filename}) => 'Import souboru ${filename}…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => 'Nepodařilo se importovat ${filename}: ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'Nepodařilo se otevřít soubor k importu: ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} není text v UTF-8, takže to není soubor QSON',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} není soubor JSON, takže to není soubor QSON',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} neobsahuje operaci QSON',
			'qsonImport.busy' => 'Import už běží. Než spustíte další, počkejte, až skončí.',
			'adifImport.title' => 'Import QSO z ADIF',
			'adifImport.reading' => ({required Object filename}) => 'Čtení souboru ${filename}…',
			'adifImport.comparing' => ({required Object filename}) => 'Porovnávání souboru ${filename} s dřívějšími importy…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} záznam', few: '${formatted} záznamy', other: '${formatted} záznamů', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Záznamů: ${total}, jedinečných QSO: ${unique}', few: 'Záznamů: ${total}, jedinečných QSO: ${unique}', other: 'Záznamů: ${total}, jedinečných QSO: ${unique}', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} už je ve vašem logu', few: '${formatted} už jsou ve vašem logu', other: '${formatted} už je ve vašem logu', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'Tento soubor už byl importován ${date}',
			'adifImport.downloadCopy' => 'Stáhnout',
			'adifImport.copyUnavailable' => ({required Object filename}) => 'Kopii souboru ${filename} se nepodařilo stáhnout.',
			'adifImport.noCopyKept' => ({required Object filename}) => 'Kopie souboru ${filename} není uložena.',
			'adifImport.copySaved' => ({required Object location}) => 'Uloženo do ${location}',
			'adifImport.copySavedNamed' => ({required Object names}) => 'Uloženo: ${names}',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} bylo z vašeho logu smazáno, proto se znovu neimportuje', few: '${formatted} byla z vašeho logu smazána, proto se znovu neimportují', other: '${formatted} bylo z vašeho logu smazáno, proto se znovu neimportuje', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} QSO neuvádí, pod jakou značkou bylo navázáno', few: '${formatted} QSO neuvádějí, pod jakou značkou byla navázána', other: '${formatted} QSO neuvádí, pod jakou značkou bylo navázáno', ), 
			'adifImport.stationCallLabel' => 'Importovat je jako',
			'adifImport.stationCallConfirm' => 'Pokračovat',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} bude importováno', few: '${formatted} budou importována', other: '${formatted} bude importováno', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} nové spojení', few: '${formatted} nová spojení', other: '${formatted} nových spojení', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} se sloučí s existujícím spojením', few: '${formatted} se sloučí s existujícími spojeními', other: '${formatted} se sloučí s existujícími spojeními', ), 
			'adifImport.showChanges' => 'Zobrazit změny',
			'adifImport.hideChanges' => 'Skrýt změny',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}',
			'adifImport.emptyValue' => '(prázdné)',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Doplněno ${count} prázdné pole', few: 'Doplněna ${formatted} prázdná pole', other: 'Doplněno ${formatted} prázdných polí', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'a ${count} další spojení', few: 'a ${formatted} další spojení', other: 'a ${formatted} dalších spojení', ), 
			'adifImport.noReplacements' => 'Ve vašem logu se nic nenahradí',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} nelze importovat (bez volací značky)', few: '${formatted} nelze importovat (bez volací značky)', other: '${formatted} nelze importovat (bez volací značky)', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} je třeba zkontrolovat', few: '${formatted} je třeba zkontrolovat', other: '${formatted} je třeba zkontrolovat', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'U ${count} spojení se nepodařilo přečíst reference a potvrzení', few: 'U ${formatted} spojení se nepodařilo přečíst reference a potvrzení', other: 'U ${formatted} spojení se nepodařilo přečíst reference a potvrzení', ), 
			'adifImport.partialRefs' => ({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Reference nebo potvrzení z ${programs} mohou být u ${count} spojení neúplné', few: 'Reference nebo potvrzení z ${programs} mohou být u ${formatted} spojení neúplné', other: 'Reference nebo potvrzení z ${programs} mohou být u ${formatted} spojení neúplné', ), 
			'adifImport.stackingTypesUnknown' => 'Sloučená spojení mohou přijít o referenci — aktivity nedokázaly říct, které typy lze kombinovat. Abyste tomu předešli, zrušte import a zkuste to znovu.',
			'adifImport.nothingToImport' => 'Z tohoto souboru nelze nic importovat',
			'adifImport.confirm' => 'Importovat',
			'adifImport.importing' => ({required Object filename}) => 'Import souboru ${filename}…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Importováno ${count} spojení ze souboru ${filename}', few: 'Importována ${formatted} spojení ze souboru ${filename}', other: 'Importováno ${formatted} spojení ze souboru ${filename}', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => 'Nepodařilo se importovat ${filename}: ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} nevypadá jako soubor ADIF',
			'adifImport.needsManage' => 'Soubory do této sdílené operace může importovat jen její vlastník nebo správce',
			'adifImport.needsAccountManage' => 'Soubory do tohoto účtu může importovat jen jeho vlastník nebo správce',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => 'Varování: tento ADIF obsahuje QSO od ${calls}, ale pokud budete pokračovat, budou importována jako ${station}.',
			'adifImport.stationCallJoin' => ' a ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} nemá datum a nelze ho importovat', few: '${formatted} nemají datum a nelze je importovat', other: '${formatted} nemá datum a nelze je importovat', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'Tento soubor zaznamenává aktivaci ${refs}.',
			'adifImport.addActivation' => 'Přidat ji do této operace',
			'adifImport.recordFailed' => ({required Object filename}) => 'Záznam o importu souboru ${filename} se nepodařilo uložit, takže při jeho opětovném importu se nezobrazí, že už byl importován.',
			'adifImport.shortfall' => ({required Object written, required Object planned}) => 'Použít se podařilo jen ${written} z ${planned} — log se změnil, zatímco jste se rozhodovali.',
			'adifImport.busy' => 'Import už běží. Než spustíte další, počkejte, až skončí.',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => 'Soubor ${filename} má více než ${limit} QSO, což je nejvíc, kolik může operace najednou importovat.',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => 'Soubor ${filename} má více než ${limit} QSO. Import ADIF do operace slouží k přidání několika QSO, ne k nahrání velkého logu — na to použijte zobrazení Logy. V režimu vývojáře ho přesto můžete importovat, pokud jste si jisti.',
			'adifImport.importAnyway' => 'Přesto importovat',
			'offline.statusOffline' => 'Internet: OFFLINE',
			'offline.statusOnline' => 'Internet: připojeno',
			'offline.noRoute' => 'Žádné připojení k síti.',
			'offline.unreachable' => 'Síť funguje, ale žádný server neodpovídá — často to znamená, že v prohlížeči čeká přihlašovací stránka.',
			'offline.reachable' => 'Všechny služby odpovídají podle očekávání.',
			'offline.whatStops' => 'Vyhledávání, spoty a datové soubory jsou pozastaveny. Logování a synchronizace v okolí ne.',
			'offline.servicesTitle' => 'Služby',
			'offline.noServices' => 'Zatím se neozvala žádná služba.',
			'offline.lastSuccess' => ({required Object when}) => 'Naposledy odpověděla před ${when}',
			'offline.neverSucceeded' => 'Zatím neodpověděla',
			'offline.nextAttempt' => ({required Object when}) => 'Další pokus za ${when}',
			'offline.nextAttemptNow' => 'Další pokus je na řadě',
			'offline.retry' => 'Zkusit hned',
			'offline.retrying' => 'Zkouší se…',
			'offline.retryReached' => 'Opět online.',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'Stále bez odpovědi.',
			'offline.retryNotAttempted' => 'Teď není co odeslat.',
			'offline.retryThrottled' => 'Právě jsme to zkusili — chvíli počkejte.',
			'offline.retryDisabled' => 'Synchronizace je vypnutá, takže není čím spojení vyzkoušet.',
			'offline.syncService' => 'Synchronizace Ham2K LoFi',
			'offline.retryInFlight' => 'Už se zkouší — vydržte.',
			'exportSettings.defaultsDescription' => 'Základní nastavení pro všechny exporty, se samostatnými šablonami názvu souboru a titulku pro aktivity s referencemi a pro ostatní aktivity. Každý typ exportu může mít vlastní výchozí hodnoty nebo vlastní nastavení.',
			'exportSettings.referenceActivities' => 'Aktivity s referencemi',
			'exportSettings.otherActivities' => 'Ostatní aktivity',
			'exportSettings.adifFields' => 'Pole ADIF',
			'exportSettings.loadFailed' => 'Nastavení exportu se nepodařilo načíst.',
			'exportSettings.retry' => 'Zkusit znovu',
			'exportSettings.compactFileNamesDescriptionOn' => 'Kompaktní názvy souborů, např. N0CALL@US-1234-20260715.adi.',
			'exportSettings.compactFileNamesDescriptionOff' => 'Popisné názvy souborů, např. 2026-07-15 N0CALL at US-1234.adi.',
			'exportSettings.includePrivateDataDescriptionOn' => 'Včetně jmen, adres, e-mailů, poznámek a přesných poloh v souborech ADIF.',
			'exportSettings.includePrivateDataDescriptionOff' => 'Bez jmen, adres, e-mailů a poznámek; polohy jsou omezeny na šestiznakové lokátory.',
			'exportSettings.includeLookupDataDescriptionOn' => 'Včetně informací ze služeb vyhledávání značek.',
			'exportSettings.includeLookupDataDescriptionOff' => 'Bez informací ze služeb vyhledávání značek; ručně zadané hodnoty zůstávají.',
			'exportSettings.customTemplatesDescriptionOn' => 'Vaše vlastní šablony jsou aktivní a lze je upravit níže.',
			'exportSettings.customTemplatesDescriptionOff' => 'Aktivní jsou výchozí šablony. Vaše vlastní šablony zůstávají uloženy na později.',
			'exportSettings.type' => 'Typ exportu',
			'exportSettings.defaults' => 'Výchozí',
			'exportSettings.includeLookupData' => 'Zahrnout data z vyhledávání',
			'exportSettings.customTemplates' => 'Vlastní šablony',
			'exportSettings.filenameTemplate' => 'Šablona názvu souboru',
			'exportSettings.compactFilenameTemplate' => 'Šablona kompaktního názvu souboru',
			'exportSettings.titleTemplate' => 'Šablona titulku',
			'exportSettings.adifNotesTemplate' => 'ADIF QSO poznámky',
			'exportSettings.adifCommentTemplate' => 'ADIF QSO komentáře',
			'exportSettings.adifQslMessageTemplate' => 'ADIF QSL zpráva',
			'exportSettings.shared' => 'Nastavení platí pro všechna rozšíření, která používají tento typ exportu.',
			'templateEditor.previewLabel' => 'Náhled:',
			'templateEditor.reset' => 'Obnovit výchozí',
			'templateEditor.docs' => 'Dokumentace šablon',
			'templateEditor.preview' => 'Ukázkový náhled',
			'templateEditor.reference' => 'Nápověda k šablonám',
			'templateEditor.attributes' => 'Dostupné atributy',
			'templateEditor.filters' => 'Filtry',
			'templateEditor.flowControl' => 'Řízení toku',
			'templateEditor.unavailable' => 'Náhled není k dispozici, dokud nejsou rozšíření připravena.',
			'templateEditor.empty' => '(prázdný výstup)',
			'fileOpen.dropHint' => 'Přetáhněte soubor sem',
			'fileOpen.chooseTitle' => ({required Object filename}) => 'Otevřít ${filename}',
			'fileOpen.cannotOpen' => ({required Object filename}) => 'Nelze otevřít ${filename}',
			'fileOpen.cannotOpenDetail' => 'Obsah tohoto souboru nerozpoznáváme',
			'fileOpen.installExtension' => 'Nainstalovat rozšíření',
			'fileOpen.importKeyboardShortcuts' => 'Importovat jako sadu klávesových zkratek',
			'fileOpen.importCwMessages' => 'Importovat jako sadu CW zpráv',
			'fileOpen.importVoiceMessages' => 'Importovat jako sadu hlasových zpráv',
			'fileOpen.importTheme' => 'Importovat jako téma',
			'fileOpen.importIntoLogs' => 'Importovat do zobrazení Logy',
			'fileOpen.importInto' => ({required Object name}) => 'Importovat do ${name}',
			'fileOpen.importAsOperation' => 'Importovat jako novou operaci',
			'fileOpen.importLayoutInto' => ({required Object view}) => 'Importovat jako rozložení zobrazení ${view}',
			'fileOpen.importChaseClaims' => 'Importovat do zobrazení Lov',
			'sharedOperations.joined' => 'Připojili jste se ke sdílené operaci',
			'sharedOperations.joinedFor' => ({required Object owner}) => 'Připojili jste se ke sdílené operaci stanice ${owner}',
			'sharedOperations.asked' => 'Požádali jste o připojení. Rozhodne vlastník nebo správce',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => 'Požádali jste o připojení k operaci ${title}. Rozhodne ${owner} nebo správce',
			'sharedOperations.unknownCode' => 'Žádná sdílená operace nemá tento kód pro připojení',
			'sharedOperations.removed' => 'Toto zařízení bylo z této operace odebráno',
			'sharedOperations.rateLimited' => 'Příliš mnoho pokusů. Zkuste to později',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Příliš mnoho pokusů. Zkuste to znovu za ${count} minutu', few: 'Příliš mnoho pokusů. Zkuste to znovu za ${count} minuty', other: 'Příliš mnoho pokusů. Zkuste to znovu za ${count} minut', ), 
			'sharedOperations.ownOperation' => 'To je jedna z vašich operací',
			'sharedOperations.unexpected' => 'Nepodařilo se připojit: odpovědi nebylo možné porozumět',
			'sharedOperations.noAccount' => 'Pro připojení ke sdílené operaci zapněte synchronizaci v Nastavení',
			'sharedOperations.failed' => ({required Object error}) => 'Nepodařilo se připojit: ${error}',
			'sharedOperations.unavailable' => 'Nepodařilo se spojit se synchronizačním serverem a připojit se',
			'sharedOperations.noNearby' => 'Žádné zařízení v okolí nemá tento kód pro připojení a synchronizační server je nedostupný',
			'sharedOperations.request' => ({required Object call}) => '${call} žádá o připojení',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call} žádá o připojení k operaci ${title}',
			'sharedOperations.requestOpen' => 'Otevřít',
			'sharedOperations.joinedTo' => ({required Object title}) => 'Připojili jste se k operaci ${title}',
			'sharedOperations.declinedFor' => ({required Object owner}) => 'Vaše žádost o připojení ke sdílené operaci stanice ${owner} byla zamítnuta',
			'sharedOperations.declined' => 'Vaše žádost o připojení ke sdílené operaci byla zamítnuta',
			'sharedOperations.recoverFrom' => ({required Object title, required Object device}) => 'Obnovit operaci ${title} ze zařízení ${device}?',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => 'Obnovit vaši sdílenou operaci ze zařízení ${device}?',
			'sharedOperations.recover' => 'Obnovit',
			'sharedOperations.recoverLater' => 'Teď ne',
			'sharedOperations.proposed.kept' => ({required Object title}) => 'Členové uchovali operaci ${title}, zatímco vaše zařízení byla mimo',
			'sharedOperations.proposed.keptAny' => 'Členové uchovali jednu z vašich sdílených operací, zatímco vaše zařízení byla mimo',
			'sharedOperations.proposed.review' => 'Zkontrolovat',
			'sharedOperations.proposed.title' => 'Co členové uchovali',
			'sharedOperations.proposed.body' => 'Zatímco vaše zařízení byla mimo, zařízení členů uchovala tuto sdílenou operaci. Přijetím ji přidáte do svých logů se vším, co uchovali.',
			'sharedOperations.proposed.station' => ({required Object call}) => 'Stanice: ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${count} spojení', few: '${count} spojení', other: '${count} spojení', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => 'Uchovali ${calls}',
			'sharedOperations.proposed.accept' => 'Přijmout',
			'sharedOperations.proposed.unreadable' => 'Nepodařilo se načíst, co členové uchovali. Zkuste to později',
			'sharedOperations.proposed.gone' => 'Na tuto operaci už nic nečeká',
			'sharedOperations.proposed.notTaken' => 'Tuto operaci se nepodařilo přidat do vašich logů',
			'sharedOperations.proposed.noRecord' => 'Členové uchovali spojení, ale ne samotnou operaci. Zkuste to znovu, až se synchronizují',
			'sharedOperations.ended.offer' => ({required Object title}) => 'Operace ${title} skončila. Uložit si kopii do svých logů?',
			'sharedOperations.ended.offerAny' => 'Sdílená operace skončila. Uložit si kopii do svých logů?',
			'sharedOperations.ended.keep' => 'Uložit kopii',
			'sharedOperations.ended.noThanks' => 'Ne, děkuji',
			'sharedOperations.ended.notKept' => ({required Object title}) => 'Kopii operace ${title} se nepodařilo uložit. Zkusit znovu?',
			'sharedOperations.ended.untitled' => 'bez názvu',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => 'Operace ${title} byla odstraněna z tohoto zařízení: její sdílení skončilo',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => 'Operace ${title} byla odstraněna z tohoto zařízení: byli jste z ní odebráni',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => 'Operace ${title} byla odstraněna z tohoto zařízení: opustili jste ji',
			'sharedOperations.noAnswer' => 'Zařízení v okolí s tímto kódem pro připojení neodpovědělo. Zkuste to znovu',
			'sharedOperations.refused.title' => 'Změna neuložena',
			'sharedOperations.refused.sharingEnded' => 'Tato sdílená operace skončila. Stále ji můžete číst, ale ne měnit',
			'sharedOperations.refused.notAdmitted' => 'Toto zařízení se teď této sdílené operace neúčastní, takže ji nemůže měnit',
			'sharedOperations.refused.noMaker' => 'Pro logování do této sdílené operace musí být synchronizace zapnutá a připojená k vašemu účtu',
			'sharedOperations.refused.viewOnly' => 'Tuto sdílenou operaci můžete zobrazit, ale ne do ní logovat',
			'sharedOperations.refused.notOwnContact' => 'V této sdílené operaci můžete měnit jen spojení zalogovaná tímto zařízením',
			'sharedOperations.refused.needsManage' => 'To může změnit jen vlastník nebo správce této sdílené operace',
			'sharedOperations.refused.needsOwner' => 'To může změnit jen vlastník této sdílené operace',
			'diagInfo.title' => 'Diagnostické informace',
			'diagInfo.gathering' => 'Shromažďování diagnostických informací…',
			'diagInfo.copy' => 'Kopírovat',
			'diagInfo.copied' => 'Diagnostické informace zkopírovány do schránky',
			'diagInfo.send' => 'Odeslat na server',
			'diagInfo.sent' => 'Odesláno. Děkujeme!',
			'diagInfo.notSent' => 'Tento build neumí odesílat hlášení. Zkopírujte místo toho text a pošlete nám ho',
			'diagInfo.sendFailed' => 'Odeslání se nepodařilo. Zkopírujte místo toho text a pošlete nám ho',
			'diagInfo.offline' => 'Jste offline. Zkopírujte místo toho text a pošlete nám ho',
			'diagInfo.copyFailed' => 'Zkopírování se nepodařilo. Označte text a zkopírujte ho ručně',
			'wrapped.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.close' => 'Zavřít Wrapped',
			'wrapped.previous' => 'Předchozí snímek',
			'wrapped.next' => 'Další snímek',
			'wrapped.shareMessage' => ({required Object year}) => 'Můj rok ${year} v éteru s Ham2K Power Logger #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'Snímek se nepodařilo sdílet. Zkuste to znovu.',
			'wrapped.saveFailed' => ({required Object error}) => 'Snímek se nepodařilo uložit: ${error}',
			'wrapped.copyFailed' => 'Obrázek se nepodařilo vložit do schránky. Zkuste to znovu.',
			'wrapped.footer.whose' => ({required Object call}) => '${call}',
			'wrapped.intro.kicker' => 'Váš',
			'wrapped.intro.onTheAir' => 'v éteru',
			'wrapped.intro.counting' => ({required Object percent}) => 'Ladění… ${percent}%',
			'wrapped.intro.error' => 'Váš log se nepodařilo načíst',
			'wrapped.intro.notEnough' => ({required Object count, required Object year}) => 'Wrapped potřebuje ${count} QSO v roce ${year}',
			'wrapped.intro.swipe' => 'Přejeďte nahoru a rozbalte svůj rok!',
			'wrapped.intro.swipeDesktop' => 'Posuňte se dolů a rozbalte svůj rok!',
			'wrapped.totals.kicker' => 'Letos jste zalogovali',
			'wrapped.totals.qsos' => 'QSO',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'v ${fmtCount} operaci', few: 'v ${fmtCount} operacích', other: 'v ${fmtCount} operacích', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'během ${fmtCount} dne', few: 'během ${fmtCount} různých dnů', other: 'během ${fmtCount} různých dnů', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'přes hodinu v éteru', few: 'přes ${fmtCount} hodiny v éteru', other: 'přes ${fmtCount} hodin v éteru', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'přes minutu v éteru', few: 'přes ${fmtCount} minuty v éteru', other: 'přes ${fmtCount} minut v éteru', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${fmtCount} minutu', few: '${fmtCount} minuty', other: '${fmtCount} minut', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${fmtCount} hodinu', few: '${fmtCount} hodiny', other: '${fmtCount} hodin', ), 
			'wrapped.totals.every' => ({required Object every}) => 'To je jedno QSO za ${every},',
			'wrapped.totals.allYear' => 'po celý rok.',
			'wrapped.bandsModes.kicker' => 'Vaším domovem na stupnici bylo',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${freq} · ${fmtCount} QSO', few: '${freq} · ${fmtCount} QSO', other: '${freq} · ${fmtCount} QSO', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${fmtCount} CW QSO z vás dělá', few: '${fmtCount} CW QSO z vás dělají', other: '${fmtCount} CW QSO z vás dělá', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${fmtCount} QSO na fónii z vás dělá', few: '${fmtCount} QSO na fónii z vás dělají', other: '${fmtCount} QSO na fónii z vás dělá', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${fmtCount} digitální QSO z vás dělá', few: '${fmtCount} digitální QSO z vás dělají', other: '${fmtCount} digitálních QSO z vás dělá', ), 
			'wrapped.bandsModes.cwPersona' => 'znalce CW',
			'wrapped.bandsModes.phonePersona' => 'hlas éteru',
			'wrapped.bandsModes.dataPersona' => 'zaklínače digitálu',
			'wrapped.activations.kicker' => 'Vyrazili jste ven a aktivovali',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'v ${fmtCount} úplné aktivaci ${program}', few: 'v ${fmtCount} úplných aktivacích ${program}', other: 'v ${fmtCount} úplných aktivacích ${program}', ), 
			'wrapped.activations.favorite' => 'Vaše oblíbené místo',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${fmtCount} aktivace', few: '${fmtCount} aktivace', other: '${fmtCount} aktivací', ), 
			'wrapped.hunting.kicker' => 'Z druhé strany jste lovili',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'v ${fmtCount} ${program} QSO', few: 'v ${fmtCount} ${program} QSO', other: 'v ${fmtCount} ${program} QSO', ), 
			'wrapped.hunting.favorite' => 'Kam jste se pořád vraceli',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${fmtCount} QSO', few: '${fmtCount} QSO', other: '${fmtCount} QSO', ), 
			'wrapped.programRefs' => ({required Object unit, required Object program}) => '${unit} ${program}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'park', few: 'parky', other: 'parků', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'vrchol', few: 'vrcholy', other: 'vrcholů', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'chráněné území', few: 'chráněná území', other: 'chráněných území', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'vrchol', few: 'vrcholy', other: 'vrcholů', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'bunkr', few: 'bunkry', other: 'bunkrů', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'maják', few: 'majáky', other: 'majáků', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'maják', few: 'majáky', other: 'majáků', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'hrad', few: 'hrady', other: 'hradů', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'hrad', few: 'hrady', other: 'hradů', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'hrad', few: 'hrady', other: 'hradů', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'jezero', few: 'jezera', other: 'jezer', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'silo', few: 'sila', other: 'sil', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'věž', few: 'věže', other: 'věží', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'mlýn', few: 'mlýny', other: 'mlýnů', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'místo', few: 'místa', other: 'míst', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'gmina', few: 'gminy', other: 'gmin', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'referenci', few: 'reference', other: 'referencí', ), 
			'wrapped.people.kicker' => 'Udělali jste',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'stanici', few: 'různé stanice', other: 'různých stanic', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => '${fmtCount} z nich jen jednou',
			'wrapped.people.bestie' => 'Váš nejlepší kamarád v éteru',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${fmtCount} společné QSO', few: '${fmtCount} společná QSO', other: '${fmtCount} společných QSO', ), 
			'wrapped.people.regulars' => 'Také na vaší rychlé volbě',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: '${fmtCount} QSO', few: '${fmtCount} QSO', other: '${fmtCount} QSO', ), 
			'wrapped.dxcc.kicker' => 'Vaše signály doletěly do',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'entity DXCC', few: 'entit DXCC', other: 'entit DXCC', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'na ${fmtCount} kontinentu', few: 'na ${fmtCount} kontinentech', other: 'na ${fmtCount} kontinentech', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => 'Nových ve vašem logu: ${fmtCount}',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 'a ${fmtCount} dalších',
			'wrapped.dxcc.mostWorked' => 'Nejčastěji udělané',
			'wrapped.map.kicker' => 'Kam dopadla vaše QSO',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'lokátor', few: 'lokátory', other: 'lokátorů', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'v ${fmtCount} poli Maidenhead', few: 'v ${fmtCount} polích Maidenhead', other: 'v ${fmtCount} polích Maidenhead', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'a vysílali jste z ${fmtCount} lokátoru', few: 'a vysílali jste z ${fmtCount} lokátorů', other: 'a vysílali jste z ${fmtCount} lokátorů', ), 
			'wrapped.distance.kicker' => 'Vaše signály urazily',
			'wrapped.distance.km' => 'kilometrů',
			'wrapped.distance.miles' => 'mil',
			'wrapped.distance.moon' => ({required Object fmtCount}) => 'To je ${fmtCount}× cesta na Měsíc',
			'wrapped.distance.laps' => ({required Object fmtCount}) => 'To je ${fmtCount}× kolem Země',
			'wrapped.distance.partLap' => ({required Object percent}) => 'To je ${percent}% cesty kolem Země',
			'wrapped.distance.longest' => 'Vaše nejdelší QSO dosáhlo',
			'wrapped.time.kicker' => 'Vaše provozní hodiny říkají',
			'wrapped.time.nightOwl' => 'Noční sova',
			'wrapped.time.nightOwlLine' => 'Pásma jsou lepší po setmění',
			'wrapped.time.earlyBird' => 'Ranní hlídka',
			'wrapped.time.earlyBirdLine' => 'V éteru už před snídaní',
			'wrapped.time.lunchBreak' => 'Operátor o polední pauze',
			'wrapped.time.lunchBreakLine' => 'Svačina v jedné ruce, mikrofon ve druhé',
			'wrapped.time.weekendWarrior' => 'Víkendový bojovník',
			'wrapped.time.weekendWarriorLine' => 'Soboty a neděle patří rádiu',
			'wrapped.time.anytime' => 'Operátor kdykoli',
			'wrapped.time.anytimeLine' => 'Každá hodina je dobrá na rádio',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Nejlepší hodina: ${fmtCount} QSO, ${date} v ${time}', few: 'Nejlepší hodina: ${fmtCount} QSO, ${date} v ${time}', other: 'Nejlepší hodina: ${fmtCount} QSO, ${date} v ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(count, one: 'Nejrušnější den: ${date}, ${fmtCount} QSO', few: 'Nejrušnější den: ${date}, ${fmtCount} QSO', other: 'Nejrušnější den: ${date}, ${fmtCount} QSO', ), 
			'wrapped.endings.kicker' => 'Udělali jste značky končící na',
			'wrapped.endings.kickerAll' => 'Značky končící na každé písmeno,',
			'wrapped.endings.aToZ' => 'A až Z',
			'wrapped.endings.ofLetters' => ({required Object total}) => 'z ${total} písmen',
			'wrapped.endings.all' => 'Úplně všechna.',
			'wrapped.endings.missing' => ({required Object letters}) => 'Ještě chybí: ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => 'Písmen, která zbývá najít: ${fmtCount}',
			'wrapped.endings.nextYear' => 'Je co lovit příští rok',
			'wrapped.support.weWantTo' => 'Chceme vám',
			'wrapped.support.thankYou' => 'Poděkovat',
			'wrapped.support.trusting' => 'za to, že jste Ham2K svěřili všechna ta QSO!',
			'wrapped.support.isSupporter' => ({required Object year}) => 'a děkujeme, že nás v roce ${year} podporujete!',
			'wrapped.support.moreHelp' => 'Další pomoc ale vždycky přijde vhod, aby tento projekt mohl pokračovat.',
			'wrapped.support.isSubscriber' => 'a děkujeme za vaše předplatné!',
			'wrapped.support.badgeToo' => ({required Object year}) => 'Chcete i odznak ${year}?',
			'wrapped.support.lastChance' => ({required Object year}) => 'Toto je vaše poslední šance získat odznak ${year}',
			'wrapped.support.openSource' => 'Tato aplikace je zdarma a open source.',
			'wrapped.support.relyOnYou' => 'Spoléháme na podporu uživatelů, jako jste vy, aby tento projekt mohl pokračovat!',
			'wrapped.support.sharingHelps' => 'Dnes ne? Pomůže i sdílení vašeho Wrapped.',
			'wrapped.support.become' => ({required Object year}) => 'Stát se podporovatelem ${year}',
			'wrapped.support.contributeMore' => 'Přispět víc',
			'wrapped.notice.title' => 'Je čas ohlédnout se',
			'wrapped.notice.text' => ({required Object year}) => 'za vaším rokem ${year}',
			'wrapped.notice.go' => 'Jdeme na to!',
			'wrapped.settingsRow.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.settingsRow.description' => 'Váš radioamatérský rok!',
			_ => null,
		};
	}
}
