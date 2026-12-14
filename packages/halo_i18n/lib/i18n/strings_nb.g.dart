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
class TranslationsNb extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsNb({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.nb,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <nb>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsNb _root = this; // ignore: unused_field

	@override 
	TranslationsNb $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsNb(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$nb common = _Translations$common$nb._(_root);
	@override late final _Translations$onboarding$nb onboarding = _Translations$onboarding$nb._(_root);
	@override late final _Translations$startScreen$nb startScreen = _Translations$startScreen$nb._(_root);
	@override late final _Translations$testerOverlay$nb testerOverlay = _Translations$testerOverlay$nb._(_root);
	@override late final _Translations$extensionsPanel$nb extensionsPanel = _Translations$extensionsPanel$nb._(_root);
	@override late final _Translations$home$nb home = _Translations$home$nb._(_root);
	@override late final _Translations$chase$nb chase = _Translations$chase$nb._(_root);
	@override late final _Translations$dialogs$nb dialogs = _Translations$dialogs$nb._(_root);
	@override late final _Translations$operation$nb operation = _Translations$operation$nb._(_root);
	@override late final _Translations$map$nb map = _Translations$map$nb._(_root);
	@override late final _Translations$mapsView$nb mapsView = _Translations$mapsView$nb._(_root);
	@override late final _Translations$activitiesView$nb activitiesView = _Translations$activitiesView$nb._(_root);
	@override late final _Translations$loggingControls$nb loggingControls = _Translations$loggingControls$nb._(_root);
	@override late final _Translations$formChrome$nb formChrome = _Translations$formChrome$nb._(_root);
	@override late final _Translations$qsoEditForm$nb qsoEditForm = _Translations$qsoEditForm$nb._(_root);
	@override late final _Translations$qsoList$nb qsoList = _Translations$qsoList$nb._(_root);
	@override late final _Translations$loggingPanel$nb loggingPanel = _Translations$loggingPanel$nb._(_root);
	@override late final _Translations$fyi$nb fyi = _Translations$fyi$nb._(_root);
	@override late final _Translations$callInfo$nb callInfo = _Translations$callInfo$nb._(_root);
	@override late final _Translations$settings$nb settings = _Translations$settings$nb._(_root);
	@override late final _Translations$commands$nb commands = _Translations$commands$nb._(_root);
	@override late final _Translations$commandDialog$nb commandDialog = _Translations$commandDialog$nb._(_root);
	@override late final _Translations$sets$nb sets = _Translations$sets$nb._(_root);
	@override late final _Translations$themes$nb themes = _Translations$themes$nb._(_root);
	@override late final _Translations$keyboardShortcuts$nb keyboardShortcuts = _Translations$keyboardShortcuts$nb._(_root);
	@override late final _Translations$expiredBuild$nb expiredBuild = _Translations$expiredBuild$nb._(_root);
	@override late final _Translations$staleness$nb staleness = _Translations$staleness$nb._(_root);
	@override late final _Translations$spotting$nb spotting = _Translations$spotting$nb._(_root);
	@override late final _Translations$dataFiles$nb dataFiles = _Translations$dataFiles$nb._(_root);
	@override late final _Translations$updates$nb updates = _Translations$updates$nb._(_root);
	@override late final _Translations$extensionService$nb extensionService = _Translations$extensionService$nb._(_root);
	@override late final _Translations$gpsFollower$nb gpsFollower = _Translations$gpsFollower$nb._(_root);
	@override late final _Translations$operationLocationScreen$nb operationLocationScreen = _Translations$operationLocationScreen$nb._(_root);
	@override late final _Translations$versionLabel$nb versionLabel = _Translations$versionLabel$nb._(_root);
	@override late final _Translations$notices$nb notices = _Translations$notices$nb._(_root);
	@override late final _Translations$syncAccount$nb syncAccount = _Translations$syncAccount$nb._(_root);
	@override late final _Translations$deepLink$nb deepLink = _Translations$deepLink$nb._(_root);
	@override late final _Translations$confirmDevice$nb confirmDevice = _Translations$confirmDevice$nb._(_root);
	@override late final _Translations$switchAccounts$nb switchAccounts = _Translations$switchAccounts$nb._(_root);
	@override late final _Translations$qsonImport$nb qsonImport = _Translations$qsonImport$nb._(_root);
	@override late final _Translations$adifImport$nb adifImport = _Translations$adifImport$nb._(_root);
	@override late final _Translations$offline$nb offline = _Translations$offline$nb._(_root);
	@override late final _Translations$exportSettings$nb exportSettings = _Translations$exportSettings$nb._(_root);
	@override late final _Translations$templateEditor$nb templateEditor = _Translations$templateEditor$nb._(_root);
	@override late final _Translations$fileOpen$nb fileOpen = _Translations$fileOpen$nb._(_root);
	@override late final _Translations$sharedOperations$nb sharedOperations = _Translations$sharedOperations$nb._(_root);
	@override late final _Translations$diagInfo$nb diagInfo = _Translations$diagInfo$nb._(_root);
	@override late final _Translations$wrapped$nb wrapped = _Translations$wrapped$nb._(_root);
}

// Path: common
class _Translations$common$nb extends Translations$common$en {
	_Translations$common$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get save => 'Lagre';
	@override String get ok => 'OK';
	@override String get cancel => 'Avbryt';
	@override String get delete => 'Slett';
	@override String get create => 'Opprett';
	@override String get error => 'Feil';
	@override String get close => 'Lukk';
	@override String get done => 'Ferdig';
	@override String get revert => 'Tilbakestill';
	@override String get callsign => 'Kallesignal';
	@override String get clear => 'Tøm';
	@override String get dismiss => 'Lukk';
	@override String get copyDetails => 'Kopier detaljer';
	@override String get expand => 'Utvid';
	@override String get collapse => 'Skjul';
	@override late final _Translations$common$list$nb list = _Translations$common$list$nb._(_root);
}

// Path: onboarding
class _Translations$onboarding$nb extends Translations$onboarding$en {
	_Translations$onboarding$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => 'Velkommen til Ham2K Power Logger!';
	@override String get welcomeBody => 'Vi har noen spørsmål som hjelper oss med å tilpasse appen bedre til behovene dine.';
	@override String get skip => 'Hopp over';
	@override String get kContinue => 'Fortsett';
	@override String get back => 'Tilbake';
	@override String get next => 'Neste';
	@override String get done => 'Ferdig';
	@override String get callsignTitle => 'Hva er kallesignalet ditt?';
	@override String get callsignBody => 'Du trenger en radioamatørlisens for å ha nytte av denne appen';
	@override String get callsignLabel => 'Operatørens kallesignal';
	@override String get alreadyHaveAccount => 'Har du allerede en konto?';
	@override String get foundSiblingTitle => 'Koble til en eksisterende konto?';
	@override String foundSiblingBody({required Object app}) => 'Vi fant ${app} på denne enheten. Koble denne appen til samme konto, så følger kallesignalet og loggene dine med.';
	@override String get foundPoloBody => 'Vi fant en eldre versjon av Ham2K Portable Logger på denne enheten. Koble denne appen til samme konto, så følger kallesignalet og loggene dine med.';
	@override String get foundSiblingsBody => 'Vi fant andre Ham2K-apper på denne enheten. Koble denne appen til en av kontoene deres, så følger kallesignalet og loggene dine med.';
	@override String linkWithApp({required Object app}) => 'Koble til ${app}';
	@override String get linkWithPolo => 'Koble til kontoen i den eldre versjonen';
	@override String get setUpFresh => 'Sett opp fra bunnen av';
	@override String get activitiesTitle => 'Favorittaktiviteter';
	@override String get activitiesBody => 'Er du interessert i noen av disse populære aktiveringsprogrammene?';
	@override String get activitiesFooter => '(Du finner flere alternativer i Innstillinger)';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'Skysynkronisering';
	@override String get syncBody => 'Ham2K Log Filer tar sikkerhetskopi av loggene dine i skyen og synkroniserer dem mellom alle enhetene der du bruker Ham2K-apper.';
	@override String get syncPricing => 'Det er gratis! Men et betalt abonnement gjør det raskere.';
	@override String get syncLabel => 'Aktiver skysynkronisering';
	@override String get syncOffWarning => 'ADVARSEL: dette øker risikoen for å miste operasjonsdata, for eksempel hvis enheten din krasjer eller blir borte.';
	@override String get notNow => 'Ikke nå';
	@override String get consentTitle => 'Data og personvern';
	@override String get consentUsageBody => 'For å hjelpe oss med å gjøre appen bedre vil vi gjerne samle inn ytelses-, krasj- og bruksdata.';
	@override String get consentUsageLabel => 'Del data om bruken din';
	@override String get consentOperationBody => 'Noen funksjoner kan innebære at operasjonsdataene dine deles med andre brukere. Du kan reservere deg når som helst.';
	@override String get consentOperationLabel => 'Del operasjonsdata';
	@override String get finishingSetupTitle => 'Fullfører oppsettet…';
	@override String get finishingSetup => 'Laster ned referansedata…';
}

// Path: startScreen
class _Translations$startScreen$nb extends Translations$startScreen$en {
	_Translations$startScreen$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get credits => 'av KI2D og venner';
}

// Path: testerOverlay
class _Translations$testerOverlay$nb extends Translations$testerOverlay$en {
	_Translations$testerOverlay$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get tape => 'FORSIKTIG: UNDER ARBEID';
	@override String get warningTitle => 'Denne appen er under utvikling';
	@override String get warningBody => 'De fleste funksjonene har ujevnt underlag, og det er snublefeller overalt. Sjekk jevnlig etter oppdateringer.';
	@override String whatsNew({required Object build}) => 'Nytt i build ${build}';
	@override String get thanks => 'Takk for at du setter loggen din på spill for å hjelpe oss med å gjøre denne appen bedre!';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$nb extends Translations$extensionsPanel$en {
	_Translations$extensionsPanel$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'Aktiviteter';
	@override String get categoryAward => 'Diplomer';
	@override String get categoryContest => 'Konkurranser';
	@override String get categoryLookup => 'Kallesignaloppslag';
	@override String get categorySpots => 'Spot-kilder';
	@override String get categoryDashboard => 'Dashbordpaneler';
	@override String get categoryIntegration => 'Integrasjoner';
	@override String get categoryOther => 'Andre utvidelser';
	@override String get searchHint => 'Søk i utvidelser';
	@override String get applying => 'Aktiverer endringer i utvidelser, dette kan ta et øyeblikk…';
	@override String get noMatches => 'Ingen utvidelser samsvarer med søket ditt';
	@override String get installFromFile => 'Installer fra fil…';
	@override String installVersion({required Object version}) => 'Versjon ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => 'Skjermbilde ${n} av ${count}';
	@override String get aboutSection => 'Om denne utvidelsen';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => 'Forrige skjermbilde';
	@override String get nextScreenshot => 'Neste skjermbilde';
	@override String get screenshotUnavailable => 'Skjermbilde utilgjengelig';
	@override String get canReach => 'Denne utvidelsen kan kontakte';
	@override String canHoldConnection({required Object host}) => '${host}, over en åpen tilkobling';
	@override String get canHoldLocalConnection => 'Enheter på det lokale nettverket ditt, over en åpen tilkobling';
	@override String canHearProgram({required Object program}) => '${program} på det lokale nettverket ditt, for å lytte etter det programmet sender';
	@override String canSendProgram({required Object program}) => '${program} på det lokale nettverket ditt, for å sende meldinger til programmet';
	@override String canHearAndSendProgram({required Object program}) => '${program} på det lokale nettverket ditt, for å lytte etter det programmet sender, og sende meldinger til det';
	@override String get canUseLocation => 'Plasseringen din';
	@override String get canReadRadio => 'Radioen, antenneswitchene og rotorene dine, for å lese innstillingene deres';
	@override String get canControlRadio => 'Radioen, antenneswitchene og rotorene dine, for å styre dem og for å sende — avstemming, effekt, CW, taleminner, PTT, antenner og retninger';
	@override String get canCommandRadioRaw => 'Radioen din, for å sende den en hvilken som helst kommando i radioens egen protokoll — også kommandoer som sender eller endrer innstillingene dens';
	@override String get canReadCluster => 'DX-clusteret, innlogget som deg, for å lese det clusteret sender';
	@override String get canSpotCluster => 'DX-clusteret, innlogget som deg, for å legge ut spots i ditt navn';
	@override String get canCommandCluster => 'DX-clusteret, innlogget som deg, for å sende det en hvilken som helst kommando i ditt navn';
	@override String get canSetUserAgent => 'Identifisere seg overfor servere under sitt eget navn';
	@override String get canChangeSettings => 'Innstillingene dine, for å endre hvilken som helst av dem, gjennom kommandoene sine eller på egen hånd; gjennom kommandoene sine også utviklermodus og eksperimenter';
	@override String get canControlLayouts => 'Oppsettene dine, for å bytte mellom dem, hente et panel frem og legge til egne oppsett';
	@override String get canControlTheme => 'Fargene i appen, for å la sine egne overstyre dine i en visning, et oppsett eller et panel, så lenge den kjører';
	@override String get canDownloadAnyUrl => 'Datafiler fra en hvilken som helst nettadresse, for eksempel en du gir den';
	@override String get canChangeDraft => 'Kontakten du logger, for å endre hvilket som helst av feltene, også kallesignalet, mens du skriver';
	@override String get canCapture => 'De oppfangede QSOene dine, for å legge til kontakter som andre programmer logger, og som går inn i operasjonen som tar imot dem, og for å endre eller slette dem slik de programmene gjør';
	@override String get noCapabilities => 'Den ber ikke om noe utenfor appen.';
	@override String get sandboxNote => 'Utvidelser kjører i en sandkasse: ingen tilgang til filene dine, og ikke noe nettverk utover det som står oppført her.';
	@override String get installAction => 'Installer';
	@override String get updateAction => 'Oppdater';
	@override String get installFailed => 'Den utvidelsen kunne ikke installeres';
	@override String get uninstallAction => 'Fjern';
	@override String uninstallTitle({required Object name}) => 'Fjerne ${name}?';
	@override String get uninstallBody => 'Denne utvidelsen og innstillingene dens blir fjernet. Loggene dine forblir urørt.';
	@override String installedMessage({required Object name}) => '${name} installert';
	@override String get installDownloading => 'Laster ned…';
	@override String get installWaiting => 'Venter på å installere…';
	@override String get installInstalling => 'Installerer…';
	@override String get installAwaitingApproval => 'Venter på godkjenningen din…';
	@override String installAlreadyRunning({required Object name}) => '${name} installeres allerede.';
	@override String updatedTo({required Object version}) => 'Oppdatert til ${version}';
	@override String installIncomplete({required Object name}) => 'Installasjonen av ${name} ble ikke fullført. Den må kanskje installeres på nytt.';
	@override String uninstallFailed({required Object name}) => 'Kunne ikke fjerne ${name}';
	@override String installedFrom({required Object source}) => 'Lastet ned fra ${source}';
	@override String secretsTitle({required Object name}) => 'Lagrede innlogginger for ${name}';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => 'Du installerer ${name} fra ${source}, men versjonen du har, kom fra ${installedSource}. Vil du gi den tilgang til innloggingene og passordene du lagret for den versjonen?';
	@override String get secretsAllow => 'Tillat';
	@override String get secretsRemove => 'Fjern dem';
	@override String get sourceHam2k => 'Ham2K-katalogen';
	@override String get sourceFile => 'en fil';
	@override String secretsNotRemoved({required Object name}) => 'Ikke alle de lagrede innloggingene for ${name} kunne fjernes, så den ble ikke installert. Versjonen du har, er uendret.';
	@override String secretsNotCarried({required Object name}) => 'Ikke alle de lagrede innloggingene kunne kopieres til ${name}, så den ble ikke installert. Utvidelsen den erstatter, er uendret.';
	@override String installSourceUnknown({required Object name}) => 'Kunne ikke fastslå hvor den installerte ${name} kom fra, så den ble ikke oppdatert.';
	@override String downloadFailed({required Object source, required Object status}) => '${source} svarte med ${status} for den utvidelsen.';
	@override String get downloadTooLarge => 'Den nedlastingen er altfor stor til å være en utvidelse.';
	@override String get downloadNotSecure => 'Den nedlastingen ble omdirigert til et usikkert sted.';
	@override String get catalogLoading => 'Laster katalogen…';
	@override String get catalogUnreachable => 'Katalogen kan ikke nås';
	@override String get builtIn => 'Innebygd';
	@override String get updateAvailableBadge => 'Oppdatering tilgjengelig';
	@override String get updatesAvailableTitle => 'Oppdateringer for utvidelser';
	@override String updateAvailableFor({required Object name}) => 'En oppdatering er tilgjengelig for ${name}.';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} og ${count} til må oppdateres.';
	@override String updatesAvailableFor({required Object names}) => '${names} må oppdateres.';
	@override String get pendingUpdatesSection => 'Ventende oppdateringer';
	@override String get updateAllAction => 'Oppdater alle';
	@override String get updatesUnderWay => 'Disse oppdateringene er allerede i gang.';
	@override String get updatesNothingLeft => 'Utvidelsene dine er oppdatert.';
	@override String get updatesNoticeAction => 'Mer info';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Oppdatere ${count} utvidelse?',
		other: 'Oppdatere ${count} utvidelser?',
	);
	@override String get upgradeDoneTitle => 'Utvidelsene dine er klare';
	@override String get upgradeDoneBody => 'De kommer nå fra Ham2K-utvidelseskatalogen, så de kan oppdateres uten å vente på en ny versjon av appen.';
	@override String upgradeDoneUnserved({required Object names}) => 'Ikke oppgradert: ${names}.';
	@override String upgradeDoneRefused({required Object names}) => 'Ville ikke kjøre: ${names}.';
	@override String get upgradeDoneRefusedHint => 'De er fortsatt installert og merket i Innstillinger › Utvidelser — hvis du oppdaterer dem der, kommer de tilbake.';
	@override String get upgradeDoneUnservedHint => 'Katalogen har ingen direkte erstatning for disse, så se der etter utvidelser som dekker det du brukte.';
	@override String get retiredQp => 'QSO Parties';
	@override String get retiredStateparks => 'Arrangementer i delstatsparker';
	@override String upgradeDoneMissing({required Object count}) => '${count} av utvidelsene dine har ikke kommet ennå. De lastes ned neste gang utvidelseskatalogen kan nås.';
	@override String get runtimeDeadBody => 'Utvidelsene dine ville ikke starte. En omstart av appen bør få dem tilbake.';
	@override String get refusedTitle => 'Noen utvidelser ville ikke kjøre';
	@override String get upgradeBusyTitle => 'Setter fortsatt opp';
	@override String get upgradeRuntimeDeadTitle => 'Utvidelsene dine kjører ikke';
	@override String get restoreTitle => 'Noen av utvidelsene dine mangler';
	@override String get restoreBody => 'Disse utvidelsene som du har installert, finnes ikke på denne enheten. Vi kan laste dem ned igjen fra Ham2K-utvidelseskatalogen:';
	@override String get restoreFromFile => 'Installert fra en fil. Installer disse på nytt fra filene deres, eller glem dem:';
	@override String get restoreOtherCatalog => 'Installert fra en annen utvidelseskatalog, så de er ikke tilgjengelige her:';
	@override String get restoreForget => 'Glem';
	@override String get restoreInstall => 'Installer';
	@override String get restoreLater => 'Senere';
	@override String get restoreInstalling => 'Installerer utvidelsene dine…';
	@override String get restoreDoneTitle => 'Utvidelsene dine er tilbake';
	@override String restoreDoneBody({required Object names}) => 'Installert på nytt: ${names}.';
	@override String get restorePartialTitle => 'Noen utvidelser kunne ikke installeres';
	@override String restoreFailed({required Object names}) => 'Kunne ikke installere: ${names}. Vi tilbyr dem igjen neste gang du åpner appen.';
	@override String get restoreBusyBody => 'Appen setter fortsatt opp utvidelsene dine. Vi tilbyr disse igjen neste gang du åpner appen.';
	@override String get restoreRuntimeDeadBody => 'Vi installerte dem på nytt, men utvidelsene dine ville ikke starte. En omstart av appen bør få dem tilbake.';
	@override String revokedTitle({required Object name}) => '${name} ble trukket tilbake';
	@override String get revokedBody => 'Katalogen har trukket tilbake denne versjonen, så den er deaktivert.';
	@override String forceDisabledTitle({required Object name}) => '${name} ble deaktivert';
	@override String get forceDisabledBody => 'Ham2K har deaktivert denne utvidelsen inntil videre.';
	@override String replacedTitle({required Object name}) => '${name} er erstattet';
	@override String replacedBody({required Object replacement}) => '${replacement} tar plassen dens. Du kan bytte i Utvidelser.';
	@override String replacedBy({required Object name}) => 'Erstattet av ${name}';
	@override String replacedByInstalled({required Object name}) => 'Erstattet av ${name}, som du allerede har';
	@override String get replaceAction => 'Erstatt';
	@override String replaceInstalledBody({required Object replacement}) => 'Innstillingene flyttes til ${replacement}, som du allerede har. Loggene dine forblir urørt.';
	@override String get downloadHashMismatch => 'Den nedlastingen er ikke den utvidelsen katalogen beskrev.';
	@override String catalogVersionUnknown({required Object version, required Object key}) => 'Katalogen har ingen versjon ${version} av ${key}.';
	@override String get catalogLinkUnknown => 'Den kataloglenken peker ikke på en versjon av en utvidelse.';
	@override String catalogNoRelease({required Object key}) => 'Katalogen har ingen utgivelse av ${key} på det sporet.';
	@override String get installFromLink => 'Installer fra lenke';
	@override String get unstableReleaseWarning => 'Dette er en ustabil utgivelse som utgiveren ikke har erklært ferdig. Den kan oppføre seg feil, og den vil fortsette å få ustabile oppdateringer.';
	@override String get assistantWarning => 'Dette er en assistent: den følger med på alt du gjør mens du opererer, og handler ut fra det uten å bli bedt om det. Assistenter får direkte tilgang til appens innstillinger, kan styre oppsettene dine og kan avbryte deg under en operasjon. Installer bare en assistent fra en kilde du virkelig stoler på.';
	@override String get bleedingReleaseWarning => 'Dette er en dagsfersk utgivelse: uferdig arbeid som kan slutte å virke eller miste innstillingene sine. Den vil fortsette å få dagsferske oppdateringer.';
	@override String get channelUnstable => 'Ustabil';
	@override String get channelBleeding => 'Dagsfersk';
	@override String get followsUnstable => 'Får ustabile og stabile utgivelser';
	@override String get followsBleeding => 'Får dagsferske, ustabile og stabile utgivelser';
	@override String get followStableAction => 'Følg bare stabile utgivelser';
	@override String get revokedBadge => 'Trukket tilbake';
	@override String get forceDisabledBadge => 'Deaktivert av Ham2K';
	@override String get refusedBadge => 'Ble ikke lastet';
	@override String get downloadNotHttps => 'Den nedlastingen går ikke over en sikker tilkobling.';
	@override String downloadUnreachable({required Object source}) => '${source} kunne ikke nås for den utvidelsen.';
	@override String get detailsAction => 'Detaljer';
	@override String get installedFromFile => 'Installert fra en fil';
	@override String get detailsWhatItDoes => 'Gir støtte for';
	@override String get installedPreloaded => 'Forhåndsinstallert';
	@override String get hookAccount => 'Kontoinnlogging';
	@override String get hookCallNotes => 'Kallesignalnotater';
	@override String get hookDataFile => 'Offlinedata';
	@override String get hookExport => 'Eksport';
	@override String get hookLookup => 'Kallesignaloppslag';
	@override String get hookScoring => 'Poengberegning';
	@override String get hookSpots => 'Spotter';
	@override String hookHunting({required Object program}) => 'Jakt på ${program}';
	@override String hookActivating({required Object program}) => 'Aktivering av ${program}';
	@override String get suggestedSection => 'Foreslått';
	@override String moreAvailableSection({required Object count}) => 'Flere tilgjengelige (${count})';
}

// Path: home
class _Translations$home$nb extends Translations$home$en {
	_Translations$home$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get newOperation => 'Ny operasjon';
	@override String get stationCallsign => 'Stasjonskallesignal';
	@override String get titleOptional => 'Tittel (valgfritt)';
	@override String get emptyList => 'Ingen operasjoner ennå. Opprett en for å begynne å logge.';
	@override String get quickLookup => 'Hurtigoppslag';
	@override late final _Translations$home$nav$nb nav = _Translations$home$nav$nb._(_root);
	@override late final _Translations$home$panels$nb panels = _Translations$home$panels$nb._(_root);
	@override String get toggleNav => 'Vis eller skjul navigasjonsetikettene';
	@override late final _Translations$home$logs$nb logs = _Translations$home$logs$nb._(_root);
}

// Path: chase
class _Translations$chase$nb extends Translations$chase$en {
	_Translations$chase$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'jakter på';
	@override String goalsTwo({required Object first, required Object second}) => '${first} og ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}, ${second} og flere';
	@override late final _Translations$chase$station$nb station = _Translations$chase$station$nb._(_root);
	@override late final _Translations$chase$periodInline$nb periodInline = _Translations$chase$periodInline$nb._(_root);
	@override late final _Translations$chase$periodStats$nb periodStats = _Translations$chase$periodStats$nb._(_root);
	@override late final _Translations$chase$period$nb period = _Translations$chase$period$nb._(_root);
	@override late final _Translations$chase$goals$nb goals = _Translations$chase$goals$nb._(_root);
	@override late final _Translations$chase$panels$nb panels = _Translations$chase$panels$nb._(_root);
	@override late final _Translations$chase$claims$nb claims = _Translations$chase$claims$nb._(_root);
	@override late final _Translations$chase$notice$nb notice = _Translations$chase$notice$nb._(_root);
	@override late final _Translations$chase$alerts$nb alerts = _Translations$chase$alerts$nb._(_root);
	@override String get checklists => 'Jaktfremdrift';
	@override late final _Translations$chase$imports$nb imports = _Translations$chase$imports$nb._(_root);
}

// Path: dialogs
class _Translations$dialogs$nb extends Translations$dialogs$en {
	_Translations$dialogs$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'Operasjonsdetaljer';
	@override String get activities => 'Aktiviteter';
	@override String get stationCallsign => 'Stasjonskallesignal';
	@override String get advanced => 'Avansert';
	@override String get operatingPosition => 'Operatørplass (multistasjon)';
	@override String get stationOwnerCall => 'Stasjonseierens kallesignal';
	@override String get assistance => 'Assistanse';
	@override String get assistanceDescription => 'Bruk spottingtjenester og andre informasjonskilder';
	@override String get selfSpotting => 'Selvspotting';
	@override String get selfSpottingDescription => 'Tillat funksjoner som rapporterer din egen frekvensinfo';
	@override String disabledByRules({required Object rules}) => 'Deaktivert for å følge ${rules}-reglene';
	@override late final _Translations$dialogs$lookupDespiteAssistance$nb lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$nb._(_root);
	@override String get notes => 'Notater';
	@override String get deleteOperationTitle => 'Slett operasjon';
	@override String get purgeTestsTitle => 'Fjern testoperasjoner';
	@override String get purgeTestsBody => 'Dette sletter disse testoperasjonene og QSOene deres permanent. Det kan ikke angres.';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Pluss ${count} testkontakt som ikke hører til noen operasjon.',
		other: 'Pluss ${count} testkontakter som ikke hører til noen operasjon.',
	);
	@override String get purgeTestsAction => 'Fjern';
	@override String get syncAllTitle => 'Erstatte loggen på denne enheten?';
	@override String syncAllBody({required Object qsos}) => 'SYNCALL tar sikkerhetskopi av og fjerner ${qsos} fra denne enheten, og laster deretter ned kontoens logg på nytt fra serveren. Sikkerhetskopien blir liggende i databasen på denne enheten.';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO er ikke synkronisert ennå — serveren har aldri mottatt den, og den kommer IKKE tilbake.',
		other: '${n} QSOer er ikke synkronisert ennå — serveren har aldri mottatt dem, og de kommer IKKE tilbake.',
	);
	@override String get syncAllAction => 'Tøm og synkroniser på nytt';
	@override String get receivedPurgesTitle => 'Testoperasjoner fjernet et annet sted';
	@override String get receivedPurgesBody => 'Disse ble slettet som testoperasjoner på en annen enhet. Fjerne dem her også? Dette sletter dem og QSOene deres permanent, og kan ikke angres.';
	@override String get receivedPurgesAction => 'Fjern';
	@override late final _Translations$dialogs$callChange$nb callChange = _Translations$dialogs$callChange$nb._(_root);
}

// Path: operation
class _Translations$operation$nb extends Translations$operation$en {
	_Translations$operation$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'Denne operasjonen er slettet. Gjenopprett den for å logge eller gjøre endringer.';
	@override late final _Translations$operation$tabs$nb tabs = _Translations$operation$tabs$nb._(_root);
	@override late final _Translations$operation$positions$nb positions = _Translations$operation$positions$nb._(_root);
	@override String get deleteOperation => 'Slett operasjon';
	@override String get loggingControlsStale => 'Aktivitetsfeltene kan være utdaterte — åpne operasjonen på nytt for å oppdatere dem';
	@override String get scoringQsos => 'Beregner poeng for QSOer';
	@override String get vfoKeysNoFrequency => 'Ingen frekvens å stille inn fra — skriv inn en, eller koble til en radio';
	@override String get spotKeysNoneUp => 'Ingen flere spots oppover på båndet';
	@override String get spotKeysNoneDown => 'Ingen flere spots nedover på båndet';
	@override String get spotKeysNoMultUp => 'Ingen flere nye multiplikatorer oppover på båndet';
	@override String get spotKeysNoMultDown => 'Ingen flere nye multiplikatorer nedover på båndet';
	@override String get spotKeysWrappedUp => 'Fortsetter fra bunnen av båndet';
	@override String get spotKeysWrappedDown => 'Fortsetter fra toppen av båndet';
	@override String get generalOperation => 'Vanlig operasjon';
	@override late final _Translations$operation$lifecycle$nb lifecycle = _Translations$operation$lifecycle$nb._(_root);
	@override String titleFor({required Object value}) => 'for ${value}';
	@override String titleAt({required Object value}) => 'ved ${value}';
	@override String segmentNow({required Object description}) => 'Nå ${description}';
	@override String get testOperationSuffix => 'Test';
	@override late final _Translations$operation$menu$nb menu = _Translations$operation$menu$nb._(_root);
	@override late final _Translations$operation$layout$nb layout = _Translations$operation$layout$nb._(_root);
	@override late final _Translations$operation$export$nb export = _Translations$operation$export$nb._(_root);
	@override late final _Translations$operation$spots$nb spots = _Translations$operation$spots$nb._(_root);
	@override late final _Translations$operation$import$nb import = _Translations$operation$import$nb._(_root);
}

// Path: map
class _Translations$map$nb extends Translations$map$en {
	_Translations$map$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$nb outlineIssue = _Translations$map$outlineIssue$nb._(_root);
	@override String get outlinesDisclaimer => 'Omrissene er bare veiledende. Gjør egne undersøkelser!';
	@override String outlinesCredit({required Object sources}) => 'Omriss: ${sources}';
	@override String boundariesCredit({required Object sources}) => 'Grenser: ${sources}';
	@override String facilitiesCredit({required Object sources}) => 'Fasiliteter: ${sources}';
	@override String get fullCredits => 'Fullstendige datakilder';
	@override String get fewerCredits => 'Færre kilder';
	@override String get emptyState => 'Ingen QSO-plasseringer ennå.\nQSOer med grid, delstat eller land vises her.';
	@override String get unavailable => 'Kartet er ikke tilgjengelig akkurat nå.';
	@override String qthPopupTitle({required Object grid}) => 'QTH: ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => 'Flatt';
	@override String get globe => 'Globus';
	@override String get zoomIn => 'Zoom inn';
	@override String get zoomOut => 'Zoom ut';
	@override String get resetNorth => 'Nullstill til nord opp';
	@override late final _Translations$map$postcard$nb postcard = _Translations$map$postcard$nb._(_root);
}

// Path: mapsView
class _Translations$mapsView$nb extends Translations$mapsView$en {
	_Translations$mapsView$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kart';
	@override String get searchHint => 'Søk etter parker, topper og mer';
	@override String get activities => 'Aktiviteter';
	@override String get layers => 'Lag';
	@override String get baseMap => 'Grunnkart';
	@override String get satellite => 'Satellitt (Esri)';
	@override String get facilities => 'Parkfasiliteter';
	@override String get boundaries => 'Grenser';
	@override String get currentLocation => 'Nåværende plassering';
	@override String noMatches({required Object text}) => 'Ingen treff på “${text}”';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} referanse ved ${where}',
		other: '${count} referanser ved ${where}',
	);
	@override String get startOperation => 'Start en operasjon med disse referansene';
}

// Path: activitiesView
class _Translations$activitiesView$nb extends Translations$activitiesView$en {
	_Translations$activitiesView$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aktiviteter';
	@override String get activitiesCountZero => 'Ingen aktiviteter valgt';
	@override String get activitiesCountOne => '1 aktivitet';
	@override String activitiesCountOther({required Object count}) => '${count} aktiviteter';
	@override String get empty => 'Ingen aktiviteter ennå — bruk Forslag og søk nedenfor for å legge til en';
	@override String get removeActivity => 'Fjern';
	@override String openReferenceLink({required Object name}) => 'Åpne ${name}';
	@override String get editActivity => 'Rediger aktivitet';
	@override String get chooseLocation => 'Velg hvilken av plasseringene dens du er i';
	@override String changeLocation({required Object location}) => 'I ${location}. Endre plassering';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${location} (av ${count} plassering)',
		other: '${location} (av ${count} plasseringer)',
	);
	@override String get manageExtensions => 'Administrer utvidelser';
	@override String get manage => 'Administrer';
	@override String activitiesTitle1({required Object first}) => 'Aktivitetstyper: ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'Aktivitetstyper: ${first} og ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'Aktivitetstyper: ${first}, ${second} og ${more} flere';
	@override String get reference => 'Referanse';
	@override String get invalidReference => 'Ugyldig';
	@override String get duplicateReference => 'Allerede lagt til';
	@override late final _Translations$activitiesView$gpsOrReference$nb gpsOrReference = _Translations$activitiesView$gpsOrReference$nb._(_root);
	@override String get searchHint => 'Søk etter navn, referanse eller noe annet…';
	@override String get noSuggestions => 'Ingen treff';
	@override String get noSuggestionsHint => 'Søk etter referansenavn eller -nummer ovenfor';
	@override String get noSuggestionsExample => '(for eksempel \'trail\' eller \'4556\')';
	@override String get allOptions => 'Aktivitetstyper';
	@override String get determiningLocation => 'Finner nåværende plassering…\nVenter på GPS-posisjon for å finne referanser i nærheten';
	@override String get locationUnavailableTitle => 'Plasseringsdata ikke tilgjengelig';
	@override String get locationDeniedTitle => 'Plasseringstillatelse avslått';
	@override String get locationBlockedTitle => 'Plasseringstillatelse blokkert';
	@override String get noNearbyReason => 'Kan ikke finne referanser i nærheten';
	@override String locationManualHint({required Object icon}) => 'Trykk på ${icon} for å oppgi plasseringen din manuelt,\neller bare søk etter referanser på navn';
	@override String get locationGrantAction => 'Tillat tilgang til plassering';
	@override String get locationSettingsAction => 'Åpne Innstillinger';
	@override String get locationSettingsUnavailable => 'Tillat tilgang til plassering i systeminnstillingene';
	@override String get locationGrantRefused => 'Fortsatt ingen plassering — systemet sa nei igjen';
	@override String get searchUnavailableTitle => 'Aktivitetssøk utilgjengelig';
	@override String get searchUnavailableReason => 'En aktivitetsutvidelse kunne ikke svare på søket. Prøv igjen om et øyeblikk.';
	@override String get emptySheet => 'Bruk forslag og søk nedenfor for å legge til en';
	@override String get exports => 'Eksport';
	@override String get exportLogs => 'Eksporter logger';
	@override String get tools => 'Verktøy';
	@override String get toolsTitle => 'Operasjonsverktøy';
	@override String get operationDetails => 'Operasjonsdetaljer';
	@override String get share => 'Del';
	@override String get shareOperation => 'Del operasjon…';
	@override String get sharingOperation => 'Deler…';
	@override String get sharedOperation => 'Delt operasjon';
	@override String get operatorTitle => 'Operatør';
	@override String get joinCode => 'Invitasjonskode';
	@override String get joinCodeHint => 'Andre kan bli med i denne operasjonen med denne koden';
	@override String get joinCodeNotSynced => 'Ikke synkronisert ennå';
	@override String get joinCodeWaiting => 'Koden kommer når denne enheten har synkronisert.';
	@override String get newJoinCode => 'Ny kode';
	@override String get copyJoinCode => 'Kopier kode';
	@override String get copiedJoinCode => 'Invitasjonskode kopiert';
	@override String get sharingAutoAdmit => 'Godta alle nye forespørsler som “leser”';
	@override String get sharingAutoAdmitOn => 'Alle med invitasjonskoden legges til som “leser”, uten at du blir spurt';
	@override String get sharingAutoAdmitOff => 'Hvert medlem må godkjennes manuelt';
	@override String get shareFailed => 'Kunne ikke dele denne operasjonen';
	@override String get sharingRequests => 'Forespørsler';
	@override String get sharingMembers => 'Medlemmer';
	@override String get sharingRemoved => 'Fjernet';
	@override String sharingDevice({required Object id}) => 'Enhet #${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'Enhet #${id} - ${name}';
	@override String get sharingViewer => 'Leser';
	@override String get sharingLogger => 'Loggfører';
	@override String get sharingEditor => 'Redaktør';
	@override String get sharingManager => 'Administrator';
	@override String get sharingDecline => 'Avslå';
	@override String get sharingRemove => 'Fjern';
	@override String get sharingLetBackIn => 'Slipp inn igjen';
	@override String get sharingRefusedTitle => 'Medlem ikke endret';
	@override String get sharingRefusedText => 'En annen avgjørelse om dette medlemmet kom først.';
	@override String get archive => 'Arkiver';
	@override String get deleteOperation => 'Slett operasjon';
	@override String get undeleteOperation => 'Gjenopprett operasjon';
	@override String get alreadySelected => 'Allerede valgt';
	@override String get selected => 'Valgt';
	@override String pickPosition({required Object index, required Object count}) => '${index} av ${count}';
	@override String get previousPick => 'Forrige treff';
	@override String get nextPick => 'Neste treff';
	@override String get retiredReference => 'Utgått';
	@override String enableExtension({required Object name}) => 'Aktiver ${name}';
	@override String get enableExtensionHint => 'Denne utvidelsen samsvarer med søket ditt, men den er ikke aktivert';
	@override String get enableExtensionForRefHint => 'Denne utvidelsen håndterer en av referansene i denne operasjonen, men den er ikke aktivert';
	@override String extensionNotRunning({required Object name}) => '${name} kjører ikke';
	@override String get extensionNotRunningHint => 'Denne utvidelsen er deaktivert, åpne Utvidelsesinnstillinger for mer info';
	@override String installExtension({required Object name}) => 'Installer ${name}';
	@override String get installExtensionHint => 'Denne utvidelsen samsvarer med søket ditt, men den er ikke installert';
	@override String get onlyCatalogMatches => 'Ingen treff\nNoen utvidelser i katalogen kan ha resultater.\nInstaller dem under Aktivitetstyper nedenfor.';
	@override String get setupUnavailable => 'Kunne ikke laste oppsettet for denne aktiviteten — prøv igjen fra Administrer';
	@override String get controlsUnavailableTitle => 'Aktivitetskontroller utilgjengelige';
	@override String get controlsUnavailableReason => 'Referansene dine er trygge, men de kan ikke redigeres akkurat nå.';
	@override String get controlsUnavailableRetry => 'Prøv igjen';
	@override String get onlyDisabledMatches => 'Ingen treff\nNoen tilgjengelige utvidelser kan ha resultater.\nAktiver dem under Aktivitetstyper nedenfor.';
	@override String get onlyNotRunningMatches => 'Ingen treff\nNoen utvidelser som kan ha resultater, kjører ikke.\nSe Aktivitetstyper nedenfor.';
	@override String get mapToggle => 'Kart';
	@override String get searchToggle => 'Søk';
	@override String get addToOperation => 'Legg til i operasjonen';
	@override String get addToOperationShort => 'Legg til';
	@override String get mapEmptyState => 'Ingen resultater å vise på kartet';
	@override String get mapEmptyStateHint => 'Gå tilbake til listen, eller søk etter noe annet';
	@override String get integrations => 'Integrasjoner';
}

// Path: loggingControls
class _Translations$loggingControls$nb extends Translations$loggingControls$en {
	_Translations$loggingControls$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => 'Tid (UTC)';
	@override String get timeInvalid => 'Ikke et klokkeslett: skriv det som 0802 eller 08:02';
	@override String get dateInvalid => 'Ikke en dato: skriv den som 2026-12-12 eller 20261212';
	@override String get date => 'Dato';
	@override String get now => 'Nå';
	@override String get manualTimeSettings => 'Manuell tid';
	@override String get manualTimeIncrement => 'Økning per QSO';
	@override String get manualTimeIncrementNone => 'Ingen';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} minutt',
		other: '${count} minutter',
	);
	@override String get frequency => 'Frekvens';
	@override String get mode => 'Modus';
	@override String get theirCall => 'Deres kallesignal';
	@override String get noteField => 'Notat';
	@override String get todoField => 'Gjøremål';
	@override String get sent => 'Sendt';
	@override String get rcvd => 'Mottatt';
	@override String get more => 'Mer';
	@override String get revert => 'Tilbakestill';
	@override String get undoDelete => 'Angre sletting';
	@override String get restore => 'Gjenopprett';
	@override String get wipe => 'Tøm';
	@override String get undo => 'Angre';
	@override String get pendingDeleteTapWarning => 'Trykk på søppelbøtten én gang til for å slette denne QSOen';
	@override String get pendingDeleteClickWarning => 'Klikk på søppelbøtten én gang til for å slette denne QSOen';
	@override String get deletedQsoWarning => 'Slettet QSO';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'Trykk på søppelbøtten én gang til for å slette ${kind}';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'Klikk på søppelbøtten én gang til for å slette ${kind}';
	@override String deletedEventWarning({required Object kind}) => 'Slettet ${kind}';
	@override String get timeControl => 'Tid';
	@override String get radioControl => 'Radio';
	@override String get powerControl => 'Effekt';
	@override String get notesControl => 'Notater';
	@override String get operatorControl => 'Operatør';
	@override String get operatorField => 'Operatør';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} kallesignal',
		other: '${count} kallesignaler',
	);
	@override String get editStationCalls => 'Rediger liste';
	@override String get stationCallsTitle => 'Stasjonskallesignaler';
	@override String get stationCallsHint => 'Kallesignaler som legges til her, gjelder fra og med neste kontakt. Et kallesignal som fjernes her, beholder kontaktene som allerede er logget under det.';
	@override String get stationCallsAdd => 'Legg til et kallesignal';
	@override String get stationCallsAddButton => 'Legg til';
	@override String stationCallsRemove({required Object call}) => 'Fjern ${call}';
	@override String stationSaveFailed({required Object error}) => 'Kunne ikke endre operatør eller stasjonskallesignaler: ${error}';
	@override String get power => 'Effekt';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'Loggingskontroller';
	@override String get spottingControl => 'Spotting';
	@override String get spottingSelfControl => 'Selvspotting';
	@override String spotSelfAt({required Object freq}) => 'Spot deg selv ved ${freq}';
	@override String spotOtherAt({required Object call, required Object freq}) => 'Spot ${call} ved ${freq}';
	@override String spotTooLate({required Object call}) => 'For sent å spotte ${call}';
	@override String get spotNoFreq => 'Angi frekvens først';
	@override String get selfSpotDisabled => 'Selvspotting deaktivert';
	@override String get spotComment => 'Kommentar';
	@override String get spottingAutoControl => 'Automatisk omspotting';
	@override String spotAutoEvery({required Object minutes}) => 'Omspotting hvert ${minutes} min';
	@override String spotAutoNext({required Object time}) => 'Auto om ${time}. Stoppe?';
	@override String spotAutoInMinutes({required Object minutes}) => 'Auto om ${minutes}m';
	@override String spotAutoInSeconds({required Object seconds}) => 'Auto om ${seconds}s';
	@override String spotAutoInCount({required Object seconds}) => 'Auto om ${seconds}';
	@override String get spotAutoNotStarted => 'Automatisk omspotting ikke startet: spoten gikk ikke gjennom';
	@override String get spotAutoMoved => 'Automatisk omspotting ikke startet: frekvensen endret seg under spottingen';
	@override String get spotAutoStopped => 'Automatisk omspotting stoppet';
	@override String get spotAutoLeftFreq => 'Automatisk omspotting stoppet: frekvensen endret seg';
	@override String get spotAutoNoFreq => 'Automatisk omspotting stoppet: radioen rapporterer ingen frekvens';
	@override String get spotBusy => 'En annen spot sendes fortsatt';
	@override String get bandOrFreqRequired => 'Angi frekvens eller bånd før du logger';
	@override String get modeRequired => 'Velg modus før du logger';
	@override String get localSpotNeedsFrequency => 'En lokal spot trenger en frekvens';
	@override String get localSpotNeedsLiveTime => 'Lokale spots lages bare i sanntid';
	@override String get localSpotsOff => 'Lokale spots er slått av i Innstillinger › Spotting';
	@override String incompleteExchange({required Object fields}) => 'Fyll ut ${fields}, eller sett et ? der du ikke oppfattet noe';
	@override String incompleteExchangeShift({required Object fields}) => 'Fyll ut ${fields}, eller sett et ? der du ikke oppfattet noe. Shift+Enter logger den som den er';
	@override String get missingBand => 'Ingen bånd';
	@override String get missingMode => 'Ingen modus';
	@override String saveFailed({required Object error}) => 'Kunne ikke lagre: ${error}';
	@override String deleteFailed({required Object error}) => 'Kunne ikke slette: ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call} ikke logget. ${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call} ikke logget';
	@override String get slideNoCall => 'Spot ikke logget: den mangler kallesignal';
	@override String get slideEditOpen => 'En kontakt er åpen for redigering';
	@override String get slideEntryInProgress => 'Loggingspanelet har en påbegynt oppføring';
	@override late final _Translations$loggingControls$info$nb info = _Translations$loggingControls$info$nb._(_root);
}

// Path: formChrome
class _Translations$formChrome$nb extends Translations$formChrome$en {
	_Translations$formChrome$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get untitled => '(uten tittel)';
	@override String get showMore => 'Vis mer';
	@override String get showAll => 'Vis alle';
	@override String get showFewer => 'Vis færre';
	@override String get defaults => 'Standardinnstillinger';
	@override String get search => 'Søk';
	@override String get clear => 'Tøm';
	@override String get openPage => 'Åpne side';
	@override String get connected => 'Tilkoblet';
	@override String get notConnected => 'Ikke tilkoblet';
	@override String get manage => 'Administrer';
	@override String get connect => 'Koble';
	@override String get formTitle => 'Skjema';
	@override String addItem({required Object label}) => 'Legg til ${label}';
	@override String editItem({required Object label}) => 'Rediger ${label}';
	@override String multiselectStatus({required Object shown, required Object total, required Object selected}) => 'Viser ${shown} av ${total} (${selected} valgt)';
	@override String validationError({required Object error}) => 'Valideringsfeil: ${error}';
	@override String transformationError({required Object error}) => 'Transformasjonsfeil: ${error}';
	@override String get notANumber => 'Ikke et tall';
	@override String actionError({required Object error}) => 'Feil: ${error}';
	@override String get removeItem => 'Slett';
	@override String deleteItemTitle({required Object name}) => 'Slette ${name}?';
	@override String get storageUnavailable => 'Innloggingsdetaljer utilgjengelige';
	@override String get notSaved => 'Ikke lagret: denne endringen kunne ikke lagres';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$nb extends Translations$qsoEditForm$en {
	_Translations$qsoEditForm$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rediger QSO';
	@override String get operatorCall => 'Operatør';
	@override String get position => 'Operatørplass';
	@override String get ourGrid => 'Vårt grid';
	@override String get theirName => 'Navn';
	@override String get theirGrid => 'Grid';
	@override String get theirState => 'Stat';
	@override String get band => 'Bånd';
	@override String get notes => 'Notater';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => 'Deres info';
	@override String get sectionOur => 'Vår info';
	@override String get sectionNotes => 'Notater';
	@override String get theirCity => 'By';
	@override String get theirCounty => 'Kommune';
	@override String get theirEntity => 'Enhet';
	@override String get theirCqZone => 'CQ-sone';
	@override String get theirItuZone => 'ITU-sone';
	@override String get theirArrlSection => 'ARRL-seksjon';
	@override String get theirLat => 'Breddegrad';
	@override String get theirLon => 'Lengdegrad';
	@override String get theirPower => 'Deres effekt';
}

// Path: qsoList
class _Translations$qsoList$nb extends Translations$qsoList$en {
	_Translations$qsoList$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Ingen QSOer ennå — kjør noen!';
	@override String get bandOrModeWarning => 'Vennligst sjekk at bånd og modus er riktige';
	@override String get today => 'I dag';
	@override String get yesterday => 'I går';
	@override String get tomorrow => 'I morgen';
	@override late final _Translations$qsoList$find$nb find = _Translations$qsoList$find$nb._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$nb extends Translations$loggingPanel$en {
	_Translations$loggingPanel$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get stats => 'Operasjonsstatistikk';
	@override String get scoring => 'Poengberegning';
	@override String get duplicates => 'Duplikater';
}

// Path: fyi
class _Translations$fyi$nb extends Translations$fyi$en {
	_Translations$fyi$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'Høy SWR ${swr}';
	@override String swrWarning({required Object swr}) => 'SWR ${swr}';
	@override String respotIn({required Object seconds}) => 'Omspotting om ${seconds} s';
	@override String spottedBy({required Object spotter}) => 'Spottet av ${spotter}';
	@override String spottedByOn({required Object spotter, required Object freq}) => 'Spottet av ${spotter} på ${freq}';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$nb extends Translations$callInfo$en {
	_Translations$callInfo$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => 'Vis bilde';
	@override String loadPhotoFrom({required Object host}) => 'Last inn bilde fra ${host}';
	@override String get imageUnavailable => 'Bilde utilgjengelig';
	@override String get photo => 'Bilde';
	@override String get notes => 'Notater';
	@override String distanceTo({required Object distance}) => '${distance} til';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) til';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) til';
	@override String distanceAway({required Object distance}) => '${distance} unna';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) unna';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) unna';
	@override String get awayPortable => 'Portabel';
	@override String get awayMobile => 'Mobil';
	@override String get awayMaritimeMobile => 'Maritim mobil';
	@override String get awayAeronauticalMobile => 'Aeronautisk mobil';
	@override String get awayParachuteMobile => 'Fallskjermmobil';
	@override String withAway({required Object place, required Object away}) => '${place} (${away})';
	@override String get thisOpCountOne => '1 QSO i denne operasjonen';
	@override String thisOpCountOther({required Object count}) => '${count} QSOer i denne operasjonen';
	@override String get otherOpsCountOne => '1 QSO i andre operasjoner';
	@override String otherOpsCountOther({required Object count}) => '${count} QSOer i andre operasjoner';
	@override String andMore({required Object count}) => '… og ${count} flere';
	@override String withCall({required Object call}) => 'med ${call}';
	@override String fromOperation({required Object where}) => 'fra ${where}';
	@override late final _Translations$callInfo$history$nb history = _Translations$callInfo$history$nb._(_root);
}

// Path: settings
class _Translations$settings$nb extends Translations$settings$en {
	_Translations$settings$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Innstillinger';
	@override String get language => 'Språk';
	@override String languageSystem({required Object language}) => 'Følg systeminnstillingene (${language})';
	@override late final _Translations$settings$theme$nb theme = _Translations$settings$theme$nb._(_root);
	@override late final _Translations$settings$themeDescription$nb themeDescription = _Translations$settings$themeDescription$nb._(_root);
	@override String get fontScale => 'Skriftstørrelse';
	@override late final _Translations$settings$fontScaleOpts$nb fontScaleOpts = _Translations$settings$fontScaleOpts$nb._(_root);
	@override late final _Translations$settings$keepDeviceAwake$nb keepDeviceAwake = _Translations$settings$keepDeviceAwake$nb._(_root);
	@override String get layoutDensity => 'Tetthet i oppsettet';
	@override late final _Translations$settings$layoutDensityOpts$nb layoutDensityOpts = _Translations$settings$layoutDensityOpts$nb._(_root);
	@override String layoutDensityClamped({required Object effective}) => 'vinduet er for lavt, bruker ${effective}';
	@override String get layoutDensityAtLimit => 'så langt det går';
	@override String get distanceUnits => 'Avstandsenheter';
	@override late final _Translations$settings$distanceUnitsOpts$nb distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$nb._(_root);
	@override String get userInterface => 'Brukergrensesnitt';
	@override late final _Translations$settings$logging$nb logging = _Translations$settings$logging$nb._(_root);
	@override late final _Translations$settings$catServer$nb catServer = _Translations$settings$catServer$nb._(_root);
	@override late final _Translations$settings$cluster$nb cluster = _Translations$settings$cluster$nb._(_root);
	@override late final _Translations$settings$spotting$nb spotting = _Translations$settings$spotting$nb._(_root);
	@override late final _Translations$settings$radio$nb radio = _Translations$settings$radio$nb._(_root);
	@override late final _Translations$settings$help$nb help = _Translations$settings$help$nb._(_root);
	@override late final _Translations$settings$exports$nb exports = _Translations$settings$exports$nb._(_root);
	@override late final _Translations$settings$assistants$nb assistants = _Translations$settings$assistants$nb._(_root);
	@override late final _Translations$settings$agentLink$nb agentLink = _Translations$settings$agentLink$nb._(_root);
	@override late final _Translations$settings$extensionSections$nb extensionSections = _Translations$settings$extensionSections$nb._(_root);
	@override late final _Translations$settings$map$nb map = _Translations$settings$map$nb._(_root);
	@override late final _Translations$settings$integrations$nb integrations = _Translations$settings$integrations$nb._(_root);
	@override late final _Translations$settings$linkSenders$nb linkSenders = _Translations$settings$linkSenders$nb._(_root);
	@override late final _Translations$settings$privacy$nb privacy = _Translations$settings$privacy$nb._(_root);
	@override String get operatorCall => 'Operatørkallesignal';
	@override late final _Translations$settings$sync$nb sync = _Translations$settings$sync$nb._(_root);
	@override late final _Translations$settings$peers$nb peers = _Translations$settings$peers$nb._(_root);
	@override String get developerMode => 'Utviklermodus';
	@override late final _Translations$settings$supporter$nb supporter = _Translations$settings$supporter$nb._(_root);
	@override late final _Translations$settings$syncPanel$nb syncPanel = _Translations$settings$syncPanel$nb._(_root);
	@override late final _Translations$settings$accounts$nb accounts = _Translations$settings$accounts$nb._(_root);
	@override late final _Translations$settings$station$nb station = _Translations$settings$station$nb._(_root);
	@override late final _Translations$settings$offlineData$nb offlineData = _Translations$settings$offlineData$nb._(_root);
	@override late final _Translations$settings$profiles$nb profiles = _Translations$settings$profiles$nb._(_root);
	@override late final _Translations$settings$search$nb search = _Translations$settings$search$nb._(_root);
	@override late final _Translations$settings$developer$nb developer = _Translations$settings$developer$nb._(_root);
	@override late final _Translations$settings$about$nb about = _Translations$settings$about$nb._(_root);
	@override late final _Translations$settings$credits$nb credits = _Translations$settings$credits$nb._(_root);
	@override late final _Translations$settings$panels$nb panels = _Translations$settings$panels$nb._(_root);
	@override String get showMoreSettings => 'Vis flere innstillinger';
	@override String get gridPrecision => 'Gridpresisjon';
	@override late final _Translations$settings$gridPrecisionOpts$nb gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$nb._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$nb gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$nb._(_root);
	@override late final _Translations$settings$systemLists$nb systemLists = _Translations$settings$systemLists$nb._(_root);
}

// Path: commands
class _Translations$commands$nb extends Translations$commands$en {
	_Translations$commands$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => 'Aktiver synkronisering i Innstillinger først.';
	@override String get fullResyncStarted => 'Full ny synkronisering startet — lokale data ble sikkerhetskopiert først.';
	@override String noDataFilesMatched({required Object target}) => 'Ingen datafiler samsvarte med "${target}".';
	@override String reloadFailed({required Object error}) => 'Kunne ikke laste inn på nytt: ${error}';
	@override String get reloadingAll => 'Laster inn alle datafiler på nytt…';
	@override String reloadingTarget({required Object target}) => 'Laster inn ${target}-datafiler på nytt…';
	@override String get updatingAllDataFiles => 'Sjekker etter oppdateringer for alle datafiler…';
	@override String updatingDataFiles({required Object names}) => 'Sjekker etter oppdateringer for ${names}…';
	@override String updateDataFilesFailed({required Object error}) => 'Oppdatering mislyktes: ${error}';
	@override String get appUpdatesNotChecked => 'Denne builden sjekker ikke etter oppdateringer';
	@override String get appUpToDate => 'Appen er oppdatert';
	@override String get appUpdateCheckFailed => 'Kunne ikke sjekke etter appoppdateringer';
	@override String get appUpdateNotOpened => 'En oppdatering er tilgjengelig, men butikksiden ble ikke åpnet';
	@override String get noCatalogExtensions => 'Ingen utvidelser installert fra katalogen';
	@override String get extensionCheckFailed => 'Kunne ikke nå utvidelseskatalogen';
	@override String get extensionCheckUnderWay => 'Sjekker allerede utvidelseskatalogen — prøv igjen om litt';
	@override String get extensionsUpToDate => 'Utvidelsene er oppdatert';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'En installert utvidelse er erstattet — se varselet for den',
		other: '${count} installerte utvidelser er erstattet — se varslene for dem',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} utvidelsesoppdatering funnet',
		other: '${count} utvidelsesoppdateringer funnet',
	);
	@override String unknownExperiment({required Object token}) => 'Ukjent eksperiment "${token}"';
	@override String experimentEnabled({required Object name}) => '${name} aktivert';
	@override String experimentDisabled({required Object name}) => '${name} deaktivert';
	@override String get sentryTestSent => 'Testfeilrapport sendt til Sentry';
	@override String get idleMetricsEnabled => 'Tomgangsmålinger aktivert i statuslinjen';
	@override String get idleMetricsDisabled => 'Tomgangsmålinger deaktivert';
	@override String get sentryTestLocalOnly => 'Sentry er deaktivert i denne builden — testfeilen ble bare logget lokalt';
	@override String get noOperationOpen => 'Den kommandoen krever en åpen operasjon';
	@override String get notInChasing => 'Jakt logger utenfor enhver operasjon, så den kommandoen har ingenting å endre';
	@override String get operatorNotInChasing => 'Jakt logger utenfor enhver operasjon: angi operatøren i Jaktstasjon';
	@override String unknownSegmentKind({required Object kind}) => 'Vet ikke hvordan en \'${kind}\' skal markeres';
	@override String goUnavailable({required Object place}) => '${place} er ikke slått på i denne appen';
	@override String goUnknown({required Object to}) => 'Vet ikke hvordan man går til \'${to}\'';
	@override String get goBlocked => 'Lukk den åpne dialogen først';
	@override String get operationAlreadyStarted => 'Denne operasjonen har allerede en startmarkør';
	@override String get couldNotOpenLocation => 'Pausen ble lagt til, men plasseringsskjermen kunne ikke åpnes';
	@override String get noTestOperations => 'Ingen testoperasjoner å fjerne';
	@override String get purgeTestsUnavailable => 'PURGETESTS må vise en bekreftelsesdialog, som ikke er tilgjengelig her';
	@override String get syncAllUnavailable => 'SYNCALL må vise en bekreftelsesdialog, som ikke er tilgjengelig her';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Fjernet ${count} testoperasjon',
		other: 'Fjernet ${count} testoperasjoner',
	);
	@override String purgeTestsSomeFailed({required Object purged, required Object total}) => 'Fjernet ${purged} av ${total} testoperasjoner — resten mislyktes; prøv PURGETESTS igjen';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Fjernet ${count} testkontakt uten operasjon',
		other: 'Fjernet ${count} testkontakter uten operasjon',
	);
	@override String get purgeTestsContactsFailed => 'Fjernet testoperasjonene, men testkontaktene uten operasjon mislyktes; prøv PURGETESTS igjen';
	@override String get purgeTestsNothingToDo => 'Ingenting ble fjernet';
	@override String receivedPurgesSomeFailed({required Object removed, required Object total}) => 'Fjernet ${removed} av ${total} testoperasjoner — resten mislyktes; prøv Gå gjennom igjen';
	@override String get receivedPurgesFailed => 'Kunne ikke fjerne disse testoperasjonene — prøv Gå gjennom igjen';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} testoperasjon ble fjernet på en annen enhet',
		other: '${count} testoperasjoner ble fjernet på en annen enhet',
	);
	@override String get receivedPurgesReview => 'Gå gjennom';
	@override String get settingOn => 'På';
	@override String get settingOff => 'Av';
	@override String get settingEmpty => '(tom)';
	@override String get settingSecretSet => '(angitt)';
	@override String get settingSecretUnset => '(ikke angitt)';
	@override String settingSelectedCount({required Object count}) => '${count} valgt';
	@override String get settingExpectsOnOff => 'on eller off';
	@override String settingExpectsOneOf({required Object choices}) => 'en av: ${choices}';
	@override String get settingExpectsNumber => 'et tall';
	@override String settingVanished({required Object label}) => '“${label}” er ikke lenger tilgjengelig';
	@override String get noCwKeyer => 'Ingen tilkoblet radio kan nøkle CW';
	@override String get noKeyer => 'Ingen tilkoblet radio kan nøkle CW eller spille av taleminner';
	@override String get keyerNeedsOperation => 'Åpne en operasjon for å bruke CW-keyeren';
	@override String get esmExperimentOff => 'Enter sender meldinger er av — slå det på med EXP ESM';
	@override String cwSending({required Object text}) => 'Sender CW: ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'CW-melding F${n}: ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'CW-melding F${n} ble ikke sendt: utvidelsene er ikke klare';
	@override String voiceMessageError({required Object n, required Object error}) => 'Talemelding M${n}: ${error}';
	@override String get voiceMessageNotRendered => 'utvidelsene er ikke klare';
	@override String so2rRadioCannotKey({required Object radio}) => 'Ingenting sendt: Radio ${radio} kan ikke nøkle det';
	@override String opStyleUnknown({required Object opStyle}) => 'Ikke en kjørestil: ${opStyle}';
	@override String get opStyleTrackingOff => 'Run/S&P-sporing er av — slå den på i Innstillinger › Logging';
	@override String get opStyleNeedsOperation => 'Åpne en operasjon for å angi Run eller S&P';
	@override String get so2rNoRadioB => 'Ingenting sendt: velg en Radio B i Stasjonsoppsett for å nøkle fra dette settet';
	@override String get swapExperimentOff => 'SO2R er av — slå det på med EXP SO2R';
	@override String get swapNeedsOperation => 'Åpne en operasjon for å bytte om radioene';
	@override String get swapNoRadioB => 'Ingenting byttet: velg en Radio B i Stasjonsoppsett';
	@override String get swapEditing => 'Ingenting byttet: gjør ferdig redigeringen av kontakten først';
	@override String swapOnAir({required Object radio}) => 'Ingenting byttet: Radio ${radio} er på lufta';
	@override String swapKeyerBusy({required Object radio}) => 'Ingenting byttet: Radio ${radio} har meldinger som sendes eller venter';
	@override String get swapLocked => 'Ingenting byttet: denne operasjonen kan ikke ta imot endringer akkurat nå';
	@override String get swapDone => 'Radio A og B byttet om';
	@override String swapNotConnected({required Object radio}) => 'Byttet om, men Radio ${radio} er ikke tilkoblet og flyttet seg ikke';
	@override String get swapNoneConnected => 'Byttet om, men ingen av radioene er tilkoblet, så ingen av dem flyttet seg';
	@override String get swapSplitDone => 'A og B byttet om';
	@override String get swapSplitOnAir => 'Ingenting byttet: radioen er på lufta';
	@override String get swapNothing => 'Ingenting å bytte: split er av';
	@override String settingNotStored({required Object label}) => '“${label}” godtok ikke den verdien';
}

// Path: commandDialog
class _Translations$commandDialog$nb extends Translations$commandDialog$en {
	_Translations$commandDialog$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Søk etter kallesignaler eller skriv en kommando';
	@override String noResults({required Object text}) => 'Ingen treff på “${text}”';
	@override String get sectionCommands => 'Kommandoer';
	@override String get sectionGoTo => 'Gå til';
	@override String get sectionOperations => 'Operasjoner';
	@override String get goHome => 'Hjem';
	@override String get goSettings => 'Innstillinger';
	@override String get goNewOperation => 'Ny operasjon';
	@override String get sectionSuggestions => 'Prøv';
	@override String get lookingUp => 'Slår opp kallesignal…';
	@override String get blockedByPane => 'Kan ikke bruke kommandoer mens et panel eller en dialog er åpen';
}

// Path: sets
class _Translations$sets$nb extends Translations$sets$en {
	_Translations$sets$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Ny mappe';
	@override String get deleteFolder => 'Slett mappe';
	@override String deleteFolderConfirm({required Object name}) => 'Slette mappen ${name}? Innholdet flyttes opp ett nivå.';
	@override String get rename => 'Gi nytt navn';
	@override String get duplicate => 'Dupliser';
	@override String duplicateName({required Object name}) => '${name} kopi';
	@override String duplicateFailed({required Object name, required Object error}) => 'Kunne ikke duplisere ${name}: ${error}';
	@override String get moveTo => 'Flytt til…';
	@override String moveTitle({required Object name}) => 'Flytt ${name} til';
	@override String get topLevel => 'Øverste nivå';
	@override String get export => 'Eksporter…';
	@override String get import => 'Importer…';
	@override String get delete => 'Slett…';
	@override String get deleteSet => 'Slett sett';
	@override String deleteConfirm({required Object name}) => 'Slette ${name}? Dette kan ikke angres.';
	@override String deleteFailed({required Object name, required Object error}) => 'Kunne ikke slette ${name}: ${error}';
	@override String get inUse => 'I bruk';
	@override String actions({required Object name}) => 'Handlinger for ${name}';
	@override String get empty => 'Tom mappe';
	@override String exported({required Object location}) => 'Lagret i ${location}';
	@override String exportedNamed({required Object names}) => 'Lagret ${names}';
	@override String exportFailed({required Object error}) => 'Kunne ikke eksportere: ${error}';
	@override String importPickerFailed({required Object error}) => 'Kunne ikke åpne filen: ${error}';
	@override String importFailed({required Object filename, required Object error}) => 'Kunne ikke importere ${filename}: ${error}';
	@override String imported({required Object name}) => '${name} importert';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} er ikke et sett denne appen kan lese: ${problem}';
	@override String get problemUnreadable => 'den er ikke en settfil';
	@override String get problemWrongKind => 'den inneholder en annen type sett';
	@override String get problemNewerVersion => 'den ble skrevet av en nyere versjon av appen';
	@override String get problemMalformed => 'deler av den er skadet';
	@override String get extensionsFolder => 'Utvidelser';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name} kommer fra utvidelsen ${extension}.\nFor å gjøre endringer dupliserer du det i ${manage} og bruker kopien.';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${name} importert, med ${n} problem',
		other: '${name} importert, med ${n} problemer',
	);
	@override String get problems => 'Problemer…';
	@override String problemsTitle({required Object name}) => 'Problemer i ${name}';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} problem',
		other: '${n} problemer',
	);
}

// Path: themes
class _Translations$themes$nb extends Translations$themes$en {
	_Translations$themes$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get label => 'Fargetema';
	@override String get title => 'Temaer';
	@override String get manage => 'Administrer temaer…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'Mitt tema';
	@override String get fileLabel => 'Ham2K-tema';
	@override String get fileStem => 'Tema';
	@override String get missing => 'Dette temaet finnes ikke på denne enheten';
	@override late final _Translations$themes$modeFixed$nb modeFixed = _Translations$themes$modeFixed$nb._(_root);
	@override String get replaceTitle => 'Erstatt tema';
	@override String replaceText({required Object name}) => 'Du har allerede ${name}. Erstatte det med denne filen, eller beholde begge?';
	@override String get replace => 'Erstatt';
	@override String get keepBoth => 'Behold begge';
	@override String get allLayouts => 'Fargetema for alle oppsett';
	@override String get overrideOption => 'Overstyr…';
	@override String get overrideEdit => 'Rediger overstyring…';
	@override String overrideTitle({required Object name}) => 'Temaoverstyring for ${name}';
	@override String get overrideColors => 'Farger';
	@override String get overrideColorsHelp => 'Angi farger og juster dem slik en temafil gjør, oppå temaet og modusen som er valgt ovenfor.';
	@override String get overrideUnreadable => 'Denne teksten kan ikke leses som en overstyring.';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$nb extends Translations$keyboardShortcuts$en {
	_Translations$keyboardShortcuts$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tastatursnarveier';
	@override String get description => 'Tilpass tastetilordninger';
	@override String get search => 'Søk i kommandoer og taster';
	@override late final _Translations$keyboardShortcuts$sets$nb sets = _Translations$keyboardShortcuts$sets$nb._(_root);
	@override String get resetAll => 'Nullstill alle';
	@override String get resetAllTitle => 'Nullstille alle snarveier?';
	@override String get resetAllBody => 'Alle kommandoer går tilbake til standardtastene sine, og tastene som er knyttet til skrevne kommandoer, fjernes.';
	@override String get resetAllKeepsMidi => 'Kommandoene beholder MIDI-kontrollene som er knyttet til dem.';
	@override String get reset => 'Nullstill';
	@override String get noKey => 'Ingen tast';
	@override String get changed => 'Endret';
	@override String conflict({required Object keys, required Object commands}) => '${keys} er også knyttet til ${commands}';
	@override String get groupApp => 'App';
	@override String get groupKeying => 'Nøkling';
	@override String get groupStation => 'Stasjon';
	@override String get groupLogging => 'Logging';
	@override String get groupCommands => 'Kommandoer';
	@override String get groupFixed => 'Faste taster';
	@override String get contextApp => 'Overalt';
	@override String get contextLogView => 'Visningene Operasjon, Jakt og Logger';
	@override String get contextOperation => 'Operasjonsvisningen, ved nøkling av en CAT-radio';
	@override String get contextLogging => 'I loggingspanelet';
	@override String get contextStation => 'Visningene Operasjon og Jakt';
	@override String get addCommand => 'Legg til en kommando…';
	@override String unknownCommand({required Object command}) => 'Ukjent kommando: ${command}';
	@override late final _Translations$keyboardShortcuts$command$nb command = _Translations$keyboardShortcuts$command$nb._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$nb fixed = _Translations$keyboardShortcuts$fixed$nb._(_root);
	@override late final _Translations$keyboardShortcuts$editor$nb editor = _Translations$keyboardShortcuts$editor$nb._(_root);
	@override late final _Translations$keyboardShortcuts$file$nb file = _Translations$keyboardShortcuts$file$nb._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$nb modifier = _Translations$keyboardShortcuts$modifier$nb._(_root);
	@override late final _Translations$keyboardShortcuts$platform$nb platform = _Translations$keyboardShortcuts$platform$nb._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$nb extends Translations$expiredBuild$en {
	_Translations$expiredBuild$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Denne builden er utløpt';
	@override String get body => 'Vennligst gå til ham2k.com og hent en nyere versjon.';
	@override String get visit => 'Gå til ham2k.com';
	@override String get dismiss => 'Fortsett likevel';
}

// Path: staleness
class _Translations$staleness$nb extends Translations$staleness$en {
	_Translations$staleness$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => 'En viktig oppdatering venter';
	@override String get codePushFloorBody => 'Denne versjonen har en rettelse du ikke har ennå.';
	@override String get restartToApply => 'Start appen på nytt for å ta den i bruk.';
	@override String get quitAndReopen => 'Avslutt appen og åpne den igjen for å ta den i bruk.';
	@override String get reopenToApply => 'Lukk appen og åpne den igjen for å ta den i bruk.';
	@override String get ignoreForNow => 'Ignorer inntil videre';
}

// Path: spotting
class _Translations$spotting$nb extends Translations$spotting$en {
	_Translations$spotting$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'Ingen logget QSO å spotte ennå.';
	@override String get setFrequencyFirst => 'Angi en frekvens først.';
	@override String get nothingToSpot => 'Ingenting å spotte — ingen utvidelse tilbyr spotting her.';
	@override String noSuchSource({required Object source, required Object sources}) => 'Ingen spot-kilde passer med "${source}" — installert: ${sources}.';
	@override String sourceNotOffered({required Object source, required Object sources}) => '"${source}" spotter ikke her — tilgjengelig: ${sources}.';
	@override String selfSpotTo({required Object sources}) => 'Spotte deg selv på ${sources}?';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => 'Spotte deg selv på ${sources} med "${comment}"?';
	@override String selfSpottingTo({required Object sources}) => 'Spotter deg selv på ${sources}…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => 'Spotter deg selv på ${sources}: ${comment}';
	@override String spotLastTo({required Object sources}) => 'Spotte den sist loggede QSOen på ${sources}?';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => 'Spotte den sist loggede QSOen på ${sources} med "${comment}"?';
	@override String spottingLastTo({required Object sources}) => 'Spotter siste QSO på ${sources}…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => 'Spotter siste QSO på ${sources}: ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => 'Spotte ${call} på ${sources}?';
	@override String spotCallToWithComment({required Object call, required Object sources, required Object comment}) => 'Spotte ${call} på ${sources} med "${comment}"?';
	@override String spottingCallTo({required Object call, required Object sources}) => 'Spotter ${call} på ${sources}…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => 'Spotter ${call} på ${sources}: ${comment}';
	@override String get incompleteCall => 'Kan ikke spotte et ufullstendig kallesignal — fullfør kallesignalet først.';
	@override String notACall({required Object call}) => 'Kan ikke spotte ${call} — det er ikke et kallesignal.';
	@override String get needsLiveTime => 'Spots lages bare i sanntid.';
	@override String spotFailed({required Object source, required Object message}) => '${source} mislyktes: ${message}';
	@override String get unknownError => 'ukjent feil';
	@override String get notSent => 'Spot ikke sendt.';
	@override String get allSkipped => 'Spot ikke sendt: alle spot-kildene hoppet over den.';
	@override String get notRefreshedOffline => 'Ingen tilkobling — spots ble ikke oppdatert';
	@override String get noDestination => 'Spot ikke sendt: ingen destinasjon tar imot den — se Destinasjoner i innstillingene for Spotting.';
	@override String get noAutoDestination => 'Ingen destinasjon tar imot automatiske omspottinger — se Destinasjoner i innstillingene for Spotting.';
}

// Path: dataFiles
class _Translations$dataFiles$nb extends Translations$dataFiles$en {
	_Translations$dataFiles$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'Laster ned…';
	@override String get upToDate => 'Allerede oppdatert';
	@override String downloadFailedTitle({required Object name}) => 'Kunne ikke laste ned ${name}';
	@override String get downloadFailedWebHint => 'Dette kan være et nettverksproblem, eller verten for denne lenken støtter kanskje ikke direkte nedlasting fra en nettleser. Prøv skrivebords- eller mobilappen, eller et annet lagringssted.';
	@override String get downloadTimedOut => 'Serveren brukte for lang tid på å svare. Prøv igjen senere.';
	@override String downloadServerError({required Object host, required Object status}) => '${host} svarte med en feil (HTTP ${status}). Prøv igjen senere.';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host} kunne ikke levere denne filen (HTTP ${status}). Sjekk at adressen fortsatt er riktig.';
	@override String downloadRefused({required Object host}) => '${host} er ikke en adresse denne utvidelsen har lov til å laste ned fra.';
	@override String downloadNotADatabase({required Object host}) => '${host} svarte med noe annet enn filen — ofte innloggingssiden til et Wi-Fi-nettverk. Prøv igjen når du er på nett.';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'N1MM har ingen Call History-fil for ${stem}.';
	@override String n1mmHistoryUnavailable({required Object stem}) => 'Nedlastingen av N1MMs Call History-fil for ${stem} virket ikke. Prøv igjen senere.';
	@override String processingFailedTitle({required Object name}) => 'Kunne ikke behandle ${name}';
	@override String importTooSmall({required Object imported, required Object existing}) => 'Nedlastingen hadde bare ${imported} av de ${existing} postene på denne enheten, så de som manglet, ble beholdt. Oppdater den i Innstillinger › Offlinedata for å godta den likevel.';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} post importert for ${label}.',
		other: '${count} poster importert for ${label}.',
	);
	@override String importedData({required Object label}) => 'Data importert for ${label}.';
	@override String get cleanedUpTitle => 'Ryddet opp i utvidelsesdata';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Fjernet data for ${count} datafil fra utvidelser som ikke lenger er installert.',
		other: 'Fjernet data for ${count} datafiler fra utvidelser som ikke lenger er installert.',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} poster';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} post',
		other: '${count} poster',
	);
	@override String get definitionUnavailable => 'Kilden til filen leverte ingen definisjon — utvidelsen kan være midt i en omstart eller feil konfigurert. Prøv igjen om et øyeblikk.';
}

// Path: updates
class _Translations$updates$nb extends Translations$updates$en {
	_Translations$updates$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Oppdatering tilgjengelig';
	@override String newVersionAvailable({required Object version}) => 'En ny versjon (${version}) er tilgjengelig.';
	@override String get getIt => 'Hent den';
	@override String get ok => 'OK';
	@override String get updateReady => 'Oppdatering klar';
	@override String get restartToApply => 'En oppdatering er lastet ned. Start på nytt for å ta den i bruk.';
	@override String get appliesNextLaunch => 'En oppdatering er lastet ned. Den tas i bruk neste gang du åpner appen.';
	@override String get restartNow => 'Start på nytt nå';
	@override String get reloadToUpdate => 'En nyere versjon av denne siden er tilgjengelig. Last inn på nytt for å få den.';
	@override String get reloadNow => 'Last inn på nytt nå';
	@override String get checkForUpdates => 'Sjekk etter oppdateringer';
	@override String get checkingForUpdates => 'Sjekker etter oppdateringer…';
	@override String get upToDate => 'Oppdatert';
	@override String get checkFailed => 'Kunne ikke sjekke etter oppdateringer';
	@override String get automaticChecks => 'Sjekk automatisk';
	@override String get automaticChecksDescription => 'Sjekker etter nye versjoner i bakgrunnen, fra neste gang du starter appen';
}

// Path: extensionService
class _Translations$extensionService$nb extends Translations$extensionService$en {
	_Translations$extensionService$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => 'Kjøremiljøet for utvidelser er ikke klart.';
	@override String testFailed({required Object error}) => 'Testen mislyktes: ${error}';
	@override String connectedAs({required Object identity}) => 'Tilkoblet som ${identity}';
	@override String get invalidFieldConfiguration => 'Ugyldig feltkonfigurasjon';
	@override String get invalidValue => 'Ugyldig verdi';
	@override String validationError({required Object error}) => 'Valideringsfeil: ${error}';
	@override String actionFailed({required Object error}) => 'Handlingen mislyktes: ${error}';
	@override String get commandFailed => 'Kunne ikke kjøre kommandoen';
	@override String commandMayNotChangeSettings({required Object name}) => '${name} kan ikke endre innstillinger: den ba ikke om det ved installasjonen';
	@override String commandMayNotControlRadio({required Object name}) => '${name} kan ikke styre radioen: den ba ikke om det ved installasjonen';
	@override String commandDeveloperOnly({required Object name}) => '${name} kan ikke kjøre det: det er en av appens egne utviklerkommandoer';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name} satte ${setting} til ${value}';
	@override String switchedLayout({required Object name, required Object layout}) => '${name} byttet til oppsettet ${layout}';
	@override String addedLayout({required Object name, required Object layout}) => '${name} la til oppsettet ${layout}';
	@override String changedLayout({required Object name, required Object layout}) => '${name} endret oppsettet ${layout}';
	@override String removedLayout({required Object name, required Object layout}) => '${name} fjernet oppsettet ${layout}';
	@override String changedTheme({required Object name}) => '${name} endret fargene';
	@override String restoredTheme({required Object name}) => '${name} satte tilbake fargene dine';
	@override String settingChangeFailed({required Object name}) => '${name} kunne ikke endre en innstilling';
	@override String layoutChangeFailed({required Object name}) => '${name} kunne ikke endre oppsettene';
	@override String themeChangeFailed({required Object name}) => '${name} kunne ikke endre fargene';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => 'Rapporter kan ikke sendes akkurat nå';
	@override String get stashUnavailable => 'Ham2K File Stash kan ikke nås akkurat nå';
	@override String activitySearchSourcesFailed({required Object names}) => '${names} svarte ikke på aktivitetssøket, så noen resultater kan mangle.';
	@override String get activitySearchSomeSourcesFailed => 'Noen aktivitetsutvidelser svarte ikke på søket, så noen resultater kan mangle.';
	@override String timersSuspendedBudget({required Object name}) => '${name} brukte for mye tid i tidtakerne sine. De er stoppet til utvidelsene starter på nytt.';
	@override String timersSuspendedFailures({required Object name}) => 'Tidtakerne til ${name} feilet gang på gang. De er stoppet til utvidelsene starter på nytt.';
	@override String timersSuspendedInterrupted({required Object name}) => '${name} ble sittende fast i en tidtaker. Tidtakerne dens er stoppet til utvidelsene starter på nytt.';
}

// Path: gpsFollower
class _Translations$gpsFollower$nb extends Translations$gpsFollower$en {
	_Translations$gpsFollower$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'Live GPS-plassering er satt på pause';
	@override String get noPermission => 'Plasseringen til denne enheten kan ikke bestemmes. Tillat tilgang til plassering for å holde operasjonens plassering live.';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$nb extends Translations$operationLocationScreen$en {
	_Translations$operationLocationScreen$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Plassering';
	@override String get selectedLocation => 'Valgt plassering';
	@override String get gridSquare => 'Finn din maidenhead-rute';
	@override String get gridInvalid => 'Må ha 4, 6, 8 eller 10 tegn, som FN31pr';
	@override String get suggestedLocations => 'Foreslåtte plasseringer';
	@override String get deviceGps => 'Enhetens GPS';
	@override String peerGps({required Object device}) => 'GPS fra ${device}';
	@override String receiverGps({required Object receiver}) => 'GPS fra ${receiver}';
	@override String get liveGps => 'Live GPS-plassering';
	@override String liveGpsNow({required Object grid}) => '${grid} nå — oppdateres hvert 5. minutt';
	@override String get locating => 'Lokaliserer…';
	@override String get gpsUnavailable => 'Plassering utilgjengelig';
	@override String get permissionDenied => 'Plasseringstillatelse avslått';
	@override String get permissionBlocked => 'Plasseringstillatelse blokkert';
	@override String get moreDetails => 'Flere detaljer';
	@override String get stateOrProvince => 'Delstat eller provins (valgfritt)';
	@override String get controlsUnavailableTitle => 'Aktivitetskontroller utilgjengelige';
	@override String get controlsUnavailableReason => 'Disse referansene kan fortsatt brukes; aktivitetene deres kunne bare ikke nås.';
	@override String get controlsUnavailableRetry => 'Prøv igjen';
	@override String get county => 'Fylke (valgfritt)';
}

// Path: versionLabel
class _Translations$versionLabel$nb extends Translations$versionLabel$en {
	_Translations$versionLabel$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'Versjon ${version}';
	@override String patch({required Object patch}) => 'Oppdatering ${patch}';
	@override String build({required Object build}) => 'build ${build}';
}

// Path: notices
class _Translations$notices$nb extends Translations$notices$en {
	_Translations$notices$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'Ingen varsler ennå';
	@override String get webStorageInMemory => 'Denne nettleseren kunne ikke tilby varig lagring — loggen finnes bare i minnet og GÅR TAPT når denne fanen lukkes. Bruk en oppdatert Chrome, Firefox, Safari eller Edge.';
	@override String get webStorageUnreliable => 'Denne nettleseren bruker reservelagring som ikke er trygg med flere faner — hold bare én fane åpen, og la synkroniseringen være på.';
	@override String get logFromNewerBuildTitle => 'Denne loggen krever en nyere versjon';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'Loggen din ble skrevet av en nyere versjon av denne appen (lagringsversjon ${storage}; denne forstår ${understood}), så den kan ikke åpnes, og nye kontakter blir ikke lagret. Installer den nyere versjonen igjen — eller, hvis du mente å kjøre denne builden, pek den mot en annen datamappe. Loggen ligger i ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'Loggen din ble skrevet av en nyere versjon av denne appen (lagringsversjon ${storage}; denne forstår ${understood}), så den kan ikke åpnes, og nye kontakter blir ikke lagret. Åpne loggen med den nyere versjonen i stedet.';
	@override String get uncleanQuit => 'Denne appen ble lukket før den var ferdig med å lagre forrige gang, så de siste endringene dine kan mangle.';
	@override String get unfinishedImportTitle => 'En import ble ikke fullført';
	@override String unfinishedImport({required Object filename, required Object total}) => 'Denne appen ble lukket før den var ferdig med å importere ${filename}, så noen av de ${total} kontaktene i filen kan mangle. Importer filen på nytt for å legge til resten: kontaktene som allerede er i loggen, blir gjenkjent og ikke lagt til to ganger.';
	@override String get quitDuringImportTitle => 'En import pågår fortsatt';
	@override String quitDuringImport({required Object filename, required Object written, required Object total}) => '${filename} importeres fortsatt (${written} av ${total} kontakter). Hvis du avslutter nå, stopper importen der.';
	@override String get quitDuringImportKeep => 'Fortsett importen';
	@override String get quitDuringImportQuit => 'Avslutt likevel';
	@override String get preferencesRestoredTitle => 'Innstillinger gjenopprettet fra en sikkerhetskopi';
	@override String get preferencesRestored => 'Innstillingsfilen kunne ikke leses, så appen gjenopprettet den siste gode kopien av den. Det du endret i forrige økt, må kanskje angis på nytt. Den uleselige filen er beholdt ved siden av, med navnet shared_preferences.corrupt-….json.';
	@override String get preferencesResetTitle => 'Innstillinger nullstilt';
	@override String get preferencesReset => 'Innstillingsfilen kunne ikke leses, og det fantes ingen sikkerhetskopi å falle tilbake på, så appen startet med standardinnstillingene. Den uleselige filen er beholdt i appens datamappe, med navnet shared_preferences.corrupt-….json.';
	@override String autoConnectHeldTitle({required Object name}) => '${name} ble ikke koblet til automatisk';
	@override String autoConnectHeld({required Object name}) => 'Denne appen sluttet å svare forrige gang den begynte å koble til ${name}, så den lot den være denne gangen i stedet for å risikere at det skjer igjen. Sjekk at radioen er slått på og at kabelen er koblet til, og trykk deretter på Koble til for den i Innstillinger.';
	@override String get keychainMoveTitle => 'Noen passord kunne ikke flyttes';
	@override String get keychainMove => 'Ham2K Power Logger oppbevarer nå passordene og innloggingene sine i nøkkelringen under sitt eget navn, men noen av dine kunne ikke flyttes dit ennå. Inntil du velger, fortsetter appen å bruke dem der de er. Velg Prøv igjen for å forsøke på nytt — macOS kan be om passordet til påloggingsnøkkelringen din — eller fortsett uten dem og oppgi dem på nytt der det trengs.';
	@override String get keychainMoveRetry => 'Prøv igjen';
	@override String get keychainMoveContinue => 'Fortsett uten dem';
	@override String get syncAccountReplacedTitle => 'Denne Mac-en synkroniserer med en ny konto';
	@override String so2rSplit({required Object radio}) => 'Radio ${radio} kjører split under SO2R.';
	@override String get so2rSplitEnd => 'Avslutt split';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'Appen kunne ikke ta med synkroniseringsidentiteten til denne Mac-en da den flyttet passordene sine i nøkkelringen, så synkroniseringsserveren ga den en ny konto (#${account}), og loggen din synkroniseres dit nå. Hvis du heller vil synkronisere med den forrige kontoen din (#${previous}), kobler du denne Mac-en til den igjen i synkroniseringsinnstillingene.';
}

// Path: syncAccount
class _Translations$syncAccount$nb extends Translations$syncAccount$en {
	_Translations$syncAccount$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => 'Anonym konto (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email} (venter på bekreftelse)';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email} (venter på bekreftelse - #${id})';
}

// Path: deepLink
class _Translations$deepLink$nb extends Translations$deepLink$en {
	_Translations$deepLink$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => 'Start en operasjon først, og send deretter den kontakten på nytt';
	@override String get waitingInOperation => 'Den kontakten venter i operasjonen bak denne skjermen';
	@override String get waitingInChasing => 'Den kontakten venter i Jakt, bak denne skjermen';
	@override String unknownActivities({required Object refs}) => 'Denne enheten har ingen aktivitet for ${refs}, så de referansene ble utelatt';
	@override String activitiesUnavailable({required Object refs}) => 'Kunne ikke nå aktivitetene dine, så ${refs} ble utelatt — prøv den lenken på nytt';
	@override String askTitle({required Object sender}) => 'Lenke fra ${sender}';
	@override String get askTitleUnknown => 'Lenke fra en annen app';
	@override String askTune({required Object where}) => 'Stille inn radioen på ${where}?';
	@override String askQso({required Object calls}) => 'Fylle inn en kontakt med ${calls}?';
	@override String askQsoTuned({required Object calls, required Object where}) => 'Fylle inn en kontakt med ${calls} og stille inn radioen på ${where}?';
	@override String askOperation({required Object refs}) => 'Åpne operasjonen for ${refs}, og starte en om nødvendig?';
	@override String get askJoin => 'Be om å bli med i den delte operasjonen denne lenken gjelder?';
	@override String askRemember({required Object sender}) => 'Ikke spør igjen for lenker fra ${sender}';
	@override String get askRememberUnknown => 'Ikke spør igjen for lenker fra andre apper';
	@override String get allow => 'Tillat';
	@override String get deny => 'Avslå';
}

// Path: confirmDevice
class _Translations$confirmDevice$nb extends Translations$confirmDevice$en {
	_Translations$confirmDevice$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bekreft en enhet';
	@override String get codePrompt => 'Skriv inn koden som vises på enheten som vil kobles til denne kontoen.';
	@override String get code => 'Kode';
	@override String get lookUp => 'Slå opp';
	@override String get codeNotFound => 'Ingen forespørsel samsvarer med den koden. Koder utløper etter 10 minutter — be den andre enheten om en ny.';
	@override String get linkExpired => 'Den lenken er utløpt. Be den andre enheten om å vise en ny QR-kode.';
	@override String areYouSure({required Object device}) => 'Koble ${device} til denne kontoen?';
	@override String get unnamedDevice => 'en enhet uten navn';
	@override String get grantWarning => 'Den vil kunne lese og endre alle operasjoner og QSOer i denne kontoen.';
	@override String get needsSyncTitle => 'Denne enheten synkroniserer ikke ennå';
	@override String get needsSyncText => 'Slå på synkronisering med Ham2K Log Filer og koble denne enheten til en konto før den kan slippe inn en annen.';
	@override String get malformedRequest => 'Synkroniseringsserveren sendte en forespørsel denne appen ikke kunne lese. Be den andre enheten om å prøve igjen.';
	@override String get linkIt => 'Koble til enhet';
}

// Path: switchAccounts
class _Translations$switchAccounts$nb extends Translations$switchAccounts$en {
	_Translations$switchAccounts$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'Ingen kontodetaljer ennå';
	@override String get currentAccount => 'Gjeldende konto';
	@override String get otherAccounts => 'Andre kontoer';
	@override String get linkToAnother => 'Koble til en annen konto';
	@override String get linkWithSibling => 'Koble til en annen Ham2K-app';
	@override String get linkWithPolo => 'Koble til kontoen i den eldre versjonen';
	@override String get linkWithSiblingDescription => 'Du har en annen Ham2K-app installert. Koble til kontoen som brukes der.';
	@override String siblingPrompt({required Object app}) => 'Godkjenn forespørselen i ${app}, og kom så tilbake hit.';
	@override String openSiblingAgain({required Object app}) => 'Åpne ${app} igjen';
	@override String get siblingNoGrant => 'Virket det ikke? Åpne den igjen, eller gå tilbake og koble til på en annen måte.';
	@override String siblingOpenFailed({required Object app}) => 'Kunne ikke åpne ${app}.';
	@override String siblingLinkRenewed({required Object app}) => 'Lenken utløp, og en ny er klar — åpne ${app} igjen.';
	@override String get tryAgain => 'Prøv igjen';
	@override String get linkWithQr => 'Koble til med en QR-kode';
	@override String get linkWithQrDescription => 'Skann den fra en enhet som allerede bruker kontoen';
	@override String get linkWithEmail => 'Koble til med en e-postadresse';
	@override String get linkWithEmailDescription => 'Bekreft med en kode eller en lenke på e-post';
	@override String get enterEmailPrompt => 'Oppgi e-postadressen til kontoen du vil at denne enheten skal bruke.';
	@override String get emailAddress => 'E-postadresse';
	@override String get linkAccount => 'Koble til konto';
	@override String get copiedCode => 'Kode kopiert til utklippstavlen';
	@override String get copyCode => 'Kopier kode';
	@override String codePrompt({required Object email}) => 'Åpne Ham2K-appen på en enhet som allerede er koblet til ${email}, og oppgi denne koden for å godkjenne forespørselen:';
	@override String get waitingForConfirmation => 'Venter på bekreftelse…';
	@override String get sendEmailInstead => 'Send en bekreftelses-e-post i stedet';
	@override String emailSent({required Object email}) => 'En e-post er sendt til ${email}. Åpne den og bekreft forespørselen for å koble til denne enheten.';
	@override String get resendEmail => 'Send e-posten på nytt';
	@override String get qrPrompt => 'Skann denne QR-koden fra en enhet som allerede er koblet til kontoen du vil bruke — for eksempel med en Ham2K-app på telefonen din.';
	@override String get serverUnreachable => 'Kunne ikke nå synkroniseringsserveren. Prøv igjen senere.';
	@override String get emailRequired => 'Oppgi en e-postadresse for å koble til.';
	@override String noAccountForEmail({required Object email}) => 'Ingen konto funnet for ${email}.';
	@override String serverRejected({required Object error}) => 'Synkroniseringsserveren avviste forespørselen: ${error}';
	@override String get noLinkCode => 'Synkroniseringsserveren returnerte ingen tilkoblingskode. Prøv igjen senere.';
	@override String get noConfirmationCode => 'Synkroniseringsserveren sendte ingen bekreftelseskode. Prøv igjen senere.';
	@override String get switchNotAccepted => 'Den kontoen godtok ikke byttet. Prøv å koble til med en e-postadresse i stedet.';
	@override String get requestFailed => 'Noe gikk galt i kommunikasjonen med synkroniseringsserveren. Prøv igjen senere.';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} QSO',
		other: '${count} QSOer',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} operasjon',
		other: '${count} operasjoner',
	);
}

// Path: qsonImport
class _Translations$qsonImport$nb extends Translations$qsonImport$en {
	_Translations$qsonImport$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importer QSON-operasjon';
	@override String get description => 'Opprett en ny operasjon fra en QSON-fil, slik utviklermodus eksporterer den her eller i PoLo.';
	@override String importing({required Object filename}) => 'Importerer ${filename}…';
	@override String failed({required Object filename, required Object error}) => 'Kunne ikke importere ${filename}: ${error}';
	@override String pickerFailed({required Object error}) => 'Kunne ikke åpne en fil for import: ${error}';
	@override String notUtf8({required Object filename}) => '${filename} er ikke UTF-8-tekst, så det er ikke en QSON-fil';
	@override String notJson({required Object filename}) => '${filename} er ikke en JSON-fil, så det er ikke en QSON-fil';
	@override String notOperation({required Object filename}) => '${filename} inneholder ingen QSON-operasjon';
	@override String get busy => 'En import pågår allerede. Vent til den er ferdig før du starter en ny.';
}

// Path: adifImport
class _Translations$adifImport$nb extends Translations$adifImport$en {
	_Translations$adifImport$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importer QSOer fra ADIF';
	@override String reading({required Object filename}) => 'Leser ${filename}…';
	@override String comparing({required Object filename}) => 'Sammenligner ${filename} med tidligere importer…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} post',
		other: '${formatted} poster',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${total} poster, ${unique} unik QSO',
		other: '${total} poster, ${unique} unike QSOer',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} finnes allerede i loggen din',
		other: '${formatted} finnes allerede i loggen din',
	);
	@override String importedBefore({required Object date}) => 'Denne filen ble allerede importert ${date}';
	@override String get downloadCopy => 'Last den ned';
	@override String copyUnavailable({required Object filename}) => 'Kopien av ${filename} kunne ikke lastes ned.';
	@override String noCopyKept({required Object filename}) => 'Ingen kopi av ${filename} er tatt vare på.';
	@override String copySaved({required Object location}) => 'Lagret i ${location}';
	@override String copySavedNamed({required Object names}) => 'Lagret ${names}';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} er slettet fra loggen din og importeres derfor ikke på nytt',
		other: '${formatted} er slettet fra loggen din og importeres derfor ikke på nytt',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} QSO sier ikke hvilket kallesignal den ble kjørt med',
		other: '${formatted} QSOer sier ikke hvilket kallesignal de ble kjørt med',
	);
	@override String get stationCallLabel => 'Importer dem som';
	@override String get stationCallConfirm => 'Fortsett';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} blir importert',
		other: '${formatted} blir importert',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} ny kontakt',
		other: '${formatted} nye kontakter',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} blir slått sammen med en eksisterende kontakt',
		other: '${formatted} blir slått sammen med eksisterende kontakter',
	);
	@override String get showChanges => 'Vis endringer';
	@override String get hideChanges => 'Skjul endringer';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}';
	@override String get emptyValue => '(tom)';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} tomt felt fylt ut',
		other: '${formatted} tomme felt fylt ut',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'og ${count} kontakt til',
		other: 'og ${formatted} flere kontakter',
	);
	@override String get noReplacements => 'Ingenting i loggen din blir erstattet';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} kan ikke importeres (mangler kallesignal)',
		other: '${formatted} kan ikke importeres (mangler kallesignal)',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} bør sees nærmere på',
		other: '${formatted} bør sees nærmere på',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Referanser og bekreftelser kunne ikke leses for ${count} kontakt',
		other: 'Referanser og bekreftelser kunne ikke leses for ${formatted} kontakter',
	);
	@override String partialRefs({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Referanser eller bekreftelser fra ${programs} kan være ufullstendige for ${count} kontakt',
		other: 'Referanser eller bekreftelser fra ${programs} kan være ufullstendige for ${formatted} kontakter',
	);
	@override String get stackingTypesUnknown => 'Sammenslåtte kontakter kan miste en referanse — aktivitetene kunne ikke si hvilke typer som kan kombineres. Avbryt og prøv igjen for å unngå dette.';
	@override String get nothingToImport => 'Ingenting i denne filen kan importeres';
	@override String get confirm => 'Importer';
	@override String importing({required Object filename}) => 'Importerer ${filename}…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} kontakt importert fra ${filename}',
		other: '${formatted} kontakter importert fra ${filename}',
	);
	@override String failed({required Object filename, required Object error}) => 'Kunne ikke importere ${filename}: ${error}';
	@override String notAdif({required Object filename}) => '${filename} ser ikke ut som en ADIF-fil';
	@override String get needsManage => 'Bare eieren eller en administrator av denne delte operasjonen kan importere filer til den';
	@override String get needsAccountManage => 'Bare eieren eller en administrator av denne kontoen kan importere filer til den';
	@override String stationWarning({required Object calls, required Object station}) => 'Advarsel: denne ADIF-filen har QSOer fra ${calls}, men de blir importert som ${station} hvis du fortsetter.';
	@override String get stationCallJoin => ' og ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} mangler dato og kan ikke importeres',
		other: '${formatted} mangler dato og kan ikke importeres',
	);
	@override String activationFound({required Object refs}) => 'Denne filen inneholder en aktivering av ${refs}.';
	@override String get addActivation => 'Legg den til i denne operasjonen';
	@override String recordFailed({required Object filename}) => 'Opplysningen om at ${filename} ble importert, kunne ikke lagres, så hvis du importerer filen på nytt, får du ikke beskjed om at den er importert før.';
	@override String shortfall({required Object written, required Object planned}) => 'Bare ${written} av ${planned} kunne gjennomføres — loggen ble endret mens du bestemte deg.';
	@override String get busy => 'En import pågår allerede. Vent til den er ferdig før du starter en ny.';
	@override String tooMany({required Object filename, required Object limit}) => '${filename} har mer enn ${limit} QSOer, som er det meste en operasjon kan importere om gangen.';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename} har mer enn ${limit} QSOer. Import av en ADIF til en operasjon er ment for å legge til noen få QSOer, ikke for å hente inn en stor logg — bruk Logger-visningen til det. Utviklermodus lar deg importere den likevel, hvis du er sikker.';
	@override String get importAnyway => 'Importer likevel';
}

// Path: offline
class _Translations$offline$nb extends Translations$offline$en {
	_Translations$offline$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'Internett: OFFLINE';
	@override String get statusOnline => 'Internett: tilkoblet';
	@override String get noRoute => 'Ingen nettverkstilkobling i det hele tatt.';
	@override String get unreachable => 'Nettverket er oppe, men ingen server svarer — ofte et tegn på at en innloggingsside venter i en nettleser.';
	@override String get reachable => 'Alle tjenester svarer som forventet.';
	@override String get whatStops => 'Oppslag, spots og datafiler er satt på pause. Logging og synkronisering med enheter i nærheten er det ikke.';
	@override String get servicesTitle => 'Tjenester';
	@override String get noServices => 'Ingen tjeneste har rapportert inn ennå.';
	@override String lastSuccess({required Object when}) => 'Svarte sist for ${when} siden';
	@override String get neverSucceeded => 'Har ikke svart ennå';
	@override String nextAttempt({required Object when}) => 'Neste forsøk om ${when}';
	@override String get nextAttemptNow => 'Neste forsøk står for tur';
	@override String get retry => 'Prøv igjen nå';
	@override String get retrying => 'Prøver…';
	@override String get retryReached => 'Tilkoblet igjen.';
	@override String get retryUnreachable => 'Fortsatt ikke noe svar.';
	@override String get retryNotAttempted => 'Ingenting å sende akkurat nå.';
	@override String get retryThrottled => 'Prøvde nettopp — vent litt.';
	@override String get retryDisabled => 'Synkronisering er slått av, så det finnes ingenting å teste med.';
	@override String get syncService => 'Ham2K LoFi-synkronisering';
	@override String get retryInFlight => 'Prøver allerede — vent litt.';
}

// Path: exportSettings
class _Translations$exportSettings$nb extends Translations$exportSettings$en {
	_Translations$exportSettings$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'Grunninnstillinger for alle eksporter, med egne maler for filnavn og tittel for referanseaktiviteter og andre aktiviteter. Hver eksporttype kan ha sine egne standardinnstillinger eller tilpassede innstillinger.';
	@override String get referenceActivities => 'Referanseaktiviteter';
	@override String get otherActivities => 'Andre aktiviteter';
	@override String get adifFields => 'ADIF-felt';
	@override String get loadFailed => 'Eksportinnstillingene kunne ikke lastes.';
	@override String get retry => 'Prøv igjen';
	@override String get compactFileNamesDescriptionOn => 'Kompakte filnavn, som N0CALL@US-1234-20260715.adi.';
	@override String get compactFileNamesDescriptionOff => 'Beskrivende filnavn, som 2026-07-15 N0CALL at US-1234.adi.';
	@override String get includePrivateDataDescriptionOn => 'Inkluderer navn, adresser, e-postadresser, notater og nøyaktige plasseringer i ADIF-filer.';
	@override String get includePrivateDataDescriptionOff => 'Utelater navn, adresser, e-postadresser og notater; begrenser plasseringer til grids med seks tegn.';
	@override String get includeLookupDataDescriptionOn => 'Inkluderer informasjon fra tjenester for kallesignaloppslag.';
	@override String get includeLookupDataDescriptionOff => 'Utelater informasjon fra tjenester for kallesignaloppslag; beholder verdier som er oppgitt manuelt.';
	@override String get customTemplatesDescriptionOn => 'De egendefinerte malene dine er aktive og kan redigeres nedenfor.';
	@override String get customTemplatesDescriptionOff => 'Standardmalene er aktive. De egendefinerte malene dine beholdes til senere.';
	@override String get type => 'Eksporttype';
	@override String get defaults => 'Standardinnstillinger';
	@override String get includeLookupData => 'Inkluder oppslagsdata';
	@override String get customTemplates => 'Egendefinerte maler';
	@override String get filenameTemplate => 'Filnavnsmal';
	@override String get compactFilenameTemplate => 'Mal for kompakt filnavn';
	@override String get titleTemplate => 'Tittelmal';
	@override String get adifNotesTemplate => 'ADIF QSO-notater';
	@override String get adifCommentTemplate => 'ADIF QSO-kommentarer';
	@override String get adifQslMessageTemplate => 'ADIF QSL-melding';
	@override String get shared => 'Innstillingene gjelder for alle utvidelser som bruker denne eksporttypen.';
}

// Path: templateEditor
class _Translations$templateEditor$nb extends Translations$templateEditor$en {
	_Translations$templateEditor$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'Forhåndsvisning:';
	@override String get reset => 'Nullstill';
	@override String get docs => 'Dokumentasjon for maler';
	@override String get preview => 'Eksempelvisning';
	@override String get reference => 'Malreferanse';
	@override String get attributes => 'Tilgjengelige attributter';
	@override String get filters => 'Filtre';
	@override String get flowControl => 'Flytkontroll';
	@override String get unavailable => 'Forhåndsvisning er utilgjengelig til utvidelsene er klare.';
	@override String get empty => '(tomt resultat)';
}

// Path: fileOpen
class _Translations$fileOpen$nb extends Translations$fileOpen$en {
	_Translations$fileOpen$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'Slipp filen din her';
	@override String chooseTitle({required Object filename}) => 'Åpne ${filename}';
	@override String cannotOpen({required Object filename}) => 'Kan ikke åpne ${filename}';
	@override String get cannotOpenDetail => 'Vi kjenner ikke igjen innholdet i denne filen';
	@override String get installExtension => 'Installer utvidelsen';
	@override String get importKeyboardShortcuts => 'Importer som et sett med tastatursnarveier';
	@override String get importCwMessages => 'Importer som et CW-meldingssett';
	@override String get importVoiceMessages => 'Importer som et talemeldingssett';
	@override String get importTheme => 'Importer som et tema';
	@override String get importIntoLogs => 'Importer til Logger';
	@override String importInto({required Object name}) => 'Importer til ${name}';
	@override String get importAsOperation => 'Importer som en ny operasjon';
	@override String importLayoutInto({required Object view}) => 'Importer som et oppsett for ${view}';
	@override String get importChaseClaims => 'Importer til Jakt';
}

// Path: sharedOperations
class _Translations$sharedOperations$nb extends Translations$sharedOperations$en {
	_Translations$sharedOperations$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Du ble med i en delt operasjon';
	@override String joinedFor({required Object owner}) => 'Du ble med i en delt operasjon for ${owner}';
	@override String get asked => 'Du har bedt om å bli med. Eieren eller en administrator avgjør';
	@override String askedTo({required Object title, required Object owner}) => 'Du har bedt om å bli med i ${title}. ${owner} eller en administrator avgjør';
	@override String get unknownCode => 'Ingen delt operasjon har den invitasjonskoden';
	@override String get removed => 'Denne enheten ble fjernet fra den operasjonen';
	@override String get rateLimited => 'For mange forsøk. Prøv igjen senere';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'For mange forsøk. Prøv igjen om ${count} minutt',
		other: 'For mange forsøk. Prøv igjen om ${count} minutter',
	);
	@override String get ownOperation => 'Det er en av dine egne operasjoner';
	@override String get unexpected => 'Kunne ikke bli med: svaret ble ikke forstått';
	@override String get noAccount => 'Slå på synkronisering i Innstillinger for å bli med i en delt operasjon';
	@override String failed({required Object error}) => 'Kunne ikke bli med: ${error}';
	@override String get unavailable => 'Kunne ikke nå synkroniseringsserveren for å bli med';
	@override String get noNearby => 'Ingen enhet i nærheten har den invitasjonskoden, og synkroniseringsserveren kan ikke nås';
	@override String request({required Object call}) => '${call} ber om å bli med';
	@override String requestTo({required Object call, required Object title}) => '${call} ber om å bli med i ${title}';
	@override String get requestOpen => 'Åpne';
	@override String joinedTo({required Object title}) => 'Du ble med i ${title}';
	@override String declinedFor({required Object owner}) => 'Forespørselen din om å bli med i den delte operasjonen til ${owner} ble avslått';
	@override String get declined => 'Forespørselen din om å bli med i en delt operasjon ble avslått';
	@override String recoverFrom({required Object title, required Object device}) => 'Gjenopprette ${title} fra ${device}?';
	@override String recoverAnyFrom({required Object device}) => 'Gjenopprette den delte operasjonen din fra ${device}?';
	@override String get recover => 'Gjenopprett';
	@override String get recoverLater => 'Ikke nå';
	@override late final _Translations$sharedOperations$proposed$nb proposed = _Translations$sharedOperations$proposed$nb._(_root);
	@override late final _Translations$sharedOperations$ended$nb ended = _Translations$sharedOperations$ended$nb._(_root);
	@override String get noAnswer => 'Enheten i nærheten med den invitasjonskoden svarte ikke. Prøv igjen';
	@override late final _Translations$sharedOperations$refused$nb refused = _Translations$sharedOperations$refused$nb._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$nb extends Translations$diagInfo$en {
	_Translations$diagInfo$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Diagnostikkinformasjon';
	@override String get gathering => 'Samler inn diagnostikkinformasjon…';
	@override String get copy => 'Kopier';
	@override String get copied => 'Diagnostikkinformasjon kopiert til utklippstavlen';
	@override String get send => 'Send til serveren';
	@override String get sent => 'Sendt. Takk!';
	@override String get notSent => 'Denne builden kan ikke sende rapporter. Kopier teksten og send den til oss i stedet';
	@override String get sendFailed => 'Kunne ikke sende den. Kopier teksten og send den til oss i stedet';
	@override String get offline => 'Du er offline. Kopier teksten og send den til oss i stedet';
	@override String get copyFailed => 'Kunne ikke kopiere. Marker teksten og kopier den i stedet';
}

// Path: wrapped
class _Translations$wrapped$nb extends Translations$wrapped$en {
	_Translations$wrapped$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get close => 'Lukk Wrapped';
	@override String get previous => 'Forrige lysbilde';
	@override String get next => 'Neste lysbilde';
	@override String shareMessage({required Object year}) => 'Mitt ${year} på lufta, med Ham2K Power Logger #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'Kunne ikke dele lysbildet. Prøv igjen.';
	@override String saveFailed({required Object error}) => 'Kunne ikke lagre lysbildet: ${error}';
	@override String get copyFailed => 'Utklippstavlen tok ikke imot bildet. Prøv igjen.';
	@override late final _Translations$wrapped$footer$nb footer = _Translations$wrapped$footer$nb._(_root);
	@override late final _Translations$wrapped$intro$nb intro = _Translations$wrapped$intro$nb._(_root);
	@override late final _Translations$wrapped$totals$nb totals = _Translations$wrapped$totals$nb._(_root);
	@override late final _Translations$wrapped$bandsModes$nb bandsModes = _Translations$wrapped$bandsModes$nb._(_root);
	@override late final _Translations$wrapped$activations$nb activations = _Translations$wrapped$activations$nb._(_root);
	@override late final _Translations$wrapped$hunting$nb hunting = _Translations$wrapped$hunting$nb._(_root);
	@override String programRefs({required Object program, required Object unit}) => '${program}-${unit}';
	@override late final _Translations$wrapped$programs$nb programs = _Translations$wrapped$programs$nb._(_root);
	@override late final _Translations$wrapped$people$nb people = _Translations$wrapped$people$nb._(_root);
	@override late final _Translations$wrapped$dxcc$nb dxcc = _Translations$wrapped$dxcc$nb._(_root);
	@override late final _Translations$wrapped$map$nb map = _Translations$wrapped$map$nb._(_root);
	@override late final _Translations$wrapped$distance$nb distance = _Translations$wrapped$distance$nb._(_root);
	@override late final _Translations$wrapped$time$nb time = _Translations$wrapped$time$nb._(_root);
	@override late final _Translations$wrapped$endings$nb endings = _Translations$wrapped$endings$nb._(_root);
	@override late final _Translations$wrapped$support$nb support = _Translations$wrapped$support$nb._(_root);
	@override late final _Translations$wrapped$notice$nb notice = _Translations$wrapped$notice$nb._(_root);
	@override late final _Translations$wrapped$settingsRow$nb settingsRow = _Translations$wrapped$settingsRow$nb._(_root);
}

// Path: common.list
class _Translations$common$list$nb extends Translations$common$list$en {
	_Translations$common$list$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} og ${second}';
	@override String more({required Object first, required Object rest}) => '${first}, ${rest}';
}

// Path: home.nav
class _Translations$home$nav$nb extends Translations$home$nav$en {
	_Translations$home$nav$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Operasjoner';
	@override String get chase => 'Jakt';
	@override String get logs => 'Logger';
	@override String get maps => 'Kart';
	@override String get settings => 'Innstillinger';
}

// Path: home.panels
class _Translations$home$panels$nb extends Translations$home$panels$en {
	_Translations$home$panels$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Operasjonsliste';
	@override String get operationsDescription => 'Operasjonene dine, nyeste først.';
	@override String get version => 'Gjeldende versjon';
	@override String get versionDescription => 'Ham2K-merket, navnet på denne appen og hvilken build du kjører.';
}

// Path: home.logs
class _Translations$home$logs$nb extends Translations$home$logs$en {
	_Translations$home$logs$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logger';
	@override String get titleFor => 'Logger for';
	@override String get emptyCallsigns => 'Ingen QSOer logget ennå';
	@override String emptyQsos({required Object call}) => 'Ingen QSOer for ${call}';
	@override String get mapNoSelection => 'Velg en QSO for å se den på kartet';
	@override String get searchHint => 'Søk etter kallesignal eller navn';
	@override String get noSearchMatches => 'Ingen QSOer samsvarer med søket ditt';
	@override String get readFailed => 'Denne loggen kunne ikke leses';
	@override String get refreshFailed => 'Denne loggen kunne ikke oppdateres, så den vises slik den var sist den ble lest';
	@override String get exportStale => 'Denne loggen kunne ikke oppdateres, og en eksport ville mangle det som er endret siden';
	@override late final _Translations$home$logs$unreadable$nb unreadable = _Translations$home$logs$unreadable$nb._(_root);
	@override String get titleAll => 'Alle logger';
	@override String get allCallsigns => 'Alle kallesignaler';
	@override String get noOperation => 'Ikke del av en operasjon';
	@override String get unsavedTitle => 'Ulagrede endringer';
	@override String get unsavedBody => 'Denne QSOen har endringer du ikke har lagret.';
	@override String get pendingDeleteBody => 'Denne QSOen er merket for sletting.';
	@override String get editGone => 'Ikke lagret: den QSOen finnes ikke lenger i denne loggen.';
	@override String get discard => 'Forkast';
	@override late final _Translations$home$logs$sheet$nb sheet = _Translations$home$logs$sheet$nb._(_root);
	@override late final _Translations$home$logs$groupBy$nb groupBy = _Translations$home$logs$groupBy$nb._(_root);
	@override late final _Translations$home$logs$period$nb period = _Translations$home$logs$period$nb._(_root);
	@override late final _Translations$home$logs$periodTitle$nb periodTitle = _Translations$home$logs$periodTitle$nb._(_root);
	@override late final _Translations$home$logs$columns$nb columns = _Translations$home$logs$columns$nb._(_root);
	@override late final _Translations$home$logs$imports$nb imports = _Translations$home$logs$imports$nb._(_root);
	@override late final _Translations$home$logs$qsl$nb qsl = _Translations$home$logs$qsl$nb._(_root);
	@override late final _Translations$home$logs$panels$nb panels = _Translations$home$logs$panels$nb._(_root);
	@override late final _Translations$home$logs$import$nb import = _Translations$home$logs$import$nb._(_root);
	@override late final _Translations$home$logs$review$nb review = _Translations$home$logs$review$nb._(_root);
}

// Path: chase.station
class _Translations$chase$station$nb extends Translations$chase$station$en {
	_Translations$chase$station$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jaktstasjon';
	@override String get stationLabel => 'Stasjon: ';
	@override String get operatorLabel => 'Op: ';
	@override String get noLocation => 'Ingen plassering';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$nb extends Translations$chase$periodInline$en {
	_Translations$chase$periodInline$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get today => 'i dag';
	@override String get thisWeek => 'denne uken';
	@override String get last14Days => 'de siste 14 dagene';
	@override String get thisMonth => 'denne måneden';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$nb extends Translations$chase$periodStats$en {
	_Translations$chase$periodStats$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get today => 'Statistikk for i dag';
	@override String get thisWeek => 'Statistikk for denne uken';
	@override String get last14Days => 'Statistikk for de siste 14 dagene';
	@override String get thisMonth => 'Statistikk for denne måneden';
}

// Path: chase.period
class _Translations$chase$period$nb extends Translations$chase$period$en {
	_Translations$chase$period$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get today => 'I dag';
	@override String get thisWeek => 'Denne uken';
	@override String get last14Days => 'Siste 14 dager';
	@override String get thisMonth => 'Denne måneden';
}

// Path: chase.goals
class _Translations$chase$goals$nb extends Translations$chase$goals$en {
	_Translations$chase$goals$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jaktmål';
	@override String remove({required Object name}) => 'Slutt å jakte på ${name}';
	@override String get extensionsTitle => 'Flere jaktprogrammer';
	@override String setSetting({required Object label}) => 'Angi ${label}';
	@override String settingTitle({required Object program, required Object label}) => '${program} ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} er ikke et grid';
}

// Path: chase.panels
class _Translations$chase$panels$nb extends Translations$chase$panels$en {
	_Translations$chase$panels$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSOer';
	@override String get loggingDescription => 'Loggingskontroller over jakt-QSOene i perioden.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Kallesignalet som logges, eller statistikken for perioden.';
	@override String get spots => 'Spotter';
	@override String get spotsDescription => 'Stasjoner spottet på lufta, klare for jakt.';
	@override String get map => 'Kart';
	@override String get mapDescription => 'Periodens QSOer og stasjonen som logges.';
}

// Path: chase.claims
class _Translations$chase$claims$nb extends Translations$chase$claims$en {
	_Translations$chase$claims$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get checking => 'Sjekker QSOer for jakt';
	@override String rebuilding({required Object program}) => 'Sjekker loggen for ${program}';
	@override String progress({required Object done, required Object total}) => '${done} av ${total} QSOer';
}

// Path: chase.notice
class _Translations$chase$notice$nb extends Translations$chase$notice$en {
	_Translations$chase$notice$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => 'Ny ${program}';
	@override String newRefGuess({required Object program}) => 'Trolig ny ${program}';
	@override String newBand({required Object program}) => 'Nytt ${program}-bånd';
	@override String newBandGuess({required Object program}) => 'Trolig nytt ${program}-bånd';
	@override String newMode({required Object program}) => 'Ny ${program}-modus';
	@override String newModeGuess({required Object program}) => 'Trolig ny ${program}-modus';
	@override String unconfirmed({required Object program}) => '${program} ubekreftet';
	@override String programGuess({required Object notice}) => 'Trolig ${notice}';
}

// Path: chase.alerts
class _Translations$chase$alerts$nb extends Translations$chase$alerts$en {
	_Translations$chase$alerts$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Varsler';
	@override String get newRef => 'Ny referanse';
	@override String get newBand => 'Nytt bånd';
	@override String get newMode => 'Ny modus';
	@override String get unconfirmed => 'Ubekreftet';
}

// Path: chase.imports
class _Translations$chase$imports$nb extends Translations$chase$imports$en {
	_Translations$chase$imports$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => 'Importer ${label}';
	@override String pickTitle({required Object file}) => 'Importer ${file} som';
	@override String done({required Object count, required Object program, required Object file}) => '${count} ${program}-oppføringer importert fra ${file}';
	@override String doneSkipped({required Object count, required Object program, required Object file, required Object skipped}) => '${count} ${program}-oppføringer importert fra ${file}, ${skipped} som ikke kunne leses, ble hoppet over';
	@override String nothing({required Object file, required Object program}) => '${file} inneholder ingenting som ${program} kan importere';
	@override String failed({required Object program, required Object file}) => '${program} kunne ikke lese ${file}';
	@override String unreadable({required Object program, required Object skipped, required Object file}) => '${program} kunne ikke lese noen av de ${skipped} postene i ${file}';
	@override String noProgram({required Object file}) => 'Ingen jaktprogrammer importerer ${file}';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$nb extends Translations$dialogs$lookupDespiteAssistance$en {
	_Translations$dialogs$lookupDespiteAssistance$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Slå opp på nett?';
	@override String get body => 'Assistanse er deaktivert for denne operasjonen. Oppslag av alle QSOer vil bruke nettjenester som QRZ denne ene gangen.';
	@override String bodyRules({required Object rules}) => 'Assistanse er deaktivert for denne operasjonen for å følge ${rules}-reglene. Oppslag av alle QSOer vil bruke nettjenester som QRZ denne ene gangen.';
	@override String get action => 'Slå opp på nett';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$nb extends Translations$dialogs$callChange$en {
	_Translations$dialogs$callChange$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => 'Ugyldig kallesignal: ${call}';
	@override String invalidCallsigns({required Object calls}) => 'Ugyldige kallesignaler: ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => '${previous} har vært operatør så langt. ${typed} blir registrert for nye kontakter.';
	@override String operatorNoneSoFar({required Object typed}) => 'Ingen operatør registrert så langt. ${typed} blir registrert for nye kontakter.';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'Denne operasjonen har allerede kontakter kjørt av ${calls}. ${typed} blir bare registrert for nye.';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Registrer også ${typed} som operatør for kontakten som allerede er logget',
		other: 'Registrer også ${typed} som operatør for alle de ${count} kontaktene som allerede er logget',
	);
	@override String get operatorSeveralStations => 'Når flere stasjoner brukes på lufta, støttes ikke separate operatører';
	@override String get contactsUnreadable => 'Kontaktene i denne operasjonen kunne ikke leses, så du får ikke tilbud om å oppdatere dem når du endrer et kallesignal her';
	@override String restampFailed({required Object error}) => 'Kontaktene som allerede er logget, kunne ikke oppdateres, så ingen endringer ble gjort: ${error}';
	@override String restampShortfall({required Object written, required Object planned}) => '${written} av ${planned} kontakter ble oppdatert — resten finnes ikke lenger i denne operasjonen';
}

// Path: operation.tabs
class _Translations$operation$tabs$nb extends Translations$operation$tabs$en {
	_Translations$operation$tabs$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSOer';
	@override String get info => 'INFO';
	@override String get spots => 'SPOTTER';
	@override String get map => 'KART';
	@override String get qsosPlain => 'QSOer';
	@override String get clock => 'Klokke';
	@override String get weather => 'Vær';
	@override String get website => 'Nettsted';
	@override String get remoteScreen => 'Fjernskjerm';
	@override String get solar => 'Solforhold';
	@override String get radio => 'Radio';
	@override String get summaries => 'Operasjonssammendrag';
}

// Path: operation.positions
class _Translations$operation$positions$nb extends Translations$operation$positions$en {
	_Translations$operation$positions$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'Ingen andre operatørplasser deler denne operasjonen ennå.';
	@override String positionLabel({required Object number}) => 'Plass: ${number}';
	@override String operatorLabel({required Object call}) => 'Op: ${call}';
	@override String get unnamedPosition => 'En annen operatørplass';
	@override String get thisDevice => 'Vår operatørplass';
	@override String get nameIn => ' i ';
	@override String get panelTitle => 'Operatørplasser';
	@override String get panelDescription => 'Hva hver operatørplass som deler denne operasjonen, logger akkurat nå.';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$nb extends Translations$operation$lifecycle$en {
	_Translations$operation$lifecycle$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get paused => 'På pause';
	@override String pausedFor({required Object time}) => 'På pause i ${time}';
	@override String get completed => 'Operasjon fullført';
	@override String get start => 'Marker starten';
	@override String get pause => 'Pause';
	@override String get continueOperation => 'Fortsett';
	@override String get restart => 'Start på nytt';
	@override String get exports => 'Eksport';
	@override String get end => 'Avslutt operasjon';
	@override String get moveFailed => 'Kunne ikke endre statusen til operasjonen';
	@override String get started => 'Startet';
	@override String get restarted => 'Startet på nytt';
	@override String restartedAfter({required Object name, required Object time}) => '${name} etter ${time}';
	@override String get finished => 'Avsluttet';
	@override String finishedWith({required Object name, required Object qsos, required Object time}) => '${name}, med ${qsos} på ${time}';
	@override String lastExportAgo({required Object time}) => 'Siste eksport\n${time}';
	@override String lastExportOn({required Object date}) => 'Siste eksport\n${date}';
	@override String get justNow => 'nettopp';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} minutt siden',
		other: '${count} minutter siden',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} time siden',
		other: '${count} timer siden',
	);
}

// Path: operation.menu
class _Translations$operation$menu$nb extends Translations$operation$menu$en {
	_Translations$operation$menu$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'Vis RST-felt';
	@override String get showStateField => 'Vis stat-felt';
	@override String get showGridField => 'Vis grid-felt';
	@override String get showOptionalFields => 'Vis valgfrie loggingsfelt';
	@override String get includeOurExchange => 'Inkluder vår utveksling i loggingsfeltene';
	@override String get showDeletedQsos => 'Vis slettede QSOer';
	@override String get showDeletedOps => 'Vis slettede operasjoner';
	@override String get showQsoNumbers => 'Vis QSO-numre';
	@override String get lookupAllQsos => 'Søk alle QSOer';
	@override String get loggingSettingsTitle => 'Loggingsinnstillinger';
	@override String get actionsSection => 'Handlinger';
}

// Path: operation.layout
class _Translations$operation$layout$nb extends Translations$operation$layout$en {
	_Translations$operation$layout$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Legg til et panel';
	@override String get availableSection => 'Tilgjengelige paneler';
	@override String panelSettings({required Object panel}) => 'Innstillinger for ${panel}';
	@override String get panelSettingsAction => 'Panelinnstillinger';
	@override String get panelImportFile => 'Importer fra fil…';
	@override String get panelExportFile => 'Eksporter til fil…';
	@override String panelFileSaved({required Object location}) => 'Lagret i ${location}';
	@override String panelFileFailed({required Object error}) => 'Kunne ikke lagre filen: ${error}';
	@override String panelFileUnreadable({required Object error}) => 'Kunne ikke lese den filen: ${error}';
	@override String panelImportFailed({required Object panel}) => '${panel} kunne ikke ta imot den filen';
	@override String panelMenuFailed({required Object panel, required Object entry}) => '${panel} kunne ikke utføre ${entry}';
	@override String panelSettingsFailed({required Object panel}) => '${panel} kunne ikke lagre innstillingene sine';
	@override String get viewName => 'Operasjonsvisning';
	@override String get viewOptions => 'Alternativer for visningsoppsett';
	@override String get viewTitleBuiltIn => 'Denne visningen er innebygd i appen, og det er navnet også';
	@override String get resetOptions => 'Gjenopprett standarder';
	@override String get removePane => 'Fjern';
	@override String resetPaneConfirm({required Object panel}) => 'Gjenopprette standardinnstillingene for ${panel}?';
	@override String get resetPaneConfirmBody => 'Tittelen, topplinjen og størrelsen går tilbake til standard. Resten av oppsettet blir som det er.';
	@override String get resetViewConfirm => 'Gjenopprette standardoppsettet for denne visningen?';
	@override String get resetViewConfirmBody => 'Panelene går tilbake til standardplasseringen, og alternativene for visningen og for hvert panel går tilbake til standard.';
	@override String paneOptionsTitle({required Object panel}) => 'Oppsettinnstillinger for ${panel}';
	@override String get paneTitle => 'Tittel';
	@override String get paneShowHeader => 'Vis topplinje';
	@override String get paneShowHeaderTabset => 'Vises alltid mens dette panelet deler en gruppe — topplinjen er veien til de andre';
	@override String get paneInherit => 'Samme som appen';
	@override String get searchHint => 'Søk i paneler';
	@override String get noPanelsMatch => 'Ingen paneler samsvarer med søket.';
	@override String get nothingToAdd => 'Denne visningen har allerede alle mulige paneler';
	@override String addPanel({required Object panel}) => 'Legg til ${panel}';
	@override String showPreview({required Object panel}) => 'Forhåndsvis ${panel}';
	@override String missingExtension({required Object name}) => 'Utvidelsen "${name}" mangler';
	@override String get missingExtensionEnable => 'Aktiver';
	@override String get missingExtensionInstall => 'Installer…';
	@override String get missingExtensionWontRun => 'Denne versjonen kan ikke kjøres. Oppdater den i Innstillinger › Utvidelser.';
	@override String get missingExtensionUnavailable => 'Ikke tilgjengelig i denne appen';
	@override String get missingExtensionNotInCatalog => 'Ikke i katalogen';
	@override String get missingExtensionCatalogUnreachable => 'Kunne ikke nå katalogen. Prøv igjen';
	@override String get missingExtensionFailed => 'Det gikk ikke. Prøv igjen';
	@override String get previewUnavailable => 'Forhåndsvisningsbildet for dette panelet kunne ikke vises.';
	@override String get nestedPaneTitle => 'Mer';
	@override late final _Translations$operation$layout$layouts$nb layouts = _Translations$operation$layout$layouts$nb._(_root);
	@override String get editLayout => 'Rediger oppsett';
	@override String get editingLayout => 'Redigerer oppsett';
	@override String get editingLayoutShort => 'Redigerer';
	@override String get revertLayout => 'Forkast endringer i oppsettet';
	@override String get done => 'Ferdig';
	@override String get layoutUnreadableTitle => 'Oppsettet kunne ikke leses';
	@override String get layoutUnreadableBody => 'Det lagrede oppsettet ditt kunne ikke leses, så standardoppsettet vises i stedet. Originalen blir ikke overskrevet før du velger å beholde dette.';
	@override String get layoutUnreadableAction => 'Bruk dette oppsettet';
	@override String panelRenderFailed({required Object panel}) => '${panel} kunne ikke vises';
	@override String panelOverCharacters({required Object panel, required Object max}) => '${panel} kunne ikke vises: det sendte flere enn ${max} tegn';
	@override String panelOverElements({required Object panel, required Object max}) => '${panel} kunne ikke vises: grafikken har flere enn ${max} elementer';
	@override String panelOverDepth({required Object panel, required Object max}) => '${panel} kunne ikke vises: grafikken er nøstet mer enn ${max} nivåer dypt';
	@override String panelNotArtwork({required Object panel}) => '${panel} kunne ikke vises: grafikken er ikke frittstående';
	@override String panelOverLayers({required Object panel, required Object max}) => '${panel} kunne ikke vises: scenen har flere enn ${max} lag';
	@override String panelOverControls({required Object panel, required Object max}) => '${panel} kunne ikke vises: scenen har flere enn ${max} kontroller';
	@override String panelOverItems({required Object panel, required Object max}) => '${panel} kunne ikke vises: en del av scenen har flere enn ${max} oppføringer';
	@override String panelOverStringLength({required Object panel, required Object max}) => '${panel} kunne ikke vises: en scenestreng er lengre enn ${max} tegn';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => '${panel} kunne ikke vises: oppsettet er nøstet mer enn ${max} nivåer dypt';
	@override String get panelRenderRetry => 'Prøv igjen';
	@override String get panelActionFailed => 'Panelhandlingen mislyktes. Prøv igjen.';
	@override late final _Translations$operation$layout$panels$nb panels = _Translations$operation$layout$panels$nb._(_root);
	@override String get htmlPanelUnsupported => 'Dette panelet trenger en nettvisning, som denne plattformen ikke har';
	@override String get htmlPanelUnsupportedOnWeb => 'Dette panelet trenger en sandkasse som nettversjonen ikke kan tilby';
}

// Path: operation.export
class _Translations$operation$export$nb extends Translations$operation$export$en {
	_Translations$operation$export$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Operasjonseksport';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Operasjonseksport: ${n} QSO',
		other: 'Operasjonseksport: ${n} QSOer',
	);
	@override String get logTitle => 'Loggeksport';
	@override String get chaseTitle => 'Jakteksport';
	@override String get filesTitle => 'Fileksport';
	@override String get cloudSync => 'Ham2K-skysynkronisering';
	@override String get syncNow => 'Synkroniser nå';
	@override String get syncOff => 'Synkronisering er av';
	@override String syncFailed({required Object error}) => 'Synkronisering mislyktes: ${error}';
	@override String get syncNotRun => 'Synkroniseringen ble ikke kjørt. Sjekk Ham2K-skysynkronisering i Innstillinger.';
	@override String get syncedOperation => 'Operasjonen er synkronisert';
	@override String get unsyncedOperation => 'Operasjonen har usynkroniserte endringer';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO i denne operasjonen',
		other: '${n} QSOer i denne operasjonen',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO skal eksporteres',
		other: '${n} QSOer skal eksporteres',
	);
	@override String get progressTitle => 'Eksporterer';
	@override String progressCount({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${done} av ${n} QSO',
		other: '${done} av ${n} QSOer',
	);
	@override String qsosSynced({required Object total}) => 'Alle ${total} QSOene er synkronisert';
	@override String qsosPending({required Object pending, required Object total}) => '${pending} av ${total} QSOer venter på synkronisering';
	@override String eventsSynced({required Object total}) => '${total} hendelsesmarkører synkronisert';
	@override String eventsPending({required Object pending, required Object total}) => '${pending} av ${total} hendelsesmarkører venter';
	@override String get loading => 'Laster eksportalternativer…';
	@override String get noOptions => 'Ingen eksportformater tilgjengelige (holder utvidelsene fortsatt på å starte?)';
	@override String get nothingLogged => 'Ingenting å eksportere ennå — denne operasjonen har ingen QSOer.';
	@override String get share => 'Del';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Lagre ${n} fil',
		other: 'Lagre ${n} filer',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Del ${n} fil',
		other: 'Del ${n} filer',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Eksporter ${n} fil',
		other: 'Eksporter ${n} filer',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Last ned ${n} fil',
		other: 'Last ned ${n} filer',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Lagre ${n} samlet fil',
		other: 'Lagre ${n} samlede filer',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Lagre ${n} fil',
		other: 'Lagre alle ${n} filene',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Del ${n} samlet fil',
		other: 'Del ${n} samlede filer',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Del ${n} fil',
		other: 'Del alle ${n} filene',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Eksporter ${n} samlet fil',
		other: 'Eksporter ${n} samlede filer',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Eksporter ${n} fil',
		other: 'Eksporter alle ${n} filene',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Last ned ${n} samlet fil',
		other: 'Last ned ${n} samlede filer',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Last ned ${n} fil',
		other: 'Last ned alle ${n} filene',
	);
	@override String saveOne({required Object name}) => 'Lagre ${name}';
	@override String shareOne({required Object name}) => 'Del ${name}';
	@override String exportOne({required Object name}) => 'Eksporter ${name}';
	@override String downloadOne({required Object name}) => 'Last ned ${name}';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Legg ${n} fil i Stash',
		other: 'Legg ${n} filer i Stash',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Legg ${n} samlet fil i Stash',
		other: 'Legg ${n} samlede filer i Stash',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Legg ${n} fil i Stash',
		other: 'Legg alle ${n} filene i Stash',
	);
	@override String get settingsButton => 'Eksportinnstillinger';
	@override String get settingsTitle => 'Eksportinnstillinger';
	@override late final _Translations$operation$export$compactFileNames$nb compactFileNames = _Translations$operation$export$compactFileNames$nb._(_root);
	@override late final _Translations$operation$export$includePrivateData$nb includePrivateData = _Translations$operation$export$includePrivateData$nb._(_root);
	@override String get resultTitle => 'Eksport fullført';
	@override String get resultFailedTitle => 'Eksport mislyktes';
	@override String get resultPartialTitle => 'Eksport ufullstendig';
	@override String get replaceTitle => 'Erstatte eksisterende filer?';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${names} finnes allerede i denne mappen. Erstatte den?',
		other: '${count} av disse filene finnes allerede i denne mappen: ${names}. Erstatte dem?',
	);
	@override String get replaceConfirm => 'Erstatt';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Denne filen kunne ikke opprettes:',
		other: 'Disse filene kunne ikke opprettes:',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} fil eksportert til ${path}',
		other: '${n} filer eksportert til ${path}',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} fil eksportert: ${path}',
		other: '${n} filer eksportert: ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} fil delt',
		other: '${n} filer delt',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} fil lastet ned',
		other: '${n} filer lastet ned',
	);
	@override String exportFailed({required Object error}) => 'Eksport mislyktes: ${error}';
	@override late final _Translations$operation$export$stash$nb stash = _Translations$operation$export$stash$nb._(_root);
	@override late final _Translations$operation$export$push$nb push = _Translations$operation$export$push$nb._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$nb extends Translations$operation$spots$en {
	_Translations$operation$spots$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Ingen spots samsvarer med filtrene dine';
	@override String get disabledNoLocal => 'Spots deaktivert for denne operasjonen, ingen manuelle oppføringer';
	@override String get disabledLocalOff => 'Spots deaktivert for denne operasjonen, aktiver Lokale spots i Innstillinger › Spotting';
	@override String error({required Object error}) => 'Kunne ikke laste spots: ${error}';
	@override String get unknownBand => 'Annet';
	@override String get auto => 'Automatisk';
	@override String autoValue({required Object value}) => 'Automatisk (for øyeblikket ${value})';
	@override String valueAuto({required Object value}) => '${value} (auto)';
	@override String get any => 'Alle';
	@override String get allBands => 'Alle bånd';
	@override String get allModes => 'Alle moduser';
	@override String get phoneAndCw => 'Telefoni og CW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} spot',
		other: '${count} spots',
	);
	@override String spotsCountFiltered({required Object count, required Object total}) => 'Viser ${count} av ${total} spots';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Oppdater for å se ${count} oppdatering',
		other: 'Oppdater for å se ${count} oppdateringer',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} minutter';
	@override String get callsOfNote => 'Kjente kallesignaler';
	@override String get yourSpots => 'Dine spots';
	@override String get picks => 'Assistentenes valg';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} spot skjult av ${names}',
		other: '${count} spots skjult av ${names}',
	);
	@override String get showHidden => 'Vis';
	@override String get hideHidden => 'Skjul';
	@override String get allSpots => 'Alle spots';
	@override late final _Translations$operation$spots$continents$nb continents = _Translations$operation$spots$continents$nb._(_root);
	@override late final _Translations$operation$spots$filters$nb filters = _Translations$operation$spots$filters$nb._(_root);
	@override String get unavailableTitle => 'Spots utilgjengelige';
	@override String unavailableText({required Object sources}) => '${sources} svarte ikke.';
	@override String get failedTitle => 'Feil fra spot-kilde';
	@override String failedText({required Object sources}) => '${sources} returnerte en feil.';
	@override String get slideLogIt => 'Logg den';
	@override String get slideIgnore => 'Ignorer';
	@override String get slideRestore => 'Gjenopprett';
	@override late final _Translations$operation$spots$logConflict$nb logConflict = _Translations$operation$spots$logConflict$nb._(_root);
}

// Path: operation.import
class _Translations$operation$import$nb extends Translations$operation$import$en {
	_Translations$operation$import$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => 'Integrasjoner';
	@override String integrationSettingsButton({required Object title}) => 'Innstillinger for ${title}';
	@override String get manageIntegrationExtensions => 'Administrer integrasjonsutvidelsene dine…';
	@override String get importAdifAction => 'Importer QSOer fra ADIF';
	@override String get protocolStatusReceiving => 'Mottar data';
	@override String get protocolStatusNoData => 'Ingen data mottatt nylig';
	@override String protocolBindError({required Object error}) => 'Kunne ikke begynne å lytte: ${error}';
	@override String get protocolPortShared => 'Porten brukes av en annen app';
	@override String captureFailed({required Object error}) => 'Innkommende QSOer kunne ikke lagres og forsøkes på nytt: ${error}';
	@override String listenFor({required Object program}) => 'Lytt etter ${program}';
	@override String listenerOffer({required Object program}) => 'Installer utvidelsen for å fange opp QSOene som ${program} logger';
	@override String get heardSectionTitle => 'Lytter etter QSOer';
	@override String get senderThisComputer => 'Denne datamaskinen';
	@override String get senderNetwork => 'Nettverket';
	@override String get senderNothingHeard => 'Ingenting ennå';
	@override String senderComputer({required Object name, required Object address}) => '${name} (${address})';
	@override String get thisDeviceNoAddress => '(denne datamaskinen er ikke på noe nettverk)';
	@override String senderApps({required Object apps, required Object address}) => '${apps} på ${address}';
	@override String senderAppsThisComputer({required Object apps}) => '${apps} på denne datamaskinen';
	@override String senderAppsNetwork({required Object apps}) => '${apps} på nettverket';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} QSO lagt til',
		other: '${count} QSOer lagt til',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} QSO venter',
		other: '${count} QSOer venter',
	);
	@override String get senderAddToOperation => 'Legg til i operasjonen';
	@override String get senderAddToChasing => 'Legg til i Jakt';
	@override String get senderStopAdding => 'Slutt å legge til';
	@override String stationMismatch({required Object call}) => 'Logget som ${call}, ikke stasjonen til denne operasjonen';
	@override String stationMismatchChasing({required Object call}) => 'Logget som ${call}, ikke jaktstasjonen';
	@override String get discardAction => 'Forkast';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} ny QSO fra ${programs}',
		other: '${count} nye QSOer fra ${programs}',
	);
	@override String get gapDialogTitle => 'Ta med tidligere QSOer?';
	@override String gapDialogBody({required Object count}) => '${count} QSOer til ble fanget opp tidligere, før et opphold i dataene. Ta med dem også?';
	@override String get gapDialogRecentOnly => 'Bare de nyeste';
	@override String gapDialogIncludeAll({required Object count}) => 'Ta med alle ${count}';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$nb extends Translations$map$outlineIssue$en {
	_Translations$map$outlineIssue$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get link => 'Feil?';
	@override String get title => 'Rapporter en feil i et omriss';
	@override String get reference => 'Hvilket omriss';
	@override String get severity => 'Hvor ille er det?';
	@override String get minor => 'Liten detalj';
	@override String get major => 'Stor feil';
	@override String get explanation => 'Hva er galt med det?';
	@override String get explanationHint => 'Hva som er feil i omrisset, og hvor';
	@override String get send => 'Send';
	@override String get sending => 'Sender rapporten din — takk';
	@override String get copy => 'Kopier rapport';
	@override String get notSent => 'Kunne ikke sende rapporten';
	@override String get copied => 'Rapport kopiert';
	@override String get notCopied => 'Kunne ikke kopiere rapporten';
}

// Path: map.postcard
class _Translations$map$postcard$nb extends Translations$map$postcard$en {
	_Translations$map$postcard$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get button => 'Operasjonspostkort';
	@override String title({required Object title}) => 'Postkort for ${title}';
	@override String get portrait => 'Stående';
	@override String get landscape => 'Liggende';
	@override String get square => 'Kvadratisk';
	@override String get save => 'Lagre…';
	@override String get download => 'Last ned';
	@override String get share => 'Del';
	@override String get copy => 'Kopier';
	@override String get copied => 'Kopiert til utklippstavlen';
	@override String saved({required Object path}) => 'Lagret i ${path}';
	@override String downloaded({required Object name}) => 'Lastet ned ${name}';
	@override String savedMany({required Object count, required Object path}) => 'Lagret ${count} bilder i ${path}';
	@override String savedFiles({required Object names}) => 'Lagret ${names}';
	@override String savePartial({required Object error, required Object names}) => '${error} — ${names} var allerede lagret';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${error} — den første siden var allerede lagret',
		other: '${error} — de første ${count} sidene var allerede lagret',
	);
	@override String get saveToPhotos => 'Lagre i Bilder';
	@override String get saveToGallery => 'Lagre i Galleri';
	@override String get saveToFiles => 'Lagre i Filer…';
	@override String get savedToPhotos => 'Lagret i Bilder';
	@override String savedManyToPhotos({required Object count}) => 'Lagret ${count} bilder i Bilder';
	@override String get savedToGallery => 'Lagret i galleriet';
	@override String savedManyToGallery({required Object count}) => 'Lagret ${count} bilder i galleriet';
	@override String get photosDenied => 'Tilgang til Bilder er slått av for denne appen — tillat Legg kun til bilder i Innstillinger';
	@override String get photosRestricted => 'Å legge til i Bilder er begrenset på denne enheten, av Skjermtid eller en enhetsprofil';
	@override String downloadedMany({required Object count}) => 'Laster ned ${count} bilder — tillat dem hvis nettleseren spør';
	@override String get mapLeftOut => 'Kartet ble ikke lastet, så det ble utelatt';
	@override String withMapLeftOut({required Object outcome}) => '${outcome} — kartet ble ikke lastet, så det ble utelatt';
	@override String continued({required Object title}) => '${title} (fortsettelse)';
	@override String get previousPage => 'Forrige side';
	@override String get nextPage => 'Neste side';
	@override String pageOf({required Object page, required Object count}) => 'Side ${page} av ${count}';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} Q',
		other: '${count} Q',
	);
	@override String get options => 'Postkortalternativer';
	@override String get bandLegend => 'Vis båndforklaring';
	@override String get grayline => 'Vis grålinjen';
	@override String get sectionsAndOrder => 'Sammendragsseksjoner og rekkefølge';
	@override String get sectionDays => 'Hver dag';
	@override String get reset => 'Nullstill';
	@override String failed({required Object error}) => 'Kunne ikke lage postkortet: ${error}';
	@override String get mapNotReady => 'Kartet ble ikke ferdig lastet. Sjekk tilkoblingen og prøv igjen.';
	@override String saveFailed({required Object error}) => 'Kunne ikke lagre postkortet: ${error}';
	@override String get copyFailed => 'Utklippstavlen tok ikke imot bildet. Prøv igjen.';
	@override String get shareFailed => 'Kunne ikke dele postkortet. Prøv igjen.';
	@override String get fileName => 'postkort';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$nb extends Translations$activitiesView$gpsOrReference$en {
	_Translations$activitiesView$gpsOrReference$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hvilken plassering skal vi bruke?';
	@override String body({required Object distance, required Object ref}) => 'GPS-plasseringen din er ${distance} fra ${ref}';
	@override String refBody({required Object ref, required Object distance, required Object other}) => '${ref} er ${distance} fra ${other}';
	@override String get gps => 'GPS-plassering';
	@override String get currentGps => 'Nåværende GPS-plassering';
	@override String get liveGps => 'Live GPS-plassering';
	@override String liveGpsNow({required Object grid}) => '${grid} nå — oppdateres hvert 5. minutt';
	@override String get liveGpsFailed => 'Live GPS-plassering kunne ikke endres';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$nb extends Translations$loggingControls$info$en {
	_Translations$loggingControls$info$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'Ingen QSOer ennå… la oss gå på lufta!';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSOer';
	@override String qsosInTime({required Object count, required Object time}) => '${count} i ${time}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/t';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} i pause, ${active} aktiv)';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/dag';
	@override String sinceLast({required Object time}) => '${time} siden sist';
	@override String ratePer10({required Object rate}) => '${rate} Q/t for siste 10';
	@override String ratePer100({required Object rate}) => '${rate} Q/t for siste 100';
	@override String distanceTo({required Object distance}) => '${distance} til';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) til';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) til';
	@override String distanceAway({required Object distance}) => '${distance} unna';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) unna';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) unna';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer}: ${notice}';
	@override String get noticeDupe => 'Dupe!';
	@override String get noticeNewBand => 'Nytt bånd';
	@override String get noticeNewMode => 'Ny modus';
	@override String get noticeNewDXCC => 'Ny DXCC';
	@override String get noticeNewState => 'Ny stat';
	@override String get noticeNewProvince => 'Ny provins';
	@override String get noticeNewDay => 'Ny dag';
	@override String get noticeNewRef => 'Ny ref';
	@override String get noticeNewMult => 'Ny mult';
	@override String get noticeNewZone => 'Ny sone';
	@override String get noticeInvalidMode => 'Feil modus';
	@override String get noticeInvalidBand => 'Feil bånd';
	@override String get noticeInvalidCategory => 'Kan ikke kjøres';
	@override String get noticeOverTime => 'Tiden er ute';
	@override String get noticeWorkedBefore => 'Kjørt før';
	@override String get noticeNewPark => 'Ny park';
	@override String get noticeNewSection => 'Ny seksjon';
	@override String get noticeBonusStation => 'Bonusstasjon!';
	@override String get noticeMissingExchange => 'Ingen utveksling';
	@override String get noticeInvalidExchange => 'Ugyldig utveksling';
	@override String get noticeUnknownEvent => 'Ukjent arrangement';
	@override String get noticeIncompleteCall => 'Ufullstendig kallesignal — gir ikke poeng';
	@override String get noticeOurGrid => 'Angi vårt grid';
	@override String get noticeRareCounty => 'Sjeldent fylke!';
	@override String get noticeOurLocation => 'Angi vårt fylke';
	@override String get noticeShortGrid => 'Grid for kort';
}

// Path: qsoList.find
class _Translations$qsoList$find$nb extends Translations$qsoList$find$en {
	_Translations$qsoList$find$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'Finn i loggen (${shortcut})';
	@override String get menuItemNoShortcut => 'Finn i loggen';
	@override String get hint => 'QSO-nummer eller kallesignal';
	@override String get noMatches => 'Ingen treff';
	@override String get noOperationQsos => 'Ingen QSOer i denne operasjonen';
	@override String get noPeriodQsos => 'Ingen QSOer i denne perioden';
	@override String get outsideQsosOne => '1 QSO utenfor denne operasjonen';
	@override String outsideQsosOther({required Object count}) => '${count} QSOer utenfor denne operasjonen';
	@override String get pastQsosOne => '1 tidligere QSO';
	@override String pastQsosOther({required Object count}) => '${count} tidligere QSOer';
}

// Path: callInfo.history
class _Translations$callInfo$history$nb extends Translations$callInfo$history$en {
	_Translations$callInfo$history$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '${n} i løpet av de siste 7 dagene';
	@override String today({required Object n}) => '${n} i dag';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO',
		other: '${n} QSOer',
	);
}

// Path: settings.theme
class _Translations$settings$theme$nb extends Translations$settings$theme$en {
	_Translations$settings$theme$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tema';
	@override String get system => 'Følg systeminnstillingene';
	@override String get light => 'Lyst';
	@override String get dark => 'Mørkt';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$nb extends Translations$settings$themeDescription$en {
	_Translations$settings$themeDescription$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get system => 'Følger systeminnstillingene';
	@override String get light => 'Alltid i lys modus';
	@override String get dark => 'Alltid i mørk modus';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$nb extends Translations$settings$fontScaleOpts$en {
	_Translations$settings$fontScaleOpts$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => 'Minste--';
	@override String get smallestMinus => 'Minste-';
	@override String get smallest => 'Minste';
	@override String get smaller => 'Mindre';
	@override String get normal => 'Normal';
	@override String get larger => 'Større';
	@override String get largest => 'Største';
	@override String get largestPlus => 'Største+';
	@override String get largestPlusPlus => 'Største++';
}

// Path: settings.keepDeviceAwake
class _Translations$settings$keepDeviceAwake$nb extends Translations$settings$keepDeviceAwake$en {
	_Translations$settings$keepDeviceAwake$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hold enheten våken';
	@override String get descriptionOn => 'Holder enheten våken mens du er i loggingsvisningen eller en synkronisering pågår';
	@override String get descriptionOff => 'Går i dvale som vanlig';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$nb extends Translations$settings$layoutDensityOpts$en {
	_Translations$settings$layoutDensityOpts$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Automatisk';
	@override String get densest => 'Tettest';
	@override String get dense => 'Tett';
	@override String get normal => 'Normal';
	@override String get sparse => 'Luftig';
	@override String get sparsest => 'Luftigst';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$nb extends Translations$settings$distanceUnitsOpts$en {
	_Translations$settings$distanceUnitsOpts$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'Kilometer';
	@override String get miles => 'Miles';
}

// Path: settings.logging
class _Translations$settings$logging$nb extends Translations$settings$logging$en {
	_Translations$settings$logging$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logging';
	@override late final _Translations$settings$logging$leftieMode$nb leftieMode = _Translations$settings$logging$leftieMode$nb._(_root);
	@override late final _Translations$settings$logging$countryFlags$nb countryFlags = _Translations$settings$logging$countryFlags$nb._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$nb countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$nb._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$nb suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$nb._(_root);
	@override late final _Translations$settings$logging$showBearing$nb showBearing = _Translations$settings$logging$showBearing$nb._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$nb showReverseBearing = _Translations$settings$logging$showReverseBearing$nb._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$nb swapLoggingFields = _Translations$settings$logging$swapLoggingFields$nb._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$nb swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$nb._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$nb trackOpStyle = _Translations$settings$logging$trackOpStyle$nb._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$nb trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$nb._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$nb alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$nb._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$nb autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$nb._(_root);
	@override late final _Translations$settings$logging$defaultReport$nb defaultReport = _Translations$settings$logging$defaultReport$nb._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$nb defaultReportCW = _Translations$settings$logging$defaultReportCW$nb._(_root);
	@override String invalidReport({required Object example}) => 'Ikke en fullstendig rapport: oppgi en med sifre, som ${example}';
	@override late final _Translations$settings$logging$defaultReportFT8$nb defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$nb._(_root);
	@override late final _Translations$settings$logging$numbersRow$nb numbersRow = _Translations$settings$logging$numbersRow$nb._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$nb numbersRowExtra = _Translations$settings$logging$numbersRowExtra$nb._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$nb numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$nb._(_root);
	@override String get bands => 'Foretrukne bånd';
	@override String get modes => 'Foretrukne moduser';
}

// Path: settings.catServer
class _Translations$settings$catServer$nb extends Translations$settings$catServer$en {
	_Translations$settings$catServer$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT-server';
	@override String get description => 'La andre apper (WSJT-X, loggprogrammer osv.) styre radioen gjennom Ham2K Power Logger.';
	@override String get protocol => 'Protokoll';
	@override late final _Translations$settings$catServer$protocolOpts$nb protocolOpts = _Translations$settings$catServer$protocolOpts$nb._(_root);
	@override String get port => 'Port';
	@override String get openAccess => 'Åpen tilgang';
	@override String get openAccessOn => 'Alle datamaskiner på det lokale nettverket kan koble til.';
	@override String get openAccessOff => 'Bare apper på denne datamaskinen kan koble til.';
	@override String get allowTransmit => 'Tillat apper å sende';
	@override String allowTransmitOn({required Object minutes}) => 'Apper kan nøkle radioens PTT, i opptil ${minutes} minutter om gangen.';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'Apper på alle datamaskiner på det lokale nettverket kan nøkle radioens PTT, i opptil ${minutes} minutter om gangen.';
	@override String get allowTransmitOff => 'Apper kan ikke nøkle radioen. Bruk VOX eller appenes eget PTT-oppsett.';
	@override String get allowTransmitUnsupported => 'Hoved-VFO-radioen kan ikke nøkles fra Ham2K Power Logger, så apper kan ikke sende gjennom den.';
	@override String get off => 'Av.';
	@override String starting({required Object protocol}) => '${protocol}, starter…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol} på port ${port}. Tilkoblede klienter: ${clients}.';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol} på port ${port}, men ingen hoved-VFO-radio er tilkoblet.';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol} kan ikke lytte på port ${port}: ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol} kan ikke lytte på port ${port}: et annet program bruker den, ofte ${protocol} selv. Lukk det programmet eller velg en annen port.';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol} kan ikke lytte på port ${port}: denne datamaskinen tillater det ikke. Velg en port over 1024.';
	@override String stopped({required Object protocol, required Object port}) => '${protocol} sluttet å lytte på port ${port}. Prøver igjen…';
}

// Path: settings.cluster
class _Translations$settings$cluster$nb extends Translations$settings$cluster$en {
	_Translations$settings$cluster$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'DX-cluster';
	@override String get description => 'Serveren som utvidelser sender spots til og leser spots fra, innlogget som operatøren.';
	@override String get connect => 'Koble til cluster';
	@override String get connectOn => 'Utvidelser kobler til clusteret når de trenger det';
	@override String get connectOff => 'Ingenting kobler til clusteret';
	@override String get nodeFilters => 'Angi filtre på clusteret';
	@override String get nodeFiltersOn => 'Utvidelser snevrer inn hva clusteret sender deg, også for de andre clusterprogrammene dine';
	@override String get nodeFiltersOff => 'Clusteret sender alt som filtrene for kallesignalet ditt slipper gjennom';
	@override String get console => 'Vis konsoll';
	@override String get consoleDescription => 'Det clusteret sender, og et sted å skrive kommandoer';
	@override String get consoleTitle => 'Clusterkonsoll';
	@override String get consoleConnect => 'Koble til';
	@override String get consoleDisconnect => 'Koble fra';
	@override String get consoleCommand => 'Kommando';
	@override String get consoleEmpty => 'Ingenting ennå. Koble til, eller vent på at en utvidelse bruker clusteret.';
	@override String consoleRetry({required Object command}) => 'Sender igjen: ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => 'Ikke sendt: ${command} (${reason})';
	@override String get server => 'Clusterserver';
	@override String get selectServer => 'Velg server';
	@override String get serverOther => 'Annen';
	@override String serverOtherIncomplete({required Object node}) => 'Ingen vert oppgitt ennå, så spots går til ${node}';
	@override String get customHost => 'Server';
	@override String get customPort => 'Port';
	@override String get password => 'Passord';
	@override String get passwordDescription => 'Bare om nødvendig';
	@override String passwordStored({required Object node}) => 'Passord lagret for ${node}';
	@override String get scrollback => 'Linjer som beholdes';
	@override String scrollbackOpt({required Object count}) => '${count} linjer';
	@override String get connection => 'Tilkobling';
	@override String get statusIdle => 'Ikke tilkoblet. Kobler til når en utvidelse trenger det. Trykk for å teste.';
	@override String statusConnecting({required Object node}) => 'Kobler til ${node}…';
	@override String statusConnected({required Object node, required Object call}) => 'Tilkoblet ${node} som ${call}.';
	@override String statusFailed({required Object node, required Object reason}) => 'Kunne ikke koble til ${node}: ${reason}';
	@override String get statusUnsupported => 'Ikke tilgjengelig i nettversjonen.';
	@override String get statusOff => 'Av. Slå på Koble til cluster for å bruke den.';
	@override late final _Translations$settings$cluster$errors$nb errors = _Translations$settings$cluster$errors$nb._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$nb extends Translations$settings$spotting$en {
	_Translations$settings$spotting$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotting';
	@override String get respotInterval => 'Automatisk omspotting hvert';
	@override String minutes({required Object minutes}) => '${minutes} min';
	@override String get autoRespotByDefault => 'Automatisk omspotting som standard';
	@override String get autoRespotByDefaultOn => 'Slår på automatisk omspotting etter at en spot er lagt ut';
	@override String get autoRespotByDefaultOff => 'Krever at du selv slår på automatisk omspotting';
	@override String get pulseBeforeRespot => 'Pulsering før hver automatisk omspotting';
	@override String pulseBeforeRespotOn({required Object seconds}) => 'Spotting-brikken pulserer blått de siste ${seconds} sekundene før hver omspotting';
	@override String get pulseBeforeRespotOff => 'Ingen pulsering før automatisk omspotting';
	@override String get localSpots => 'Aktiver lokale spots';
	@override String get localSpotsDescription => 'Lagre kallesignaler du hører, i spot-listen';
	@override String get destinations => 'Destinasjoner';
	@override String get destinationAll => 'Alle spots';
	@override String get destinationQrvQrt => 'Bare QRV og QRT';
	@override String get destinationExceptAuto => 'Alle unntatt automatiske omspottinger';
	@override String get destinationNone => 'Ikke send spots';
}

// Path: settings.radio
class _Translations$settings$radio$nb extends Translations$settings$radio$en {
	_Translations$settings$radio$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT-styring';
	@override String get loggingAndCat => 'Logging og CAT';
	@override String get tuningSection => 'Avstemming';
	@override String get keyerSection => 'Keyer';
	@override String get servicesSection => 'Tjenester';
	@override String get stationConfigurationSection => 'Stasjonsoppsett';
	@override String get moreSettings => 'Flere innstillinger for stasjonsoppsett';
	@override late final _Translations$settings$radio$units$nb units = _Translations$settings$radio$units$nb._(_root);
	@override late final _Translations$settings$radio$pttKey$nb pttKey = _Translations$settings$radio$pttKey$nb._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$nb smartVfoSnap = _Translations$settings$radio$smartVfoSnap$nb._(_root);
	@override late final _Translations$settings$radio$snapDebounce$nb snapDebounce = _Translations$settings$radio$snapDebounce$nb._(_root);
	@override late final _Translations$settings$radio$snapLongMove$nb snapLongMove = _Translations$settings$radio$snapLongMove$nb._(_root);
	@override late final _Translations$settings$radio$snapMinMove$nb snapMinMove = _Translations$settings$radio$snapMinMove$nb._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$nb snapMinSpeed = _Translations$settings$radio$snapMinSpeed$nb._(_root);
	@override late final _Translations$settings$radio$enterSends$nb enterSends = _Translations$settings$radio$enterSends$nb._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$nb keyerSpeed = _Translations$settings$radio$keyerSpeed$nb._(_root);
	@override late final _Translations$settings$radio$cwMessages$nb cwMessages = _Translations$settings$radio$cwMessages$nb._(_root);
	@override late final _Translations$settings$radio$keyerControl$nb keyerControl = _Translations$settings$radio$keyerControl$nb._(_root);
	@override late final _Translations$settings$radio$voiceMessages$nb voiceMessages = _Translations$settings$radio$voiceMessages$nb._(_root);
	@override late final _Translations$settings$radio$voiceWords$nb voiceWords = _Translations$settings$radio$voiceWords$nb._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$nb avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$nb._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$nb zeroBeatRange = _Translations$settings$radio$zeroBeatRange$nb._(_root);
}

// Path: settings.help
class _Translations$settings$help$nb extends Translations$settings$help$en {
	_Translations$settings$help$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hjelp og ressurser';
	@override String get description => 'Fellesskap og brukerstøtte';
	@override String get forums => 'Ham2K-forum';
	@override String get forumsDescription => 'Finn hjelp, gi tilbakemelding, diskuter ideer…';
	@override String get chat => 'Ham2K-chat';
	@override String get chatDescription => 'Discord-serveren for nettfellesskapet vårt';
	@override String get youtube => 'Ham2K YouTube';
	@override String get youtubeDescription => 'Videoer og direktesendinger';
	@override String get instagram => 'Ham2K Instagram';
	@override String get instagramDescription => 'Fordi du ikke kan ha for mange bilder…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => 'Følg oss for nyheter og oppdateringer';
	@override String get contact => 'Kontakt oss';
	@override String get contactDescription => 'help@ham2k.com — men prøv forumet eller chatten først!';
}

// Path: settings.exports
class _Translations$settings$exports$nb extends Translations$settings$exports$en {
	_Translations$settings$exports$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Eksport og import';
	@override String get fileOptions => 'Alternativer for fileksport';
	@override String get services => 'Tjenester';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}: ${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$nb extends Translations$settings$assistants$en {
	_Translations$settings$assistants$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Assistenter';
	@override String get on => 'Følger med mens en operasjon er åpen';
	@override String get off => 'Av';
	@override String get connectedApps => 'Tilkoblede apper';
	@override String get connectedAppsHint => 'Agentapper på denne datamaskinen, som Claude eller Gemini, kan koble til Ham2K Power Logger gjennom kommandoen halo-mcp, med din godkjenning.';
	@override String get setupCommand => 'Kommandoen halo-mcp';
	@override String get setupClaudeCode => 'Legg til i Claude Code';
	@override String get setupOtherApps => 'Legg til i en annen agentapp';
	@override String get setupOtherAppsDescription => 'Kopierer mcpServers-oppføringen som Claude Desktop, Cursor, Gemini CLI og andre leser';
	@override String get setupCopied => 'Kopiert til utklippstavlen';
	@override String get setupNoCommand => 'Denne builden av Ham2K Power Logger inneholder ikke kommandoen halo-mcp.';
	@override String get setupMoveApp => 'Ham2K Power Logger kjører fra en midlertidig plassering. Flytt appen til Programmer-mappen og åpne den derfra for å sette opp en agentapp.';
	@override String connectedAppsPortInUse({required Object port}) => 'Et annet program bruker port ${port}, eller systemet har reservert den, så agentapper kan ikke koble til.';
	@override String connectedAppsCannotListen({required Object port}) => 'Ham2K Power Logger kunne ikke lytte på port ${port}, så agentapper kan ikke koble til. Appen fortsetter å prøve.';
	@override String get appWatch => 'Bare følge med';
	@override String get appChange => 'Følge med og gjøre endringer';
	@override String get appRemove => 'Fjern';
	@override String appConnected({required Object access}) => '${access} · tilkoblet nå';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}, startet av ${launcher}';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$nb extends Translations$settings$agentLink$en {
	_Translations$settings$agentLink$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => 'Tillate ${name}?';
	@override String body({required Object name}) => '${name} ber om å få bruke Ham2K Power Logger.';
	@override String bodyLauncher({required Object name, required Object launcher}) => '${name}, startet av ${launcher}, ber om å få bruke Ham2K Power Logger.';
	@override String get watch => 'Følge med';
	@override String get watchDetail => 'Lese operasjonene dine og QSOene i dem, spots, radioen og utstyret ditt, følge med på det du gjør mens du logger, og vise meldinger.';
	@override String get change => 'Gjøre endringer';
	@override String get changeDetail => 'Fylle ut QSOen, merke spots, styre radioen og utstyret, og endre innstillinger og oppsett.';
	@override String stoppedWaiting({required Object name}) => '${name} sluttet å vente. Hvis du tillater den, slipper den inn neste gang den kobler til.';
	@override String get warning => 'Tillat bare en app du har startet selv. Navnet er det appen selv oppgir, og du kan endre eller fjerne det den får gjøre, i Innstillinger, under Tilkoblede apper.';
	@override String get deny => 'Ikke tillat';
	@override String get allow => 'Tillat';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$nb extends Translations$settings$extensionSections$en {
	_Translations$settings$extensionSections$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get activities => 'Aktiviteter';
	@override String get hunting => 'Jakt';
	@override String get contests => 'Konkurranser';
	@override String get lookups => 'Oppslag';
	@override String get dashboard => 'Dashbord';
}

// Path: settings.map
class _Translations$settings$map$nb extends Translations$settings$map$en {
	_Translations$settings$map$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kart';
	@override late final _Translations$settings$map$style$nb style = _Translations$settings$map$style$nb._(_root);
	@override late final _Translations$settings$map$showCallsigns$nb showCallsigns = _Translations$settings$map$showCallsigns$nb._(_root);
	@override late final _Translations$settings$map$showGrayline$nb showGrayline = _Translations$settings$map$showGrayline$nb._(_root);
	@override late final _Translations$settings$map$movement$nb movement = _Translations$settings$map$movement$nb._(_root);
	@override late final _Translations$settings$map$framing$nb framing = _Translations$settings$map$framing$nb._(_root);
	@override late final _Translations$settings$map$styleOpts$nb styleOpts = _Translations$settings$map$styleOpts$nb._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$nb extends Translations$settings$integrations$en {
	_Translations$settings$integrations$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Integrasjoner';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$nb extends Translations$settings$linkSenders$en {
	_Translations$settings$linkSenders$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Lenker fra andre apper';
	@override String get unknownSender => 'Alle andre apper';
	@override String get allowed => 'Tillatt';
	@override String get denied => 'Avslått';
	@override String get remove => 'Fjern';
}

// Path: settings.privacy
class _Translations$settings$privacy$nb extends Translations$settings$privacy$en {
	_Translations$settings$privacy$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Personvern';
	@override late final _Translations$settings$privacy$shareAppData$nb shareAppData = _Translations$settings$privacy$shareAppData$nb._(_root);
	@override late final _Translations$settings$privacy$shareOpData$nb shareOpData = _Translations$settings$privacy$shareOpData$nb._(_root);
	@override String get privacyPolicy => 'Personvernpolicy';
	@override String get termsOfService => 'Tjenestevilkår';
}

// Path: settings.sync
class _Translations$settings$sync$nb extends Translations$settings$sync$en {
	_Translations$settings$sync$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Skysynkronisering';
	@override String get moreSettings => 'Flere synkroniseringsinnstillinger';
	@override String get enable => 'Aktiver synkronisering';
	@override String get deviceKey => 'Enhetsnøkkel';
}

// Path: settings.peers
class _Translations$settings$peers$nb extends Translations$settings$peers$en {
	_Translations$settings$peers$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Andre enheter';
	@override String get enable => 'Koble til andre enheter';
	@override String get enableDescription => 'Tillat deling av operasjoner, logging, CAT og GPS med andre enheter over det lokale nettverket';
	@override String get bleEnable => 'Koble til over Bluetooth';
	@override String get bleDescription => 'Bruk Bluetooth LE for å koble til selv om det ikke finnes noe lokalt nettverk';
	@override String get thisDevice => 'Denne enheten';
	@override String get deviceName => 'Navn';
	@override String get deviceNameHint => 'Hvordan denne enheten vises for andre enheter';
	@override String get pairedDevices => 'Koblede enheter';
	@override String get noPairedDevices => 'Ingen koblede enheter ennå. Slå på dette på en annen enhet på dette nettverket for å koble dem sammen.';
	@override String deviceListProblem({required Object error}) => 'Kan ikke lese de koblede enhetene dine: ${error}';
	@override String get nearby => 'I nærheten';
	@override String get connected => 'Tilkoblet';
	@override String get viaBluetooth => 'via Bluetooth';
	@override String get connecting => 'Kobler til…';
	@override String get syncing => 'Synkroniserer…';
	@override String get waitingForThem => 'Venter på den andre enheten';
	@override String get notConnected => 'Ikke tilkoblet';
	@override String get wantsToPair => 'vil dele denne operasjonen';
	@override String get allow => 'Tillat';
	@override String get link => 'Koble';
	@override String get reject => 'Avvis';
	@override String get forget => 'Glem';
	@override String forgetTitle({required Object name}) => 'Glemme ${name}?';
	@override String get forgetBody => 'Den slutter å synkronisere med denne enheten. Du kan tillate den igjen senere, og kontakter som allerede er logget, beholdes.';
	@override String pairTitle({required Object name}) => 'Koble sammen med ${name}';
	@override String get pairBody => 'Denne enheten er på det lokale nettverket ditt og vil koble til.';
	@override String get pairBodyBle => 'Denne enheten er i nærheten og vil koble til over Bluetooth LE.';
	@override String get pairIdLabel => 'Enhets-ID';
	@override String get pairWarning => 'Koble bare sammen med enheter du kjenner igjen. Alle enheter på dette nettverket kan sende en forespørsel.';
	@override String get pairWarningBle => 'Koble bare sammen med enheter du kjenner igjen. Alle enheter i nærheten kan sende en forespørsel.';
	@override String problem({required Object error}) => 'Kan ikke nå det lokale nettverket: ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth: ${error}';
	@override String statusConnected({required Object device}) => 'Tilkoblet ${device}';
	@override String statusLost({required Object device}) => 'Mistet tilkoblingen til ${device}';
	@override String statusLeft({required Object device}) => '${device} koblet fra';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '1 kontakt fra ${device} kunne ikke lagres her. Den ble hoppet over, slik at resten av loggen kunne synkroniseres.',
		other: '${formatted} kontakter fra ${device} kunne ikke lagres her. De ble hoppet over, slik at resten av loggen kunne synkroniseres.',
	);
	@override String statusPerma({required Object connected, required Object linked}) => 'Andre enheter: ${connected} av ${linked} tilkoblet';
	@override String get screenEnable => 'Del skjermer og vinduer';
	@override String get screenDescription => 'Tillat andre enheter å vise skjermer eller vinduer fra denne datamaskinen';
	@override String get screenSources => 'Skjermer og vinduer';
	@override String get screenRefresh => 'Oppdater listen';
	@override String get screenUnsupportedPlatform => 'Denne enheten kan ikke dele skjermen sin. macOS kan det; alle enheter kan vise en skjerm som deles av en annen.';
	@override String get screenUnsupportedVersion => 'Skjermdeling krever macOS 12.3 eller nyere. Denne enheten kan likevel vise en skjerm som deles av en annen.';
	@override String get screenNeedsPermission => 'macOS trenger tillatelsen din til å ta opp skjermen før denne appen kan dele en.';
	@override String get screenGrantPermission => 'Be om tillatelse';
	@override String get screenRelaunchAfterGranting => 'Tillat det i Systeminnstillinger under Personvern og sikkerhet → Skjermopptak, og avslutt og åpne denne appen på nytt — macOS forteller bare en app om endringen neste gang den starter.';
	@override String screenProblem({required Object error}) => 'Skjermdeling: ${error}';
	@override String get screenChooseTitle => 'Velg hva som skal deles';
	@override String get screenChooseButton => 'Velg hva som skal deles…';
	@override String get screenTabScreens => 'Skjermer';
	@override String get screenTabApps => 'Apper';
	@override String get screenTabWindows => 'Vinduer';
	@override String get screenTabEmpty => 'Fant ingenting av denne typen.';
	@override String get screenSharedSummaryNone => 'Ingenting valgt ennå.';
	@override String get screenThisDevice => 'Denne enheten';
	@override String screenSharedTo({required Object devices}) => 'Vises på ${devices}';
	@override String get screenSharedToNobody => 'Vises ikke';
	@override String screenStopSharing({required Object name}) => 'Slutt å dele ${name}';
}

// Path: settings.supporter
class _Translations$settings$supporter$nb extends Translations$settings$supporter$en {
	_Translations$settings$supporter$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} er en støttespiller for Ham2K';
	@override String couldBeSupporter({required Object call}) => '${call} kunne være en støttespiller for Ham2K';
	@override String get contribute => 'Bidra';
	@override String badge({required Object year}) => 'Støttespillermerke ${year}';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$nb extends Translations$settings$syncPanel$en {
	_Translations$settings$syncPanel$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'Abonnement';
	@override String get subscribe => 'Abonner';
	@override String get subscribeDescription => 'Gratisplanen synkroniserer de siste 7 dagene dine mellom to enheter med begrenset hastighet. Et abonnement synkroniserer alle operasjonene dine mellom alle enhetene dine med full hastighet.';
	@override String get subscribed => 'Abonnerer';
	@override String get subscribedDescription => 'Takk for at du abonnerer! Alt synkroniseres med full hastighet mellom alle enhetene dine. Trykk for å administrere.';
	@override String get purchasePending => 'Fullfør kjøpet i nettleseren. Det vises her når det er gjennomført.';
	@override String subscriptionRefused({required Object error}) => 'Synkroniseringsserveren godtok ikke abonnementet: ${error}';
	@override String get purchaseUnavailable => 'Kjøp går til synkroniseringskontoen din, og den kunne ikke nås. Prøv igjen når du er på nett.';
	@override String get manageUnavailable => 'Administrasjonssiden for abonnementet ditt kan ikke åpnes akkurat nå. Et abonnement som er kjøpt på en telefon, administreres i appbutikken på den telefonen.';
	@override String get configuration => 'Synkroniseringskonfigurasjon';
	@override String get enableTitle => 'Synkroniser med Ham2K Log Filer';
	@override String get enabledDescription => 'Sikkerhetskopierer og synkroniserer loggen din mellom enheter';
	@override String get disabledDescription => 'Av — blir bare på denne enheten';
	@override String get syncing => 'Synkroniserer';
	@override String get account => 'Konto';
	@override String get refresh => 'Oppdater';
	@override String get switchAccounts => 'Bytt konto';
	@override String get switchAccountsDescription => 'Koble denne enheten til en annen konto med QR-kode eller e-post';
	@override String get connectionRequests => 'Tilkoblingsforespørsler';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'En enhet venter på å bli koblet til denne kontoen',
		other: '${n} enheter venter på å bli koblet til denne kontoen',
	);
	@override String get accountEmailTitle => 'E-post for kontoen';
	@override String accountEmailSent({required Object email}) => 'Bekreftelse sendt til ${email}. Åpne lenken der for å fullføre endringen.';
	@override String get resendConfirmation => 'Send bekreftelses-e-post på nytt';
	@override String resendConfirmationDescription({required Object email}) => 'Venter på ${email}';
	@override String accountEmailResent({required Object email}) => 'Sendt på nytt til ${email}.';
	@override String get deviceLinked => 'Den enheten er nå koblet til denne kontoen.';
	@override String get checking => 'Sjekker…';
	@override String get notLinked => 'Ikke koblet til ennå';
	@override String linkedAccount({required Object account, required Object id}) => '${account} (#${id})';
	@override String get replaceDialogTitle => 'Erstatt lokale data?';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} operasjon',
		other: '${n} operasjoner',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO',
		other: '${n} QSOer',
	);
	@override String get counts => 'Synkroniserte data';
	@override String countsLocal({required Object qsos, required Object operations}) => 'Denne enheten: ${qsos} · ${operations}';
	@override String countsPending({required Object items}) => 'Venter på opplasting: ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'Denne enheten: sjekker…';
	@override String get countsServerChecking => 'Server: sjekker…';
	@override String get countsServerUnavailable => 'Server: ikke tilgjengelig';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'Dette sikkerhetskopierer og fjerner ${operations} og ${qsos} fra denne enheten, og laster deretter ned kontoens data i stedet. Sikkerhetskopien blir liggende i databasen på denne enheten.';
	@override String get replace => 'Erstatt';
	@override String get pendingBannerTitle => 'Ny Ham2K Log Filer-konto oppdaget';
	@override String get pendingBannerBody => 'Behold de eksisterende operasjonene og QSOene på denne enheten og kombiner dem med kontoen, eller erstatt dem med kontoens data (en sikkerhetskopi blir uansett liggende på denne enheten).';
	@override String get combine => 'Kombiner';
	@override String get authIssueTitle => 'Synkroniseringen kan ikke koble til';
	@override String get authIssueText => 'Ham2K Log Filer avviser stadig denne enheten. Sjekk kallesignalet ditt i synkroniseringsinnstillingene.';
	@override String stuckTitle({required Object time}) => 'Loggen er ikke sikkerhetskopiert siden ${time}';
	@override String get stuckText => 'Synkroniseringen mislykkes stadig. Det du logger, blir liggende på denne enheten til den kommer gjennom.';
	@override String get openSettings => 'Åpne synkroniseringsinnstillinger';
}

// Path: settings.accounts
class _Translations$settings$accounts$nb extends Translations$settings$accounts$en {
	_Translations$settings$accounts$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kontoer, tjenester og datakilder';
	@override String get none => 'Ingen aktive utvidelser med kontoer';
	@override String get notConfigured => 'Ikke konfigurert';
	@override String get connected => 'Tilkoblet';
	@override String get cancelLogin => 'Avbryt innlogging';
	@override String get openInBrowser => 'Åpne i nettleser';
	@override String loggedInAs({required Object identity}) => 'Logget inn som ${identity}';
	@override String get pressSaveToKeep => 'Trykk på Lagre for å beholde denne kontoen tilkoblet.';
	@override String connectedTo({required Object label}) => 'Koblet til ${label}';
	@override String get connect => 'Koble';
	@override String signsInAt({required Object host, required Object extension}) => 'Logger inn hos ${host}, for ${extension}';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'Denne innloggingen er registrert på ${owner}, så ${extension} kan ikke bruke den';
	@override String oauthAnsweredByAnother({required Object extension}) => 'En annen tjeneste svarte på innloggingen til ${extension}, så den ble stoppet';
	@override String get disconnect => 'Koble fra';
	@override String get connectedAs => 'Tilkoblet som';
	@override String get test => 'Test';
	@override String get chooseFile => 'Velg fil…';
	@override String get removeFile => 'Fjern';
	@override String get noFileChosen => 'Ingen fil valgt';
	@override String get fileChosen => 'Fil valgt';
	@override String fileTooLarge({required Object name, required Object size}) => '${name} er for stor: denne kontoen tar en fil på opptil ${size} KB';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name} er for stor: denne kontoen tar en fil på opptil ${size} byte';
	@override String fileUnreadable({required Object error}) => 'Kunne ikke lese den filen: ${error}';
	@override String fileEmpty({required Object name}) => '${name} er tom';
	@override String get certificatePassword => 'Passord for denne sertifikatfilen';
	@override String certificateWrongPassword({required Object name}) => 'Passordet åpner ikke ${name}';
	@override String certificateNoKey({required Object name}) => '${name} inneholder ingen privat nøkkel og kan derfor ikke signere. Lagre sertifikatet på nytt, sammen med nøkkelen';
	@override String certificateNotPkcs12({required Object name}) => '${name} er ikke en sertifikatfil (.p12)';
	@override String certificateUnsupported({required Object name}) => '${name} inneholder et sertifikat denne appen ikke kan signere med';
	@override String certificateNotOnDevice({required Object name}) => 'Denne enheten har ingen nøkkel for ${name}. Velg filen på nytt for å signere herfra';
	@override String saveFailed({required Object error}) => 'Lagring mislyktes: ${error}';
	@override String loginFailed({required Object error}) => 'Innlogging mislyktes: ${error}';
	@override String get lookupFailed => 'Kontoer er utilgjengelige akkurat nå — prøv igjen om et øyeblikk';
	@override String get browserLoginTitle => 'Fullfør innloggingen i nettleseren';
	@override String get relayLoginWaiting => 'Venter på at du fullfører innloggingen — dette fortsetter automatisk når du er ferdig.';
	@override String get loginNoResponse => 'Innloggingen har ikke svart denne enheten ennå. Hvis du allerede er ferdig i nettleseren, avbryt og prøv å koble til på nytt.';
	@override String get relayLoginNotOpened => 'Ham2K Power Logger kunne ikke åpne nettleseren din automatisk. Bruk knappen nedenfor for å åpne innloggingssiden selv.';
	@override String get relayLoginUnavailable => 'Kunne ikke nå synkroniseringsserveren som trengs for å fullføre denne innloggingen. Sjekk tilkoblingen din og prøv igjen.';
	@override String get loginIncompleteResponse => 'Det innloggingsforsøket ble ikke fullført riktig. Vennligst prøv å koble til på nytt.';
	@override String tokenExchangeFailed({required Object status}) => 'innloggingstjenesten ville ikke veksle inn koden (HTTP ${status})';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'innloggingstjenesten ville ikke veksle inn koden (HTTP ${status}: ${code})';
	@override String get tokenReplyUnreadable => 'innloggingstjenesten svarte uten tokenene';
	@override String get noKeyringTitle => 'Kontoinnlogginger kan ikke lagres';
	@override String get noKeyringText => 'Ham2K Power Logger får ikke kontakt med en nøkkelringtjeneste på denne datamaskinen, så kontoinnlogginger kan ikke lagres eller leses — tilkobling av en konto vil mislykkes til dette er ordnet. Installer og start **gnome-keyring**, **KWallet** eller **KeePassXC**, eller lås opp nøkkelringen du allerede har, og start deretter på nytt. Logging, eksport og datafiler påvirkes ikke; loggsynkronisering er av så lenge dette varer.';
	@override String get noKeyringInline => 'Innlogginger kan ikke lagres: nøkkelringen på denne datamaskinen kan ikke nås. Installer og start gnome-keyring, KWallet eller KeePassXC, eller lås opp den du har.';
	@override String get noSecureStorageInline => 'Innlogginger kan ikke lagres: den sikre lagringen på denne datamaskinen kan ikke nås.';
}

// Path: settings.station
class _Translations$settings$station$nb extends Translations$settings$station$en {
	_Translations$settings$station$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stasjonsoppsett og CAT-styring';
	@override String get none => 'Ikke noe utstyr konfigurert';
	@override String get add => 'Legg til';
	@override String get addTitle => 'Legg til utstyr';
	@override String get searchHint => 'Søk etter utstyr';
	@override String get noMatches => 'Ingen treff';
	@override String get detectedEquipment => 'Oppdaget utstyr';
	@override String discoveryUnavailable({required Object error}) => 'Kan ikke lytte etter radioer: ${error}';
	@override String get edit => 'Rediger utstyr';
	@override String get name => 'Navn';
	@override String get nameDescription => 'Hva du kaller det — "Venstre radio". Valgfritt.';
	@override String get transport => 'Tilkobling';
	@override String get transportOther => 'Annet…';
	@override String get speExpertNotes => '- **Lukk SPEs Term-program først.** Porten på forsterkeren tar ett program om gangen, og USB- og RS-232-portene kan ikke brukes samtidig.\n- **Slå på holder forsterkeren på.** Det setter portens DTR-linje høy og holder den høy, slik SPEs eget program gjør, og denne forsterkeren husker det, så linjen settes høy igjen ved hver tilkobling. Så lenge den er høy, kan ikke forsterkerens egen strømbryter slå den av. Slå av setter linjen lav og slår av forsterkeren. Å avslutte appen eller trekke ut kabelen kan også slå den av.\n- **Forsterkeren velger bånd selv** ut fra radioens CAT- eller bånddata, slik den gjør uten appen. Bånd ned og Bånd opp flytter den bare ett trinn for hånd.';
	@override String get serialTcpNotes => 'En nettverksbasert seriebro (ser2net, en seriell enhetsserver, socat) gjør utstyrets serieport tilgjengelig på en TCP-socket, og appen snakker med utstyret gjennom broen som gjennom en kabel. Oppgi broens adresse og port, ikke utstyrets.\n\n- **Kun råmodus.** En bro i telnet- eller RFC 2217-modus legger sine egne byte inn i datastrømmen, og utstyret leser dem som søppel. I ser2net setter du tilkoblingens accepter til ren `tcp`, uten `telnet`.\n- **Broen bestemmer hastigheten**, og den må samsvare med utstyrets egen hastighet, som med en kabel. Sett Hastighet under Avanserte innstillinger til det samme, så appen tilpasser tempoet til den linjen. En linje utstyret trenger holdt høy, som RTS på en Kenwood eller DTR på en SPE-forsterker, er det også broen som må holde: appen kan ikke styre den.\n- **Én klient om gangen.** De fleste broer tar én tilkobling per port og legger straks på for alle andre. Tilkoblingen mislykkes da med broens begrunnelse, eller, når broen ikke gir noen, med beskjed om at noe annet kanskje har porten, for eksempel et loggprogram, WSJT-X eller rigctld på stasjonen.\n- **Appen venter et halvt sekund etter tilkobling** før den sender noe, mens broen åpner serieporten: en bro forkaster det som kommer før det.';
	@override String get serialTcpBaudRateDescription => 'Hastigheten broen kjører radioens serieport med: radioens CAT-hastighet. Det er broens egen innstilling som bestemmer den; dette forteller appen hvor rask den linjen er.';
	@override String get moreBand => 'Mer';
	@override String get host => 'Adresse';
	@override String get hostDescription => 'Radioens vertsnavn eller IP-adresse på nettverket ditt.';
	@override String get port => 'Port';
	@override String get hostRequired => 'En adresse er påkrevd';
	@override String get portInvalid => 'Porten må være mellom 1 og 65535';
	@override String get listenPort => 'Lytt på port';
	@override String get listenPortDescription => 'Porten som appen som deler GPS-en, er satt til å sende til.';
	@override String listeningOn({required Object port}) => 'Lytter på port ${port}';
	@override String get connect => 'Koble til';
	@override String get disconnect => 'Koble fra';
	@override String get stopConnecting => 'Stopp tilkobling';
	@override String get remove => 'Fjern';
	@override String removeTitle({required Object name}) => 'Fjerne ${name}?';
	@override String get removeMessage => 'Dette fjerner det bare fra appen. Utstyrets egne innstillinger forblir som de er.';
	@override String unknownType({required Object typeKey}) => 'Ukjent utstyrstype "${typeKey}"';
	@override String get report => 'Rapporter';
	@override String get reportTitle => 'Rapporter denne radioen';
	@override String get reportIntro => 'Fortell oss hvilken radio dette egentlig er, og hvordan det gikk. Rapporten din blir et kort som Ham2K-teamet leser, og det du skriver om hvordan du fikk den til å virke, kan komme til å hjelpe neste operatør med samme rigg.';
	@override String get reportManufacturer => 'Produsent';
	@override String get reportManufacturerDescription => 'Hvem som lager den — Icom, Yaesu, Kenwood, Elecraft…';
	@override String get reportManufacturerRequired => 'En produsent er påkrevd';
	@override String get reportModel => 'Modell';
	@override String get reportModelDescription => 'Modellen, slik radioen selv kaller den — "IC-7300", "FT-991A".';
	@override String get reportModelRequired => 'En modell er påkrevd';
	@override String get reportOutcome => 'Hvordan gikk det?';
	@override String get reportOutcomeWorks => 'Virket bra';
	@override String get reportOutcomeIssues => 'Virket, med problemer';
	@override String get reportOutcomeFails => 'Virket ikke i det hele tatt';
	@override String get reportOutcomeRequired => 'Vennligst fortell oss hvordan det gikk';
	@override String get reportComments => 'Kommentarer';
	@override String get reportCommentsPlaceholder => 'Hva som virket, hva som ikke virket, noe som overrasket deg.';
	@override String get reportHints => 'Feilsøkingstips';
	@override String get reportHintsPlaceholder => 'Vil du foreslå noen feilsøkingstips til andre brukere?';
	@override String get reportSend => 'Send rapport';
	@override String get reportSending => 'Sender rapporten din…';
	@override String reportSent({required Object ref}) => 'Takk — rapporten din ble registrert som ${ref}.';
	@override String get reportSentNoRef => 'Takk — rapporten din ble sendt.';
	@override String reportFailed({required Object error}) => 'Rapporten ble ikke sendt: ${error}';
	@override String get troubleshootingNotes => 'Feilsøkingsnotater';
	@override String get mainVfo => 'Hoved-VFO';
	@override String get serialPort => 'Serieport';
	@override String get serialPortDescription => 'Porten der radioens CAT-grensesnitt dukker opp.';
	@override String get serialPortRequired => 'Velg en serieport';
	@override String serialPortOrdinal({required Object n, required Object total}) => 'port ${n} av ${total}';
	@override String get serialPortSuggested => 'foreslått';
	@override String get serialPortJustNow => 'Nylig tilkoblet';
	@override String get serialPortNoDriver => 'ingen driver';
	@override String get serialDeviceRequest => 'Legg til en USB-enhet…';
	@override String get bleDevice => 'Bluetooth LE-enhet';
	@override String get bleDeviceDescription => 'Seriebroen radioen din er tilkoblet gjennom, for eksempel en LiNK500MP i Mode 4 eller en BLE-serieadapter.';
	@override String get bleScan => 'Søk etter Bluetooth LE-enheter…';
	@override String get bleScanNoneFound => 'Ingen Bluetooth LE-enheter funnet. Sjekk at broen er på, i nærheten og i Bluetooth LE-modus (Mode 4 på en LiNK500MP).';
	@override String bleScanFailed({required Object reason}) => 'Bluetooth LE-søket kunne ikke kjøres: ${reason}';
	@override String get bleOff => 'Bluetooth er slått av.';
	@override String get bleDenied => 'Bluetooth-tillatelse ble ikke gitt. Tillat det i systeminnstillingene, og prøv igjen.';
	@override String get bleUnsupported => 'Denne enheten har ikke Bluetooth LE.';
	@override String get bleStarting => 'Bluetooth starter fortsatt opp. Prøv igjen om et øyeblikk.';
	@override String get bleConnectFailed => 'Kan ikke nå Bluetooth LE-enheten. Sjekk at den er på, i nærheten og ikke koblet til en annen app.';
	@override String bleNoSerialService({required Object services}) => 'Denne Bluetooth LE-enheten har ingen serietjeneste appen kjenner igjen. Vennligst rapporter den sammen med tjenestene dens: ${services}';
	@override String get baudRate => 'Hastighet (baud)';
	@override String get baudRateDescription => 'Må samsvare med radioens CAT-meny. Ved avvik sender radioen tilbake søppel og ingen feilmelding.';
	@override String get serialRtsHigh => 'Hold RTS høy';
	@override String get serialRtsHighDescription => 'Bare for en radio som venter på RTS før den svarer, for eksempel en Yaesu med CAT RTS slått på. På en Digirig, en SignaLink og de fleste hjemmelagde kabler er RTS PTT, og å holde den høy får radioen til å sende.';
	@override String get serialDtrHigh => 'Hold DTR høy';
	@override String get serialDtrHighDescription => 'Bare for et CAT-grensesnitt som får strømmen sin fra DTR, som enkelte RS-232-kabler for FT-817. På mange kabler nøkler DTR CW eller PTT, og å holde den høy får radioen til å sende.';
	@override String get serialUsbDriver => 'USB-brikkedriver';
	@override String get serialUsbDriverDescription => 'Automatisk kjenner igjen de fleste adaptere. Velg brikken bare for en adapter som portlisten sier mangler driver — emballasjen eller en liste over USB-enheter oppgir hvilken brikke det er.';
	@override String get serialUsbDriverAuto => 'Automatisk';
	@override String get civAddress => 'Radioens CI-V-adresse';
	@override String get civAddressDescription => 'Heksadesimalt, slik den vises i radioens CI-V-meny. IC-705 leveres med A4.';
	@override String get civAddressInvalid => 'En CI-V-adresse er to heksadesimale sifre, 01 til FF';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'Slice ${letter} i denne appen';
	@override String flexSliceOnApp({required Object letter, required Object app}) => 'Slice ${letter} i ${app}';
	@override String flexSliceOnAppAt({required Object letter, required Object app, required Object station}) => 'Slice ${letter} i ${app} på ${station}';
	@override String flexSliceAt({required Object letter, required Object station}) => 'Slice ${letter} på ${station}';
	@override String get flexNewSlice => 'Ny slice';
	@override String get flexNewSliceRefused => 'Radioen åpnet ikke en ny slice';
	@override String get flexCloseSliceRefused => 'Radioen lukket ikke slicen';
	@override String get flexStationRefused => 'Radioen avviste denne appen som stasjon';
	@override String flexSliceOtherStation({required Object station}) => 'Ikke nøklet: Prøver fortsatt å nå ${station}, som styrer slicen';
	@override String audioProblemOutput({required Object name}) => 'Kan ikke lytte her: utgangen ${name} er ikke tilkoblet';
	@override String get audioProblemOutputOpen => 'Kan ikke lytte her: lydutgangen lot seg ikke åpne';
	@override String get audioProblemRoute => 'Kan ikke lytte her: denne appen kunne ikke rute lyden sin';
	@override String audioProblemReceiveCard({required Object name}) => 'Kan ikke lytte her: lydkortet ${name} er ikke tilkoblet';
	@override String get audioProblemReceiveCardOpen => 'Kan ikke lytte her: lydkortet lot seg ikke åpne';
	@override String get audioProblemDaxChannels => 'Kan ikke lytte her: alle DAX-kanaler på radioen er opptatt';
	@override String get audioProblemStream => 'Kan ikke lytte her: radioen avviste lydstrømmen';
	@override String get audioProblemStreamUnanswered => 'Kan ikke lytte her: radioen svarte ikke da den ble bedt om lyden';
	@override String audioProblemMicrophone({required Object name}) => 'Kan ikke snakke her: mikrofonen ${name} er ikke tilkoblet';
	@override String get audioProblemMicrophoneOpen => 'Kan ikke snakke her: mikrofonen lot seg ikke åpne';
	@override String get audioProblemTalkStream => 'Kan ikke snakke her: radioen avviste mikrofonstrømmen';
	@override String audioProblemTalkCard({required Object name}) => 'Kan ikke snakke her: lydkortet ${name} er ikke tilkoblet';
	@override String get audioProblemTalkCardOpen => 'Kan ikke snakke her: lydkortet lot seg ikke åpne';
	@override String get audioProblemTalkCardRefused => 'Kan ikke sende: radioen godtok ikke lyden fra datamaskinen';
	@override String get audioProblemTalkNotReady => 'Kan ikke snakke her ennå: radioen har ikke tatt imot mikrofonstrømmen';
	@override String get audioProblemIpv4 => 'Lyden kan ikke gå gjennom denne datamaskinen: koble til radioen på en IPv4-adresse';
	@override String get audioProblemEngine => 'Lyden kan ikke gå gjennom denne datamaskinen: lydmotoren i denne appen ville ikke starte';
	@override String get flexStationNameComputer => 'SmartSDR-navn for denne datamaskinen';
	@override String get flexStationNameDevice => 'SmartSDR-navn for denne enheten';
	@override String get flexStationNameDescription => 'Navnet SmartSDR og radioens andre stasjoner viser denne appens egne slicer under. Står feltet tomt, brukes navnet på dette systemet.';
	@override String get flexCloseSlice => 'Lukk slice';
	@override String get flexSliceInvalid => 'Velg en av radioens slicer, A til H';
	@override String flexSliceMissing({required Object letter}) => 'Slice ${letter} er ikke i bruk på denne radioen — velg en annen slice, eller opprett den i SmartSDR';
	@override String get listenToAudio => 'Lytt til lyd';
	@override String get fullDuplex => 'Full dupleks';
	@override String get fullDuplexOn => 'Radioens andre slicer fortsetter å motta mens den sender';
	@override String get fullDuplexOff => 'Radioens andre slicer dempes mens den sender';
	@override String get fullDuplexRefused => 'Radioen ville ikke endre Full dupleks';
	@override String get audioMixing => 'Lydmiksing';
	@override String get audioVolume => 'Volum';
	@override String get audioOutput => 'Utgang';
	@override String get audioOutputDefault => 'Systemets standardutgang';
	@override String audioDevicesUnlisted({required Object name}) => '${name} (enhetene kunne ikke listes opp)';
	@override String get audioOnThisComputer => 'På denne datamaskinen';
	@override String get audioOnThisDevice => 'På denne enheten';
	@override String get audioOnTheRadio => 'På radioen';
	@override String audioThroughCard({required Object name}) => 'Gjennom ${name}';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}: ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'V';
	@override String get audioBalanceRightShort => 'H';
	@override String audioBalanceOf({required Object name}) => 'Balanse for ${name}';
	@override String get audioBalanceCentered => 'Sentrert';
	@override String audioBalanceLeft({required Object percent}) => '${percent}% til venstre';
	@override String audioBalanceRight({required Object percent}) => '${percent}% til høyre';
	@override String audioMute({required Object name}) => 'Demp ${name}';
	@override String audioUnmute({required Object name}) => 'Slå på lyden for ${name}';
	@override String get audioMixAllMuted => 'Dempet';
	@override String audioMixMuted({required Object names}) => 'Dempet: ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name} (ikke tilkoblet)';
	@override String get receiveAudioDelay => 'Maks bufring av mottakslyd';
	@override String get receiveAudioDelayDescription => 'Hvor langt lyden kan henge etter radioen for å tåle et travelt nettverk. Kortere gir mindre forsinkelse, men flere utfall, særlig over Wi-Fi.';
	@override String get receiveAudioDelay40 => 'Kort, opptil 40 ms (kablet nettverk)';
	@override String get receiveAudioDelay100 => 'Middels, opptil 100 ms';
	@override String get receiveAudioDelay250 => 'Lang, opptil 250 ms (Wi-Fi)';
	@override String get receiveAudioDelay500 => 'Lengst, opptil 500 ms';
	@override String get microphone => 'Mikrofon';
	@override String get microphoneDefault => 'Systemets standardinngang';
	@override String get channelNotInUse => 'ikke i bruk';
	@override String get channelHeldByUnknown => 'i bruk av et annet program';
	@override String get flexNoSlices => 'Denne radioen har ikke rapportert noen slicer — sjekk at SmartSDR kjører, og at denne klienten har lov til å abonnere';
	@override String get spectrumUnsupported => 'Denne radioen sender ikke spektrum over CAT';
	@override String get spectrumRequiresBaud => 'Krever CAT på 115200 bps';
	@override String get spectrumNoRadio => 'Ingen radio tilkoblet';
	@override String get spectrumWaiting => 'Venter på radioens spektrum…';
	@override String get spectrumUnavailable => 'Spektrumvisning er ikke tilgjengelig';
	@override String get spectrumScopeUnavailable => 'Denne SDR-en er ikke tilgjengelig';
	@override String spectrumScopeFollows({required Object radio}) => 'Denne SDR-en følger ${radio}';
	@override String get spectrumFlexNoSlice => 'Flex-en har ingen ledig slice til å vise denne radioens bånd';
	@override String get spectrumFlexNotConnected => 'Flex-en er ikke tilkoblet';
	@override String get spectrumFlexRefused => 'Flex-en ville ikke åpne en slice for å vise denne radioens bånd';
	@override String get spectrumFlexSliceDisconnected => 'En av slicene på Flex-en er frakoblet';
	@override String get spectrumFlexOwnSlice => 'Denne radioen er en av Flex-ens egne slicer, med sitt eget scope';
	@override String get spectrumNoDaxChannel => 'Alle DAX IQ-kanaler på denne radioen er i bruk';
	@override String get spectrumNoPanadapter => 'Denne slicen har ingen panadapter på radioen';
	@override String spectrumStreamRefused({required Object code}) => 'Radioen avviste en DAX IQ-strøm (feil ${code})';
	@override String get spectrumNoUdp => 'Radioens spektrumdata når ikke fram til denne enheten';
	@override String get spectrumTciNoIq => 'Det kommer ingen IQ fra TCI-serveren. Thetis sender det fra og med versjon 2.10.3.13.';
	@override String get spectrumK4Unavailable => 'Kan ikke motta K4-ens LAN-spektrum. Prøver igjen…';
	@override String get spectrumK4RemoteUnavailable => 'Kan ikke motta K4-ens fjernspektrum';
	@override String get spectrumScopeRefused => 'Radioen avviste scope-kommandoene';
	@override String get spectrumOutOfRange => 'Radioens scope er satt utenfor området det kan vise';
	@override String get spectrumBandUnsupported => 'Radioens scope kan ikke vises på dette båndet';
	@override String spectrumCropped({required Object why}) => 'Utsnitt av et bredere sveip. ${why}';
	@override String spectrumCroppedCap({required Object max}) => '${max} smalere sveip av denne radioen kjører allerede';
	@override String get spectrumNoSweepToSpare => 'Radioen har ingen andre sveip til overs';
	@override String get spectrumSweepFailed => 'Dette smalere sveipet sluttet å virke';
	@override String get civScopeAdjust => 'Juster båndscopet automatisk';
	@override String get civScopeAdjustApp => 'La denne appen justere båndscopet';
	@override String get civScopeAdjustRadio => 'Bruk radioens båndscope-innstillinger som de er';
	@override String get spectrumSdrNoRadio => 'Venter på frekvensen til den tilknyttede radioen…';
	@override String get spectrumSdrNotConnected => 'SDR-en er ikke tilkoblet';
	@override String get spectrumSdrNoIf => 'Angi radioens IF-frekvens i innstillingene for denne SDR-en';
	@override String get spectrumSdrUnreachable => 'SDR-en kan ikke stilles inn dit radioen er, eller et annet program har stilt den inn et annet sted';
	@override String get spectrumSdrServerClosed => 'Tilkoblingen til SDR-serveren ble brutt. Den kan være opptatt, mangle en tilkoblet mottaker eller være utenfor rekkevidde';
	@override String get sdrTuning => 'Antenneinngang';
	@override String get sdrTuningDescription => 'Hvor mottakerens signal kommer fra. På egen antenne stiller den seg selv inn for å følge radioen; på radioens IF-utgang blir den stående på IF.';
	@override String get sdrTuningIndependent => 'Egen antenne';
	@override String get sdrTuningIfTap => 'Radioens IF-utgang';
	@override String get sdrIfHz => 'IF-frekvens (Hz)';
	@override String get sdrIfHzDescription => 'Bare for en IF-utgang: frekvensen der radioens innstilte frekvens ligger på IF, f.eks. 68330000 på en FT-817.';
	@override String get sdrIfInverted => 'IF er invertert';
	@override String get sdrGainDb => 'Forsterkning (dB)';
	@override String get sdrGainDbDescription => 'La stå tomt for mottakerens automatiske forsterkning.';
	@override String get sdrOffsetHz => 'Frekvensoffset (Hz)';
	@override String get sdrOffsetHzDescription => 'Legges til hver frekvens som sendes til mottakeren, for en upconverter: 125000000 for en Ham It Up.';
	@override String get sdrPpm => 'Frekvenskorreksjon (ppm)';
	@override String get rtlDirectSampling => 'Direkte sampling';
	@override String get rtlDirectSamplingDescription => 'For HF på en RTL-SDR V3 uten upconverter. En RTL-SDR V4 når HF uten det.';
	@override String get rtlDirectSamplingOff => 'Av';
	@override String get rtlDirectSamplingI => 'I-gren';
	@override String get rtlDirectSamplingQ => 'Q-gren';
	@override String get rtlTcpNotAServer => 'Dette er ikke en rtl_tcp-server';
	@override String get rtlTcpNotes => 'Dette kobler til en **rtl_tcp-server du kjører selv** på datamaskinen donglen er koblet til.\n\n- **Start den** med `rtl_tcp -a 0.0.0.0` så andre maskiner kan nå den; på samme maskin holder det med `rtl_tcp` alene.\n- **Port** er 1234 med mindre du startet den med `-p`.\n- **Ett program om gangen:** rtl_tcp betjener én enkelt klient. Appen kobler til bare mens en spektrumvisning vises, og kobler fra noen sekunder etter at den lukkes.\n- **På Android** kjører appen *SDR driver* den samme serveren på telefonen.';
	@override String get rspTcpNotes => 'Dette kobler til en **rsp_tcp-server du kjører selv** på datamaskinen RSP-en er koblet til, med SDRplays API installert der.\n\n- **Start den** med `rsp_tcp -a 0.0.0.0`.\n- **Port** er 1234 med mindre du startet den med `-p`.\n- **Ett program om gangen:** serveren tar én enkelt klient. Appen kobler til bare mens en spektrumvisning vises.';
	@override String get spyServerNoDevice => 'SpyServer har ingen mottaker tilkoblet';
	@override String get spyServerNotAServer => 'Dette er ikke en SpyServer, eller ikke en versjon denne appen kan snakke med';
	@override String get spyServerGarbled => 'Datastrømmen fra SpyServer kunne ikke leses';
	@override String get spyServerNoSpectrum => 'SpyServer sender ikke noe spektrum';
	@override String get spyServerGain => 'Forsterkningstrinn';
	@override String get spyServerGainDescription => 'Fra 0 opp til mottakerens høyeste trinn. La stå tomt for å beholde serverens egen forsterkning. Bare det første programmet som er koblet til serveren, kan endre den.';
	@override String get sdrUsbSerial => 'Serienummer';
	@override String get sdrUsbSerialDescription => 'Hvilken mottaker, når mer enn én er koblet til. La stå tomt for å bruke den første som blir funnet.';
	@override String get sdrUsbGain => 'Forsterkningstrinn';
	@override String get sdrUsbGainDescription => 'Fra 0 til 21. La stå tomt for mottakerens automatiske forsterkning.';
	@override String sdrUsbOpenFailed({required Object why}) => 'Kunne ikke åpne mottakeren: ${why}';
	@override String get sdrUsbUnavailable => 'Denne builden av appen kan ikke bruke mottakere på USB';
	@override String get sdrUsbSdrplayMissing => 'SDRplays API er ikke installert. Installer SDRplays programvare for denne datamaskinen, og prøv igjen';
	@override String get sdrUsbSdrplayOnMac => 'På en Mac kobles en SDRplay-mottaker til via rsp_tcp: legg den til som SDRplay på nettverket';
	@override String get sdrUsbLost => 'Mottakeren stoppet. Er den fortsatt koblet til?';
	@override String get sdrUsbNotes => 'Dette åpner mottakeren på denne datamaskinens USB, uten at annen programvare kjører.\n\n- **Bare ett program kan bruke den om gangen.** Lukk SDR#, SDR++ eller SpyServer først.\n- **På Windows**, hvis den ikke blir funnet, trenger mottakeren WinUSB-driveren: installer den med Zadig, eller med driverinstallasjonen som følger med SDR#.\n- **På Linux** trenger mottakeren en udev-regel for å kunne åpnes uten root, for eksempel i `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` for en Airspy R2 eller Mini, og `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` for en Airspy HF+. Koble den deretter fra og til igjen.';
	@override String get sdrUsbSdrplayNotes => 'Dette åpner en SDRplay-mottaker gjennom **SDRplays API**, som følger med SDRplays egen programvare for Windows og Linux: installer den først.\n\n- **Bare ett program kan bruke den om gangen.** Lukk SDRuno, SDRconnect eller SDR++ først.\n- **På en Mac** kobler du i stedet til mottakeren via `rsp_tcp`, og legger den til som SDRplay på nettverket.\n- En RSPduo brukes som én mottaker, på den første tuneren.';
	@override String get spyServerNotes => 'Dette kobler til **Airspys SpyServer**, som kjører på datamaskinen mottakeren er koblet til, eller til en offentlig server.\n\n- **Port** er 5555 med mindre serverens `spyserver.config` sier noe annet.\n- **Serveren beregner spekteret** og sender noen titalls kilobyte i sekundet, så det fungerer over internett også.\n- **Bare det første programmet som er koblet til, kan stille inn mottakeren.** Mens et annet er tilkoblet, viser spektrumvisningen bare det mottakeren allerede er stilt inn på.\n- **Hvis den kobler til og faller ut med en gang,** er serveren full eller har ingen mottaker tilkoblet.';
	@override String get n3fjpNoRig => 'N3FJP har ikke noe radiogrensesnitt satt opp, så dette følger det som skrives inn i N3FJP, ikke en radio';
	@override String get winkeyerKeyPort => 'Nøklingsutgang';
	@override String get winkeyerKeyPortDescription => 'Hvilken av keyerens to utganger radioen din er koblet til.';
	@override String winkeyerKeyPortLabel({required Object n}) => 'Port ${n}';
	@override String get winkeyerPtt => 'Bruk keyerens PTT';
	@override String get winkeyerPttDescription => 'Nøkler PTT-linjen på samme kontakt, for en forsterker eller en radio som trenger det. La stå av for en radio som nøkles på nøkkelkontakten.';
	@override String get winkeyerNoAnswer => 'Ingen WinKeyer svarte på denne porten';
	@override String get winkeyerStoppedAnswering => 'WinKeyer sluttet å svare under sending; meldingen ble forkastet';
	@override String get icomControlPort => 'Kontrollport (UDP)';
	@override String get icomControlPortDescription => 'Radioens Control Port (UDP) — 50001 med mindre den er endret i radioens nettverksinnstillinger, eller videresendt til en annen.';
	@override String get icomSerialPort => 'Serieport (UDP)';
	@override String get icomSerialPortDescription => 'Radioens Serial Port (UDP) — 50002 med mindre den er endret i radioens nettverksinnstillinger, eller videresendt til en annen.';
	@override String get icomPortsDiffer => 'Kontroll- og serieporten må være forskjellige';
	@override String get radioUser => 'Brukernavn på radioen';
	@override String get radioPass => 'Passord på radioen';
	@override String get radioLoginDescription => 'Radioens Network → Remote-innlogging, ikke WiFi-passordet ditt.';
	@override String get radioUserRequired => 'Brukernavnet for fjernstyring av radioen er påkrevd';
	@override String get connectFailedBridgeClosed => 'Broen koblet fra med en gang. Et annet program på stasjonen kan ha radioens port: et loggprogram, WSJT-X eller rigctld.';
	@override String connectFailedBridgeSaid({required Object said}) => 'Broen koblet fra med en gang og sa “${said}”.';
	@override String get connectFailedBusy => 'Enheten er i bruk';
	@override String get connectFailedDenied => 'Tilgang nektet';
	@override String get connectFailedDevice => 'Enhet ikke funnet';
	@override String get connectFailedUnsupported => 'Ingen driver kjenner igjen brikken i denne USB-adapteren. Hvis du vet hvilken brikke det er, velg den under USB-brikkedriver i Avanserte innstillinger.';
	@override String get connectFailedLines => 'RTS/DTR kunne ikke holdes som angitt, så porten ble lukket. Et annet program kan ha latt maskinvarehandshake stå på — koble kabelen fra og til igjen.';
	@override String get connectFailedNetwork => 'Kan ikke finne radioen på nettverket. Sjekk adressen, og at den er slått på og kan nås.';
	@override String connectFailedListenPort({required Object port}) => 'Port ${port} på denne enheten er allerede i bruk. Lukk det andre som lytter på den, eller endre porten.';
	@override String connectFailedListen({required Object port}) => 'Kunne ikke lytte på port ${port}. Velg en port fra 1024 til 65535.';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => 'Kunne ikke lytte på port ${port}: ${detail}';
	@override String get gpsdNoDevice => 'gpsd har ingen GPS-mottaker';
	@override String gpsdSaid({required Object message}) => 'gpsd avviste: ${message}';
	@override String get gpsWaiting => 'Venter på NMEA-data';
	@override String connectFailedReplyPort({required Object port}) => 'Port ${port} på denne enheten er allerede i bruk, og svarene kommer dit. Lukk det andre som lytter på den — også en annen PstRotator-node — eller endre porten.';
	@override String get connectFailedTimeout => 'Radioen svarte ikke i tide. Sjekk at den er slått på og kan nås.';
	@override late final _Translations$settings$station$models$nb models = _Translations$settings$station$models$nb._(_root);
	@override late final _Translations$settings$station$transports$nb transports = _Translations$settings$station$transports$nb._(_root);
	@override String get troubleshootingTitle => 'Hvis radioen kobler til, men ikke viser noen frekvens';
	@override String get ft891Troubleshooting => 'Radioen mottar kommandoer, men svarer ikke. Nesten alltid er det en av disse:\n\n- **CAT RTS av på radioen, eller Hold RTS høy på.** Med **CAT RTS** på (FT-891-meny **05-08**) er radioen stille så lenge RTS er lav — den kan svare én gang idet porten åpnes, og så ingenting. Når du velger radioens egen USB-port, slås **Hold RTS høy** på under Avanserte innstillinger. På en Digirig, SignaLink eller de fleste hjemmelagde kabler er RTS PTT, og å holde den høy nøkler senderen din: slå heller av CAT RTS på radioen.\n- **Hastigheten må stemme** med radioens CAT RATE (meny **05-06**). Ved avvik sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.';
	@override String get yaesuBinaryTroubleshootingTitle => 'Hvis radioen kobler til, men ikke viser noen frekvens';
	@override String get yaesuBinaryTroubleshooting => 'Denne radioen bruker Yaesus eldre CAT med fem byte, og den svarer ikke i det hele tatt når noe ikke stemmer. Nesten alltid en av disse:\n\n- **Kabelen må konvertere nivåer.** CAT-kontakten på baksiden er verken RS-232 eller USB; den trenger en CT-62 eller en tilsvarende adapter. En vanlig lyd- eller datakabel fungerer ikke for CAT.\n- **Hastigheten må stemme** med radioens CAT RATE-meny (**#14** på en FT-817, **#19** på en FT-857 eller FT-897). Ved avvik sender radioen ingenting tilbake, og aldri en feilmelding.\n- **La aldri noe sette RTS eller DTR høy på denne porten.** På de fleste kabler for disse radioene er disse linjene PTT og nøkling. Et eldre grensesnitt som får strøm fra DTR, er unntaket: slå på **Hold DTR høy** under Avanserte innstillinger for det.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n\nDenne driveren er skrevet etter Yaesus publiserte CAT-tabell og har ikke blitt kjørt mot en av disse radioene. Hvis den fungerer halvveis, er det verdt å rapportere.';
	@override String get tenTecTroubleshootingTitle => 'Hvis radioen kobler til, men ikke viser noen frekvens';
	@override String get tenTecEagleTroubleshooting => '- **USB-B-porten på baksiden er CAT-forbindelsen.** Radioen vises som en USB-serieport; på Windows trenger den Ten-Tecs USB to UART-driver, som vises i Enhetsbehandling som "USB to UART (COMx)".\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen, og det gjør Ten-Tecs fastvareoppdaterer også.\n- **Når filterbredden settes fra appen, tas den fra BW-rattet** til radioen slås av og på igjen. Det er slik radioen virker.\n\nDenne driveren er skrevet etter Ten-Tecs referansehåndbok for programmerere. Hvis den fungerer halvveis, er det verdt å rapportere, med fastvareversjonen fra radioens meny.';
	@override String get tenTecOrionTroubleshooting => '- **Bruk en rett DB-9-seriekabel** til SERIAL DATA-porten, ikke en nullmodemkabel.\n- **Denne oppføringen holder RTS høy**, fordi Orion bruker RTS og CTS som handshake. På et grensesnitt som nøkler PTT fra RTS, som en Digirig, må du slå av Hold RTS høy under Avanserte innstillinger, ellers sender radioen så snart appen kobler til.\n- **CW fra appen krever at radioens interne keyer er på.** Er den av, ignorerer radioen det appen sender.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n\nDenne driveren er skrevet etter Ten-Tecs referansehåndbok for programmerere og har ikke blitt kjørt mot en Orion. Hvis den fungerer halvveis, er det verdt å rapportere, med fastvareversjonen fra radioens meny.';
	@override String get tenTecNoCw => 'Fastvaren i denne radioen tar ikke imot CW fra appen. Ten-Tec la det til i Orion-fastvare 1.366.';
	@override String get tenTecKeyerOff => 'Radioens interne keyer er av, så den ignorerer CW sendt fra appen. Slå på keyeren i radioens meny.';
	@override String get guohetecTroubleshootingTitle => 'Hvis radioen kobler til, men ikke viser noen frekvens';
	@override String get guohetecTroubleshooting => 'Q900 har to CAT-protokoller, og denne oppføringen bruker radioens egen i stedet for FT-817-etterligningen. Velg **Guohetec Q900** her, ikke en FT-817 — etterligningen støtter færre kommandoer, og radioen sier ikke hvilken den bruker.\n\n- **USB-C-kabelen er CAT-forbindelsen**, og den kobler til lydkortet også. Hastigheten spiller ingen rolle på den; porten ignorerer hva den er satt til.\n- **La aldri noe sette RTS eller DTR høy på denne porten.** På en seriekabel er disse linjene PTT og nøkling.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n- **En radio av andre generasjon oppfører seg annerledes** enn en av første. Hold inne Menu, deretter About: HW 2.0 er andre generasjon.\n\nDenne driveren er skrevet etter produsentens publiserte protokoll og har ikke blitt kjørt mot en av disse radioene. Hvis den fungerer halvveis, er det verdt å rapportere.';
	@override String get thetisTroubleshootingTitle => 'Hvis radioen ikke kobler til, eller kobler til, men ikke følger med';
	@override String get thetisTroubleshooting => 'Dette kobler til **Thetis**, programmet som styrer radioen, ikke til selve radioen: en ANAN har ingen egen CAT.\n\n- **Thetis\' CAT-server må kjøre.** I Thetis, Setup → Serial/Network/Midi CAT → Network, kryss av for **Server Running**. Det er ikke TCI-serveren, som er noe annet.\n- **Port** er 13013 med mindre du har endret den der.\n- **Fra en annen datamaskin** må Thetis\' server lytte på nettverksadressen sin i stedet for 127.0.0.1, og brannmuren må slippe porten gjennom.\n- **Merkeeffekt** er det full drive gir ut: 100 W på de fleste ANAN-er, 200 W på 8000DLE, 10 W på 10E. Appen angir effekten som en andel av den.\n- **CW-meldinger sendes ut gjennom Thetis\' CWX-keyer.** Hvis en melding ikke går ut, åpne CWX-vinduet i Thetis og prøv igjen.\n\nDenne oppføringen er skrevet etter Thetis\' publiserte CAT-referanse og har ikke blitt kjørt mot en radio. Hvis den fungerer halvveis, er det verdt å rapportere.';
	@override String get tciTroubleshootingTitle => 'Hvis radioen ikke kobler til, eller kobler til, men ikke følger med';
	@override String get thetisTciTroubleshooting => 'Dette kobler til **Thetis**, programmet som styrer radioen, over **TCI**, ikke til selve radioen: en ANAN har ingen egen CAT. Thetis\' **TCI-server** må kjøre; den settes opp i Thetis\' Setup, atskilt fra TCP/IP CAT-serveren. Båndscopet krever Thetis 2.10.3.13 eller nyere.';
	@override String get expertSdrTciTroubleshooting => 'Dette kobler til **ExpertSDR3**, programmet som styrer radioen, over **TCI**. ExpertSDR3s **TCI-server** må være slått på i innstillingene.';
	@override String get tciTroubleshooting => '- **Port** er 50001 med mindre du har endret den der. ExpertSDR2 brukte 40001.\n- **Fra en annen datamaskin** må serveren lytte på nettverksadressen sin i stedet for 127.0.0.1, og brannmuren må slippe porten gjennom.\n- **Merkeeffekt** er det full drive gir ut. Appen angir effekten som en andel av den.\n\nDenne oppføringen er skrevet etter TCI-spesifikasjonen og har ikke blitt kjørt mot en radio. Hvis den fungerer halvveis, er det verdt å rapportere.';
	@override String get yaesuTroubleshootingTitle => 'Hvis radioen kobler til, men ikke viser noen frekvens';
	@override String get yaesuTroubleshooting => 'Radioen mottar kommandoer, men svarer ikke. Nesten alltid er det en av disse:\n\n- **CAT RTS må stå på OFF på radioen.** Når den er på, venter radioen på en handshake-linje som appen holder lav. På en Digirig, SignaLink eller de fleste hjemmebygde kabler er den samme linjen PTT, så å sette den høy ville nøkle senderen din. På radioens egen USB-port er **Hold RTS høy** under Avanserte innstillinger alternativet. Hvor den innstillingen ligger, varierer fra modell til modell (meny **05-08** på en FT-891).\n- **Hastigheten må stemme** med radioens CAT RATE-meny. Hvis de ikke stemmer, sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n- **Modusene følger tabellen til FT-891.** Det meste av Yaesu-serien stemmer med den, men en radio som nummererer modusene sine annerledes, vil vise og sette feil modus for disse. Frekvensen påvirkes ikke.';
	@override String get ftdx3000Troubleshooting => '**Meny 037 CAT SELECT må stå på USB** for CAT over radioens USB-port; står den på RS232C, ligger CAT på kontakten bak.\n\nDenne oppføringen er skrevet etter publisert CAT-dokumentasjon og er ikke prøvd mot en FTDX3000. Hvis den virker halvveis, er det verdt å rapportere.';
	@override String get yaesuRs232Troubleshooting => 'Radioen mottar kommandoer, men svarer ikke. Nesten alltid er det en av disse:\n\n- **CAT-kontakten er RS-232.** Den trenger en USB-til-seriell-adapter og en rett DB-9-kabel — en nullmodemkabel krysser linjene, og radioen mottar aldri noe som helst.\n- **CAT RTS må stå på OFF på radioen.** Når den er på, venter radioen på en handshake-linje som appen holder lav, med mindre **Hold RTS høy** er slått på under Avanserte innstillinger.\n- **Hastigheten må stemme** med radioens CAT RATE-meny. Hvis de ikke stemmer, sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n\nDenne oppføringen er skrevet etter publisert CAT-dokumentasjon og er ikke prøvd mot noen av disse radioene. Hvis den virker halvveis, er det verdt å rapportere.';
	@override String get yaesuUsbTroubleshooting => 'Radioen mottar kommandoer, men svarer ikke. Nesten alltid er det en av disse:\n\n- **Bruk den første av radioens to USB-porter.** CAT ligger normalt på den første (**Enhanced** COM-porten i Windows); den andre (**Standard**) er for PTT og nøkling. Velgeren peker på den første der den klarer å skille de to.\n- **CAT RTS av på radioen, eller Hold RTS høy på.** Med radioens **CAT RTS**-meny på er radioen taus så lenge RTS er lav — den kan svare én gang idet porten åpnes, og så ingenting. Når du velger radioens egen USB-port, slås **Hold RTS høy** på under Avanserte innstillinger. På en Digirig, SignaLink eller de fleste hjemmebygde kabler er RTS PTT, og å holde den høy nøkler senderen din: slå heller av CAT RTS på radioen.\n- **Hastigheten må stemme** med radioens CAT RATE-meny. Hvis de ikke stemmer, sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.';
	@override String get k4SerialNotes => 'Koble til USB-B-kontakten (PC) bak på K4-en. Både USB-PC1 og USB-PC2 virker for CAT; velg en ledig port og sett innstillingen Serial USB-PCn: Baud Rate på radioen til samme hastighet. Denne appen fyller inn 38400; endre den om nødvendig. Et annet program må bruke den andre porten eller Ethernet.\n\nDenne tilkoblingen styrer radioen og keyerne dens; den sender ikke lyd til denne appen.';
	@override String get k4TcpNotes => 'Koble Ethernet-kontakten på K4-en til det lokale nettverket ditt. Oppgi vertsnavnet eller IP-adressen og CAT-port 9200. Denne appen bruker samme vert på fast port 9201 når en panadapter eller et vannfall vises; å endre CAT-porten endrer ikke spektrumporten.\n\nSpekteret viser hovedmottakeren. Zoom, referansejustering og hastighetskontroller påvirker bare visningen i denne appen. Lydstrømming støttes ikke.';
	@override String get k4PowerTimeout => 'K4-effekten ble ikke endret fordi radioen ikke bekreftet effektområdet sitt. Prøv igjen.';
	@override String get k4RemoteNotes => 'Aktiver fjerntilgang på K4-en din og oppgi nettverkspassordet. Main og Sub deler én kryptert tilkobling for radiostyring og spektrum. Standardporten er 9204; oppgi den videresendte porten din når du kobler til utenfra.\n\nLydavspilling og mikrofonstrømming støttes ikke.';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'Submottakeren på K4 er av';
	@override String get k4RemotePasswordRequired => 'Oppgi nettverkspassordet til K4-en for å koble til sikkert.';
	@override String get k4RemoteHandshakeFailed => 'K4-en kunne ikke opprette en sikker tilkobling. Sjekk nettverkspassordet og innstillingene for fjerntilgang.';
	@override String get k4RemoteUnreachable => 'Den sikre tilkoblingen til K4-en kunne ikke nås. Sjekk adressen, porten og innstillingene for fjerntilgang.';
	@override String get k4PowerRange => 'K4-effekten må være 0,1–110 W, eller 0,0001–0,01 W når transverterens milliwatt-utgang er aktiv.';
	@override String get k3CwVoxOff => 'VOX er av for CW, så radioen sender bare medhør. Trykk på VOX på radioen for å gå på lufta.';
	@override String get elecraftTroubleshootingTitle => 'Hvis radioen kobler til, men ikke viser noen frekvens';
	@override String get elecraftTroubleshooting => 'Elecraft-rigger snakker Kenwood CAT, og både en KX2 og en KX3 er prøvd på denne måten — VFO i begge retninger, modusbytte og CW-nullsvevning virker.\n\nHvis radioen ikke svarer, er det nesten alltid en av disse:\n\n- **Hastigheten må stemme** med den som er satt under **RS232** i radioens meny. 38400 er det de leveres med. Hvis de ikke stemmer, sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n\n**Hvis frekvensen er riktig, men modusen er feil**, si fra til oss. Oppføringene for KX2 og KX3 leser modusen fra en posisjon i radioens statussvar som vi har fastslått ut fra riggene vi har sett, og en fastvare som legger den et annet sted, får vi bare vite om gjennom en rapport.\n\nK3 har vi ikke fått rapporter om, verken gode eller dårlige, så si gjerne fra om hva som skjer hvis du bruker en. K4 har sin egen oppføring.';
	@override String get lab599TroubleshootingTitle => 'Hvis radioen kobler til, men ikke viser noen frekvens';
	@override String get lab599Troubleshooting => 'TX-500-serien snakker Kenwood CAT. Frekvens og modus er prøvd gjennom en LiNK500MP; effekt og målere er skrevet etter Lab599s CAT-referanse, så rapporter gjerne hva som skjer, enten det virker eller ikke.\n\n- **Hastigheten må stemme** med radioens CAT-innstilling, 9600 med mindre du har endret den. Hvis de ikke stemmer, sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **Velg CAT-protokoll på radioen.** TS-2000 dekker frekvens, modus og effekt. LAB599 lar i tillegg appen sette radioen i DIG, se at den sender i DIG, og lese forsyningsspenningen.\n- **Gjennom en LiNK500MP** trykker du og holder inne VFO-rattet i omtrent tre sekunder for å gi CAT-styringen til grensesnittet.\n- **Sett modusen på LiNK500MP etter tilkoblingen**: Mode 3 for Bluetooth, Mode 4 for Bluetooth LE. I alle andre moduser finner ikke et Bluetooth LE-søk den.\n- **Over Bluetooth** pares LiNK500MP som to serieporter, og bare den ene har CAT. Hvis radioen forblir taus, velg den andre.';
	@override String get lab599TroubleshootingIos => 'TX-500-serien snakker Kenwood CAT. Frekvens og modus er prøvd gjennom en LiNK500MP; effekt og målere er skrevet etter Lab599s CAT-referanse, så rapporter gjerne hva som skjer, enten det virker eller ikke.\n\n- **Sett LiNK500MP i Mode 4**, Bluetooth LE-modusen, før du søker etter den. I alle andre moduser kan ikke en iPhone eller iPad finne den.\n- **Gi CAT-styringen til LiNK500MP**: trykk og hold inne radioens VFO-ratt i omtrent tre sekunder.\n- **Velg CAT-protokoll på radioen.** TS-2000 dekker frekvens, modus og effekt. LAB599 lar i tillegg appen sette radioen i DIG, se at den sender i DIG, og lese forsyningsspenningen.';
	@override String get rgoTroubleshootingTitle => 'Hvis radioen kobler til, men ikke viser noen frekvens';
	@override String get rgoTroubleshooting => 'RGO ONE snakker Kenwood CAT over USB-porten, fra fastvare 1.11 og nyere (meny 37 viser hvilken du har). Frekvens, modus, sending, effekt, S-meter og CW-nøkling er alle prøvd på radioen.\n\n- **Bruk USB-porten.** Den dukker opp som en serieport og svarer på alle hastigheter: meny 22 setter bare hastigheten for TTL CAT-porten bak.\n- **La Hold RTS høy og Hold DTR høy stå av** (under Avanserte innstillinger). Med meny 32 og 33 på nøkler radioen CW fra DTR og sender på RTS.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.';
	@override String get kenwoodTroubleshootingTitle => 'Hvis radioen kobler til, men ikke viser noen frekvens';
	@override String get kenwoodTroubleshooting => 'Denne driveren er utprøvd mot Kenwoods TS-590SG og TS-480, QRP Labs\' QMX og QCX-mini, og Elecrafts KX2 og KX3. Resten av serien er skrevet etter publiserte CAT-referanser, så rapporter gjerne hva som skjer, enten det virker eller ikke.\n\nHvis radioen ikke svarer, er det nesten alltid en av disse:\n\n- **Hastigheten må stemme** med radioens CAT-meny. Hvis de ikke stemmer, sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n- **Noen rigger må ha CAT aktivert** i menyen før de svarer i det hele tatt.\n- **Kenwood-radioer venter på RTS**: CAT-porten deres bruker den som handshake, så Hold RTS høy (under Avanserte innstillinger) må være på. En tilkobling som ble satt opp før den var på som standard, kan ha den av. Med en Digirig eller en annen kabel som nøkler PTT fra RTS slår du den av, ellers sender radioen.\n\n**Flere SDR-frontender snakker den samme protokollen**, så denne oppføringen er verdt å prøve for dem også; Elecraft-rigger står for seg, under Elecraft. Hvis frekvensen er riktig, men modusen er feil eller mangler, er det den ene delen som varierer innenfor serien — appen utleder den fra radioen og spør direkte hvis det ikke går, så modusen kan rett og slett henge litt etter.';
	@override String get statusConnected => 'Tilkoblet';
	@override String get statusLost => 'Frakoblet';
	@override String get notConfigured => 'Ikke konfigurert';
	@override String get currentConfiguration => 'Gjeldende konfigurasjon';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => 'Meldinger settes i kø i stedet for å avbryte';
	@override String get so2rQueueMessagesDescription => 'Med to radioer venter en melding til den ene mens den andre sender, i stedet for å stoppe den.';
	@override String get so2rSwitch => 'SO2R-switch';
	@override String so2rSwitchBuiltIn({required Object radio}) => 'Innebygd i ${radio}';
	@override String get so2rSwitchComputer => 'Denne datamaskinen';
	@override String get so2rSwitchSettings => 'Innstillinger for SO2R-switch';
	@override String get so2rStereo => 'Stereo: Radio A til venstre, Radio B til høyre';
	@override String get so2rListenWhileTransmitting => 'Lytt på den andre radioen mens du sender';
	@override String get noRadioBSelected => 'Ingen Radio B valgt';
	@override String get radioMode => 'Radiomodus';
	@override String get keyerNotSupported => 'Støttes ikke av gjeldende radio';
	@override String get catControlPreferences => 'Innstillinger for CAT-styring';
	@override String get chooseTransceiver => 'Velg transceiver';
	@override String get configurationSection => 'Flere detaljer';
	@override String get noTransceiverSelected => 'Ingen transceiver valgt';
	@override String makeMainVfo({required Object name}) => 'Bruk ${name} som hoved-VFO';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		zero: 'Ingen transceivere',
		one: '${count} transceiver',
		other: '${count} transceivere',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} antenne',
		other: '${count} antenner',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} annen enhet',
		other: '${count} andre enheter',
	);
	@override String get equipmentInventory => 'Utstyrsliste';
	@override String get equipmentInUse => 'Radiokontroller';
	@override String get noTransceiver => 'Ingen';
	@override String get peerRadioNotAvailable => 'Ikke tilgjengelig';
	@override String peerRadioOnDevice({required Object device}) => 'På ${device}';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} er på en annen enhet';
	@override String peerRadioElsewhereMessage({required Object device}) => 'Denne radioen er koblet til ${device}. Tilkoblingen og innstillingene dens konfigureres på den enheten.';
	@override String get antennaInUse => 'Antenne i bruk';
	@override String get loggedKey => 'Nøkkel i bruk';
	@override String get chooseLocationSource => 'Velg hvor plasseringen kommer fra';
	@override String locationFromThis({required Object name}) => 'Hent plasseringen fra ${name}';
	@override late final _Translations$settings$station$systemLocation$nb systemLocation = _Translations$settings$station$systemLocation$nb._(_root);
	@override String get scopeInUse => 'Spektrum fra';
	@override String get scopeRadiosOwn => 'Radioens eget scope';
	@override String get split => 'Split';
	@override String get splitSwap => 'Bytt A/B';
	@override String get splitCopy => 'Kopier A til B';
	@override String get splitMode => 'Modus';
	@override String get splitNormal => 'Normal';
	@override String get splitNormalDetail => 'Normal (RX på A, TX og avstemming på B)';
	@override String get splitRunning => 'Run';
	@override String get splitRunningDetail => 'Run (RX og avstemming på A, TX på B)';
	@override String get secondReceiver => 'Andre mottaker';
	@override String get secondReceiverFollows => 'Andre mottaker følger';
	@override String get secondReceiverFollowsNothing => 'Ingenting, stilles inn for seg selv';
	@override String get secondReceiverFollowsReceive => 'Mottaksfrekvensen';
	@override String get secondReceiverFollowsTransmit => 'Sendefrekvensen';
	@override String get keyInUse => 'CW-nøkling';
	@override String get phoneKeying => 'Telefoninøkling';
	@override String get phoneKeyingNone => 'Ingen';
	@override String phoneKeyingRadio({required Object radio}) => 'Minner i ${radio}';
	@override String get phoneKeyingComputer => 'Lyd på denne datamaskinen';
	@override String get phoneKeyingComputerWords => 'Lyd og ord på denne datamaskinen';
	@override String get phoneKeyingOff => 'Telefoninøkling er av';
	@override String get computerVoiceSettings => 'Datamaskinlyd';
	@override String get cwKeyingOptions => 'Alternativer for CW-nøkling';
	@override String get noneSelected => 'Ingen';
	@override String get moreSettings => 'Flere innstillinger';
	@override String get icomCivTroubleshootingTitle => 'Hvis to serieporter vises for samme radio';
	@override String get icomCivTroubleshooting => 'Flere Icom-radioer, blant dem IC-705, viser **to** USB-serieporter samtidig (Icom kaller dem Port A og Port B), begge satt til CI-V som standard. Verken denne appen eller operativsystemet ditt kan skille dem fra hverandre utover det: den samme USB-leverandør-/produkt-ID-en dukker bare opp to ganger, noen ganger merket med suffikset `#2` her. **Port A er vanligvis den riktige** — normalt den første operativsystemet eller nettleseren din lister opp, og der denne appen kan skille de to portene, merker den den som foreslått. Hvis kommandoer går ut og radioen aldri svarer, prøver du den andre porten.';
	@override String get civAddressTroubleshootingTitle => 'Hvis radioen aldri svarer';
	@override String get civAddressTroubleshooting => '- **CI-V-adressen må stemme** med radioens meny. Denne oppføringen fyller inn adressen modellen leveres med, men nettopp på en rigg som deler CI-V-buss med andre, blir den gjerne endret. En ramme sendt til feil adresse ignoreres i stillhet, og det ser akkurat ut som en død kabel.\n- **Hastigheten må stemme** med radioens CI-V BAUD RATE (på USB: CI-V USB Baud Rate). Sett radioen til samme tall som vises her, **ikke Auto**. På Auto kobler noen radioer til, blant dem IC-7300, og slutter så å svare etter et minutts tid.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **CI-V-adressen må stemme** med radioens meny. Denne oppføringen fyller inn adressen modellen leveres med, men nettopp på en rigg som deler CI-V-buss med andre, blir den gjerne endret. En ramme sendt til feil adresse ignoreres i stillhet, og det ser akkurat ut som en død kabel.\n${speed}\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.';
	@override String get icomUsbSpeedFollows => '- **Det er ingen hastighet å stille inn.** Over USB snakker denne radioen med den hastigheten datamaskinen bruker, og denne oppføringen bruker alltid 115200, hastigheten scopet trenger.';
	@override String get ic7610UsbSpeed => '- **Sett CI-V USB Baud Rate til 115200**, hastigheten denne oppføringen alltid bruker fordi scopet trenger den — **ikke Auto**. En radio satt til en annen hastighet svarer bare med taushet.';
	@override String get civTransceiveTitle => 'Hvis appen er treg til å følge radioen';
	@override String get civTransceive => 'Hvis appen bruker flere sekunder på å vise en frekvens- eller modusendring gjort på radioen, slår du på radioens **CI-V Transceive**-innstilling (på de fleste nyere modeller under SET > Connectors > CI-V). Med den på rapporterer radioen hver endring i det øyeblikket den skjer. Med den av ser appen en endring først neste gang den spør, med noen sekunders mellomrom.';
	@override String get ic7300Mk2Note => '\n- **IC-7300 MK2** leveres med adresse `B6`, ikke `94` som er fylt inn her — velg oppføringen for IC-7300 MK2 i stedet.';
	@override String get ic705PortNote => '\n- **IC-705** viser to USB-serieporter, begge oppkalt etter radioen. CI-V ligger på den **første** av dem, som velgeren peker på der den klarer å skille de to.';
	@override String get ic7760PortNote => '\n- **IC-7760** snakker CI-V på **Port A** av de to USB-serieportene den viser.';
	@override String get x6100PortNote => '\n- **X6100** snakker CI-V på **DEV**-porten — den andre av de to serieportene den viser, og den velgeren peker på.';
	@override String get rigctldTroubleshootingTitle => 'Hvis appen ikke kan koble til';
	@override String get rigctldTroubleshooting => 'Dette kobler til en **rigctld-daemon du kjører selv**, ikke direkte til radioen — det er Hamlibs backend som snakker med radioen, og den støtter hundrevis av modeller.\n\n- **Daemonen må allerede kjøre**, f.eks. `rigctld -m 1035 -r /dev/ttyUSB0`. Finn modellnummeret til radioen din med `rigctl -l`.\n- **Fra en annen maskin** starter du den med `-T 0.0.0.0`: som standard godtar rigctld bare tilkoblinger fra maskinen den kjører på.\n- **Port** er 4532 med mindre du startet daemonen med `-t`.\n- Når appen er tilkoblet, betyr en manglende frekvens vanligvis at daemonen selv ikke når radioen. Test den med `rigctl -m 2 f` på maskinen daemonen kjører på.';
	@override String get flrigTroubleshootingTitle => 'Hvis appen ikke kan koble til';
	@override String get flrigTroubleshooting => 'Dette kobler til et **flrig-program du kjører selv**, ikke direkte til radioen — flrig snakker med radioen og støtter de fleste merker og modeller.\n\n- **flrig må allerede kjøre**, med transceiveren satt opp og tilkoblet.\n- **Port** er 12345 med mindre du har endret den i flrig-oppsettet (Config → Setup → Server).\n- **Fra en annen maskin** må du sørge for at flrig-serveren kan nås. Den lytter på alle grensesnitt, men brannmuren din er kanskje ikke enig.\n- Når appen er tilkoblet, betyr en manglende frekvens vanligvis at flrig selv ikke når radioen. Sjekk at displayet i flrig følger VFO-hjulet.';
	@override String get hrdTroubleshootingTitle => 'Hvis appen ikke kan koble til';
	@override String get hrdTroubleshooting => 'Dette kobler til **Ham Radio Deluxes Rig Control, som kjører på datamaskinen din**, ikke direkte til radioen — HRD snakker med radioen.\n\n- **Rig Control må allerede kjøre** og være koblet til radioen.\n- **IP-serveren må være aktivert.** Rig Control snakker bare med andre programmer gjennom den.\n- **Port** er 7809 med mindre du har endret den i innstillingene for IP-serveren.\n- **Fra en annen maskin** må du sørge for at brannmuren slipper tilkoblingen gjennom.\n\nDenne oppføringen er skrevet etter publiserte beskrivelser av HRDs protokoll og har ikke blitt kjørt mot HRD. Hvis den virker halvveis, er det verdt å rapportere.';
	@override String get n3fjpTroubleshootingTitle => 'Hvis appen ikke kan koble til';
	@override String get n3fjpTroubleshooting => 'Dette kobler til **et N3FJP-loggprogram som kjører på datamaskinen din**, ikke direkte til radioen — N3FJP snakker med radioen.\n\n- **Programmets API må være på**: Settings → Application Program Interface, kryss av for **TCP API Enabled**.\n- **Port** er 1100 med mindre du har endret den der.\n- **N3FJP må ha et radiogrensesnitt satt opp** for å følge eller stille inn radioen. Uten det rapporterer programmet bare det som skrives inn i loggevinduet.\n- N3FJP rapporterer bare bånd, modus og frekvens: ingen effekt, ingen sendestatus.\n\nDenne oppføringen er skrevet etter N3FJPs publiserte API og har ikke blitt kjørt mot N3FJP. Hvis den virker halvveis, er det verdt å rapportere.';
	@override String get commanderTroubleshootingTitle => 'Hvis appen ikke kan koble til';
	@override String get commanderTroubleshooting => 'Dette kobler til **DXLab Commander, som kjører på datamaskinen din**, ikke direkte til radioen — Commander snakker med radioen.\n\n- **Commander må allerede kjøre** og være koblet til radioen.\n- **Nettverkstjenesten må være på**: **Net Serv**-knappen i Radio-panelet i Commanders Configuration-vindu.\n- **Port** er 52002, den tredje porten i blokken som starter på Net Servs **Base Port** (52000 med mindre du har endret den).\n- **Fra en annen maskin** må du sørge for at brannmuren slipper tilkoblingen gjennom.\n\nDenne oppføringen er skrevet etter Commanders publiserte TCP-meldinger og har ikke blitt kjørt mot Commander. Hvis den virker halvveis, er det verdt å rapportere.';
	@override String get ic705TroubleshootingTitle => 'Hvis radioen aldri svarer';
	@override String get ic705Troubleshooting => 'Radioen har **én enkelt** fjernstyringsøkt. Når innloggingen ignoreres, er det nesten alltid noe annet som bruker den.\n\n- **Lukk alle andre klienter.** wfview eller RS-BA1 koblet til samme radio holder på den ene økten, og innloggingen her blir rett og slett ignorert så lenge.\n- **Sjekk radioens nettverksinnstillinger.** WLAN må være på, radioen må være på samme nettverk, og fjernstyringsfunksjonen (Network) må være aktivert.\n- **Portene må samsvare** med radioens Control Port og Serial Port (UDP), eller portene som er videresendt til dem. Feil port blir møtt med stillhet, akkurat som en radio som er av.\n- **Slå radioens WLAN av og på** hvis den blir hengende. Det rydder pålitelig bort en økt som har hengt seg opp på radioen.\n\nEt **feil passord blir uttrykkelig avvist**, ikke møtt med stillhet. Hvis du havnet her i stedet for å få en "avvist"-melding, er ikke passordet problemet.';
	@override String get icomLanTroubleshooting => 'Radioen har **én enkelt** fjernstyringsøkt. Når innloggingen ignoreres, er det nesten alltid noe annet som bruker den.\n\n- **Lukk alle andre klienter.** wfview, RS-BA1 eller Icoms Remote Utility koblet til samme radio holder på den ene økten, og innloggingen her blir rett og slett ignorert så lenge.\n- **Sjekk radioens nettverksinnstillinger.** LAN-porten må være koblet til samme nettverk som denne enheten, **Network Control** må være på, og brukernavnet og passordet må være satt opp som en nettverksbruker på radioen.\n- **Portene må samsvare** med radioens Control Port og Serial Port (UDP), eller portene som er videresendt til dem. Feil port blir møtt med stillhet, akkurat som en radio som er av.\n- **Hvis den kobler til, men aldri svarer**, må CI-V-adressen her samsvare med radioens CI-V ADDRESS-meny. Denne oppføringen fyller inn adressen modellen leveres med.\n- **Slå radioen av og på** hvis den blir hengende.';
	@override String get statusStale => 'Svarer ikke';
	@override String get statusDisconnected => 'Ikke tilkoblet';
	@override String get statusConnecting => 'Kobler til…';
	@override String get statusDisconnecting => 'Kobler fra…';
	@override String get statusError => 'Tilkoblingen mislyktes';
	@override String get currentRadioSettings => 'Gjeldende radioinnstillinger';
	@override String get antennaBands => 'Bånd';
	@override String get antennaType => 'Antennetype';
	@override String get antennaTypeRequired => 'Velg en antennetype';
	@override late final _Translations$settings$station$antennaTypes$nb antennaTypes = _Translations$settings$station$antennaTypes$nb._(_root);
	@override String get keyType => 'Nøkkeltype';
	@override String get keyTypeRequired => 'Velg en nøkkeltype';
	@override late final _Translations$settings$station$keyTypes$nb keyTypes = _Translations$settings$station$keyTypes$nb._(_root);
	@override String get softwareIntermediaries => 'Programvare som mellomledd';
	@override String get otherBrands => 'Andre merker';
	@override String get otherEquipment => 'Annet utstyr (antenner, nøkler osv.)';
	@override String get developmentTools => 'Utviklerverktøy';
	@override String get newAntenna => 'Ny antenne';
	@override String get newKey => 'Ny nøkkel';
	@override String get newKeyer => 'WinKeyer (K1EL eller kompatibel)';
	@override String get newMidiController => 'MIDI-kontroller';
	@override String get newGpsReceiver => 'GPS-mottaker (USB, seriell eller nettverk)';
	@override String get newGpsd => 'gpsd (GPS-daemon)';
	@override late final _Translations$settings$station$midi$nb midi = _Translations$settings$station$midi$nb._(_root);
	@override String keyViaRadio({required Object radio}) => 'CAT-keyer i ${radio}';
	@override String keyOnDevice({required Object device}) => 'Nøkkel på ${device}';
	@override String get trackStationInfo => 'Registrer stasjonsinfo for hver QSO';
	@override String get includeStationInfoInAdif => 'Ta med i ADIF-eksporter';
	@override String get whatToTrack => 'Hva skal registreres?';
	@override String get trackFieldRig => 'Transceiver';
	@override String get trackFieldPower => 'Effekt';
	@override String get watts => 'Watt';
	@override String get trackFieldAntenna => 'Antenne';
	@override String get trackFieldKey => 'CW-nøkkel';
	@override String get placeholderConnectDelay => 'Tilkoblingsforsinkelse (ms)';
	@override String get placeholderConnectDelayDescription => 'Hvor lang tid det simulerte handshaket tar. Tomt eller 0 kobler til umiddelbart.';
	@override String get placeholderDropAfter => 'Bryt etter (sekunder)';
	@override String get placeholderDropAfterDescription => 'Bryter tilkoblingen av seg selv, for å teste gjenoppkoblingen. Tomt eller 0 bryter aldri.';
	@override String get placeholderFailConnect => 'La tilkoblingen alltid mislykkes';
	@override String get placeholderConnectFailure => 'Dette utstyret er satt til å avvise tilkoblingen';
	@override String get placeholderFreq => 'Frekvens (kHz)';
	@override String get placeholderFreqDescription => 'Frekvensen denne radioen starter på. Etterpå rapporterer den tilbake det appen stiller den inn på.';
	@override String get placeholderMode => 'Modus';
	@override String get placeholderModeDescription => 'Modusen denne radioen starter i, f.eks. USB, CW, FT8.';
	@override String get placeholderPower => 'Effekt (watt)';
	@override String get placeholderPurpose => 'Bruk denne radioen til å holde oversikt over hvilken rigg du bruker, til bruk i loggen';
	@override String get placeholderReplyDelay => 'Svarforsinkelse (ms)';
	@override String get placeholderReplyDelayDescription => 'Hvor lang tid denne radioen bruker på å rapportere en endring tilbake. Tomt eller 0 svarer umiddelbart.';
	@override String get cwKeyerField => 'CAT CW-keyer';
	@override String get cwKeyerFieldDescription => 'Om denne radioen nøkler CW fra tekst over CAT. Av for en rigg appen ikke kjenner.';
	@override String get voiceMemories => 'Taleminner';
	@override String get voiceMemoriesDescription => 'Hvor mange taleminner radioen spiller av over CAT. 0 for ingen.';
	@override String get voiceMemoriesInvalid => 'Et heltall, 0 eller mer';
	@override String get provides => 'Tilbyr';
	@override String get providesScope => 'Båndscope';
	@override String get providesKeyer => 'CW-keyer';
	@override String get providesVoice => 'Talekeyer';
	@override String get providesSwitch => 'Antenneswitch';
	@override String get providesRotator => 'Rotor';
	@override String get providesAudioMixer => 'Lydmikser';
	@override String get providesSo2rController => 'SO2R-kontroller';
	@override String get providesAntenna => 'Antenne';
	@override String get providesKey => 'CW-nøkkel';
	@override String get yaesuMeterCapture => 'Registrer måleravlesninger';
	@override String get yaesuBinaryMeterCaptureDescription => 'Leser radioens måler for utgangseffekt og flagget for høy SWR under sending og skriver råverdiene til loggen. Brukes til å bygge skalaen Yaesu ikke publiserer — verdiene vises ikke som målere.';
	@override String get kenwoodMeterCaptureDescription => 'Leser radioens S-meter under mottak og effekt-, SWR-, COMP- og ALC-målerne under sending, og skriver råverdiene til loggen. Brukes til å bygge skalaene Kenwood ikke publiserer.';
	@override String get yaesuMeterCaptureDescription => 'Leser radioens PO-, SWR- og ALC-målere under sending og skriver råverdiene til loggen. Brukes til å bygge skalaen Yaesu ikke publiserer — verdiene vises ikke som målere.';
	@override String get telemetryInterval => 'Intervall for måleravlesning (ms)';
	@override String get telemetryIntervalDescription => 'Hvor ofte radioens målere leses mens den sender. La stå tomt for det raskeste denne tilkoblingen klarer, opptil 200 ms.';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => 'Et helt antall millisekunder, ${min} til ${max}';
	@override String get pollInterval => 'Spørreintervall i hvile (ms)';
	@override String pollIntervalDescription({required Object fallback}) => 'Hvor ofte radioen spørres om frekvens og modus når ingen av dem endres. La stå tomt for ${fallback} ms.';
	@override String pollIntervalInvalid({required Object min, required Object max}) => 'Et helt antall millisekunder, ${min} til ${max}';
	@override String get ratedPower => 'Merkeeffekt (W)';
	@override String get ratedPowerDescription => 'Det denne radioen gir ut ved full drive. SDR-programmet dens angir effekten som en andel av dette. La stå tomt for 100 W.';
	@override String ratedPowerInvalid({required Object max}) => 'Et helt antall watt, 1 til ${max}';
	@override String get advancedSettings => 'Avanserte innstillinger';
	@override String get placeholderSwr => 'SWR-avlesning';
	@override String get placeholderSwrDescription => 'Hva denne radioen rapporterer på SWR-måleren under sending. Over 1,8 gir panelet en advarsel.';
	@override String get placeholderSwrInvalid => 'Et tall, 1 eller mer';
	@override String get keyerNone => 'Ingen';
	@override String get cwDialect => 'Dialekt for CW-nøkling';
	@override String get cwDialectDescription => 'Hvilken variant av KY-kommandoen denne radioen godtar. Ingen betyr ingen CW-nøkling over CAT.';
	@override String get cwDialectKenwood => 'Kenwood (KY, fylt ut til 24)';
	@override String get cwDialectElecraft => 'Elecraft (KY-tekst)';
	@override String get voiceDialect => 'Dialekt for talekeyer';
	@override String get voiceDialectDescription => 'Hvordan denne radioen spiller av taleminnene sine over CAT. Ingen betyr ingen taleminner over CAT. Med en dialekt, men uten antall, gjelder dialektens standardantall.';
	@override String get voiceDialectPb => 'Kenwood (PB, TS-590-stil)';
	@override String get voiceDialectK4 => 'Elecraft K4 (PB og DA)';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3 (knappetrykk)';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S med KDVR3 (knappetrykk)';
	@override String get placeholderDiagnostic => 'Simulert';
	@override String get placeholderWholeNumberInvalid => 'Må være et heltall, 0 eller mer';
	@override String get placeholderFreqInvalid => 'Må være en frekvens i kHz, større enn null';
	@override String get placeholderModeInvalid => 'Må være et modusnavn, f.eks. USB, CW, FT8';
	@override String get simulatedSwitchAntennas => 'Antenner';
	@override String get simulatedSwitchRadios => 'Radioporter';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => 'Et heltall, ${min} til ${max}';
	@override String get switchLayout => 'Oppsett';
	@override String get switchLayoutDescription => 'Hvilken side av switchen radioene dine er koblet til.';
	@override String get switchLayoutRequired => 'Velg hvordan switchen er koblet';
	@override String switchCommandRefused({required Object command, required Object code}) => 'Switchen avviste "${command}" (feil ${code})';
	@override String get switchBusyTransmitting => 'Den porten sender — antennen ble ikke byttet';
	@override String get switchNoAntenna => 'Ingen';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => '${antennas} antenner, ${radios} radioer';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => '${antennas} antenner, 1 radio';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 antenne, ${radios} radioer';
	@override String get switchCommonPort => 'Felles';
	@override String get dcnAddress => 'Enhetsadresse';
	@override String get dcnAddressDescription => 'Adressen som er satt med DIP-bryterne på modulen. En koaksrelémodul er satt til 2 fra fabrikken.';
	@override String get dcnAddressRequired => 'Må være en enhetsadresse fra 1 til 99';
	@override String switchPortLabel({required Object port}) => 'Port ${port}';
	@override String get switchPortAutoHint => 'følger bånddata';
	@override String get switchPortTransmittingHint => 'sender — kan ikke endres nå';
	@override String get switchCurrentStateHeader => 'Gjeldende tilstand';
	@override String get switchCurrentStateDescription => 'Hvilken antenne hver radioport er på akkurat nå. Endringer trer i kraft umiddelbart.';
	@override String get switchWiringHeader => 'Kabling';
	@override String get switchWiringDescription => 'Gi hver antenneport navnet du kjenner den under, og velg hvilken av antennene dine som er koblet til den.';
	@override String get switchPortNamePlaceholder => 'Ditt navn på den';
	@override String get switchPortAntenna => 'Antenne';
	@override String get switchPortInhibitedHint => 'sending sperret';
	@override String get rotatorAxes => 'Akser';
	@override String get rotatorAxesDescription => 'Om rotoren dreier bare i asimut, eller også i elevasjon (en G-5500 eller lignende).';
	@override String get rotatorAxesAzimuth => 'Bare asimut';
	@override String get rotatorAxesAzimuthElevation => 'Asimut og elevasjon';
	@override String get rotatorAzimuthOffset => 'Asimutoffset';
	@override String get rotatorAzimuthOffsetDescription => 'Grader som legges til det kontrolleren leser av, når nullpunktet ikke er rettvisende nord. Dreiningen korrigeres tilsvarende.';
	@override String get rotatorElevationOffset => 'Elevasjonsoffset';
	@override String get rotatorAzimuthMin => 'Laveste asimut';
	@override String get rotatorAzimuthMax => 'Høyeste asimut';
	@override String get rotatorAzimuthMaxDescription => 'I kontrollerens egne grader. Over 360 for en rotor med overlapp, som da tar den korteste veien.';
	@override String get rotatorElevationMin => 'Laveste elevasjon';
	@override String get rotatorElevationMax => 'Høyeste elevasjon';
	@override String get rotatorElevationMaxDescription => 'I kontrollerens egne grader. Over 90 for en rotor som kan vippe over.';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => 'Hele grader, ${min} til ${max}';
	@override String get rotatorLimitsInvalid => 'Den laveste grensen må være under den høyeste';
	@override String get rotatorPollInterval => 'Spørreintervall (ms)';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'Hvor ofte rotoren spørres om hvor den peker. La stå tomt for ${fallback} ms.';
	@override String get rotatorAxesRequired => 'Velg hvilke akser rotoren dreier om';
	@override String get rotatorRefused => 'Kontrolleren avviste en kommando. Sjekk at den er satt til GS-232-modus.';
	@override String get buddihexStuck => 'Masten sluttet å dreie før den nådde dit den sist ble sendt. Sjekk om noe står i veien, og drei den deretter mer enn 5° fra der den står for å fjerne denne feilen.';
	@override String get buddihexCompassMissing => 'Rotorens kontroller finner ikke kompasset sitt. Sjekk kablingen mellom kompasset og kontrollerkortet.';
	@override String get buddihexCompassNotReady => 'Rotorens kompass er ikke klart ennå. Slå kontrolleren av og på hvis dette ikke går over.';
	@override String get buddihexCompassCalibration => 'Rotorens kompass besto ikke kalibreringssjekken da kontrolleren startet. Slå kontrolleren av og på for å sjekke det på nytt.';
	@override String get buddihexFault => 'Rotorens kontroller melder om en feil med kompasset.';
	@override String get buddihexTroubleshooting => 'Kontrolleren til BuddiHex-rotoren svarer over WiFi, på UDP-port 4210:\n\n- **På sitt eget WiFi-nettverk**, det den lager inntil den er satt opp (med navnet ESP- og seks bokstaver og sifre), er adressen 192.168.4.1. Koble denne enheten til det nettverket først.\n- **På ditt WiFi**, når du har lagt det inn på kontrollerens nettside, bruker du adressen ruteren din ga den: i ruterens enhetsliste heter kontrolleren ESP- og de samme seks bokstavene og sifrene.\n- **Kalibrer retningen etter hver oppstart**: pek antennen mot rettvisende nord, og trykk deretter Calibrate North på kontrollerens nettside. Den glemmer kalibreringen når den slås av, og rapporterer kompassets magnetiske retning inntil da.\n- **På Mac, iPhone eller iPad** trenger Ham2K Power Logger tilgang til lokalt nettverk (Innstillinger → Personvern og sikkerhet → Lokalt nettverk).';
	@override String rotctldRefused({required Object code}) => 'rotctld avviste kommandoen (Hamlib-feil ${code}).';
	@override String rotctldReadFailed({required Object code}) => 'rotctld kunne ikke lese hvor rotoren peker (Hamlib-feil ${code}).';
	@override String rotctldPastLimits({required Object code}) => 'rotctld avviste den retningen fordi den er utenfor rotorens grenser (Hamlib-feil ${code}). Sjekk grensene rotctld ble startet med.';
	@override String rotctldTimedOut({required Object code}) => 'rotctld fikk ikke svar fra rotoren (Hamlib-feil ${code}). Sjekk rotorens tilkobling til datamaskinen som kjører rotctld.';
	@override String get rotctldUnreadable => 'Noe svarer på denne porten, men ikke slik rotctld gjør. Sjekk vert og port.';
	@override String get rotctldTroubleshooting => 'Dette kobler til en **rotctld-daemon du kjører selv**, ikke direkte til rotoren — Hamlibs backend snakker med kontrolleren og støtter de fleste av dem.\n\n- **Daemonen må allerede kjøre**, f.eks. `rotctld -m 601 -r /dev/ttyUSB0` for en GS-232A. Finn modellnummeret til kontrolleren din med `rotctl -l`.\n- **Fra en annen maskin** må du slippe port 4533 gjennom brannmuren på den maskinen. rotctld lytter på alle adresser med mindre den er startet med `-T`.\n- **Port** er 4533 med mindre du startet daemonen med `-t`.\n- **PstRotator** svarer også, med **Gpredict** valgt som tracker og Tracking på.\n- Rotoren dreies bare så langt som grensene rotctld håndhever, og som den selv rapporterer — angi dem med `-C min_az=…,max_az=…` når du starter den. Offsetene her er for en kontroller der nullpunktet ikke er rettvisende nord.';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} enhet',
		other: '${count} enheter',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => 'Søker etter satellitter';
	@override String gpsSearchingWith({required Object satellites}) => 'Søker · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} satellitt',
		other: '${count} satellitter',
	);
	@override String get everywareUser => 'Bruker';
	@override String get everywareUserDescription => 'Bare når serveren ber om innlogging. La det ellers stå tomt.';
	@override String get everywarePassword => 'Passord';
	@override String get everywareNeedsLogin => 'Denne serveren ber om bruker og passord.';
	@override String get everywareLoginRefused => 'Serveren avviste denne brukeren og dette passordet.';
	@override String get everywareServerOffline => 'Koble til Everyware-serveren dens først.';
	@override String get everywareRotorUnreachable => 'Serveren når ikke kontrolleren til denne rotoren.';
	@override String get everywareDeviceGone => 'Serveren har ikke lenger denne enheten.';
	@override String get everywareNoDirectionOpen => 'Alle retninger er sperret av en annen switch.';
	@override String everywarePositionLocked({required Object position}) => '${position} er sperret av en annen switch.';
	@override String get everywareDevicesHeader => 'Enheter';
	@override String get everywareDevicesDescription => 'Hver enhet som slås på, blir eget utstyr, i denne listen og i alle paneler. Slår du av en, fjernes den.';
	@override String get everywareDevicesDisconnected => 'Koble til for å se denne serverens rotorer og switcher.';
	@override String get everywareDevicesLastSeen => 'Ikke tilkoblet: dette er det serveren hadde sist den var tilkoblet.';
	@override String get everywareKindRotor => 'Rotor';
	@override String get everywareKindSwitch => 'Switch';
	@override String get everywareKindMap => 'Retningsswitch';
	@override String get everywareKindBand => 'Båndswitch';
	@override String get everywareKindBank => 'Av/på-switchbank, støttes ikke ennå';
	@override String get everywareKindStack => 'Stack, støttes ikke ennå';
	@override String get everywareFollowHeader => 'Automatisk omkobling';
	@override String get everywareFollowRadio => 'Følger';
	@override String get everywareFollowRadioA => 'Radio A';
	@override String get everywareFollowRadioB => 'Radio B (SO2R)';
	@override String get everywareFollowBand => 'Følg radioens bånd';
	@override String get everywareFollowBandDescription => 'Velger posisjonen som dekker hovedradioens frekvens hver gang den endres. Andre som deler stasjonen, ser også at den bytter.';
	@override String get everywareFollowBearing => 'Pek mot stasjonen som kjøres';
	@override String get everywareFollowBearingDescription => 'Velger retningen nærmest stasjonen i kallesignalfeltet hver gang den endres. Andre som deler stasjonen, ser også at den bytter.';
	@override String get everywareTroubleshooting => 'Dette kobler til en **GH Everyware-server**, programmet som deler en stasjons Green Heron-rotorer og -switcher over nettverket.\n\n- **Port** er 17220 med mindre serveren er satt opp på en annen. Utenfra stasjonens nettverk må ruteren videresende den porten til serverens datamaskin.\n- **Bruker og passord** bare når serveren har brukerautentisering slått på. La ellers begge stå tomme.\n- **Serveren tar imot et begrenset antall klienter**, fire med mindre noe annet er satt. Når den er full, lukk en annen klient og koble til igjen.\n- Når du er tilkoblet, kryss av for rotorene og switchene du vil ha under **Enheter**. Hver av dem blir eget utstyr, i denne listen og i alle paneler.\n- **Andre operatører kan dele stasjonen.** Å dreie en rotor eller bytte antenne her flytter den for alle.';
	@override String get pstRotatorTroubleshooting => 'PstRotator svarer først når den er satt opp for det, og sier ellers ingenting:\n\n- **Slå på UDP Control** i PstRotators Setup-meny.\n- **Bruk samme port**: Communication → UDP Control Port, 12000 med mindre den er endret. PstRotator svarer på neste port oppover (12001), som må være ledig på denne enheten.\n- **Koble PstRotator til kontrolleren sin.** Før det er gjort, svarer den ingenting over UDP.\n- **Slipp den gjennom brannmuren** på PC-en som kjører PstRotator, og på denne enheten, som lytter etter svarene.\n- **På Mac, iPhone eller iPad** trenger Ham2K Power Logger tilgang til lokalt nettverk (Innstillinger → Personvern og sikkerhet → Lokalt nettverk).';
	@override String rotatorCurrentStateHeader({required Object position}) => 'Gjeldende tilstand: ${position}';
	@override String get rotatorDisconnected => 'frakoblet';
	@override String rotatorAzimuthReading({required Object degrees}) => '${degrees}° asimut';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '${degrees}° az';
	@override String rotatorElevationReading({required Object degrees}) => '${degrees}° elevasjon';
	@override String rotatorElevationReadingShort({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNoReading => 'Venter på at kontrolleren skal rapportere posisjonen sin…';
	@override String get rotatorNotResponding => 'svarer ikke';
	@override String rotatorHeldAtLimit({required Object heading}) => 'Dreier til ${heading}, så langt grensene til denne rotoren tillater';
	@override String get rotatorTargetAzimuth => 'Drei til asimut';
	@override String get rotatorTargetAzimuthShort => 'Drei til az';
	@override String get rotatorTargetElevation => 'Drei til elevasjon';
	@override String get rotatorTargetElevationShort => 'Drei til el';
	@override String get rotatorAzimuthInvalid => 'Må være 0 til 360';
	@override String get rotatorElevationInvalid => 'Må være 0 til 180';
	@override String get rotatorTurn => 'Drei';
	@override String get rotatorStop => 'Stopp';
	@override String get amplifierDisconnected => 'Frakoblet';
	@override String get amplifierOperate => 'Operate';
	@override String get amplifierStandby => 'Standby';
	@override String amplifierAntenna({required Object port}) => 'Ant ${port}';
	@override String get amplifierLevelLow => 'Lav';
	@override String get amplifierLevelMid => 'Middels';
	@override String get amplifierLevelHigh => 'Høy';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W, SWR ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => 'ingen bånd';
	@override String amplifierAlarmLine({required Object alarm}) => 'Alarm: ${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model}: ${reading}';
	@override String get amplifierOff => 'Av, eller svarer ikke';
	@override String get amplifierWaiting => 'Venter på at forsterkeren skal rapportere…';
	@override String get amplifierHeldOn => 'Holdes på av denne datamaskinen. Forsterkerens egen strømbryter kan ikke slå den av så lenge dette varer: bruk Slå av.';
	@override String get amplifierKeyOperate => 'Operate';
	@override String get amplifierKeyStandby => 'Standby';
	@override String get amplifierKeyTune => 'Avstem';
	@override String get amplifierKeyAntenna => 'Antenne';
	@override String get amplifierKeyInput => 'Inngang';
	@override String get amplifierKeyLevel => 'Effektnivå';
	@override String get amplifierKeyBandDown => 'Bånd ned';
	@override String get amplifierKeyBandUp => 'Bånd opp';
	@override String get amplifierPowerOn => 'Slå på';
	@override String get amplifierPowerOff => 'Slå av';
	@override String get amplifierPowerUnsupported => 'Denne tilkoblingen kan ikke slå på forsterkeren. Det krever DTR-linjen på forsterkerens egen port, på en datamaskin.';
	@override String get amplifierPowerFailed => 'Porten ville ikke endre DTR-linjen sin.';
	@override String get amplifierPowerDisconnected => 'Ikke tilkoblet, så ingenting ble sendt til forsterkeren.';
	@override late final _Translations$settings$station$amplifierWarnings$nb amplifierWarnings = _Translations$settings$station$amplifierWarnings$nb._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$nb amplifierAlarms = _Translations$settings$station$amplifierAlarms$nb._(_root);
	@override String get configUnreadable => 'De lagrede innstillingene for denne radioen kunne ikke leses. Åpne innstillingene og oppgi dem på nytt, eller fjern radioen og legg den til igjen.';
	@override String get serialUnavailableHere => 'Serieporter er ikke tilgjengelige på iPhone eller iPad. Koble til denne radioen via Bluetooth eller nettverket.';
	@override String get transportUnavailableHere => 'Tilkoblingen til denne radioen er ikke tilgjengelig på denne enheten.';
	@override String get autoConnectHeld => 'Denne appen sluttet å svare forrige gang den koblet til denne radioen, så den koblet ikke til av seg selv denne gangen. Trykk Koble til for å prøve igjen.';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$nb extends Translations$settings$offlineData$en {
	_Translations$settings$offlineData$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Offlinedata';
	@override String get noFiles => 'Ingen datafiler';
	@override String get noFilesDescription => 'Aktiver aktivitets- eller oppslagsutvidelser for å laste ned offlinedataene deres her.';
	@override String get refresh => 'Oppdater';
	@override String get refreshing => 'Oppdaterer…';
	@override String get updateAll => 'Oppdater alle';
	@override String get updatingAll => 'Oppdaterer alle datafiler…';
	@override String get neverDownloaded => 'Aldri lastet ned';
	@override String get updatedJustNow => 'Oppdatert akkurat nå';
	@override String updatedDaysAgo({required Object days}) => 'Oppdatert for ${days}d siden';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => 'Oppdatert for ${days}d ${hours}t siden';
	@override String updatedHoursAgo({required Object hours}) => 'Oppdatert for ${hours}t siden';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => 'Oppdatert for ${hours}t ${minutes}m siden';
	@override String updatedMinutesAgo({required Object minutes}) => 'Oppdatert for ${minutes}m siden';
	@override String lastDownloadRefused({required Object imported, required Object existing}) => 'Den siste nedlastingen hadde bare ${imported} av ${existing} poster og ble ikke brukt. Oppdater for å godta den.';
	@override String get extensionsSection => 'Utvidelser';
}

// Path: settings.profiles
class _Translations$settings$profiles$nb extends Translations$settings$profiles$en {
	_Translations$settings$profiles$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get notSet => 'Ikke angitt';
	@override String get personalInfo => 'Personlig info';
	@override String get personalInfoNote => 'Dette kan bli tatt med i genererte logger når det er relevant for innsending';
	@override String get name => 'Navn';
	@override String get email => 'E-post';
	@override String get club => 'Klubb';
	@override String get arrlSection => 'ARRL-seksjon';
	@override String get racSection => 'RAC-seksjon';
	@override String get section => 'Seksjon';
}

// Path: settings.search
class _Translations$settings$search$nb extends Translations$settings$search$en {
	_Translations$settings$search$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get clear => 'Tøm';
	@override String get hint => 'Søk i innstillinger';
}

// Path: settings.developer
class _Translations$settings$developer$nb extends Translations$settings$developer$en {
	_Translations$settings$developer$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => 'Aktiver utvikleradvarsler, feilsøkingslogger og verktøy.';
	@override String get experiments => 'Eksperimenter';
	@override String get showIdleMetrics => 'Vis tomgangsmålinger';
	@override String get showIdleMetricsDescription => 'Vis i statuslinjen hvor mye utvidelsesmotoren har gått på tomgang det siste sekundet. Trykk på den for snittene over 10 og 60 sekunder.';
	@override String idleMetricsReadout({required Object percent}) => '${percent}% tomgang';
	@override String get idleMetricsAverages => 'Snitt tomgang:';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}s ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} aktivert',
		other: '${count} aktivert',
	);
	@override String get patchTrack => 'Spor for kodeoppdateringer';
	@override String get patchTrackDescription => 'Hvilken ring for trådløse kodeoppdateringer denne enheten følger. Mer eventyrlystne ringer får rettelser tidligere, men mindre testet. Kodeoppdateringer tas i bruk ved neste omstart.';
	@override String get trackStable => 'Stabil';
	@override String get trackUnstable => 'Ustabil';
	@override String get trackBleeding => 'Dagsfersk';
	@override String checkingTrack({required Object track}) => 'Sjekker etter kodeoppdatering på "${track}"…';
	@override String get patchDownloaded => 'Kodeoppdatering lastet ned — start appen på nytt for å ta den i bruk.';
	@override String noNewPatch({required Object track}) => 'Ingen ny kodeoppdatering på "${track}".';
	@override String get noPatchInstalled => 'Ingen kodeoppdatering installert — kjører den utgitte builden.';
	@override String runningPatch({required Object patch}) => 'Kjører kodeoppdatering #${patch}.';
	@override String get deepLinks => 'Dyplenker';
	@override String get registerUrlSchemes => 'Registrer URL-skjemaer';
	@override String get registerUrlSchemesDescription => 'La com.ham2k://-lenker åpne denne kopien av appen';
	@override String get registerUrlSchemesDone => 'Denne kopien åpner nå com.ham2k://-lenker';
	@override String registerUrlSchemesFailed({required Object error}) => 'Kunne ikke registrere: ${error}';
	@override String get diagnostics => 'Diagnostikk';
	@override String get importExport => 'Import / eksport';
	@override String get systemInformation => 'Systeminformasjon';
	@override String get appVersion => 'Appversjon';
	@override String get dataFolder => 'Datamappe';
	@override String get worktree => 'Worktree';
	@override String get launchedAt => 'Startet';
	@override String get loading => '(laster…)';
	@override String get panelLoadFailed => 'Kunne ikke laste dette innstillingspanelet.';
	@override String get extDevServer => 'Utviklingsserver for utvidelser';
	@override String get extensionSettings => 'Utvidelsesinnstillinger';
	@override String get extDevServerDescription => 'Last utvidelser fra en utviklingsserver på nettverket ditt, og last dem inn på nytt når du lagrer.';
	@override String get extDevServerAddress => 'Serveradresse';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => 'Koble til';
	@override String get extDevServerDisconnect => 'Koble fra';
	@override String get extDevServerConnecting => 'Kobler til…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Leverer ${count} utvidelse: ${keys}',
		other: 'Leverer ${count} utvidelser: ${keys}',
	);
	@override String get extDevServerDisconnected => 'Ikke tilkoblet';
	@override String extDevServerLastReload({required Object key, required Object time}) => 'Siste innlasting: ${key} kl. ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} utvidelse lar seg ikke bygge',
		other: '${count} utvidelser lar seg ikke bygge',
	);
	@override String extDevServerRefused({required Object reasons}) => 'Ikke lastet fra serveren: ${reasons}';
	@override String get extDevLink => 'Utviklerverktøy på denne datamaskinen';
	@override String extDevLinkListening({required Object port}) => 'h2kext-dev, kjørt i mappen til en utvidelse, ber her om å få laste den (port ${port}).';
	@override String get extDevLinkStarting => 'Gjør klar til å lytte etter utviklerverktøy…';
	@override String extDevLinkUnavailable({required Object ports}) => 'Utviklerverktøy når ikke denne appen: portene ${ports} er alle opptatt.';
	@override String extDevLinkPortTaken({required Object port}) => 'Utviklerverktøy når ikke denne appen: port ${port} er opptatt.';
	@override String extDevLinkFailed({required Object error}) => 'Utviklerverktøy når ikke denne appen: ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => 'Kjøre en utvidelse fra ${tool}?';
	@override String extDevLinkBody({required Object tool, required Object keys, required Object dir}) => '${tool} ber om å få laste ${keys} fra ${dir}, og laste den inn på nytt når du lagrer.';
	@override String get extDevLinkWarning => 'Den kjører til appen avsluttes, og kan gjøre alt en installert utvidelse har lov til. Tillat det bare hvis du startet den selv.';
	@override String get extDevLinkAllow => 'Tillat';
	@override String get extDevLinkDeny => 'Ikke tillat';
	@override String get catalog => 'Utvidelseskatalog';
	@override String get catalogSearchTracks => 'Spor for katalogsøk';
	@override String get catalogSearchStable => 'Bare stabil';
	@override String get catalogSearchUnstable => 'Ustabil eller bedre';
	@override String get catalogSearchBleeding => 'Dagsfersk eller bedre';
}

// Path: settings.about
class _Translations$settings$about$nb extends Translations$settings$about$en {
	_Translations$settings$about$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get notices => 'Varsler og meldinger';
	@override String get noticesDescription => 'Kunngjøringer og statusmeldinger';
	@override String get releaseNotes => 'Versjonsmerknader';
	@override String get copiedVersion => 'Versjonsdetaljer kopiert til utklippstavlen';
	@override String get credits => 'Krediteringer';
	@override String get creditsDescription => 'Folkene som lager denne appen';
}

// Path: settings.credits
class _Translations$settings$credits$nb extends Translations$settings$credits$en {
	_Translations$settings$credits$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Krediteringer';
	@override String createdBy({required Object callsign}) => 'Opprettet av ${callsign}';
	@override String openSource({required Object app}) => '${app} er åpen kildekode';
	@override String get checkOutCode => 'Sjekk ut koden og bidra på GitHub!';
	@override String get teamPoLo => 'Team PoLo';
	@override String get creator => 'Skaper og ledende utvikler';
	@override String get developer => 'Utvikler';
	@override String get leadSupport => 'Ledende støtte og dokumentasjon';
	@override String get moreContributors => 'Flere bidragsytere';
	@override String codeContributor({required Object contributions}) => 'Kodebidragsyter: ${contributions}';
	@override String get documentation => 'Dokumentasjon';
}

// Path: settings.panels
class _Translations$settings$panels$nb extends Translations$settings$panels$en {
	_Translations$settings$panels$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Appinnstillinger';
	@override String get settingsDescription => 'Få appen til å virke slik du vil';
	@override String get commonSettings => 'Vanlige innstillinger';
	@override String get syncDescription => 'Sikkerhetskopier og synkroniser loggene dine mellom enheter';
	@override String get accountsDescription => 'Innloggingsdetaljer for tjenester, offlinedata og mer';
	@override String get extensions => 'Utvidelser og funksjoner';
	@override String get extensionsDescription => 'Aktiviteter, konkurranser, dashbordpaneler og flere funksjoner';
	@override String get profilesDescription => 'Operatørens kallesignal og stasjonsprofil';
	@override String get stationProfiles => 'Stasjonsprofiler';
	@override String get developerSettings => 'Utviklerinnstillinger';
	@override String get developerSettingsDescription => 'Verktøy for feilsøking og utvikling';
	@override String get about => 'Om';
	@override String get aboutDescription => 'Versjon, krediteringer og juridisk informasjon';
	@override String get unavailableTitle => 'Noen innstillinger er utilgjengelige';
	@override String get unavailableText => 'Kjøremiljøet for utvidelser kunne ikke starte, så innstillinger fra utvidelser mangler.';
	@override String get station => 'Stasjonsoppsett';
	@override String get stationDescription => 'CAT-styring og flere alternativer';
	@override String get peers => 'Andre enheter';
	@override String get peersDescription => 'Koble til andre enheter i nærheten';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$nb extends Translations$settings$gridPrecisionOpts$en {
	_Translations$settings$gridPrecisionOpts$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get six => '6 sifre (FN31pr)';
	@override String get eight => '8 sifre (FN31pr55)';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$nb extends Translations$settings$gridPrecisionDescription$en {
	_Translations$settings$gridPrecisionDescription$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get six => '6 sifre';
	@override String get eight => '8 sifre';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$nb extends Translations$settings$systemLists$en {
	_Translations$settings$systemLists$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => 'Gjeldende radio';
	@override String radioForPosition({required Object position}) => 'Radio for posisjon ${position}';
	@override String get currentRadioPhrase => 'den konfigurerte hovedradioen';
	@override String radioForPositionPhrase({required Object position}) => 'radioen valgt for posisjon ${position}';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$nb extends Translations$themes$modeFixed$en {
	_Translations$themes$modeFixed$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get light => 'Dette temaet er alltid i lys modus';
	@override String get dark => 'Dette temaet er alltid i mørk modus';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$nb extends Translations$keyboardShortcuts$sets$en {
	_Translations$keyboardShortcuts$sets$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get label => 'Snarveissett';
	@override String get title => 'Sett med tastatursnarveier';
	@override String get manage => 'Administrer snarveissett…';
	@override String get appDefaults => 'Appens standarder';
	@override String get carriedName => 'Mine snarveier';
	@override String get appDefaultsLocked => 'Appens standarder er appens egne taster. For å endre dem dupliserer du Appens standarder i Administrer snarveissett… og bruker kopien.';
	@override String get fileLabel => 'Ham2K-tastatursnarveier';
	@override String get fileStem => 'Tastatursnarveier';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$nb extends Translations$keyboardShortcuts$command$en {
	_Translations$keyboardShortcuts$command$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'Åpne kommandodialogen';
	@override String get toggleTheme => 'Bytt mellom lyst og mørkt';
	@override String get toggleLanguage => 'Bytt mellom engelsk og spansk';
	@override String get fontScaleUp => 'Større tekst';
	@override String get fontScaleDown => 'Mindre tekst';
	@override String get fontScaleReset => 'Normal tekststørrelse';
	@override String get densityLooser => 'Luftigere oppsett';
	@override String get densityDenser => 'Tettere oppsett';
	@override String get densityAuto => 'Automatisk tetthet i oppsettet';
	@override String get find => 'Finn i loggen';
	@override String keyerMessage({required Object n}) => 'Send melding ${n}';
	@override String get keyboardMode => 'Tastaturmodus på eller av';
	@override String get stopKeying => 'Stopp sending';
	@override String get toggleStyle => 'Bytt mellom Run og S&P';
	@override String get ptt => 'PTT (push to talk)';
	@override String get so2rStereo => 'SO2R: lytt til begge radioene, eller bare den som har fokus';
	@override String get wipe => 'Tøm kontakten som logges';
	@override String get nextSuggestion => 'Neste foreslåtte kallesignal';
	@override String get previousSuggestion => 'Forrige foreslåtte kallesignal';
	@override String get vfoFineUp => 'VFO opp ett fint trinn';
	@override String get vfoFineDown => 'VFO ned ett fint trinn';
	@override String get vfoCoarseUp => 'VFO opp ett grovt trinn';
	@override String get vfoCoarseDown => 'VFO ned ett grovt trinn';
	@override String get spotsNext => 'Neste spot oppover båndet';
	@override String get spotsPrevious => 'Neste spot nedover båndet';
	@override String get spotsNextMult => 'Neste nye multiplikator oppover båndet';
	@override String get spotsPreviousMult => 'Neste nye multiplikator nedover båndet';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$nb extends Translations$keyboardShortcuts$fixed$en {
	_Translations$keyboardShortcuts$fixed$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'Skriving av kallesignaler';
	@override String get escape => 'Stopp sending, gå ett steg tilbake, eller lukk';
	@override String get enter => 'Logg kontakten';
	@override String get space => 'Neste felt';
	@override String get tab => 'Neste eller forrige felt';
	@override String get arrows => 'Flytt mellom felt, kontroller og loggen';
	@override String get walk => 'Bla sidevis gjennom loggen, eller gå til endene av den';
	@override String get undo => 'Angre en tømming eller en sletting';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$nb extends Translations$keyboardShortcuts$editor$en {
	_Translations$keyboardShortcuts$editor$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'Legg til snarvei';
	@override String get listening => 'Trykk tastene for snarveien…';
	@override String get listeningHint => 'Esc stopper lyttingen';
	@override String get addMidi => 'Legg til MIDI-kontroll';
	@override String get listeningMidi => 'Trykk på en knapp på MIDI-kontrolleren din…';
	@override String get midiNoController => 'Ingen MIDI-kontroller er tilkoblet. Legg til en i Stasjonsoppsett.';
	@override String midiMappedInController({required Object controller}) => 'Den kontrollen er tilordnet i de egne innstillingene til ${controller}, som går foran en snarvei.';
	@override String get midiAlready => 'Den kontrollen er allerede her.';
	@override String midiMoves({required Object command}) => 'Den utløste ${command}; lagrer du, flyttes den hit.';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => 'Legg til';
	@override String refusedFixed({required Object keys}) => '${keys} tilhører loggingsfeltene eller en dialog, og kan ikke endres.';
	@override String refusedCallsign({required Object keys}) => '${keys} er slik kallesignaler skrives. Hold inne Cmd, Ctrl eller Alt sammen med den.';
	@override String reserved({required Object keys}) => 'Systemet kan ta ${keys} før appen ser den.';
	@override String callField({required Object keys}) => '${keys} skrives også i kallesignalfeltet, for tidskommandoene og båndtaggene. Er den knyttet til en snarvei, vinner snarveien der.';
	@override String already({required Object keys}) => '${keys} er allerede en av tastene for denne kommandoen.';
	@override String takeIt({required Object keys, required Object command}) => 'Ta ${keys} fra “${command}”';
	@override String get resetDefault => 'Nullstill til standard';
	@override String get remove => 'Fjern';
	@override String get commandLabel => 'Kommando';
	@override String get commandHint => 'Oppgi en gyldig kommando, eller flere kommandoer atskilt med ";"';
	@override String get removeCommand => 'Fjern kommando';
	@override String commandUnknown({required Object text}) => 'Ingen kommando lyder “${text}”';
	@override String get noShortcuts => 'Ingen tast ennå';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$nb extends Translations$keyboardShortcuts$file$en {
	_Translations$keyboardShortcuts$file$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'Importer snarveier';
	@override String writtenOn({required Object platform}) => 'Skrevet på ${platform}.';
	@override String get writtenOnUnknown => 'Filen sier ikke hvilket tastatur den ble skrevet på.';
	@override String get translate => 'Hva skal hver av disse tastene være på dette tastaturet?';
	@override String get leaveOut => 'Utelat disse snarveiene';
	@override String unknown({required Object commands}) => 'Ukjent i denne versjonen, så utelatt: ${commands}';
	@override String unreadableChords({required Object chords}) => 'Ikke snarveier, så utelatt: ${chords}';
	@override String refusedChords({required Object chords}) => 'Taster appen beholder for seg selv, så utelatt: ${chords}';
	@override String conflicts({required Object keys}) => 'Knyttet til mer enn én kommando etter importen: ${keys}';
	@override String get importAction => 'Importer';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$nb extends Translations$keyboardShortcuts$modifier$en {
	_Translations$keyboardShortcuts$modifier$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Command';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$nb extends Translations$keyboardShortcuts$platform$en {
	_Translations$keyboardShortcuts$platform$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$nb extends Translations$sharedOperations$proposed$en {
	_Translations$sharedOperations$proposed$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => 'Medlemmene tok vare på ${title} mens enhetene dine var borte';
	@override String get keptAny => 'Medlemmene tok vare på en av de delte operasjonene dine mens enhetene dine var borte';
	@override String get review => 'Gå gjennom';
	@override String get title => 'Det medlemmene tok vare på';
	@override String get body => 'Mens enhetene dine var borte, tok medlemmenes enheter vare på denne delte operasjonen. Aksepter for å legge den til i loggene dine med alt de tok vare på.';
	@override String station({required Object call}) => 'Stasjon: ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} kontakt',
		other: '${count} kontakter',
	);
	@override String members({required Object calls}) => 'Tatt vare på av ${calls}';
	@override String get accept => 'Aksepter';
	@override String get unreadable => 'Kunne ikke lese det medlemmene tok vare på. Prøv igjen senere';
	@override String get gone => 'Det er ikke lenger noe som venter for denne operasjonen';
	@override String get notTaken => 'Kunne ikke legge til denne operasjonen i loggene dine';
	@override String get noRecord => 'Medlemmene tok vare på kontakter, men ikke selve operasjonen. Prøv igjen når de har synkronisert';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$nb extends Translations$sharedOperations$ended$en {
	_Translations$sharedOperations$ended$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => '${title} er avsluttet. Beholde en kopi i loggene dine?';
	@override String get offerAny => 'En delt operasjon er avsluttet. Beholde en kopi i loggene dine?';
	@override String get keep => 'Behold en kopi';
	@override String get noThanks => 'Nei takk';
	@override String notKept({required Object title}) => 'Kunne ikke beholde en kopi av ${title}. Prøve igjen?';
	@override String get untitled => 'en delt operasjon';
	@override String purgedEnded({required Object title}) => 'Fjernet ${title} fra denne enheten: delingen er avsluttet';
	@override String purgedRemoved({required Object title}) => 'Fjernet ${title} fra denne enheten: du ble fjernet fra den';
	@override String purgedLeft({required Object title}) => 'Fjernet ${title} fra denne enheten: du forlot den';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$nb extends Translations$sharedOperations$refused$en {
	_Translations$sharedOperations$refused$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Endring ikke lagret';
	@override String get sharingEnded => 'Denne delte operasjonen er avsluttet. Du kan fortsatt lese den, men ikke endre den';
	@override String get notAdmitted => 'Denne enheten deltar ikke i denne delte operasjonen akkurat nå, så den kan ikke endre den';
	@override String get noMaker => 'Synkronisering må være på og koblet til kontoen din for å logge i denne delte operasjonen';
	@override String get viewOnly => 'Du kan se denne delte operasjonen, men ikke logge i den';
	@override String get notOwnContact => 'I denne delte operasjonen kan du bare endre kontaktene denne enheten har logget';
	@override String get needsManage => 'Bare eieren eller en administrator av denne delte operasjonen kan endre det';
	@override String get needsOwner => 'Bare eieren av denne delte operasjonen kan endre det';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$nb extends Translations$wrapped$footer$en {
	_Translations$wrapped$footer$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call}s';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$nb extends Translations$wrapped$intro$en {
	_Translations$wrapped$intro$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Ditt';
	@override String get onTheAir => 'på lufta';
	@override String counting({required Object percent}) => 'Stiller inn… ${percent}%';
	@override String get error => 'Kunne ikke lese loggen din';
	@override String notEnough({required Object count, required Object year}) => 'Wrapped trenger ${count} QSOer i ${year}';
	@override String get swipe => 'Sveip opp for å pakke opp året ditt!';
	@override String get swipeDesktop => 'Rull ned for å pakke opp året ditt!';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$nb extends Translations$wrapped$totals$en {
	_Translations$wrapped$totals$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'I år logget du';
	@override String get qsos => 'QSOer';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'i ${fmtCount} operasjon',
		other: 'i ${fmtCount} operasjoner',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'på ${fmtCount} dag',
		other: 'på ${fmtCount} forskjellige dager',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'i løpet av en time på lufta',
		other: 'i løpet av ${fmtCount} timer på lufta',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'i løpet av et minutt på lufta',
		other: 'i løpet av ${fmtCount} minutter på lufta',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${fmtCount} minutt',
		other: '${fmtCount} minutter',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${fmtCount} time',
		other: '${fmtCount} timer',
	);
	@override String every({required Object every}) => 'Det er ${every} mellom hver QSO,';
	@override String get allYear => 'hele året.';
}

// Path: wrapped.bandsModes
class _Translations$wrapped$bandsModes$nb extends Translations$wrapped$bandsModes$en {
	_Translations$wrapped$bandsModes$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Hjemmet ditt på skalaen var';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${freq} · ${fmtCount} QSO',
		other: '${freq} · ${fmtCount} QSOer',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${fmtCount} CW-QSO gjør deg til',
		other: '${fmtCount} CW-QSOer gjør deg til',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${fmtCount} telefoni-QSO gjør deg til',
		other: '${fmtCount} telefoni-QSOer gjør deg til',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${fmtCount} digital QSO gjør deg til',
		other: '${fmtCount} digitale QSOer gjør deg til',
	);
	@override String get cwPersona => 'en CW-kjenner';
	@override String get phonePersona => 'en stemme i eteren';
	@override String get dataPersona => 'en digital hvisker';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$nb extends Translations$wrapped$activations$en {
	_Translations$wrapped$activations$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Du dro ut og aktiverte';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'i ${fmtCount} fullført ${program}-aktivering',
		other: 'i ${fmtCount} fullførte ${program}-aktiveringer',
	);
	@override String get favorite => 'Favorittstedet ditt';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${fmtCount} aktivering',
		other: '${fmtCount} aktiveringer',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$nb extends Translations$wrapped$hunting$en {
	_Translations$wrapped$hunting$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Fra den andre siden jaktet du på';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'i ${fmtCount} ${program}-QSO',
		other: 'i ${fmtCount} ${program}-QSOer',
	);
	@override String get favorite => 'Den du stadig kom tilbake til';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSOer',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$nb extends Translations$wrapped$programs$en {
	_Translations$wrapped$programs$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'park',
		other: 'parker',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'topp',
		other: 'topper',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'naturreservat',
		other: 'naturreservater',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'topp',
		other: 'topper',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'bunker',
		other: 'bunkere',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'fyrtårn',
		other: 'fyrtårn',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'fyrtårn',
		other: 'fyrtårn',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'slott',
		other: 'slott',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'slott',
		other: 'slott',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'slott',
		other: 'slott',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'innsjø',
		other: 'innsjøer',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'silo',
		other: 'siloer',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'tårn',
		other: 'tårn',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'mølle',
		other: 'møller',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'sted',
		other: 'steder',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'gmina',
		other: 'gminaer',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'referanse',
		other: 'referanser',
	);
}

// Path: wrapped.people
class _Translations$wrapped$people$nb extends Translations$wrapped$people$en {
	_Translations$wrapped$people$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Du kjørte';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'stasjon',
		other: 'forskjellige stasjoner',
	);
	@override String once({required Object fmtCount}) => '${fmtCount} av dem bare én gang';
	@override String get bestie => 'Bestevennen din på lufta';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${fmtCount} QSO sammen',
		other: '${fmtCount} QSOer sammen',
	);
	@override String get regulars => 'Også på hurtigvalget ditt';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSOer',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$nb extends Translations$wrapped$dxcc$en {
	_Translations$wrapped$dxcc$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Signalene dine nådde';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'DXCC-enhet',
		other: 'DXCC-enheter',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'på ${fmtCount} kontinent',
		other: 'på ${fmtCount} kontinenter',
	);
	@override String newToLog({required Object fmtCount}) => '${fmtCount} nye i loggen din';
	@override String andMore({required Object fmtCount}) => 'og ${fmtCount} flere';
	@override String get mostWorked => 'Mest kjørt';
}

// Path: wrapped.map
class _Translations$wrapped$map$nb extends Translations$wrapped$map$en {
	_Translations$wrapped$map$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Her landet QSOene dine';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'grid',
		other: 'grids',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'i ${fmtCount} Maidenhead-felt',
		other: 'i ${fmtCount} Maidenhead-felt',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'og du opererte fra ${fmtCount} grid',
		other: 'og du opererte fra ${fmtCount} grids',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$nb extends Translations$wrapped$distance$en {
	_Translations$wrapped$distance$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Signalene dine reiste';
	@override String get km => 'kilometer';
	@override String get miles => 'miles';
	@override String moon({required Object fmtCount}) => 'Det tilsvarer ${fmtCount} turer til månen';
	@override String laps({required Object fmtCount}) => 'Det tilsvarer ${fmtCount} runder rundt jorda';
	@override String partLap({required Object percent}) => 'Det er ${percent}% av veien rundt jorda';
	@override String get longest => 'Den lengste QSOen din nådde';
}

// Path: wrapped.time
class _Translations$wrapped$time$nb extends Translations$wrapped$time$en {
	_Translations$wrapped$time$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Tidene dine på lufta sier';
	@override String get nightOwl => 'Nattugle';
	@override String get nightOwlLine => 'Båndene er bedre etter mørkets frembrudd';
	@override String get earlyBird => 'Morgenfugl';
	@override String get earlyBirdLine => 'På lufta før frokost';
	@override String get lunchBreak => 'Lunsjpauseoperatør';
	@override String get lunchBreakLine => 'Brødskive i den ene hånden, mikrofon i den andre';
	@override String get weekendWarrior => 'Helgekriger';
	@override String get weekendWarriorLine => 'Lørdager og søndager tilhører radioen';
	@override String get anytime => 'Operatør døgnet rundt';
	@override String get anytimeLine => 'Alle tider er gode tider for radio';
	@override String bestHour({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Beste time: ${fmtCount} QSO, ${date} kl. ${time}',
		other: 'Beste time: ${fmtCount} QSOer, ${date} kl. ${time}',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Travleste dag: ${date}, ${fmtCount} QSO',
		other: 'Travleste dag: ${date}, ${fmtCount} QSOer',
	);
}

// Path: wrapped.endings
class _Translations$wrapped$endings$nb extends Translations$wrapped$endings$en {
	_Translations$wrapped$endings$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Du kjørte kallesignaler som slutter på';
	@override String get kickerAll => 'Kallesignaler som slutter på alle bokstaver,';
	@override String get aToZ => 'A til Z';
	@override String ofLetters({required Object total}) => 'av ${total} bokstaver';
	@override String get all => 'Hver eneste én.';
	@override String missing({required Object letters}) => 'Mangler fortsatt: ${letters}';
	@override String missingCount({required Object fmtCount}) => '${fmtCount} bokstaver igjen å finne';
	@override String get nextYear => 'Noe å jakte på neste år';
}

// Path: wrapped.support
class _Translations$wrapped$support$nb extends Translations$wrapped$support$en {
	_Translations$wrapped$support$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => 'Vi vil si';
	@override String get thankYou => 'Tusen takk';
	@override String get trusting => 'for at du betror Ham2K alle disse QSOene!';
	@override String isSupporter({required Object year}) => 'og takk for at du er støttespiller i ${year}!';
	@override String get moreHelp => 'Men vi kan alltid trenge mer hjelp til å holde dette prosjektet i gang.';
	@override String get isSubscriber => 'og takk for at du er abonnent!';
	@override String badgeToo({required Object year}) => 'Vil du ha ${year}-merket også?';
	@override String lastChance({required Object year}) => 'Dette er siste sjanse til å få ${year}-merket';
	@override String get openSource => 'Denne appen er gratis og har åpen kildekode.';
	@override String get relyOnYou => 'Vi er avhengige av støtte fra brukere som deg for å holde dette prosjektet i gang!';
	@override String get sharingHelps => 'Ikke i dag? Det hjelper også å dele Wrapped.';
	@override String become({required Object year}) => 'Bli støttespiller i ${year}';
	@override String get contributeMore => 'Bidra mer';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$nb extends Translations$wrapped$notice$en {
	_Translations$wrapped$notice$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Det er på tide å se tilbake';
	@override String text({required Object year}) => 'på ditt ${year}';
	@override String get go => 'Sett i gang!';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$nb extends Translations$wrapped$settingsRow$en {
	_Translations$wrapped$settingsRow$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get description => 'Året ditt med amatørradio!';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$nb extends Translations$home$logs$unreadable$en {
	_Translations$home$logs$unreadable$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO i denne loggen kunne ikke leses',
		other: '${n} QSOer i denne loggen kunne ikke leses',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO i denne loggen kunne ikke leses, og en eksport ville utelate den',
		other: '${n} QSOer i denne loggen kunne ikke leses, og en eksport ville utelate dem',
	);
	@override String get details => 'Detaljer…';
	@override String get title => 'QSOer som ikke kunne leses';
	@override String get intro => 'Disse QSOene er lagret på denne enheten, men dataene deres er skadet, så loggen utelater dem. Kopier detaljene for å sende dem med en supporthenvendelse.';
	@override String notJson({required Object detail}) => 'Ikke gyldig JSON: ${detail}';
	@override String notAnObject({required Object detail}) => 'Ikke en QSO-post: dataene er JSON ${detail}';
	@override String operation({required Object title}) => 'Operasjon: ${title}';
	@override String get unknownOperation => 'Operasjonen finnes ikke på denne enheten';
	@override String get operationLookupFailed => 'Operasjonen kunne ikke slås opp';
	@override String storedData({required Object count}) => 'Lagrede data (${count} tegn)';
	@override String get copied => 'Detaljer kopiert til utklippstavlen';
	@override String get notCopied => 'Kunne ikke kopiere detaljene';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$nb extends Translations$home$logs$sheet$en {
	_Translations$home$logs$sheet$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'Stasjonskallesignaler';
	@override String get groupBy => 'Grupper etter';
	@override String get period => 'Tidsrom';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$nb extends Translations$home$logs$groupBy$en {
	_Translations$home$logs$groupBy$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get none => 'Ikke gruppert';
	@override String get date => 'Dato';
	@override String get dx => 'DX';
	@override String get unknownContinent => 'Ukjent kontinent';
	@override String get unknownEntity => 'Ukjent enhet';
	@override String get unknownDate => 'Ingen dato';
}

// Path: home.logs.period
class _Translations$home$logs$period$nb extends Translations$home$logs$period$en {
	_Translations$home$logs$period$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => 'Denne måneden';
	@override String get last3Months => 'Siste 3 måneder';
	@override String get thisYear => 'I år';
	@override String get lastYear => 'I fjor';
	@override String get allTime => 'All tid';
	@override String get custom => 'Tilpasset periode';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$nb extends Translations$home$logs$periodTitle$en {
	_Translations$home$logs$periodTitle$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => 'i ${span}';
	@override String get custom => 'Tilpasset periode';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$nb extends Translations$home$logs$columns$en {
	_Translations$home$logs$columns$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get date => 'Dato';
	@override String get time => 'Tid';
	@override String get freq => 'Frekvens';
	@override String get mode => 'Modus';
	@override String get call => 'Kallesignal';
	@override String get name => 'Navn';
	@override String get station => 'Stasjon';
	@override String get band => 'Bånd';
	@override String get sent => 'Sendt';
	@override String get rcvd => 'Mottatt';
	@override String get grid => 'Grid';
	@override String get state => 'Stat';
	@override String get country => 'Land';
	@override String get refs => 'Ref';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class _Translations$home$logs$imports$nb extends Translations$home$logs$imports$en {
	_Translations$home$logs$imports$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Import';
	@override String get adif => 'Importer ADIF…';
	@override String get adifDescription => 'Legg til kontaktene fra en ADIF-fil i loggene dine';
	@override String get pullSection => 'Hent fra tjenester';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => 'Sist hentet ${date}';
	@override String get neverPulled => 'Aldri hentet: den første hentingen tar med alt';
	@override String get pullEverything => 'Hent alt';
	@override String pulling({required Object service}) => 'Henter fra ${service}…';
	@override String pullFailed({required Object service, required Object error}) => 'Kunne ikke hente fra ${service}: ${error}';
	@override String get pullsUnavailable => 'Tjenestene er ikke tilgjengelige akkurat nå';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$nb extends Translations$home$logs$qsl$en {
	_Translations$home$logs$qsl$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'QSL-kort';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$nb extends Translations$home$logs$panels$en {
	_Translations$home$logs$panels$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'QSO-logg';
	@override String get qsosDescription => 'QSOene til det valgte kallesignalet, på tvers av alle operasjoner.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Totalt antall QSOer, eller kallesignaloppslaget for den valgte QSOen.';
	@override String get map => 'Kart';
	@override String get mapDescription => 'Plasseringen til den valgte QSOen.';
}

// Path: home.logs.import
class _Translations$home$logs$import$nb extends Translations$home$logs$import$en {
	_Translations$home$logs$import$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Kallesignal: ${calls}',
		other: 'Kallesignaler: ${calls}',
	);
	@override String get noStationCall => 'Ingen stasjonskallesignal';
	@override String date({required Object date}) => 'Dato: ${date}';
	@override String dateRange({required Object range}) => 'Datoområde: ${range}';
	@override String get skippedOne => '1 post kunne ikke leses';
	@override String skippedOther({required Object count}) => '${count} poster kunne ikke leses';
	@override String get readingTitle => 'Leser ADIF-fil…';
	@override String get parsingTitle => 'Tolker poster…';
	@override String get comparingTitle => 'Sammenligner med tidligere importer…';
	@override String get checkingTitle => 'Sjekker etter duplikater…';
	@override String get importingTitle => 'Importerer QSOer…';
	@override String readingDetail({required Object kb}) => '${kb} Kb';
	@override String checkingDetail({required Object done, required Object total}) => '${done} av ${total} sjekket';
	@override String parsingDetail({required Object done, required Object total}) => '${done} av ${total} Kb';
	@override String comparingDetail({required Object done, required Object total}) => '${done} av ${total} sammenlignet';
	@override String importingDetail({required Object imported, required Object total}) => '${imported} importert, av ${total}';
}

// Path: home.logs.review
class _Translations$home$logs$review$nb extends Translations$home$logs$review$en {
	_Translations$home$logs$review$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'Gjennomgangssett';
	@override String get title => 'Gjennomgang';
	@override String get column => 'Problem';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO å gå gjennom',
		other: '${n} QSOer å gå gjennom',
	);
	@override String get pin => 'Behold til senere';
	@override String get unpin => 'Slutt å beholde';
	@override String get dismissAll => 'Avvis alle';
	@override String get close => 'Tilbake til loggen';
	@override String get dismiss => 'Avvis';
	@override String get restore => 'Gjenopprett';
	@override String get edited => 'Redigert i ettertid';
	@override String get empty => 'Ingenting igjen å gå gjennom her';
	@override String get gone => 'Det gjennomgangssettet finnes ikke lenger';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$nb extends Translations$operation$layout$layouts$en {
	_Translations$operation$layout$layouts$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Standard';
	@override String untitledName({required Object number}) => 'Oppsett ${number}';
	@override String switcherLabel({required Object name}) => 'Oppsett: ${name}';
	@override String get menuNew => 'Nytt…';
	@override String get menuExport => 'Eksporter…';
	@override String get menuImport => 'Importer…';
	@override String get menuTitle => 'Oppsett';
	@override String get newTitle => 'Nytt oppsett';
	@override String get editTitle => 'Rediger oppsett';
	@override String get edit => 'Rediger';
	@override String get duplicateCurrent => 'Dupliser gjeldende oppsett';
	@override String get startFromDefault => 'Start fra standardoppsettet';
	@override String get nameLabel => 'Navn';
	@override String get descriptionLabel => 'Beskrivelse';
	@override String get create => 'Opprett';
	@override String leaveEditTitle({required Object name}) => 'Lagre endringer i "${name}"?';
	@override String get leaveEditBody => 'Dette oppsettet har endringer du ikke har lagret.';
	@override String get discard => 'Forkast';
	@override String get deleteTitle => 'Slette dette oppsettet?';
	@override String deleteBody({required Object name}) => 'Er du sikker på at du vil slette oppsettet "${name}"?';
	@override String get exportTitle => 'Eksporter oppsett';
	@override String get exportPick => 'Paneler som skal eksporteres';
	@override String get tabSet => 'Fanegruppe';
	@override String get exportAction => 'Eksporter';
	@override String exported({required Object location}) => 'Oppsett lagret i ${location}';
	@override String exportFailed({required Object error}) => 'Kunne ikke eksportere oppsettet: ${error}';
	@override String get importTitle => 'Importer oppsett';
	@override String importFromOtherView({required Object view}) => 'Laget for ${view}-visningen: paneler som bare den visningen har, er utelatt.';
	@override String get viewHome => 'Hjem';
	@override String get viewOperation => 'Operasjon';
	@override String get viewLogs => 'Logger';
	@override String get viewChase => 'Jakt';
	@override String get importAsNew => 'Som et nytt oppsett';
	@override String get importReplace => 'I stedet for dette oppsettet';
	@override String get importAdd => 'Lagt til i dette oppsettet';
	@override String get importAddHint => 'Panelene kommer i en ny kolonne til høyre.';
	@override String get importPick => 'Paneler som skal importeres';
	@override String get importReplaceSettings => 'Erstatt innstillingene for paneler som allerede er satt opp her';
	@override String get importAction => 'Importer';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} er ikke et oppsett denne appen kan lese: ${problem}';
	@override String problemNotYaml({required Object line}) => 'teksten er ikke gyldig YAML (linje ${line})';
	@override String get problemNotLayoutFile => 'det er ikke en Ham2K-oppsettfil';
	@override String get problemNewerVersion => 'det ble skrevet av en nyere versjon av appen';
	@override String get problemNoArrangement => 'det inneholder ingen panelplassering';
	@override String get problemMalformed => 'deler av det følger ikke oppsettformatet';
	@override String get problemTooLarge => 'det er for stort';
	@override String importPickerFailed({required Object error}) => 'Kunne ikke åpne filen: ${error}';
	@override String importFailed({required Object error}) => 'Kunne ikke importere oppsettet: ${error}';
	@override String duplicateFailed({required Object error}) => 'Kunne ikke kopiere oppsettet: ${error}';
	@override String get importNothing => 'Ingen paneler valgt, så ingenting ble importert.';
	@override String importSkipped({required Object panels}) => 'Utelatt: ${panels}';
	@override String importKeptPinned({required Object panels}) => 'Beholdt ${panels}: oppsettet for små skjermer klarer seg ikke uten.';
	@override String get notOffered => 'Ikke tilgjengelig i denne visningen';
	@override String get alreadyPlaced => 'Allerede i dette oppsettet';
	@override String needsExtension({required Object name}) => 'Trenger ${name}';
	@override String get listRecoveredTitle => 'Oppsettnavnene kunne ikke leses';
	@override String get listRecoveredBody => 'Listen over oppsett for denne visningen kunne ikke leses. Alle oppsettene er her fortsatt, nummerert i stedet for navngitt.';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$nb extends Translations$operation$layout$panels$en {
	_Translations$operation$layout$panels$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'Loggen og inntastingsfeltene';
	@override String get infoDescription => 'Det vi vet om stasjonen vi kjører';
	@override String get infoTheme => 'Tema';
	@override String get infoThemeApp => 'Automatisk';
	@override String get infoThemeGray => 'Grå';
	@override String get infoThemeMuted => 'Dempet';
	@override String get infoThemeContrast => 'Kontrast';
	@override String get infoThemeTeal => 'Blågrønn';
	@override String get infoChecklistStyle => 'Sjekklistestil';
	@override String get infoHighlightPending => 'Fremhev ventende';
	@override String get infoHighlightWorked => 'Fremhev kjørte';
	@override String get spotsDescription => 'Spots fra clusterne og aktivitetsprogrammene';
	@override String get mapDescription => 'Hvor kontaktene er';
	@override String get summariesDescription => 'Operasjonens statistikk og poeng, i de seksjonene og den rekkefølgen du velger';
	@override String get summariesSections => 'Seksjoner og rekkefølge';
	@override String get summariesDays => 'Hver dag';
	@override String get summariesReset => 'Nullstill listen';
	@override String get summariesAllHidden => 'Alle seksjonene er skjult. Velg hvilke som skal vises, i innstillingene for dette panelet.';
	@override String get clockDescription => 'En klokke, i hvilken som helst tidssone';
	@override String get clockFace => 'Urskive';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'Analog';
	@override String get clockZone => 'Tidssone';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'Denne enheten';
	@override String get clockShowSeconds => 'Vis sekunder';
	@override String get weatherDescription => 'Været nå og de neste åtte timene, der du opererer';
	@override String get weatherUseOperationLocation => 'Bruk operasjonens plassering';
	@override String get weatherLocation => 'Plassering';
	@override String get weatherLocationDescription => 'Et grid (FN31pr) eller lat,lon. Ignoreres mens \'Bruk operasjonens plassering\' er avkrysset.';
	@override String get weatherNoLocation => 'Ingen plassering satt. Gi dette panelet en plassering i innstillingene, eller plasser det i en operasjon som har en.';
	@override String weatherBadLocation({required Object location}) => 'Kunne ikke lese plasseringen ${location}. Bruk et grid som FN31pr, eller 42.36,-71.06.';
	@override String get weatherUnreachable => 'Kunne ikke nå Open-Meteo — ikke noe nettverk? Prøver igjen snart.';
	@override String get weatherUnreadable => 'Open-Meteo svarte, men ikke med noe som kunne leses. Prøver igjen snart.';
	@override String weatherGusts({required Object speed}) => 'vindkast ${speed}';
	@override String get panelAgeNow => 'nettopp';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} min siden',
		other: '${count} min siden',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${count} t siden',
		other: '${count} t siden',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$nb weatherConditions = _Translations$operation$layout$panels$weatherConditions$nb._(_root);
	@override String get websiteDescription => 'En nettside du velger selv, i et panel';
	@override String get websiteUrl => 'Adresse';
	@override String get websiteRefresh => 'Oppdatering';
	@override String get websiteRefreshNever => 'Aldri';
	@override String get websiteRefresh1 => 'Hvert minutt';
	@override String get websiteRefresh5 => 'Hvert 5. minutt';
	@override String get websiteRefresh15 => 'Hvert 15. minutt';
	@override String get websiteTitle => 'Panelnavn';
	@override String get websiteRefreshNow => 'Oppdater nå';
	@override String get websiteNoUrl => 'Ingen adresse ennå. Åpne innstillingene for dette panelet for å velge en side.';
	@override String get websiteBadUrl => 'Det ser ikke ut som en nettadresse. Den må begynne med https://';
	@override String get websiteNotHttps => 'Bare adresser med https:// kan vises her.';
	@override String get websiteUnsupported => 'Nettsider kan ikke vises i et panel på dette systemet.';
	@override String get websiteOpenExternally => 'Åpne i nettleser';
	@override String websiteLoadFailed({required Object reason}) => 'Kunne ikke laste siden: ${reason}';
	@override String websiteBack({required Object site}) => 'Tilbake til ${site}';
	@override String get remoteScreenDescription => 'En skjerm, en app eller et vindu som deles av en annen av enhetene dine.';
	@override String get remoteScreenTarget => 'Skjerm';
	@override String get remoteScreenChoose => 'Velg en skjerm…';
	@override String get remoteScreenPickerTitle => 'Delte skjermer';
	@override String get remoteScreenPickerEmpty => 'Ingen av enhetene dine deler en skjerm. Slå på Del skjermer og vinduer under Innstillinger → Andre enheter, på enheten du vil se.';
	@override String get remoteScreenUnset => 'Ingen skjerm valgt. Åpne innstillingene for dette panelet for å velge en som de andre enhetene dine deler.';
	@override String get remoteScreenConnecting => 'Kobler til…';
	@override String get remoteScreenPeerAway => 'Den enheten er ikke tilkoblet akkurat nå.';
	@override String get remoteScreenNotOffered => 'Den enheten sluttet å dele denne skjermen.';
	@override String get remoteScreenNoListener => 'Den enheten kan ikke ta imot tilkoblinger — sjekk brannmuren på den.';
	@override String get remoteScreenNoLan => 'Skjermer deles bare over det lokale nettverket, ikke over Bluetooth.';
	@override String get remoteScreenRefused => 'Den enheten ville ikke dele denne skjermen.';
	@override String get remoteScreenAdjust => 'Juster visning';
	@override String get remoteScreenDetail => 'Detaljnivå';
	@override String get remoteScreenDetailStandard => 'Standard';
	@override String get remoteScreenDetailHigh => 'Høyt';
	@override String get remoteScreenDetailMaximum => 'Maksimalt';
	@override String get remoteScreenAdjustDone => 'OK';
	@override String get remoteScreenZoomIn => 'Zoom inn';
	@override String get remoteScreenZoomOut => 'Zoom ut';
	@override String get remoteScreenStopped => 'Den skjermen eller det vinduet vises ikke lenger.';
	@override String get remoteScreenCaptureFailed => 'Den enheten kunne ikke ta opp den skjermen — den trenger kanskje tillatelse til skjermopptak.';
	@override String get remoteScreenNoAnswer => 'Den enheten svarte ikke. Kanskje skjermdeling ikke er slått på der.';
	@override String get remoteScreenNoMedia => 'Kunne ikke åpne en tilkobling for bildet. Sjekk brannmuren på denne enheten.';
	@override String get remoteScreenWrongAddress => 'Den enheten avviste tilkoblingen for bildet fordi den kom fra en annen nettverksadresse. Hvis denne enheten er på mer enn ett nettverk, bruk bare ett.';
	@override String get solarDescription => 'Sol- og geomagnetiske forhold, med utbredelse bånd for bånd';
	@override String get solarUnreachable => 'Kunne ikke nå hamqsl.com — ikke noe nettverk? Prøver igjen snart.';
	@override String get solarUnreadable => 'hamqsl.com svarte, men ikke med en måling vi kunne bruke. Prøver igjen snart.';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => 'Dag';
	@override String get solarBandNight => 'Natt';
	@override String get solarBandGood => 'Gode';
	@override String get solarBandFair => 'Middels';
	@override String get solarBandPoor => 'Dårlige';
	@override String solarSources({required Object primary, required Object secondary}) => 'Kilder: ${primary}, ${secondary}';
	@override String get remoteScreenDegraded => 'Tilkoblingen sliter — hopper over bilder.';
	@override String get remoteScreenStalled => 'Bildene kommer ikke lenger fram — denne tilkoblingen kan være for treg.';
	@override String get radioDescription => 'Frontpanelet til en radio — frekvens, modus og effekt, med CAT-styring';
	@override String get radioStyle => 'Stil';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'Moderne';
	@override String get radioRadio => 'Radio';
	@override String radioAutoNamed({required Object name}) => 'VFO A — ${name}';
	@override String get radioAutoNone => 'VFO A — ingen radio angitt';
	@override String get radioNoRadio => 'Ingen radio å vise. Velg en i innstillingene for dette panelet, eller legg til en under Stasjonsoppsett.';
	@override String get radioNotConfigured => 'Denne radioen er ikke konfigurert ennå. Velg port eller adresse under Stasjonsoppsett.';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => 'Radio ikke tilkoblet';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'Koble til denne radioen';
	@override String get radioDisconnect => 'Koble fra denne radioen';
	@override String get radioStopConnecting => 'Avbryt tilkoblingen til denne radioen';
	@override String get radioStale => 'INGEN DATA';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'SWR';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'høy SWR';
	@override String get rotatorNoRotator => 'Ingen rotor å vise. Velg en i innstillingene for dette panelet, eller legg til en under Stasjonsoppsett.';
	@override String get rotatorNoLocation => 'Ingen plassering å sentrere kartet på. Angi en i innstillingene for dette panelet.';
	@override String get rotatorDisconnected => 'frakoblet';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => 'svarer ikke';
	@override String get rotatorResetView => 'Vis hele kartet igjen';
	@override String get mapResetView => 'Tilbake til panelets egen visning';
	@override String rotatorElevation({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNorth => 'N';
	@override String get rotatorEast => 'Ø';
	@override String get rotatorSouth => 'S';
	@override String get rotatorWest => 'V';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$nb extends Translations$operation$export$compactFileNames$en {
	_Translations$operation$export$compactFileNames$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bruk kompakte filnavn';
	@override String get descriptionOn => 'Korte navn laget for opplastingsverktøy, som N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => 'Lesbare navn, som 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$nb extends Translations$operation$export$includePrivateData$en {
	_Translations$operation$export$includePrivateData$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Inkluder privat info';
	@override String get descriptionOn => 'Navn, adresser, e-postadresser, grids og notater tas med';
	@override String get descriptionOff => 'Navn, adresser, e-postadresser, grids og notater utelates';
	@override String get note => 'Full ADIF-eksport tar alltid med alt';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$nb extends Translations$operation$export$stash$en {
	_Translations$operation$export$stash$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => 'Legg til en e-postadresse først';
	@override String get needsEmailBody => 'Ham2K File Stash sender filene dine til e-postadressen på LoFi-kontoen din, og du logger inn med den på stash.ham2k.net. Kontoen din har ikke en bekreftet adresse ennå — legg den til i Innstillinger › Skysynkronisering.';
	@override String get openSyncSettings => 'Åpne Skysynkronisering';
	@override String get replaceTitle => 'Nylig stash blir erstattet';
	@override String replaceBody({required Object name}) => 'Du sendte “${name}” for mindre enn 6 timer siden, og den er ikke lastet ned ennå. Gratiskontoer beholder én stash om gangen, så hvis du sender nå, blir den erstattet.';
	@override String get replaceConfirm => 'Send likevel';
	@override String get failedTitle => 'Kunne ikke sende til Ham2K File Stash';
	@override String get sentTitle => 'Sendt til Ham2K File Stash';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Du kan hente denne filen ved å gå til **[stash.ham2k.net](https://stash.ham2k.net)** i hvilken som helst nettleser.',
		other: 'Du kan hente disse filene ved å gå til **[stash.ham2k.net](https://stash.ham2k.net)** i hvilken som helst nettleser.',
	);
	@override String get mayHaveArrived => 'Ikke noe svar fra Stash — filen kan ha kommet fram likevel. Sjekk stash.ham2k.net før du sender på nytt';
	@override String get notSent => 'ikke sendt';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: 'Denne filen kom ikke fram:',
		other: 'Disse ${n} filene kom ikke fram:',
	);
	@override String get emailOffer => 'Eller for enkelhets skyld kan vi sende deg en e-post med en direkte lenke.';
	@override String get emailMe => 'Send meg en lenke på e-post';
	@override String get emailSent => 'Vi har sendt deg en nedlastingslenke på e-post.';
	@override String emailFailed({required Object error}) => 'Kunne ikke sende e-posten: ${error}';
	@override String get freeTier => 'Gratiskontoer kan bare beholde én stash om gangen. Abonnenter kan beholde så mange de vil.';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} fil sendt til Ham2K File Stash (stash.ham2k.net)',
		other: '${n} filer sendt til Ham2K File Stash (stash.ham2k.net)',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$nb extends Translations$operation$export$push$en {
	_Translations$operation$export$push$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Synkroniser og send til tjenester';
	@override String get pushOnlyTitle => 'Send til tjenester';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO å sende',
		other: '${n} QSOer å sende',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} å fjerne',
		other: '${n} å fjerne',
	);
	@override String toSendTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO å sende til ${destination}',
		other: '${n} QSOer å sende til ${destination}',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO sendt',
		other: 'Alle ${n} QSOene sendt',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO sendt til ${destination}',
		other: 'Alle ${n} QSOene sendt til ${destination}',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} QSO sendt',
		other: '${n} QSOer sendt',
	);
	@override String get nothingToSend => 'Ingenting å sende';
	@override String get done => 'Ferdig';
	@override String pending({required Object count}) => '${count} venter';
	@override String completed({required Object count}) => '${count} fullført';
	@override String get button => 'Send';
	@override String buttonFor({required Object name}) => 'Send: ${name}';
	@override String progress({required Object done, required Object total}) => 'Sender ${done} av ${total}…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count,
		one: '${n} mislyktes: ${error}',
		other: '${n} mislyktes, den første: ${error}',
	);
	@override String pushFailed({required Object error}) => 'Sending mislyktes: ${error}';
	@override String get timedOut => 'Tjenesten brukte for lang tid på å svare, så sendingen stoppet. Send på nytt for å fullføre.';
	@override String loadFailed({required Object error}) => 'Kunne ikke sjekke tjenestene: ${error}';
	@override String get checkFailed => 'Kunne ikke sjekke';
	@override String get review => 'Gå gjennom';
	@override String reviewFor({required Object name}) => 'Gå gjennom QSOene som ${name} ikke tok imot';
	@override String get reviewNotKept => 'Av uventede årsaker kunne ikke listen over feil og andre problemer klargjøres for gjennomgang. Send på nytt for å prøve en gang til.';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$nb extends Translations$operation$spots$continents$en {
	_Translations$operation$spots$continents$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get af => 'Afrika';
	@override String get as => 'Asia';
	@override String get eu => 'Europa';
	@override String get na => 'Nord-Amerika';
	@override String get oc => 'Oseania';
	@override String get sa => 'Sør-Amerika';
	@override String get an => 'Antarktis';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$nb extends Translations$operation$spots$filters$en {
	_Translations$operation$spots$filters$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtrer spots';
	@override String get band => 'Bånd';
	@override String get mode => 'Modus';
	@override String get age => 'Alder';
	@override String get sources => 'Kilder';
	@override String get continent => 'Kontinent';
	@override String get sorting => 'Sortering';
	@override String get sortByTime => 'Etter spot-tid';
	@override String get sortByFrequency => 'Etter frekvens';
	@override String get sortByWanted => 'Mest ettertraktet';
	@override String get groupByBand => 'Grupper etter bånd';
	@override String get groupCallsWithNotes => 'Grupper kallesignaler med notater';
	@override String get alertingOnly => 'Bare spots med varsler';
	@override String get sourceNoReply => 'Ikke noe svar';
	@override String get sourceError => 'Feil';
	@override String get sourceLocal => 'Lagt inn her';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$nb extends Translations$operation$spots$logConflict$en {
	_Translations$operation$spots$logConflict$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Loggingspanelet er opptatt';
	@override String get editingBody => 'Du redigerer en logget kontakt. Logge denne spoten i stedet, eller gå tilbake og fullføre redigeringen?';
	@override String get composingBody => 'Du har begynt å legge inn en kontakt. Logge denne spoten i stedet, eller gå tilbake og fullføre det du skrev?';
	@override String get goBack => 'Gå tilbake';
	@override String get clearAndLog => 'Tøm og logg spoten';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$nb extends Translations$settings$logging$leftieMode$en {
	_Translations$settings$logging$leftieMode$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Venstrehåndsmodus';
	@override String get descriptionOn => 'Bruker oppsett for venstrehendte';
	@override String get descriptionOff => 'Bruker oppsett for høyrehendte';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$nb extends Translations$settings$logging$countryFlags$en {
	_Translations$settings$logging$countryFlags$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vis flagg';
	@override String get dx => 'Vis bare for DX-kontakter';
	@override String get all => 'Vis flagg for alle kontakter';
	@override String get none => 'Ikke vis noen flagg';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$nb extends Translations$settings$logging$countryFlagsDescription$en {
	_Translations$settings$logging$countryFlagsDescription$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get dx => 'Viser flagg bare for DX-kontakter';
	@override String get all => 'Viser flagg for alle kontakter';
	@override String get none => 'Viser ingen flagg';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$nb extends Translations$settings$logging$suggestDefaultOperator$en {
	_Translations$settings$logging$suggestDefaultOperator$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Foreslå operatør';
	@override String get descriptionOn => 'Foreslår kallesignalet ditt som operatør når en operasjon bruker et annet stasjonskallesignal';
	@override String get descriptionOff => 'Lar operatørfeltet stå tomt med mindre du fyller det ut';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$nb extends Translations$settings$logging$showBearing$en {
	_Translations$settings$logging$showBearing$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vis retning';
	@override String get descriptionOn => 'Viser estimert retning til stasjon';
	@override String get descriptionOff => 'Viser ikke retningsinformasjon';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$nb extends Translations$settings$logging$showReverseBearing$en {
	_Translations$settings$logging$showReverseBearing$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vis også motsatt retning';
	@override String get descriptionOn => 'Viser også retningen fra stasjonen, som "45° / 225°"';
	@override String get descriptionOff => 'Viser bare retningen til stasjonen';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$nb extends Translations$settings$logging$swapLoggingFields$en {
	_Translations$settings$logging$swapLoggingFields$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bytt om loggingsfeltene';
	@override String get oursFirst => 'Våre først';
	@override String get theirsFirst => 'Deres først';
	@override String get byStyle => 'Etter Run / S&P';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$nb extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	_Translations$settings$logging$swapLoggingFieldsDescription$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => 'Viser alltid våre felt først';
	@override String get theirsFirst => 'Viser alltid deres felt først';
	@override String get byStyle => 'Viser deres felt først når du kjører S&P';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$nb extends Translations$settings$logging$trackOpStyle$en {
	_Translations$settings$logging$trackOpStyle$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Følg med på Run / S&P';
	@override String get never => 'Aldri';
	@override String get keyer => 'Ved bruk av keyer';
	@override String get always => 'Alltid';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$nb extends Translations$settings$logging$trackOpStyleDescription$en {
	_Translations$settings$logging$trackOpStyleDescription$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get never => 'Følger ikke med på om du kjører Run eller search and pounce (S&P)';
	@override String get keyer => 'Følger med når du har nøklet en melding, eller selv har valgt Run eller S&P, i en operasjon';
	@override String get always => 'Følger med på om du kjører Run eller search and pounce (S&P), og registrerer det på hver kontakt';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$nb extends Translations$settings$logging$alwaysShowStyle$en {
	_Translations$settings$logging$alwaysShowStyle$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vis alltid Run/S&P-indikator';
	@override String get descriptionOn => 'Viser ved både Run og S&P';
	@override String get descriptionOff => 'Viser bare ved Run';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$nb extends Translations$settings$logging$autoAdvanceFields$en {
	_Translations$settings$logging$autoAdvanceFields$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gå automatisk til neste felt';
	@override String get description => 'Går automatisk videre når hele verdien er oppgitt, bare i noen felt (merket med *)';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$nb extends Translations$settings$logging$defaultReport$en {
	_Translations$settings$logging$defaultReport$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Standardrapport — telefoni';
	@override String get description => 'Brukes når Sendt eller Mottatt står tomt på SSB, FM eller AM';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$nb extends Translations$settings$logging$defaultReportCW$en {
	_Translations$settings$logging$defaultReportCW$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Standardrapport — CW og data';
	@override String get description => 'Brukes når Sendt eller Mottatt står tomt på CW, RTTY og andre datamoduser';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$nb extends Translations$settings$logging$defaultReportFT8$en {
	_Translations$settings$logging$defaultReportFT8$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Standardrapport — FT8 og svaksignalmoduser';
	@override String get description => 'Brukes når Sendt eller Mottatt står tomt på FT8, FT4, JS8, Q65 og JT-modusene';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$nb extends Translations$settings$logging$numbersRow$en {
	_Translations$settings$logging$numbersRow$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tallrad';
	@override String get description => 'Vis en rad med tallknapper over tastaturet mens du logger';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$nb extends Translations$settings$logging$numbersRowExtra$en {
	_Translations$settings$logging$numbersRowExtra$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Skråstrek- og punktumknapp';
	@override String get description => 'Legger til en kontekstavhengig knapp: “/” for kallesignaler, “.” for tall';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$nb extends Translations$settings$logging$numbersRowVibrate$en {
	_Translations$settings$logging$numbersRowVibrate$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vibrer ved knappetrykk';
	@override String get description => 'Haptisk tilbakemelding når du trykker på en tallknapp';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$nb extends Translations$settings$catServer$protocolOpts$en {
	_Translations$settings$catServer$protocolOpts$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get off => 'Deaktivert';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$nb extends Translations$settings$cluster$errors$en {
	_Translations$settings$cluster$errors$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'ikke noe operatørkallesignal å logge inn med';
	@override String get connectFailed => 'noden kunne ikke nås';
	@override String get needsPassword => 'noden ber om passord, og det er ikke lagret noe';
	@override String get loginFailed => 'noden godtok ikke innloggingen';
	@override String get disconnected => 'noden lukket tilkoblingen';
	@override String get timeout => 'noden svarte ikke';
	@override String get off => 'Koble til cluster er av';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$nb extends Translations$settings$radio$units$en {
	_Translations$settings$radio$units$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$nb extends Translations$settings$radio$pttKey$en {
	_Translations$settings$radio$pttKey$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Styr PTT med tastaturet';
	@override late final _Translations$settings$radio$pttKey$modes$nb modes = _Translations$settings$radio$pttKey$modes$nb._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$nb descriptions = _Translations$settings$radio$pttKey$descriptions$nb._(_root);
	@override String get key => 'PTT-tast';
	@override String get pill => 'TX';
	@override String get transmitting => 'Sender';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$nb extends Translations$settings$radio$smartVfoSnap$en {
	_Translations$settings$radio$smartVfoSnap$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Smart VFO-avrunding';
	@override String get descriptionOn => 'Runder av frekvensen til et fornuftig steg når du slutter å vri på VFO-hjulet. Bare telefonimoduser.';
	@override String get descriptionOff => 'Blir stående nøyaktig der du stilte inn.';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$nb extends Translations$settings$radio$snapDebounce$en {
	_Translations$settings$radio$snapDebounce$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Smart avrunding: Ventetid';
	@override String get description => 'Hvor lenge hjulet må stå stille før frekvensen rundes av. Kortere føles umiddelbart; lengre gir rom for en langsom bevegelse.';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$nb extends Translations$settings$radio$snapLongMove$en {
	_Translations$settings$radio$snapLongMove$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Smart avrunding: Lang bevegelse';
	@override String get description => 'Flytter du deg minst så langt, rundes frekvensen av til en hel kHz, uansett hvor sakte du avsluttet.';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$nb extends Translations$settings$radio$snapMinMove$en {
	_Translations$settings$radio$snapMinMove$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Smart avrunding: Minste bevegelse';
	@override String get description => 'Flytter du deg mindre enn dette, rundes ikke frekvensen av, så finjustering får være i fred.';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$nb extends Translations$settings$radio$snapMinSpeed$en {
	_Translations$settings$radio$snapMinSpeed$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Smart avrunding: Langsomste bevegelse';
	@override String get description => 'Vrir du hjulet saktere enn dette, rundes ikke frekvensen av, med mindre det var en lang bevegelse.';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$nb extends Translations$settings$radio$enterSends$en {
	_Translations$settings$radio$enterSends$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESM av';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Enter sender meldinger';
	@override String get off => 'Av';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Enter sender meldinger: ${state}. Trykk for å endre.';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$nb extends Translations$settings$radio$keyerSpeed$en {
	_Translations$settings$radio$keyerSpeed$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Keyerhastighet';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$nb extends Translations$settings$radio$cwMessages$en {
	_Translations$settings$radio$cwMessages$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'CW-keyermeldinger';
	@override String get notSupported => 'Gjeldende radio støtter ikke CW-nøkling';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'Melding ${n}';
	@override String get labelField => 'Etikett';
	@override String labelKey({required Object n}) => 'Etikett for F${n}';
	@override String get details => 'Detaljer';
	@override String get empty => '(tom)';
	@override String get sets => 'Meldingssett';
	@override String get setDefault => 'Standard';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'ESM-meldinger';
	@override String get setSaved => 'Mine meldinger';
	@override String get setsTitle => 'CW-meldingssett';
	@override String get manageSets => 'Administrer CW-sett…';
	@override String get fileLabel => 'Ham2K CW-meldingssett';
	@override String get fileStem => 'CW-meldinger';
	@override String get repeat => 'Gjenta melding 1';
	@override String get repeatShort => 'Gjenta M1';
	@override String get cooldown => 'Pause før gjentakelse';
	@override String cooldownSeconds({required Object n}) => '${n} sekunder';
	@override String get repeatWait => 'Gjentar';
	@override String get keyboard => 'Skriv for å sende';
	@override String get keyboardField => 'Skriv for å sende';
	@override String get help => 'Hjelp';
	@override String get helpTitle => 'Skrive CW-meldinger';
	@override String get helpIntro => 'Meldinger kan bruke maler med følgende verdier:';
	@override String get helpOpCall => 'Kallesignalet ditt';
	@override String get helpQsoCall => 'Deres kallesignal — i en //-stabel, kallesignalet som blir logget';
	@override String get helpQsoFullCall => 'Deres kallesignal, hvis det er et gyldig kallesignal; tomt for et delvis';
	@override String get helpQsoPartial => 'Et delvis kallesignal; tomt hvis det finnes et fullstendig, gyldig kallesignal';
	@override String get helpQsoNextCall => 'I en //-stabel, kallesignalet som blir valgt for logging som neste, hvis det er et gyldig, fullstendig kallesignal';
	@override String get helpQsoNextPartial => 'I en //-stabel, det neste delvise kallesignalet etter at gjeldende kontakt er logget';
	@override String get helpQsoName => 'Fornavnet deres, slik det er skrevet inn, ellers fra oppslaget';
	@override String get helpQsoState => 'Delstaten deres, slik den er skrevet inn, ellers fra oppslaget';
	@override String get helpKeyerMsg => 'Melding 1 slik den ville blitt sendt, inne i en annen melding. Gyldig for melding 1 til 8';
	@override String get helpQsoRst => 'Rapporten du sender';
	@override String get helpQsoSerial => 'Serienummeret ditt, i en konkurranse som sender serienummer';
	@override String get helpPad => 'Fyller ut med nuller til så mange sifre: 7 sendes som 007';
	@override String get helpCut => 'Forkortede tall, T for 0 og N for 9: 599 sendes som 5NN';
	@override String get helpCutDigits => 'Velger sifrene som forkortes, i anførselstegn — 0 er T, 1 er A, 5 er E, 9 er N';
	@override String get helpFullExample => 'Fullstendig eksempel:';
	@override String get helpExample => 'Sender W1AW 5NN TT7';
	@override String get helpEsmIntro => 'Når Enter sender meldinger er på, sender Enter meldingene etter funksjonstasten deres, slik N1MM gjør. Settet ESM-meldinger starter med disse:';
	@override String get helpEsmCq => 'I Run roper Enter CQ når kallesignalfeltet er tomt';
	@override String get helpEsmExchange => 'Utvekslingen din: etter kallesignalet deres i Run, etter at de svarer i S&P';
	@override String get helpEsmThanks => 'Takk, når kontakten er logget: qso er kontakten slik den ble logget, next den som står for tur';
	@override String get helpEsmMyCall => 'I S&P, kallesignalet ditt til stasjonen du svarer';
	@override String get helpEsmHisCall => 'I Run, kallesignalet deres foran utvekslingen din';
	@override String get helpEsmAgain => 'Spør igjen når ingenting av utvekslingen deres ble oppfattet';
	@override String get helpEsmStackThanks => 'Foreslått F3 for //-stabler: den takker, roper så opp neste stasjon i stabelen og sender utvekslingen din, eller spør etter resten av et delvis kallesignal (TU KR?); når ingenting er igjen, bare TU';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$nb extends Translations$settings$radio$keyerControl$en {
	_Translations$settings$radio$keyerControl$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get label => 'Keyer';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'Tale';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$nb extends Translations$settings$radio$voiceMessages$en {
	_Translations$settings$radio$voiceMessages$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Talemeldinger';
	@override String get notSupported => 'Gjeldende radio støtter ikke talemeldinger';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'Melding ${n}';
	@override String messageTitle({required Object n}) => 'Taleminne ${n}';
	@override String get labelField => 'Etikett';
	@override String labelKey({required Object n}) => 'Etikett for taleminne ${n}';
	@override String durationSeconds({required Object n}) => '${n} s';
	@override String get emptyOnRadio => 'Tomt';
	@override String get notMeasured => 'Ukjent lengde';
	@override String get recordButton => 'Ta opp';
	@override String get stopButton => 'Stopp';
	@override String get repeat => 'Gjenta melding 1';
	@override String recordHelpTitle({required Object model}) => 'Merknader for ${model}:';
	@override String namedOnDevice({required Object device}) => 'Disse minnene ligger i radioen til ${device}. Navnene og lengdene deres hører til den enheten.';
	@override String get namedOnRadio => 'Lagret i radioen, der de andre klientene dens også ser det.';
	@override String get recordHelpYaesuDvs => 'Vent på [REC]-indikatoren på radioen, hold så inne PTT-knappen og ta opp meldingen. Avslutt ved å trykke på STOPP-knappen her i appen før du slipper PTT, for å unngå uønskede klikk.';
	@override String get recordHelpFt891 => 'Vent til [REC]-indikatoren har blinket minst fire ganger, hold så inne PTT-knappen og ta opp meldingen. Avslutt ved å trykke på STOPP-knappen her i appen før du slipper PTT, for å unngå uønskede klikk.';
	@override String get recordHelpK3 => 'Still inn MIC-gain til 5 ALC-streker på taletoppene. Trykk REC (aldri PTT), deretter M1–M4, snakk, og trykk REC for å stoppe. Hold inne REC for å bytte mellom radioens to banker.';
	@override String get pill => 'Tale';
	@override String play({required Object n}) => 'Spill av minne ${n}';
	@override String get stop => 'Stopp';
	@override String record({required Object n}) => 'Ta opp minne ${n}';
	@override String get stopRecording => 'Stopp opptak';
	@override String get playing => 'Spiller av…';
	@override String get recording => 'Tar opp…';
	@override String recordingMemory({required Object label}) => 'Tar opp ${label}';
	@override String get doubtful => 'Spilte radioen den av? Den meldte at den var ledig med en gang.';
	@override String get recordOnRadio => 'Du må ta opp minnene på selve radioen.';
	@override String get sets => 'Meldingssett';
	@override String get soundFilesSet => 'Lydfiler på denne datamaskinen';
	@override String get openFileButton => 'Åpne fil';
	@override String deleteSetConfirm({required Object name}) => 'Slette ${name} og tilhørende opptak? Dette kan ikke angres.';
	@override String get setsTitle => 'Talemeldingssett';
	@override String get manageSets => 'Administrer talesett…';
	@override String get fileLabel => 'Ham2K-talemeldingssett';
	@override String get fileStem => 'Talemeldinger';
	@override String get output => 'Send lyd til';
	@override String outputFor({required Object radio}) => 'Send lyd for radio ${radio} til';
	@override String get input => 'Ta opp fra';
	@override String get outputRadio => 'Send til radioen over nettverket';
	@override String get inputDefault => 'Systemstandard';
	@override String get pickDevice => 'Velg en lydenhet';
	@override String deviceMissing({required Object name}) => '${name} (ikke tilkoblet)';
	@override String get lead => 'Forsinkelse etter nøkling';
	@override String get tail => 'Forsinkelse før slipp';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => 'Lytt';
	@override String get notRecorded => 'Ikke tatt opp';
	@override String get unplayable => 'Kan ikke spille av denne filen';
	@override String get problemNoOutput => 'Velg lydenheten som mater radioen, før du spiller av en melding.';
	@override String get problemOutputMissing => 'Lydenheten som mater radioen, er ikke tilkoblet.';
	@override String get problemInputMissing => 'Opptaksenheten er ikke tilkoblet.';
	@override String get problemDeviceFailed => 'Lydenheten lot seg ikke åpne.';
	@override String get problemNotRecorded => 'Den meldingen har ikke noe opptak ennå.';
	@override String get problemRecordingSilent => 'Opptaksenheten fanget ikke opp noen lyd, så meldingen ble stående som den var. Sjekk inngangen, og at appen har lov til å bruke mikrofonen.';
	@override String get problemRadioAudioUnavailable => 'Radioen tar ikke imot lyd fra appen akkurat nå. Det krever en nettverkstilkobling til radioen.';
	@override String get problemSourceRefused => 'Radioen ville ikke bytte sendelyden til appen, så meldingen stoppet. Still inn radioen til å sende lyden fra appen.';
	@override String get problemCannotKey => 'Denne radioen kan ikke nøkles over CAT, så datamaskinen kan ikke spille av meldinger til den.';
	@override String get problemUnplayable => 'Filen til den meldingen er ikke en lydfil appen kan spille av. Bruk en WAV-, FLAC- eller MP3-fil, eller ta den opp på nytt.';
	@override String get problemRecordingFailed => 'Opptaket ble avbrutt, så meldingen ble stående som den var. Sjekk at opptaksenheten fortsatt er tilkoblet, og at det er plass på disken.';
	@override String get problemFileFailed => 'Opptaket kunne ikke lagres på meldingens plass, så meldingen ble stående som den var.';
	@override String problemWordsMissing({required Object words}) => 'Den meldingen trenger ord du ikke har tatt opp: ${words}.';
	@override String problemTemplateFailed({required Object error}) => 'Malen til den meldingen har et problem: ${error}';
	@override String get problemNoOperation => 'Meldinger som sies med dine ord, spilles av i en operasjon eller i Jakt, der det finnes en kontakt å si dem til.';
	@override String get problemNothingSaid => 'Den meldingen sier ingenting for denne kontakten.';
	@override String get templateField => 'Si med mine ord';
	@override String get templateHelp => 'La stå tomt for å spille av opptaket. Ellers sies meldingen med ordene du har tatt opp, fylt ut for hver kontakt, med disse verdiene:';
	@override String get help => 'Hjelp';
	@override String get helpTitle => 'Si meldinger med dine ord';
	@override String get helpFullExample => 'En hel melding:';
	@override String get helpExample => 'Kallesignalet deres, rapporten deres og opptaket ditt av “QSL?”';
	@override String get playOnRadio => 'Spill av på radioen';
	@override String get templateHelpCall => 'Deres kallesignal';
	@override String get templateHelpReport => 'Rapporten du gir dem';
	@override String get templateHelpMessage => 'Opptaket til melding 2, spilt av slik det ble tatt opp';
	@override String get voiced => 'Sagt med dine ord';
	@override String willSay({required Object words}) => 'Sier: ${words}';
	@override String willSayMissing({required Object words}) => 'Ikke tatt opp ennå: ${words}';
	@override String get previewNoOperation => 'Åpne en operasjon for å se hva den vil si.';
	@override String get wordsDescription => 'Bruk din egen stemme til kallesignaler, tall og mer.';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$nb extends Translations$settings$radio$voiceWords$en {
	_Translations$settings$radio$voiceWords$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ordopptak';
	@override String get callField => 'Ord for operatør';
	@override String get intro => 'Ta opp hvert ord eller tall tre ganger, raskt etter hverandre, slik du sier det i et kallesignal. Lengre fraser tas opp bare én gang. Ta opp en innlesing til, opptil fem, så blander meldingene dem, og de høres aldri like ut to ganger.';
	@override String get recordAnother => 'Ta opp en til';
	@override String reading({required Object n}) => 'Opptak ${n}';
	@override String takeOpening({required Object n}) => 'Første tagning ${n}';
	@override String takeMiddle({required Object n}) => 'Midtre tagning ${n}';
	@override String takeClosing({required Object n}) => 'Siste tagning ${n}';
	@override String get deleteReading => 'Slett opptak';
	@override String deleteReadingTitle({required Object word}) => 'Slette dette opptaket av “${word}”?';
	@override String get recordAll => 'Ta opp alle';
	@override String get deleteAll => 'Slett alle';
	@override String deleteAllTitle({required Object call}) => 'Slette alle opptak for ${call}?';
	@override String get recordAllIntro => 'Les hver av dem slik du ville gjort på lufta, og stopp. Hvert ord du sa, spilles av for seg: godta det og gå videre til neste, eller ta det opp på nytt.';
	@override String recordAllSet({required Object n, required Object missing, required Object total}) => 'Sett ${n}: ${missing} av ${total} gjenstår å ta opp';
	@override String get recordAllDone => 'Hvert ord har alle fem av hver tagning.';
	@override String get reRecord => 'Ta opp på nytt (Backspace)';
	@override String get acceptNext => 'Neste (Mellomrom)';
	@override String get recordSpace => 'Ta opp (Mellomrom)';
	@override String get stopSpace => 'Stopp (Mellomrom)';
	@override String get skip => 'Hopp over';
	@override String get splitWordCount => 'Kunne ikke finne alle ordene i den. Les den en gang til, litt tydeligere.';
	@override String recordingOne({required Object word}) => 'Si “${word} ${word} ${word}”, og trykk deretter Stopp.';
	@override String recordingOnce({required Object words}) => 'Si “${words}”, og trykk deretter Stopp.';
	@override String get notRecorded => 'Ikke tatt opp';
	@override String get addPhrase => 'Legg til frase';
	@override String get phraseField => 'Frase, slik du skriver den i en melding';
	@override String get deletePhrase => 'Slett frase';
	@override String get tryField => 'Prøv å si';
	@override String get pauseLetters => 'Pause mellom bokstaver';
	@override String get pauseWords => 'Pause mellom ord';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => 'Hastighet';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => 'Avanserte innstillinger';
	@override String get splitSilent => 'Opptaket er stille.';
	@override String get splitNotThreeTakes => 'Kunne ikke finne tre tagninger. Si ordet tre ganger, raskt etter hverandre, og prøv igjen.';
	@override String get splitLineCount => 'Kunne ikke finne alle ordene i innlesingen. Les hvert ord tre ganger, med en pustepause mellom ordene.';
	@override String get splitLinesTooClose => 'Kunne ikke skille ordene fra hverandre. Ta en lengre pustepause mellom ordene.';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$nb extends Translations$settings$radio$avoidZeroBeat$en {
	_Translations$settings$radio$avoidZeroBeat$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Unngå nullsvevning på spots';
	@override String get descriptionOn => 'Stiller inn noen Hz ved siden av en CW-spot når en radio er tilkoblet, så ikke alle som svarer, roper på samme tone.';
	@override String get descriptionOff => 'Stiller inn nøyaktig på den spottede frekvensen.';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$nb extends Translations$settings$radio$zeroBeatRange$en {
	_Translations$settings$radio$zeroBeatRange$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nullsvevning: Avviksområde';
	@override String get description => 'Hvor langt fra den spottede frekvensen du havner, til hver side. Avviket er aldri nær null — da ville det blitt nullsvevning igjen.';
}

// Path: settings.map.style
class _Translations$settings$map$style$nb extends Translations$settings$map$style$en {
	_Translations$settings$map$style$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kartstil';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$nb extends Translations$settings$map$showCallsigns$en {
	_Translations$settings$map$showCallsigns$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vis kallesignaler';
	@override String get description => 'Hver kontakt er en brikke med kallesignalet sitt, i båndets farge';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$nb extends Translations$settings$map$showGrayline$en {
	_Translations$settings$map$showGrayline$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vis grålinjen';
	@override String get description => 'Skyggelegger nattsiden av jorda, med tussmørket som en gradient';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$nb extends Translations$settings$map$movement$en {
	_Translations$settings$map$movement$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kartbevegelser';
	@override String get zoomLine => 'Zoom inn på linjen til gjeldende QSO';
	@override String get zoomLocation => 'Zoom inn på plasseringen til gjeldende QSO';
	@override String get centerLine => 'Sentrer på linjen til gjeldende QSO';
	@override String get centerLocation => 'Sentrer på plasseringen til gjeldende QSO';
	@override String get none => 'Ikke endre kartvisningen';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$nb extends Translations$settings$map$framing$en {
	_Translations$settings$map$framing$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kartutsnitt';
	@override String get allQsos => 'Tilpass utsnittet til alle QSOer';
	@override String get country => 'Tilpass utsnittet til landet vårt';
	@override String get continent => 'Tilpass utsnittet til kontinentet vårt';
	@override String get world => 'Vis hele verden i utsnittet';
	@override String get none => 'Ikke endre kartvisningen';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$nb extends Translations$settings$map$styleOpts$en {
	_Translations$settings$map$styleOpts$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get automatic => 'Automatisk';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$nb extends Translations$settings$privacy$shareAppData$en {
	_Translations$settings$privacy$shareAppData$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Del data om bruken din';
	@override String get descriptionOn => 'Hjelper oss med å forbedre appen ved å dele bruks-, konfigurasjons-, krasj- og ytelsesdata';
	@override String get descriptionOff => 'Holder appbruksdata private.\nHam2K-teamet vil ikke kunne oppdage krasj eller andre problemer.';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$nb extends Translations$settings$privacy$shareOpData$en {
	_Translations$settings$privacy$shareOpData$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Del operasjonsdata';
	@override String get descriptionOn => 'Deler noen operasjonsdata offentlig og med andre brukere';
	@override String get descriptionOff => 'Holder operasjonsdata private';
}

// Path: settings.station.models
class _Translations$settings$station$models$nb extends Translations$settings$station$models$en {
	_Translations$settings$station$models$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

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
	@override String get yaesuGeneric => 'Yaesu - generisk';
	@override String get icomGeneric => 'Icom - generisk';
	@override String get kenwoodGeneric => 'Kenwood - generisk';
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
	@override String get elecraftGeneric => 'Elecraft - generisk';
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
	@override String get rigctld => 'Radio styrt via rigctld';
	@override String get rigctldNodeName => 'Min radio (via rigctld)';
	@override String get flrig => 'Radio styrt via flrig';
	@override String get flrigNodeName => 'Min radio (via flrig)';
	@override String get hrd => 'Radio styrt via Ham Radio Deluxe®';
	@override String get hrdNodeName => 'Min radio (via HRD)';
	@override String get n3fjp => 'Radio styrt via N3FJP';
	@override String get n3fjpNodeName => 'Min radio (via N3FJP)';
	@override String get commander => 'Radio styrt via DXLab Commander';
	@override String get commanderNodeName => 'Min radio (via Commander)';
	@override String get antenna => 'Antenne';
	@override String get key => 'CW-nøkkel';
	@override String get midiController => 'MIDI-kontroller';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'GPS-mottaker';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'Simulert radio';
	@override String get placeholderRadioNodeName => 'Simulert radio';
	@override String get simulatedRotator => 'Simulert rotor';
	@override String get simulatedSwitch => 'Simulert antenneswitch';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Sierra Radio CX-1 koaksswitch';
	@override String get gs232a => 'Yaesu GS-232A rotorgrensesnitt';
	@override String get pstRotator => 'PstRotator (UDP Control)';
	@override String get buddihex => 'BuddiHex mastrotor (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Green Heron Everyware-server';
	@override String get everywareRotor => 'Green Heron Everyware-rotor';
	@override String get everywareSwitch => 'Green Heron Everyware-switch';
	@override String get everywareDirectional => 'Green Heron Everyware-retningsswitch';
	@override String get otrsp => 'SO2R-switch (OTRSP)';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer (alle mottakere)';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$nb extends Translations$settings$station$transports$en {
	_Translations$settings$station$transports$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get network => 'Nettverk/WiFi';
	@override String get networkListen => 'Nettverk/WiFi (innkommende)';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'Sikkert nettverk/WiFi';
	@override String get usbSerial => 'USB-seriell';
	@override String get wifi => 'Nettverk/WiFi';
	@override String get bluetoothSerial => 'Bluetooth-seriell';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'Seriell over TCP';
	@override String get placeholder => 'Plassholder';
	@override String get usb => 'USB';
	@override String get everywareServer => 'Via Everyware-serveren';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$nb extends Translations$settings$station$systemLocation$en {
	_Translations$settings$station$systemLocation$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Plasseringstjenester i Windows';
	@override String get macos => 'Stedstjenester i macOS';
	@override String get linux => 'Plasseringstjenester i Linux';
	@override String get browser => 'Nettleserens plassering';
	@override String get device => 'Enhetens plassering';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$nb extends Translations$settings$station$antennaTypes$en {
	_Translations$settings$station$antennaTypes$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'Dipol';
	@override String get vertical => 'Vertikal';
	@override String get yagiBeam => 'Yagi / beam';
	@override String get loop => 'Loop';
	@override String get longWire => 'Langtråd / EFHW';
	@override String get otherType => 'Annet';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$nb extends Translations$settings$station$keyTypes$en {
	_Translations$settings$station$keyTypes$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get straight => 'Håndnøkkel';
	@override String get sideswiper => 'Sideswiper';
	@override String get bug => 'Bug (mekanisk halvautomatisk)';
	@override String get fullyAutomatic => 'Helautomatisk keyer';
	@override String get singlePaddle => 'Enkel paddle';
	@override String get dualPaddle => 'Dobbel paddle';
	@override String get computerDriven => 'Datamaskinstyrt';
	@override String get otherType => 'Annet';
}

// Path: settings.station.midi
class _Translations$settings$station$midi$nb extends Translations$settings$station$midi$en {
	_Translations$settings$station$midi$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get name => 'Navn';
	@override String get device => 'Enhet';
	@override String get deviceNone => 'Velg en enhet';
	@override String deviceMissing({required Object name}) => '${name} (ikke tilkoblet)';
	@override String get statusConnected => 'Tilkoblet';
	@override String get statusWaiting => 'Ikke tilkoblet — koble den til eller slå den på';
	@override String get statusNoDevice => 'Velg hvilken enhet denne kontrolleren er';
	@override String get statusUnavailable => 'MIDI er ikke tilgjengelig på denne enheten';
	@override String statusFailed({required Object message}) => 'Kunne ikke åpne den: ${message}';
	@override String get lastMessage => 'Siste melding';
	@override String get lastNone => 'Beveg en kontroll for å se hva den sender';
	@override String get notMapped => 'ikke tilordnet';
	@override String shortcut({required Object command}) => 'snarvei ${command}';
	@override String get sectionRadioA => 'Radio A';
	@override String get sectionRadioB => 'Radio B';
	@override String get radioBNeedsSo2r => 'Kontrollene for Radio B virker bare mens SO2R er på.';
	@override String get sectionKeying => 'Meldinger';
	@override String get learn => 'Lær';
	@override String get learning => 'Beveg en kontroll…';
	@override String get clear => 'Tøm';
	@override String get unmapped => '—';
	@override String get needsButton => 'Trenger en knapp eller pad — prøv en annen';
	@override String get needsEncoder => 'Trenger et ratt som sender CC — prøv et annet';
	@override String get needsFader => 'Trenger et ratt eller en skyvekontroll — prøv en annen';
	@override String get coding => 'Koding';
	@override late final _Translations$settings$station$midi$codings$nb codings = _Translations$settings$station$midi$codings$nb._(_root);
	@override String get step => 'Trinn';
	@override String get stepCw => 'CW-trinn';
	@override String get pttHold => 'Hold inne';
	@override String get pttToggle => 'Veksle';
	@override String get pttMode => 'PTT-modus';
	@override String settingsFor({required Object target}) => 'Innstillinger for ${target}';
	@override late final _Translations$settings$station$midi$control$nb control = _Translations$settings$station$midi$control$nb._(_root);
	@override late final _Translations$settings$station$midi$targets$nb targets = _Translations$settings$station$midi$targets$nb._(_root);
	@override late final _Translations$settings$station$midi$ignored$nb ignored = _Translations$settings$station$midi$ignored$nb._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$nb extends Translations$settings$station$amplifierWarnings$en {
	_Translations$settings$station$amplifierWarnings$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'Forsterkeralarm';
	@override String get noAntenna => 'Ingen antenne valgt';
	@override String get antennaSwr => 'Høy SWR på antennen';
	@override String get noBand => 'Ikke noe gyldig bånd';
	@override String get powerLimit => 'Effektgrensen overskredet';
	@override String get overheating => 'Overoppheting';
	@override String get tunerUnavailable => 'Tuner ikke tilgjengelig';
	@override String get tuningWithoutPower => 'Avstemming uten effekt';
	@override String get tunerBypassed => 'Tuner forbikoblet';
	@override String get heldByRemote => 'Holdes på via fjernstyring';
	@override String get combinerOverheating => 'Overoppheting i combiner';
	@override String get combinerFault => 'Feil i combiner';
	@override String get generic => 'Advarsel';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$nb extends Translations$settings$station$amplifierAlarms$en {
	_Translations$settings$station$amplifierAlarms$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get swr => 'SWR over grensen';
	@override String get protection => 'Vern utløst';
	@override String get overdrive => 'Inngangen overstyrt';
	@override String get overheating => 'Overoppheting';
	@override String get combinerFault => 'Feil i combiner';
	@override String get generic => 'Utløst';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$nb extends Translations$operation$layout$panels$weatherConditions$en {
	_Translations$operation$layout$panels$weatherConditions$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Ukjent';
	@override String get sunny => 'Sol';
	@override String get clear => 'Klart';
	@override String get mainlySunny => 'Stort sett sol';
	@override String get mainlyClear => 'Stort sett klart';
	@override String get partlyCloudy => 'Delvis skyet';
	@override String get cloudy => 'Skyet';
	@override String get foggy => 'Tåke';
	@override String get rimeFog => 'Rimtåke';
	@override String get lightDrizzle => 'Lett yr';
	@override String get drizzle => 'Yr';
	@override String get heavyDrizzle => 'Kraftig yr';
	@override String get lightFreezingDrizzle => 'Lett underkjølt yr';
	@override String get freezingDrizzle => 'Underkjølt yr';
	@override String get lightRain => 'Lett regn';
	@override String get rain => 'Regn';
	@override String get heavyRain => 'Kraftig regn';
	@override String get lightFreezingRain => 'Lett underkjølt regn';
	@override String get freezingRain => 'Underkjølt regn';
	@override String get lightSnow => 'Lett snø';
	@override String get snow => 'Snø';
	@override String get heavySnow => 'Kraftig snø';
	@override String get snowGrains => 'Kornsnø';
	@override String get lightShowers => 'Lette byger';
	@override String get showers => 'Byger';
	@override String get heavyShowers => 'Kraftige byger';
	@override String get lightSnowShowers => 'Lette snøbyger';
	@override String get snowShowers => 'Snøbyger';
	@override String get thunderstorm => 'Tordenvær';
	@override String get lightThunderstormsWithHail => 'Lett tordenvær med hagl';
	@override String get thunderstormWithHail => 'Tordenvær med hagl';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$nb extends Translations$settings$radio$pttKey$modes$en {
	_Translations$settings$radio$pttKey$modes$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get off => 'Nei';
	@override String get toggle => 'Veksle';
	@override String get hold => 'Hold inne';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$nb extends Translations$settings$radio$pttKey$descriptions$en {
	_Translations$settings$radio$pttKey$descriptions$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get off => 'Tastaturet nøkler ikke radioen.';
	@override String get toggle => 'I telefonimoduser nøkler PTT-tasten radioen, og et nytt trykk slipper den igjen. Den slipper av seg selv etter ett minutt.';
	@override String get hold => 'I telefonimoduser sender radioen så lenge PTT-tasten holdes nede, i opptil ett minutt.';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$nb extends Translations$settings$station$midi$codings$en {
	_Translations$settings$station$midi$codings$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get relative => 'Relativ (auto)';
	@override String get twos => 'Relativ (toerkomplement)';
	@override String get offset64 => 'Relativ (offset 64)';
	@override String get sign => 'Relativ (fortegnsbit)';
	@override String get absolute => 'Absolutt ratt';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$nb extends Translations$settings$station$midi$control$en {
	_Translations$settings$station$midi$control$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · kanal ${channel}';
	@override String note({required Object number, required Object channel}) => 'Note ${number} · kanal ${channel}';
	@override String pb({required Object channel}) => 'Pitch bend · kanal ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$nb extends Translations$settings$station$midi$targets$en {
	_Translations$settings$station$midi$targets$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO grov';
	@override String get vfoFine => 'VFO fin';
	@override String get ptt => 'PTT';
	@override String get power => 'Effekt';
	@override String get wpm => 'Keyerhastighet';
	@override String get bandUp => 'Bånd opp';
	@override String get bandDown => 'Bånd ned';
	@override String get modeNext => 'Neste modus';
	@override String get passbandLow => 'Nedre passbåndkant';
	@override String get passbandHigh => 'Øvre passbåndkant';
	@override String get afGain => 'AF-forsterkning';
	@override String get rfGain => 'RF-forsterkning';
	@override String get mute => 'Demp';
	@override String message({required Object n}) => 'Melding ${n}';
	@override String get stop => 'Stopp sending';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$nb extends Translations$settings$station$midi$ignored$en {
	_Translations$settings$station$midi$ignored$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get noRadio => 'ingen radio';
	@override String get so2rOff => 'SO2R er av';
	@override String get dataMode => 'stilles ikke inn i en digitalmodus';
	@override String get noPtt => 'denne radioen har ingen PTT appen kan nøkle';
	@override String get notPhone => 'PTT nøkler bare i telefonimoduser';
	@override String get keyedElsewhere => 'allerede nøklet fra et annet sted — lar den være';
	@override String get unsupported => 'radioen rapporterer det ikke';
	@override String get noMovement => 'ingen bevegelse';
	@override String get muteNeedsAf => 'denne radioen demper via AF-forsterkningen — beveg kontrollen for AF-forsterkning én gang først';
}

/// The flat map containing all translations for locale <nb>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsNb {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => 'Lagre',
			'common.ok' => 'OK',
			'common.cancel' => 'Avbryt',
			'common.delete' => 'Slett',
			'common.create' => 'Opprett',
			'common.error' => 'Feil',
			'common.close' => 'Lukk',
			'common.done' => 'Ferdig',
			'common.revert' => 'Tilbakestill',
			'common.callsign' => 'Kallesignal',
			'common.clear' => 'Tøm',
			'common.dismiss' => 'Lukk',
			'common.copyDetails' => 'Kopier detaljer',
			'common.expand' => 'Utvid',
			'common.collapse' => 'Skjul',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} og ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}, ${rest}',
			'onboarding.welcomeHeading' => 'Velkommen til Ham2K Power Logger!',
			'onboarding.welcomeBody' => 'Vi har noen spørsmål som hjelper oss med å tilpasse appen bedre til behovene dine.',
			'onboarding.skip' => 'Hopp over',
			'onboarding.kContinue' => 'Fortsett',
			'onboarding.back' => 'Tilbake',
			'onboarding.next' => 'Neste',
			'onboarding.done' => 'Ferdig',
			'onboarding.callsignTitle' => 'Hva er kallesignalet ditt?',
			'onboarding.callsignBody' => 'Du trenger en radioamatørlisens for å ha nytte av denne appen',
			'onboarding.callsignLabel' => 'Operatørens kallesignal',
			'onboarding.alreadyHaveAccount' => 'Har du allerede en konto?',
			'onboarding.foundSiblingTitle' => 'Koble til en eksisterende konto?',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'Vi fant ${app} på denne enheten. Koble denne appen til samme konto, så følger kallesignalet og loggene dine med.',
			'onboarding.foundPoloBody' => 'Vi fant en eldre versjon av Ham2K Portable Logger på denne enheten. Koble denne appen til samme konto, så følger kallesignalet og loggene dine med.',
			'onboarding.foundSiblingsBody' => 'Vi fant andre Ham2K-apper på denne enheten. Koble denne appen til en av kontoene deres, så følger kallesignalet og loggene dine med.',
			'onboarding.linkWithApp' => ({required Object app}) => 'Koble til ${app}',
			'onboarding.linkWithPolo' => 'Koble til kontoen i den eldre versjonen',
			'onboarding.setUpFresh' => 'Sett opp fra bunnen av',
			'onboarding.activitiesTitle' => 'Favorittaktiviteter',
			'onboarding.activitiesBody' => 'Er du interessert i noen av disse populære aktiveringsprogrammene?',
			'onboarding.activitiesFooter' => '(Du finner flere alternativer i Innstillinger)',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'Skysynkronisering',
			'onboarding.syncBody' => 'Ham2K Log Filer tar sikkerhetskopi av loggene dine i skyen og synkroniserer dem mellom alle enhetene der du bruker Ham2K-apper.',
			'onboarding.syncPricing' => 'Det er gratis! Men et betalt abonnement gjør det raskere.',
			'onboarding.syncLabel' => 'Aktiver skysynkronisering',
			'onboarding.syncOffWarning' => 'ADVARSEL: dette øker risikoen for å miste operasjonsdata, for eksempel hvis enheten din krasjer eller blir borte.',
			'onboarding.notNow' => 'Ikke nå',
			'onboarding.consentTitle' => 'Data og personvern',
			'onboarding.consentUsageBody' => 'For å hjelpe oss med å gjøre appen bedre vil vi gjerne samle inn ytelses-, krasj- og bruksdata.',
			'onboarding.consentUsageLabel' => 'Del data om bruken din',
			'onboarding.consentOperationBody' => 'Noen funksjoner kan innebære at operasjonsdataene dine deles med andre brukere. Du kan reservere deg når som helst.',
			'onboarding.consentOperationLabel' => 'Del operasjonsdata',
			'onboarding.finishingSetupTitle' => 'Fullfører oppsettet…',
			'onboarding.finishingSetup' => 'Laster ned referansedata…',
			'startScreen.credits' => 'av KI2D og venner',
			'testerOverlay.tape' => 'FORSIKTIG: UNDER ARBEID',
			'testerOverlay.warningTitle' => 'Denne appen er under utvikling',
			'testerOverlay.warningBody' => 'De fleste funksjonene har ujevnt underlag, og det er snublefeller overalt. Sjekk jevnlig etter oppdateringer.',
			'testerOverlay.whatsNew' => ({required Object build}) => 'Nytt i build ${build}',
			'testerOverlay.thanks' => 'Takk for at du setter loggen din på spill for å hjelpe oss med å gjøre denne appen bedre!',
			'extensionsPanel.categoryActivity' => 'Aktiviteter',
			'extensionsPanel.categoryAward' => 'Diplomer',
			'extensionsPanel.categoryContest' => 'Konkurranser',
			'extensionsPanel.categoryLookup' => 'Kallesignaloppslag',
			'extensionsPanel.categorySpots' => 'Spot-kilder',
			'extensionsPanel.categoryDashboard' => 'Dashbordpaneler',
			'extensionsPanel.categoryIntegration' => 'Integrasjoner',
			'extensionsPanel.categoryOther' => 'Andre utvidelser',
			'extensionsPanel.searchHint' => 'Søk i utvidelser',
			'extensionsPanel.applying' => 'Aktiverer endringer i utvidelser, dette kan ta et øyeblikk…',
			'extensionsPanel.noMatches' => 'Ingen utvidelser samsvarer med søket ditt',
			'extensionsPanel.installFromFile' => 'Installer fra fil…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'Versjon ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => 'Skjermbilde ${n} av ${count}',
			'extensionsPanel.aboutSection' => 'Om denne utvidelsen',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => 'Forrige skjermbilde',
			'extensionsPanel.nextScreenshot' => 'Neste skjermbilde',
			'extensionsPanel.screenshotUnavailable' => 'Skjermbilde utilgjengelig',
			'extensionsPanel.canReach' => 'Denne utvidelsen kan kontakte',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}, over en åpen tilkobling',
			'extensionsPanel.canHoldLocalConnection' => 'Enheter på det lokale nettverket ditt, over en åpen tilkobling',
			'extensionsPanel.canHearProgram' => ({required Object program}) => '${program} på det lokale nettverket ditt, for å lytte etter det programmet sender',
			'extensionsPanel.canSendProgram' => ({required Object program}) => '${program} på det lokale nettverket ditt, for å sende meldinger til programmet',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => '${program} på det lokale nettverket ditt, for å lytte etter det programmet sender, og sende meldinger til det',
			'extensionsPanel.canUseLocation' => 'Plasseringen din',
			'extensionsPanel.canReadRadio' => 'Radioen, antenneswitchene og rotorene dine, for å lese innstillingene deres',
			'extensionsPanel.canControlRadio' => 'Radioen, antenneswitchene og rotorene dine, for å styre dem og for å sende — avstemming, effekt, CW, taleminner, PTT, antenner og retninger',
			'extensionsPanel.canCommandRadioRaw' => 'Radioen din, for å sende den en hvilken som helst kommando i radioens egen protokoll — også kommandoer som sender eller endrer innstillingene dens',
			'extensionsPanel.canReadCluster' => 'DX-clusteret, innlogget som deg, for å lese det clusteret sender',
			'extensionsPanel.canSpotCluster' => 'DX-clusteret, innlogget som deg, for å legge ut spots i ditt navn',
			'extensionsPanel.canCommandCluster' => 'DX-clusteret, innlogget som deg, for å sende det en hvilken som helst kommando i ditt navn',
			'extensionsPanel.canSetUserAgent' => 'Identifisere seg overfor servere under sitt eget navn',
			'extensionsPanel.canChangeSettings' => 'Innstillingene dine, for å endre hvilken som helst av dem, gjennom kommandoene sine eller på egen hånd; gjennom kommandoene sine også utviklermodus og eksperimenter',
			'extensionsPanel.canControlLayouts' => 'Oppsettene dine, for å bytte mellom dem, hente et panel frem og legge til egne oppsett',
			'extensionsPanel.canControlTheme' => 'Fargene i appen, for å la sine egne overstyre dine i en visning, et oppsett eller et panel, så lenge den kjører',
			'extensionsPanel.canDownloadAnyUrl' => 'Datafiler fra en hvilken som helst nettadresse, for eksempel en du gir den',
			'extensionsPanel.canChangeDraft' => 'Kontakten du logger, for å endre hvilket som helst av feltene, også kallesignalet, mens du skriver',
			'extensionsPanel.canCapture' => 'De oppfangede QSOene dine, for å legge til kontakter som andre programmer logger, og som går inn i operasjonen som tar imot dem, og for å endre eller slette dem slik de programmene gjør',
			'extensionsPanel.noCapabilities' => 'Den ber ikke om noe utenfor appen.',
			'extensionsPanel.sandboxNote' => 'Utvidelser kjører i en sandkasse: ingen tilgang til filene dine, og ikke noe nettverk utover det som står oppført her.',
			'extensionsPanel.installAction' => 'Installer',
			'extensionsPanel.updateAction' => 'Oppdater',
			'extensionsPanel.installFailed' => 'Den utvidelsen kunne ikke installeres',
			'extensionsPanel.uninstallAction' => 'Fjern',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => 'Fjerne ${name}?',
			'extensionsPanel.uninstallBody' => 'Denne utvidelsen og innstillingene dens blir fjernet. Loggene dine forblir urørt.',
			'extensionsPanel.installedMessage' => ({required Object name}) => '${name} installert',
			'extensionsPanel.installDownloading' => 'Laster ned…',
			'extensionsPanel.installWaiting' => 'Venter på å installere…',
			'extensionsPanel.installInstalling' => 'Installerer…',
			'extensionsPanel.installAwaitingApproval' => 'Venter på godkjenningen din…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => '${name} installeres allerede.',
			'extensionsPanel.updatedTo' => ({required Object version}) => 'Oppdatert til ${version}',
			'extensionsPanel.installIncomplete' => ({required Object name}) => 'Installasjonen av ${name} ble ikke fullført. Den må kanskje installeres på nytt.',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => 'Kunne ikke fjerne ${name}',
			'extensionsPanel.installedFrom' => ({required Object source}) => 'Lastet ned fra ${source}',
			'extensionsPanel.secretsTitle' => ({required Object name}) => 'Lagrede innlogginger for ${name}',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => 'Du installerer ${name} fra ${source}, men versjonen du har, kom fra ${installedSource}. Vil du gi den tilgang til innloggingene og passordene du lagret for den versjonen?',
			'extensionsPanel.secretsAllow' => 'Tillat',
			'extensionsPanel.secretsRemove' => 'Fjern dem',
			'extensionsPanel.sourceHam2k' => 'Ham2K-katalogen',
			'extensionsPanel.sourceFile' => 'en fil',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => 'Ikke alle de lagrede innloggingene for ${name} kunne fjernes, så den ble ikke installert. Versjonen du har, er uendret.',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => 'Ikke alle de lagrede innloggingene kunne kopieres til ${name}, så den ble ikke installert. Utvidelsen den erstatter, er uendret.',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'Kunne ikke fastslå hvor den installerte ${name} kom fra, så den ble ikke oppdatert.',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => '${source} svarte med ${status} for den utvidelsen.',
			'extensionsPanel.downloadTooLarge' => 'Den nedlastingen er altfor stor til å være en utvidelse.',
			'extensionsPanel.downloadNotSecure' => 'Den nedlastingen ble omdirigert til et usikkert sted.',
			'extensionsPanel.catalogLoading' => 'Laster katalogen…',
			'extensionsPanel.catalogUnreachable' => 'Katalogen kan ikke nås',
			'extensionsPanel.builtIn' => 'Innebygd',
			'extensionsPanel.updateAvailableBadge' => 'Oppdatering tilgjengelig',
			'extensionsPanel.updatesAvailableTitle' => 'Oppdateringer for utvidelser',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => 'En oppdatering er tilgjengelig for ${name}.',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} og ${count} til må oppdateres.',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} må oppdateres.',
			'extensionsPanel.pendingUpdatesSection' => 'Ventende oppdateringer',
			'extensionsPanel.updateAllAction' => 'Oppdater alle',
			'extensionsPanel.updatesUnderWay' => 'Disse oppdateringene er allerede i gang.',
			'extensionsPanel.updatesNothingLeft' => 'Utvidelsene dine er oppdatert.',
			'extensionsPanel.updatesNoticeAction' => 'Mer info',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Oppdatere ${count} utvidelse?', other: 'Oppdatere ${count} utvidelser?', ), 
			'extensionsPanel.upgradeDoneTitle' => 'Utvidelsene dine er klare',
			'extensionsPanel.upgradeDoneBody' => 'De kommer nå fra Ham2K-utvidelseskatalogen, så de kan oppdateres uten å vente på en ny versjon av appen.',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'Ikke oppgradert: ${names}.',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => 'Ville ikke kjøre: ${names}.',
			'extensionsPanel.upgradeDoneRefusedHint' => 'De er fortsatt installert og merket i Innstillinger › Utvidelser — hvis du oppdaterer dem der, kommer de tilbake.',
			'extensionsPanel.upgradeDoneUnservedHint' => 'Katalogen har ingen direkte erstatning for disse, så se der etter utvidelser som dekker det du brukte.',
			'extensionsPanel.retiredQp' => 'QSO Parties',
			'extensionsPanel.retiredStateparks' => 'Arrangementer i delstatsparker',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => '${count} av utvidelsene dine har ikke kommet ennå. De lastes ned neste gang utvidelseskatalogen kan nås.',
			'extensionsPanel.runtimeDeadBody' => 'Utvidelsene dine ville ikke starte. En omstart av appen bør få dem tilbake.',
			'extensionsPanel.refusedTitle' => 'Noen utvidelser ville ikke kjøre',
			'extensionsPanel.upgradeBusyTitle' => 'Setter fortsatt opp',
			'extensionsPanel.upgradeRuntimeDeadTitle' => 'Utvidelsene dine kjører ikke',
			'extensionsPanel.restoreTitle' => 'Noen av utvidelsene dine mangler',
			'extensionsPanel.restoreBody' => 'Disse utvidelsene som du har installert, finnes ikke på denne enheten. Vi kan laste dem ned igjen fra Ham2K-utvidelseskatalogen:',
			'extensionsPanel.restoreFromFile' => 'Installert fra en fil. Installer disse på nytt fra filene deres, eller glem dem:',
			'extensionsPanel.restoreOtherCatalog' => 'Installert fra en annen utvidelseskatalog, så de er ikke tilgjengelige her:',
			'extensionsPanel.restoreForget' => 'Glem',
			'extensionsPanel.restoreInstall' => 'Installer',
			'extensionsPanel.restoreLater' => 'Senere',
			'extensionsPanel.restoreInstalling' => 'Installerer utvidelsene dine…',
			'extensionsPanel.restoreDoneTitle' => 'Utvidelsene dine er tilbake',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => 'Installert på nytt: ${names}.',
			'extensionsPanel.restorePartialTitle' => 'Noen utvidelser kunne ikke installeres',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'Kunne ikke installere: ${names}. Vi tilbyr dem igjen neste gang du åpner appen.',
			'extensionsPanel.restoreBusyBody' => 'Appen setter fortsatt opp utvidelsene dine. Vi tilbyr disse igjen neste gang du åpner appen.',
			'extensionsPanel.restoreRuntimeDeadBody' => 'Vi installerte dem på nytt, men utvidelsene dine ville ikke starte. En omstart av appen bør få dem tilbake.',
			'extensionsPanel.revokedTitle' => ({required Object name}) => '${name} ble trukket tilbake',
			'extensionsPanel.revokedBody' => 'Katalogen har trukket tilbake denne versjonen, så den er deaktivert.',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => '${name} ble deaktivert',
			'extensionsPanel.forceDisabledBody' => 'Ham2K har deaktivert denne utvidelsen inntil videre.',
			'extensionsPanel.replacedTitle' => ({required Object name}) => '${name} er erstattet',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => '${replacement} tar plassen dens. Du kan bytte i Utvidelser.',
			'extensionsPanel.replacedBy' => ({required Object name}) => 'Erstattet av ${name}',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'Erstattet av ${name}, som du allerede har',
			'extensionsPanel.replaceAction' => 'Erstatt',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => 'Innstillingene flyttes til ${replacement}, som du allerede har. Loggene dine forblir urørt.',
			'extensionsPanel.downloadHashMismatch' => 'Den nedlastingen er ikke den utvidelsen katalogen beskrev.',
			'extensionsPanel.catalogVersionUnknown' => ({required Object version, required Object key}) => 'Katalogen har ingen versjon ${version} av ${key}.',
			'extensionsPanel.catalogLinkUnknown' => 'Den kataloglenken peker ikke på en versjon av en utvidelse.',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'Katalogen har ingen utgivelse av ${key} på det sporet.',
			'extensionsPanel.installFromLink' => 'Installer fra lenke',
			'extensionsPanel.unstableReleaseWarning' => 'Dette er en ustabil utgivelse som utgiveren ikke har erklært ferdig. Den kan oppføre seg feil, og den vil fortsette å få ustabile oppdateringer.',
			'extensionsPanel.assistantWarning' => 'Dette er en assistent: den følger med på alt du gjør mens du opererer, og handler ut fra det uten å bli bedt om det. Assistenter får direkte tilgang til appens innstillinger, kan styre oppsettene dine og kan avbryte deg under en operasjon. Installer bare en assistent fra en kilde du virkelig stoler på.',
			'extensionsPanel.bleedingReleaseWarning' => 'Dette er en dagsfersk utgivelse: uferdig arbeid som kan slutte å virke eller miste innstillingene sine. Den vil fortsette å få dagsferske oppdateringer.',
			'extensionsPanel.channelUnstable' => 'Ustabil',
			'extensionsPanel.channelBleeding' => 'Dagsfersk',
			'extensionsPanel.followsUnstable' => 'Får ustabile og stabile utgivelser',
			'extensionsPanel.followsBleeding' => 'Får dagsferske, ustabile og stabile utgivelser',
			'extensionsPanel.followStableAction' => 'Følg bare stabile utgivelser',
			'extensionsPanel.revokedBadge' => 'Trukket tilbake',
			'extensionsPanel.forceDisabledBadge' => 'Deaktivert av Ham2K',
			'extensionsPanel.refusedBadge' => 'Ble ikke lastet',
			'extensionsPanel.downloadNotHttps' => 'Den nedlastingen går ikke over en sikker tilkobling.',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => '${source} kunne ikke nås for den utvidelsen.',
			'extensionsPanel.detailsAction' => 'Detaljer',
			'extensionsPanel.installedFromFile' => 'Installert fra en fil',
			'extensionsPanel.detailsWhatItDoes' => 'Gir støtte for',
			'extensionsPanel.installedPreloaded' => 'Forhåndsinstallert',
			'extensionsPanel.hookAccount' => 'Kontoinnlogging',
			'extensionsPanel.hookCallNotes' => 'Kallesignalnotater',
			'extensionsPanel.hookDataFile' => 'Offlinedata',
			'extensionsPanel.hookExport' => 'Eksport',
			'extensionsPanel.hookLookup' => 'Kallesignaloppslag',
			'extensionsPanel.hookScoring' => 'Poengberegning',
			'extensionsPanel.hookSpots' => 'Spotter',
			'extensionsPanel.hookHunting' => ({required Object program}) => 'Jakt på ${program}',
			'extensionsPanel.hookActivating' => ({required Object program}) => 'Aktivering av ${program}',
			'extensionsPanel.suggestedSection' => 'Foreslått',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => 'Flere tilgjengelige (${count})',
			'home.newOperation' => 'Ny operasjon',
			'home.stationCallsign' => 'Stasjonskallesignal',
			'home.titleOptional' => 'Tittel (valgfritt)',
			'home.emptyList' => 'Ingen operasjoner ennå. Opprett en for å begynne å logge.',
			'home.quickLookup' => 'Hurtigoppslag',
			'home.nav.operations' => 'Operasjoner',
			'home.nav.chase' => 'Jakt',
			'home.nav.logs' => 'Logger',
			'home.nav.maps' => 'Kart',
			'home.nav.settings' => 'Innstillinger',
			'home.panels.operations' => 'Operasjonsliste',
			'home.panels.operationsDescription' => 'Operasjonene dine, nyeste først.',
			'home.panels.version' => 'Gjeldende versjon',
			'home.panels.versionDescription' => 'Ham2K-merket, navnet på denne appen og hvilken build du kjører.',
			'home.toggleNav' => 'Vis eller skjul navigasjonsetikettene',
			'home.logs.title' => 'Logger',
			'home.logs.titleFor' => 'Logger for',
			'home.logs.emptyCallsigns' => 'Ingen QSOer logget ennå',
			'home.logs.emptyQsos' => ({required Object call}) => 'Ingen QSOer for ${call}',
			'home.logs.mapNoSelection' => 'Velg en QSO for å se den på kartet',
			'home.logs.searchHint' => 'Søk etter kallesignal eller navn',
			'home.logs.noSearchMatches' => 'Ingen QSOer samsvarer med søket ditt',
			'home.logs.readFailed' => 'Denne loggen kunne ikke leses',
			'home.logs.refreshFailed' => 'Denne loggen kunne ikke oppdateres, så den vises slik den var sist den ble lest',
			'home.logs.exportStale' => 'Denne loggen kunne ikke oppdateres, og en eksport ville mangle det som er endret siden',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO i denne loggen kunne ikke leses', other: '${n} QSOer i denne loggen kunne ikke leses', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO i denne loggen kunne ikke leses, og en eksport ville utelate den', other: '${n} QSOer i denne loggen kunne ikke leses, og en eksport ville utelate dem', ), 
			'home.logs.unreadable.details' => 'Detaljer…',
			'home.logs.unreadable.title' => 'QSOer som ikke kunne leses',
			'home.logs.unreadable.intro' => 'Disse QSOene er lagret på denne enheten, men dataene deres er skadet, så loggen utelater dem. Kopier detaljene for å sende dem med en supporthenvendelse.',
			'home.logs.unreadable.notJson' => ({required Object detail}) => 'Ikke gyldig JSON: ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'Ikke en QSO-post: dataene er JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => 'Operasjon: ${title}',
			'home.logs.unreadable.unknownOperation' => 'Operasjonen finnes ikke på denne enheten',
			'home.logs.unreadable.operationLookupFailed' => 'Operasjonen kunne ikke slås opp',
			'home.logs.unreadable.storedData' => ({required Object count}) => 'Lagrede data (${count} tegn)',
			'home.logs.unreadable.copied' => 'Detaljer kopiert til utklippstavlen',
			'home.logs.unreadable.notCopied' => 'Kunne ikke kopiere detaljene',
			'home.logs.titleAll' => 'Alle logger',
			'home.logs.allCallsigns' => 'Alle kallesignaler',
			'home.logs.noOperation' => 'Ikke del av en operasjon',
			'home.logs.unsavedTitle' => 'Ulagrede endringer',
			'home.logs.unsavedBody' => 'Denne QSOen har endringer du ikke har lagret.',
			'home.logs.pendingDeleteBody' => 'Denne QSOen er merket for sletting.',
			'home.logs.editGone' => 'Ikke lagret: den QSOen finnes ikke lenger i denne loggen.',
			'home.logs.discard' => 'Forkast',
			'home.logs.sheet.callsigns' => 'Stasjonskallesignaler',
			'home.logs.sheet.groupBy' => 'Grupper etter',
			'home.logs.sheet.period' => 'Tidsrom',
			'home.logs.groupBy.none' => 'Ikke gruppert',
			'home.logs.groupBy.date' => 'Dato',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => 'Ukjent kontinent',
			'home.logs.groupBy.unknownEntity' => 'Ukjent enhet',
			'home.logs.groupBy.unknownDate' => 'Ingen dato',
			'home.logs.period.thisMonth' => 'Denne måneden',
			'home.logs.period.last3Months' => 'Siste 3 måneder',
			'home.logs.period.thisYear' => 'I år',
			'home.logs.period.lastYear' => 'I fjor',
			'home.logs.period.allTime' => 'All tid',
			'home.logs.period.custom' => 'Tilpasset periode',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => 'i ${span}',
			'home.logs.periodTitle.custom' => 'Tilpasset periode',
			'home.logs.columns.date' => 'Dato',
			'home.logs.columns.time' => 'Tid',
			'home.logs.columns.freq' => 'Frekvens',
			'home.logs.columns.mode' => 'Modus',
			'home.logs.columns.call' => 'Kallesignal',
			'home.logs.columns.name' => 'Navn',
			'home.logs.columns.station' => 'Stasjon',
			'home.logs.columns.band' => 'Bånd',
			'home.logs.columns.sent' => 'Sendt',
			'home.logs.columns.rcvd' => 'Mottatt',
			'home.logs.columns.grid' => 'Grid',
			'home.logs.columns.state' => 'Stat',
			'home.logs.columns.country' => 'Land',
			'home.logs.columns.refs' => 'Ref',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => 'Import',
			'home.logs.imports.adif' => 'Importer ADIF…',
			'home.logs.imports.adifDescription' => 'Legg til kontaktene fra en ADIF-fil i loggene dine',
			'home.logs.imports.pullSection' => 'Hent fra tjenester',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => 'Sist hentet ${date}',
			'home.logs.imports.neverPulled' => 'Aldri hentet: den første hentingen tar med alt',
			'home.logs.imports.pullEverything' => 'Hent alt',
			'home.logs.imports.pulling' => ({required Object service}) => 'Henter fra ${service}…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => 'Kunne ikke hente fra ${service}: ${error}',
			'home.logs.imports.pullsUnavailable' => 'Tjenestene er ikke tilgjengelige akkurat nå',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'QSL-kort',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'QSO-logg',
			'home.logs.panels.qsosDescription' => 'QSOene til det valgte kallesignalet, på tvers av alle operasjoner.',
			'home.logs.panels.info' => 'Info',
			'home.logs.panels.infoDescription' => 'Totalt antall QSOer, eller kallesignaloppslaget for den valgte QSOen.',
			'home.logs.panels.map' => 'Kart',
			'home.logs.panels.mapDescription' => 'Plasseringen til den valgte QSOen.',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Kallesignal: ${calls}', other: 'Kallesignaler: ${calls}', ), 
			'home.logs.import.noStationCall' => 'Ingen stasjonskallesignal',
			'home.logs.import.date' => ({required Object date}) => 'Dato: ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => 'Datoområde: ${range}',
			'home.logs.import.skippedOne' => '1 post kunne ikke leses',
			'home.logs.import.skippedOther' => ({required Object count}) => '${count} poster kunne ikke leses',
			'home.logs.import.readingTitle' => 'Leser ADIF-fil…',
			'home.logs.import.parsingTitle' => 'Tolker poster…',
			'home.logs.import.comparingTitle' => 'Sammenligner med tidligere importer…',
			'home.logs.import.checkingTitle' => 'Sjekker etter duplikater…',
			'home.logs.import.importingTitle' => 'Importerer QSOer…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Kb',
			'home.logs.import.checkingDetail' => ({required Object done, required Object total}) => '${done} av ${total} sjekket',
			'home.logs.import.parsingDetail' => ({required Object done, required Object total}) => '${done} av ${total} Kb',
			'home.logs.import.comparingDetail' => ({required Object done, required Object total}) => '${done} av ${total} sammenlignet',
			'home.logs.import.importingDetail' => ({required Object imported, required Object total}) => '${imported} importert, av ${total}',
			'home.logs.review.sheet' => 'Gjennomgangssett',
			'home.logs.review.title' => 'Gjennomgang',
			'home.logs.review.column' => 'Problem',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO å gå gjennom', other: '${n} QSOer å gå gjennom', ), 
			'home.logs.review.pin' => 'Behold til senere',
			'home.logs.review.unpin' => 'Slutt å beholde',
			'home.logs.review.dismissAll' => 'Avvis alle',
			'home.logs.review.close' => 'Tilbake til loggen',
			'home.logs.review.dismiss' => 'Avvis',
			'home.logs.review.restore' => 'Gjenopprett',
			'home.logs.review.edited' => 'Redigert i ettertid',
			'home.logs.review.empty' => 'Ingenting igjen å gå gjennom her',
			'home.logs.review.gone' => 'Det gjennomgangssettet finnes ikke lenger',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'jakter på',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} og ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}, ${second} og flere',
			'chase.station.title' => 'Jaktstasjon',
			'chase.station.stationLabel' => 'Stasjon: ',
			'chase.station.operatorLabel' => 'Op: ',
			'chase.station.noLocation' => 'Ingen plassering',
			'chase.periodInline.today' => 'i dag',
			'chase.periodInline.thisWeek' => 'denne uken',
			'chase.periodInline.last14Days' => 'de siste 14 dagene',
			'chase.periodInline.thisMonth' => 'denne måneden',
			'chase.periodStats.today' => 'Statistikk for i dag',
			'chase.periodStats.thisWeek' => 'Statistikk for denne uken',
			'chase.periodStats.last14Days' => 'Statistikk for de siste 14 dagene',
			'chase.periodStats.thisMonth' => 'Statistikk for denne måneden',
			'chase.period.today' => 'I dag',
			'chase.period.thisWeek' => 'Denne uken',
			'chase.period.last14Days' => 'Siste 14 dager',
			'chase.period.thisMonth' => 'Denne måneden',
			'chase.goals.title' => 'Jaktmål',
			'chase.goals.remove' => ({required Object name}) => 'Slutt å jakte på ${name}',
			'chase.goals.extensionsTitle' => 'Flere jaktprogrammer',
			'chase.goals.setSetting' => ({required Object label}) => 'Angi ${label}',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} er ikke et grid',
			'chase.panels.logging' => 'QSOer',
			'chase.panels.loggingDescription' => 'Loggingskontroller over jakt-QSOene i perioden.',
			'chase.panels.info' => 'Info',
			'chase.panels.infoDescription' => 'Kallesignalet som logges, eller statistikken for perioden.',
			'chase.panels.spots' => 'Spotter',
			'chase.panels.spotsDescription' => 'Stasjoner spottet på lufta, klare for jakt.',
			'chase.panels.map' => 'Kart',
			'chase.panels.mapDescription' => 'Periodens QSOer og stasjonen som logges.',
			'chase.claims.checking' => 'Sjekker QSOer for jakt',
			'chase.claims.rebuilding' => ({required Object program}) => 'Sjekker loggen for ${program}',
			'chase.claims.progress' => ({required Object done, required Object total}) => '${done} av ${total} QSOer',
			'chase.notice.newRef' => ({required Object program}) => 'Ny ${program}',
			'chase.notice.newRefGuess' => ({required Object program}) => 'Trolig ny ${program}',
			'chase.notice.newBand' => ({required Object program}) => 'Nytt ${program}-bånd',
			'chase.notice.newBandGuess' => ({required Object program}) => 'Trolig nytt ${program}-bånd',
			'chase.notice.newMode' => ({required Object program}) => 'Ny ${program}-modus',
			'chase.notice.newModeGuess' => ({required Object program}) => 'Trolig ny ${program}-modus',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program} ubekreftet',
			'chase.notice.programGuess' => ({required Object notice}) => 'Trolig ${notice}',
			'chase.alerts.title' => 'Varsler',
			'chase.alerts.newRef' => 'Ny referanse',
			'chase.alerts.newBand' => 'Nytt bånd',
			'chase.alerts.newMode' => 'Ny modus',
			'chase.alerts.unconfirmed' => 'Ubekreftet',
			'chase.checklists' => 'Jaktfremdrift',
			'chase.imports.importFrom' => ({required Object label}) => 'Importer ${label}',
			'chase.imports.pickTitle' => ({required Object file}) => 'Importer ${file} som',
			'chase.imports.done' => ({required Object count, required Object program, required Object file}) => '${count} ${program}-oppføringer importert fra ${file}',
			'chase.imports.doneSkipped' => ({required Object count, required Object program, required Object file, required Object skipped}) => '${count} ${program}-oppføringer importert fra ${file}, ${skipped} som ikke kunne leses, ble hoppet over',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file} inneholder ingenting som ${program} kan importere',
			'chase.imports.failed' => ({required Object program, required Object file}) => '${program} kunne ikke lese ${file}',
			'chase.imports.unreadable' => ({required Object program, required Object skipped, required Object file}) => '${program} kunne ikke lese noen av de ${skipped} postene i ${file}',
			'chase.imports.noProgram' => ({required Object file}) => 'Ingen jaktprogrammer importerer ${file}',
			'dialogs.operationDetails' => 'Operasjonsdetaljer',
			'dialogs.activities' => 'Aktiviteter',
			'dialogs.stationCallsign' => 'Stasjonskallesignal',
			'dialogs.advanced' => 'Avansert',
			'dialogs.operatingPosition' => 'Operatørplass (multistasjon)',
			'dialogs.stationOwnerCall' => 'Stasjonseierens kallesignal',
			'dialogs.assistance' => 'Assistanse',
			'dialogs.assistanceDescription' => 'Bruk spottingtjenester og andre informasjonskilder',
			'dialogs.selfSpotting' => 'Selvspotting',
			'dialogs.selfSpottingDescription' => 'Tillat funksjoner som rapporterer din egen frekvensinfo',
			'dialogs.disabledByRules' => ({required Object rules}) => 'Deaktivert for å følge ${rules}-reglene',
			'dialogs.lookupDespiteAssistance.title' => 'Slå opp på nett?',
			'dialogs.lookupDespiteAssistance.body' => 'Assistanse er deaktivert for denne operasjonen. Oppslag av alle QSOer vil bruke nettjenester som QRZ denne ene gangen.',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'Assistanse er deaktivert for denne operasjonen for å følge ${rules}-reglene. Oppslag av alle QSOer vil bruke nettjenester som QRZ denne ene gangen.',
			'dialogs.lookupDespiteAssistance.action' => 'Slå opp på nett',
			'dialogs.notes' => 'Notater',
			'dialogs.deleteOperationTitle' => 'Slett operasjon',
			'dialogs.purgeTestsTitle' => 'Fjern testoperasjoner',
			'dialogs.purgeTestsBody' => 'Dette sletter disse testoperasjonene og QSOene deres permanent. Det kan ikke angres.',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Pluss ${count} testkontakt som ikke hører til noen operasjon.', other: 'Pluss ${count} testkontakter som ikke hører til noen operasjon.', ), 
			'dialogs.purgeTestsAction' => 'Fjern',
			'dialogs.syncAllTitle' => 'Erstatte loggen på denne enheten?',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALL tar sikkerhetskopi av og fjerner ${qsos} fra denne enheten, og laster deretter ned kontoens logg på nytt fra serveren. Sikkerhetskopien blir liggende i databasen på denne enheten.',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO er ikke synkronisert ennå — serveren har aldri mottatt den, og den kommer IKKE tilbake.', other: '${n} QSOer er ikke synkronisert ennå — serveren har aldri mottatt dem, og de kommer IKKE tilbake.', ), 
			'dialogs.syncAllAction' => 'Tøm og synkroniser på nytt',
			'dialogs.receivedPurgesTitle' => 'Testoperasjoner fjernet et annet sted',
			'dialogs.receivedPurgesBody' => 'Disse ble slettet som testoperasjoner på en annen enhet. Fjerne dem her også? Dette sletter dem og QSOene deres permanent, og kan ikke angres.',
			'dialogs.receivedPurgesAction' => 'Fjern',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => 'Ugyldig kallesignal: ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => 'Ugyldige kallesignaler: ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => '${previous} har vært operatør så langt. ${typed} blir registrert for nye kontakter.',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'Ingen operatør registrert så langt. ${typed} blir registrert for nye kontakter.',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'Denne operasjonen har allerede kontakter kjørt av ${calls}. ${typed} blir bare registrert for nye.',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Registrer også ${typed} som operatør for kontakten som allerede er logget', other: 'Registrer også ${typed} som operatør for alle de ${count} kontaktene som allerede er logget', ), 
			'dialogs.callChange.operatorSeveralStations' => 'Når flere stasjoner brukes på lufta, støttes ikke separate operatører',
			'dialogs.callChange.contactsUnreadable' => 'Kontaktene i denne operasjonen kunne ikke leses, så du får ikke tilbud om å oppdatere dem når du endrer et kallesignal her',
			'dialogs.callChange.restampFailed' => ({required Object error}) => 'Kontaktene som allerede er logget, kunne ikke oppdateres, så ingen endringer ble gjort: ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object written, required Object planned}) => '${written} av ${planned} kontakter ble oppdatert — resten finnes ikke lenger i denne operasjonen',
			'operation.deletedReadOnly' => 'Denne operasjonen er slettet. Gjenopprett den for å logge eller gjøre endringer.',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSOer',
			'operation.tabs.info' => 'INFO',
			'operation.tabs.spots' => 'SPOTTER',
			'operation.tabs.map' => 'KART',
			'operation.tabs.qsosPlain' => 'QSOer',
			'operation.tabs.clock' => 'Klokke',
			'operation.tabs.weather' => 'Vær',
			'operation.tabs.website' => 'Nettsted',
			'operation.tabs.remoteScreen' => 'Fjernskjerm',
			'operation.tabs.solar' => 'Solforhold',
			'operation.tabs.radio' => 'Radio',
			'operation.tabs.summaries' => 'Operasjonssammendrag',
			'operation.positions.nobodyYet' => 'Ingen andre operatørplasser deler denne operasjonen ennå.',
			'operation.positions.positionLabel' => ({required Object number}) => 'Plass: ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op: ${call}',
			'operation.positions.unnamedPosition' => 'En annen operatørplass',
			'operation.positions.thisDevice' => 'Vår operatørplass',
			'operation.positions.nameIn' => ' i ',
			'operation.positions.panelTitle' => 'Operatørplasser',
			'operation.positions.panelDescription' => 'Hva hver operatørplass som deler denne operasjonen, logger akkurat nå.',
			'operation.deleteOperation' => 'Slett operasjon',
			'operation.loggingControlsStale' => 'Aktivitetsfeltene kan være utdaterte — åpne operasjonen på nytt for å oppdatere dem',
			'operation.scoringQsos' => 'Beregner poeng for QSOer',
			'operation.vfoKeysNoFrequency' => 'Ingen frekvens å stille inn fra — skriv inn en, eller koble til en radio',
			'operation.spotKeysNoneUp' => 'Ingen flere spots oppover på båndet',
			'operation.spotKeysNoneDown' => 'Ingen flere spots nedover på båndet',
			'operation.spotKeysNoMultUp' => 'Ingen flere nye multiplikatorer oppover på båndet',
			'operation.spotKeysNoMultDown' => 'Ingen flere nye multiplikatorer nedover på båndet',
			'operation.spotKeysWrappedUp' => 'Fortsetter fra bunnen av båndet',
			'operation.spotKeysWrappedDown' => 'Fortsetter fra toppen av båndet',
			'operation.generalOperation' => 'Vanlig operasjon',
			'operation.lifecycle.paused' => 'På pause',
			'operation.lifecycle.pausedFor' => ({required Object time}) => 'På pause i ${time}',
			'operation.lifecycle.completed' => 'Operasjon fullført',
			'operation.lifecycle.start' => 'Marker starten',
			'operation.lifecycle.pause' => 'Pause',
			'operation.lifecycle.continueOperation' => 'Fortsett',
			'operation.lifecycle.restart' => 'Start på nytt',
			'operation.lifecycle.exports' => 'Eksport',
			'operation.lifecycle.end' => 'Avslutt operasjon',
			'operation.lifecycle.moveFailed' => 'Kunne ikke endre statusen til operasjonen',
			'operation.lifecycle.started' => 'Startet',
			'operation.lifecycle.restarted' => 'Startet på nytt',
			'operation.lifecycle.restartedAfter' => ({required Object name, required Object time}) => '${name} etter ${time}',
			'operation.lifecycle.finished' => 'Avsluttet',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object qsos, required Object time}) => '${name}, med ${qsos} på ${time}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => 'Siste eksport\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => 'Siste eksport\n${date}',
			'operation.lifecycle.justNow' => 'nettopp',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} minutt siden', other: '${count} minutter siden', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} time siden', other: '${count} timer siden', ), 
			'operation.titleFor' => ({required Object value}) => 'for ${value}',
			'operation.titleAt' => ({required Object value}) => 'ved ${value}',
			'operation.segmentNow' => ({required Object description}) => 'Nå ${description}',
			'operation.testOperationSuffix' => 'Test',
			'operation.menu.showRstFields' => 'Vis RST-felt',
			'operation.menu.showStateField' => 'Vis stat-felt',
			'operation.menu.showGridField' => 'Vis grid-felt',
			'operation.menu.showOptionalFields' => 'Vis valgfrie loggingsfelt',
			'operation.menu.includeOurExchange' => 'Inkluder vår utveksling i loggingsfeltene',
			'operation.menu.showDeletedQsos' => 'Vis slettede QSOer',
			'operation.menu.showDeletedOps' => 'Vis slettede operasjoner',
			'operation.menu.showQsoNumbers' => 'Vis QSO-numre',
			'operation.menu.lookupAllQsos' => 'Søk alle QSOer',
			'operation.menu.loggingSettingsTitle' => 'Loggingsinnstillinger',
			'operation.menu.actionsSection' => 'Handlinger',
			'operation.layout.title' => 'Legg til et panel',
			'operation.layout.availableSection' => 'Tilgjengelige paneler',
			'operation.layout.panelSettings' => ({required Object panel}) => 'Innstillinger for ${panel}',
			'operation.layout.panelSettingsAction' => 'Panelinnstillinger',
			'operation.layout.panelImportFile' => 'Importer fra fil…',
			'operation.layout.panelExportFile' => 'Eksporter til fil…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => 'Lagret i ${location}',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'Kunne ikke lagre filen: ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'Kunne ikke lese den filen: ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => '${panel} kunne ikke ta imot den filen',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => '${panel} kunne ikke utføre ${entry}',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => '${panel} kunne ikke lagre innstillingene sine',
			'operation.layout.viewName' => 'Operasjonsvisning',
			'operation.layout.viewOptions' => 'Alternativer for visningsoppsett',
			'operation.layout.viewTitleBuiltIn' => 'Denne visningen er innebygd i appen, og det er navnet også',
			'operation.layout.resetOptions' => 'Gjenopprett standarder',
			'operation.layout.removePane' => 'Fjern',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => 'Gjenopprette standardinnstillingene for ${panel}?',
			'operation.layout.resetPaneConfirmBody' => 'Tittelen, topplinjen og størrelsen går tilbake til standard. Resten av oppsettet blir som det er.',
			'operation.layout.resetViewConfirm' => 'Gjenopprette standardoppsettet for denne visningen?',
			'operation.layout.resetViewConfirmBody' => 'Panelene går tilbake til standardplasseringen, og alternativene for visningen og for hvert panel går tilbake til standard.',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => 'Oppsettinnstillinger for ${panel}',
			'operation.layout.paneTitle' => 'Tittel',
			'operation.layout.paneShowHeader' => 'Vis topplinje',
			'operation.layout.paneShowHeaderTabset' => 'Vises alltid mens dette panelet deler en gruppe — topplinjen er veien til de andre',
			'operation.layout.paneInherit' => 'Samme som appen',
			'operation.layout.searchHint' => 'Søk i paneler',
			'operation.layout.noPanelsMatch' => 'Ingen paneler samsvarer med søket.',
			'operation.layout.nothingToAdd' => 'Denne visningen har allerede alle mulige paneler',
			'operation.layout.addPanel' => ({required Object panel}) => 'Legg til ${panel}',
			'operation.layout.showPreview' => ({required Object panel}) => 'Forhåndsvis ${panel}',
			'operation.layout.missingExtension' => ({required Object name}) => 'Utvidelsen "${name}" mangler',
			'operation.layout.missingExtensionEnable' => 'Aktiver',
			'operation.layout.missingExtensionInstall' => 'Installer…',
			'operation.layout.missingExtensionWontRun' => 'Denne versjonen kan ikke kjøres. Oppdater den i Innstillinger › Utvidelser.',
			'operation.layout.missingExtensionUnavailable' => 'Ikke tilgjengelig i denne appen',
			'operation.layout.missingExtensionNotInCatalog' => 'Ikke i katalogen',
			'operation.layout.missingExtensionCatalogUnreachable' => 'Kunne ikke nå katalogen. Prøv igjen',
			'operation.layout.missingExtensionFailed' => 'Det gikk ikke. Prøv igjen',
			'operation.layout.previewUnavailable' => 'Forhåndsvisningsbildet for dette panelet kunne ikke vises.',
			'operation.layout.nestedPaneTitle' => 'Mer',
			'operation.layout.layouts.defaultName' => 'Standard',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'Oppsett ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'Oppsett: ${name}',
			'operation.layout.layouts.menuNew' => 'Nytt…',
			'operation.layout.layouts.menuExport' => 'Eksporter…',
			'operation.layout.layouts.menuImport' => 'Importer…',
			'operation.layout.layouts.menuTitle' => 'Oppsett',
			'operation.layout.layouts.newTitle' => 'Nytt oppsett',
			'operation.layout.layouts.editTitle' => 'Rediger oppsett',
			'operation.layout.layouts.edit' => 'Rediger',
			'operation.layout.layouts.duplicateCurrent' => 'Dupliser gjeldende oppsett',
			'operation.layout.layouts.startFromDefault' => 'Start fra standardoppsettet',
			'operation.layout.layouts.nameLabel' => 'Navn',
			'operation.layout.layouts.descriptionLabel' => 'Beskrivelse',
			'operation.layout.layouts.create' => 'Opprett',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => 'Lagre endringer i "${name}"?',
			'operation.layout.layouts.leaveEditBody' => 'Dette oppsettet har endringer du ikke har lagret.',
			'operation.layout.layouts.discard' => 'Forkast',
			'operation.layout.layouts.deleteTitle' => 'Slette dette oppsettet?',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => 'Er du sikker på at du vil slette oppsettet "${name}"?',
			'operation.layout.layouts.exportTitle' => 'Eksporter oppsett',
			'operation.layout.layouts.exportPick' => 'Paneler som skal eksporteres',
			'operation.layout.layouts.tabSet' => 'Fanegruppe',
			'operation.layout.layouts.exportAction' => 'Eksporter',
			'operation.layout.layouts.exported' => ({required Object location}) => 'Oppsett lagret i ${location}',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'Kunne ikke eksportere oppsettet: ${error}',
			'operation.layout.layouts.importTitle' => 'Importer oppsett',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => 'Laget for ${view}-visningen: paneler som bare den visningen har, er utelatt.',
			'operation.layout.layouts.viewHome' => 'Hjem',
			'operation.layout.layouts.viewOperation' => 'Operasjon',
			'operation.layout.layouts.viewLogs' => 'Logger',
			'operation.layout.layouts.viewChase' => 'Jakt',
			'operation.layout.layouts.importAsNew' => 'Som et nytt oppsett',
			'operation.layout.layouts.importReplace' => 'I stedet for dette oppsettet',
			'operation.layout.layouts.importAdd' => 'Lagt til i dette oppsettet',
			'operation.layout.layouts.importAddHint' => 'Panelene kommer i en ny kolonne til høyre.',
			'operation.layout.layouts.importPick' => 'Paneler som skal importeres',
			'operation.layout.layouts.importReplaceSettings' => 'Erstatt innstillingene for paneler som allerede er satt opp her',
			'operation.layout.layouts.importAction' => 'Importer',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} er ikke et oppsett denne appen kan lese: ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'teksten er ikke gyldig YAML (linje ${line})',
			'operation.layout.layouts.problemNotLayoutFile' => 'det er ikke en Ham2K-oppsettfil',
			'operation.layout.layouts.problemNewerVersion' => 'det ble skrevet av en nyere versjon av appen',
			'operation.layout.layouts.problemNoArrangement' => 'det inneholder ingen panelplassering',
			'operation.layout.layouts.problemMalformed' => 'deler av det følger ikke oppsettformatet',
			'operation.layout.layouts.problemTooLarge' => 'det er for stort',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'Kunne ikke åpne filen: ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'Kunne ikke importere oppsettet: ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'Kunne ikke kopiere oppsettet: ${error}',
			'operation.layout.layouts.importNothing' => 'Ingen paneler valgt, så ingenting ble importert.',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => 'Utelatt: ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => 'Beholdt ${panels}: oppsettet for små skjermer klarer seg ikke uten.',
			'operation.layout.layouts.notOffered' => 'Ikke tilgjengelig i denne visningen',
			'operation.layout.layouts.alreadyPlaced' => 'Allerede i dette oppsettet',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => 'Trenger ${name}',
			'operation.layout.layouts.listRecoveredTitle' => 'Oppsettnavnene kunne ikke leses',
			'operation.layout.layouts.listRecoveredBody' => 'Listen over oppsett for denne visningen kunne ikke leses. Alle oppsettene er her fortsatt, nummerert i stedet for navngitt.',
			'operation.layout.editLayout' => 'Rediger oppsett',
			'operation.layout.editingLayout' => 'Redigerer oppsett',
			'operation.layout.editingLayoutShort' => 'Redigerer',
			'operation.layout.revertLayout' => 'Forkast endringer i oppsettet',
			'operation.layout.done' => 'Ferdig',
			'operation.layout.layoutUnreadableTitle' => 'Oppsettet kunne ikke leses',
			'operation.layout.layoutUnreadableBody' => 'Det lagrede oppsettet ditt kunne ikke leses, så standardoppsettet vises i stedet. Originalen blir ikke overskrevet før du velger å beholde dette.',
			'operation.layout.layoutUnreadableAction' => 'Bruk dette oppsettet',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => '${panel} kunne ikke vises',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => '${panel} kunne ikke vises: det sendte flere enn ${max} tegn',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => '${panel} kunne ikke vises: grafikken har flere enn ${max} elementer',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => '${panel} kunne ikke vises: grafikken er nøstet mer enn ${max} nivåer dypt',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => '${panel} kunne ikke vises: grafikken er ikke frittstående',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => '${panel} kunne ikke vises: scenen har flere enn ${max} lag',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => '${panel} kunne ikke vises: scenen har flere enn ${max} kontroller',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => '${panel} kunne ikke vises: en del av scenen har flere enn ${max} oppføringer',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => '${panel} kunne ikke vises: en scenestreng er lengre enn ${max} tegn',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => '${panel} kunne ikke vises: oppsettet er nøstet mer enn ${max} nivåer dypt',
			'operation.layout.panelRenderRetry' => 'Prøv igjen',
			'operation.layout.panelActionFailed' => 'Panelhandlingen mislyktes. Prøv igjen.',
			'operation.layout.panels.loggingDescription' => 'Loggen og inntastingsfeltene',
			'operation.layout.panels.infoDescription' => 'Det vi vet om stasjonen vi kjører',
			'operation.layout.panels.infoTheme' => 'Tema',
			'operation.layout.panels.infoThemeApp' => 'Automatisk',
			'operation.layout.panels.infoThemeGray' => 'Grå',
			'operation.layout.panels.infoThemeMuted' => 'Dempet',
			'operation.layout.panels.infoThemeContrast' => 'Kontrast',
			'operation.layout.panels.infoThemeTeal' => 'Blågrønn',
			'operation.layout.panels.infoChecklistStyle' => 'Sjekklistestil',
			'operation.layout.panels.infoHighlightPending' => 'Fremhev ventende',
			'operation.layout.panels.infoHighlightWorked' => 'Fremhev kjørte',
			'operation.layout.panels.spotsDescription' => 'Spots fra clusterne og aktivitetsprogrammene',
			'operation.layout.panels.mapDescription' => 'Hvor kontaktene er',
			'operation.layout.panels.summariesDescription' => 'Operasjonens statistikk og poeng, i de seksjonene og den rekkefølgen du velger',
			'operation.layout.panels.summariesSections' => 'Seksjoner og rekkefølge',
			'operation.layout.panels.summariesDays' => 'Hver dag',
			'operation.layout.panels.summariesReset' => 'Nullstill listen',
			'operation.layout.panels.summariesAllHidden' => 'Alle seksjonene er skjult. Velg hvilke som skal vises, i innstillingene for dette panelet.',
			'operation.layout.panels.clockDescription' => 'En klokke, i hvilken som helst tidssone',
			'operation.layout.panels.clockFace' => 'Urskive',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'Analog',
			'operation.layout.panels.clockZone' => 'Tidssone',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'Denne enheten',
			'operation.layout.panels.clockShowSeconds' => 'Vis sekunder',
			'operation.layout.panels.weatherDescription' => 'Været nå og de neste åtte timene, der du opererer',
			'operation.layout.panels.weatherUseOperationLocation' => 'Bruk operasjonens plassering',
			'operation.layout.panels.weatherLocation' => 'Plassering',
			'operation.layout.panels.weatherLocationDescription' => 'Et grid (FN31pr) eller lat,lon. Ignoreres mens \'Bruk operasjonens plassering\' er avkrysset.',
			'operation.layout.panels.weatherNoLocation' => 'Ingen plassering satt. Gi dette panelet en plassering i innstillingene, eller plasser det i en operasjon som har en.',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => 'Kunne ikke lese plasseringen ${location}. Bruk et grid som FN31pr, eller 42.36,-71.06.',
			'operation.layout.panels.weatherUnreachable' => 'Kunne ikke nå Open-Meteo — ikke noe nettverk? Prøver igjen snart.',
			'operation.layout.panels.weatherUnreadable' => 'Open-Meteo svarte, men ikke med noe som kunne leses. Prøver igjen snart.',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => 'vindkast ${speed}',
			'operation.layout.panels.panelAgeNow' => 'nettopp',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} min siden', other: '${count} min siden', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} t siden', other: '${count} t siden', ), 
			'operation.layout.panels.weatherConditions.unknown' => 'Ukjent',
			'operation.layout.panels.weatherConditions.sunny' => 'Sol',
			'operation.layout.panels.weatherConditions.clear' => 'Klart',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'Stort sett sol',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'Stort sett klart',
			'operation.layout.panels.weatherConditions.partlyCloudy' => 'Delvis skyet',
			'operation.layout.panels.weatherConditions.cloudy' => 'Skyet',
			'operation.layout.panels.weatherConditions.foggy' => 'Tåke',
			'operation.layout.panels.weatherConditions.rimeFog' => 'Rimtåke',
			'operation.layout.panels.weatherConditions.lightDrizzle' => 'Lett yr',
			'operation.layout.panels.weatherConditions.drizzle' => 'Yr',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => 'Kraftig yr',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => 'Lett underkjølt yr',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => 'Underkjølt yr',
			'operation.layout.panels.weatherConditions.lightRain' => 'Lett regn',
			'operation.layout.panels.weatherConditions.rain' => 'Regn',
			'operation.layout.panels.weatherConditions.heavyRain' => 'Kraftig regn',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => 'Lett underkjølt regn',
			'operation.layout.panels.weatherConditions.freezingRain' => 'Underkjølt regn',
			'operation.layout.panels.weatherConditions.lightSnow' => 'Lett snø',
			'operation.layout.panels.weatherConditions.snow' => 'Snø',
			'operation.layout.panels.weatherConditions.heavySnow' => 'Kraftig snø',
			'operation.layout.panels.weatherConditions.snowGrains' => 'Kornsnø',
			'operation.layout.panels.weatherConditions.lightShowers' => 'Lette byger',
			'operation.layout.panels.weatherConditions.showers' => 'Byger',
			'operation.layout.panels.weatherConditions.heavyShowers' => 'Kraftige byger',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => 'Lette snøbyger',
			'operation.layout.panels.weatherConditions.snowShowers' => 'Snøbyger',
			'operation.layout.panels.weatherConditions.thunderstorm' => 'Tordenvær',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'Lett tordenvær med hagl',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'Tordenvær med hagl',
			'operation.layout.panels.websiteDescription' => 'En nettside du velger selv, i et panel',
			'operation.layout.panels.websiteUrl' => 'Adresse',
			'operation.layout.panels.websiteRefresh' => 'Oppdatering',
			'operation.layout.panels.websiteRefreshNever' => 'Aldri',
			'operation.layout.panels.websiteRefresh1' => 'Hvert minutt',
			'operation.layout.panels.websiteRefresh5' => 'Hvert 5. minutt',
			'operation.layout.panels.websiteRefresh15' => 'Hvert 15. minutt',
			'operation.layout.panels.websiteTitle' => 'Panelnavn',
			'operation.layout.panels.websiteRefreshNow' => 'Oppdater nå',
			'operation.layout.panels.websiteNoUrl' => 'Ingen adresse ennå. Åpne innstillingene for dette panelet for å velge en side.',
			'operation.layout.panels.websiteBadUrl' => 'Det ser ikke ut som en nettadresse. Den må begynne med https://',
			'operation.layout.panels.websiteNotHttps' => 'Bare adresser med https:// kan vises her.',
			'operation.layout.panels.websiteUnsupported' => 'Nettsider kan ikke vises i et panel på dette systemet.',
			'operation.layout.panels.websiteOpenExternally' => 'Åpne i nettleser',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'Kunne ikke laste siden: ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => 'Tilbake til ${site}',
			'operation.layout.panels.remoteScreenDescription' => 'En skjerm, en app eller et vindu som deles av en annen av enhetene dine.',
			'operation.layout.panels.remoteScreenTarget' => 'Skjerm',
			'operation.layout.panels.remoteScreenChoose' => 'Velg en skjerm…',
			'operation.layout.panels.remoteScreenPickerTitle' => 'Delte skjermer',
			'operation.layout.panels.remoteScreenPickerEmpty' => 'Ingen av enhetene dine deler en skjerm. Slå på Del skjermer og vinduer under Innstillinger → Andre enheter, på enheten du vil se.',
			'operation.layout.panels.remoteScreenUnset' => 'Ingen skjerm valgt. Åpne innstillingene for dette panelet for å velge en som de andre enhetene dine deler.',
			'operation.layout.panels.remoteScreenConnecting' => 'Kobler til…',
			'operation.layout.panels.remoteScreenPeerAway' => 'Den enheten er ikke tilkoblet akkurat nå.',
			'operation.layout.panels.remoteScreenNotOffered' => 'Den enheten sluttet å dele denne skjermen.',
			'operation.layout.panels.remoteScreenNoListener' => 'Den enheten kan ikke ta imot tilkoblinger — sjekk brannmuren på den.',
			'operation.layout.panels.remoteScreenNoLan' => 'Skjermer deles bare over det lokale nettverket, ikke over Bluetooth.',
			'operation.layout.panels.remoteScreenRefused' => 'Den enheten ville ikke dele denne skjermen.',
			'operation.layout.panels.remoteScreenAdjust' => 'Juster visning',
			'operation.layout.panels.remoteScreenDetail' => 'Detaljnivå',
			'operation.layout.panels.remoteScreenDetailStandard' => 'Standard',
			'operation.layout.panels.remoteScreenDetailHigh' => 'Høyt',
			'operation.layout.panels.remoteScreenDetailMaximum' => 'Maksimalt',
			'operation.layout.panels.remoteScreenAdjustDone' => 'OK',
			'operation.layout.panels.remoteScreenZoomIn' => 'Zoom inn',
			'operation.layout.panels.remoteScreenZoomOut' => 'Zoom ut',
			'operation.layout.panels.remoteScreenStopped' => 'Den skjermen eller det vinduet vises ikke lenger.',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'Den enheten kunne ikke ta opp den skjermen — den trenger kanskje tillatelse til skjermopptak.',
			'operation.layout.panels.remoteScreenNoAnswer' => 'Den enheten svarte ikke. Kanskje skjermdeling ikke er slått på der.',
			'operation.layout.panels.remoteScreenNoMedia' => 'Kunne ikke åpne en tilkobling for bildet. Sjekk brannmuren på denne enheten.',
			'operation.layout.panels.remoteScreenWrongAddress' => 'Den enheten avviste tilkoblingen for bildet fordi den kom fra en annen nettverksadresse. Hvis denne enheten er på mer enn ett nettverk, bruk bare ett.',
			'operation.layout.panels.solarDescription' => 'Sol- og geomagnetiske forhold, med utbredelse bånd for bånd',
			'operation.layout.panels.solarUnreachable' => 'Kunne ikke nå hamqsl.com — ikke noe nettverk? Prøver igjen snart.',
			'operation.layout.panels.solarUnreadable' => 'hamqsl.com svarte, men ikke med en måling vi kunne bruke. Prøver igjen snart.',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => 'Dag',
			'operation.layout.panels.solarBandNight' => 'Natt',
			'operation.layout.panels.solarBandGood' => 'Gode',
			'operation.layout.panels.solarBandFair' => 'Middels',
			'operation.layout.panels.solarBandPoor' => 'Dårlige',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => 'Kilder: ${primary}, ${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => 'Tilkoblingen sliter — hopper over bilder.',
			'operation.layout.panels.remoteScreenStalled' => 'Bildene kommer ikke lenger fram — denne tilkoblingen kan være for treg.',
			'operation.layout.panels.radioDescription' => 'Frontpanelet til en radio — frekvens, modus og effekt, med CAT-styring',
			'operation.layout.panels.radioStyle' => 'Stil',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'Moderne',
			'operation.layout.panels.radioRadio' => 'Radio',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A — ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A — ingen radio angitt',
			'operation.layout.panels.radioNoRadio' => 'Ingen radio å vise. Velg en i innstillingene for dette panelet, eller legg til en under Stasjonsoppsett.',
			'operation.layout.panels.radioNotConfigured' => 'Denne radioen er ikke konfigurert ennå. Velg port eller adresse under Stasjonsoppsett.',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => 'Radio ikke tilkoblet',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'Koble til denne radioen',
			'operation.layout.panels.radioDisconnect' => 'Koble fra denne radioen',
			'operation.layout.panels.radioStopConnecting' => 'Avbryt tilkoblingen til denne radioen',
			'operation.layout.panels.radioStale' => 'INGEN DATA',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'SWR',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'høy SWR',
			'operation.layout.panels.rotatorNoRotator' => 'Ingen rotor å vise. Velg en i innstillingene for dette panelet, eller legg til en under Stasjonsoppsett.',
			'operation.layout.panels.rotatorNoLocation' => 'Ingen plassering å sentrere kartet på. Angi en i innstillingene for dette panelet.',
			'operation.layout.panels.rotatorDisconnected' => 'frakoblet',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => 'svarer ikke',
			'operation.layout.panels.rotatorResetView' => 'Vis hele kartet igjen',
			'operation.layout.panels.mapResetView' => 'Tilbake til panelets egen visning',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '${degrees}° el',
			'operation.layout.panels.rotatorNorth' => 'N',
			'operation.layout.panels.rotatorEast' => 'Ø',
			'operation.layout.panels.rotatorSouth' => 'S',
			'operation.layout.panels.rotatorWest' => 'V',
			'operation.layout.htmlPanelUnsupported' => 'Dette panelet trenger en nettvisning, som denne plattformen ikke har',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'Dette panelet trenger en sandkasse som nettversjonen ikke kan tilby',
			'operation.export.title' => 'Operasjonseksport',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Operasjonseksport: ${n} QSO', other: 'Operasjonseksport: ${n} QSOer', ), 
			'operation.export.logTitle' => 'Loggeksport',
			'operation.export.chaseTitle' => 'Jakteksport',
			'operation.export.filesTitle' => 'Fileksport',
			'operation.export.cloudSync' => 'Ham2K-skysynkronisering',
			'operation.export.syncNow' => 'Synkroniser nå',
			'operation.export.syncOff' => 'Synkronisering er av',
			'operation.export.syncFailed' => ({required Object error}) => 'Synkronisering mislyktes: ${error}',
			'operation.export.syncNotRun' => 'Synkroniseringen ble ikke kjørt. Sjekk Ham2K-skysynkronisering i Innstillinger.',
			'operation.export.syncedOperation' => 'Operasjonen er synkronisert',
			'operation.export.unsyncedOperation' => 'Operasjonen har usynkroniserte endringer',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO i denne operasjonen', other: '${n} QSOer i denne operasjonen', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO skal eksporteres', other: '${n} QSOer skal eksporteres', ), 
			'operation.export.progressTitle' => 'Eksporterer',
			'operation.export.progressCount' => ({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${done} av ${n} QSO', other: '${done} av ${n} QSOer', ), 
			'operation.export.qsosSynced' => ({required Object total}) => 'Alle ${total} QSOene er synkronisert',
			'operation.export.qsosPending' => ({required Object pending, required Object total}) => '${pending} av ${total} QSOer venter på synkronisering',
			'operation.export.eventsSynced' => ({required Object total}) => '${total} hendelsesmarkører synkronisert',
			'operation.export.eventsPending' => ({required Object pending, required Object total}) => '${pending} av ${total} hendelsesmarkører venter',
			'operation.export.loading' => 'Laster eksportalternativer…',
			'operation.export.noOptions' => 'Ingen eksportformater tilgjengelige (holder utvidelsene fortsatt på å starte?)',
			'operation.export.nothingLogged' => 'Ingenting å eksportere ennå — denne operasjonen har ingen QSOer.',
			'operation.export.share' => 'Del',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Lagre ${n} fil', other: 'Lagre ${n} filer', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Del ${n} fil', other: 'Del ${n} filer', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Eksporter ${n} fil', other: 'Eksporter ${n} filer', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Last ned ${n} fil', other: 'Last ned ${n} filer', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Lagre ${n} samlet fil', other: 'Lagre ${n} samlede filer', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Lagre ${n} fil', other: 'Lagre alle ${n} filene', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Del ${n} samlet fil', other: 'Del ${n} samlede filer', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Del ${n} fil', other: 'Del alle ${n} filene', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Eksporter ${n} samlet fil', other: 'Eksporter ${n} samlede filer', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Eksporter ${n} fil', other: 'Eksporter alle ${n} filene', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Last ned ${n} samlet fil', other: 'Last ned ${n} samlede filer', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Last ned ${n} fil', other: 'Last ned alle ${n} filene', ), 
			'operation.export.saveOne' => ({required Object name}) => 'Lagre ${name}',
			'operation.export.shareOne' => ({required Object name}) => 'Del ${name}',
			'operation.export.exportOne' => ({required Object name}) => 'Eksporter ${name}',
			'operation.export.downloadOne' => ({required Object name}) => 'Last ned ${name}',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Legg ${n} fil i Stash', other: 'Legg ${n} filer i Stash', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Legg ${n} samlet fil i Stash', other: 'Legg ${n} samlede filer i Stash', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Legg ${n} fil i Stash', other: 'Legg alle ${n} filene i Stash', ), 
			'operation.export.settingsButton' => 'Eksportinnstillinger',
			'operation.export.settingsTitle' => 'Eksportinnstillinger',
			'operation.export.compactFileNames.title' => 'Bruk kompakte filnavn',
			'operation.export.compactFileNames.descriptionOn' => 'Korte navn laget for opplastingsverktøy, som N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => 'Lesbare navn, som 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => 'Inkluder privat info',
			'operation.export.includePrivateData.descriptionOn' => 'Navn, adresser, e-postadresser, grids og notater tas med',
			'operation.export.includePrivateData.descriptionOff' => 'Navn, adresser, e-postadresser, grids og notater utelates',
			'operation.export.includePrivateData.note' => 'Full ADIF-eksport tar alltid med alt',
			'operation.export.resultTitle' => 'Eksport fullført',
			'operation.export.resultFailedTitle' => 'Eksport mislyktes',
			'operation.export.resultPartialTitle' => 'Eksport ufullstendig',
			'operation.export.replaceTitle' => 'Erstatte eksisterende filer?',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${names} finnes allerede i denne mappen. Erstatte den?', other: '${count} av disse filene finnes allerede i denne mappen: ${names}. Erstatte dem?', ), 
			'operation.export.replaceConfirm' => 'Erstatt',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Denne filen kunne ikke opprettes:', other: 'Disse filene kunne ikke opprettes:', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} fil eksportert til ${path}', other: '${n} filer eksportert til ${path}', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} fil eksportert: ${path}', other: '${n} filer eksportert: ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} fil delt', other: '${n} filer delt', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} fil lastet ned', other: '${n} filer lastet ned', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'Eksport mislyktes: ${error}',
			'operation.export.stash.needsEmailTitle' => 'Legg til en e-postadresse først',
			'operation.export.stash.needsEmailBody' => 'Ham2K File Stash sender filene dine til e-postadressen på LoFi-kontoen din, og du logger inn med den på stash.ham2k.net. Kontoen din har ikke en bekreftet adresse ennå — legg den til i Innstillinger › Skysynkronisering.',
			'operation.export.stash.openSyncSettings' => 'Åpne Skysynkronisering',
			'operation.export.stash.replaceTitle' => 'Nylig stash blir erstattet',
			'operation.export.stash.replaceBody' => ({required Object name}) => 'Du sendte “${name}” for mindre enn 6 timer siden, og den er ikke lastet ned ennå. Gratiskontoer beholder én stash om gangen, så hvis du sender nå, blir den erstattet.',
			'operation.export.stash.replaceConfirm' => 'Send likevel',
			'operation.export.stash.failedTitle' => 'Kunne ikke sende til Ham2K File Stash',
			'operation.export.stash.sentTitle' => 'Sendt til Ham2K File Stash',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Du kan hente denne filen ved å gå til **[stash.ham2k.net](https://stash.ham2k.net)** i hvilken som helst nettleser.', other: 'Du kan hente disse filene ved å gå til **[stash.ham2k.net](https://stash.ham2k.net)** i hvilken som helst nettleser.', ), 
			'operation.export.stash.mayHaveArrived' => 'Ikke noe svar fra Stash — filen kan ha kommet fram likevel. Sjekk stash.ham2k.net før du sender på nytt',
			'operation.export.stash.notSent' => 'ikke sendt',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Denne filen kom ikke fram:', other: 'Disse ${n} filene kom ikke fram:', ), 
			'operation.export.stash.emailOffer' => 'Eller for enkelhets skyld kan vi sende deg en e-post med en direkte lenke.',
			'operation.export.stash.emailMe' => 'Send meg en lenke på e-post',
			'operation.export.stash.emailSent' => 'Vi har sendt deg en nedlastingslenke på e-post.',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'Kunne ikke sende e-posten: ${error}',
			'operation.export.stash.freeTier' => 'Gratiskontoer kan bare beholde én stash om gangen. Abonnenter kan beholde så mange de vil.',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} fil sendt til Ham2K File Stash (stash.ham2k.net)', other: '${n} filer sendt til Ham2K File Stash (stash.ham2k.net)', ), 
			'operation.export.push.title' => 'Synkroniser og send til tjenester',
			'operation.export.push.pushOnlyTitle' => 'Send til tjenester',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO å sende', other: '${n} QSOer å sende', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} å fjerne', other: '${n} å fjerne', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO å sende til ${destination}', other: '${n} QSOer å sende til ${destination}', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO sendt', other: 'Alle ${n} QSOene sendt', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO sendt til ${destination}', other: 'Alle ${n} QSOene sendt til ${destination}', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO sendt', other: '${n} QSOer sendt', ), 
			'operation.export.push.nothingToSend' => 'Ingenting å sende',
			'operation.export.push.done' => 'Ferdig',
			'operation.export.push.pending' => ({required Object count}) => '${count} venter',
			'operation.export.push.completed' => ({required Object count}) => '${count} fullført',
			'operation.export.push.button' => 'Send',
			'operation.export.push.buttonFor' => ({required Object name}) => 'Send: ${name}',
			'operation.export.push.progress' => ({required Object done, required Object total}) => 'Sender ${done} av ${total}…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} mislyktes: ${error}', other: '${n} mislyktes, den første: ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => 'Sending mislyktes: ${error}',
			'operation.export.push.timedOut' => 'Tjenesten brukte for lang tid på å svare, så sendingen stoppet. Send på nytt for å fullføre.',
			'operation.export.push.loadFailed' => ({required Object error}) => 'Kunne ikke sjekke tjenestene: ${error}',
			'operation.export.push.checkFailed' => 'Kunne ikke sjekke',
			'operation.export.push.review' => 'Gå gjennom',
			'operation.export.push.reviewFor' => ({required Object name}) => 'Gå gjennom QSOene som ${name} ikke tok imot',
			'operation.export.push.reviewNotKept' => 'Av uventede årsaker kunne ikke listen over feil og andre problemer klargjøres for gjennomgang. Send på nytt for å prøve en gang til.',
			'operation.spots.empty' => 'Ingen spots samsvarer med filtrene dine',
			'operation.spots.disabledNoLocal' => 'Spots deaktivert for denne operasjonen, ingen manuelle oppføringer',
			'operation.spots.disabledLocalOff' => 'Spots deaktivert for denne operasjonen, aktiver Lokale spots i Innstillinger › Spotting',
			'operation.spots.error' => ({required Object error}) => 'Kunne ikke laste spots: ${error}',
			'operation.spots.unknownBand' => 'Annet',
			'operation.spots.auto' => 'Automatisk',
			'operation.spots.autoValue' => ({required Object value}) => 'Automatisk (for øyeblikket ${value})',
			'operation.spots.valueAuto' => ({required Object value}) => '${value} (auto)',
			'operation.spots.any' => 'Alle',
			'operation.spots.allBands' => 'Alle bånd',
			'operation.spots.allModes' => 'Alle moduser',
			'operation.spots.phoneAndCw' => 'Telefoni og CW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} spot', other: '${count} spots', ), 
			'operation.spots.spotsCountFiltered' => ({required Object count, required Object total}) => 'Viser ${count} av ${total} spots',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Oppdater for å se ${count} oppdatering', other: 'Oppdater for å se ${count} oppdateringer', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} minutter',
			'operation.spots.callsOfNote' => 'Kjente kallesignaler',
			'operation.spots.yourSpots' => 'Dine spots',
			'operation.spots.picks' => 'Assistentenes valg',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} spot skjult av ${names}', other: '${count} spots skjult av ${names}', ), 
			'operation.spots.showHidden' => 'Vis',
			'operation.spots.hideHidden' => 'Skjul',
			'operation.spots.allSpots' => 'Alle spots',
			'operation.spots.continents.af' => 'Afrika',
			'operation.spots.continents.as' => 'Asia',
			'operation.spots.continents.eu' => 'Europa',
			'operation.spots.continents.na' => 'Nord-Amerika',
			'operation.spots.continents.oc' => 'Oseania',
			'operation.spots.continents.sa' => 'Sør-Amerika',
			'operation.spots.continents.an' => 'Antarktis',
			'operation.spots.filters.title' => 'Filtrer spots',
			'operation.spots.filters.band' => 'Bånd',
			'operation.spots.filters.mode' => 'Modus',
			'operation.spots.filters.age' => 'Alder',
			'operation.spots.filters.sources' => 'Kilder',
			'operation.spots.filters.continent' => 'Kontinent',
			'operation.spots.filters.sorting' => 'Sortering',
			'operation.spots.filters.sortByTime' => 'Etter spot-tid',
			'operation.spots.filters.sortByFrequency' => 'Etter frekvens',
			'operation.spots.filters.sortByWanted' => 'Mest ettertraktet',
			'operation.spots.filters.groupByBand' => 'Grupper etter bånd',
			'operation.spots.filters.groupCallsWithNotes' => 'Grupper kallesignaler med notater',
			'operation.spots.filters.alertingOnly' => 'Bare spots med varsler',
			'operation.spots.filters.sourceNoReply' => 'Ikke noe svar',
			'operation.spots.filters.sourceError' => 'Feil',
			'operation.spots.filters.sourceLocal' => 'Lagt inn her',
			'operation.spots.unavailableTitle' => 'Spots utilgjengelige',
			'operation.spots.unavailableText' => ({required Object sources}) => '${sources} svarte ikke.',
			'operation.spots.failedTitle' => 'Feil fra spot-kilde',
			'operation.spots.failedText' => ({required Object sources}) => '${sources} returnerte en feil.',
			'operation.spots.slideLogIt' => 'Logg den',
			'operation.spots.slideIgnore' => 'Ignorer',
			'operation.spots.slideRestore' => 'Gjenopprett',
			'operation.spots.logConflict.title' => 'Loggingspanelet er opptatt',
			'operation.spots.logConflict.editingBody' => 'Du redigerer en logget kontakt. Logge denne spoten i stedet, eller gå tilbake og fullføre redigeringen?',
			'operation.spots.logConflict.composingBody' => 'Du har begynt å legge inn en kontakt. Logge denne spoten i stedet, eller gå tilbake og fullføre det du skrev?',
			'operation.spots.logConflict.goBack' => 'Gå tilbake',
			'operation.spots.logConflict.clearAndLog' => 'Tøm og logg spoten',
			'operation.import.integrationsTitle' => 'Integrasjoner',
			'operation.import.integrationSettingsButton' => ({required Object title}) => 'Innstillinger for ${title}',
			'operation.import.manageIntegrationExtensions' => 'Administrer integrasjonsutvidelsene dine…',
			'operation.import.importAdifAction' => 'Importer QSOer fra ADIF',
			'operation.import.protocolStatusReceiving' => 'Mottar data',
			'operation.import.protocolStatusNoData' => 'Ingen data mottatt nylig',
			'operation.import.protocolBindError' => ({required Object error}) => 'Kunne ikke begynne å lytte: ${error}',
			'operation.import.protocolPortShared' => 'Porten brukes av en annen app',
			'operation.import.captureFailed' => ({required Object error}) => 'Innkommende QSOer kunne ikke lagres og forsøkes på nytt: ${error}',
			'operation.import.listenFor' => ({required Object program}) => 'Lytt etter ${program}',
			'operation.import.listenerOffer' => ({required Object program}) => 'Installer utvidelsen for å fange opp QSOene som ${program} logger',
			'operation.import.heardSectionTitle' => 'Lytter etter QSOer',
			'operation.import.senderThisComputer' => 'Denne datamaskinen',
			'operation.import.senderNetwork' => 'Nettverket',
			'operation.import.senderNothingHeard' => 'Ingenting ennå',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name} (${address})',
			'operation.import.thisDeviceNoAddress' => '(denne datamaskinen er ikke på noe nettverk)',
			'operation.import.senderApps' => ({required Object apps, required Object address}) => '${apps} på ${address}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => '${apps} på denne datamaskinen',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => '${apps} på nettverket',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} QSO lagt til', other: '${count} QSOer lagt til', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} QSO venter', other: '${count} QSOer venter', ), 
			'operation.import.senderAddToOperation' => 'Legg til i operasjonen',
			'operation.import.senderAddToChasing' => 'Legg til i Jakt',
			'operation.import.senderStopAdding' => 'Slutt å legge til',
			'operation.import.stationMismatch' => ({required Object call}) => 'Logget som ${call}, ikke stasjonen til denne operasjonen',
			'operation.import.stationMismatchChasing' => ({required Object call}) => 'Logget som ${call}, ikke jaktstasjonen',
			'operation.import.discardAction' => 'Forkast',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} ny QSO fra ${programs}', other: '${count} nye QSOer fra ${programs}', ), 
			'operation.import.gapDialogTitle' => 'Ta med tidligere QSOer?',
			'operation.import.gapDialogBody' => ({required Object count}) => '${count} QSOer til ble fanget opp tidligere, før et opphold i dataene. Ta med dem også?',
			'operation.import.gapDialogRecentOnly' => 'Bare de nyeste',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => 'Ta med alle ${count}',
			'map.outlineIssue.link' => 'Feil?',
			'map.outlineIssue.title' => 'Rapporter en feil i et omriss',
			'map.outlineIssue.reference' => 'Hvilket omriss',
			'map.outlineIssue.severity' => 'Hvor ille er det?',
			'map.outlineIssue.minor' => 'Liten detalj',
			'map.outlineIssue.major' => 'Stor feil',
			'map.outlineIssue.explanation' => 'Hva er galt med det?',
			'map.outlineIssue.explanationHint' => 'Hva som er feil i omrisset, og hvor',
			'map.outlineIssue.send' => 'Send',
			'map.outlineIssue.sending' => 'Sender rapporten din — takk',
			'map.outlineIssue.copy' => 'Kopier rapport',
			'map.outlineIssue.notSent' => 'Kunne ikke sende rapporten',
			'map.outlineIssue.copied' => 'Rapport kopiert',
			'map.outlineIssue.notCopied' => 'Kunne ikke kopiere rapporten',
			'map.outlinesDisclaimer' => 'Omrissene er bare veiledende. Gjør egne undersøkelser!',
			'map.outlinesCredit' => ({required Object sources}) => 'Omriss: ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => 'Grenser: ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => 'Fasiliteter: ${sources}',
			'map.fullCredits' => 'Fullstendige datakilder',
			'map.fewerCredits' => 'Færre kilder',
			'map.emptyState' => 'Ingen QSO-plasseringer ennå.\nQSOer med grid, delstat eller land vises her.',
			'map.unavailable' => 'Kartet er ikke tilgjengelig akkurat nå.',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH: ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => 'Flatt',
			'map.globe' => 'Globus',
			'map.zoomIn' => 'Zoom inn',
			'map.zoomOut' => 'Zoom ut',
			'map.resetNorth' => 'Nullstill til nord opp',
			'map.postcard.button' => 'Operasjonspostkort',
			'map.postcard.title' => ({required Object title}) => 'Postkort for ${title}',
			'map.postcard.portrait' => 'Stående',
			'map.postcard.landscape' => 'Liggende',
			'map.postcard.square' => 'Kvadratisk',
			'map.postcard.save' => 'Lagre…',
			'map.postcard.download' => 'Last ned',
			'map.postcard.share' => 'Del',
			'map.postcard.copy' => 'Kopier',
			'map.postcard.copied' => 'Kopiert til utklippstavlen',
			'map.postcard.saved' => ({required Object path}) => 'Lagret i ${path}',
			'map.postcard.downloaded' => ({required Object name}) => 'Lastet ned ${name}',
			'map.postcard.savedMany' => ({required Object count, required Object path}) => 'Lagret ${count} bilder i ${path}',
			'map.postcard.savedFiles' => ({required Object names}) => 'Lagret ${names}',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error} — ${names} var allerede lagret',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${error} — den første siden var allerede lagret', other: '${error} — de første ${count} sidene var allerede lagret', ), 
			'map.postcard.saveToPhotos' => 'Lagre i Bilder',
			'map.postcard.saveToGallery' => 'Lagre i Galleri',
			'map.postcard.saveToFiles' => 'Lagre i Filer…',
			'map.postcard.savedToPhotos' => 'Lagret i Bilder',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => 'Lagret ${count} bilder i Bilder',
			'map.postcard.savedToGallery' => 'Lagret i galleriet',
			'map.postcard.savedManyToGallery' => ({required Object count}) => 'Lagret ${count} bilder i galleriet',
			'map.postcard.photosDenied' => 'Tilgang til Bilder er slått av for denne appen — tillat Legg kun til bilder i Innstillinger',
			'map.postcard.photosRestricted' => 'Å legge til i Bilder er begrenset på denne enheten, av Skjermtid eller en enhetsprofil',
			'map.postcard.downloadedMany' => ({required Object count}) => 'Laster ned ${count} bilder — tillat dem hvis nettleseren spør',
			'map.postcard.mapLeftOut' => 'Kartet ble ikke lastet, så det ble utelatt',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome} — kartet ble ikke lastet, så det ble utelatt',
			'map.postcard.continued' => ({required Object title}) => '${title} (fortsettelse)',
			'map.postcard.previousPage' => 'Forrige side',
			'map.postcard.nextPage' => 'Neste side',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => 'Side ${page} av ${count}',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} Q', other: '${count} Q', ), 
			'map.postcard.options' => 'Postkortalternativer',
			'map.postcard.bandLegend' => 'Vis båndforklaring',
			'map.postcard.grayline' => 'Vis grålinjen',
			'map.postcard.sectionsAndOrder' => 'Sammendragsseksjoner og rekkefølge',
			'map.postcard.sectionDays' => 'Hver dag',
			'map.postcard.reset' => 'Nullstill',
			'map.postcard.failed' => ({required Object error}) => 'Kunne ikke lage postkortet: ${error}',
			'map.postcard.mapNotReady' => 'Kartet ble ikke ferdig lastet. Sjekk tilkoblingen og prøv igjen.',
			'map.postcard.saveFailed' => ({required Object error}) => 'Kunne ikke lagre postkortet: ${error}',
			'map.postcard.copyFailed' => 'Utklippstavlen tok ikke imot bildet. Prøv igjen.',
			'map.postcard.shareFailed' => 'Kunne ikke dele postkortet. Prøv igjen.',
			'map.postcard.fileName' => 'postkort',
			'mapsView.title' => 'Kart',
			'mapsView.searchHint' => 'Søk etter parker, topper og mer',
			'mapsView.activities' => 'Aktiviteter',
			'mapsView.layers' => 'Lag',
			'mapsView.baseMap' => 'Grunnkart',
			'mapsView.satellite' => 'Satellitt (Esri)',
			'mapsView.facilities' => 'Parkfasiliteter',
			'mapsView.boundaries' => 'Grenser',
			'mapsView.currentLocation' => 'Nåværende plassering',
			'mapsView.noMatches' => ({required Object text}) => 'Ingen treff på “${text}”',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} referanse ved ${where}', other: '${count} referanser ved ${where}', ), 
			'mapsView.startOperation' => 'Start en operasjon med disse referansene',
			'activitiesView.title' => 'Aktiviteter',
			'activitiesView.activitiesCountZero' => 'Ingen aktiviteter valgt',
			'activitiesView.activitiesCountOne' => '1 aktivitet',
			'activitiesView.activitiesCountOther' => ({required Object count}) => '${count} aktiviteter',
			'activitiesView.empty' => 'Ingen aktiviteter ennå — bruk Forslag og søk nedenfor for å legge til en',
			'activitiesView.removeActivity' => 'Fjern',
			'activitiesView.openReferenceLink' => ({required Object name}) => 'Åpne ${name}',
			'activitiesView.editActivity' => 'Rediger aktivitet',
			'activitiesView.chooseLocation' => 'Velg hvilken av plasseringene dens du er i',
			'activitiesView.changeLocation' => ({required Object location}) => 'I ${location}. Endre plassering',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${location} (av ${count} plassering)', other: '${location} (av ${count} plasseringer)', ), 
			'activitiesView.manageExtensions' => 'Administrer utvidelser',
			'activitiesView.manage' => 'Administrer',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'Aktivitetstyper: ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'Aktivitetstyper: ${first} og ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'Aktivitetstyper: ${first}, ${second} og ${more} flere',
			'activitiesView.reference' => 'Referanse',
			'activitiesView.invalidReference' => 'Ugyldig',
			'activitiesView.duplicateReference' => 'Allerede lagt til',
			'activitiesView.gpsOrReference.title' => 'Hvilken plassering skal vi bruke?',
			'activitiesView.gpsOrReference.body' => ({required Object distance, required Object ref}) => 'GPS-plasseringen din er ${distance} fra ${ref}',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object distance, required Object other}) => '${ref} er ${distance} fra ${other}',
			'activitiesView.gpsOrReference.gps' => 'GPS-plassering',
			'activitiesView.gpsOrReference.currentGps' => 'Nåværende GPS-plassering',
			'activitiesView.gpsOrReference.liveGps' => 'Live GPS-plassering',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => '${grid} nå — oppdateres hvert 5. minutt',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'Live GPS-plassering kunne ikke endres',
			'activitiesView.searchHint' => 'Søk etter navn, referanse eller noe annet…',
			'activitiesView.noSuggestions' => 'Ingen treff',
			'activitiesView.noSuggestionsHint' => 'Søk etter referansenavn eller -nummer ovenfor',
			'activitiesView.noSuggestionsExample' => '(for eksempel \'trail\' eller \'4556\')',
			'activitiesView.allOptions' => 'Aktivitetstyper',
			'activitiesView.determiningLocation' => 'Finner nåværende plassering…\nVenter på GPS-posisjon for å finne referanser i nærheten',
			'activitiesView.locationUnavailableTitle' => 'Plasseringsdata ikke tilgjengelig',
			'activitiesView.locationDeniedTitle' => 'Plasseringstillatelse avslått',
			'activitiesView.locationBlockedTitle' => 'Plasseringstillatelse blokkert',
			'activitiesView.noNearbyReason' => 'Kan ikke finne referanser i nærheten',
			'activitiesView.locationManualHint' => ({required Object icon}) => 'Trykk på ${icon} for å oppgi plasseringen din manuelt,\neller bare søk etter referanser på navn',
			'activitiesView.locationGrantAction' => 'Tillat tilgang til plassering',
			'activitiesView.locationSettingsAction' => 'Åpne Innstillinger',
			'activitiesView.locationSettingsUnavailable' => 'Tillat tilgang til plassering i systeminnstillingene',
			'activitiesView.locationGrantRefused' => 'Fortsatt ingen plassering — systemet sa nei igjen',
			'activitiesView.searchUnavailableTitle' => 'Aktivitetssøk utilgjengelig',
			'activitiesView.searchUnavailableReason' => 'En aktivitetsutvidelse kunne ikke svare på søket. Prøv igjen om et øyeblikk.',
			'activitiesView.emptySheet' => 'Bruk forslag og søk nedenfor for å legge til en',
			'activitiesView.exports' => 'Eksport',
			'activitiesView.exportLogs' => 'Eksporter logger',
			'activitiesView.tools' => 'Verktøy',
			'activitiesView.toolsTitle' => 'Operasjonsverktøy',
			'activitiesView.operationDetails' => 'Operasjonsdetaljer',
			'activitiesView.share' => 'Del',
			'activitiesView.shareOperation' => 'Del operasjon…',
			'activitiesView.sharingOperation' => 'Deler…',
			'activitiesView.sharedOperation' => 'Delt operasjon',
			'activitiesView.operatorTitle' => 'Operatør',
			'activitiesView.joinCode' => 'Invitasjonskode',
			'activitiesView.joinCodeHint' => 'Andre kan bli med i denne operasjonen med denne koden',
			'activitiesView.joinCodeNotSynced' => 'Ikke synkronisert ennå',
			'activitiesView.joinCodeWaiting' => 'Koden kommer når denne enheten har synkronisert.',
			'activitiesView.newJoinCode' => 'Ny kode',
			'activitiesView.copyJoinCode' => 'Kopier kode',
			'activitiesView.copiedJoinCode' => 'Invitasjonskode kopiert',
			'activitiesView.sharingAutoAdmit' => 'Godta alle nye forespørsler som “leser”',
			'activitiesView.sharingAutoAdmitOn' => 'Alle med invitasjonskoden legges til som “leser”, uten at du blir spurt',
			'activitiesView.sharingAutoAdmitOff' => 'Hvert medlem må godkjennes manuelt',
			'activitiesView.shareFailed' => 'Kunne ikke dele denne operasjonen',
			'activitiesView.sharingRequests' => 'Forespørsler',
			'activitiesView.sharingMembers' => 'Medlemmer',
			'activitiesView.sharingRemoved' => 'Fjernet',
			'activitiesView.sharingDevice' => ({required Object id}) => 'Enhet #${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'Enhet #${id} - ${name}',
			'activitiesView.sharingViewer' => 'Leser',
			'activitiesView.sharingLogger' => 'Loggfører',
			'activitiesView.sharingEditor' => 'Redaktør',
			'activitiesView.sharingManager' => 'Administrator',
			'activitiesView.sharingDecline' => 'Avslå',
			'activitiesView.sharingRemove' => 'Fjern',
			'activitiesView.sharingLetBackIn' => 'Slipp inn igjen',
			'activitiesView.sharingRefusedTitle' => 'Medlem ikke endret',
			'activitiesView.sharingRefusedText' => 'En annen avgjørelse om dette medlemmet kom først.',
			'activitiesView.archive' => 'Arkiver',
			'activitiesView.deleteOperation' => 'Slett operasjon',
			'activitiesView.undeleteOperation' => 'Gjenopprett operasjon',
			'activitiesView.alreadySelected' => 'Allerede valgt',
			'activitiesView.selected' => 'Valgt',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} av ${count}',
			'activitiesView.previousPick' => 'Forrige treff',
			'activitiesView.nextPick' => 'Neste treff',
			'activitiesView.retiredReference' => 'Utgått',
			'activitiesView.enableExtension' => ({required Object name}) => 'Aktiver ${name}',
			'activitiesView.enableExtensionHint' => 'Denne utvidelsen samsvarer med søket ditt, men den er ikke aktivert',
			'activitiesView.enableExtensionForRefHint' => 'Denne utvidelsen håndterer en av referansene i denne operasjonen, men den er ikke aktivert',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} kjører ikke',
			'activitiesView.extensionNotRunningHint' => 'Denne utvidelsen er deaktivert, åpne Utvidelsesinnstillinger for mer info',
			'activitiesView.installExtension' => ({required Object name}) => 'Installer ${name}',
			'activitiesView.installExtensionHint' => 'Denne utvidelsen samsvarer med søket ditt, men den er ikke installert',
			'activitiesView.onlyCatalogMatches' => 'Ingen treff\nNoen utvidelser i katalogen kan ha resultater.\nInstaller dem under Aktivitetstyper nedenfor.',
			'activitiesView.setupUnavailable' => 'Kunne ikke laste oppsettet for denne aktiviteten — prøv igjen fra Administrer',
			'activitiesView.controlsUnavailableTitle' => 'Aktivitetskontroller utilgjengelige',
			'activitiesView.controlsUnavailableReason' => 'Referansene dine er trygge, men de kan ikke redigeres akkurat nå.',
			'activitiesView.controlsUnavailableRetry' => 'Prøv igjen',
			'activitiesView.onlyDisabledMatches' => 'Ingen treff\nNoen tilgjengelige utvidelser kan ha resultater.\nAktiver dem under Aktivitetstyper nedenfor.',
			'activitiesView.onlyNotRunningMatches' => 'Ingen treff\nNoen utvidelser som kan ha resultater, kjører ikke.\nSe Aktivitetstyper nedenfor.',
			'activitiesView.mapToggle' => 'Kart',
			'activitiesView.searchToggle' => 'Søk',
			'activitiesView.addToOperation' => 'Legg til i operasjonen',
			'activitiesView.addToOperationShort' => 'Legg til',
			'activitiesView.mapEmptyState' => 'Ingen resultater å vise på kartet',
			'activitiesView.mapEmptyStateHint' => 'Gå tilbake til listen, eller søk etter noe annet',
			'activitiesView.integrations' => 'Integrasjoner',
			'loggingControls.timeUtc' => 'Tid (UTC)',
			'loggingControls.timeInvalid' => 'Ikke et klokkeslett: skriv det som 0802 eller 08:02',
			'loggingControls.dateInvalid' => 'Ikke en dato: skriv den som 2026-12-12 eller 20261212',
			'loggingControls.date' => 'Dato',
			'loggingControls.now' => 'Nå',
			'loggingControls.manualTimeSettings' => 'Manuell tid',
			'loggingControls.manualTimeIncrement' => 'Økning per QSO',
			'loggingControls.manualTimeIncrementNone' => 'Ingen',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} minutt', other: '${count} minutter', ), 
			'loggingControls.frequency' => 'Frekvens',
			'loggingControls.mode' => 'Modus',
			'loggingControls.theirCall' => 'Deres kallesignal',
			'loggingControls.noteField' => 'Notat',
			'loggingControls.todoField' => 'Gjøremål',
			'loggingControls.sent' => 'Sendt',
			'loggingControls.rcvd' => 'Mottatt',
			'loggingControls.more' => 'Mer',
			'loggingControls.revert' => 'Tilbakestill',
			'loggingControls.undoDelete' => 'Angre sletting',
			'loggingControls.restore' => 'Gjenopprett',
			'loggingControls.wipe' => 'Tøm',
			'loggingControls.undo' => 'Angre',
			'loggingControls.pendingDeleteTapWarning' => 'Trykk på søppelbøtten én gang til for å slette denne QSOen',
			'loggingControls.pendingDeleteClickWarning' => 'Klikk på søppelbøtten én gang til for å slette denne QSOen',
			'loggingControls.deletedQsoWarning' => 'Slettet QSO',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'Trykk på søppelbøtten én gang til for å slette ${kind}',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'Klikk på søppelbøtten én gang til for å slette ${kind}',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => 'Slettet ${kind}',
			'loggingControls.timeControl' => 'Tid',
			'loggingControls.radioControl' => 'Radio',
			'loggingControls.powerControl' => 'Effekt',
			'loggingControls.notesControl' => 'Notater',
			'loggingControls.operatorControl' => 'Operatør',
			'loggingControls.operatorField' => 'Operatør',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} kallesignal', other: '${count} kallesignaler', ), 
			'loggingControls.editStationCalls' => 'Rediger liste',
			'loggingControls.stationCallsTitle' => 'Stasjonskallesignaler',
			'loggingControls.stationCallsHint' => 'Kallesignaler som legges til her, gjelder fra og med neste kontakt. Et kallesignal som fjernes her, beholder kontaktene som allerede er logget under det.',
			'loggingControls.stationCallsAdd' => 'Legg til et kallesignal',
			'loggingControls.stationCallsAddButton' => 'Legg til',
			'loggingControls.stationCallsRemove' => ({required Object call}) => 'Fjern ${call}',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'Kunne ikke endre operatør eller stasjonskallesignaler: ${error}',
			'loggingControls.power' => 'Effekt',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'Loggingskontroller',
			'loggingControls.spottingControl' => 'Spotting',
			'loggingControls.spottingSelfControl' => 'Selvspotting',
			'loggingControls.spotSelfAt' => ({required Object freq}) => 'Spot deg selv ved ${freq}',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => 'Spot ${call} ved ${freq}',
			'loggingControls.spotTooLate' => ({required Object call}) => 'For sent å spotte ${call}',
			'loggingControls.spotNoFreq' => 'Angi frekvens først',
			'loggingControls.selfSpotDisabled' => 'Selvspotting deaktivert',
			'loggingControls.spotComment' => 'Kommentar',
			'loggingControls.spottingAutoControl' => 'Automatisk omspotting',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => 'Omspotting hvert ${minutes} min',
			'loggingControls.spotAutoNext' => ({required Object time}) => 'Auto om ${time}. Stoppe?',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => 'Auto om ${minutes}m',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => 'Auto om ${seconds}s',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => 'Auto om ${seconds}',
			'loggingControls.spotAutoNotStarted' => 'Automatisk omspotting ikke startet: spoten gikk ikke gjennom',
			'loggingControls.spotAutoMoved' => 'Automatisk omspotting ikke startet: frekvensen endret seg under spottingen',
			'loggingControls.spotAutoStopped' => 'Automatisk omspotting stoppet',
			'loggingControls.spotAutoLeftFreq' => 'Automatisk omspotting stoppet: frekvensen endret seg',
			'loggingControls.spotAutoNoFreq' => 'Automatisk omspotting stoppet: radioen rapporterer ingen frekvens',
			'loggingControls.spotBusy' => 'En annen spot sendes fortsatt',
			'loggingControls.bandOrFreqRequired' => 'Angi frekvens eller bånd før du logger',
			'loggingControls.modeRequired' => 'Velg modus før du logger',
			'loggingControls.localSpotNeedsFrequency' => 'En lokal spot trenger en frekvens',
			'loggingControls.localSpotNeedsLiveTime' => 'Lokale spots lages bare i sanntid',
			'loggingControls.localSpotsOff' => 'Lokale spots er slått av i Innstillinger › Spotting',
			'loggingControls.incompleteExchange' => ({required Object fields}) => 'Fyll ut ${fields}, eller sett et ? der du ikke oppfattet noe',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => 'Fyll ut ${fields}, eller sett et ? der du ikke oppfattet noe. Shift+Enter logger den som den er',
			'loggingControls.missingBand' => 'Ingen bånd',
			'loggingControls.missingMode' => 'Ingen modus',
			'loggingControls.saveFailed' => ({required Object error}) => 'Kunne ikke lagre: ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => 'Kunne ikke slette: ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call} ikke logget. ${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call} ikke logget',
			'loggingControls.slideNoCall' => 'Spot ikke logget: den mangler kallesignal',
			'loggingControls.slideEditOpen' => 'En kontakt er åpen for redigering',
			'loggingControls.slideEntryInProgress' => 'Loggingspanelet har en påbegynt oppføring',
			'loggingControls.info.noQsos' => 'Ingen QSOer ennå… la oss gå på lufta!',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSOer',
			'loggingControls.info.qsosInTime' => ({required Object count, required Object time}) => '${count} i ${time}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/t',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} i pause, ${active} aktiv)',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/dag',
			'loggingControls.info.sinceLast' => ({required Object time}) => '${time} siden sist',
			'loggingControls.info.ratePer10' => ({required Object rate}) => '${rate} Q/t for siste 10',
			'loggingControls.info.ratePer100' => ({required Object rate}) => '${rate} Q/t for siste 100',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '${distance} til',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) til',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) til',
			'loggingControls.info.distanceAway' => ({required Object distance}) => '${distance} unna',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) unna',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) unna',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer}: ${notice}',
			'loggingControls.info.noticeDupe' => 'Dupe!',
			'loggingControls.info.noticeNewBand' => 'Nytt bånd',
			'loggingControls.info.noticeNewMode' => 'Ny modus',
			'loggingControls.info.noticeNewDXCC' => 'Ny DXCC',
			'loggingControls.info.noticeNewState' => 'Ny stat',
			'loggingControls.info.noticeNewProvince' => 'Ny provins',
			'loggingControls.info.noticeNewDay' => 'Ny dag',
			'loggingControls.info.noticeNewRef' => 'Ny ref',
			'loggingControls.info.noticeNewMult' => 'Ny mult',
			'loggingControls.info.noticeNewZone' => 'Ny sone',
			'loggingControls.info.noticeInvalidMode' => 'Feil modus',
			'loggingControls.info.noticeInvalidBand' => 'Feil bånd',
			'loggingControls.info.noticeInvalidCategory' => 'Kan ikke kjøres',
			'loggingControls.info.noticeOverTime' => 'Tiden er ute',
			'loggingControls.info.noticeWorkedBefore' => 'Kjørt før',
			'loggingControls.info.noticeNewPark' => 'Ny park',
			'loggingControls.info.noticeNewSection' => 'Ny seksjon',
			'loggingControls.info.noticeBonusStation' => 'Bonusstasjon!',
			'loggingControls.info.noticeMissingExchange' => 'Ingen utveksling',
			'loggingControls.info.noticeInvalidExchange' => 'Ugyldig utveksling',
			'loggingControls.info.noticeUnknownEvent' => 'Ukjent arrangement',
			'loggingControls.info.noticeIncompleteCall' => 'Ufullstendig kallesignal — gir ikke poeng',
			'loggingControls.info.noticeOurGrid' => 'Angi vårt grid',
			'loggingControls.info.noticeRareCounty' => 'Sjeldent fylke!',
			'loggingControls.info.noticeOurLocation' => 'Angi vårt fylke',
			'loggingControls.info.noticeShortGrid' => 'Grid for kort',
			'formChrome.untitled' => '(uten tittel)',
			'formChrome.showMore' => 'Vis mer',
			'formChrome.showAll' => 'Vis alle',
			'formChrome.showFewer' => 'Vis færre',
			'formChrome.defaults' => 'Standardinnstillinger',
			'formChrome.search' => 'Søk',
			'formChrome.clear' => 'Tøm',
			'formChrome.openPage' => 'Åpne side',
			'formChrome.connected' => 'Tilkoblet',
			'formChrome.notConnected' => 'Ikke tilkoblet',
			'formChrome.manage' => 'Administrer',
			'formChrome.connect' => 'Koble',
			'formChrome.formTitle' => 'Skjema',
			'formChrome.addItem' => ({required Object label}) => 'Legg til ${label}',
			'formChrome.editItem' => ({required Object label}) => 'Rediger ${label}',
			'formChrome.multiselectStatus' => ({required Object shown, required Object total, required Object selected}) => 'Viser ${shown} av ${total} (${selected} valgt)',
			'formChrome.validationError' => ({required Object error}) => 'Valideringsfeil: ${error}',
			'formChrome.transformationError' => ({required Object error}) => 'Transformasjonsfeil: ${error}',
			'formChrome.notANumber' => 'Ikke et tall',
			'formChrome.actionError' => ({required Object error}) => 'Feil: ${error}',
			'formChrome.removeItem' => 'Slett',
			'formChrome.deleteItemTitle' => ({required Object name}) => 'Slette ${name}?',
			'formChrome.storageUnavailable' => 'Innloggingsdetaljer utilgjengelige',
			'formChrome.notSaved' => 'Ikke lagret: denne endringen kunne ikke lagres',
			'qsoEditForm.title' => 'Rediger QSO',
			'qsoEditForm.operatorCall' => 'Operatør',
			'qsoEditForm.position' => 'Operatørplass',
			'qsoEditForm.ourGrid' => 'Vårt grid',
			'qsoEditForm.theirName' => 'Navn',
			'qsoEditForm.theirGrid' => 'Grid',
			'qsoEditForm.theirState' => 'Stat',
			'qsoEditForm.band' => 'Bånd',
			'qsoEditForm.notes' => 'Notater',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => 'Deres info',
			'qsoEditForm.sectionOur' => 'Vår info',
			'qsoEditForm.sectionNotes' => 'Notater',
			'qsoEditForm.theirCity' => 'By',
			'qsoEditForm.theirCounty' => 'Kommune',
			'qsoEditForm.theirEntity' => 'Enhet',
			'qsoEditForm.theirCqZone' => 'CQ-sone',
			'qsoEditForm.theirItuZone' => 'ITU-sone',
			'qsoEditForm.theirArrlSection' => 'ARRL-seksjon',
			'qsoEditForm.theirLat' => 'Breddegrad',
			'qsoEditForm.theirLon' => 'Lengdegrad',
			'qsoEditForm.theirPower' => 'Deres effekt',
			'qsoList.empty' => 'Ingen QSOer ennå — kjør noen!',
			'qsoList.bandOrModeWarning' => 'Vennligst sjekk at bånd og modus er riktige',
			'qsoList.today' => 'I dag',
			'qsoList.yesterday' => 'I går',
			'qsoList.tomorrow' => 'I morgen',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'Finn i loggen (${shortcut})',
			'qsoList.find.menuItemNoShortcut' => 'Finn i loggen',
			'qsoList.find.hint' => 'QSO-nummer eller kallesignal',
			'qsoList.find.noMatches' => 'Ingen treff',
			'qsoList.find.noOperationQsos' => 'Ingen QSOer i denne operasjonen',
			'qsoList.find.noPeriodQsos' => 'Ingen QSOer i denne perioden',
			'qsoList.find.outsideQsosOne' => '1 QSO utenfor denne operasjonen',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => '${count} QSOer utenfor denne operasjonen',
			'qsoList.find.pastQsosOne' => '1 tidligere QSO',
			'qsoList.find.pastQsosOther' => ({required Object count}) => '${count} tidligere QSOer',
			'loggingPanel.stats' => 'Operasjonsstatistikk',
			'loggingPanel.scoring' => 'Poengberegning',
			'loggingPanel.duplicates' => 'Duplikater',
			'fyi.swrAlert' => ({required Object swr}) => 'Høy SWR ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'SWR ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => 'Omspotting om ${seconds} s',
			'fyi.spottedBy' => ({required Object spotter}) => 'Spottet av ${spotter}',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => 'Spottet av ${spotter} på ${freq}',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => 'Vis bilde',
			'callInfo.loadPhotoFrom' => ({required Object host}) => 'Last inn bilde fra ${host}',
			'callInfo.imageUnavailable' => 'Bilde utilgjengelig',
			'callInfo.photo' => 'Bilde',
			'callInfo.notes' => 'Notater',
			'callInfo.distanceTo' => ({required Object distance}) => '${distance} til',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) til',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) til',
			'callInfo.distanceAway' => ({required Object distance}) => '${distance} unna',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) unna',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) unna',
			'callInfo.awayPortable' => 'Portabel',
			'callInfo.awayMobile' => 'Mobil',
			'callInfo.awayMaritimeMobile' => 'Maritim mobil',
			'callInfo.awayAeronauticalMobile' => 'Aeronautisk mobil',
			'callInfo.awayParachuteMobile' => 'Fallskjermmobil',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place} (${away})',
			'callInfo.thisOpCountOne' => '1 QSO i denne operasjonen',
			'callInfo.thisOpCountOther' => ({required Object count}) => '${count} QSOer i denne operasjonen',
			'callInfo.otherOpsCountOne' => '1 QSO i andre operasjoner',
			'callInfo.otherOpsCountOther' => ({required Object count}) => '${count} QSOer i andre operasjoner',
			'callInfo.andMore' => ({required Object count}) => '… og ${count} flere',
			'callInfo.withCall' => ({required Object call}) => 'med ${call}',
			'callInfo.fromOperation' => ({required Object where}) => 'fra ${where}',
			'callInfo.history.last7days' => ({required Object n}) => '${n} i løpet av de siste 7 dagene',
			'callInfo.history.today' => ({required Object n}) => '${n} i dag',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO', other: '${n} QSOer', ), 
			'settings.title' => 'Innstillinger',
			'settings.language' => 'Språk',
			'settings.languageSystem' => ({required Object language}) => 'Følg systeminnstillingene (${language})',
			'settings.theme.title' => 'Tema',
			'settings.theme.system' => 'Følg systeminnstillingene',
			'settings.theme.light' => 'Lyst',
			'settings.theme.dark' => 'Mørkt',
			'settings.themeDescription.system' => 'Følger systeminnstillingene',
			'settings.themeDescription.light' => 'Alltid i lys modus',
			'settings.themeDescription.dark' => 'Alltid i mørk modus',
			'settings.fontScale' => 'Skriftstørrelse',
			'settings.fontScaleOpts.smallestMinusMinus' => 'Minste--',
			'settings.fontScaleOpts.smallestMinus' => 'Minste-',
			'settings.fontScaleOpts.smallest' => 'Minste',
			'settings.fontScaleOpts.smaller' => 'Mindre',
			'settings.fontScaleOpts.normal' => 'Normal',
			'settings.fontScaleOpts.larger' => 'Større',
			'settings.fontScaleOpts.largest' => 'Største',
			'settings.fontScaleOpts.largestPlus' => 'Største+',
			'settings.fontScaleOpts.largestPlusPlus' => 'Største++',
			'settings.keepDeviceAwake.title' => 'Hold enheten våken',
			'settings.keepDeviceAwake.descriptionOn' => 'Holder enheten våken mens du er i loggingsvisningen eller en synkronisering pågår',
			'settings.keepDeviceAwake.descriptionOff' => 'Går i dvale som vanlig',
			'settings.layoutDensity' => 'Tetthet i oppsettet',
			'settings.layoutDensityOpts.auto' => 'Automatisk',
			'settings.layoutDensityOpts.densest' => 'Tettest',
			'settings.layoutDensityOpts.dense' => 'Tett',
			'settings.layoutDensityOpts.normal' => 'Normal',
			'settings.layoutDensityOpts.sparse' => 'Luftig',
			'settings.layoutDensityOpts.sparsest' => 'Luftigst',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'vinduet er for lavt, bruker ${effective}',
			'settings.layoutDensityAtLimit' => 'så langt det går',
			'settings.distanceUnits' => 'Avstandsenheter',
			'settings.distanceUnitsOpts.kilometers' => 'Kilometer',
			'settings.distanceUnitsOpts.miles' => 'Miles',
			'settings.userInterface' => 'Brukergrensesnitt',
			'settings.logging.title' => 'Logging',
			'settings.logging.leftieMode.title' => 'Venstrehåndsmodus',
			'settings.logging.leftieMode.descriptionOn' => 'Bruker oppsett for venstrehendte',
			'settings.logging.leftieMode.descriptionOff' => 'Bruker oppsett for høyrehendte',
			'settings.logging.countryFlags.title' => 'Vis flagg',
			'settings.logging.countryFlags.dx' => 'Vis bare for DX-kontakter',
			'settings.logging.countryFlags.all' => 'Vis flagg for alle kontakter',
			'settings.logging.countryFlags.none' => 'Ikke vis noen flagg',
			'settings.logging.countryFlagsDescription.dx' => 'Viser flagg bare for DX-kontakter',
			'settings.logging.countryFlagsDescription.all' => 'Viser flagg for alle kontakter',
			'settings.logging.countryFlagsDescription.none' => 'Viser ingen flagg',
			'settings.logging.suggestDefaultOperator.title' => 'Foreslå operatør',
			'settings.logging.suggestDefaultOperator.descriptionOn' => 'Foreslår kallesignalet ditt som operatør når en operasjon bruker et annet stasjonskallesignal',
			'settings.logging.suggestDefaultOperator.descriptionOff' => 'Lar operatørfeltet stå tomt med mindre du fyller det ut',
			'settings.logging.showBearing.title' => 'Vis retning',
			'settings.logging.showBearing.descriptionOn' => 'Viser estimert retning til stasjon',
			'settings.logging.showBearing.descriptionOff' => 'Viser ikke retningsinformasjon',
			'settings.logging.showReverseBearing.title' => 'Vis også motsatt retning',
			'settings.logging.showReverseBearing.descriptionOn' => 'Viser også retningen fra stasjonen, som "45° / 225°"',
			'settings.logging.showReverseBearing.descriptionOff' => 'Viser bare retningen til stasjonen',
			'settings.logging.swapLoggingFields.title' => 'Bytt om loggingsfeltene',
			'settings.logging.swapLoggingFields.oursFirst' => 'Våre først',
			'settings.logging.swapLoggingFields.theirsFirst' => 'Deres først',
			'settings.logging.swapLoggingFields.byStyle' => 'Etter Run / S&P',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => 'Viser alltid våre felt først',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => 'Viser alltid deres felt først',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => 'Viser deres felt først når du kjører S&P',
			'settings.logging.trackOpStyle.title' => 'Følg med på Run / S&P',
			'settings.logging.trackOpStyle.never' => 'Aldri',
			'settings.logging.trackOpStyle.keyer' => 'Ved bruk av keyer',
			'settings.logging.trackOpStyle.always' => 'Alltid',
			'settings.logging.trackOpStyleDescription.never' => 'Følger ikke med på om du kjører Run eller search and pounce (S&P)',
			'settings.logging.trackOpStyleDescription.keyer' => 'Følger med når du har nøklet en melding, eller selv har valgt Run eller S&P, i en operasjon',
			'settings.logging.trackOpStyleDescription.always' => 'Følger med på om du kjører Run eller search and pounce (S&P), og registrerer det på hver kontakt',
			'settings.logging.alwaysShowStyle.title' => 'Vis alltid Run/S&P-indikator',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'Viser ved både Run og S&P',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'Viser bare ved Run',
			'settings.logging.autoAdvanceFields.title' => 'Gå automatisk til neste felt',
			'settings.logging.autoAdvanceFields.description' => 'Går automatisk videre når hele verdien er oppgitt, bare i noen felt (merket med *)',
			'settings.logging.defaultReport.title' => 'Standardrapport — telefoni',
			'settings.logging.defaultReport.description' => 'Brukes når Sendt eller Mottatt står tomt på SSB, FM eller AM',
			'settings.logging.defaultReportCW.title' => 'Standardrapport — CW og data',
			'settings.logging.defaultReportCW.description' => 'Brukes når Sendt eller Mottatt står tomt på CW, RTTY og andre datamoduser',
			'settings.logging.invalidReport' => ({required Object example}) => 'Ikke en fullstendig rapport: oppgi en med sifre, som ${example}',
			'settings.logging.defaultReportFT8.title' => 'Standardrapport — FT8 og svaksignalmoduser',
			'settings.logging.defaultReportFT8.description' => 'Brukes når Sendt eller Mottatt står tomt på FT8, FT4, JS8, Q65 og JT-modusene',
			'settings.logging.numbersRow.title' => 'Tallrad',
			'settings.logging.numbersRow.description' => 'Vis en rad med tallknapper over tastaturet mens du logger',
			'settings.logging.numbersRowExtra.title' => 'Skråstrek- og punktumknapp',
			'settings.logging.numbersRowExtra.description' => 'Legger til en kontekstavhengig knapp: “/” for kallesignaler, “.” for tall',
			'settings.logging.numbersRowVibrate.title' => 'Vibrer ved knappetrykk',
			'settings.logging.numbersRowVibrate.description' => 'Haptisk tilbakemelding når du trykker på en tallknapp',
			'settings.logging.bands' => 'Foretrukne bånd',
			'settings.logging.modes' => 'Foretrukne moduser',
			'settings.catServer.title' => 'CAT-server',
			'settings.catServer.description' => 'La andre apper (WSJT-X, loggprogrammer osv.) styre radioen gjennom Ham2K Power Logger.',
			'settings.catServer.protocol' => 'Protokoll',
			'settings.catServer.protocolOpts.off' => 'Deaktivert',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'Port',
			'settings.catServer.openAccess' => 'Åpen tilgang',
			'settings.catServer.openAccessOn' => 'Alle datamaskiner på det lokale nettverket kan koble til.',
			'settings.catServer.openAccessOff' => 'Bare apper på denne datamaskinen kan koble til.',
			'settings.catServer.allowTransmit' => 'Tillat apper å sende',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'Apper kan nøkle radioens PTT, i opptil ${minutes} minutter om gangen.',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'Apper på alle datamaskiner på det lokale nettverket kan nøkle radioens PTT, i opptil ${minutes} minutter om gangen.',
			'settings.catServer.allowTransmitOff' => 'Apper kan ikke nøkle radioen. Bruk VOX eller appenes eget PTT-oppsett.',
			'settings.catServer.allowTransmitUnsupported' => 'Hoved-VFO-radioen kan ikke nøkles fra Ham2K Power Logger, så apper kan ikke sende gjennom den.',
			'settings.catServer.off' => 'Av.',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}, starter…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol} på port ${port}. Tilkoblede klienter: ${clients}.',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol} på port ${port}, men ingen hoved-VFO-radio er tilkoblet.',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol} kan ikke lytte på port ${port}: ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol} kan ikke lytte på port ${port}: et annet program bruker den, ofte ${protocol} selv. Lukk det programmet eller velg en annen port.',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol} kan ikke lytte på port ${port}: denne datamaskinen tillater det ikke. Velg en port over 1024.',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol} sluttet å lytte på port ${port}. Prøver igjen…',
			'settings.cluster.title' => 'DX-cluster',
			'settings.cluster.description' => 'Serveren som utvidelser sender spots til og leser spots fra, innlogget som operatøren.',
			'settings.cluster.connect' => 'Koble til cluster',
			'settings.cluster.connectOn' => 'Utvidelser kobler til clusteret når de trenger det',
			'settings.cluster.connectOff' => 'Ingenting kobler til clusteret',
			'settings.cluster.nodeFilters' => 'Angi filtre på clusteret',
			'settings.cluster.nodeFiltersOn' => 'Utvidelser snevrer inn hva clusteret sender deg, også for de andre clusterprogrammene dine',
			'settings.cluster.nodeFiltersOff' => 'Clusteret sender alt som filtrene for kallesignalet ditt slipper gjennom',
			'settings.cluster.console' => 'Vis konsoll',
			'settings.cluster.consoleDescription' => 'Det clusteret sender, og et sted å skrive kommandoer',
			'settings.cluster.consoleTitle' => 'Clusterkonsoll',
			'settings.cluster.consoleConnect' => 'Koble til',
			'settings.cluster.consoleDisconnect' => 'Koble fra',
			'settings.cluster.consoleCommand' => 'Kommando',
			'settings.cluster.consoleEmpty' => 'Ingenting ennå. Koble til, eller vent på at en utvidelse bruker clusteret.',
			'settings.cluster.consoleRetry' => ({required Object command}) => 'Sender igjen: ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => 'Ikke sendt: ${command} (${reason})',
			'settings.cluster.server' => 'Clusterserver',
			'settings.cluster.selectServer' => 'Velg server',
			'settings.cluster.serverOther' => 'Annen',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'Ingen vert oppgitt ennå, så spots går til ${node}',
			'settings.cluster.customHost' => 'Server',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'Port',
			'settings.cluster.password' => 'Passord',
			'settings.cluster.passwordDescription' => 'Bare om nødvendig',
			'settings.cluster.passwordStored' => ({required Object node}) => 'Passord lagret for ${node}',
			'settings.cluster.scrollback' => 'Linjer som beholdes',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} linjer',
			'settings.cluster.connection' => 'Tilkobling',
			'settings.cluster.statusIdle' => 'Ikke tilkoblet. Kobler til når en utvidelse trenger det. Trykk for å teste.',
			'settings.cluster.statusConnecting' => ({required Object node}) => 'Kobler til ${node}…',
			'settings.cluster.statusConnected' => ({required Object node, required Object call}) => 'Tilkoblet ${node} som ${call}.',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => 'Kunne ikke koble til ${node}: ${reason}',
			'settings.cluster.statusUnsupported' => 'Ikke tilgjengelig i nettversjonen.',
			'settings.cluster.statusOff' => 'Av. Slå på Koble til cluster for å bruke den.',
			'settings.cluster.errors.noCall' => 'ikke noe operatørkallesignal å logge inn med',
			'settings.cluster.errors.connectFailed' => 'noden kunne ikke nås',
			'settings.cluster.errors.needsPassword' => 'noden ber om passord, og det er ikke lagret noe',
			'settings.cluster.errors.loginFailed' => 'noden godtok ikke innloggingen',
			'settings.cluster.errors.disconnected' => 'noden lukket tilkoblingen',
			'settings.cluster.errors.timeout' => 'noden svarte ikke',
			'settings.cluster.errors.off' => 'Koble til cluster er av',
			'settings.spotting.title' => 'Spotting',
			'settings.spotting.respotInterval' => 'Automatisk omspotting hvert',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} min',
			'settings.spotting.autoRespotByDefault' => 'Automatisk omspotting som standard',
			'settings.spotting.autoRespotByDefaultOn' => 'Slår på automatisk omspotting etter at en spot er lagt ut',
			'settings.spotting.autoRespotByDefaultOff' => 'Krever at du selv slår på automatisk omspotting',
			'settings.spotting.pulseBeforeRespot' => 'Pulsering før hver automatisk omspotting',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => 'Spotting-brikken pulserer blått de siste ${seconds} sekundene før hver omspotting',
			'settings.spotting.pulseBeforeRespotOff' => 'Ingen pulsering før automatisk omspotting',
			'settings.spotting.localSpots' => 'Aktiver lokale spots',
			'settings.spotting.localSpotsDescription' => 'Lagre kallesignaler du hører, i spot-listen',
			'settings.spotting.destinations' => 'Destinasjoner',
			'settings.spotting.destinationAll' => 'Alle spots',
			'settings.spotting.destinationQrvQrt' => 'Bare QRV og QRT',
			'settings.spotting.destinationExceptAuto' => 'Alle unntatt automatiske omspottinger',
			'settings.spotting.destinationNone' => 'Ikke send spots',
			'settings.radio.title' => 'CAT-styring',
			'settings.radio.loggingAndCat' => 'Logging og CAT',
			'settings.radio.tuningSection' => 'Avstemming',
			'settings.radio.keyerSection' => 'Keyer',
			'settings.radio.servicesSection' => 'Tjenester',
			'settings.radio.stationConfigurationSection' => 'Stasjonsoppsett',
			'settings.radio.moreSettings' => 'Flere innstillinger for stasjonsoppsett',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'Styr PTT med tastaturet',
			'settings.radio.pttKey.modes.off' => 'Nei',
			'settings.radio.pttKey.modes.toggle' => 'Veksle',
			'settings.radio.pttKey.modes.hold' => 'Hold inne',
			'settings.radio.pttKey.descriptions.off' => 'Tastaturet nøkler ikke radioen.',
			'settings.radio.pttKey.descriptions.toggle' => 'I telefonimoduser nøkler PTT-tasten radioen, og et nytt trykk slipper den igjen. Den slipper av seg selv etter ett minutt.',
			'settings.radio.pttKey.descriptions.hold' => 'I telefonimoduser sender radioen så lenge PTT-tasten holdes nede, i opptil ett minutt.',
			'settings.radio.pttKey.key' => 'PTT-tast',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => 'Sender',
			'settings.radio.smartVfoSnap.title' => 'Smart VFO-avrunding',
			'settings.radio.smartVfoSnap.descriptionOn' => 'Runder av frekvensen til et fornuftig steg når du slutter å vri på VFO-hjulet. Bare telefonimoduser.',
			'settings.radio.smartVfoSnap.descriptionOff' => 'Blir stående nøyaktig der du stilte inn.',
			'settings.radio.snapDebounce.title' => 'Smart avrunding: Ventetid',
			'settings.radio.snapDebounce.description' => 'Hvor lenge hjulet må stå stille før frekvensen rundes av. Kortere føles umiddelbart; lengre gir rom for en langsom bevegelse.',
			'settings.radio.snapLongMove.title' => 'Smart avrunding: Lang bevegelse',
			'settings.radio.snapLongMove.description' => 'Flytter du deg minst så langt, rundes frekvensen av til en hel kHz, uansett hvor sakte du avsluttet.',
			'settings.radio.snapMinMove.title' => 'Smart avrunding: Minste bevegelse',
			'settings.radio.snapMinMove.description' => 'Flytter du deg mindre enn dette, rundes ikke frekvensen av, så finjustering får være i fred.',
			'settings.radio.snapMinSpeed.title' => 'Smart avrunding: Langsomste bevegelse',
			'settings.radio.snapMinSpeed.description' => 'Vrir du hjulet saktere enn dette, rundes ikke frekvensen av, med mindre det var en lang bevegelse.',
			'settings.radio.enterSends.pillOff' => 'ESM av',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Enter sender meldinger',
			'settings.radio.enterSends.off' => 'Av',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Enter sender meldinger: ${state}. Trykk for å endre.',
			'settings.radio.keyerSpeed.title' => 'Keyerhastighet',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'CW-keyermeldinger',
			'settings.radio.cwMessages.notSupported' => 'Gjeldende radio støtter ikke CW-nøkling',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'Melding ${n}',
			'settings.radio.cwMessages.labelField' => 'Etikett',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'Etikett for F${n}',
			'settings.radio.cwMessages.details' => 'Detaljer',
			'settings.radio.cwMessages.empty' => '(tom)',
			'settings.radio.cwMessages.sets' => 'Meldingssett',
			'settings.radio.cwMessages.setDefault' => 'Standard',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'ESM-meldinger',
			'settings.radio.cwMessages.setSaved' => 'Mine meldinger',
			'settings.radio.cwMessages.setsTitle' => 'CW-meldingssett',
			'settings.radio.cwMessages.manageSets' => 'Administrer CW-sett…',
			'settings.radio.cwMessages.fileLabel' => 'Ham2K CW-meldingssett',
			'settings.radio.cwMessages.fileStem' => 'CW-meldinger',
			'settings.radio.cwMessages.repeat' => 'Gjenta melding 1',
			'settings.radio.cwMessages.repeatShort' => 'Gjenta M1',
			'settings.radio.cwMessages.cooldown' => 'Pause før gjentakelse',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} sekunder',
			'settings.radio.cwMessages.repeatWait' => 'Gjentar',
			'settings.radio.cwMessages.keyboard' => 'Skriv for å sende',
			'settings.radio.cwMessages.keyboardField' => 'Skriv for å sende',
			'settings.radio.cwMessages.help' => 'Hjelp',
			'settings.radio.cwMessages.helpTitle' => 'Skrive CW-meldinger',
			'settings.radio.cwMessages.helpIntro' => 'Meldinger kan bruke maler med følgende verdier:',
			'settings.radio.cwMessages.helpOpCall' => 'Kallesignalet ditt',
			'settings.radio.cwMessages.helpQsoCall' => 'Deres kallesignal — i en //-stabel, kallesignalet som blir logget',
			'settings.radio.cwMessages.helpQsoFullCall' => 'Deres kallesignal, hvis det er et gyldig kallesignal; tomt for et delvis',
			'settings.radio.cwMessages.helpQsoPartial' => 'Et delvis kallesignal; tomt hvis det finnes et fullstendig, gyldig kallesignal',
			'settings.radio.cwMessages.helpQsoNextCall' => 'I en //-stabel, kallesignalet som blir valgt for logging som neste, hvis det er et gyldig, fullstendig kallesignal',
			'settings.radio.cwMessages.helpQsoNextPartial' => 'I en //-stabel, det neste delvise kallesignalet etter at gjeldende kontakt er logget',
			'settings.radio.cwMessages.helpQsoName' => 'Fornavnet deres, slik det er skrevet inn, ellers fra oppslaget',
			'settings.radio.cwMessages.helpQsoState' => 'Delstaten deres, slik den er skrevet inn, ellers fra oppslaget',
			'settings.radio.cwMessages.helpKeyerMsg' => 'Melding 1 slik den ville blitt sendt, inne i en annen melding. Gyldig for melding 1 til 8',
			'settings.radio.cwMessages.helpQsoRst' => 'Rapporten du sender',
			'settings.radio.cwMessages.helpQsoSerial' => 'Serienummeret ditt, i en konkurranse som sender serienummer',
			'settings.radio.cwMessages.helpPad' => 'Fyller ut med nuller til så mange sifre: 7 sendes som 007',
			'settings.radio.cwMessages.helpCut' => 'Forkortede tall, T for 0 og N for 9: 599 sendes som 5NN',
			'settings.radio.cwMessages.helpCutDigits' => 'Velger sifrene som forkortes, i anførselstegn — 0 er T, 1 er A, 5 er E, 9 er N',
			'settings.radio.cwMessages.helpFullExample' => 'Fullstendig eksempel:',
			'settings.radio.cwMessages.helpExample' => 'Sender W1AW 5NN TT7',
			'settings.radio.cwMessages.helpEsmIntro' => 'Når Enter sender meldinger er på, sender Enter meldingene etter funksjonstasten deres, slik N1MM gjør. Settet ESM-meldinger starter med disse:',
			'settings.radio.cwMessages.helpEsmCq' => 'I Run roper Enter CQ når kallesignalfeltet er tomt',
			'settings.radio.cwMessages.helpEsmExchange' => 'Utvekslingen din: etter kallesignalet deres i Run, etter at de svarer i S&P',
			'settings.radio.cwMessages.helpEsmThanks' => 'Takk, når kontakten er logget: qso er kontakten slik den ble logget, next den som står for tur',
			'settings.radio.cwMessages.helpEsmMyCall' => 'I S&P, kallesignalet ditt til stasjonen du svarer',
			'settings.radio.cwMessages.helpEsmHisCall' => 'I Run, kallesignalet deres foran utvekslingen din',
			'settings.radio.cwMessages.helpEsmAgain' => 'Spør igjen når ingenting av utvekslingen deres ble oppfattet',
			'settings.radio.cwMessages.helpEsmStackThanks' => 'Foreslått F3 for //-stabler: den takker, roper så opp neste stasjon i stabelen og sender utvekslingen din, eller spør etter resten av et delvis kallesignal (TU KR?); når ingenting er igjen, bare TU',
			'settings.radio.keyerControl.label' => 'Keyer',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'Tale',
			'settings.radio.voiceMessages.title' => 'Talemeldinger',
			'settings.radio.voiceMessages.notSupported' => 'Gjeldende radio støtter ikke talemeldinger',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'Melding ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'Taleminne ${n}',
			'settings.radio.voiceMessages.labelField' => 'Etikett',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'Etikett for taleminne ${n}',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.voiceMessages.emptyOnRadio' => 'Tomt',
			'settings.radio.voiceMessages.notMeasured' => 'Ukjent lengde',
			'settings.radio.voiceMessages.recordButton' => 'Ta opp',
			'settings.radio.voiceMessages.stopButton' => 'Stopp',
			'settings.radio.voiceMessages.repeat' => 'Gjenta melding 1',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => 'Merknader for ${model}:',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'Disse minnene ligger i radioen til ${device}. Navnene og lengdene deres hører til den enheten.',
			'settings.radio.voiceMessages.namedOnRadio' => 'Lagret i radioen, der de andre klientene dens også ser det.',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => 'Vent på [REC]-indikatoren på radioen, hold så inne PTT-knappen og ta opp meldingen. Avslutt ved å trykke på STOPP-knappen her i appen før du slipper PTT, for å unngå uønskede klikk.',
			'settings.radio.voiceMessages.recordHelpFt891' => 'Vent til [REC]-indikatoren har blinket minst fire ganger, hold så inne PTT-knappen og ta opp meldingen. Avslutt ved å trykke på STOPP-knappen her i appen før du slipper PTT, for å unngå uønskede klikk.',
			'settings.radio.voiceMessages.recordHelpK3' => 'Still inn MIC-gain til 5 ALC-streker på taletoppene. Trykk REC (aldri PTT), deretter M1–M4, snakk, og trykk REC for å stoppe. Hold inne REC for å bytte mellom radioens to banker.',
			'settings.radio.voiceMessages.pill' => 'Tale',
			'settings.radio.voiceMessages.play' => ({required Object n}) => 'Spill av minne ${n}',
			'settings.radio.voiceMessages.stop' => 'Stopp',
			'settings.radio.voiceMessages.record' => ({required Object n}) => 'Ta opp minne ${n}',
			'settings.radio.voiceMessages.stopRecording' => 'Stopp opptak',
			'settings.radio.voiceMessages.playing' => 'Spiller av…',
			'settings.radio.voiceMessages.recording' => 'Tar opp…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => 'Tar opp ${label}',
			'settings.radio.voiceMessages.doubtful' => 'Spilte radioen den av? Den meldte at den var ledig med en gang.',
			'settings.radio.voiceMessages.recordOnRadio' => 'Du må ta opp minnene på selve radioen.',
			'settings.radio.voiceMessages.sets' => 'Meldingssett',
			'settings.radio.voiceMessages.soundFilesSet' => 'Lydfiler på denne datamaskinen',
			'settings.radio.voiceMessages.openFileButton' => 'Åpne fil',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => 'Slette ${name} og tilhørende opptak? Dette kan ikke angres.',
			'settings.radio.voiceMessages.setsTitle' => 'Talemeldingssett',
			'settings.radio.voiceMessages.manageSets' => 'Administrer talesett…',
			'settings.radio.voiceMessages.fileLabel' => 'Ham2K-talemeldingssett',
			'settings.radio.voiceMessages.fileStem' => 'Talemeldinger',
			'settings.radio.voiceMessages.output' => 'Send lyd til',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => 'Send lyd for radio ${radio} til',
			'settings.radio.voiceMessages.input' => 'Ta opp fra',
			'settings.radio.voiceMessages.outputRadio' => 'Send til radioen over nettverket',
			'settings.radio.voiceMessages.inputDefault' => 'Systemstandard',
			'settings.radio.voiceMessages.pickDevice' => 'Velg en lydenhet',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name} (ikke tilkoblet)',
			'settings.radio.voiceMessages.lead' => 'Forsinkelse etter nøkling',
			'settings.radio.voiceMessages.tail' => 'Forsinkelse før slipp',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => 'Lytt',
			'settings.radio.voiceMessages.notRecorded' => 'Ikke tatt opp',
			'settings.radio.voiceMessages.unplayable' => 'Kan ikke spille av denne filen',
			'settings.radio.voiceMessages.problemNoOutput' => 'Velg lydenheten som mater radioen, før du spiller av en melding.',
			'settings.radio.voiceMessages.problemOutputMissing' => 'Lydenheten som mater radioen, er ikke tilkoblet.',
			'settings.radio.voiceMessages.problemInputMissing' => 'Opptaksenheten er ikke tilkoblet.',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'Lydenheten lot seg ikke åpne.',
			'settings.radio.voiceMessages.problemNotRecorded' => 'Den meldingen har ikke noe opptak ennå.',
			'settings.radio.voiceMessages.problemRecordingSilent' => 'Opptaksenheten fanget ikke opp noen lyd, så meldingen ble stående som den var. Sjekk inngangen, og at appen har lov til å bruke mikrofonen.',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => 'Radioen tar ikke imot lyd fra appen akkurat nå. Det krever en nettverkstilkobling til radioen.',
			'settings.radio.voiceMessages.problemSourceRefused' => 'Radioen ville ikke bytte sendelyden til appen, så meldingen stoppet. Still inn radioen til å sende lyden fra appen.',
			'settings.radio.voiceMessages.problemCannotKey' => 'Denne radioen kan ikke nøkles over CAT, så datamaskinen kan ikke spille av meldinger til den.',
			'settings.radio.voiceMessages.problemUnplayable' => 'Filen til den meldingen er ikke en lydfil appen kan spille av. Bruk en WAV-, FLAC- eller MP3-fil, eller ta den opp på nytt.',
			'settings.radio.voiceMessages.problemRecordingFailed' => 'Opptaket ble avbrutt, så meldingen ble stående som den var. Sjekk at opptaksenheten fortsatt er tilkoblet, og at det er plass på disken.',
			'settings.radio.voiceMessages.problemFileFailed' => 'Opptaket kunne ikke lagres på meldingens plass, så meldingen ble stående som den var.',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'Den meldingen trenger ord du ikke har tatt opp: ${words}.',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'Malen til den meldingen har et problem: ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => 'Meldinger som sies med dine ord, spilles av i en operasjon eller i Jakt, der det finnes en kontakt å si dem til.',
			'settings.radio.voiceMessages.problemNothingSaid' => 'Den meldingen sier ingenting for denne kontakten.',
			'settings.radio.voiceMessages.templateField' => 'Si med mine ord',
			'settings.radio.voiceMessages.templateHelp' => 'La stå tomt for å spille av opptaket. Ellers sies meldingen med ordene du har tatt opp, fylt ut for hver kontakt, med disse verdiene:',
			'settings.radio.voiceMessages.help' => 'Hjelp',
			'settings.radio.voiceMessages.helpTitle' => 'Si meldinger med dine ord',
			'settings.radio.voiceMessages.helpFullExample' => 'En hel melding:',
			'settings.radio.voiceMessages.helpExample' => 'Kallesignalet deres, rapporten deres og opptaket ditt av “QSL?”',
			'settings.radio.voiceMessages.playOnRadio' => 'Spill av på radioen',
			'settings.radio.voiceMessages.templateHelpCall' => 'Deres kallesignal',
			'settings.radio.voiceMessages.templateHelpReport' => 'Rapporten du gir dem',
			'settings.radio.voiceMessages.templateHelpMessage' => 'Opptaket til melding 2, spilt av slik det ble tatt opp',
			'settings.radio.voiceMessages.voiced' => 'Sagt med dine ord',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => 'Sier: ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => 'Ikke tatt opp ennå: ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => 'Åpne en operasjon for å se hva den vil si.',
			'settings.radio.voiceMessages.wordsDescription' => 'Bruk din egen stemme til kallesignaler, tall og mer.',
			'settings.radio.voiceWords.title' => 'Ordopptak',
			'settings.radio.voiceWords.callField' => 'Ord for operatør',
			'settings.radio.voiceWords.intro' => 'Ta opp hvert ord eller tall tre ganger, raskt etter hverandre, slik du sier det i et kallesignal. Lengre fraser tas opp bare én gang. Ta opp en innlesing til, opptil fem, så blander meldingene dem, og de høres aldri like ut to ganger.',
			'settings.radio.voiceWords.recordAnother' => 'Ta opp en til',
			'settings.radio.voiceWords.reading' => ({required Object n}) => 'Opptak ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => 'Første tagning ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => 'Midtre tagning ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => 'Siste tagning ${n}',
			'settings.radio.voiceWords.deleteReading' => 'Slett opptak',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => 'Slette dette opptaket av “${word}”?',
			'settings.radio.voiceWords.recordAll' => 'Ta opp alle',
			'settings.radio.voiceWords.deleteAll' => 'Slett alle',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => 'Slette alle opptak for ${call}?',
			'settings.radio.voiceWords.recordAllIntro' => 'Les hver av dem slik du ville gjort på lufta, og stopp. Hvert ord du sa, spilles av for seg: godta det og gå videre til neste, eller ta det opp på nytt.',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object missing, required Object total}) => 'Sett ${n}: ${missing} av ${total} gjenstår å ta opp',
			'settings.radio.voiceWords.recordAllDone' => 'Hvert ord har alle fem av hver tagning.',
			'settings.radio.voiceWords.reRecord' => 'Ta opp på nytt (Backspace)',
			'settings.radio.voiceWords.acceptNext' => 'Neste (Mellomrom)',
			'settings.radio.voiceWords.recordSpace' => 'Ta opp (Mellomrom)',
			'settings.radio.voiceWords.stopSpace' => 'Stopp (Mellomrom)',
			'settings.radio.voiceWords.skip' => 'Hopp over',
			'settings.radio.voiceWords.splitWordCount' => 'Kunne ikke finne alle ordene i den. Les den en gang til, litt tydeligere.',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => 'Si “${word} ${word} ${word}”, og trykk deretter Stopp.',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => 'Si “${words}”, og trykk deretter Stopp.',
			'settings.radio.voiceWords.notRecorded' => 'Ikke tatt opp',
			'settings.radio.voiceWords.addPhrase' => 'Legg til frase',
			'settings.radio.voiceWords.phraseField' => 'Frase, slik du skriver den i en melding',
			'settings.radio.voiceWords.deletePhrase' => 'Slett frase',
			'settings.radio.voiceWords.tryField' => 'Prøv å si',
			'settings.radio.voiceWords.pauseLetters' => 'Pause mellom bokstaver',
			'settings.radio.voiceWords.pauseWords' => 'Pause mellom ord',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => 'Hastighet',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => 'Avanserte innstillinger',
			'settings.radio.voiceWords.splitSilent' => 'Opptaket er stille.',
			'settings.radio.voiceWords.splitNotThreeTakes' => 'Kunne ikke finne tre tagninger. Si ordet tre ganger, raskt etter hverandre, og prøv igjen.',
			'settings.radio.voiceWords.splitLineCount' => 'Kunne ikke finne alle ordene i innlesingen. Les hvert ord tre ganger, med en pustepause mellom ordene.',
			'settings.radio.voiceWords.splitLinesTooClose' => 'Kunne ikke skille ordene fra hverandre. Ta en lengre pustepause mellom ordene.',
			'settings.radio.avoidZeroBeat.title' => 'Unngå nullsvevning på spots',
			'settings.radio.avoidZeroBeat.descriptionOn' => 'Stiller inn noen Hz ved siden av en CW-spot når en radio er tilkoblet, så ikke alle som svarer, roper på samme tone.',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'Stiller inn nøyaktig på den spottede frekvensen.',
			'settings.radio.zeroBeatRange.title' => 'Nullsvevning: Avviksområde',
			'settings.radio.zeroBeatRange.description' => 'Hvor langt fra den spottede frekvensen du havner, til hver side. Avviket er aldri nær null — da ville det blitt nullsvevning igjen.',
			'settings.help.title' => 'Hjelp og ressurser',
			'settings.help.description' => 'Fellesskap og brukerstøtte',
			'settings.help.forums' => 'Ham2K-forum',
			'settings.help.forumsDescription' => 'Finn hjelp, gi tilbakemelding, diskuter ideer…',
			'settings.help.chat' => 'Ham2K-chat',
			'settings.help.chatDescription' => 'Discord-serveren for nettfellesskapet vårt',
			'settings.help.youtube' => 'Ham2K YouTube',
			'settings.help.youtubeDescription' => 'Videoer og direktesendinger',
			'settings.help.instagram' => 'Ham2K Instagram',
			'settings.help.instagramDescription' => 'Fordi du ikke kan ha for mange bilder…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => 'Følg oss for nyheter og oppdateringer',
			'settings.help.contact' => 'Kontakt oss',
			'settings.help.contactDescription' => 'help@ham2k.com — men prøv forumet eller chatten først!',
			'settings.exports.title' => 'Eksport og import',
			'settings.exports.fileOptions' => 'Alternativer for fileksport',
			'settings.exports.services' => 'Tjenester',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}: ${identity}',
			'settings.assistants.title' => 'Assistenter',
			'settings.assistants.on' => 'Følger med mens en operasjon er åpen',
			'settings.assistants.off' => 'Av',
			'settings.assistants.connectedApps' => 'Tilkoblede apper',
			'settings.assistants.connectedAppsHint' => 'Agentapper på denne datamaskinen, som Claude eller Gemini, kan koble til Ham2K Power Logger gjennom kommandoen halo-mcp, med din godkjenning.',
			'settings.assistants.setupCommand' => 'Kommandoen halo-mcp',
			'settings.assistants.setupClaudeCode' => 'Legg til i Claude Code',
			'settings.assistants.setupOtherApps' => 'Legg til i en annen agentapp',
			'settings.assistants.setupOtherAppsDescription' => 'Kopierer mcpServers-oppføringen som Claude Desktop, Cursor, Gemini CLI og andre leser',
			'settings.assistants.setupCopied' => 'Kopiert til utklippstavlen',
			'settings.assistants.setupNoCommand' => 'Denne builden av Ham2K Power Logger inneholder ikke kommandoen halo-mcp.',
			'settings.assistants.setupMoveApp' => 'Ham2K Power Logger kjører fra en midlertidig plassering. Flytt appen til Programmer-mappen og åpne den derfra for å sette opp en agentapp.',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => 'Et annet program bruker port ${port}, eller systemet har reservert den, så agentapper kan ikke koble til.',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'Ham2K Power Logger kunne ikke lytte på port ${port}, så agentapper kan ikke koble til. Appen fortsetter å prøve.',
			'settings.assistants.appWatch' => 'Bare følge med',
			'settings.assistants.appChange' => 'Følge med og gjøre endringer',
			'settings.assistants.appRemove' => 'Fjern',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · tilkoblet nå',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}, startet av ${launcher}',
			'settings.agentLink.title' => ({required Object name}) => 'Tillate ${name}?',
			'settings.agentLink.body' => ({required Object name}) => '${name} ber om å få bruke Ham2K Power Logger.',
			'settings.agentLink.bodyLauncher' => ({required Object name, required Object launcher}) => '${name}, startet av ${launcher}, ber om å få bruke Ham2K Power Logger.',
			'settings.agentLink.watch' => 'Følge med',
			'settings.agentLink.watchDetail' => 'Lese operasjonene dine og QSOene i dem, spots, radioen og utstyret ditt, følge med på det du gjør mens du logger, og vise meldinger.',
			'settings.agentLink.change' => 'Gjøre endringer',
			'settings.agentLink.changeDetail' => 'Fylle ut QSOen, merke spots, styre radioen og utstyret, og endre innstillinger og oppsett.',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name} sluttet å vente. Hvis du tillater den, slipper den inn neste gang den kobler til.',
			'settings.agentLink.warning' => 'Tillat bare en app du har startet selv. Navnet er det appen selv oppgir, og du kan endre eller fjerne det den får gjøre, i Innstillinger, under Tilkoblede apper.',
			'settings.agentLink.deny' => 'Ikke tillat',
			'settings.agentLink.allow' => 'Tillat',
			'settings.extensionSections.activities' => 'Aktiviteter',
			'settings.extensionSections.hunting' => 'Jakt',
			'settings.extensionSections.contests' => 'Konkurranser',
			'settings.extensionSections.lookups' => 'Oppslag',
			'settings.extensionSections.dashboard' => 'Dashbord',
			'settings.map.title' => 'Kart',
			'settings.map.style.title' => 'Kartstil',
			'settings.map.showCallsigns.title' => 'Vis kallesignaler',
			'settings.map.showCallsigns.description' => 'Hver kontakt er en brikke med kallesignalet sitt, i båndets farge',
			'settings.map.showGrayline.title' => 'Vis grålinjen',
			'settings.map.showGrayline.description' => 'Skyggelegger nattsiden av jorda, med tussmørket som en gradient',
			'settings.map.movement.title' => 'Kartbevegelser',
			'settings.map.movement.zoomLine' => 'Zoom inn på linjen til gjeldende QSO',
			'settings.map.movement.zoomLocation' => 'Zoom inn på plasseringen til gjeldende QSO',
			'settings.map.movement.centerLine' => 'Sentrer på linjen til gjeldende QSO',
			'settings.map.movement.centerLocation' => 'Sentrer på plasseringen til gjeldende QSO',
			'settings.map.movement.none' => 'Ikke endre kartvisningen',
			'settings.map.framing.title' => 'Kartutsnitt',
			'settings.map.framing.allQsos' => 'Tilpass utsnittet til alle QSOer',
			'settings.map.framing.country' => 'Tilpass utsnittet til landet vårt',
			'settings.map.framing.continent' => 'Tilpass utsnittet til kontinentet vårt',
			'settings.map.framing.world' => 'Vis hele verden i utsnittet',
			'settings.map.framing.none' => 'Ikke endre kartvisningen',
			'settings.map.styleOpts.automatic' => 'Automatisk',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => 'Integrasjoner',
			'settings.linkSenders.title' => 'Lenker fra andre apper',
			'settings.linkSenders.unknownSender' => 'Alle andre apper',
			'settings.linkSenders.allowed' => 'Tillatt',
			'settings.linkSenders.denied' => 'Avslått',
			'settings.linkSenders.remove' => 'Fjern',
			'settings.privacy.title' => 'Personvern',
			'settings.privacy.shareAppData.title' => 'Del data om bruken din',
			'settings.privacy.shareAppData.descriptionOn' => 'Hjelper oss med å forbedre appen ved å dele bruks-, konfigurasjons-, krasj- og ytelsesdata',
			'settings.privacy.shareAppData.descriptionOff' => 'Holder appbruksdata private.\nHam2K-teamet vil ikke kunne oppdage krasj eller andre problemer.',
			'settings.privacy.shareOpData.title' => 'Del operasjonsdata',
			'settings.privacy.shareOpData.descriptionOn' => 'Deler noen operasjonsdata offentlig og med andre brukere',
			'settings.privacy.shareOpData.descriptionOff' => 'Holder operasjonsdata private',
			'settings.privacy.privacyPolicy' => 'Personvernpolicy',
			'settings.privacy.termsOfService' => 'Tjenestevilkår',
			'settings.operatorCall' => 'Operatørkallesignal',
			'settings.sync.title' => 'Skysynkronisering',
			'settings.sync.moreSettings' => 'Flere synkroniseringsinnstillinger',
			'settings.sync.enable' => 'Aktiver synkronisering',
			'settings.sync.deviceKey' => 'Enhetsnøkkel',
			'settings.peers.title' => 'Andre enheter',
			'settings.peers.enable' => 'Koble til andre enheter',
			'settings.peers.enableDescription' => 'Tillat deling av operasjoner, logging, CAT og GPS med andre enheter over det lokale nettverket',
			'settings.peers.bleEnable' => 'Koble til over Bluetooth',
			'settings.peers.bleDescription' => 'Bruk Bluetooth LE for å koble til selv om det ikke finnes noe lokalt nettverk',
			'settings.peers.thisDevice' => 'Denne enheten',
			'settings.peers.deviceName' => 'Navn',
			'settings.peers.deviceNameHint' => 'Hvordan denne enheten vises for andre enheter',
			'settings.peers.pairedDevices' => 'Koblede enheter',
			'settings.peers.noPairedDevices' => 'Ingen koblede enheter ennå. Slå på dette på en annen enhet på dette nettverket for å koble dem sammen.',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'Kan ikke lese de koblede enhetene dine: ${error}',
			'settings.peers.nearby' => 'I nærheten',
			'settings.peers.connected' => 'Tilkoblet',
			'settings.peers.viaBluetooth' => 'via Bluetooth',
			'settings.peers.connecting' => 'Kobler til…',
			'settings.peers.syncing' => 'Synkroniserer…',
			'settings.peers.waitingForThem' => 'Venter på den andre enheten',
			'settings.peers.notConnected' => 'Ikke tilkoblet',
			'settings.peers.wantsToPair' => 'vil dele denne operasjonen',
			'settings.peers.allow' => 'Tillat',
			'settings.peers.link' => 'Koble',
			'settings.peers.reject' => 'Avvis',
			'settings.peers.forget' => 'Glem',
			'settings.peers.forgetTitle' => ({required Object name}) => 'Glemme ${name}?',
			'settings.peers.forgetBody' => 'Den slutter å synkronisere med denne enheten. Du kan tillate den igjen senere, og kontakter som allerede er logget, beholdes.',
			'settings.peers.pairTitle' => ({required Object name}) => 'Koble sammen med ${name}',
			'settings.peers.pairBody' => 'Denne enheten er på det lokale nettverket ditt og vil koble til.',
			'settings.peers.pairBodyBle' => 'Denne enheten er i nærheten og vil koble til over Bluetooth LE.',
			'settings.peers.pairIdLabel' => 'Enhets-ID',
			'settings.peers.pairWarning' => 'Koble bare sammen med enheter du kjenner igjen. Alle enheter på dette nettverket kan sende en forespørsel.',
			'settings.peers.pairWarningBle' => 'Koble bare sammen med enheter du kjenner igjen. Alle enheter i nærheten kan sende en forespørsel.',
			'settings.peers.problem' => ({required Object error}) => 'Kan ikke nå det lokale nettverket: ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth: ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => 'Tilkoblet ${device}',
			'settings.peers.statusLost' => ({required Object device}) => 'Mistet tilkoblingen til ${device}',
			'settings.peers.statusLeft' => ({required Object device}) => '${device} koblet fra',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '1 kontakt fra ${device} kunne ikke lagres her. Den ble hoppet over, slik at resten av loggen kunne synkroniseres.', other: '${formatted} kontakter fra ${device} kunne ikke lagres her. De ble hoppet over, slik at resten av loggen kunne synkroniseres.', ), 
			'settings.peers.statusPerma' => ({required Object connected, required Object linked}) => 'Andre enheter: ${connected} av ${linked} tilkoblet',
			'settings.peers.screenEnable' => 'Del skjermer og vinduer',
			'settings.peers.screenDescription' => 'Tillat andre enheter å vise skjermer eller vinduer fra denne datamaskinen',
			'settings.peers.screenSources' => 'Skjermer og vinduer',
			'settings.peers.screenRefresh' => 'Oppdater listen',
			'settings.peers.screenUnsupportedPlatform' => 'Denne enheten kan ikke dele skjermen sin. macOS kan det; alle enheter kan vise en skjerm som deles av en annen.',
			'settings.peers.screenUnsupportedVersion' => 'Skjermdeling krever macOS 12.3 eller nyere. Denne enheten kan likevel vise en skjerm som deles av en annen.',
			'settings.peers.screenNeedsPermission' => 'macOS trenger tillatelsen din til å ta opp skjermen før denne appen kan dele en.',
			'settings.peers.screenGrantPermission' => 'Be om tillatelse',
			'settings.peers.screenRelaunchAfterGranting' => 'Tillat det i Systeminnstillinger under Personvern og sikkerhet → Skjermopptak, og avslutt og åpne denne appen på nytt — macOS forteller bare en app om endringen neste gang den starter.',
			'settings.peers.screenProblem' => ({required Object error}) => 'Skjermdeling: ${error}',
			'settings.peers.screenChooseTitle' => 'Velg hva som skal deles',
			'settings.peers.screenChooseButton' => 'Velg hva som skal deles…',
			'settings.peers.screenTabScreens' => 'Skjermer',
			'settings.peers.screenTabApps' => 'Apper',
			'settings.peers.screenTabWindows' => 'Vinduer',
			'settings.peers.screenTabEmpty' => 'Fant ingenting av denne typen.',
			'settings.peers.screenSharedSummaryNone' => 'Ingenting valgt ennå.',
			'settings.peers.screenThisDevice' => 'Denne enheten',
			'settings.peers.screenSharedTo' => ({required Object devices}) => 'Vises på ${devices}',
			'settings.peers.screenSharedToNobody' => 'Vises ikke',
			'settings.peers.screenStopSharing' => ({required Object name}) => 'Slutt å dele ${name}',
			'settings.developerMode' => 'Utviklermodus',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} er en støttespiller for Ham2K',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} kunne være en støttespiller for Ham2K',
			'settings.supporter.contribute' => 'Bidra',
			'settings.supporter.badge' => ({required Object year}) => 'Støttespillermerke ${year}',
			'settings.syncPanel.subscription' => 'Abonnement',
			'settings.syncPanel.subscribe' => 'Abonner',
			'settings.syncPanel.subscribeDescription' => 'Gratisplanen synkroniserer de siste 7 dagene dine mellom to enheter med begrenset hastighet. Et abonnement synkroniserer alle operasjonene dine mellom alle enhetene dine med full hastighet.',
			'settings.syncPanel.subscribed' => 'Abonnerer',
			'settings.syncPanel.subscribedDescription' => 'Takk for at du abonnerer! Alt synkroniseres med full hastighet mellom alle enhetene dine. Trykk for å administrere.',
			'settings.syncPanel.purchasePending' => 'Fullfør kjøpet i nettleseren. Det vises her når det er gjennomført.',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => 'Synkroniseringsserveren godtok ikke abonnementet: ${error}',
			'settings.syncPanel.purchaseUnavailable' => 'Kjøp går til synkroniseringskontoen din, og den kunne ikke nås. Prøv igjen når du er på nett.',
			'settings.syncPanel.manageUnavailable' => 'Administrasjonssiden for abonnementet ditt kan ikke åpnes akkurat nå. Et abonnement som er kjøpt på en telefon, administreres i appbutikken på den telefonen.',
			'settings.syncPanel.configuration' => 'Synkroniseringskonfigurasjon',
			'settings.syncPanel.enableTitle' => 'Synkroniser med Ham2K Log Filer',
			'settings.syncPanel.enabledDescription' => 'Sikkerhetskopierer og synkroniserer loggen din mellom enheter',
			'settings.syncPanel.disabledDescription' => 'Av — blir bare på denne enheten',
			'settings.syncPanel.syncing' => 'Synkroniserer',
			'settings.syncPanel.account' => 'Konto',
			'settings.syncPanel.refresh' => 'Oppdater',
			'settings.syncPanel.switchAccounts' => 'Bytt konto',
			'settings.syncPanel.switchAccountsDescription' => 'Koble denne enheten til en annen konto med QR-kode eller e-post',
			'settings.syncPanel.connectionRequests' => 'Tilkoblingsforespørsler',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'En enhet venter på å bli koblet til denne kontoen', other: '${n} enheter venter på å bli koblet til denne kontoen', ), 
			'settings.syncPanel.accountEmailTitle' => 'E-post for kontoen',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => 'Bekreftelse sendt til ${email}. Åpne lenken der for å fullføre endringen.',
			'settings.syncPanel.resendConfirmation' => 'Send bekreftelses-e-post på nytt',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => 'Venter på ${email}',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => 'Sendt på nytt til ${email}.',
			'settings.syncPanel.deviceLinked' => 'Den enheten er nå koblet til denne kontoen.',
			'settings.syncPanel.checking' => 'Sjekker…',
			'settings.syncPanel.notLinked' => 'Ikke koblet til ennå',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => 'Erstatt lokale data?',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} operasjon', other: '${n} operasjoner', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} QSO', other: '${n} QSOer', ), 
			'settings.syncPanel.counts' => 'Synkroniserte data',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'Denne enheten: ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'Venter på opplasting: ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'Denne enheten: sjekker…',
			'settings.syncPanel.countsServerChecking' => 'Server: sjekker…',
			'settings.syncPanel.countsServerUnavailable' => 'Server: ikke tilgjengelig',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'Dette sikkerhetskopierer og fjerner ${operations} og ${qsos} fra denne enheten, og laster deretter ned kontoens data i stedet. Sikkerhetskopien blir liggende i databasen på denne enheten.',
			'settings.syncPanel.replace' => 'Erstatt',
			'settings.syncPanel.pendingBannerTitle' => 'Ny Ham2K Log Filer-konto oppdaget',
			'settings.syncPanel.pendingBannerBody' => 'Behold de eksisterende operasjonene og QSOene på denne enheten og kombiner dem med kontoen, eller erstatt dem med kontoens data (en sikkerhetskopi blir uansett liggende på denne enheten).',
			'settings.syncPanel.combine' => 'Kombiner',
			'settings.syncPanel.authIssueTitle' => 'Synkroniseringen kan ikke koble til',
			'settings.syncPanel.authIssueText' => 'Ham2K Log Filer avviser stadig denne enheten. Sjekk kallesignalet ditt i synkroniseringsinnstillingene.',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => 'Loggen er ikke sikkerhetskopiert siden ${time}',
			'settings.syncPanel.stuckText' => 'Synkroniseringen mislykkes stadig. Det du logger, blir liggende på denne enheten til den kommer gjennom.',
			'settings.syncPanel.openSettings' => 'Åpne synkroniseringsinnstillinger',
			'settings.accounts.title' => 'Kontoer, tjenester og datakilder',
			'settings.accounts.none' => 'Ingen aktive utvidelser med kontoer',
			'settings.accounts.notConfigured' => 'Ikke konfigurert',
			'settings.accounts.connected' => 'Tilkoblet',
			'settings.accounts.cancelLogin' => 'Avbryt innlogging',
			'settings.accounts.openInBrowser' => 'Åpne i nettleser',
			'settings.accounts.loggedInAs' => ({required Object identity}) => 'Logget inn som ${identity}',
			'settings.accounts.pressSaveToKeep' => 'Trykk på Lagre for å beholde denne kontoen tilkoblet.',
			'settings.accounts.connectedTo' => ({required Object label}) => 'Koblet til ${label}',
			'settings.accounts.connect' => 'Koble',
			'settings.accounts.signsInAt' => ({required Object host, required Object extension}) => 'Logger inn hos ${host}, for ${extension}',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'Denne innloggingen er registrert på ${owner}, så ${extension} kan ikke bruke den',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => 'En annen tjeneste svarte på innloggingen til ${extension}, så den ble stoppet',
			'settings.accounts.disconnect' => 'Koble fra',
			'settings.accounts.connectedAs' => 'Tilkoblet som',
			'settings.accounts.test' => 'Test',
			'settings.accounts.chooseFile' => 'Velg fil…',
			'settings.accounts.removeFile' => 'Fjern',
			'settings.accounts.noFileChosen' => 'Ingen fil valgt',
			'settings.accounts.fileChosen' => 'Fil valgt',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name} er for stor: denne kontoen tar en fil på opptil ${size} KB',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name} er for stor: denne kontoen tar en fil på opptil ${size} byte',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'Kunne ikke lese den filen: ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name} er tom',
			'settings.accounts.certificatePassword' => 'Passord for denne sertifikatfilen',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'Passordet åpner ikke ${name}',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name} inneholder ingen privat nøkkel og kan derfor ikke signere. Lagre sertifikatet på nytt, sammen med nøkkelen',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} er ikke en sertifikatfil (.p12)',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name} inneholder et sertifikat denne appen ikke kan signere med',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'Denne enheten har ingen nøkkel for ${name}. Velg filen på nytt for å signere herfra',
			'settings.accounts.saveFailed' => ({required Object error}) => 'Lagring mislyktes: ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'Innlogging mislyktes: ${error}',
			'settings.accounts.lookupFailed' => 'Kontoer er utilgjengelige akkurat nå — prøv igjen om et øyeblikk',
			'settings.accounts.browserLoginTitle' => 'Fullfør innloggingen i nettleseren',
			'settings.accounts.relayLoginWaiting' => 'Venter på at du fullfører innloggingen — dette fortsetter automatisk når du er ferdig.',
			'settings.accounts.loginNoResponse' => 'Innloggingen har ikke svart denne enheten ennå. Hvis du allerede er ferdig i nettleseren, avbryt og prøv å koble til på nytt.',
			'settings.accounts.relayLoginNotOpened' => 'Ham2K Power Logger kunne ikke åpne nettleseren din automatisk. Bruk knappen nedenfor for å åpne innloggingssiden selv.',
			'settings.accounts.relayLoginUnavailable' => 'Kunne ikke nå synkroniseringsserveren som trengs for å fullføre denne innloggingen. Sjekk tilkoblingen din og prøv igjen.',
			'settings.accounts.loginIncompleteResponse' => 'Det innloggingsforsøket ble ikke fullført riktig. Vennligst prøv å koble til på nytt.',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'innloggingstjenesten ville ikke veksle inn koden (HTTP ${status})',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'innloggingstjenesten ville ikke veksle inn koden (HTTP ${status}: ${code})',
			'settings.accounts.tokenReplyUnreadable' => 'innloggingstjenesten svarte uten tokenene',
			'settings.accounts.noKeyringTitle' => 'Kontoinnlogginger kan ikke lagres',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'Ham2K Power Logger får ikke kontakt med en nøkkelringtjeneste på denne datamaskinen, så kontoinnlogginger kan ikke lagres eller leses — tilkobling av en konto vil mislykkes til dette er ordnet. Installer og start **gnome-keyring**, **KWallet** eller **KeePassXC**, eller lås opp nøkkelringen du allerede har, og start deretter på nytt. Logging, eksport og datafiler påvirkes ikke; loggsynkronisering er av så lenge dette varer.',
			'settings.accounts.noKeyringInline' => 'Innlogginger kan ikke lagres: nøkkelringen på denne datamaskinen kan ikke nås. Installer og start gnome-keyring, KWallet eller KeePassXC, eller lås opp den du har.',
			'settings.accounts.noSecureStorageInline' => 'Innlogginger kan ikke lagres: den sikre lagringen på denne datamaskinen kan ikke nås.',
			'settings.station.title' => 'Stasjonsoppsett og CAT-styring',
			'settings.station.none' => 'Ikke noe utstyr konfigurert',
			'settings.station.add' => 'Legg til',
			'settings.station.addTitle' => 'Legg til utstyr',
			'settings.station.searchHint' => 'Søk etter utstyr',
			'settings.station.noMatches' => 'Ingen treff',
			'settings.station.detectedEquipment' => 'Oppdaget utstyr',
			'settings.station.discoveryUnavailable' => ({required Object error}) => 'Kan ikke lytte etter radioer: ${error}',
			'settings.station.edit' => 'Rediger utstyr',
			'settings.station.name' => 'Navn',
			'settings.station.nameDescription' => 'Hva du kaller det — "Venstre radio". Valgfritt.',
			'settings.station.transport' => 'Tilkobling',
			'settings.station.transportOther' => 'Annet…',
			'settings.station.speExpertNotes' => '- **Lukk SPEs Term-program først.** Porten på forsterkeren tar ett program om gangen, og USB- og RS-232-portene kan ikke brukes samtidig.\n- **Slå på holder forsterkeren på.** Det setter portens DTR-linje høy og holder den høy, slik SPEs eget program gjør, og denne forsterkeren husker det, så linjen settes høy igjen ved hver tilkobling. Så lenge den er høy, kan ikke forsterkerens egen strømbryter slå den av. Slå av setter linjen lav og slår av forsterkeren. Å avslutte appen eller trekke ut kabelen kan også slå den av.\n- **Forsterkeren velger bånd selv** ut fra radioens CAT- eller bånddata, slik den gjør uten appen. Bånd ned og Bånd opp flytter den bare ett trinn for hånd.',
			'settings.station.serialTcpNotes' => 'En nettverksbasert seriebro (ser2net, en seriell enhetsserver, socat) gjør utstyrets serieport tilgjengelig på en TCP-socket, og appen snakker med utstyret gjennom broen som gjennom en kabel. Oppgi broens adresse og port, ikke utstyrets.\n\n- **Kun råmodus.** En bro i telnet- eller RFC 2217-modus legger sine egne byte inn i datastrømmen, og utstyret leser dem som søppel. I ser2net setter du tilkoblingens accepter til ren `tcp`, uten `telnet`.\n- **Broen bestemmer hastigheten**, og den må samsvare med utstyrets egen hastighet, som med en kabel. Sett Hastighet under Avanserte innstillinger til det samme, så appen tilpasser tempoet til den linjen. En linje utstyret trenger holdt høy, som RTS på en Kenwood eller DTR på en SPE-forsterker, er det også broen som må holde: appen kan ikke styre den.\n- **Én klient om gangen.** De fleste broer tar én tilkobling per port og legger straks på for alle andre. Tilkoblingen mislykkes da med broens begrunnelse, eller, når broen ikke gir noen, med beskjed om at noe annet kanskje har porten, for eksempel et loggprogram, WSJT-X eller rigctld på stasjonen.\n- **Appen venter et halvt sekund etter tilkobling** før den sender noe, mens broen åpner serieporten: en bro forkaster det som kommer før det.',
			'settings.station.serialTcpBaudRateDescription' => 'Hastigheten broen kjører radioens serieport med: radioens CAT-hastighet. Det er broens egen innstilling som bestemmer den; dette forteller appen hvor rask den linjen er.',
			'settings.station.moreBand' => 'Mer',
			'settings.station.host' => 'Adresse',
			'settings.station.hostDescription' => 'Radioens vertsnavn eller IP-adresse på nettverket ditt.',
			'settings.station.port' => 'Port',
			'settings.station.hostRequired' => 'En adresse er påkrevd',
			'settings.station.portInvalid' => 'Porten må være mellom 1 og 65535',
			'settings.station.listenPort' => 'Lytt på port',
			'settings.station.listenPortDescription' => 'Porten som appen som deler GPS-en, er satt til å sende til.',
			'settings.station.listeningOn' => ({required Object port}) => 'Lytter på port ${port}',
			'settings.station.connect' => 'Koble til',
			'settings.station.disconnect' => 'Koble fra',
			'settings.station.stopConnecting' => 'Stopp tilkobling',
			'settings.station.remove' => 'Fjern',
			'settings.station.removeTitle' => ({required Object name}) => 'Fjerne ${name}?',
			'settings.station.removeMessage' => 'Dette fjerner det bare fra appen. Utstyrets egne innstillinger forblir som de er.',
			'settings.station.unknownType' => ({required Object typeKey}) => 'Ukjent utstyrstype "${typeKey}"',
			'settings.station.report' => 'Rapporter',
			'settings.station.reportTitle' => 'Rapporter denne radioen',
			'settings.station.reportIntro' => 'Fortell oss hvilken radio dette egentlig er, og hvordan det gikk. Rapporten din blir et kort som Ham2K-teamet leser, og det du skriver om hvordan du fikk den til å virke, kan komme til å hjelpe neste operatør med samme rigg.',
			'settings.station.reportManufacturer' => 'Produsent',
			'settings.station.reportManufacturerDescription' => 'Hvem som lager den — Icom, Yaesu, Kenwood, Elecraft…',
			'settings.station.reportManufacturerRequired' => 'En produsent er påkrevd',
			'settings.station.reportModel' => 'Modell',
			'settings.station.reportModelDescription' => 'Modellen, slik radioen selv kaller den — "IC-7300", "FT-991A".',
			'settings.station.reportModelRequired' => 'En modell er påkrevd',
			'settings.station.reportOutcome' => 'Hvordan gikk det?',
			'settings.station.reportOutcomeWorks' => 'Virket bra',
			'settings.station.reportOutcomeIssues' => 'Virket, med problemer',
			'settings.station.reportOutcomeFails' => 'Virket ikke i det hele tatt',
			'settings.station.reportOutcomeRequired' => 'Vennligst fortell oss hvordan det gikk',
			'settings.station.reportComments' => 'Kommentarer',
			'settings.station.reportCommentsPlaceholder' => 'Hva som virket, hva som ikke virket, noe som overrasket deg.',
			'settings.station.reportHints' => 'Feilsøkingstips',
			'settings.station.reportHintsPlaceholder' => 'Vil du foreslå noen feilsøkingstips til andre brukere?',
			'settings.station.reportSend' => 'Send rapport',
			'settings.station.reportSending' => 'Sender rapporten din…',
			'settings.station.reportSent' => ({required Object ref}) => 'Takk — rapporten din ble registrert som ${ref}.',
			'settings.station.reportSentNoRef' => 'Takk — rapporten din ble sendt.',
			'settings.station.reportFailed' => ({required Object error}) => 'Rapporten ble ikke sendt: ${error}',
			'settings.station.troubleshootingNotes' => 'Feilsøkingsnotater',
			'settings.station.mainVfo' => 'Hoved-VFO',
			'settings.station.serialPort' => 'Serieport',
			'settings.station.serialPortDescription' => 'Porten der radioens CAT-grensesnitt dukker opp.',
			'settings.station.serialPortRequired' => 'Velg en serieport',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => 'port ${n} av ${total}',
			'settings.station.serialPortSuggested' => 'foreslått',
			'settings.station.serialPortJustNow' => 'Nylig tilkoblet',
			'settings.station.serialPortNoDriver' => 'ingen driver',
			'settings.station.serialDeviceRequest' => 'Legg til en USB-enhet…',
			'settings.station.bleDevice' => 'Bluetooth LE-enhet',
			'settings.station.bleDeviceDescription' => 'Seriebroen radioen din er tilkoblet gjennom, for eksempel en LiNK500MP i Mode 4 eller en BLE-serieadapter.',
			'settings.station.bleScan' => 'Søk etter Bluetooth LE-enheter…',
			'settings.station.bleScanNoneFound' => 'Ingen Bluetooth LE-enheter funnet. Sjekk at broen er på, i nærheten og i Bluetooth LE-modus (Mode 4 på en LiNK500MP).',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'Bluetooth LE-søket kunne ikke kjøres: ${reason}',
			'settings.station.bleOff' => 'Bluetooth er slått av.',
			'settings.station.bleDenied' => 'Bluetooth-tillatelse ble ikke gitt. Tillat det i systeminnstillingene, og prøv igjen.',
			'settings.station.bleUnsupported' => 'Denne enheten har ikke Bluetooth LE.',
			'settings.station.bleStarting' => 'Bluetooth starter fortsatt opp. Prøv igjen om et øyeblikk.',
			'settings.station.bleConnectFailed' => 'Kan ikke nå Bluetooth LE-enheten. Sjekk at den er på, i nærheten og ikke koblet til en annen app.',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'Denne Bluetooth LE-enheten har ingen serietjeneste appen kjenner igjen. Vennligst rapporter den sammen med tjenestene dens: ${services}',
			'settings.station.baudRate' => 'Hastighet (baud)',
			'settings.station.baudRateDescription' => 'Må samsvare med radioens CAT-meny. Ved avvik sender radioen tilbake søppel og ingen feilmelding.',
			'settings.station.serialRtsHigh' => 'Hold RTS høy',
			'settings.station.serialRtsHighDescription' => 'Bare for en radio som venter på RTS før den svarer, for eksempel en Yaesu med CAT RTS slått på. På en Digirig, en SignaLink og de fleste hjemmelagde kabler er RTS PTT, og å holde den høy får radioen til å sende.',
			'settings.station.serialDtrHigh' => 'Hold DTR høy',
			'settings.station.serialDtrHighDescription' => 'Bare for et CAT-grensesnitt som får strømmen sin fra DTR, som enkelte RS-232-kabler for FT-817. På mange kabler nøkler DTR CW eller PTT, og å holde den høy får radioen til å sende.',
			'settings.station.serialUsbDriver' => 'USB-brikkedriver',
			'settings.station.serialUsbDriverDescription' => 'Automatisk kjenner igjen de fleste adaptere. Velg brikken bare for en adapter som portlisten sier mangler driver — emballasjen eller en liste over USB-enheter oppgir hvilken brikke det er.',
			'settings.station.serialUsbDriverAuto' => 'Automatisk',
			'settings.station.civAddress' => 'Radioens CI-V-adresse',
			'settings.station.civAddressDescription' => 'Heksadesimalt, slik den vises i radioens CI-V-meny. IC-705 leveres med A4.',
			'settings.station.civAddressInvalid' => 'En CI-V-adresse er to heksadesimale sifre, 01 til FF',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'Slice ${letter} i denne appen',
			'settings.station.flexSliceOnApp' => ({required Object letter, required Object app}) => 'Slice ${letter} i ${app}',
			'settings.station.flexSliceOnAppAt' => ({required Object letter, required Object app, required Object station}) => 'Slice ${letter} i ${app} på ${station}',
			'settings.station.flexSliceAt' => ({required Object letter, required Object station}) => 'Slice ${letter} på ${station}',
			'settings.station.flexNewSlice' => 'Ny slice',
			'settings.station.flexNewSliceRefused' => 'Radioen åpnet ikke en ny slice',
			'settings.station.flexCloseSliceRefused' => 'Radioen lukket ikke slicen',
			'settings.station.flexStationRefused' => 'Radioen avviste denne appen som stasjon',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'Ikke nøklet: Prøver fortsatt å nå ${station}, som styrer slicen',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'Kan ikke lytte her: utgangen ${name} er ikke tilkoblet',
			'settings.station.audioProblemOutputOpen' => 'Kan ikke lytte her: lydutgangen lot seg ikke åpne',
			'settings.station.audioProblemRoute' => 'Kan ikke lytte her: denne appen kunne ikke rute lyden sin',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'Kan ikke lytte her: lydkortet ${name} er ikke tilkoblet',
			'settings.station.audioProblemReceiveCardOpen' => 'Kan ikke lytte her: lydkortet lot seg ikke åpne',
			'settings.station.audioProblemDaxChannels' => 'Kan ikke lytte her: alle DAX-kanaler på radioen er opptatt',
			'settings.station.audioProblemStream' => 'Kan ikke lytte her: radioen avviste lydstrømmen',
			'settings.station.audioProblemStreamUnanswered' => 'Kan ikke lytte her: radioen svarte ikke da den ble bedt om lyden',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'Kan ikke snakke her: mikrofonen ${name} er ikke tilkoblet',
			'settings.station.audioProblemMicrophoneOpen' => 'Kan ikke snakke her: mikrofonen lot seg ikke åpne',
			'settings.station.audioProblemTalkStream' => 'Kan ikke snakke her: radioen avviste mikrofonstrømmen',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'Kan ikke snakke her: lydkortet ${name} er ikke tilkoblet',
			'settings.station.audioProblemTalkCardOpen' => 'Kan ikke snakke her: lydkortet lot seg ikke åpne',
			'settings.station.audioProblemTalkCardRefused' => 'Kan ikke sende: radioen godtok ikke lyden fra datamaskinen',
			'settings.station.audioProblemTalkNotReady' => 'Kan ikke snakke her ennå: radioen har ikke tatt imot mikrofonstrømmen',
			'settings.station.audioProblemIpv4' => 'Lyden kan ikke gå gjennom denne datamaskinen: koble til radioen på en IPv4-adresse',
			'settings.station.audioProblemEngine' => 'Lyden kan ikke gå gjennom denne datamaskinen: lydmotoren i denne appen ville ikke starte',
			'settings.station.flexStationNameComputer' => 'SmartSDR-navn for denne datamaskinen',
			'settings.station.flexStationNameDevice' => 'SmartSDR-navn for denne enheten',
			'settings.station.flexStationNameDescription' => 'Navnet SmartSDR og radioens andre stasjoner viser denne appens egne slicer under. Står feltet tomt, brukes navnet på dette systemet.',
			'settings.station.flexCloseSlice' => 'Lukk slice',
			'settings.station.flexSliceInvalid' => 'Velg en av radioens slicer, A til H',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'Slice ${letter} er ikke i bruk på denne radioen — velg en annen slice, eller opprett den i SmartSDR',
			'settings.station.listenToAudio' => 'Lytt til lyd',
			'settings.station.fullDuplex' => 'Full dupleks',
			'settings.station.fullDuplexOn' => 'Radioens andre slicer fortsetter å motta mens den sender',
			'settings.station.fullDuplexOff' => 'Radioens andre slicer dempes mens den sender',
			'settings.station.fullDuplexRefused' => 'Radioen ville ikke endre Full dupleks',
			'settings.station.audioMixing' => 'Lydmiksing',
			'settings.station.audioVolume' => 'Volum',
			'settings.station.audioOutput' => 'Utgang',
			'settings.station.audioOutputDefault' => 'Systemets standardutgang',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name} (enhetene kunne ikke listes opp)',
			'settings.station.audioOnThisComputer' => 'På denne datamaskinen',
			'settings.station.audioOnThisDevice' => 'På denne enheten',
			'settings.station.audioOnTheRadio' => 'På radioen',
			'settings.station.audioThroughCard' => ({required Object name}) => 'Gjennom ${name}',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}: ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'V',
			'settings.station.audioBalanceRightShort' => 'H',
			'settings.station.audioBalanceOf' => ({required Object name}) => 'Balanse for ${name}',
			'settings.station.audioBalanceCentered' => 'Sentrert',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '${percent}% til venstre',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '${percent}% til høyre',
			'settings.station.audioMute' => ({required Object name}) => 'Demp ${name}',
			'settings.station.audioUnmute' => ({required Object name}) => 'Slå på lyden for ${name}',
			'settings.station.audioMixAllMuted' => 'Dempet',
			'settings.station.audioMixMuted' => ({required Object names}) => 'Dempet: ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name} (ikke tilkoblet)',
			'settings.station.receiveAudioDelay' => 'Maks bufring av mottakslyd',
			'settings.station.receiveAudioDelayDescription' => 'Hvor langt lyden kan henge etter radioen for å tåle et travelt nettverk. Kortere gir mindre forsinkelse, men flere utfall, særlig over Wi-Fi.',
			'settings.station.receiveAudioDelay40' => 'Kort, opptil 40 ms (kablet nettverk)',
			'settings.station.receiveAudioDelay100' => 'Middels, opptil 100 ms',
			'settings.station.receiveAudioDelay250' => 'Lang, opptil 250 ms (Wi-Fi)',
			'settings.station.receiveAudioDelay500' => 'Lengst, opptil 500 ms',
			'settings.station.microphone' => 'Mikrofon',
			'settings.station.microphoneDefault' => 'Systemets standardinngang',
			'settings.station.channelNotInUse' => 'ikke i bruk',
			'settings.station.channelHeldByUnknown' => 'i bruk av et annet program',
			'settings.station.flexNoSlices' => 'Denne radioen har ikke rapportert noen slicer — sjekk at SmartSDR kjører, og at denne klienten har lov til å abonnere',
			'settings.station.spectrumUnsupported' => 'Denne radioen sender ikke spektrum over CAT',
			'settings.station.spectrumRequiresBaud' => 'Krever CAT på 115200 bps',
			'settings.station.spectrumNoRadio' => 'Ingen radio tilkoblet',
			'settings.station.spectrumWaiting' => 'Venter på radioens spektrum…',
			'settings.station.spectrumUnavailable' => 'Spektrumvisning er ikke tilgjengelig',
			'settings.station.spectrumScopeUnavailable' => 'Denne SDR-en er ikke tilgjengelig',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'Denne SDR-en følger ${radio}',
			'settings.station.spectrumFlexNoSlice' => 'Flex-en har ingen ledig slice til å vise denne radioens bånd',
			'settings.station.spectrumFlexNotConnected' => 'Flex-en er ikke tilkoblet',
			'settings.station.spectrumFlexRefused' => 'Flex-en ville ikke åpne en slice for å vise denne radioens bånd',
			'settings.station.spectrumFlexSliceDisconnected' => 'En av slicene på Flex-en er frakoblet',
			'settings.station.spectrumFlexOwnSlice' => 'Denne radioen er en av Flex-ens egne slicer, med sitt eget scope',
			'settings.station.spectrumNoDaxChannel' => 'Alle DAX IQ-kanaler på denne radioen er i bruk',
			'settings.station.spectrumNoPanadapter' => 'Denne slicen har ingen panadapter på radioen',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => 'Radioen avviste en DAX IQ-strøm (feil ${code})',
			'settings.station.spectrumNoUdp' => 'Radioens spektrumdata når ikke fram til denne enheten',
			'settings.station.spectrumTciNoIq' => 'Det kommer ingen IQ fra TCI-serveren. Thetis sender det fra og med versjon 2.10.3.13.',
			'settings.station.spectrumK4Unavailable' => 'Kan ikke motta K4-ens LAN-spektrum. Prøver igjen…',
			'settings.station.spectrumK4RemoteUnavailable' => 'Kan ikke motta K4-ens fjernspektrum',
			'settings.station.spectrumScopeRefused' => 'Radioen avviste scope-kommandoene',
			'settings.station.spectrumOutOfRange' => 'Radioens scope er satt utenfor området det kan vise',
			'settings.station.spectrumBandUnsupported' => 'Radioens scope kan ikke vises på dette båndet',
			'settings.station.spectrumCropped' => ({required Object why}) => 'Utsnitt av et bredere sveip. ${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => '${max} smalere sveip av denne radioen kjører allerede',
			'settings.station.spectrumNoSweepToSpare' => 'Radioen har ingen andre sveip til overs',
			'settings.station.spectrumSweepFailed' => 'Dette smalere sveipet sluttet å virke',
			'settings.station.civScopeAdjust' => 'Juster båndscopet automatisk',
			'settings.station.civScopeAdjustApp' => 'La denne appen justere båndscopet',
			'settings.station.civScopeAdjustRadio' => 'Bruk radioens båndscope-innstillinger som de er',
			'settings.station.spectrumSdrNoRadio' => 'Venter på frekvensen til den tilknyttede radioen…',
			'settings.station.spectrumSdrNotConnected' => 'SDR-en er ikke tilkoblet',
			'settings.station.spectrumSdrNoIf' => 'Angi radioens IF-frekvens i innstillingene for denne SDR-en',
			'settings.station.spectrumSdrUnreachable' => 'SDR-en kan ikke stilles inn dit radioen er, eller et annet program har stilt den inn et annet sted',
			'settings.station.spectrumSdrServerClosed' => 'Tilkoblingen til SDR-serveren ble brutt. Den kan være opptatt, mangle en tilkoblet mottaker eller være utenfor rekkevidde',
			'settings.station.sdrTuning' => 'Antenneinngang',
			'settings.station.sdrTuningDescription' => 'Hvor mottakerens signal kommer fra. På egen antenne stiller den seg selv inn for å følge radioen; på radioens IF-utgang blir den stående på IF.',
			'settings.station.sdrTuningIndependent' => 'Egen antenne',
			'settings.station.sdrTuningIfTap' => 'Radioens IF-utgang',
			'settings.station.sdrIfHz' => 'IF-frekvens (Hz)',
			'settings.station.sdrIfHzDescription' => 'Bare for en IF-utgang: frekvensen der radioens innstilte frekvens ligger på IF, f.eks. 68330000 på en FT-817.',
			'settings.station.sdrIfInverted' => 'IF er invertert',
			'settings.station.sdrGainDb' => 'Forsterkning (dB)',
			'settings.station.sdrGainDbDescription' => 'La stå tomt for mottakerens automatiske forsterkning.',
			'settings.station.sdrOffsetHz' => 'Frekvensoffset (Hz)',
			'settings.station.sdrOffsetHzDescription' => 'Legges til hver frekvens som sendes til mottakeren, for en upconverter: 125000000 for en Ham It Up.',
			'settings.station.sdrPpm' => 'Frekvenskorreksjon (ppm)',
			'settings.station.rtlDirectSampling' => 'Direkte sampling',
			'settings.station.rtlDirectSamplingDescription' => 'For HF på en RTL-SDR V3 uten upconverter. En RTL-SDR V4 når HF uten det.',
			'settings.station.rtlDirectSamplingOff' => 'Av',
			'settings.station.rtlDirectSamplingI' => 'I-gren',
			'settings.station.rtlDirectSamplingQ' => 'Q-gren',
			'settings.station.rtlTcpNotAServer' => 'Dette er ikke en rtl_tcp-server',
			'settings.station.rtlTcpNotes' => 'Dette kobler til en **rtl_tcp-server du kjører selv** på datamaskinen donglen er koblet til.\n\n- **Start den** med `rtl_tcp -a 0.0.0.0` så andre maskiner kan nå den; på samme maskin holder det med `rtl_tcp` alene.\n- **Port** er 1234 med mindre du startet den med `-p`.\n- **Ett program om gangen:** rtl_tcp betjener én enkelt klient. Appen kobler til bare mens en spektrumvisning vises, og kobler fra noen sekunder etter at den lukkes.\n- **På Android** kjører appen *SDR driver* den samme serveren på telefonen.',
			'settings.station.rspTcpNotes' => 'Dette kobler til en **rsp_tcp-server du kjører selv** på datamaskinen RSP-en er koblet til, med SDRplays API installert der.\n\n- **Start den** med `rsp_tcp -a 0.0.0.0`.\n- **Port** er 1234 med mindre du startet den med `-p`.\n- **Ett program om gangen:** serveren tar én enkelt klient. Appen kobler til bare mens en spektrumvisning vises.',
			'settings.station.spyServerNoDevice' => 'SpyServer har ingen mottaker tilkoblet',
			'settings.station.spyServerNotAServer' => 'Dette er ikke en SpyServer, eller ikke en versjon denne appen kan snakke med',
			'settings.station.spyServerGarbled' => 'Datastrømmen fra SpyServer kunne ikke leses',
			'settings.station.spyServerNoSpectrum' => 'SpyServer sender ikke noe spektrum',
			'settings.station.spyServerGain' => 'Forsterkningstrinn',
			'settings.station.spyServerGainDescription' => 'Fra 0 opp til mottakerens høyeste trinn. La stå tomt for å beholde serverens egen forsterkning. Bare det første programmet som er koblet til serveren, kan endre den.',
			'settings.station.sdrUsbSerial' => 'Serienummer',
			'settings.station.sdrUsbSerialDescription' => 'Hvilken mottaker, når mer enn én er koblet til. La stå tomt for å bruke den første som blir funnet.',
			'settings.station.sdrUsbGain' => 'Forsterkningstrinn',
			'settings.station.sdrUsbGainDescription' => 'Fra 0 til 21. La stå tomt for mottakerens automatiske forsterkning.',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => 'Kunne ikke åpne mottakeren: ${why}',
			'settings.station.sdrUsbUnavailable' => 'Denne builden av appen kan ikke bruke mottakere på USB',
			'settings.station.sdrUsbSdrplayMissing' => 'SDRplays API er ikke installert. Installer SDRplays programvare for denne datamaskinen, og prøv igjen',
			'settings.station.sdrUsbSdrplayOnMac' => 'På en Mac kobles en SDRplay-mottaker til via rsp_tcp: legg den til som SDRplay på nettverket',
			'settings.station.sdrUsbLost' => 'Mottakeren stoppet. Er den fortsatt koblet til?',
			'settings.station.sdrUsbNotes' => 'Dette åpner mottakeren på denne datamaskinens USB, uten at annen programvare kjører.\n\n- **Bare ett program kan bruke den om gangen.** Lukk SDR#, SDR++ eller SpyServer først.\n- **På Windows**, hvis den ikke blir funnet, trenger mottakeren WinUSB-driveren: installer den med Zadig, eller med driverinstallasjonen som følger med SDR#.\n- **På Linux** trenger mottakeren en udev-regel for å kunne åpnes uten root, for eksempel i `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` for en Airspy R2 eller Mini, og `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` for en Airspy HF+. Koble den deretter fra og til igjen.',
			'settings.station.sdrUsbSdrplayNotes' => 'Dette åpner en SDRplay-mottaker gjennom **SDRplays API**, som følger med SDRplays egen programvare for Windows og Linux: installer den først.\n\n- **Bare ett program kan bruke den om gangen.** Lukk SDRuno, SDRconnect eller SDR++ først.\n- **På en Mac** kobler du i stedet til mottakeren via `rsp_tcp`, og legger den til som SDRplay på nettverket.\n- En RSPduo brukes som én mottaker, på den første tuneren.',
			'settings.station.spyServerNotes' => 'Dette kobler til **Airspys SpyServer**, som kjører på datamaskinen mottakeren er koblet til, eller til en offentlig server.\n\n- **Port** er 5555 med mindre serverens `spyserver.config` sier noe annet.\n- **Serveren beregner spekteret** og sender noen titalls kilobyte i sekundet, så det fungerer over internett også.\n- **Bare det første programmet som er koblet til, kan stille inn mottakeren.** Mens et annet er tilkoblet, viser spektrumvisningen bare det mottakeren allerede er stilt inn på.\n- **Hvis den kobler til og faller ut med en gang,** er serveren full eller har ingen mottaker tilkoblet.',
			'settings.station.n3fjpNoRig' => 'N3FJP har ikke noe radiogrensesnitt satt opp, så dette følger det som skrives inn i N3FJP, ikke en radio',
			'settings.station.winkeyerKeyPort' => 'Nøklingsutgang',
			'settings.station.winkeyerKeyPortDescription' => 'Hvilken av keyerens to utganger radioen din er koblet til.',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'Port ${n}',
			'settings.station.winkeyerPtt' => 'Bruk keyerens PTT',
			'settings.station.winkeyerPttDescription' => 'Nøkler PTT-linjen på samme kontakt, for en forsterker eller en radio som trenger det. La stå av for en radio som nøkles på nøkkelkontakten.',
			'settings.station.winkeyerNoAnswer' => 'Ingen WinKeyer svarte på denne porten',
			'settings.station.winkeyerStoppedAnswering' => 'WinKeyer sluttet å svare under sending; meldingen ble forkastet',
			'settings.station.icomControlPort' => 'Kontrollport (UDP)',
			'settings.station.icomControlPortDescription' => 'Radioens Control Port (UDP) — 50001 med mindre den er endret i radioens nettverksinnstillinger, eller videresendt til en annen.',
			'settings.station.icomSerialPort' => 'Serieport (UDP)',
			'settings.station.icomSerialPortDescription' => 'Radioens Serial Port (UDP) — 50002 med mindre den er endret i radioens nettverksinnstillinger, eller videresendt til en annen.',
			'settings.station.icomPortsDiffer' => 'Kontroll- og serieporten må være forskjellige',
			'settings.station.radioUser' => 'Brukernavn på radioen',
			'settings.station.radioPass' => 'Passord på radioen',
			'settings.station.radioLoginDescription' => 'Radioens Network → Remote-innlogging, ikke WiFi-passordet ditt.',
			'settings.station.radioUserRequired' => 'Brukernavnet for fjernstyring av radioen er påkrevd',
			'settings.station.connectFailedBridgeClosed' => 'Broen koblet fra med en gang. Et annet program på stasjonen kan ha radioens port: et loggprogram, WSJT-X eller rigctld.',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'Broen koblet fra med en gang og sa “${said}”.',
			'settings.station.connectFailedBusy' => 'Enheten er i bruk',
			'settings.station.connectFailedDenied' => 'Tilgang nektet',
			'settings.station.connectFailedDevice' => 'Enhet ikke funnet',
			'settings.station.connectFailedUnsupported' => 'Ingen driver kjenner igjen brikken i denne USB-adapteren. Hvis du vet hvilken brikke det er, velg den under USB-brikkedriver i Avanserte innstillinger.',
			'settings.station.connectFailedLines' => 'RTS/DTR kunne ikke holdes som angitt, så porten ble lukket. Et annet program kan ha latt maskinvarehandshake stå på — koble kabelen fra og til igjen.',
			'settings.station.connectFailedNetwork' => 'Kan ikke finne radioen på nettverket. Sjekk adressen, og at den er slått på og kan nås.',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'Port ${port} på denne enheten er allerede i bruk. Lukk det andre som lytter på den, eller endre porten.',
			'settings.station.connectFailedListen' => ({required Object port}) => 'Kunne ikke lytte på port ${port}. Velg en port fra 1024 til 65535.',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => 'Kunne ikke lytte på port ${port}: ${detail}',
			'settings.station.gpsdNoDevice' => 'gpsd har ingen GPS-mottaker',
			'settings.station.gpsdSaid' => ({required Object message}) => 'gpsd avviste: ${message}',
			'settings.station.gpsWaiting' => 'Venter på NMEA-data',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'Port ${port} på denne enheten er allerede i bruk, og svarene kommer dit. Lukk det andre som lytter på den — også en annen PstRotator-node — eller endre porten.',
			'settings.station.connectFailedTimeout' => 'Radioen svarte ikke i tide. Sjekk at den er slått på og kan nås.',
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
			'settings.station.models.yaesuGeneric' => 'Yaesu - generisk',
			'settings.station.models.icomGeneric' => 'Icom - generisk',
			'settings.station.models.kenwoodGeneric' => 'Kenwood - generisk',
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
			'settings.station.models.elecraftGeneric' => 'Elecraft - generisk',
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
			'settings.station.models.rigctld' => 'Radio styrt via rigctld',
			'settings.station.models.rigctldNodeName' => 'Min radio (via rigctld)',
			'settings.station.models.flrig' => 'Radio styrt via flrig',
			'settings.station.models.flrigNodeName' => 'Min radio (via flrig)',
			'settings.station.models.hrd' => 'Radio styrt via Ham Radio Deluxe®',
			'settings.station.models.hrdNodeName' => 'Min radio (via HRD)',
			'settings.station.models.n3fjp' => 'Radio styrt via N3FJP',
			'settings.station.models.n3fjpNodeName' => 'Min radio (via N3FJP)',
			'settings.station.models.commander' => 'Radio styrt via DXLab Commander',
			'settings.station.models.commanderNodeName' => 'Min radio (via Commander)',
			'settings.station.models.antenna' => 'Antenne',
			'settings.station.models.key' => 'CW-nøkkel',
			'settings.station.models.midiController' => 'MIDI-kontroller',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'GPS-mottaker',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'Simulert radio',
			'settings.station.models.placeholderRadioNodeName' => 'Simulert radio',
			'settings.station.models.simulatedRotator' => 'Simulert rotor',
			'settings.station.models.simulatedSwitch' => 'Simulert antenneswitch',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Sierra Radio CX-1 koaksswitch',
			'settings.station.models.gs232a' => 'Yaesu GS-232A rotorgrensesnitt',
			'settings.station.models.pstRotator' => 'PstRotator (UDP Control)',
			'settings.station.models.buddihex' => 'BuddiHex mastrotor (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Green Heron Everyware-server',
			'settings.station.models.everywareRotor' => 'Green Heron Everyware-rotor',
			'settings.station.models.everywareSwitch' => 'Green Heron Everyware-switch',
			'settings.station.models.everywareDirectional' => 'Green Heron Everyware-retningsswitch',
			'settings.station.models.otrsp' => 'SO2R-switch (OTRSP)',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer (alle mottakere)',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'Nettverk/WiFi',
			'settings.station.transports.networkListen' => 'Nettverk/WiFi (innkommende)',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'Sikkert nettverk/WiFi',
			'settings.station.transports.usbSerial' => 'USB-seriell',
			'settings.station.transports.wifi' => 'Nettverk/WiFi',
			'settings.station.transports.bluetoothSerial' => 'Bluetooth-seriell',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'Seriell over TCP',
			'settings.station.transports.placeholder' => 'Plassholder',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'Via Everyware-serveren',
			'settings.station.troubleshootingTitle' => 'Hvis radioen kobler til, men ikke viser noen frekvens',
			'settings.station.ft891Troubleshooting' => 'Radioen mottar kommandoer, men svarer ikke. Nesten alltid er det en av disse:\n\n- **CAT RTS av på radioen, eller Hold RTS høy på.** Med **CAT RTS** på (FT-891-meny **05-08**) er radioen stille så lenge RTS er lav — den kan svare én gang idet porten åpnes, og så ingenting. Når du velger radioens egen USB-port, slås **Hold RTS høy** på under Avanserte innstillinger. På en Digirig, SignaLink eller de fleste hjemmelagde kabler er RTS PTT, og å holde den høy nøkler senderen din: slå heller av CAT RTS på radioen.\n- **Hastigheten må stemme** med radioens CAT RATE (meny **05-06**). Ved avvik sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.',
			'settings.station.yaesuBinaryTroubleshootingTitle' => 'Hvis radioen kobler til, men ikke viser noen frekvens',
			'settings.station.yaesuBinaryTroubleshooting' => 'Denne radioen bruker Yaesus eldre CAT med fem byte, og den svarer ikke i det hele tatt når noe ikke stemmer. Nesten alltid en av disse:\n\n- **Kabelen må konvertere nivåer.** CAT-kontakten på baksiden er verken RS-232 eller USB; den trenger en CT-62 eller en tilsvarende adapter. En vanlig lyd- eller datakabel fungerer ikke for CAT.\n- **Hastigheten må stemme** med radioens CAT RATE-meny (**#14** på en FT-817, **#19** på en FT-857 eller FT-897). Ved avvik sender radioen ingenting tilbake, og aldri en feilmelding.\n- **La aldri noe sette RTS eller DTR høy på denne porten.** På de fleste kabler for disse radioene er disse linjene PTT og nøkling. Et eldre grensesnitt som får strøm fra DTR, er unntaket: slå på **Hold DTR høy** under Avanserte innstillinger for det.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n\nDenne driveren er skrevet etter Yaesus publiserte CAT-tabell og har ikke blitt kjørt mot en av disse radioene. Hvis den fungerer halvveis, er det verdt å rapportere.',
			'settings.station.tenTecTroubleshootingTitle' => 'Hvis radioen kobler til, men ikke viser noen frekvens',
			'settings.station.tenTecEagleTroubleshooting' => '- **USB-B-porten på baksiden er CAT-forbindelsen.** Radioen vises som en USB-serieport; på Windows trenger den Ten-Tecs USB to UART-driver, som vises i Enhetsbehandling som "USB to UART (COMx)".\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen, og det gjør Ten-Tecs fastvareoppdaterer også.\n- **Når filterbredden settes fra appen, tas den fra BW-rattet** til radioen slås av og på igjen. Det er slik radioen virker.\n\nDenne driveren er skrevet etter Ten-Tecs referansehåndbok for programmerere. Hvis den fungerer halvveis, er det verdt å rapportere, med fastvareversjonen fra radioens meny.',
			'settings.station.tenTecOrionTroubleshooting' => '- **Bruk en rett DB-9-seriekabel** til SERIAL DATA-porten, ikke en nullmodemkabel.\n- **Denne oppføringen holder RTS høy**, fordi Orion bruker RTS og CTS som handshake. På et grensesnitt som nøkler PTT fra RTS, som en Digirig, må du slå av Hold RTS høy under Avanserte innstillinger, ellers sender radioen så snart appen kobler til.\n- **CW fra appen krever at radioens interne keyer er på.** Er den av, ignorerer radioen det appen sender.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n\nDenne driveren er skrevet etter Ten-Tecs referansehåndbok for programmerere og har ikke blitt kjørt mot en Orion. Hvis den fungerer halvveis, er det verdt å rapportere, med fastvareversjonen fra radioens meny.',
			'settings.station.tenTecNoCw' => 'Fastvaren i denne radioen tar ikke imot CW fra appen. Ten-Tec la det til i Orion-fastvare 1.366.',
			'settings.station.tenTecKeyerOff' => 'Radioens interne keyer er av, så den ignorerer CW sendt fra appen. Slå på keyeren i radioens meny.',
			'settings.station.guohetecTroubleshootingTitle' => 'Hvis radioen kobler til, men ikke viser noen frekvens',
			'settings.station.guohetecTroubleshooting' => 'Q900 har to CAT-protokoller, og denne oppføringen bruker radioens egen i stedet for FT-817-etterligningen. Velg **Guohetec Q900** her, ikke en FT-817 — etterligningen støtter færre kommandoer, og radioen sier ikke hvilken den bruker.\n\n- **USB-C-kabelen er CAT-forbindelsen**, og den kobler til lydkortet også. Hastigheten spiller ingen rolle på den; porten ignorerer hva den er satt til.\n- **La aldri noe sette RTS eller DTR høy på denne porten.** På en seriekabel er disse linjene PTT og nøkling.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n- **En radio av andre generasjon oppfører seg annerledes** enn en av første. Hold inne Menu, deretter About: HW 2.0 er andre generasjon.\n\nDenne driveren er skrevet etter produsentens publiserte protokoll og har ikke blitt kjørt mot en av disse radioene. Hvis den fungerer halvveis, er det verdt å rapportere.',
			'settings.station.thetisTroubleshootingTitle' => 'Hvis radioen ikke kobler til, eller kobler til, men ikke følger med',
			'settings.station.thetisTroubleshooting' => 'Dette kobler til **Thetis**, programmet som styrer radioen, ikke til selve radioen: en ANAN har ingen egen CAT.\n\n- **Thetis\' CAT-server må kjøre.** I Thetis, Setup → Serial/Network/Midi CAT → Network, kryss av for **Server Running**. Det er ikke TCI-serveren, som er noe annet.\n- **Port** er 13013 med mindre du har endret den der.\n- **Fra en annen datamaskin** må Thetis\' server lytte på nettverksadressen sin i stedet for 127.0.0.1, og brannmuren må slippe porten gjennom.\n- **Merkeeffekt** er det full drive gir ut: 100 W på de fleste ANAN-er, 200 W på 8000DLE, 10 W på 10E. Appen angir effekten som en andel av den.\n- **CW-meldinger sendes ut gjennom Thetis\' CWX-keyer.** Hvis en melding ikke går ut, åpne CWX-vinduet i Thetis og prøv igjen.\n\nDenne oppføringen er skrevet etter Thetis\' publiserte CAT-referanse og har ikke blitt kjørt mot en radio. Hvis den fungerer halvveis, er det verdt å rapportere.',
			'settings.station.tciTroubleshootingTitle' => 'Hvis radioen ikke kobler til, eller kobler til, men ikke følger med',
			'settings.station.thetisTciTroubleshooting' => 'Dette kobler til **Thetis**, programmet som styrer radioen, over **TCI**, ikke til selve radioen: en ANAN har ingen egen CAT. Thetis\' **TCI-server** må kjøre; den settes opp i Thetis\' Setup, atskilt fra TCP/IP CAT-serveren. Båndscopet krever Thetis 2.10.3.13 eller nyere.',
			'settings.station.expertSdrTciTroubleshooting' => 'Dette kobler til **ExpertSDR3**, programmet som styrer radioen, over **TCI**. ExpertSDR3s **TCI-server** må være slått på i innstillingene.',
			'settings.station.tciTroubleshooting' => '- **Port** er 50001 med mindre du har endret den der. ExpertSDR2 brukte 40001.\n- **Fra en annen datamaskin** må serveren lytte på nettverksadressen sin i stedet for 127.0.0.1, og brannmuren må slippe porten gjennom.\n- **Merkeeffekt** er det full drive gir ut. Appen angir effekten som en andel av den.\n\nDenne oppføringen er skrevet etter TCI-spesifikasjonen og har ikke blitt kjørt mot en radio. Hvis den fungerer halvveis, er det verdt å rapportere.',
			'settings.station.yaesuTroubleshootingTitle' => 'Hvis radioen kobler til, men ikke viser noen frekvens',
			'settings.station.yaesuTroubleshooting' => 'Radioen mottar kommandoer, men svarer ikke. Nesten alltid er det en av disse:\n\n- **CAT RTS må stå på OFF på radioen.** Når den er på, venter radioen på en handshake-linje som appen holder lav. På en Digirig, SignaLink eller de fleste hjemmebygde kabler er den samme linjen PTT, så å sette den høy ville nøkle senderen din. På radioens egen USB-port er **Hold RTS høy** under Avanserte innstillinger alternativet. Hvor den innstillingen ligger, varierer fra modell til modell (meny **05-08** på en FT-891).\n- **Hastigheten må stemme** med radioens CAT RATE-meny. Hvis de ikke stemmer, sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n- **Modusene følger tabellen til FT-891.** Det meste av Yaesu-serien stemmer med den, men en radio som nummererer modusene sine annerledes, vil vise og sette feil modus for disse. Frekvensen påvirkes ikke.',
			'settings.station.ftdx3000Troubleshooting' => '**Meny 037 CAT SELECT må stå på USB** for CAT over radioens USB-port; står den på RS232C, ligger CAT på kontakten bak.\n\nDenne oppføringen er skrevet etter publisert CAT-dokumentasjon og er ikke prøvd mot en FTDX3000. Hvis den virker halvveis, er det verdt å rapportere.',
			'settings.station.yaesuRs232Troubleshooting' => 'Radioen mottar kommandoer, men svarer ikke. Nesten alltid er det en av disse:\n\n- **CAT-kontakten er RS-232.** Den trenger en USB-til-seriell-adapter og en rett DB-9-kabel — en nullmodemkabel krysser linjene, og radioen mottar aldri noe som helst.\n- **CAT RTS må stå på OFF på radioen.** Når den er på, venter radioen på en handshake-linje som appen holder lav, med mindre **Hold RTS høy** er slått på under Avanserte innstillinger.\n- **Hastigheten må stemme** med radioens CAT RATE-meny. Hvis de ikke stemmer, sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n\nDenne oppføringen er skrevet etter publisert CAT-dokumentasjon og er ikke prøvd mot noen av disse radioene. Hvis den virker halvveis, er det verdt å rapportere.',
			'settings.station.yaesuUsbTroubleshooting' => 'Radioen mottar kommandoer, men svarer ikke. Nesten alltid er det en av disse:\n\n- **Bruk den første av radioens to USB-porter.** CAT ligger normalt på den første (**Enhanced** COM-porten i Windows); den andre (**Standard**) er for PTT og nøkling. Velgeren peker på den første der den klarer å skille de to.\n- **CAT RTS av på radioen, eller Hold RTS høy på.** Med radioens **CAT RTS**-meny på er radioen taus så lenge RTS er lav — den kan svare én gang idet porten åpnes, og så ingenting. Når du velger radioens egen USB-port, slås **Hold RTS høy** på under Avanserte innstillinger. På en Digirig, SignaLink eller de fleste hjemmebygde kabler er RTS PTT, og å holde den høy nøkler senderen din: slå heller av CAT RTS på radioen.\n- **Hastigheten må stemme** med radioens CAT RATE-meny. Hvis de ikke stemmer, sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.',
			'settings.station.k4SerialNotes' => 'Koble til USB-B-kontakten (PC) bak på K4-en. Både USB-PC1 og USB-PC2 virker for CAT; velg en ledig port og sett innstillingen Serial USB-PCn: Baud Rate på radioen til samme hastighet. Denne appen fyller inn 38400; endre den om nødvendig. Et annet program må bruke den andre porten eller Ethernet.\n\nDenne tilkoblingen styrer radioen og keyerne dens; den sender ikke lyd til denne appen.',
			'settings.station.k4TcpNotes' => 'Koble Ethernet-kontakten på K4-en til det lokale nettverket ditt. Oppgi vertsnavnet eller IP-adressen og CAT-port 9200. Denne appen bruker samme vert på fast port 9201 når en panadapter eller et vannfall vises; å endre CAT-porten endrer ikke spektrumporten.\n\nSpekteret viser hovedmottakeren. Zoom, referansejustering og hastighetskontroller påvirker bare visningen i denne appen. Lydstrømming støttes ikke.',
			'settings.station.k4PowerTimeout' => 'K4-effekten ble ikke endret fordi radioen ikke bekreftet effektområdet sitt. Prøv igjen.',
			'settings.station.k4RemoteNotes' => 'Aktiver fjerntilgang på K4-en din og oppgi nettverkspassordet. Main og Sub deler én kryptert tilkobling for radiostyring og spektrum. Standardporten er 9204; oppgi den videresendte porten din når du kobler til utenfra.\n\nLydavspilling og mikrofonstrømming støttes ikke.',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'Submottakeren på K4 er av',
			'settings.station.k4RemotePasswordRequired' => 'Oppgi nettverkspassordet til K4-en for å koble til sikkert.',
			'settings.station.k4RemoteHandshakeFailed' => 'K4-en kunne ikke opprette en sikker tilkobling. Sjekk nettverkspassordet og innstillingene for fjerntilgang.',
			'settings.station.k4RemoteUnreachable' => 'Den sikre tilkoblingen til K4-en kunne ikke nås. Sjekk adressen, porten og innstillingene for fjerntilgang.',
			'settings.station.k4PowerRange' => 'K4-effekten må være 0,1–110 W, eller 0,0001–0,01 W når transverterens milliwatt-utgang er aktiv.',
			'settings.station.k3CwVoxOff' => 'VOX er av for CW, så radioen sender bare medhør. Trykk på VOX på radioen for å gå på lufta.',
			'settings.station.elecraftTroubleshootingTitle' => 'Hvis radioen kobler til, men ikke viser noen frekvens',
			'settings.station.elecraftTroubleshooting' => 'Elecraft-rigger snakker Kenwood CAT, og både en KX2 og en KX3 er prøvd på denne måten — VFO i begge retninger, modusbytte og CW-nullsvevning virker.\n\nHvis radioen ikke svarer, er det nesten alltid en av disse:\n\n- **Hastigheten må stemme** med den som er satt under **RS232** i radioens meny. 38400 er det de leveres med. Hvis de ikke stemmer, sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n\n**Hvis frekvensen er riktig, men modusen er feil**, si fra til oss. Oppføringene for KX2 og KX3 leser modusen fra en posisjon i radioens statussvar som vi har fastslått ut fra riggene vi har sett, og en fastvare som legger den et annet sted, får vi bare vite om gjennom en rapport.\n\nK3 har vi ikke fått rapporter om, verken gode eller dårlige, så si gjerne fra om hva som skjer hvis du bruker en. K4 har sin egen oppføring.',
			'settings.station.lab599TroubleshootingTitle' => 'Hvis radioen kobler til, men ikke viser noen frekvens',
			'settings.station.lab599Troubleshooting' => 'TX-500-serien snakker Kenwood CAT. Frekvens og modus er prøvd gjennom en LiNK500MP; effekt og målere er skrevet etter Lab599s CAT-referanse, så rapporter gjerne hva som skjer, enten det virker eller ikke.\n\n- **Hastigheten må stemme** med radioens CAT-innstilling, 9600 med mindre du har endret den. Hvis de ikke stemmer, sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **Velg CAT-protokoll på radioen.** TS-2000 dekker frekvens, modus og effekt. LAB599 lar i tillegg appen sette radioen i DIG, se at den sender i DIG, og lese forsyningsspenningen.\n- **Gjennom en LiNK500MP** trykker du og holder inne VFO-rattet i omtrent tre sekunder for å gi CAT-styringen til grensesnittet.\n- **Sett modusen på LiNK500MP etter tilkoblingen**: Mode 3 for Bluetooth, Mode 4 for Bluetooth LE. I alle andre moduser finner ikke et Bluetooth LE-søk den.\n- **Over Bluetooth** pares LiNK500MP som to serieporter, og bare den ene har CAT. Hvis radioen forblir taus, velg den andre.',
			'settings.station.lab599TroubleshootingIos' => 'TX-500-serien snakker Kenwood CAT. Frekvens og modus er prøvd gjennom en LiNK500MP; effekt og målere er skrevet etter Lab599s CAT-referanse, så rapporter gjerne hva som skjer, enten det virker eller ikke.\n\n- **Sett LiNK500MP i Mode 4**, Bluetooth LE-modusen, før du søker etter den. I alle andre moduser kan ikke en iPhone eller iPad finne den.\n- **Gi CAT-styringen til LiNK500MP**: trykk og hold inne radioens VFO-ratt i omtrent tre sekunder.\n- **Velg CAT-protokoll på radioen.** TS-2000 dekker frekvens, modus og effekt. LAB599 lar i tillegg appen sette radioen i DIG, se at den sender i DIG, og lese forsyningsspenningen.',
			'settings.station.rgoTroubleshootingTitle' => 'Hvis radioen kobler til, men ikke viser noen frekvens',
			'settings.station.rgoTroubleshooting' => 'RGO ONE snakker Kenwood CAT over USB-porten, fra fastvare 1.11 og nyere (meny 37 viser hvilken du har). Frekvens, modus, sending, effekt, S-meter og CW-nøkling er alle prøvd på radioen.\n\n- **Bruk USB-porten.** Den dukker opp som en serieport og svarer på alle hastigheter: meny 22 setter bare hastigheten for TTL CAT-porten bak.\n- **La Hold RTS høy og Hold DTR høy stå av** (under Avanserte innstillinger). Med meny 32 og 33 på nøkler radioen CW fra DTR og sender på RTS.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.',
			'settings.station.kenwoodTroubleshootingTitle' => 'Hvis radioen kobler til, men ikke viser noen frekvens',
			'settings.station.kenwoodTroubleshooting' => 'Denne driveren er utprøvd mot Kenwoods TS-590SG og TS-480, QRP Labs\' QMX og QCX-mini, og Elecrafts KX2 og KX3. Resten av serien er skrevet etter publiserte CAT-referanser, så rapporter gjerne hva som skjer, enten det virker eller ikke.\n\nHvis radioen ikke svarer, er det nesten alltid en av disse:\n\n- **Hastigheten må stemme** med radioens CAT-meny. Hvis de ikke stemmer, sender radioen tilbake søppel eller ingenting, og aldri en feilmelding.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.\n- **Noen rigger må ha CAT aktivert** i menyen før de svarer i det hele tatt.\n- **Kenwood-radioer venter på RTS**: CAT-porten deres bruker den som handshake, så Hold RTS høy (under Avanserte innstillinger) må være på. En tilkobling som ble satt opp før den var på som standard, kan ha den av. Med en Digirig eller en annen kabel som nøkler PTT fra RTS slår du den av, ellers sender radioen.\n\n**Flere SDR-frontender snakker den samme protokollen**, så denne oppføringen er verdt å prøve for dem også; Elecraft-rigger står for seg, under Elecraft. Hvis frekvensen er riktig, men modusen er feil eller mangler, er det den ene delen som varierer innenfor serien — appen utleder den fra radioen og spør direkte hvis det ikke går, så modusen kan rett og slett henge litt etter.',
			'settings.station.statusConnected' => 'Tilkoblet',
			'settings.station.statusLost' => 'Frakoblet',
			'settings.station.notConfigured' => 'Ikke konfigurert',
			'settings.station.currentConfiguration' => 'Gjeldende konfigurasjon',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => 'Meldinger settes i kø i stedet for å avbryte',
			'settings.station.so2rQueueMessagesDescription' => 'Med to radioer venter en melding til den ene mens den andre sender, i stedet for å stoppe den.',
			'settings.station.so2rSwitch' => 'SO2R-switch',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => 'Innebygd i ${radio}',
			'settings.station.so2rSwitchComputer' => 'Denne datamaskinen',
			'settings.station.so2rSwitchSettings' => 'Innstillinger for SO2R-switch',
			'settings.station.so2rStereo' => 'Stereo: Radio A til venstre, Radio B til høyre',
			'settings.station.so2rListenWhileTransmitting' => 'Lytt på den andre radioen mens du sender',
			'settings.station.noRadioBSelected' => 'Ingen Radio B valgt',
			'settings.station.radioMode' => 'Radiomodus',
			'settings.station.keyerNotSupported' => 'Støttes ikke av gjeldende radio',
			'settings.station.catControlPreferences' => 'Innstillinger for CAT-styring',
			'settings.station.chooseTransceiver' => 'Velg transceiver',
			'settings.station.configurationSection' => 'Flere detaljer',
			'settings.station.noTransceiverSelected' => 'Ingen transceiver valgt',
			'settings.station.makeMainVfo' => ({required Object name}) => 'Bruk ${name} som hoved-VFO',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, zero: 'Ingen transceivere', one: '${count} transceiver', other: '${count} transceivere', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} antenne', other: '${count} antenner', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} annen enhet', other: '${count} andre enheter', ), 
			'settings.station.equipmentInventory' => 'Utstyrsliste',
			'settings.station.equipmentInUse' => 'Radiokontroller',
			'settings.station.noTransceiver' => 'Ingen',
			'settings.station.peerRadioNotAvailable' => 'Ikke tilgjengelig',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => 'På ${device}',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} er på en annen enhet',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'Denne radioen er koblet til ${device}. Tilkoblingen og innstillingene dens konfigureres på den enheten.',
			'settings.station.antennaInUse' => 'Antenne i bruk',
			'settings.station.loggedKey' => 'Nøkkel i bruk',
			'settings.station.chooseLocationSource' => 'Velg hvor plasseringen kommer fra',
			'settings.station.locationFromThis' => ({required Object name}) => 'Hent plasseringen fra ${name}',
			'settings.station.systemLocation.windows' => 'Plasseringstjenester i Windows',
			'settings.station.systemLocation.macos' => 'Stedstjenester i macOS',
			'settings.station.systemLocation.linux' => 'Plasseringstjenester i Linux',
			'settings.station.systemLocation.browser' => 'Nettleserens plassering',
			'settings.station.systemLocation.device' => 'Enhetens plassering',
			'settings.station.scopeInUse' => 'Spektrum fra',
			'settings.station.scopeRadiosOwn' => 'Radioens eget scope',
			'settings.station.split' => 'Split',
			'settings.station.splitSwap' => 'Bytt A/B',
			'settings.station.splitCopy' => 'Kopier A til B',
			'settings.station.splitMode' => 'Modus',
			'settings.station.splitNormal' => 'Normal',
			'settings.station.splitNormalDetail' => 'Normal (RX på A, TX og avstemming på B)',
			'settings.station.splitRunning' => 'Run',
			'settings.station.splitRunningDetail' => 'Run (RX og avstemming på A, TX på B)',
			'settings.station.secondReceiver' => 'Andre mottaker',
			'settings.station.secondReceiverFollows' => 'Andre mottaker følger',
			'settings.station.secondReceiverFollowsNothing' => 'Ingenting, stilles inn for seg selv',
			'settings.station.secondReceiverFollowsReceive' => 'Mottaksfrekvensen',
			'settings.station.secondReceiverFollowsTransmit' => 'Sendefrekvensen',
			'settings.station.keyInUse' => 'CW-nøkling',
			'settings.station.phoneKeying' => 'Telefoninøkling',
			'settings.station.phoneKeyingNone' => 'Ingen',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => 'Minner i ${radio}',
			'settings.station.phoneKeyingComputer' => 'Lyd på denne datamaskinen',
			'settings.station.phoneKeyingComputerWords' => 'Lyd og ord på denne datamaskinen',
			'settings.station.phoneKeyingOff' => 'Telefoninøkling er av',
			'settings.station.computerVoiceSettings' => 'Datamaskinlyd',
			'settings.station.cwKeyingOptions' => 'Alternativer for CW-nøkling',
			'settings.station.noneSelected' => 'Ingen',
			'settings.station.moreSettings' => 'Flere innstillinger',
			'settings.station.icomCivTroubleshootingTitle' => 'Hvis to serieporter vises for samme radio',
			'settings.station.icomCivTroubleshooting' => 'Flere Icom-radioer, blant dem IC-705, viser **to** USB-serieporter samtidig (Icom kaller dem Port A og Port B), begge satt til CI-V som standard. Verken denne appen eller operativsystemet ditt kan skille dem fra hverandre utover det: den samme USB-leverandør-/produkt-ID-en dukker bare opp to ganger, noen ganger merket med suffikset `#2` her. **Port A er vanligvis den riktige** — normalt den første operativsystemet eller nettleseren din lister opp, og der denne appen kan skille de to portene, merker den den som foreslått. Hvis kommandoer går ut og radioen aldri svarer, prøver du den andre porten.',
			'settings.station.civAddressTroubleshootingTitle' => 'Hvis radioen aldri svarer',
			'settings.station.civAddressTroubleshooting' => '- **CI-V-adressen må stemme** med radioens meny. Denne oppføringen fyller inn adressen modellen leveres med, men nettopp på en rigg som deler CI-V-buss med andre, blir den gjerne endret. En ramme sendt til feil adresse ignoreres i stillhet, og det ser akkurat ut som en død kabel.\n- **Hastigheten må stemme** med radioens CI-V BAUD RATE (på USB: CI-V USB Baud Rate). Sett radioen til samme tall som vises her, **ikke Auto**. På Auto kobler noen radioer til, blant dem IC-7300, og slutter så å svare etter et minutts tid.\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **CI-V-adressen må stemme** med radioens meny. Denne oppføringen fyller inn adressen modellen leveres med, men nettopp på en rigg som deler CI-V-buss med andre, blir den gjerne endret. En ramme sendt til feil adresse ignoreres i stillhet, og det ser akkurat ut som en død kabel.\n${speed}\n- **En annen app kan oppta porten**: WSJT-X, fldigi og rigctld holder den alle åpen.',
			'settings.station.icomUsbSpeedFollows' => '- **Det er ingen hastighet å stille inn.** Over USB snakker denne radioen med den hastigheten datamaskinen bruker, og denne oppføringen bruker alltid 115200, hastigheten scopet trenger.',
			'settings.station.ic7610UsbSpeed' => '- **Sett CI-V USB Baud Rate til 115200**, hastigheten denne oppføringen alltid bruker fordi scopet trenger den — **ikke Auto**. En radio satt til en annen hastighet svarer bare med taushet.',
			'settings.station.civTransceiveTitle' => 'Hvis appen er treg til å følge radioen',
			'settings.station.civTransceive' => 'Hvis appen bruker flere sekunder på å vise en frekvens- eller modusendring gjort på radioen, slår du på radioens **CI-V Transceive**-innstilling (på de fleste nyere modeller under SET > Connectors > CI-V). Med den på rapporterer radioen hver endring i det øyeblikket den skjer. Med den av ser appen en endring først neste gang den spør, med noen sekunders mellomrom.',
			'settings.station.ic7300Mk2Note' => '\n- **IC-7300 MK2** leveres med adresse `B6`, ikke `94` som er fylt inn her — velg oppføringen for IC-7300 MK2 i stedet.',
			'settings.station.ic705PortNote' => '\n- **IC-705** viser to USB-serieporter, begge oppkalt etter radioen. CI-V ligger på den **første** av dem, som velgeren peker på der den klarer å skille de to.',
			'settings.station.ic7760PortNote' => '\n- **IC-7760** snakker CI-V på **Port A** av de to USB-serieportene den viser.',
			'settings.station.x6100PortNote' => '\n- **X6100** snakker CI-V på **DEV**-porten — den andre av de to serieportene den viser, og den velgeren peker på.',
			'settings.station.rigctldTroubleshootingTitle' => 'Hvis appen ikke kan koble til',
			'settings.station.rigctldTroubleshooting' => 'Dette kobler til en **rigctld-daemon du kjører selv**, ikke direkte til radioen — det er Hamlibs backend som snakker med radioen, og den støtter hundrevis av modeller.\n\n- **Daemonen må allerede kjøre**, f.eks. `rigctld -m 1035 -r /dev/ttyUSB0`. Finn modellnummeret til radioen din med `rigctl -l`.\n- **Fra en annen maskin** starter du den med `-T 0.0.0.0`: som standard godtar rigctld bare tilkoblinger fra maskinen den kjører på.\n- **Port** er 4532 med mindre du startet daemonen med `-t`.\n- Når appen er tilkoblet, betyr en manglende frekvens vanligvis at daemonen selv ikke når radioen. Test den med `rigctl -m 2 f` på maskinen daemonen kjører på.',
			'settings.station.flrigTroubleshootingTitle' => 'Hvis appen ikke kan koble til',
			'settings.station.flrigTroubleshooting' => 'Dette kobler til et **flrig-program du kjører selv**, ikke direkte til radioen — flrig snakker med radioen og støtter de fleste merker og modeller.\n\n- **flrig må allerede kjøre**, med transceiveren satt opp og tilkoblet.\n- **Port** er 12345 med mindre du har endret den i flrig-oppsettet (Config → Setup → Server).\n- **Fra en annen maskin** må du sørge for at flrig-serveren kan nås. Den lytter på alle grensesnitt, men brannmuren din er kanskje ikke enig.\n- Når appen er tilkoblet, betyr en manglende frekvens vanligvis at flrig selv ikke når radioen. Sjekk at displayet i flrig følger VFO-hjulet.',
			'settings.station.hrdTroubleshootingTitle' => 'Hvis appen ikke kan koble til',
			'settings.station.hrdTroubleshooting' => 'Dette kobler til **Ham Radio Deluxes Rig Control, som kjører på datamaskinen din**, ikke direkte til radioen — HRD snakker med radioen.\n\n- **Rig Control må allerede kjøre** og være koblet til radioen.\n- **IP-serveren må være aktivert.** Rig Control snakker bare med andre programmer gjennom den.\n- **Port** er 7809 med mindre du har endret den i innstillingene for IP-serveren.\n- **Fra en annen maskin** må du sørge for at brannmuren slipper tilkoblingen gjennom.\n\nDenne oppføringen er skrevet etter publiserte beskrivelser av HRDs protokoll og har ikke blitt kjørt mot HRD. Hvis den virker halvveis, er det verdt å rapportere.',
			'settings.station.n3fjpTroubleshootingTitle' => 'Hvis appen ikke kan koble til',
			'settings.station.n3fjpTroubleshooting' => 'Dette kobler til **et N3FJP-loggprogram som kjører på datamaskinen din**, ikke direkte til radioen — N3FJP snakker med radioen.\n\n- **Programmets API må være på**: Settings → Application Program Interface, kryss av for **TCP API Enabled**.\n- **Port** er 1100 med mindre du har endret den der.\n- **N3FJP må ha et radiogrensesnitt satt opp** for å følge eller stille inn radioen. Uten det rapporterer programmet bare det som skrives inn i loggevinduet.\n- N3FJP rapporterer bare bånd, modus og frekvens: ingen effekt, ingen sendestatus.\n\nDenne oppføringen er skrevet etter N3FJPs publiserte API og har ikke blitt kjørt mot N3FJP. Hvis den virker halvveis, er det verdt å rapportere.',
			'settings.station.commanderTroubleshootingTitle' => 'Hvis appen ikke kan koble til',
			'settings.station.commanderTroubleshooting' => 'Dette kobler til **DXLab Commander, som kjører på datamaskinen din**, ikke direkte til radioen — Commander snakker med radioen.\n\n- **Commander må allerede kjøre** og være koblet til radioen.\n- **Nettverkstjenesten må være på**: **Net Serv**-knappen i Radio-panelet i Commanders Configuration-vindu.\n- **Port** er 52002, den tredje porten i blokken som starter på Net Servs **Base Port** (52000 med mindre du har endret den).\n- **Fra en annen maskin** må du sørge for at brannmuren slipper tilkoblingen gjennom.\n\nDenne oppføringen er skrevet etter Commanders publiserte TCP-meldinger og har ikke blitt kjørt mot Commander. Hvis den virker halvveis, er det verdt å rapportere.',
			'settings.station.ic705TroubleshootingTitle' => 'Hvis radioen aldri svarer',
			'settings.station.ic705Troubleshooting' => 'Radioen har **én enkelt** fjernstyringsøkt. Når innloggingen ignoreres, er det nesten alltid noe annet som bruker den.\n\n- **Lukk alle andre klienter.** wfview eller RS-BA1 koblet til samme radio holder på den ene økten, og innloggingen her blir rett og slett ignorert så lenge.\n- **Sjekk radioens nettverksinnstillinger.** WLAN må være på, radioen må være på samme nettverk, og fjernstyringsfunksjonen (Network) må være aktivert.\n- **Portene må samsvare** med radioens Control Port og Serial Port (UDP), eller portene som er videresendt til dem. Feil port blir møtt med stillhet, akkurat som en radio som er av.\n- **Slå radioens WLAN av og på** hvis den blir hengende. Det rydder pålitelig bort en økt som har hengt seg opp på radioen.\n\nEt **feil passord blir uttrykkelig avvist**, ikke møtt med stillhet. Hvis du havnet her i stedet for å få en "avvist"-melding, er ikke passordet problemet.',
			'settings.station.icomLanTroubleshooting' => 'Radioen har **én enkelt** fjernstyringsøkt. Når innloggingen ignoreres, er det nesten alltid noe annet som bruker den.\n\n- **Lukk alle andre klienter.** wfview, RS-BA1 eller Icoms Remote Utility koblet til samme radio holder på den ene økten, og innloggingen her blir rett og slett ignorert så lenge.\n- **Sjekk radioens nettverksinnstillinger.** LAN-porten må være koblet til samme nettverk som denne enheten, **Network Control** må være på, og brukernavnet og passordet må være satt opp som en nettverksbruker på radioen.\n- **Portene må samsvare** med radioens Control Port og Serial Port (UDP), eller portene som er videresendt til dem. Feil port blir møtt med stillhet, akkurat som en radio som er av.\n- **Hvis den kobler til, men aldri svarer**, må CI-V-adressen her samsvare med radioens CI-V ADDRESS-meny. Denne oppføringen fyller inn adressen modellen leveres med.\n- **Slå radioen av og på** hvis den blir hengende.',
			'settings.station.statusStale' => 'Svarer ikke',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => 'Ikke tilkoblet',
			'settings.station.statusConnecting' => 'Kobler til…',
			'settings.station.statusDisconnecting' => 'Kobler fra…',
			'settings.station.statusError' => 'Tilkoblingen mislyktes',
			'settings.station.currentRadioSettings' => 'Gjeldende radioinnstillinger',
			'settings.station.antennaBands' => 'Bånd',
			'settings.station.antennaType' => 'Antennetype',
			'settings.station.antennaTypeRequired' => 'Velg en antennetype',
			'settings.station.antennaTypes.dipole' => 'Dipol',
			'settings.station.antennaTypes.vertical' => 'Vertikal',
			'settings.station.antennaTypes.yagiBeam' => 'Yagi / beam',
			'settings.station.antennaTypes.loop' => 'Loop',
			'settings.station.antennaTypes.longWire' => 'Langtråd / EFHW',
			'settings.station.antennaTypes.otherType' => 'Annet',
			'settings.station.keyType' => 'Nøkkeltype',
			'settings.station.keyTypeRequired' => 'Velg en nøkkeltype',
			'settings.station.keyTypes.straight' => 'Håndnøkkel',
			'settings.station.keyTypes.sideswiper' => 'Sideswiper',
			'settings.station.keyTypes.bug' => 'Bug (mekanisk halvautomatisk)',
			'settings.station.keyTypes.fullyAutomatic' => 'Helautomatisk keyer',
			'settings.station.keyTypes.singlePaddle' => 'Enkel paddle',
			'settings.station.keyTypes.dualPaddle' => 'Dobbel paddle',
			'settings.station.keyTypes.computerDriven' => 'Datamaskinstyrt',
			'settings.station.keyTypes.otherType' => 'Annet',
			'settings.station.softwareIntermediaries' => 'Programvare som mellomledd',
			'settings.station.otherBrands' => 'Andre merker',
			'settings.station.otherEquipment' => 'Annet utstyr (antenner, nøkler osv.)',
			'settings.station.developmentTools' => 'Utviklerverktøy',
			'settings.station.newAntenna' => 'Ny antenne',
			'settings.station.newKey' => 'Ny nøkkel',
			'settings.station.newKeyer' => 'WinKeyer (K1EL eller kompatibel)',
			'settings.station.newMidiController' => 'MIDI-kontroller',
			'settings.station.newGpsReceiver' => 'GPS-mottaker (USB, seriell eller nettverk)',
			'settings.station.newGpsd' => 'gpsd (GPS-daemon)',
			'settings.station.midi.name' => 'Navn',
			'settings.station.midi.device' => 'Enhet',
			'settings.station.midi.deviceNone' => 'Velg en enhet',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name} (ikke tilkoblet)',
			'settings.station.midi.statusConnected' => 'Tilkoblet',
			'settings.station.midi.statusWaiting' => 'Ikke tilkoblet — koble den til eller slå den på',
			'settings.station.midi.statusNoDevice' => 'Velg hvilken enhet denne kontrolleren er',
			'settings.station.midi.statusUnavailable' => 'MIDI er ikke tilgjengelig på denne enheten',
			'settings.station.midi.statusFailed' => ({required Object message}) => 'Kunne ikke åpne den: ${message}',
			'settings.station.midi.lastMessage' => 'Siste melding',
			'settings.station.midi.lastNone' => 'Beveg en kontroll for å se hva den sender',
			'settings.station.midi.notMapped' => 'ikke tilordnet',
			'settings.station.midi.shortcut' => ({required Object command}) => 'snarvei ${command}',
			'settings.station.midi.sectionRadioA' => 'Radio A',
			'settings.station.midi.sectionRadioB' => 'Radio B',
			'settings.station.midi.radioBNeedsSo2r' => 'Kontrollene for Radio B virker bare mens SO2R er på.',
			'settings.station.midi.sectionKeying' => 'Meldinger',
			'settings.station.midi.learn' => 'Lær',
			'settings.station.midi.learning' => 'Beveg en kontroll…',
			'settings.station.midi.clear' => 'Tøm',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'Trenger en knapp eller pad — prøv en annen',
			'settings.station.midi.needsEncoder' => 'Trenger et ratt som sender CC — prøv et annet',
			'settings.station.midi.needsFader' => 'Trenger et ratt eller en skyvekontroll — prøv en annen',
			'settings.station.midi.coding' => 'Koding',
			'settings.station.midi.codings.relative' => 'Relativ (auto)',
			'settings.station.midi.codings.twos' => 'Relativ (toerkomplement)',
			'settings.station.midi.codings.offset64' => 'Relativ (offset 64)',
			'settings.station.midi.codings.sign' => 'Relativ (fortegnsbit)',
			'settings.station.midi.codings.absolute' => 'Absolutt ratt',
			'settings.station.midi.step' => 'Trinn',
			'settings.station.midi.stepCw' => 'CW-trinn',
			'settings.station.midi.pttHold' => 'Hold inne',
			'settings.station.midi.pttToggle' => 'Veksle',
			'settings.station.midi.pttMode' => 'PTT-modus',
			'settings.station.midi.settingsFor' => ({required Object target}) => 'Innstillinger for ${target}',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · kanal ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => 'Note ${number} · kanal ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => 'Pitch bend · kanal ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO grov',
			'settings.station.midi.targets.vfoFine' => 'VFO fin',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => 'Effekt',
			'settings.station.midi.targets.wpm' => 'Keyerhastighet',
			'settings.station.midi.targets.bandUp' => 'Bånd opp',
			'settings.station.midi.targets.bandDown' => 'Bånd ned',
			'settings.station.midi.targets.modeNext' => 'Neste modus',
			'settings.station.midi.targets.passbandLow' => 'Nedre passbåndkant',
			'settings.station.midi.targets.passbandHigh' => 'Øvre passbåndkant',
			'settings.station.midi.targets.afGain' => 'AF-forsterkning',
			'settings.station.midi.targets.rfGain' => 'RF-forsterkning',
			'settings.station.midi.targets.mute' => 'Demp',
			'settings.station.midi.targets.message' => ({required Object n}) => 'Melding ${n}',
			'settings.station.midi.targets.stop' => 'Stopp sending',
			'settings.station.midi.ignored.noRadio' => 'ingen radio',
			'settings.station.midi.ignored.so2rOff' => 'SO2R er av',
			'settings.station.midi.ignored.dataMode' => 'stilles ikke inn i en digitalmodus',
			'settings.station.midi.ignored.noPtt' => 'denne radioen har ingen PTT appen kan nøkle',
			'settings.station.midi.ignored.notPhone' => 'PTT nøkler bare i telefonimoduser',
			'settings.station.midi.ignored.keyedElsewhere' => 'allerede nøklet fra et annet sted — lar den være',
			'settings.station.midi.ignored.unsupported' => 'radioen rapporterer det ikke',
			'settings.station.midi.ignored.noMovement' => 'ingen bevegelse',
			'settings.station.midi.ignored.muteNeedsAf' => 'denne radioen demper via AF-forsterkningen — beveg kontrollen for AF-forsterkning én gang først',
			'settings.station.keyViaRadio' => ({required Object radio}) => 'CAT-keyer i ${radio}',
			'settings.station.keyOnDevice' => ({required Object device}) => 'Nøkkel på ${device}',
			'settings.station.trackStationInfo' => 'Registrer stasjonsinfo for hver QSO',
			'settings.station.includeStationInfoInAdif' => 'Ta med i ADIF-eksporter',
			'settings.station.whatToTrack' => 'Hva skal registreres?',
			'settings.station.trackFieldRig' => 'Transceiver',
			'settings.station.trackFieldPower' => 'Effekt',
			'settings.station.watts' => 'Watt',
			'settings.station.trackFieldAntenna' => 'Antenne',
			'settings.station.trackFieldKey' => 'CW-nøkkel',
			'settings.station.placeholderConnectDelay' => 'Tilkoblingsforsinkelse (ms)',
			'settings.station.placeholderConnectDelayDescription' => 'Hvor lang tid det simulerte handshaket tar. Tomt eller 0 kobler til umiddelbart.',
			'settings.station.placeholderDropAfter' => 'Bryt etter (sekunder)',
			'settings.station.placeholderDropAfterDescription' => 'Bryter tilkoblingen av seg selv, for å teste gjenoppkoblingen. Tomt eller 0 bryter aldri.',
			'settings.station.placeholderFailConnect' => 'La tilkoblingen alltid mislykkes',
			'settings.station.placeholderConnectFailure' => 'Dette utstyret er satt til å avvise tilkoblingen',
			'settings.station.placeholderFreq' => 'Frekvens (kHz)',
			'settings.station.placeholderFreqDescription' => 'Frekvensen denne radioen starter på. Etterpå rapporterer den tilbake det appen stiller den inn på.',
			'settings.station.placeholderMode' => 'Modus',
			'settings.station.placeholderModeDescription' => 'Modusen denne radioen starter i, f.eks. USB, CW, FT8.',
			'settings.station.placeholderPower' => 'Effekt (watt)',
			'settings.station.placeholderPurpose' => 'Bruk denne radioen til å holde oversikt over hvilken rigg du bruker, til bruk i loggen',
			'settings.station.placeholderReplyDelay' => 'Svarforsinkelse (ms)',
			'settings.station.placeholderReplyDelayDescription' => 'Hvor lang tid denne radioen bruker på å rapportere en endring tilbake. Tomt eller 0 svarer umiddelbart.',
			'settings.station.cwKeyerField' => 'CAT CW-keyer',
			'settings.station.cwKeyerFieldDescription' => 'Om denne radioen nøkler CW fra tekst over CAT. Av for en rigg appen ikke kjenner.',
			'settings.station.voiceMemories' => 'Taleminner',
			'settings.station.voiceMemoriesDescription' => 'Hvor mange taleminner radioen spiller av over CAT. 0 for ingen.',
			'settings.station.voiceMemoriesInvalid' => 'Et heltall, 0 eller mer',
			'settings.station.provides' => 'Tilbyr',
			'settings.station.providesScope' => 'Båndscope',
			'settings.station.providesKeyer' => 'CW-keyer',
			'settings.station.providesVoice' => 'Talekeyer',
			'settings.station.providesSwitch' => 'Antenneswitch',
			'settings.station.providesRotator' => 'Rotor',
			'settings.station.providesAudioMixer' => 'Lydmikser',
			'settings.station.providesSo2rController' => 'SO2R-kontroller',
			'settings.station.providesAntenna' => 'Antenne',
			'settings.station.providesKey' => 'CW-nøkkel',
			'settings.station.yaesuMeterCapture' => 'Registrer måleravlesninger',
			'settings.station.yaesuBinaryMeterCaptureDescription' => 'Leser radioens måler for utgangseffekt og flagget for høy SWR under sending og skriver råverdiene til loggen. Brukes til å bygge skalaen Yaesu ikke publiserer — verdiene vises ikke som målere.',
			'settings.station.kenwoodMeterCaptureDescription' => 'Leser radioens S-meter under mottak og effekt-, SWR-, COMP- og ALC-målerne under sending, og skriver råverdiene til loggen. Brukes til å bygge skalaene Kenwood ikke publiserer.',
			'settings.station.yaesuMeterCaptureDescription' => 'Leser radioens PO-, SWR- og ALC-målere under sending og skriver råverdiene til loggen. Brukes til å bygge skalaen Yaesu ikke publiserer — verdiene vises ikke som målere.',
			'settings.station.telemetryInterval' => 'Intervall for måleravlesning (ms)',
			'settings.station.telemetryIntervalDescription' => 'Hvor ofte radioens målere leses mens den sender. La stå tomt for det raskeste denne tilkoblingen klarer, opptil 200 ms.',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => 'Et helt antall millisekunder, ${min} til ${max}',
			'settings.station.pollInterval' => 'Spørreintervall i hvile (ms)',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => 'Hvor ofte radioen spørres om frekvens og modus når ingen av dem endres. La stå tomt for ${fallback} ms.',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => 'Et helt antall millisekunder, ${min} til ${max}',
			'settings.station.ratedPower' => 'Merkeeffekt (W)',
			'settings.station.ratedPowerDescription' => 'Det denne radioen gir ut ved full drive. SDR-programmet dens angir effekten som en andel av dette. La stå tomt for 100 W.',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => 'Et helt antall watt, 1 til ${max}',
			'settings.station.advancedSettings' => 'Avanserte innstillinger',
			'settings.station.placeholderSwr' => 'SWR-avlesning',
			'settings.station.placeholderSwrDescription' => 'Hva denne radioen rapporterer på SWR-måleren under sending. Over 1,8 gir panelet en advarsel.',
			'settings.station.placeholderSwrInvalid' => 'Et tall, 1 eller mer',
			'settings.station.keyerNone' => 'Ingen',
			'settings.station.cwDialect' => 'Dialekt for CW-nøkling',
			'settings.station.cwDialectDescription' => 'Hvilken variant av KY-kommandoen denne radioen godtar. Ingen betyr ingen CW-nøkling over CAT.',
			'settings.station.cwDialectKenwood' => 'Kenwood (KY, fylt ut til 24)',
			'settings.station.cwDialectElecraft' => 'Elecraft (KY-tekst)',
			'settings.station.voiceDialect' => 'Dialekt for talekeyer',
			'settings.station.voiceDialectDescription' => 'Hvordan denne radioen spiller av taleminnene sine over CAT. Ingen betyr ingen taleminner over CAT. Med en dialekt, men uten antall, gjelder dialektens standardantall.',
			'settings.station.voiceDialectPb' => 'Kenwood (PB, TS-590-stil)',
			'settings.station.voiceDialectK4' => 'Elecraft K4 (PB og DA)',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3 (knappetrykk)',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S med KDVR3 (knappetrykk)',
			'settings.station.placeholderDiagnostic' => 'Simulert',
			'settings.station.placeholderWholeNumberInvalid' => 'Må være et heltall, 0 eller mer',
			'settings.station.placeholderFreqInvalid' => 'Må være en frekvens i kHz, større enn null',
			'settings.station.placeholderModeInvalid' => 'Må være et modusnavn, f.eks. USB, CW, FT8',
			'settings.station.simulatedSwitchAntennas' => 'Antenner',
			'settings.station.simulatedSwitchRadios' => 'Radioporter',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => 'Et heltall, ${min} til ${max}',
			'settings.station.switchLayout' => 'Oppsett',
			'settings.station.switchLayoutDescription' => 'Hvilken side av switchen radioene dine er koblet til.',
			'settings.station.switchLayoutRequired' => 'Velg hvordan switchen er koblet',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => 'Switchen avviste "${command}" (feil ${code})',
			'settings.station.switchBusyTransmitting' => 'Den porten sender — antennen ble ikke byttet',
			'settings.station.switchNoAntenna' => 'Ingen',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => '${antennas} antenner, ${radios} radioer',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => '${antennas} antenner, 1 radio',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 antenne, ${radios} radioer',
			'settings.station.switchCommonPort' => 'Felles',
			'settings.station.dcnAddress' => 'Enhetsadresse',
			'settings.station.dcnAddressDescription' => 'Adressen som er satt med DIP-bryterne på modulen. En koaksrelémodul er satt til 2 fra fabrikken.',
			'settings.station.dcnAddressRequired' => 'Må være en enhetsadresse fra 1 til 99',
			'settings.station.switchPortLabel' => ({required Object port}) => 'Port ${port}',
			'settings.station.switchPortAutoHint' => 'følger bånddata',
			'settings.station.switchPortTransmittingHint' => 'sender — kan ikke endres nå',
			'settings.station.switchCurrentStateHeader' => 'Gjeldende tilstand',
			'settings.station.switchCurrentStateDescription' => 'Hvilken antenne hver radioport er på akkurat nå. Endringer trer i kraft umiddelbart.',
			'settings.station.switchWiringHeader' => 'Kabling',
			'settings.station.switchWiringDescription' => 'Gi hver antenneport navnet du kjenner den under, og velg hvilken av antennene dine som er koblet til den.',
			'settings.station.switchPortNamePlaceholder' => 'Ditt navn på den',
			'settings.station.switchPortAntenna' => 'Antenne',
			'settings.station.switchPortInhibitedHint' => 'sending sperret',
			'settings.station.rotatorAxes' => 'Akser',
			'settings.station.rotatorAxesDescription' => 'Om rotoren dreier bare i asimut, eller også i elevasjon (en G-5500 eller lignende).',
			'settings.station.rotatorAxesAzimuth' => 'Bare asimut',
			'settings.station.rotatorAxesAzimuthElevation' => 'Asimut og elevasjon',
			'settings.station.rotatorAzimuthOffset' => 'Asimutoffset',
			'settings.station.rotatorAzimuthOffsetDescription' => 'Grader som legges til det kontrolleren leser av, når nullpunktet ikke er rettvisende nord. Dreiningen korrigeres tilsvarende.',
			'settings.station.rotatorElevationOffset' => 'Elevasjonsoffset',
			'settings.station.rotatorAzimuthMin' => 'Laveste asimut',
			'settings.station.rotatorAzimuthMax' => 'Høyeste asimut',
			'settings.station.rotatorAzimuthMaxDescription' => 'I kontrollerens egne grader. Over 360 for en rotor med overlapp, som da tar den korteste veien.',
			'settings.station.rotatorElevationMin' => 'Laveste elevasjon',
			'settings.station.rotatorElevationMax' => 'Høyeste elevasjon',
			'settings.station.rotatorElevationMaxDescription' => 'I kontrollerens egne grader. Over 90 for en rotor som kan vippe over.',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => 'Hele grader, ${min} til ${max}',
			'settings.station.rotatorLimitsInvalid' => 'Den laveste grensen må være under den høyeste',
			'settings.station.rotatorPollInterval' => 'Spørreintervall (ms)',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'Hvor ofte rotoren spørres om hvor den peker. La stå tomt for ${fallback} ms.',
			'settings.station.rotatorAxesRequired' => 'Velg hvilke akser rotoren dreier om',
			'settings.station.rotatorRefused' => 'Kontrolleren avviste en kommando. Sjekk at den er satt til GS-232-modus.',
			'settings.station.buddihexStuck' => 'Masten sluttet å dreie før den nådde dit den sist ble sendt. Sjekk om noe står i veien, og drei den deretter mer enn 5° fra der den står for å fjerne denne feilen.',
			'settings.station.buddihexCompassMissing' => 'Rotorens kontroller finner ikke kompasset sitt. Sjekk kablingen mellom kompasset og kontrollerkortet.',
			'settings.station.buddihexCompassNotReady' => 'Rotorens kompass er ikke klart ennå. Slå kontrolleren av og på hvis dette ikke går over.',
			'settings.station.buddihexCompassCalibration' => 'Rotorens kompass besto ikke kalibreringssjekken da kontrolleren startet. Slå kontrolleren av og på for å sjekke det på nytt.',
			'settings.station.buddihexFault' => 'Rotorens kontroller melder om en feil med kompasset.',
			'settings.station.buddihexTroubleshooting' => 'Kontrolleren til BuddiHex-rotoren svarer over WiFi, på UDP-port 4210:\n\n- **På sitt eget WiFi-nettverk**, det den lager inntil den er satt opp (med navnet ESP- og seks bokstaver og sifre), er adressen 192.168.4.1. Koble denne enheten til det nettverket først.\n- **På ditt WiFi**, når du har lagt det inn på kontrollerens nettside, bruker du adressen ruteren din ga den: i ruterens enhetsliste heter kontrolleren ESP- og de samme seks bokstavene og sifrene.\n- **Kalibrer retningen etter hver oppstart**: pek antennen mot rettvisende nord, og trykk deretter Calibrate North på kontrollerens nettside. Den glemmer kalibreringen når den slås av, og rapporterer kompassets magnetiske retning inntil da.\n- **På Mac, iPhone eller iPad** trenger Ham2K Power Logger tilgang til lokalt nettverk (Innstillinger → Personvern og sikkerhet → Lokalt nettverk).',
			'settings.station.rotctldRefused' => ({required Object code}) => 'rotctld avviste kommandoen (Hamlib-feil ${code}).',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'rotctld kunne ikke lese hvor rotoren peker (Hamlib-feil ${code}).',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'rotctld avviste den retningen fordi den er utenfor rotorens grenser (Hamlib-feil ${code}). Sjekk grensene rotctld ble startet med.',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'rotctld fikk ikke svar fra rotoren (Hamlib-feil ${code}). Sjekk rotorens tilkobling til datamaskinen som kjører rotctld.',
			'settings.station.rotctldUnreadable' => 'Noe svarer på denne porten, men ikke slik rotctld gjør. Sjekk vert og port.',
			'settings.station.rotctldTroubleshooting' => 'Dette kobler til en **rotctld-daemon du kjører selv**, ikke direkte til rotoren — Hamlibs backend snakker med kontrolleren og støtter de fleste av dem.\n\n- **Daemonen må allerede kjøre**, f.eks. `rotctld -m 601 -r /dev/ttyUSB0` for en GS-232A. Finn modellnummeret til kontrolleren din med `rotctl -l`.\n- **Fra en annen maskin** må du slippe port 4533 gjennom brannmuren på den maskinen. rotctld lytter på alle adresser med mindre den er startet med `-T`.\n- **Port** er 4533 med mindre du startet daemonen med `-t`.\n- **PstRotator** svarer også, med **Gpredict** valgt som tracker og Tracking på.\n- Rotoren dreies bare så langt som grensene rotctld håndhever, og som den selv rapporterer — angi dem med `-C min_az=…,max_az=…` når du starter den. Offsetene her er for en kontroller der nullpunktet ikke er rettvisende nord.',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} enhet', other: '${count} enheter', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => 'Søker etter satellitter',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => 'Søker · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} satellitt', other: '${count} satellitter', ), 
			'settings.station.everywareUser' => 'Bruker',
			'settings.station.everywareUserDescription' => 'Bare når serveren ber om innlogging. La det ellers stå tomt.',
			'settings.station.everywarePassword' => 'Passord',
			'settings.station.everywareNeedsLogin' => 'Denne serveren ber om bruker og passord.',
			'settings.station.everywareLoginRefused' => 'Serveren avviste denne brukeren og dette passordet.',
			'settings.station.everywareServerOffline' => 'Koble til Everyware-serveren dens først.',
			'settings.station.everywareRotorUnreachable' => 'Serveren når ikke kontrolleren til denne rotoren.',
			'settings.station.everywareDeviceGone' => 'Serveren har ikke lenger denne enheten.',
			'settings.station.everywareNoDirectionOpen' => 'Alle retninger er sperret av en annen switch.',
			'settings.station.everywarePositionLocked' => ({required Object position}) => '${position} er sperret av en annen switch.',
			'settings.station.everywareDevicesHeader' => 'Enheter',
			'settings.station.everywareDevicesDescription' => 'Hver enhet som slås på, blir eget utstyr, i denne listen og i alle paneler. Slår du av en, fjernes den.',
			'settings.station.everywareDevicesDisconnected' => 'Koble til for å se denne serverens rotorer og switcher.',
			'settings.station.everywareDevicesLastSeen' => 'Ikke tilkoblet: dette er det serveren hadde sist den var tilkoblet.',
			'settings.station.everywareKindRotor' => 'Rotor',
			'settings.station.everywareKindSwitch' => 'Switch',
			'settings.station.everywareKindMap' => 'Retningsswitch',
			'settings.station.everywareKindBand' => 'Båndswitch',
			'settings.station.everywareKindBank' => 'Av/på-switchbank, støttes ikke ennå',
			'settings.station.everywareKindStack' => 'Stack, støttes ikke ennå',
			'settings.station.everywareFollowHeader' => 'Automatisk omkobling',
			'settings.station.everywareFollowRadio' => 'Følger',
			'settings.station.everywareFollowRadioA' => 'Radio A',
			'settings.station.everywareFollowRadioB' => 'Radio B (SO2R)',
			'settings.station.everywareFollowBand' => 'Følg radioens bånd',
			'settings.station.everywareFollowBandDescription' => 'Velger posisjonen som dekker hovedradioens frekvens hver gang den endres. Andre som deler stasjonen, ser også at den bytter.',
			'settings.station.everywareFollowBearing' => 'Pek mot stasjonen som kjøres',
			'settings.station.everywareFollowBearingDescription' => 'Velger retningen nærmest stasjonen i kallesignalfeltet hver gang den endres. Andre som deler stasjonen, ser også at den bytter.',
			'settings.station.everywareTroubleshooting' => 'Dette kobler til en **GH Everyware-server**, programmet som deler en stasjons Green Heron-rotorer og -switcher over nettverket.\n\n- **Port** er 17220 med mindre serveren er satt opp på en annen. Utenfra stasjonens nettverk må ruteren videresende den porten til serverens datamaskin.\n- **Bruker og passord** bare når serveren har brukerautentisering slått på. La ellers begge stå tomme.\n- **Serveren tar imot et begrenset antall klienter**, fire med mindre noe annet er satt. Når den er full, lukk en annen klient og koble til igjen.\n- Når du er tilkoblet, kryss av for rotorene og switchene du vil ha under **Enheter**. Hver av dem blir eget utstyr, i denne listen og i alle paneler.\n- **Andre operatører kan dele stasjonen.** Å dreie en rotor eller bytte antenne her flytter den for alle.',
			'settings.station.pstRotatorTroubleshooting' => 'PstRotator svarer først når den er satt opp for det, og sier ellers ingenting:\n\n- **Slå på UDP Control** i PstRotators Setup-meny.\n- **Bruk samme port**: Communication → UDP Control Port, 12000 med mindre den er endret. PstRotator svarer på neste port oppover (12001), som må være ledig på denne enheten.\n- **Koble PstRotator til kontrolleren sin.** Før det er gjort, svarer den ingenting over UDP.\n- **Slipp den gjennom brannmuren** på PC-en som kjører PstRotator, og på denne enheten, som lytter etter svarene.\n- **På Mac, iPhone eller iPad** trenger Ham2K Power Logger tilgang til lokalt nettverk (Innstillinger → Personvern og sikkerhet → Lokalt nettverk).',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => 'Gjeldende tilstand: ${position}',
			'settings.station.rotatorDisconnected' => 'frakoblet',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '${degrees}° asimut',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '${degrees}° az',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '${degrees}° elevasjon',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '${degrees}° el',
			'settings.station.rotatorNoReading' => 'Venter på at kontrolleren skal rapportere posisjonen sin…',
			'settings.station.rotatorNotResponding' => 'svarer ikke',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => 'Dreier til ${heading}, så langt grensene til denne rotoren tillater',
			'settings.station.rotatorTargetAzimuth' => 'Drei til asimut',
			'settings.station.rotatorTargetAzimuthShort' => 'Drei til az',
			'settings.station.rotatorTargetElevation' => 'Drei til elevasjon',
			'settings.station.rotatorTargetElevationShort' => 'Drei til el',
			'settings.station.rotatorAzimuthInvalid' => 'Må være 0 til 360',
			'settings.station.rotatorElevationInvalid' => 'Må være 0 til 180',
			'settings.station.rotatorTurn' => 'Drei',
			'settings.station.rotatorStop' => 'Stopp',
			'settings.station.amplifierDisconnected' => 'Frakoblet',
			'settings.station.amplifierOperate' => 'Operate',
			'settings.station.amplifierStandby' => 'Standby',
			'settings.station.amplifierAntenna' => ({required Object port}) => 'Ant ${port}',
			'settings.station.amplifierLevelLow' => 'Lav',
			'settings.station.amplifierLevelMid' => 'Middels',
			'settings.station.amplifierLevelHigh' => 'Høy',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W, SWR ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => 'ingen bånd',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => 'Alarm: ${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model}: ${reading}',
			'settings.station.amplifierOff' => 'Av, eller svarer ikke',
			'settings.station.amplifierWaiting' => 'Venter på at forsterkeren skal rapportere…',
			'settings.station.amplifierHeldOn' => 'Holdes på av denne datamaskinen. Forsterkerens egen strømbryter kan ikke slå den av så lenge dette varer: bruk Slå av.',
			'settings.station.amplifierKeyOperate' => 'Operate',
			'settings.station.amplifierKeyStandby' => 'Standby',
			'settings.station.amplifierKeyTune' => 'Avstem',
			'settings.station.amplifierKeyAntenna' => 'Antenne',
			'settings.station.amplifierKeyInput' => 'Inngang',
			'settings.station.amplifierKeyLevel' => 'Effektnivå',
			'settings.station.amplifierKeyBandDown' => 'Bånd ned',
			'settings.station.amplifierKeyBandUp' => 'Bånd opp',
			'settings.station.amplifierPowerOn' => 'Slå på',
			'settings.station.amplifierPowerOff' => 'Slå av',
			'settings.station.amplifierPowerUnsupported' => 'Denne tilkoblingen kan ikke slå på forsterkeren. Det krever DTR-linjen på forsterkerens egen port, på en datamaskin.',
			'settings.station.amplifierPowerFailed' => 'Porten ville ikke endre DTR-linjen sin.',
			'settings.station.amplifierPowerDisconnected' => 'Ikke tilkoblet, så ingenting ble sendt til forsterkeren.',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'Forsterkeralarm',
			'settings.station.amplifierWarnings.noAntenna' => 'Ingen antenne valgt',
			'settings.station.amplifierWarnings.antennaSwr' => 'Høy SWR på antennen',
			'settings.station.amplifierWarnings.noBand' => 'Ikke noe gyldig bånd',
			'settings.station.amplifierWarnings.powerLimit' => 'Effektgrensen overskredet',
			'settings.station.amplifierWarnings.overheating' => 'Overoppheting',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'Tuner ikke tilgjengelig',
			'settings.station.amplifierWarnings.tuningWithoutPower' => 'Avstemming uten effekt',
			'settings.station.amplifierWarnings.tunerBypassed' => 'Tuner forbikoblet',
			'settings.station.amplifierWarnings.heldByRemote' => 'Holdes på via fjernstyring',
			'settings.station.amplifierWarnings.combinerOverheating' => 'Overoppheting i combiner',
			'settings.station.amplifierWarnings.combinerFault' => 'Feil i combiner',
			'settings.station.amplifierWarnings.generic' => 'Advarsel',
			'settings.station.amplifierAlarms.swr' => 'SWR over grensen',
			'settings.station.amplifierAlarms.protection' => 'Vern utløst',
			'settings.station.amplifierAlarms.overdrive' => 'Inngangen overstyrt',
			'settings.station.amplifierAlarms.overheating' => 'Overoppheting',
			'settings.station.amplifierAlarms.combinerFault' => 'Feil i combiner',
			'settings.station.amplifierAlarms.generic' => 'Utløst',
			'settings.station.configUnreadable' => 'De lagrede innstillingene for denne radioen kunne ikke leses. Åpne innstillingene og oppgi dem på nytt, eller fjern radioen og legg den til igjen.',
			'settings.station.serialUnavailableHere' => 'Serieporter er ikke tilgjengelige på iPhone eller iPad. Koble til denne radioen via Bluetooth eller nettverket.',
			'settings.station.transportUnavailableHere' => 'Tilkoblingen til denne radioen er ikke tilgjengelig på denne enheten.',
			'settings.station.autoConnectHeld' => 'Denne appen sluttet å svare forrige gang den koblet til denne radioen, så den koblet ikke til av seg selv denne gangen. Trykk Koble til for å prøve igjen.',
			'settings.offlineData.title' => 'Offlinedata',
			'settings.offlineData.noFiles' => 'Ingen datafiler',
			'settings.offlineData.noFilesDescription' => 'Aktiver aktivitets- eller oppslagsutvidelser for å laste ned offlinedataene deres her.',
			'settings.offlineData.refresh' => 'Oppdater',
			'settings.offlineData.refreshing' => 'Oppdaterer…',
			'settings.offlineData.updateAll' => 'Oppdater alle',
			'settings.offlineData.updatingAll' => 'Oppdaterer alle datafiler…',
			'settings.offlineData.neverDownloaded' => 'Aldri lastet ned',
			'settings.offlineData.updatedJustNow' => 'Oppdatert akkurat nå',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => 'Oppdatert for ${days}d siden',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => 'Oppdatert for ${days}d ${hours}t siden',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => 'Oppdatert for ${hours}t siden',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => 'Oppdatert for ${hours}t ${minutes}m siden',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => 'Oppdatert for ${minutes}m siden',
			'settings.offlineData.lastDownloadRefused' => ({required Object imported, required Object existing}) => 'Den siste nedlastingen hadde bare ${imported} av ${existing} poster og ble ikke brukt. Oppdater for å godta den.',
			'settings.offlineData.extensionsSection' => 'Utvidelser',
			'settings.profiles.notSet' => 'Ikke angitt',
			'settings.profiles.personalInfo' => 'Personlig info',
			'settings.profiles.personalInfoNote' => 'Dette kan bli tatt med i genererte logger når det er relevant for innsending',
			'settings.profiles.name' => 'Navn',
			'settings.profiles.email' => 'E-post',
			'settings.profiles.club' => 'Klubb',
			'settings.profiles.arrlSection' => 'ARRL-seksjon',
			'settings.profiles.racSection' => 'RAC-seksjon',
			'settings.profiles.section' => 'Seksjon',
			'settings.search.clear' => 'Tøm',
			'settings.search.hint' => 'Søk i innstillinger',
			'settings.developer.developerModeDescription' => 'Aktiver utvikleradvarsler, feilsøkingslogger og verktøy.',
			'settings.developer.experiments' => 'Eksperimenter',
			'settings.developer.showIdleMetrics' => 'Vis tomgangsmålinger',
			'settings.developer.showIdleMetricsDescription' => 'Vis i statuslinjen hvor mye utvidelsesmotoren har gått på tomgang det siste sekundet. Trykk på den for snittene over 10 og 60 sekunder.',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '${percent}% tomgang',
			'settings.developer.idleMetricsAverages' => 'Snitt tomgang:',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}s ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} aktivert', other: '${count} aktivert', ), 
			'settings.developer.patchTrack' => 'Spor for kodeoppdateringer',
			'settings.developer.patchTrackDescription' => 'Hvilken ring for trådløse kodeoppdateringer denne enheten følger. Mer eventyrlystne ringer får rettelser tidligere, men mindre testet. Kodeoppdateringer tas i bruk ved neste omstart.',
			'settings.developer.trackStable' => 'Stabil',
			'settings.developer.trackUnstable' => 'Ustabil',
			'settings.developer.trackBleeding' => 'Dagsfersk',
			'settings.developer.checkingTrack' => ({required Object track}) => 'Sjekker etter kodeoppdatering på "${track}"…',
			'settings.developer.patchDownloaded' => 'Kodeoppdatering lastet ned — start appen på nytt for å ta den i bruk.',
			'settings.developer.noNewPatch' => ({required Object track}) => 'Ingen ny kodeoppdatering på "${track}".',
			'settings.developer.noPatchInstalled' => 'Ingen kodeoppdatering installert — kjører den utgitte builden.',
			'settings.developer.runningPatch' => ({required Object patch}) => 'Kjører kodeoppdatering #${patch}.',
			'settings.developer.deepLinks' => 'Dyplenker',
			'settings.developer.registerUrlSchemes' => 'Registrer URL-skjemaer',
			'settings.developer.registerUrlSchemesDescription' => 'La com.ham2k://-lenker åpne denne kopien av appen',
			'settings.developer.registerUrlSchemesDone' => 'Denne kopien åpner nå com.ham2k://-lenker',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => 'Kunne ikke registrere: ${error}',
			'settings.developer.diagnostics' => 'Diagnostikk',
			'settings.developer.importExport' => 'Import / eksport',
			'settings.developer.systemInformation' => 'Systeminformasjon',
			'settings.developer.appVersion' => 'Appversjon',
			'settings.developer.dataFolder' => 'Datamappe',
			'settings.developer.worktree' => 'Worktree',
			'settings.developer.launchedAt' => 'Startet',
			'settings.developer.loading' => '(laster…)',
			'settings.developer.panelLoadFailed' => 'Kunne ikke laste dette innstillingspanelet.',
			'settings.developer.extDevServer' => 'Utviklingsserver for utvidelser',
			'settings.developer.extensionSettings' => 'Utvidelsesinnstillinger',
			'settings.developer.extDevServerDescription' => 'Last utvidelser fra en utviklingsserver på nettverket ditt, og last dem inn på nytt når du lagrer.',
			'settings.developer.extDevServerAddress' => 'Serveradresse',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => 'Koble til',
			'settings.developer.extDevServerDisconnect' => 'Koble fra',
			'settings.developer.extDevServerConnecting' => 'Kobler til…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Leverer ${count} utvidelse: ${keys}', other: 'Leverer ${count} utvidelser: ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => 'Ikke tilkoblet',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => 'Siste innlasting: ${key} kl. ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} utvidelse lar seg ikke bygge', other: '${count} utvidelser lar seg ikke bygge', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'Ikke lastet fra serveren: ${reasons}',
			'settings.developer.extDevLink' => 'Utviklerverktøy på denne datamaskinen',
			'settings.developer.extDevLinkListening' => ({required Object port}) => 'h2kext-dev, kjørt i mappen til en utvidelse, ber her om å få laste den (port ${port}).',
			'settings.developer.extDevLinkStarting' => 'Gjør klar til å lytte etter utviklerverktøy…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => 'Utviklerverktøy når ikke denne appen: portene ${ports} er alle opptatt.',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => 'Utviklerverktøy når ikke denne appen: port ${port} er opptatt.',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => 'Utviklerverktøy når ikke denne appen: ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => 'Kjøre en utvidelse fra ${tool}?',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object keys, required Object dir}) => '${tool} ber om å få laste ${keys} fra ${dir}, og laste den inn på nytt når du lagrer.',
			'settings.developer.extDevLinkWarning' => 'Den kjører til appen avsluttes, og kan gjøre alt en installert utvidelse har lov til. Tillat det bare hvis du startet den selv.',
			'settings.developer.extDevLinkAllow' => 'Tillat',
			'settings.developer.extDevLinkDeny' => 'Ikke tillat',
			'settings.developer.catalog' => 'Utvidelseskatalog',
			'settings.developer.catalogSearchTracks' => 'Spor for katalogsøk',
			'settings.developer.catalogSearchStable' => 'Bare stabil',
			'settings.developer.catalogSearchUnstable' => 'Ustabil eller bedre',
			'settings.developer.catalogSearchBleeding' => 'Dagsfersk eller bedre',
			'settings.about.notices' => 'Varsler og meldinger',
			'settings.about.noticesDescription' => 'Kunngjøringer og statusmeldinger',
			'settings.about.releaseNotes' => 'Versjonsmerknader',
			'settings.about.copiedVersion' => 'Versjonsdetaljer kopiert til utklippstavlen',
			'settings.about.credits' => 'Krediteringer',
			'settings.about.creditsDescription' => 'Folkene som lager denne appen',
			'settings.credits.title' => 'Krediteringer',
			'settings.credits.createdBy' => ({required Object callsign}) => 'Opprettet av ${callsign}',
			'settings.credits.openSource' => ({required Object app}) => '${app} er åpen kildekode',
			'settings.credits.checkOutCode' => 'Sjekk ut koden og bidra på GitHub!',
			'settings.credits.teamPoLo' => 'Team PoLo',
			'settings.credits.creator' => 'Skaper og ledende utvikler',
			'settings.credits.developer' => 'Utvikler',
			'settings.credits.leadSupport' => 'Ledende støtte og dokumentasjon',
			'settings.credits.moreContributors' => 'Flere bidragsytere',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'Kodebidragsyter: ${contributions}',
			'settings.credits.documentation' => 'Dokumentasjon',
			'settings.panels.settings' => 'Appinnstillinger',
			'settings.panels.settingsDescription' => 'Få appen til å virke slik du vil',
			'settings.panels.commonSettings' => 'Vanlige innstillinger',
			'settings.panels.syncDescription' => 'Sikkerhetskopier og synkroniser loggene dine mellom enheter',
			'settings.panels.accountsDescription' => 'Innloggingsdetaljer for tjenester, offlinedata og mer',
			'settings.panels.extensions' => 'Utvidelser og funksjoner',
			'settings.panels.extensionsDescription' => 'Aktiviteter, konkurranser, dashbordpaneler og flere funksjoner',
			'settings.panels.profilesDescription' => 'Operatørens kallesignal og stasjonsprofil',
			'settings.panels.stationProfiles' => 'Stasjonsprofiler',
			'settings.panels.developerSettings' => 'Utviklerinnstillinger',
			'settings.panels.developerSettingsDescription' => 'Verktøy for feilsøking og utvikling',
			'settings.panels.about' => 'Om',
			'settings.panels.aboutDescription' => 'Versjon, krediteringer og juridisk informasjon',
			'settings.panels.unavailableTitle' => 'Noen innstillinger er utilgjengelige',
			'settings.panels.unavailableText' => 'Kjøremiljøet for utvidelser kunne ikke starte, så innstillinger fra utvidelser mangler.',
			'settings.panels.station' => 'Stasjonsoppsett',
			'settings.panels.stationDescription' => 'CAT-styring og flere alternativer',
			'settings.panels.peers' => 'Andre enheter',
			'settings.panels.peersDescription' => 'Koble til andre enheter i nærheten',
			'settings.showMoreSettings' => 'Vis flere innstillinger',
			'settings.gridPrecision' => 'Gridpresisjon',
			'settings.gridPrecisionOpts.six' => '6 sifre (FN31pr)',
			'settings.gridPrecisionOpts.eight' => '8 sifre (FN31pr55)',
			'settings.gridPrecisionDescription.six' => '6 sifre',
			'settings.gridPrecisionDescription.eight' => '8 sifre',
			'settings.systemLists.currentRadio' => 'Gjeldende radio',
			'settings.systemLists.radioForPosition' => ({required Object position}) => 'Radio for posisjon ${position}',
			'settings.systemLists.currentRadioPhrase' => 'den konfigurerte hovedradioen',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => 'radioen valgt for posisjon ${position}',
			'commands.enableSyncFirst' => 'Aktiver synkronisering i Innstillinger først.',
			'commands.fullResyncStarted' => 'Full ny synkronisering startet — lokale data ble sikkerhetskopiert først.',
			'commands.noDataFilesMatched' => ({required Object target}) => 'Ingen datafiler samsvarte med "${target}".',
			'commands.reloadFailed' => ({required Object error}) => 'Kunne ikke laste inn på nytt: ${error}',
			'commands.reloadingAll' => 'Laster inn alle datafiler på nytt…',
			'commands.reloadingTarget' => ({required Object target}) => 'Laster inn ${target}-datafiler på nytt…',
			'commands.updatingAllDataFiles' => 'Sjekker etter oppdateringer for alle datafiler…',
			'commands.updatingDataFiles' => ({required Object names}) => 'Sjekker etter oppdateringer for ${names}…',
			'commands.updateDataFilesFailed' => ({required Object error}) => 'Oppdatering mislyktes: ${error}',
			'commands.appUpdatesNotChecked' => 'Denne builden sjekker ikke etter oppdateringer',
			'commands.appUpToDate' => 'Appen er oppdatert',
			'commands.appUpdateCheckFailed' => 'Kunne ikke sjekke etter appoppdateringer',
			'commands.appUpdateNotOpened' => 'En oppdatering er tilgjengelig, men butikksiden ble ikke åpnet',
			'commands.noCatalogExtensions' => 'Ingen utvidelser installert fra katalogen',
			'commands.extensionCheckFailed' => 'Kunne ikke nå utvidelseskatalogen',
			'commands.extensionCheckUnderWay' => 'Sjekker allerede utvidelseskatalogen — prøv igjen om litt',
			'commands.extensionsUpToDate' => 'Utvidelsene er oppdatert',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'En installert utvidelse er erstattet — se varselet for den', other: '${count} installerte utvidelser er erstattet — se varslene for dem', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} utvidelsesoppdatering funnet', other: '${count} utvidelsesoppdateringer funnet', ), 
			'commands.unknownExperiment' => ({required Object token}) => 'Ukjent eksperiment "${token}"',
			'commands.experimentEnabled' => ({required Object name}) => '${name} aktivert',
			'commands.experimentDisabled' => ({required Object name}) => '${name} deaktivert',
			'commands.sentryTestSent' => 'Testfeilrapport sendt til Sentry',
			'commands.idleMetricsEnabled' => 'Tomgangsmålinger aktivert i statuslinjen',
			'commands.idleMetricsDisabled' => 'Tomgangsmålinger deaktivert',
			'commands.sentryTestLocalOnly' => 'Sentry er deaktivert i denne builden — testfeilen ble bare logget lokalt',
			'commands.noOperationOpen' => 'Den kommandoen krever en åpen operasjon',
			'commands.notInChasing' => 'Jakt logger utenfor enhver operasjon, så den kommandoen har ingenting å endre',
			'commands.operatorNotInChasing' => 'Jakt logger utenfor enhver operasjon: angi operatøren i Jaktstasjon',
			'commands.unknownSegmentKind' => ({required Object kind}) => 'Vet ikke hvordan en \'${kind}\' skal markeres',
			'commands.goUnavailable' => ({required Object place}) => '${place} er ikke slått på i denne appen',
			'commands.goUnknown' => ({required Object to}) => 'Vet ikke hvordan man går til \'${to}\'',
			'commands.goBlocked' => 'Lukk den åpne dialogen først',
			'commands.operationAlreadyStarted' => 'Denne operasjonen har allerede en startmarkør',
			'commands.couldNotOpenLocation' => 'Pausen ble lagt til, men plasseringsskjermen kunne ikke åpnes',
			'commands.noTestOperations' => 'Ingen testoperasjoner å fjerne',
			'commands.purgeTestsUnavailable' => 'PURGETESTS må vise en bekreftelsesdialog, som ikke er tilgjengelig her',
			'commands.syncAllUnavailable' => 'SYNCALL må vise en bekreftelsesdialog, som ikke er tilgjengelig her',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Fjernet ${count} testoperasjon', other: 'Fjernet ${count} testoperasjoner', ), 
			'commands.purgeTestsSomeFailed' => ({required Object purged, required Object total}) => 'Fjernet ${purged} av ${total} testoperasjoner — resten mislyktes; prøv PURGETESTS igjen',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Fjernet ${count} testkontakt uten operasjon', other: 'Fjernet ${count} testkontakter uten operasjon', ), 
			'commands.purgeTestsContactsFailed' => 'Fjernet testoperasjonene, men testkontaktene uten operasjon mislyktes; prøv PURGETESTS igjen',
			'commands.purgeTestsNothingToDo' => 'Ingenting ble fjernet',
			'commands.receivedPurgesSomeFailed' => ({required Object removed, required Object total}) => 'Fjernet ${removed} av ${total} testoperasjoner — resten mislyktes; prøv Gå gjennom igjen',
			'commands.receivedPurgesFailed' => 'Kunne ikke fjerne disse testoperasjonene — prøv Gå gjennom igjen',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} testoperasjon ble fjernet på en annen enhet', other: '${count} testoperasjoner ble fjernet på en annen enhet', ), 
			'commands.receivedPurgesReview' => 'Gå gjennom',
			'commands.settingOn' => 'På',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'Av',
			'commands.settingEmpty' => '(tom)',
			'commands.settingSecretSet' => '(angitt)',
			'commands.settingSecretUnset' => '(ikke angitt)',
			'commands.settingSelectedCount' => ({required Object count}) => '${count} valgt',
			'commands.settingExpectsOnOff' => 'on eller off',
			'commands.settingExpectsOneOf' => ({required Object choices}) => 'en av: ${choices}',
			'commands.settingExpectsNumber' => 'et tall',
			'commands.settingVanished' => ({required Object label}) => '“${label}” er ikke lenger tilgjengelig',
			'commands.noCwKeyer' => 'Ingen tilkoblet radio kan nøkle CW',
			'commands.noKeyer' => 'Ingen tilkoblet radio kan nøkle CW eller spille av taleminner',
			'commands.keyerNeedsOperation' => 'Åpne en operasjon for å bruke CW-keyeren',
			'commands.esmExperimentOff' => 'Enter sender meldinger er av — slå det på med EXP ESM',
			'commands.cwSending' => ({required Object text}) => 'Sender CW: ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'CW-melding F${n}: ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'CW-melding F${n} ble ikke sendt: utvidelsene er ikke klare',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => 'Talemelding M${n}: ${error}',
			'commands.voiceMessageNotRendered' => 'utvidelsene er ikke klare',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => 'Ingenting sendt: Radio ${radio} kan ikke nøkle det',
			'commands.opStyleUnknown' => ({required Object opStyle}) => 'Ikke en kjørestil: ${opStyle}',
			'commands.opStyleTrackingOff' => 'Run/S&P-sporing er av — slå den på i Innstillinger › Logging',
			'commands.opStyleNeedsOperation' => 'Åpne en operasjon for å angi Run eller S&P',
			'commands.so2rNoRadioB' => 'Ingenting sendt: velg en Radio B i Stasjonsoppsett for å nøkle fra dette settet',
			'commands.swapExperimentOff' => 'SO2R er av — slå det på med EXP SO2R',
			'commands.swapNeedsOperation' => 'Åpne en operasjon for å bytte om radioene',
			'commands.swapNoRadioB' => 'Ingenting byttet: velg en Radio B i Stasjonsoppsett',
			'commands.swapEditing' => 'Ingenting byttet: gjør ferdig redigeringen av kontakten først',
			'commands.swapOnAir' => ({required Object radio}) => 'Ingenting byttet: Radio ${radio} er på lufta',
			'commands.swapKeyerBusy' => ({required Object radio}) => 'Ingenting byttet: Radio ${radio} har meldinger som sendes eller venter',
			'commands.swapLocked' => 'Ingenting byttet: denne operasjonen kan ikke ta imot endringer akkurat nå',
			'commands.swapDone' => 'Radio A og B byttet om',
			'commands.swapNotConnected' => ({required Object radio}) => 'Byttet om, men Radio ${radio} er ikke tilkoblet og flyttet seg ikke',
			'commands.swapNoneConnected' => 'Byttet om, men ingen av radioene er tilkoblet, så ingen av dem flyttet seg',
			'commands.swapSplitDone' => 'A og B byttet om',
			'commands.swapSplitOnAir' => 'Ingenting byttet: radioen er på lufta',
			'commands.swapNothing' => 'Ingenting å bytte: split er av',
			'commands.settingNotStored' => ({required Object label}) => '“${label}” godtok ikke den verdien',
			'commandDialog.hint' => 'Søk etter kallesignaler eller skriv en kommando',
			'commandDialog.noResults' => ({required Object text}) => 'Ingen treff på “${text}”',
			'commandDialog.sectionCommands' => 'Kommandoer',
			'commandDialog.sectionGoTo' => 'Gå til',
			'commandDialog.sectionOperations' => 'Operasjoner',
			'commandDialog.goHome' => 'Hjem',
			'commandDialog.goSettings' => 'Innstillinger',
			'commandDialog.goNewOperation' => 'Ny operasjon',
			'commandDialog.sectionSuggestions' => 'Prøv',
			'commandDialog.lookingUp' => 'Slår opp kallesignal…',
			'commandDialog.blockedByPane' => 'Kan ikke bruke kommandoer mens et panel eller en dialog er åpen',
			'sets.newFolder' => 'Ny mappe',
			'sets.deleteFolder' => 'Slett mappe',
			'sets.deleteFolderConfirm' => ({required Object name}) => 'Slette mappen ${name}? Innholdet flyttes opp ett nivå.',
			'sets.rename' => 'Gi nytt navn',
			'sets.duplicate' => 'Dupliser',
			'sets.duplicateName' => ({required Object name}) => '${name} kopi',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => 'Kunne ikke duplisere ${name}: ${error}',
			'sets.moveTo' => 'Flytt til…',
			'sets.moveTitle' => ({required Object name}) => 'Flytt ${name} til',
			'sets.topLevel' => 'Øverste nivå',
			'sets.export' => 'Eksporter…',
			'sets.import' => 'Importer…',
			'sets.delete' => 'Slett…',
			'sets.deleteSet' => 'Slett sett',
			'sets.deleteConfirm' => ({required Object name}) => 'Slette ${name}? Dette kan ikke angres.',
			'sets.deleteFailed' => ({required Object name, required Object error}) => 'Kunne ikke slette ${name}: ${error}',
			'sets.inUse' => 'I bruk',
			'sets.actions' => ({required Object name}) => 'Handlinger for ${name}',
			'sets.empty' => 'Tom mappe',
			'sets.exported' => ({required Object location}) => 'Lagret i ${location}',
			'sets.exportedNamed' => ({required Object names}) => 'Lagret ${names}',
			'sets.exportFailed' => ({required Object error}) => 'Kunne ikke eksportere: ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'Kunne ikke åpne filen: ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => 'Kunne ikke importere ${filename}: ${error}',
			'sets.imported' => ({required Object name}) => '${name} importert',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} er ikke et sett denne appen kan lese: ${problem}',
			'sets.problemUnreadable' => 'den er ikke en settfil',
			'sets.problemWrongKind' => 'den inneholder en annen type sett',
			'sets.problemNewerVersion' => 'den ble skrevet av en nyere versjon av appen',
			'sets.problemMalformed' => 'deler av den er skadet',
			'sets.extensionsFolder' => 'Utvidelser',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name} kommer fra utvidelsen ${extension}.\nFor å gjøre endringer dupliserer du det i ${manage} og bruker kopien.',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${name} importert, med ${n} problem', other: '${name} importert, med ${n} problemer', ), 
			'sets.problems' => 'Problemer…',
			'sets.problemsTitle' => ({required Object name}) => 'Problemer i ${name}',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${n} problem', other: '${n} problemer', ), 
			'themes.label' => 'Fargetema',
			'themes.title' => 'Temaer',
			'themes.manage' => 'Administrer temaer…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'Mitt tema',
			'themes.fileLabel' => 'Ham2K-tema',
			'themes.fileStem' => 'Tema',
			'themes.missing' => 'Dette temaet finnes ikke på denne enheten',
			'themes.modeFixed.light' => 'Dette temaet er alltid i lys modus',
			'themes.modeFixed.dark' => 'Dette temaet er alltid i mørk modus',
			'themes.replaceTitle' => 'Erstatt tema',
			'themes.replaceText' => ({required Object name}) => 'Du har allerede ${name}. Erstatte det med denne filen, eller beholde begge?',
			'themes.replace' => 'Erstatt',
			'themes.keepBoth' => 'Behold begge',
			'themes.allLayouts' => 'Fargetema for alle oppsett',
			'themes.overrideOption' => 'Overstyr…',
			'themes.overrideEdit' => 'Rediger overstyring…',
			'themes.overrideTitle' => ({required Object name}) => 'Temaoverstyring for ${name}',
			'themes.overrideColors' => 'Farger',
			'themes.overrideColorsHelp' => 'Angi farger og juster dem slik en temafil gjør, oppå temaet og modusen som er valgt ovenfor.',
			'themes.overrideUnreadable' => 'Denne teksten kan ikke leses som en overstyring.',
			'keyboardShortcuts.title' => 'Tastatursnarveier',
			'keyboardShortcuts.description' => 'Tilpass tastetilordninger',
			'keyboardShortcuts.search' => 'Søk i kommandoer og taster',
			'keyboardShortcuts.sets.label' => 'Snarveissett',
			'keyboardShortcuts.sets.title' => 'Sett med tastatursnarveier',
			'keyboardShortcuts.sets.manage' => 'Administrer snarveissett…',
			'keyboardShortcuts.sets.appDefaults' => 'Appens standarder',
			'keyboardShortcuts.sets.carriedName' => 'Mine snarveier',
			'keyboardShortcuts.sets.appDefaultsLocked' => 'Appens standarder er appens egne taster. For å endre dem dupliserer du Appens standarder i Administrer snarveissett… og bruker kopien.',
			'keyboardShortcuts.sets.fileLabel' => 'Ham2K-tastatursnarveier',
			'keyboardShortcuts.sets.fileStem' => 'Tastatursnarveier',
			'keyboardShortcuts.resetAll' => 'Nullstill alle',
			'keyboardShortcuts.resetAllTitle' => 'Nullstille alle snarveier?',
			'keyboardShortcuts.resetAllBody' => 'Alle kommandoer går tilbake til standardtastene sine, og tastene som er knyttet til skrevne kommandoer, fjernes.',
			'keyboardShortcuts.resetAllKeepsMidi' => 'Kommandoene beholder MIDI-kontrollene som er knyttet til dem.',
			'keyboardShortcuts.reset' => 'Nullstill',
			'keyboardShortcuts.noKey' => 'Ingen tast',
			'keyboardShortcuts.changed' => 'Endret',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} er også knyttet til ${commands}',
			'keyboardShortcuts.groupApp' => 'App',
			'keyboardShortcuts.groupKeying' => 'Nøkling',
			'keyboardShortcuts.groupStation' => 'Stasjon',
			'keyboardShortcuts.groupLogging' => 'Logging',
			'keyboardShortcuts.groupCommands' => 'Kommandoer',
			'keyboardShortcuts.groupFixed' => 'Faste taster',
			'keyboardShortcuts.contextApp' => 'Overalt',
			'keyboardShortcuts.contextLogView' => 'Visningene Operasjon, Jakt og Logger',
			'keyboardShortcuts.contextOperation' => 'Operasjonsvisningen, ved nøkling av en CAT-radio',
			'keyboardShortcuts.contextLogging' => 'I loggingspanelet',
			'keyboardShortcuts.contextStation' => 'Visningene Operasjon og Jakt',
			'keyboardShortcuts.addCommand' => 'Legg til en kommando…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => 'Ukjent kommando: ${command}',
			'keyboardShortcuts.command.commandDialog' => 'Åpne kommandodialogen',
			'keyboardShortcuts.command.toggleTheme' => 'Bytt mellom lyst og mørkt',
			'keyboardShortcuts.command.toggleLanguage' => 'Bytt mellom engelsk og spansk',
			'keyboardShortcuts.command.fontScaleUp' => 'Større tekst',
			'keyboardShortcuts.command.fontScaleDown' => 'Mindre tekst',
			'keyboardShortcuts.command.fontScaleReset' => 'Normal tekststørrelse',
			'keyboardShortcuts.command.densityLooser' => 'Luftigere oppsett',
			'keyboardShortcuts.command.densityDenser' => 'Tettere oppsett',
			'keyboardShortcuts.command.densityAuto' => 'Automatisk tetthet i oppsettet',
			'keyboardShortcuts.command.find' => 'Finn i loggen',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => 'Send melding ${n}',
			'keyboardShortcuts.command.keyboardMode' => 'Tastaturmodus på eller av',
			'keyboardShortcuts.command.stopKeying' => 'Stopp sending',
			'keyboardShortcuts.command.toggleStyle' => 'Bytt mellom Run og S&P',
			'keyboardShortcuts.command.ptt' => 'PTT (push to talk)',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R: lytt til begge radioene, eller bare den som har fokus',
			'keyboardShortcuts.command.wipe' => 'Tøm kontakten som logges',
			'keyboardShortcuts.command.nextSuggestion' => 'Neste foreslåtte kallesignal',
			'keyboardShortcuts.command.previousSuggestion' => 'Forrige foreslåtte kallesignal',
			'keyboardShortcuts.command.vfoFineUp' => 'VFO opp ett fint trinn',
			'keyboardShortcuts.command.vfoFineDown' => 'VFO ned ett fint trinn',
			'keyboardShortcuts.command.vfoCoarseUp' => 'VFO opp ett grovt trinn',
			'keyboardShortcuts.command.vfoCoarseDown' => 'VFO ned ett grovt trinn',
			'keyboardShortcuts.command.spotsNext' => 'Neste spot oppover båndet',
			'keyboardShortcuts.command.spotsPrevious' => 'Neste spot nedover båndet',
			'keyboardShortcuts.command.spotsNextMult' => 'Neste nye multiplikator oppover båndet',
			'keyboardShortcuts.command.spotsPreviousMult' => 'Neste nye multiplikator nedover båndet',
			'keyboardShortcuts.fixed.callsign' => 'Skriving av kallesignaler',
			'keyboardShortcuts.fixed.escape' => 'Stopp sending, gå ett steg tilbake, eller lukk',
			'keyboardShortcuts.fixed.enter' => 'Logg kontakten',
			'keyboardShortcuts.fixed.space' => 'Neste felt',
			'keyboardShortcuts.fixed.tab' => 'Neste eller forrige felt',
			'keyboardShortcuts.fixed.arrows' => 'Flytt mellom felt, kontroller og loggen',
			'keyboardShortcuts.fixed.walk' => 'Bla sidevis gjennom loggen, eller gå til endene av den',
			'keyboardShortcuts.fixed.undo' => 'Angre en tømming eller en sletting',
			'keyboardShortcuts.editor.addShortcut' => 'Legg til snarvei',
			'keyboardShortcuts.editor.listening' => 'Trykk tastene for snarveien…',
			'keyboardShortcuts.editor.listeningHint' => 'Esc stopper lyttingen',
			'keyboardShortcuts.editor.addMidi' => 'Legg til MIDI-kontroll',
			'keyboardShortcuts.editor.listeningMidi' => 'Trykk på en knapp på MIDI-kontrolleren din…',
			'keyboardShortcuts.editor.midiNoController' => 'Ingen MIDI-kontroller er tilkoblet. Legg til en i Stasjonsoppsett.',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'Den kontrollen er tilordnet i de egne innstillingene til ${controller}, som går foran en snarvei.',
			'keyboardShortcuts.editor.midiAlready' => 'Den kontrollen er allerede her.',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => 'Den utløste ${command}; lagrer du, flyttes den hit.',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => 'Legg til',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} tilhører loggingsfeltene eller en dialog, og kan ikke endres.',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => '${keys} er slik kallesignaler skrives. Hold inne Cmd, Ctrl eller Alt sammen med den.',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => 'Systemet kan ta ${keys} før appen ser den.',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys} skrives også i kallesignalfeltet, for tidskommandoene og båndtaggene. Er den knyttet til en snarvei, vinner snarveien der.',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} er allerede en av tastene for denne kommandoen.',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => 'Ta ${keys} fra “${command}”',
			'keyboardShortcuts.editor.resetDefault' => 'Nullstill til standard',
			'keyboardShortcuts.editor.remove' => 'Fjern',
			'keyboardShortcuts.editor.commandLabel' => 'Kommando',
			'keyboardShortcuts.editor.commandHint' => 'Oppgi en gyldig kommando, eller flere kommandoer atskilt med ";"',
			'keyboardShortcuts.editor.removeCommand' => 'Fjern kommando',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => 'Ingen kommando lyder “${text}”',
			'keyboardShortcuts.editor.noShortcuts' => 'Ingen tast ennå',
			'keyboardShortcuts.file.importTitle' => 'Importer snarveier',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => 'Skrevet på ${platform}.',
			'keyboardShortcuts.file.writtenOnUnknown' => 'Filen sier ikke hvilket tastatur den ble skrevet på.',
			'keyboardShortcuts.file.translate' => 'Hva skal hver av disse tastene være på dette tastaturet?',
			'keyboardShortcuts.file.leaveOut' => 'Utelat disse snarveiene',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'Ukjent i denne versjonen, så utelatt: ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'Ikke snarveier, så utelatt: ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'Taster appen beholder for seg selv, så utelatt: ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'Knyttet til mer enn én kommando etter importen: ${keys}',
			'keyboardShortcuts.file.importAction' => 'Importer',
			'keyboardShortcuts.modifier.cmd' => '⌘ Command',
			'keyboardShortcuts.modifier.ctrl' => 'Ctrl',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => 'Denne builden er utløpt',
			'expiredBuild.body' => 'Vennligst gå til ham2k.com og hent en nyere versjon.',
			'expiredBuild.visit' => 'Gå til ham2k.com',
			'expiredBuild.dismiss' => 'Fortsett likevel',
			'staleness.codePushFloorTitle' => 'En viktig oppdatering venter',
			'staleness.codePushFloorBody' => 'Denne versjonen har en rettelse du ikke har ennå.',
			'staleness.restartToApply' => 'Start appen på nytt for å ta den i bruk.',
			'staleness.quitAndReopen' => 'Avslutt appen og åpne den igjen for å ta den i bruk.',
			'staleness.reopenToApply' => 'Lukk appen og åpne den igjen for å ta den i bruk.',
			'staleness.ignoreForNow' => 'Ignorer inntil videre',
			'spotting.noQsoYet' => 'Ingen logget QSO å spotte ennå.',
			'spotting.setFrequencyFirst' => 'Angi en frekvens først.',
			'spotting.nothingToSpot' => 'Ingenting å spotte — ingen utvidelse tilbyr spotting her.',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => 'Ingen spot-kilde passer med "${source}" — installert: ${sources}.',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '"${source}" spotter ikke her — tilgjengelig: ${sources}.',
			'spotting.selfSpotTo' => ({required Object sources}) => 'Spotte deg selv på ${sources}?',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => 'Spotte deg selv på ${sources} med "${comment}"?',
			'spotting.selfSpottingTo' => ({required Object sources}) => 'Spotter deg selv på ${sources}…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => 'Spotter deg selv på ${sources}: ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => 'Spotte den sist loggede QSOen på ${sources}?',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => 'Spotte den sist loggede QSOen på ${sources} med "${comment}"?',
			'spotting.spottingLastTo' => ({required Object sources}) => 'Spotter siste QSO på ${sources}…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => 'Spotter siste QSO på ${sources}: ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => 'Spotte ${call} på ${sources}?',
			'spotting.spotCallToWithComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotte ${call} på ${sources} med "${comment}"?',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => 'Spotter ${call} på ${sources}…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotter ${call} på ${sources}: ${comment}',
			'spotting.incompleteCall' => 'Kan ikke spotte et ufullstendig kallesignal — fullfør kallesignalet først.',
			'spotting.notACall' => ({required Object call}) => 'Kan ikke spotte ${call} — det er ikke et kallesignal.',
			'spotting.needsLiveTime' => 'Spots lages bare i sanntid.',
			'spotting.spotFailed' => ({required Object source, required Object message}) => '${source} mislyktes: ${message}',
			'spotting.unknownError' => 'ukjent feil',
			'spotting.notSent' => 'Spot ikke sendt.',
			'spotting.allSkipped' => 'Spot ikke sendt: alle spot-kildene hoppet over den.',
			'spotting.notRefreshedOffline' => 'Ingen tilkobling — spots ble ikke oppdatert',
			'spotting.noDestination' => 'Spot ikke sendt: ingen destinasjon tar imot den — se Destinasjoner i innstillingene for Spotting.',
			'spotting.noAutoDestination' => 'Ingen destinasjon tar imot automatiske omspottinger — se Destinasjoner i innstillingene for Spotting.',
			'dataFiles.downloading' => 'Laster ned…',
			'dataFiles.upToDate' => 'Allerede oppdatert',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => 'Kunne ikke laste ned ${name}',
			'dataFiles.downloadFailedWebHint' => 'Dette kan være et nettverksproblem, eller verten for denne lenken støtter kanskje ikke direkte nedlasting fra en nettleser. Prøv skrivebords- eller mobilappen, eller et annet lagringssted.',
			'dataFiles.downloadTimedOut' => 'Serveren brukte for lang tid på å svare. Prøv igjen senere.',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host} svarte med en feil (HTTP ${status}). Prøv igjen senere.',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host} kunne ikke levere denne filen (HTTP ${status}). Sjekk at adressen fortsatt er riktig.',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host} er ikke en adresse denne utvidelsen har lov til å laste ned fra.',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host} svarte med noe annet enn filen — ofte innloggingssiden til et Wi-Fi-nettverk. Prøv igjen når du er på nett.',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'N1MM har ingen Call History-fil for ${stem}.',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => 'Nedlastingen av N1MMs Call History-fil for ${stem} virket ikke. Prøv igjen senere.',
			'dataFiles.processingFailedTitle' => ({required Object name}) => 'Kunne ikke behandle ${name}',
			'dataFiles.importTooSmall' => ({required Object imported, required Object existing}) => 'Nedlastingen hadde bare ${imported} av de ${existing} postene på denne enheten, så de som manglet, ble beholdt. Oppdater den i Innstillinger › Offlinedata for å godta den likevel.',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} post importert for ${label}.', other: '${count} poster importert for ${label}.', ), 
			'dataFiles.importedData' => ({required Object label}) => 'Data importert for ${label}.',
			'dataFiles.cleanedUpTitle' => 'Ryddet opp i utvidelsesdata',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Fjernet data for ${count} datafil fra utvidelser som ikke lenger er installert.', other: 'Fjernet data for ${count} datafiler fra utvidelser som ikke lenger er installert.', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} poster',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} post', other: '${count} poster', ), 
			'dataFiles.definitionUnavailable' => 'Kilden til filen leverte ingen definisjon — utvidelsen kan være midt i en omstart eller feil konfigurert. Prøv igjen om et øyeblikk.',
			'updates.updateAvailable' => 'Oppdatering tilgjengelig',
			'updates.newVersionAvailable' => ({required Object version}) => 'En ny versjon (${version}) er tilgjengelig.',
			'updates.getIt' => 'Hent den',
			'updates.ok' => 'OK',
			'updates.updateReady' => 'Oppdatering klar',
			'updates.restartToApply' => 'En oppdatering er lastet ned. Start på nytt for å ta den i bruk.',
			'updates.appliesNextLaunch' => 'En oppdatering er lastet ned. Den tas i bruk neste gang du åpner appen.',
			'updates.restartNow' => 'Start på nytt nå',
			'updates.reloadToUpdate' => 'En nyere versjon av denne siden er tilgjengelig. Last inn på nytt for å få den.',
			'updates.reloadNow' => 'Last inn på nytt nå',
			'updates.checkForUpdates' => 'Sjekk etter oppdateringer',
			'updates.checkingForUpdates' => 'Sjekker etter oppdateringer…',
			'updates.upToDate' => 'Oppdatert',
			'updates.checkFailed' => 'Kunne ikke sjekke etter oppdateringer',
			'updates.automaticChecks' => 'Sjekk automatisk',
			'updates.automaticChecksDescription' => 'Sjekker etter nye versjoner i bakgrunnen, fra neste gang du starter appen',
			'extensionService.runtimeNotReady' => 'Kjøremiljøet for utvidelser er ikke klart.',
			'extensionService.testFailed' => ({required Object error}) => 'Testen mislyktes: ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => 'Tilkoblet som ${identity}',
			'extensionService.invalidFieldConfiguration' => 'Ugyldig feltkonfigurasjon',
			'extensionService.invalidValue' => 'Ugyldig verdi',
			'extensionService.validationError' => ({required Object error}) => 'Valideringsfeil: ${error}',
			'extensionService.actionFailed' => ({required Object error}) => 'Handlingen mislyktes: ${error}',
			'extensionService.commandFailed' => 'Kunne ikke kjøre kommandoen',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name} kan ikke endre innstillinger: den ba ikke om det ved installasjonen',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name} kan ikke styre radioen: den ba ikke om det ved installasjonen',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name} kan ikke kjøre det: det er en av appens egne utviklerkommandoer',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name} satte ${setting} til ${value}',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name} byttet til oppsettet ${layout}',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name} la til oppsettet ${layout}',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name} endret oppsettet ${layout}',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name} fjernet oppsettet ${layout}',
			'extensionService.changedTheme' => ({required Object name}) => '${name} endret fargene',
			'extensionService.restoredTheme' => ({required Object name}) => '${name} satte tilbake fargene dine',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name} kunne ikke endre en innstilling',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name} kunne ikke endre oppsettene',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name} kunne ikke endre fargene',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => 'Rapporter kan ikke sendes akkurat nå',
			'extensionService.stashUnavailable' => 'Ham2K File Stash kan ikke nås akkurat nå',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => '${names} svarte ikke på aktivitetssøket, så noen resultater kan mangle.',
			'extensionService.activitySearchSomeSourcesFailed' => 'Noen aktivitetsutvidelser svarte ikke på søket, så noen resultater kan mangle.',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name} brukte for mye tid i tidtakerne sine. De er stoppet til utvidelsene starter på nytt.',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => 'Tidtakerne til ${name} feilet gang på gang. De er stoppet til utvidelsene starter på nytt.',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => '${name} ble sittende fast i en tidtaker. Tidtakerne dens er stoppet til utvidelsene starter på nytt.',
			'gpsFollower.noPermissionTitle' => 'Live GPS-plassering er satt på pause',
			'gpsFollower.noPermission' => 'Plasseringen til denne enheten kan ikke bestemmes. Tillat tilgang til plassering for å holde operasjonens plassering live.',
			'operationLocationScreen.title' => 'Plassering',
			'operationLocationScreen.selectedLocation' => 'Valgt plassering',
			'operationLocationScreen.gridSquare' => 'Finn din maidenhead-rute',
			'operationLocationScreen.gridInvalid' => 'Må ha 4, 6, 8 eller 10 tegn, som FN31pr',
			'operationLocationScreen.suggestedLocations' => 'Foreslåtte plasseringer',
			'operationLocationScreen.deviceGps' => 'Enhetens GPS',
			'operationLocationScreen.peerGps' => ({required Object device}) => 'GPS fra ${device}',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => 'GPS fra ${receiver}',
			'operationLocationScreen.liveGps' => 'Live GPS-plassering',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => '${grid} nå — oppdateres hvert 5. minutt',
			'operationLocationScreen.locating' => 'Lokaliserer…',
			'operationLocationScreen.gpsUnavailable' => 'Plassering utilgjengelig',
			'operationLocationScreen.permissionDenied' => 'Plasseringstillatelse avslått',
			'operationLocationScreen.permissionBlocked' => 'Plasseringstillatelse blokkert',
			'operationLocationScreen.moreDetails' => 'Flere detaljer',
			'operationLocationScreen.stateOrProvince' => 'Delstat eller provins (valgfritt)',
			'operationLocationScreen.controlsUnavailableTitle' => 'Aktivitetskontroller utilgjengelige',
			'operationLocationScreen.controlsUnavailableReason' => 'Disse referansene kan fortsatt brukes; aktivitetene deres kunne bare ikke nås.',
			'operationLocationScreen.controlsUnavailableRetry' => 'Prøv igjen',
			'operationLocationScreen.county' => 'Fylke (valgfritt)',
			'versionLabel.version' => ({required Object version}) => 'Versjon ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'Oppdatering ${patch}',
			'versionLabel.build' => ({required Object build}) => 'build ${build}',
			'notices.emptyHistory' => 'Ingen varsler ennå',
			'notices.webStorageInMemory' => 'Denne nettleseren kunne ikke tilby varig lagring — loggen finnes bare i minnet og GÅR TAPT når denne fanen lukkes. Bruk en oppdatert Chrome, Firefox, Safari eller Edge.',
			'notices.webStorageUnreliable' => 'Denne nettleseren bruker reservelagring som ikke er trygg med flere faner — hold bare én fane åpen, og la synkroniseringen være på.',
			'notices.logFromNewerBuildTitle' => 'Denne loggen krever en nyere versjon',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'Loggen din ble skrevet av en nyere versjon av denne appen (lagringsversjon ${storage}; denne forstår ${understood}), så den kan ikke åpnes, og nye kontakter blir ikke lagret. Installer den nyere versjonen igjen — eller, hvis du mente å kjøre denne builden, pek den mot en annen datamappe. Loggen ligger i ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'Loggen din ble skrevet av en nyere versjon av denne appen (lagringsversjon ${storage}; denne forstår ${understood}), så den kan ikke åpnes, og nye kontakter blir ikke lagret. Åpne loggen med den nyere versjonen i stedet.',
			'notices.uncleanQuit' => 'Denne appen ble lukket før den var ferdig med å lagre forrige gang, så de siste endringene dine kan mangle.',
			'notices.unfinishedImportTitle' => 'En import ble ikke fullført',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => 'Denne appen ble lukket før den var ferdig med å importere ${filename}, så noen av de ${total} kontaktene i filen kan mangle. Importer filen på nytt for å legge til resten: kontaktene som allerede er i loggen, blir gjenkjent og ikke lagt til to ganger.',
			'notices.quitDuringImportTitle' => 'En import pågår fortsatt',
			'notices.quitDuringImport' => ({required Object filename, required Object written, required Object total}) => '${filename} importeres fortsatt (${written} av ${total} kontakter). Hvis du avslutter nå, stopper importen der.',
			'notices.quitDuringImportKeep' => 'Fortsett importen',
			'notices.quitDuringImportQuit' => 'Avslutt likevel',
			'notices.preferencesRestoredTitle' => 'Innstillinger gjenopprettet fra en sikkerhetskopi',
			'notices.preferencesRestored' => 'Innstillingsfilen kunne ikke leses, så appen gjenopprettet den siste gode kopien av den. Det du endret i forrige økt, må kanskje angis på nytt. Den uleselige filen er beholdt ved siden av, med navnet shared_preferences.corrupt-….json.',
			'notices.preferencesResetTitle' => 'Innstillinger nullstilt',
			'notices.preferencesReset' => 'Innstillingsfilen kunne ikke leses, og det fantes ingen sikkerhetskopi å falle tilbake på, så appen startet med standardinnstillingene. Den uleselige filen er beholdt i appens datamappe, med navnet shared_preferences.corrupt-….json.',
			'notices.autoConnectHeldTitle' => ({required Object name}) => '${name} ble ikke koblet til automatisk',
			'notices.autoConnectHeld' => ({required Object name}) => 'Denne appen sluttet å svare forrige gang den begynte å koble til ${name}, så den lot den være denne gangen i stedet for å risikere at det skjer igjen. Sjekk at radioen er slått på og at kabelen er koblet til, og trykk deretter på Koble til for den i Innstillinger.',
			'notices.keychainMoveTitle' => 'Noen passord kunne ikke flyttes',
			'notices.keychainMove' => 'Ham2K Power Logger oppbevarer nå passordene og innloggingene sine i nøkkelringen under sitt eget navn, men noen av dine kunne ikke flyttes dit ennå. Inntil du velger, fortsetter appen å bruke dem der de er. Velg Prøv igjen for å forsøke på nytt — macOS kan be om passordet til påloggingsnøkkelringen din — eller fortsett uten dem og oppgi dem på nytt der det trengs.',
			'notices.keychainMoveRetry' => 'Prøv igjen',
			'notices.keychainMoveContinue' => 'Fortsett uten dem',
			'notices.syncAccountReplacedTitle' => 'Denne Mac-en synkroniserer med en ny konto',
			'notices.so2rSplit' => ({required Object radio}) => 'Radio ${radio} kjører split under SO2R.',
			'notices.so2rSplitEnd' => 'Avslutt split',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'Appen kunne ikke ta med synkroniseringsidentiteten til denne Mac-en da den flyttet passordene sine i nøkkelringen, så synkroniseringsserveren ga den en ny konto (#${account}), og loggen din synkroniseres dit nå. Hvis du heller vil synkronisere med den forrige kontoen din (#${previous}), kobler du denne Mac-en til den igjen i synkroniseringsinnstillingene.',
			'syncAccount.anonymous' => ({required Object id}) => 'Anonym konto (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email} (venter på bekreftelse)',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email} (venter på bekreftelse - #${id})',
			'deepLink.needsAnOperation' => 'Start en operasjon først, og send deretter den kontakten på nytt',
			'deepLink.waitingInOperation' => 'Den kontakten venter i operasjonen bak denne skjermen',
			'deepLink.waitingInChasing' => 'Den kontakten venter i Jakt, bak denne skjermen',
			'deepLink.unknownActivities' => ({required Object refs}) => 'Denne enheten har ingen aktivitet for ${refs}, så de referansene ble utelatt',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'Kunne ikke nå aktivitetene dine, så ${refs} ble utelatt — prøv den lenken på nytt',
			'deepLink.askTitle' => ({required Object sender}) => 'Lenke fra ${sender}',
			'deepLink.askTitleUnknown' => 'Lenke fra en annen app',
			'deepLink.askTune' => ({required Object where}) => 'Stille inn radioen på ${where}?',
			'deepLink.askQso' => ({required Object calls}) => 'Fylle inn en kontakt med ${calls}?',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => 'Fylle inn en kontakt med ${calls} og stille inn radioen på ${where}?',
			'deepLink.askOperation' => ({required Object refs}) => 'Åpne operasjonen for ${refs}, og starte en om nødvendig?',
			'deepLink.askJoin' => 'Be om å bli med i den delte operasjonen denne lenken gjelder?',
			'deepLink.askRemember' => ({required Object sender}) => 'Ikke spør igjen for lenker fra ${sender}',
			'deepLink.askRememberUnknown' => 'Ikke spør igjen for lenker fra andre apper',
			'deepLink.allow' => 'Tillat',
			'deepLink.deny' => 'Avslå',
			'confirmDevice.title' => 'Bekreft en enhet',
			'confirmDevice.codePrompt' => 'Skriv inn koden som vises på enheten som vil kobles til denne kontoen.',
			'confirmDevice.code' => 'Kode',
			'confirmDevice.lookUp' => 'Slå opp',
			'confirmDevice.codeNotFound' => 'Ingen forespørsel samsvarer med den koden. Koder utløper etter 10 minutter — be den andre enheten om en ny.',
			'confirmDevice.linkExpired' => 'Den lenken er utløpt. Be den andre enheten om å vise en ny QR-kode.',
			'confirmDevice.areYouSure' => ({required Object device}) => 'Koble ${device} til denne kontoen?',
			'confirmDevice.unnamedDevice' => 'en enhet uten navn',
			'confirmDevice.grantWarning' => 'Den vil kunne lese og endre alle operasjoner og QSOer i denne kontoen.',
			'confirmDevice.needsSyncTitle' => 'Denne enheten synkroniserer ikke ennå',
			'confirmDevice.needsSyncText' => 'Slå på synkronisering med Ham2K Log Filer og koble denne enheten til en konto før den kan slippe inn en annen.',
			'confirmDevice.malformedRequest' => 'Synkroniseringsserveren sendte en forespørsel denne appen ikke kunne lese. Be den andre enheten om å prøve igjen.',
			'confirmDevice.linkIt' => 'Koble til enhet',
			'switchAccounts.noAccountDetails' => 'Ingen kontodetaljer ennå',
			'switchAccounts.currentAccount' => 'Gjeldende konto',
			'switchAccounts.otherAccounts' => 'Andre kontoer',
			'switchAccounts.linkToAnother' => 'Koble til en annen konto',
			'switchAccounts.linkWithSibling' => 'Koble til en annen Ham2K-app',
			'switchAccounts.linkWithPolo' => 'Koble til kontoen i den eldre versjonen',
			'switchAccounts.linkWithSiblingDescription' => 'Du har en annen Ham2K-app installert. Koble til kontoen som brukes der.',
			'switchAccounts.siblingPrompt' => ({required Object app}) => 'Godkjenn forespørselen i ${app}, og kom så tilbake hit.',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => 'Åpne ${app} igjen',
			'switchAccounts.siblingNoGrant' => 'Virket det ikke? Åpne den igjen, eller gå tilbake og koble til på en annen måte.',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => 'Kunne ikke åpne ${app}.',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'Lenken utløp, og en ny er klar — åpne ${app} igjen.',
			'switchAccounts.tryAgain' => 'Prøv igjen',
			'switchAccounts.linkWithQr' => 'Koble til med en QR-kode',
			'switchAccounts.linkWithQrDescription' => 'Skann den fra en enhet som allerede bruker kontoen',
			'switchAccounts.linkWithEmail' => 'Koble til med en e-postadresse',
			'switchAccounts.linkWithEmailDescription' => 'Bekreft med en kode eller en lenke på e-post',
			'switchAccounts.enterEmailPrompt' => 'Oppgi e-postadressen til kontoen du vil at denne enheten skal bruke.',
			'switchAccounts.emailAddress' => 'E-postadresse',
			'switchAccounts.linkAccount' => 'Koble til konto',
			'switchAccounts.copiedCode' => 'Kode kopiert til utklippstavlen',
			'switchAccounts.copyCode' => 'Kopier kode',
			'switchAccounts.codePrompt' => ({required Object email}) => 'Åpne Ham2K-appen på en enhet som allerede er koblet til ${email}, og oppgi denne koden for å godkjenne forespørselen:',
			'switchAccounts.waitingForConfirmation' => 'Venter på bekreftelse…',
			'switchAccounts.sendEmailInstead' => 'Send en bekreftelses-e-post i stedet',
			'switchAccounts.emailSent' => ({required Object email}) => 'En e-post er sendt til ${email}. Åpne den og bekreft forespørselen for å koble til denne enheten.',
			'switchAccounts.resendEmail' => 'Send e-posten på nytt',
			'switchAccounts.qrPrompt' => 'Skann denne QR-koden fra en enhet som allerede er koblet til kontoen du vil bruke — for eksempel med en Ham2K-app på telefonen din.',
			'switchAccounts.serverUnreachable' => 'Kunne ikke nå synkroniseringsserveren. Prøv igjen senere.',
			'switchAccounts.emailRequired' => 'Oppgi en e-postadresse for å koble til.',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => 'Ingen konto funnet for ${email}.',
			'switchAccounts.serverRejected' => ({required Object error}) => 'Synkroniseringsserveren avviste forespørselen: ${error}',
			'switchAccounts.noLinkCode' => 'Synkroniseringsserveren returnerte ingen tilkoblingskode. Prøv igjen senere.',
			'switchAccounts.noConfirmationCode' => 'Synkroniseringsserveren sendte ingen bekreftelseskode. Prøv igjen senere.',
			'switchAccounts.switchNotAccepted' => 'Den kontoen godtok ikke byttet. Prøv å koble til med en e-postadresse i stedet.',
			'switchAccounts.requestFailed' => 'Noe gikk galt i kommunikasjonen med synkroniseringsserveren. Prøv igjen senere.',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} QSO', other: '${count} QSOer', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} operasjon', other: '${count} operasjoner', ), 
			'qsonImport.title' => 'Importer QSON-operasjon',
			'qsonImport.description' => 'Opprett en ny operasjon fra en QSON-fil, slik utviklermodus eksporterer den her eller i PoLo.',
			'qsonImport.importing' => ({required Object filename}) => 'Importerer ${filename}…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => 'Kunne ikke importere ${filename}: ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'Kunne ikke åpne en fil for import: ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} er ikke UTF-8-tekst, så det er ikke en QSON-fil',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} er ikke en JSON-fil, så det er ikke en QSON-fil',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} inneholder ingen QSON-operasjon',
			'qsonImport.busy' => 'En import pågår allerede. Vent til den er ferdig før du starter en ny.',
			'adifImport.title' => 'Importer QSOer fra ADIF',
			'adifImport.reading' => ({required Object filename}) => 'Leser ${filename}…',
			'adifImport.comparing' => ({required Object filename}) => 'Sammenligner ${filename} med tidligere importer…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} post', other: '${formatted} poster', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${total} poster, ${unique} unik QSO', other: '${total} poster, ${unique} unike QSOer', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} finnes allerede i loggen din', other: '${formatted} finnes allerede i loggen din', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'Denne filen ble allerede importert ${date}',
			'adifImport.downloadCopy' => 'Last den ned',
			'adifImport.copyUnavailable' => ({required Object filename}) => 'Kopien av ${filename} kunne ikke lastes ned.',
			'adifImport.noCopyKept' => ({required Object filename}) => 'Ingen kopi av ${filename} er tatt vare på.',
			'adifImport.copySaved' => ({required Object location}) => 'Lagret i ${location}',
			'adifImport.copySavedNamed' => ({required Object names}) => 'Lagret ${names}',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} er slettet fra loggen din og importeres derfor ikke på nytt', other: '${formatted} er slettet fra loggen din og importeres derfor ikke på nytt', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} QSO sier ikke hvilket kallesignal den ble kjørt med', other: '${formatted} QSOer sier ikke hvilket kallesignal de ble kjørt med', ), 
			'adifImport.stationCallLabel' => 'Importer dem som',
			'adifImport.stationCallConfirm' => 'Fortsett',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} blir importert', other: '${formatted} blir importert', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} ny kontakt', other: '${formatted} nye kontakter', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} blir slått sammen med en eksisterende kontakt', other: '${formatted} blir slått sammen med eksisterende kontakter', ), 
			'adifImport.showChanges' => 'Vis endringer',
			'adifImport.hideChanges' => 'Skjul endringer',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}',
			'adifImport.emptyValue' => '(tom)',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} tomt felt fylt ut', other: '${formatted} tomme felt fylt ut', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'og ${count} kontakt til', other: 'og ${formatted} flere kontakter', ), 
			'adifImport.noReplacements' => 'Ingenting i loggen din blir erstattet',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} kan ikke importeres (mangler kallesignal)', other: '${formatted} kan ikke importeres (mangler kallesignal)', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} bør sees nærmere på', other: '${formatted} bør sees nærmere på', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Referanser og bekreftelser kunne ikke leses for ${count} kontakt', other: 'Referanser og bekreftelser kunne ikke leses for ${formatted} kontakter', ), 
			'adifImport.partialRefs' => ({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Referanser eller bekreftelser fra ${programs} kan være ufullstendige for ${count} kontakt', other: 'Referanser eller bekreftelser fra ${programs} kan være ufullstendige for ${formatted} kontakter', ), 
			'adifImport.stackingTypesUnknown' => 'Sammenslåtte kontakter kan miste en referanse — aktivitetene kunne ikke si hvilke typer som kan kombineres. Avbryt og prøv igjen for å unngå dette.',
			'adifImport.nothingToImport' => 'Ingenting i denne filen kan importeres',
			'adifImport.confirm' => 'Importer',
			'adifImport.importing' => ({required Object filename}) => 'Importerer ${filename}…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} kontakt importert fra ${filename}', other: '${formatted} kontakter importert fra ${filename}', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => 'Kunne ikke importere ${filename}: ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} ser ikke ut som en ADIF-fil',
			'adifImport.needsManage' => 'Bare eieren eller en administrator av denne delte operasjonen kan importere filer til den',
			'adifImport.needsAccountManage' => 'Bare eieren eller en administrator av denne kontoen kan importere filer til den',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => 'Advarsel: denne ADIF-filen har QSOer fra ${calls}, men de blir importert som ${station} hvis du fortsetter.',
			'adifImport.stationCallJoin' => ' og ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} mangler dato og kan ikke importeres', other: '${formatted} mangler dato og kan ikke importeres', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'Denne filen inneholder en aktivering av ${refs}.',
			'adifImport.addActivation' => 'Legg den til i denne operasjonen',
			'adifImport.recordFailed' => ({required Object filename}) => 'Opplysningen om at ${filename} ble importert, kunne ikke lagres, så hvis du importerer filen på nytt, får du ikke beskjed om at den er importert før.',
			'adifImport.shortfall' => ({required Object written, required Object planned}) => 'Bare ${written} av ${planned} kunne gjennomføres — loggen ble endret mens du bestemte deg.',
			'adifImport.busy' => 'En import pågår allerede. Vent til den er ferdig før du starter en ny.',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename} har mer enn ${limit} QSOer, som er det meste en operasjon kan importere om gangen.',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename} har mer enn ${limit} QSOer. Import av en ADIF til en operasjon er ment for å legge til noen få QSOer, ikke for å hente inn en stor logg — bruk Logger-visningen til det. Utviklermodus lar deg importere den likevel, hvis du er sikker.',
			'adifImport.importAnyway' => 'Importer likevel',
			'offline.statusOffline' => 'Internett: OFFLINE',
			'offline.statusOnline' => 'Internett: tilkoblet',
			'offline.noRoute' => 'Ingen nettverkstilkobling i det hele tatt.',
			'offline.unreachable' => 'Nettverket er oppe, men ingen server svarer — ofte et tegn på at en innloggingsside venter i en nettleser.',
			'offline.reachable' => 'Alle tjenester svarer som forventet.',
			'offline.whatStops' => 'Oppslag, spots og datafiler er satt på pause. Logging og synkronisering med enheter i nærheten er det ikke.',
			'offline.servicesTitle' => 'Tjenester',
			'offline.noServices' => 'Ingen tjeneste har rapportert inn ennå.',
			'offline.lastSuccess' => ({required Object when}) => 'Svarte sist for ${when} siden',
			'offline.neverSucceeded' => 'Har ikke svart ennå',
			'offline.nextAttempt' => ({required Object when}) => 'Neste forsøk om ${when}',
			'offline.nextAttemptNow' => 'Neste forsøk står for tur',
			'offline.retry' => 'Prøv igjen nå',
			'offline.retrying' => 'Prøver…',
			'offline.retryReached' => 'Tilkoblet igjen.',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'Fortsatt ikke noe svar.',
			'offline.retryNotAttempted' => 'Ingenting å sende akkurat nå.',
			'offline.retryThrottled' => 'Prøvde nettopp — vent litt.',
			'offline.retryDisabled' => 'Synkronisering er slått av, så det finnes ingenting å teste med.',
			'offline.syncService' => 'Ham2K LoFi-synkronisering',
			'offline.retryInFlight' => 'Prøver allerede — vent litt.',
			'exportSettings.defaultsDescription' => 'Grunninnstillinger for alle eksporter, med egne maler for filnavn og tittel for referanseaktiviteter og andre aktiviteter. Hver eksporttype kan ha sine egne standardinnstillinger eller tilpassede innstillinger.',
			'exportSettings.referenceActivities' => 'Referanseaktiviteter',
			'exportSettings.otherActivities' => 'Andre aktiviteter',
			'exportSettings.adifFields' => 'ADIF-felt',
			'exportSettings.loadFailed' => 'Eksportinnstillingene kunne ikke lastes.',
			'exportSettings.retry' => 'Prøv igjen',
			'exportSettings.compactFileNamesDescriptionOn' => 'Kompakte filnavn, som N0CALL@US-1234-20260715.adi.',
			'exportSettings.compactFileNamesDescriptionOff' => 'Beskrivende filnavn, som 2026-07-15 N0CALL at US-1234.adi.',
			'exportSettings.includePrivateDataDescriptionOn' => 'Inkluderer navn, adresser, e-postadresser, notater og nøyaktige plasseringer i ADIF-filer.',
			'exportSettings.includePrivateDataDescriptionOff' => 'Utelater navn, adresser, e-postadresser og notater; begrenser plasseringer til grids med seks tegn.',
			'exportSettings.includeLookupDataDescriptionOn' => 'Inkluderer informasjon fra tjenester for kallesignaloppslag.',
			'exportSettings.includeLookupDataDescriptionOff' => 'Utelater informasjon fra tjenester for kallesignaloppslag; beholder verdier som er oppgitt manuelt.',
			'exportSettings.customTemplatesDescriptionOn' => 'De egendefinerte malene dine er aktive og kan redigeres nedenfor.',
			'exportSettings.customTemplatesDescriptionOff' => 'Standardmalene er aktive. De egendefinerte malene dine beholdes til senere.',
			'exportSettings.type' => 'Eksporttype',
			'exportSettings.defaults' => 'Standardinnstillinger',
			'exportSettings.includeLookupData' => 'Inkluder oppslagsdata',
			'exportSettings.customTemplates' => 'Egendefinerte maler',
			'exportSettings.filenameTemplate' => 'Filnavnsmal',
			'exportSettings.compactFilenameTemplate' => 'Mal for kompakt filnavn',
			'exportSettings.titleTemplate' => 'Tittelmal',
			'exportSettings.adifNotesTemplate' => 'ADIF QSO-notater',
			'exportSettings.adifCommentTemplate' => 'ADIF QSO-kommentarer',
			'exportSettings.adifQslMessageTemplate' => 'ADIF QSL-melding',
			'exportSettings.shared' => 'Innstillingene gjelder for alle utvidelser som bruker denne eksporttypen.',
			'templateEditor.previewLabel' => 'Forhåndsvisning:',
			'templateEditor.reset' => 'Nullstill',
			'templateEditor.docs' => 'Dokumentasjon for maler',
			'templateEditor.preview' => 'Eksempelvisning',
			'templateEditor.reference' => 'Malreferanse',
			'templateEditor.attributes' => 'Tilgjengelige attributter',
			'templateEditor.filters' => 'Filtre',
			'templateEditor.flowControl' => 'Flytkontroll',
			'templateEditor.unavailable' => 'Forhåndsvisning er utilgjengelig til utvidelsene er klare.',
			'templateEditor.empty' => '(tomt resultat)',
			'fileOpen.dropHint' => 'Slipp filen din her',
			'fileOpen.chooseTitle' => ({required Object filename}) => 'Åpne ${filename}',
			'fileOpen.cannotOpen' => ({required Object filename}) => 'Kan ikke åpne ${filename}',
			'fileOpen.cannotOpenDetail' => 'Vi kjenner ikke igjen innholdet i denne filen',
			'fileOpen.installExtension' => 'Installer utvidelsen',
			'fileOpen.importKeyboardShortcuts' => 'Importer som et sett med tastatursnarveier',
			'fileOpen.importCwMessages' => 'Importer som et CW-meldingssett',
			'fileOpen.importVoiceMessages' => 'Importer som et talemeldingssett',
			'fileOpen.importTheme' => 'Importer som et tema',
			'fileOpen.importIntoLogs' => 'Importer til Logger',
			'fileOpen.importInto' => ({required Object name}) => 'Importer til ${name}',
			'fileOpen.importAsOperation' => 'Importer som en ny operasjon',
			'fileOpen.importLayoutInto' => ({required Object view}) => 'Importer som et oppsett for ${view}',
			'fileOpen.importChaseClaims' => 'Importer til Jakt',
			'sharedOperations.joined' => 'Du ble med i en delt operasjon',
			'sharedOperations.joinedFor' => ({required Object owner}) => 'Du ble med i en delt operasjon for ${owner}',
			'sharedOperations.asked' => 'Du har bedt om å bli med. Eieren eller en administrator avgjør',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => 'Du har bedt om å bli med i ${title}. ${owner} eller en administrator avgjør',
			'sharedOperations.unknownCode' => 'Ingen delt operasjon har den invitasjonskoden',
			'sharedOperations.removed' => 'Denne enheten ble fjernet fra den operasjonen',
			'sharedOperations.rateLimited' => 'For mange forsøk. Prøv igjen senere',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'For mange forsøk. Prøv igjen om ${count} minutt', other: 'For mange forsøk. Prøv igjen om ${count} minutter', ), 
			'sharedOperations.ownOperation' => 'Det er en av dine egne operasjoner',
			'sharedOperations.unexpected' => 'Kunne ikke bli med: svaret ble ikke forstått',
			'sharedOperations.noAccount' => 'Slå på synkronisering i Innstillinger for å bli med i en delt operasjon',
			'sharedOperations.failed' => ({required Object error}) => 'Kunne ikke bli med: ${error}',
			'sharedOperations.unavailable' => 'Kunne ikke nå synkroniseringsserveren for å bli med',
			'sharedOperations.noNearby' => 'Ingen enhet i nærheten har den invitasjonskoden, og synkroniseringsserveren kan ikke nås',
			'sharedOperations.request' => ({required Object call}) => '${call} ber om å bli med',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call} ber om å bli med i ${title}',
			'sharedOperations.requestOpen' => 'Åpne',
			'sharedOperations.joinedTo' => ({required Object title}) => 'Du ble med i ${title}',
			'sharedOperations.declinedFor' => ({required Object owner}) => 'Forespørselen din om å bli med i den delte operasjonen til ${owner} ble avslått',
			'sharedOperations.declined' => 'Forespørselen din om å bli med i en delt operasjon ble avslått',
			'sharedOperations.recoverFrom' => ({required Object title, required Object device}) => 'Gjenopprette ${title} fra ${device}?',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => 'Gjenopprette den delte operasjonen din fra ${device}?',
			'sharedOperations.recover' => 'Gjenopprett',
			'sharedOperations.recoverLater' => 'Ikke nå',
			'sharedOperations.proposed.kept' => ({required Object title}) => 'Medlemmene tok vare på ${title} mens enhetene dine var borte',
			'sharedOperations.proposed.keptAny' => 'Medlemmene tok vare på en av de delte operasjonene dine mens enhetene dine var borte',
			'sharedOperations.proposed.review' => 'Gå gjennom',
			'sharedOperations.proposed.title' => 'Det medlemmene tok vare på',
			'sharedOperations.proposed.body' => 'Mens enhetene dine var borte, tok medlemmenes enheter vare på denne delte operasjonen. Aksepter for å legge den til i loggene dine med alt de tok vare på.',
			'sharedOperations.proposed.station' => ({required Object call}) => 'Stasjon: ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${count} kontakt', other: '${count} kontakter', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => 'Tatt vare på av ${calls}',
			'sharedOperations.proposed.accept' => 'Aksepter',
			'sharedOperations.proposed.unreadable' => 'Kunne ikke lese det medlemmene tok vare på. Prøv igjen senere',
			'sharedOperations.proposed.gone' => 'Det er ikke lenger noe som venter for denne operasjonen',
			'sharedOperations.proposed.notTaken' => 'Kunne ikke legge til denne operasjonen i loggene dine',
			'sharedOperations.proposed.noRecord' => 'Medlemmene tok vare på kontakter, men ikke selve operasjonen. Prøv igjen når de har synkronisert',
			'sharedOperations.ended.offer' => ({required Object title}) => '${title} er avsluttet. Beholde en kopi i loggene dine?',
			'sharedOperations.ended.offerAny' => 'En delt operasjon er avsluttet. Beholde en kopi i loggene dine?',
			'sharedOperations.ended.keep' => 'Behold en kopi',
			'sharedOperations.ended.noThanks' => 'Nei takk',
			'sharedOperations.ended.notKept' => ({required Object title}) => 'Kunne ikke beholde en kopi av ${title}. Prøve igjen?',
			'sharedOperations.ended.untitled' => 'en delt operasjon',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => 'Fjernet ${title} fra denne enheten: delingen er avsluttet',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => 'Fjernet ${title} fra denne enheten: du ble fjernet fra den',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => 'Fjernet ${title} fra denne enheten: du forlot den',
			'sharedOperations.noAnswer' => 'Enheten i nærheten med den invitasjonskoden svarte ikke. Prøv igjen',
			'sharedOperations.refused.title' => 'Endring ikke lagret',
			'sharedOperations.refused.sharingEnded' => 'Denne delte operasjonen er avsluttet. Du kan fortsatt lese den, men ikke endre den',
			'sharedOperations.refused.notAdmitted' => 'Denne enheten deltar ikke i denne delte operasjonen akkurat nå, så den kan ikke endre den',
			'sharedOperations.refused.noMaker' => 'Synkronisering må være på og koblet til kontoen din for å logge i denne delte operasjonen',
			'sharedOperations.refused.viewOnly' => 'Du kan se denne delte operasjonen, men ikke logge i den',
			'sharedOperations.refused.notOwnContact' => 'I denne delte operasjonen kan du bare endre kontaktene denne enheten har logget',
			'sharedOperations.refused.needsManage' => 'Bare eieren eller en administrator av denne delte operasjonen kan endre det',
			'sharedOperations.refused.needsOwner' => 'Bare eieren av denne delte operasjonen kan endre det',
			'diagInfo.title' => 'Diagnostikkinformasjon',
			'diagInfo.gathering' => 'Samler inn diagnostikkinformasjon…',
			'diagInfo.copy' => 'Kopier',
			'diagInfo.copied' => 'Diagnostikkinformasjon kopiert til utklippstavlen',
			'diagInfo.send' => 'Send til serveren',
			'diagInfo.sent' => 'Sendt. Takk!',
			'diagInfo.notSent' => 'Denne builden kan ikke sende rapporter. Kopier teksten og send den til oss i stedet',
			'diagInfo.sendFailed' => 'Kunne ikke sende den. Kopier teksten og send den til oss i stedet',
			'diagInfo.offline' => 'Du er offline. Kopier teksten og send den til oss i stedet',
			'diagInfo.copyFailed' => 'Kunne ikke kopiere. Marker teksten og kopier den i stedet',
			'wrapped.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.close' => 'Lukk Wrapped',
			'wrapped.previous' => 'Forrige lysbilde',
			'wrapped.next' => 'Neste lysbilde',
			'wrapped.shareMessage' => ({required Object year}) => 'Mitt ${year} på lufta, med Ham2K Power Logger #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'Kunne ikke dele lysbildet. Prøv igjen.',
			'wrapped.saveFailed' => ({required Object error}) => 'Kunne ikke lagre lysbildet: ${error}',
			'wrapped.copyFailed' => 'Utklippstavlen tok ikke imot bildet. Prøv igjen.',
			'wrapped.footer.whose' => ({required Object call}) => '${call}s',
			'wrapped.intro.kicker' => 'Ditt',
			'wrapped.intro.onTheAir' => 'på lufta',
			'wrapped.intro.counting' => ({required Object percent}) => 'Stiller inn… ${percent}%',
			'wrapped.intro.error' => 'Kunne ikke lese loggen din',
			'wrapped.intro.notEnough' => ({required Object count, required Object year}) => 'Wrapped trenger ${count} QSOer i ${year}',
			'wrapped.intro.swipe' => 'Sveip opp for å pakke opp året ditt!',
			'wrapped.intro.swipeDesktop' => 'Rull ned for å pakke opp året ditt!',
			'wrapped.totals.kicker' => 'I år logget du',
			'wrapped.totals.qsos' => 'QSOer',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'i ${fmtCount} operasjon', other: 'i ${fmtCount} operasjoner', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'på ${fmtCount} dag', other: 'på ${fmtCount} forskjellige dager', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'i løpet av en time på lufta', other: 'i løpet av ${fmtCount} timer på lufta', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'i løpet av et minutt på lufta', other: 'i løpet av ${fmtCount} minutter på lufta', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${fmtCount} minutt', other: '${fmtCount} minutter', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${fmtCount} time', other: '${fmtCount} timer', ), 
			'wrapped.totals.every' => ({required Object every}) => 'Det er ${every} mellom hver QSO,',
			'wrapped.totals.allYear' => 'hele året.',
			'wrapped.bandsModes.kicker' => 'Hjemmet ditt på skalaen var',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${freq} · ${fmtCount} QSO', other: '${freq} · ${fmtCount} QSOer', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${fmtCount} CW-QSO gjør deg til', other: '${fmtCount} CW-QSOer gjør deg til', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${fmtCount} telefoni-QSO gjør deg til', other: '${fmtCount} telefoni-QSOer gjør deg til', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${fmtCount} digital QSO gjør deg til', other: '${fmtCount} digitale QSOer gjør deg til', ), 
			'wrapped.bandsModes.cwPersona' => 'en CW-kjenner',
			'wrapped.bandsModes.phonePersona' => 'en stemme i eteren',
			'wrapped.bandsModes.dataPersona' => 'en digital hvisker',
			'wrapped.activations.kicker' => 'Du dro ut og aktiverte',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'i ${fmtCount} fullført ${program}-aktivering', other: 'i ${fmtCount} fullførte ${program}-aktiveringer', ), 
			'wrapped.activations.favorite' => 'Favorittstedet ditt',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${fmtCount} aktivering', other: '${fmtCount} aktiveringer', ), 
			'wrapped.hunting.kicker' => 'Fra den andre siden jaktet du på',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'i ${fmtCount} ${program}-QSO', other: 'i ${fmtCount} ${program}-QSOer', ), 
			'wrapped.hunting.favorite' => 'Den du stadig kom tilbake til',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSOer', ), 
			'wrapped.programRefs' => ({required Object program, required Object unit}) => '${program}-${unit}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'park', other: 'parker', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'topp', other: 'topper', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'naturreservat', other: 'naturreservater', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'topp', other: 'topper', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'bunker', other: 'bunkere', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'fyrtårn', other: 'fyrtårn', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'fyrtårn', other: 'fyrtårn', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'slott', other: 'slott', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'slott', other: 'slott', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'slott', other: 'slott', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'innsjø', other: 'innsjøer', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'silo', other: 'siloer', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'tårn', other: 'tårn', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'mølle', other: 'møller', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'sted', other: 'steder', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'gmina', other: 'gminaer', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'referanse', other: 'referanser', ), 
			'wrapped.people.kicker' => 'Du kjørte',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'stasjon', other: 'forskjellige stasjoner', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => '${fmtCount} av dem bare én gang',
			'wrapped.people.bestie' => 'Bestevennen din på lufta',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${fmtCount} QSO sammen', other: '${fmtCount} QSOer sammen', ), 
			'wrapped.people.regulars' => 'Også på hurtigvalget ditt',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSOer', ), 
			'wrapped.dxcc.kicker' => 'Signalene dine nådde',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'DXCC-enhet', other: 'DXCC-enheter', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'på ${fmtCount} kontinent', other: 'på ${fmtCount} kontinenter', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => '${fmtCount} nye i loggen din',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 'og ${fmtCount} flere',
			'wrapped.dxcc.mostWorked' => 'Mest kjørt',
			'wrapped.map.kicker' => 'Her landet QSOene dine',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'grid', other: 'grids', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'i ${fmtCount} Maidenhead-felt', other: 'i ${fmtCount} Maidenhead-felt', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'og du opererte fra ${fmtCount} grid', other: 'og du opererte fra ${fmtCount} grids', ), 
			'wrapped.distance.kicker' => 'Signalene dine reiste',
			'wrapped.distance.km' => 'kilometer',
			'wrapped.distance.miles' => 'miles',
			'wrapped.distance.moon' => ({required Object fmtCount}) => 'Det tilsvarer ${fmtCount} turer til månen',
			'wrapped.distance.laps' => ({required Object fmtCount}) => 'Det tilsvarer ${fmtCount} runder rundt jorda',
			'wrapped.distance.partLap' => ({required Object percent}) => 'Det er ${percent}% av veien rundt jorda',
			'wrapped.distance.longest' => 'Den lengste QSOen din nådde',
			'wrapped.time.kicker' => 'Tidene dine på lufta sier',
			'wrapped.time.nightOwl' => 'Nattugle',
			'wrapped.time.nightOwlLine' => 'Båndene er bedre etter mørkets frembrudd',
			'wrapped.time.earlyBird' => 'Morgenfugl',
			'wrapped.time.earlyBirdLine' => 'På lufta før frokost',
			'wrapped.time.lunchBreak' => 'Lunsjpauseoperatør',
			'wrapped.time.lunchBreakLine' => 'Brødskive i den ene hånden, mikrofon i den andre',
			'wrapped.time.weekendWarrior' => 'Helgekriger',
			'wrapped.time.weekendWarriorLine' => 'Lørdager og søndager tilhører radioen',
			'wrapped.time.anytime' => 'Operatør døgnet rundt',
			'wrapped.time.anytimeLine' => 'Alle tider er gode tider for radio',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Beste time: ${fmtCount} QSO, ${date} kl. ${time}', other: 'Beste time: ${fmtCount} QSOer, ${date} kl. ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(count, one: 'Travleste dag: ${date}, ${fmtCount} QSO', other: 'Travleste dag: ${date}, ${fmtCount} QSOer', ), 
			'wrapped.endings.kicker' => 'Du kjørte kallesignaler som slutter på',
			'wrapped.endings.kickerAll' => 'Kallesignaler som slutter på alle bokstaver,',
			'wrapped.endings.aToZ' => 'A til Z',
			'wrapped.endings.ofLetters' => ({required Object total}) => 'av ${total} bokstaver',
			'wrapped.endings.all' => 'Hver eneste én.',
			'wrapped.endings.missing' => ({required Object letters}) => 'Mangler fortsatt: ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => '${fmtCount} bokstaver igjen å finne',
			'wrapped.endings.nextYear' => 'Noe å jakte på neste år',
			'wrapped.support.weWantTo' => 'Vi vil si',
			'wrapped.support.thankYou' => 'Tusen takk',
			'wrapped.support.trusting' => 'for at du betror Ham2K alle disse QSOene!',
			'wrapped.support.isSupporter' => ({required Object year}) => 'og takk for at du er støttespiller i ${year}!',
			'wrapped.support.moreHelp' => 'Men vi kan alltid trenge mer hjelp til å holde dette prosjektet i gang.',
			'wrapped.support.isSubscriber' => 'og takk for at du er abonnent!',
			'wrapped.support.badgeToo' => ({required Object year}) => 'Vil du ha ${year}-merket også?',
			'wrapped.support.lastChance' => ({required Object year}) => 'Dette er siste sjanse til å få ${year}-merket',
			'wrapped.support.openSource' => 'Denne appen er gratis og har åpen kildekode.',
			'wrapped.support.relyOnYou' => 'Vi er avhengige av støtte fra brukere som deg for å holde dette prosjektet i gang!',
			'wrapped.support.sharingHelps' => 'Ikke i dag? Det hjelper også å dele Wrapped.',
			'wrapped.support.become' => ({required Object year}) => 'Bli støttespiller i ${year}',
			'wrapped.support.contributeMore' => 'Bidra mer',
			'wrapped.notice.title' => 'Det er på tide å se tilbake',
			'wrapped.notice.text' => ({required Object year}) => 'på ditt ${year}',
			'wrapped.notice.go' => 'Sett i gang!',
			'wrapped.settingsRow.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.settingsRow.description' => 'Året ditt med amatørradio!',
			_ => null,
		};
	}
}
